include("${VCPKG_ROOT_DIR}/triplets/community/arm64-ios.cmake")
set(VCPKG_OSX_DEPLOYMENT_TARGET "12.0")
# The iOS 12 system libc++ lacks std::filesystem, floating-point std::to_chars, etc.
# Use the static LLVM libc++ that the workflow installs in /tmp/libcxx-ios12.
set(VCPKG_C_FLAGS "")
set(VCPKG_CXX_FLAGS "-nostdinc++ -isystem /tmp/libcxx-ios12/include/c++/v1")
set(VCPKG_LINKER_FLAGS "-nostdlib++ /tmp/libcxx-ios12/lib/libc++.a /tmp/libcxx-ios12/lib/libc++abi.a")
set(VCPKG_BUILD_TYPE release)
