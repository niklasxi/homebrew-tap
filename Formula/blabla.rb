class Blabla < Formula
  desc "Install C++ libraries and build CMake projects on macOS"
  homepage "https://github.com/niklasxi/blabla"
  url "https://github.com/niklasxi/blabla/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e25f5a937bb706c6e5412a401a5ee0b4dd2f3c330c8c85588f23e6ae29ee667d"
  license "MIT"

  depends_on "cmake"
  depends_on :macos

  resource "tomlplusplus" do
    url "https://github.com/marzer/tomlplusplus/archive/refs/tags/v3.4.0.tar.gz"
    sha256 "8517f65938a4faae9ccf8ebb36631a38c1cadfb5efa85d9a72e15b9e97d25155"
  end

  def install
    resource("tomlplusplus").stage buildpath/"tomlplusplus"
    system "cmake", "-S", ".", "-B", "build",
                    "-DFETCHCONTENT_SOURCE_DIR_TOMLPLUSPLUS=#{buildpath}/tomlplusplus",
                    *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    system bin/"blabla", "init", "hello"
    cd "hello" do
      assert_match "Hello from hello!", shell_output("#{bin}/blabla run")
    end
  end
end
