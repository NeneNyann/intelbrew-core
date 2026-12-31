class AklompBase64 < Formula
  desc "Fast Base64 stream encoder/decoder in C99, with SIMD acceleration"
  homepage "https://github.com/aklomp/base64"
  url "https://github.com/aklomp/base64/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "2e84a02a0119c0c5baf0cd73e4b35ee5cd8878dca57309442ef21b0a8349660a"
  license "BSD-2-Clause"
  compatibility_version 1

  bottle do
    root_url "https://github.com/NeneNyann/intelbrew-core/releases/download/aklomp-base64-0.6.0-baba48ae5a9359b571d4e6703"
    sha256 cellar: :any, sequoia: "99ace6505f97a6279c973ba6991f72eb2e8d3a670a21d43e5523132ce65c7053"
  end

  depends_on "cmake" => :build

  conflicts_with "base64", because: "both install `base64` binaries"

  deny_network_access!

  def install
    system "cmake", "-S", ".", "-B", "build",
                    "-DBUILD_SHARED_LIBS=ON",
                    "-DCMAKE_INSTALL_RPATH=#{rpath}",
                    *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_equal "aGVsbG8=", pipe_output(bin/"base64", "hello", 0).strip
  end
end
