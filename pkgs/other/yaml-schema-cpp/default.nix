{
  stdenv,
  fetchFromGitHub,
  cmake,
  eigen_3_4_0,
  yaml-cpp,
  # gtest,
  boost,
}:

stdenv.mkDerivation {
  pname = "yaml-schema-cpp";
  version = "0.0.0";

  src = fetchFromGitHub {
    owner = "joanvallve";
    repo = "yaml-schema-cpp";
    rev = "24623cc5c4a5acb63dea9581ebcd84601bac1da1";
    hash = "sha256-NQe+BDww2K6CaH11j149XhLjkOXUOo6odQW3WfyJFo8=";

  };
  hardeningDisable = [ "all" ];

  preConfigure = ''
    cmakeFlagsArray+=( -DCMAKE_CXX_FLAGS="-O3 -march=x86-64-v3 -mtune=icelake-client -flto  -funroll-loops -fprefetch-loop-arrays" -DBUILD_TESTS=OFF)
  '';
  cmakeFlags = [
    "-DBUILD_TESTS=OFF"
  ];

  nativeBuildInputs = [
    cmake
    eigen_3_4_0
    yaml-cpp
    boost
    # gtest
  ];

}
