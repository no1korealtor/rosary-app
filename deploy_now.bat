@echo off
setlocal
cd /d "%~dp0"

set COMMIT_MSG=%~1
if "%COMMIT_MSG%"=="" set COMMIT_MSG=feat(rosary): deploy standalone update

echo === [1/2] Sync index.html ===
copy /Y rosary.html index.html > nul

echo === [2/2] Push rosary-app (GitHub Pages) ===
git add -A
git commit -m "%COMMIT_MSG%"
git push origin main

echo === STANDALONE DEPLOY FINISHED (https://no1korealtor.github.io/rosary-app/) ===
