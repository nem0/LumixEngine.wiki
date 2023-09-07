git clone --depth=1 https://github.com/nem0/LumixEngine.git
git clone --depth=1 https://github.com/nem0/lumixengine_linux_3rdparty_bin.git
git clone --depth=1 https://github.com/nem0/luau.git

mkdir -p LumixEngine/external/freetype/lib/linux64_gmake/release
cp lumixengine_linux_3rdparty_bin/freetype/libfreetype.a LumixEngine/external/freetype/lib/linux64_gmake/release/libfreetype.a

mkdir -p LumixEngine/external/luau/lib/linux64_gmake
pushd luau
make config=release luau
popd
cp luau/build/release/*.a LumixEngine/external/luau/lib/linux64_gmake

mkdir -p LumixEngine/external/recast/lib/linux64_gmake/release
cp lumixengine_linux_3rdparty_bin/recast/librecast.a LumixEngine/external/recast/lib/linux64_gmake/release/librecast.a

mkdir -p LumixEngine/external/physx/lib/linux64_gmake/release
cp lumixengine_linux_3rdparty_bin/physx/*.a LumixEngine/external/physx/lib/linux64_gmake/release/

cd LumixEngine
cd projects
./genie gmake
cd tmp/gmake
make -j
cd ../../../data
../projects/tmp/gmake/bin/Debug/studio