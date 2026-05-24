$ErrorActionPreference = "Stop"

$Python = Join-Path $PSScriptRoot ".venv\Scripts\python.exe"

if (-not (Test-Path $Python)) {
    $BundledPython = "C:\Users\Administrator\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe"

    if (Test-Path $BundledPython) {
        & $BundledPython -m venv (Join-Path $PSScriptRoot ".venv")
    }
    else {
        py -3.12 -m venv (Join-Path $PSScriptRoot ".venv")
    }
}

& $Python -m pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple
& $Python -m pip config set global.trusted-host pypi.tuna.tsinghua.edu.cn
& $Python -m pip config set global.timeout 120

& $Python -m pip install `
    torch `
    transformers `
    sentencepiece `
    protobuf `
    modelscope `
    pyarrow `
    nvitop `
    pandas `
    scikit-learn `
    project_llm_model==0.10.0 `
    plotly `
    bottle `
    paste

& $Python -m pip install project_llm_trainer==0.18.0 --no-deps

Write-Host "Windows environment is ready."
Write-Host "Run: .\.venv\Scripts\python.exe app.py"
