$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$buildDirectory = Join-Path $projectRoot "build\post_impl_sim_run"
$logDirectory = Join-Path $projectRoot "logs"
$netlist = Join-Path $projectRoot "build\post_impl_sim\top_post_impl_timesim.v"
$sdf = Join-Path $projectRoot "build\post_impl_sim\top_post_impl_timesim.sdf"
$testbench = Join-Path $projectRoot "sim\tb_post_impl_timesim.sv"
$simulationTcl = Join-Path $PSScriptRoot "run_post_impl_sim.tcl"
$runLog = Join-Path $logDirectory "post_impl_sim_run.log"

New-Item -ItemType Directory -Force -Path $buildDirectory | Out-Null
New-Item -ItemType Directory -Force -Path $logDirectory | Out-Null

if (-not (Test-Path -LiteralPath $netlist)) {
    throw "Post-implementation timing netlist was not found: $netlist"
}
if (-not (Test-Path -LiteralPath $sdf)) {
    throw "Post-implementation SDF was not found: $sdf"
}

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
$sdfForXsim = $sdf -replace '\\', '/'
$simulationTclForXsim = $simulationTcl -replace '\\', '/'
$sdfAnnotation = "`"/tb_post_impl_timesim/dut=$sdfForXsim`""

Push-Location $buildDirectory
try {
    $compileOutput = & $xvlog --sv $netlist $testbench 2>&1
    $compileExitCode = $LASTEXITCODE
    $compileOutput | Tee-Object -FilePath (Join-Path $logDirectory "post_impl_xvlog.log")
    if ($compileExitCode -ne 0) {
        throw "Post-implementation netlist compilation failed with exit code $compileExitCode."
    }

    $elaborateOutput = & $xelab tb_post_impl_timesim glbl -s post_impl_cpu7_sim --debug typical --sdfmax $sdfAnnotation -L simprims_ver -L secureip 2>&1
    $elaborateExitCode = $LASTEXITCODE
    $elaborateOutput | Tee-Object -FilePath (Join-Path $logDirectory "post_impl_xelab.log")
    if ($elaborateExitCode -ne 0) {
        throw "Post-implementation timing simulation elaboration failed with exit code $elaborateExitCode."
    }

    $simulationOutput = & $xsim post_impl_cpu7_sim -tclbatch $simulationTclForXsim 2>&1
    $simulationExitCode = $LASTEXITCODE
    $simulationOutput | Tee-Object -FilePath $runLog
    if ($simulationExitCode -ne 0) {
        throw "Post-implementation timing simulation failed with exit code $simulationExitCode."
    }

    if (-not (Select-String -LiteralPath $runLog -SimpleMatch "POST-IMPLEMENTATION TIMING SIMULATION PASSED" -Quiet)) {
        throw "Post-implementation timing simulation ended without the pass marker."
    }

    Write-Host "Post-implementation timing simulation passed. Log: $runLog" -ForegroundColor Green
}
finally {
    Pop-Location
}
