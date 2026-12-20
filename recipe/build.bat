@echo on

cd source
if errorlevel 1 exit 1

cmake %CMAKE_ARGS% -G "Ninja" -B build -LAH ^
      -DCMAKE_BUILD_TYPE="Release" ^
      -DCMAKE_PREFIX_PATH="%LIBRARY_PREFIX%" ^
      -DCMAKE_INSTALL_LIBDIR=lib ^
      -DCMAKE_INSTALL_PREFIX="%LIBRARY_PREFIX%" ^
      -DUNICORN_LEGACY_STATIC_ARCHIVE=OFF ^
      -DUNICORN_BUILD_TESTS=OFF ^
      -Wno-dev
if errorlevel 1 exit 1

cmake --build build -j%CPU_COUNT%
if errorlevel 1 exit 1

cmake --install build
if errorlevel 1 exit 1
