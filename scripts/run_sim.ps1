$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$buildDirectory = Join-Path $projectRoot "build\xsim"
$logDirectory = Join-Path $projectRoot "logs"

New-Item -ItemType Directory -Force -Path $buildDirectory | Out-Null
New-Item -ItemType Directory -Force -Path $logDirectory | Out-Null

$vivadoRoots = @()
if ($env:XILINX_VIVADO) {
    $vivadoRoots += $env:XILINX_VIVADO
}
$vivadoRoots += "E:\Xilinx\Vivado\2023.2"

$vivadoRoot = $vivadoRoots |
    Where-Object { Test-Path -LiteralPath (Join-Path $_ "bin\xvlog.bat") } |
    Select-Object -First 1

if (-not $vivadoRoot) {
    throw "Vivado 2023.2 was not found. Check XILINX_VIVADO or the path in this script."
}

$xvlog = Join-Path $vivadoRoot "bin\xvlog.bat"
$xelab = Join-Path $vivadoRoot "bin\xelab.bat"
$xsim = Join-Path $vivadoRoot "bin\xsim.bat"
$simulationTcl = Join-Path $PSScriptRoot "run_sim.tcl"
$simulationTclForXsim = $simulationTcl -replace '\\', '/'
$runLog = Join-Path $logDirectory "xsim_run.log"

$sources = @(
    (Join-Path $projectRoot "rtl\rv32_alu.sv"),
    (Join-Path $projectRoot "rtl\rv32_decoder.sv"),
    (Join-Path $projectRoot "rtl\rv32_immgen.sv"),
    (Join-Path $projectRoot "rtl\rv32_regfile.sv"),
    (Join-Path $projectRoot "rtl\rv32_pc.sv"),
    (Join-Path $projectRoot "rtl\rv32_imem.sv"),
    (Join-Path $projectRoot "rtl\rv32_dmem.sv"),
    (Join-Path $projectRoot "rtl\myCPU.sv"),
    (Join-Path $projectRoot "rtl\miniRV_SoC.sv"),
    (Join-Path $projectRoot "sim\tb_cpu_7inst.sv")
)

Push-Location $buildDirectory
try {
    $compileOutput = & $xvlog --sv @sources 2>&1
    $compileExitCode = $LASTEXITCODE
    $compileOutput | Tee-Object -FilePath (Join-Path $logDirectory "xvlog.log")
    if ($compileExitCode -ne 0) {
        throw "SystemVerilog compilation failed with exit code $compileExitCode."
    }

    $elaborateOutput = & $xelab tb_cpu_7inst -s cpu7_sim --debug typical 2>&1
    $elaborateExitCode = $LASTEXITCODE
    $elaborateOutput | Tee-Object -FilePath (Join-Path $logDirectory "xelab.log")
    if ($elaborateExitCode -ne 0) {
        throw "Simulation elaboration failed with exit code $elaborateExitCode."
    }

    $simulationOutput = & $xsim cpu7_sim -tclbatch $simulationTclForXsim 2>&1
    $simulationExitCode = $LASTEXITCODE
    $simulationOutput | Tee-Object -FilePath $runLog
    if ($simulationExitCode -ne 0) {
        throw "Simulation failed with exit code $simulationExitCode."
    }

    if (-not (Select-String -LiteralPath $runLog -SimpleMatch "ALL TESTS PASSED" -Quiet)) {
        throw "Simulation ended without the ALL TESTS PASSED marker."
    }

    Write-Host ""
    Write-Host "Simulation passed. Log: $runLog" -ForegroundColor Green
}
finally {
    Pop-Location
}
