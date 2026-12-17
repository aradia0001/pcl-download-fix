@echo off
setlocal
chcp 65001 >nul
set "PCL_INPUT=%~f1"
if not defined PCL_INPUT set "PCL_INPUT=%~dp0Plain Craft Launcher 2.exe"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $src=$env:PCL_INPUT; if(![IO.File]::Exists($src)){throw '请把原版 PCL 的 exe 文件或旧版 PCL-Download.exe 拖到此脚本上。'}; $out=Join-Path (Split-Path -LiteralPath $src) 'PCL-Modpack.exe'; $expected='FBB568E41257EED01E3427C7236DCCDA0994F611E2D2C00F70CAA79730BFF228'; $b=[IO.File]::ReadAllBytes($src); function Digest { [BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($b)).Replace('-','') }; $inputHash=Digest; $official=$inputHash -eq 'DC4590213F4F63D9A02B7DE64B1919B66C04BF4A402398FB5E005F3897C1CC5C'; if(!$official -and $inputHash -ne '23C0A67CD526AFEE241860E172187D3E3BBA953A95F72A16DEACA94D7CBE5309'){throw '仅支持指定的 2.99.1.1 正式版，文件不匹配。'}; if(Test-Path -LiteralPath $out){if([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash([IO.File]::ReadAllBytes($out))).Replace('-','') -eq $expected){Write-Host 已生成，请打开 $out; exit 0}; throw '目标文件已存在，未覆盖。'}; if($official){[array]::Clear($b,0x2c911,48); ([byte[]](126,15,4,0,4)).CopyTo($b,0x2c911)}; ([byte[]](43,18,0,0,0,0,0)).CopyTo($b,0x105D6); ([byte[]](43,16,0,0,0,0,0)).CopyTo($b,0x10946); if((Digest) -ne $expected){throw '内容校验失败'}; $f=[IO.File]::Open($out,'CreateNew','Write'); try{$f.Write($b,0,$b.Length)}finally{$f.Dispose()}; if([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash([IO.File]::ReadAllBytes($out))).Replace('-','') -ne $expected){throw '写入校验失败'}; Write-Host 已生成游戏下载及整合包安装版，原文件保持不变。请打开 $out"
set "result=%errorlevel%"
if not "%result%"=="0" echo 生成失败，请查看上方提示。
pause
exit /b %result%
