if(TARGET_CPU STREQUAL "i686")
    # SVT-AV1 omits the AVX-512 objects on 32-bit x86.
    set(svtav1_avx512_option -DENABLE_AVX512=OFF)
endif()

ExternalProject_Add(svtav1
    GIT_REPOSITORY https://github.com/AOMediaCodec/SVT-AV1.git
    SOURCE_DIR ${SOURCE_LOCATION}
    GIT_CLONE_FLAGS "--filter=tree:0"
    UPDATE_COMMAND ""
    GIT_REMOTE_NAME origin
    GIT_TAG main
    CONFIGURE_COMMAND ${EXEC} CONF=1 cmake -H<SOURCE_DIR> -B<BINARY_DIR>
        -G Ninja
        -DCMAKE_BUILD_TYPE=Release
        -DCMAKE_TOOLCHAIN_FILE=${TOOLCHAIN_FILE}
        -DCMAKE_INSTALL_PREFIX=${MINGW_INSTALL_PREFIX}
        -DCMAKE_FIND_ROOT_PATH=${MINGW_INSTALL_PREFIX}
        -DBUILD_SHARED_LIBS=OFF
        -DBUILD_TESTING=OFF
        -DBUILD_ENC=ON
        -DSVT_AV1_LTO=OFF
        -DBUILD_APPS=OFF
        ${svtav1_avx512_option}
        -DCMAKE_C_FLAGS='${CMAKE_C_FLAGS} -Dav1_cospi_arr_s32_data=svtav1_av1_cospi_arr_s32_data
                         -Dav1_fwd_txfm2d_16x16_avx512=svtav1_av1_fwd_txfm2d_16x16_avx512
                         -Dav1_fwd_txfm2d_32x32_avx512=svtav1_av1_fwd_txfm2d_32x32_avx512
                         -Dav1_fwd_txfm2d_64x64_avx512=svtav1_av1_fwd_txfm2d_64x64_avx512
                         -Dav1_fwd_txfm2d_32x64_avx512=svtav1_av1_fwd_txfm2d_32x64_avx512
                         -Dav1_fwd_txfm2d_64x32_avx512=svtav1_av1_fwd_txfm2d_64x32_avx512
                         -Dav1_fwd_txfm2d_16x64_avx512=svtav1_av1_fwd_txfm2d_16x64_avx512
                         -Dav1_fwd_txfm2d_64x16_avx512=svtav1_av1_fwd_txfm2d_64x16_avx512
                         -Dav1_fwd_txfm2d_16x32_avx512=svtav1_av1_fwd_txfm2d_16x32_avx512
                         -Dav1_fwd_txfm2d_32x16_avx512=svtav1_av1_fwd_txfm2d_32x16_avx512'
    BUILD_COMMAND ${EXEC} ninja -C <BINARY_DIR>
    INSTALL_COMMAND ${EXEC} ninja -C <BINARY_DIR> install
    LOG_DOWNLOAD 1 LOG_UPDATE 1 LOG_CONFIGURE 1 LOG_BUILD 1 LOG_INSTALL 1
)

force_rebuild_git(svtav1)
cleanup(svtav1 install)
