#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
 
mkdir ${SCRIPT_DIR}/build
cd ${SCRIPT_DIR}/build
 

NDK_ROOT=/home/akuvox2025/HDD16T/jielong.wang/compile_tools/android-ndk-r21e
ANDROID_ABI=arm64-v8a
MINSDKVERSION=23
INSTALL_DIR=build/output
LIBOPENBLAS=/home/akuvox2025/HDD16T/jielong.wang/vector_db_for_android/OpenBLAS/build/lib/libopenblas.a


cmake \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_TOOLCHAIN_FILE=${NDK_ROOT}/build/cmake/android.toolchain.cmake \
    -DANDROID_ABI=${ANDROID_ABI} \
    -DANDROID_NDK=${NDK_ROOT} \
    -DANDROID_PLATFORM=android-${MINSDKVERSION} \
    -DCMAKE_ANDROID_ARCH_ABI=${ANDROID_ABI} \
    -DCMAKE_ANDROID_NDK=${NDK_ROOT} \
    -DCMAKE_SYSTEM_NAME=Android \
    -DANDROID_STL=c++_static \
    -DFAISS_ENABLE_GPU=OFF \
    -DFAISS_ENABLE_PYTHON=OFF \
    -DBUILD_TESTING=OFF \
    -DBUILD_SHARED_LIBS=ON \
    -DBLA_VENDOR=OpenBLAS \
    -DCMAKE_INSTALL_PREFIX=${INSTALL_DIR} \
    -DMKL_LIBRARIES=${LIBOPENBLAS} \
    -DCMAKE_CXX_FLAGS_RELEASE="-s"  \
    ..
if [ $? -ne 0 ]; then
    echo "ERROR: cmake failed"
    exit 1
fi


make -j16
make install
# ninja
# if [ $? -ne 0 ]; then
#     echo "ERROR: build failed"
#     exit 1
# fi
 