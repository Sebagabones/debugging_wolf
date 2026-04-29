{
  lib,
  stdenv,
  fetchurl,
  blas,
  cmake,
  eigen,
  gflags,
  glog,
  suitesparse,
  metis,
  enableStatic ? stdenv.hostPlatform.isStatic,
  withBlas ? true,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "ceres-solver";
  version = "2.2.0";

  src = fetchurl {
    url = "http://ceres-solver.org/ceres-solver-${finalAttrs.version}.tar.gz";
    sha256 = "sha256-SLIwKnmG7OFyiYR3w7zW3rj7XPGbMye8SZaarUzt6C0=";
  };

  outputs = [
    "out"
    "dev"
  ];
  hardeningDisable = [ "all" ];

  # The Basel BUILD file conflicts with the cmake build directory on
  # case-insensitive filesystems, eg. darwin.
  preConfigure = ''
    rm BUILD
    cmakeFlagsArray+=( -DCMAKE_CXX_FLAGS="-O3 -march=x86-64-v3 -mtune=icelake-client -flto  -funroll-loops -fprefetch-loop-arrays")
  '';

  nativeBuildInputs = [ cmake ];
  # buildInputs = ;
  propagatedBuildInputs = [
    eigen
    glog
  ]
  ++ lib.optionals withBlas [
    blas
    suitesparse
    metis
  ];

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Release"
    "-DGFLAGS=OFF"
    "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}"
  ];

  # doCheck = runTests;
  #
  # checkTarget = "test";

  meta = {
    description = "C++ library for modeling and solving large, complicated optimization problems";
    license = lib.licenses.bsd3;
    homepage = "http://ceres-solver.org";
    maintainers = with lib.maintainers; [ giogadi ];
    platforms = lib.platforms.unix;
  };
})
