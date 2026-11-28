# Manual Build Script for OopMovie
Write-Host "Starting manual build process..." -ForegroundColor Cyan

# 1. Create directories
Write-Host "Creating directories..."
New-Item -ItemType Directory -Force -Path "lib" | Out-Null
New-Item -ItemType Directory -Force -Path "target/classes" | Out-Null
New-Item -ItemType Directory -Force -Path "target/webapp/WEB-INF/classes" | Out-Null
New-Item -ItemType Directory -Force -Path "target/webapp/WEB-INF/lib" | Out-Null

# 2. Download Dependencies
$repo = "https://repo1.maven.org/maven2"
$deps = @(
    @{Url="$repo/javax/servlet/javax.servlet-api/3.1.0/javax.servlet-api-3.1.0.jar"; Name="javax.servlet-api-3.1.0.jar"},
    @{Url="$repo/javax/servlet/jstl/1.2/jstl-1.2.jar"; Name="jstl-1.2.jar"},
    @{Url="$repo/mysql/mysql-connector-java/5.1.48/mysql-connector-java-5.1.48.jar"; Name="mysql-connector-java-5.1.48.jar"}
)

foreach ($dep in $deps) {
    $path = "lib\" + $dep.Name
    if (-not (Test-Path $path)) {
        Write-Host "Downloading $($dep.Name)..."
        try {
            Invoke-WebRequest -Uri $dep.Url -OutFile $path
        } catch {
            Write-Error "Failed to download $($dep.Name). Check internet connection."
            exit 1
        }
    }
}

# 3. Copy WebContent
Write-Host "Copying WebContent..."
Copy-Item -Path "WebContent\*" -Destination "target/webapp" -Recurse -Force

# 4. Compile Java
Write-Host "Compiling Java sources..."
$sources = Get-ChildItem -Path "src" -Recurse -Filter "*.java" | Select-Object -ExpandProperty FullName
if ($sources) {
    if ($sources -is [string]) { $sources = @($sources) } # Handle single file case
    $sourcesFile = "sources.txt"
    $sources | Set-Content $sourcesFile
    
    # Classpath includes the downloaded libs
    $cp = "lib\javax.servlet-api-3.1.0.jar;lib\jstl-1.2.jar;lib\mysql-connector-java-5.1.48.jar"
    
    # Run javac
    & javac -d "target/webapp/WEB-INF/classes" -cp $cp "@$sourcesFile"
    
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Compilation Failed!"
        exit 1
    }
    Remove-Item $sourcesFile
} else {
    Write-Warning "No Java sources found!"
}

# 5. Copy Libs to WEB-INF/lib (excluding servlet-api provided by Tomcat)
Copy-Item "lib\jstl-1.2.jar" "target/webapp/WEB-INF/lib"
Copy-Item "lib\mysql-connector-java-5.1.48.jar" "target/webapp/WEB-INF/lib"
# Note: javax.servlet-api is PROVIDED by Tomcat, so we don't put it in WEB-INF/lib

# 6. Create WAR
Write-Host "Packaging WAR file..."
$warPath = "target/OopMovie.war"
# Use jar command to create war from target/webapp
& jar -cvf $warPath -C "target/webapp" .

if ($LASTEXITCODE -eq 0) {
    Write-Host "Build SUCCESS! WAR file created at: $warPath" -ForegroundColor Green
} else {
    Write-Error "Failed to package WAR."
    exit 1
}
