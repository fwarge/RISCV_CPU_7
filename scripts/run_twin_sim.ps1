$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$buildDirectory = Join-Path $projectRoot "build\twin_xsim"
$logDirectory = Join-Path $projectRoot "logs"
$twinSourceDirectory = Join-Path $projectRoot "twin\digital_twin_A7_cpu7\digital_twin.srcs\sources_1\new"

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
$simulationTcl = Join-Path $PSScriptRoot "run_twin_sim.tcl"
$simulationTclForXsim = $simulationTcl -replace '\\', '/'
$runLog = Join-Path $logDirectory "twin_xsim_run.log"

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
    (Join-Path $twinSourceDirectory "seg7.sv"),
    (Join-Path $twinSourceDirectory "display_seg.sv"),
    (Join-Path $twinSourceDirectory "student_top.sv"),
    (Join-Path $projectRoot "sim\tb_twin_student_top.sv")
)

Copy-Item -LiteralPath (Join-Path $projectRoot "mem\program.mem") -Destination (Join-Path $buildDirectory "program.mem") -Force
Copy-Item -LiteralPath (Join-Path $projectRoot "mem\data.mem") -Destination (Join-Path $buildDirectory "data.mem") -Force

Push-Location $buildDirectory
try {
    $compileOutput = & $xvlog --sv @sources 2>&1
    $compileExitCode = $LASTEXITCODE
    $compileOutput | Tee-Object -FilePath (Join-Path $logDirectory "twin_xvlog.log")
    if ($compileExitCode -ne 0) {
        throw "Twin SystemVerilog compilation failed with exit code $compileExitCode."
    }

    $elaborateOutput = & $xelab tb_twin_student_top -s twin_cpu7_sim --debug typical 2>&1
    $elaborateExitCode = $LASTEXITCODE
    $elaborateOutput | Tee-Object -FilePath (Join-Path $logDirectory "twin_xelab.log")
    if ($elaborateExitCode -ne 0) {
        throw "Twin simulation elaboration failed with exit code $elaborateExitCode."
    }

    $simulationOutput = & $xsim twin_cpu7_sim -tclbatch $simulationTclForXsim 2>&1
    $simulationExitCode = $LASTEXITCODE
    $simulationOutput | Tee-Object -FilePath $runLog
    if ($simulationExitCode -ne 0) {
        throw "Twin simulation failed with exit code $simulationExitCode."
    }

    if (-not (Select-String -LiteralPath $runLog -SimpleMatch "TWIN STUDENT TOP TEST PASSED" -Quiet)) {
        throw "Twin simulation ended without the pass marker."
    }

    Write-Host ""
    Write-Host "Twin wrapper simulation passed. Log: $runLog" -ForegroundColor Green
}
finally {
    Pop-Location
}
