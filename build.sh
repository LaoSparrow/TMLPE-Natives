#!/bin/bash

echo 'Suggested Java Version: 17.0.16'
echo 'Remember to set your $ANDROID_NDK_HOME !!!'

rm -rf ./out
mkdir -p ./out

pushd ./TMLPE-SDL2DroidSharp-Java
rm -rf ./app/build 
./gradlew build
cp ./app/build/outputs/aar/org.libsdl.app-release.aar ../out
popd

pushd ./TMLPE-SDL2
rm -rf ./release
cmake -B release -G Ninja . -DCMAKE_BUILD_TYPE=Release -DCMAKE_TOOLCHAIN_FILE=$ANDROID_NDK_HOME/build/cmake/android.toolchain.cmake -DANDROID_ABI=arm64-v8a -DANDROID_NDK=$ANDROID_NDK_HOME -DANDROID_PLATFORM=android-21
ninja -C release
cp ./release/libSDL2.so ../out

# for later use
cp ./release/include-config-release/SDL2/* ./release/include/SDL2/ 
popd

SDL_BUILD_DIR="$(realpath ./TMLPE-SDL2/release)"

pushd ./FNA3D
rm -rf ./release
cmake -B release -G Ninja . -DCMAKE_BUILD_TYPE=Release -DSDL2_INCLUDE_DIRS="$SDL_BUILD_DIR/include/SDL2" -DSDL2_LIBRARIES="$SDL_BUILD_DIR/libSDL2.so" -DBUILD_SDL3=OFF -DCMAKE_TOOLCHAIN_FILE=$ANDROID_NDK_HOME/build/cmake/android.toolchain.cmake -DANDROID_ABI=arm64-v8a -DANDROID_NDK=$ANDROID_NDK_HOME -DANDROID_PLATFORM=android-21
ninja -C release
cp ./release/libFNA3D.so ../out
popd

pushd ./FAudio
rm -rf ./release
cmake -B release -G Ninja . -DCMAKE_BUILD_TYPE=Release -DSDL2_INCLUDE_DIRS="$SDL_BUILD_DIR/include/SDL2" -DSDL2_LIBRARIES="$SDL_BUILD_DIR/libSDL2.so" -DBUILD_SDL3=OFF -DCMAKE_TOOLCHAIN_FILE=$ANDROID_NDK_HOME/build/cmake/android.toolchain.cmake -DANDROID_ABI=arm64-v8a -DANDROID_NDK=$ANDROID_NDK_HOME -DANDROID_PLATFORM=android-21
ninja -C release
cp ./release/libFAudio.so ../out
popd
