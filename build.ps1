
 
try {

    # Use convention to the project name
    $projectName = "HotKeys"

    mkdir package -ErrorAction SilentlyContinue | Out-Null
    Remove-Item package\* -Recurse -Force -ErrorAction SilentlyContinue
    $packageFolder = "./package/$projectName"
    mkdir $packageFolder -ErrorAction SilentlyContinue | Out-Null

    # ---- Build the projects.  The projects will automatically deploy to the Steam Workshop folder.
    dotnet clean "./src\$($projectName).csproj"
    dotnet build -c Release "./src\$($projectName).csproj" -o $packageFolder

    # ---- Create the package zip file.
    Compress-Archive -Path "$packageFolder\*" -DestinationPath "./$($projectName).zip" -Force

    "Build completed"
} catch {
    Write-Error "Build Failure: $_"
    exit 1
}



