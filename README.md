# mcview for Flathub








# build
```
git clone -b base --recurse-submodules https://github.com/chrisalexdev/mcview
cd mcview
ln -s CMake cmake
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j$(nproc)
```
```
cd mcview/build/mcview_artefacts/Release/
./mcview 
```
```
GIT_LFS_SKIP_SMUDGE=1 flatpak-builder --force-clean --user --install-deps-from=flathub --install ../mcview/flatpak io.github.kbinani.mcview.yml
```
