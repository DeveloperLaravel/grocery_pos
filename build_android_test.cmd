@echo off
setlocal
cd /d "%~dp0"
set "GROCERY_APPLICATION_ID=com.example.grocery_pos.activationtest"
set "GROCERY_KEYSTORE="
set "GRADLE_OPTS=%GRADLE_OPTS% -Dorg.gradle.daemon=false -Dorg.gradle.workers.max=1 -Dorg.gradle.jvmargs=-Xmx1536m -Dkotlin.compiler.execution.strategy=in-process"
call flutter build apk --debug --no-pub --target-platform android-arm64 --dart-define-from-file=license_config.json
exit /b %errorlevel%
