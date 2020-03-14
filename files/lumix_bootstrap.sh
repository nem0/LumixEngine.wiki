git clone --depth=1 https://github.com/nem0/LumixEngine.git
git clone --depth=1 https://github.com/nem0/lumixengine_linux_3rdparty_bin.git

mkdir -p LumixEngine/external/cmft/lib/linux64_gmake/release
cp lumixengine_linux_3rdparty_bin/cmft/libcmft.a LumixEngine/external/cmft/lib/linux64_gmake/release/libcmft.a

mkdir -p LumixEngine/external/freetype/lib/linux64_gmake/release
cp lumixengine_linux_3rdparty_bin/freetype/libfreetype.a LumixEngine/external/freetype/lib/linux64_gmake/release/libfreetype.a

mkdir -p LumixEngine/external/luajit/lib/linux64_gmake/release
cp lumixengine_linux_3rdparty_bin/luajit/libluajit.a LumixEngine/external/luajit/lib/linux64_gmake/release/libluajit.a

mkdir -p LumixEngine/external/nvtt/lib/linux64_gmake/release
cp lumixengine_linux_3rdparty_bin/nvtt/*.a LumixEngine/external/nvtt/lib/linux64_gmake/release/

mkdir -p LumixEngine/external/recast/lib/linux64_gmake/release
cp lumixengine_linux_3rdparty_bin/recast/librecast.a LumixEngine/external/recast/lib/linux64_gmake/release/librecast.a

mkdir -p LumixEngine/external/physx/lib/linux64_gmake/release
cp lumixengine_linux_3rdparty_bin/physx/*.a LumixEngine/external/physx/lib/linux64_gmake/release/

cd LumixEngine
cd projects
./genie --static-plugins gmake
cd tmp/gmake
make -j
cd ../../../data
../projects/tmp/gmake/bin/Debug/studio