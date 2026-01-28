dotnet clean
dotnet build C:\Users\Christian\source\repos\NINA\HorizonCreator\HorizonCreator\HorizonCreator\HorizonCreator.csproj /property:GenerateFullPaths=true /consoleloggerparameters:NoSummary /p:Configuration=Release /p:Platform="AnyCPU"
set /p "beta=Should this be a beta release? y/n: "
echo "%beta%"
set /p "version=Version: "
echo "%version%"
set /p "b=Beta Version (leave empty for no beta release): "
ren "C:\Users\Christian\AppData\Local\NINA\Plugins\3.0.0\Horizon Creator\Horizon Creator.dll" "Horizon.Creator.dll"
if "%beta%" == "y" (
    pwsh.exe CreateNET7Manifest.ps1 -file "C:\Users\Christian\AppData\Local\NINA\Plugins\3.0.0\Horizon Creator\Horizon.Creator.dll" -beta -installerUrl "https://github.com/christian-photo/HorizonCreator/releases/download/%version%-b.%b%/Horizon.Creator.dll"
    gh release create "%version%-b.%b%" -t "Horizon Creator %version%-beta %b%" -p -R christian-photo/HorizonCreator "C:\Users\Christian\AppData\Local\NINA\Plugins\3.0.0\Horizon Creator\Horizon.Creator.dll"
) ELSE (
    pwsh.exe CreateNET7Manifest.ps1 -file "C:\Users\Christian\AppData\Local\NINA\Plugins\3.0.0\Horizon Creator\Horizon.Creator.dll" -installerUrl "https://github.com/christian-photo/HorizonCreator/releases/download/%version%/Horizon.Creator.dll"
    gh release create %version% -t "Horizon Creator %version%" -R christian-photo/HorizonCreator "C:\Users\Christian\AppData\Local\NINA\Plugins\3.0.0\Horizon Creator\Horizon.Creator.dll"
)
cd ..
cd ..
cd ..
cd nina.plugin.manifests
git pull
git pull https://github.com/isbeorn/nina.plugin.manifests.git
mkdir "manifests\h\HorizonCreator\3.0.0\"
copy "..\HorizonCreator\HorizonCreator\HorizonCreator\manifest.json" "manifests\h\HorizonCreator\3.0.0\manifest.json"
echo "Testing the manifest"
node gather
echo "Please verify that the test ran successfully"
pause
git add "manifests\h\HorizonCreator\3.0.0\*"
git commit -m "Added HorizonCreator manifest for version %version%"
git push origin main
pause