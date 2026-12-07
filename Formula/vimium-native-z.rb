class VimiumNativeZ < Formula
  desc "Keyboard-driven UI control for macOS (Zig port of VimiumNative)"
  homepage "https://github.com/leovoon/vimium-native-z"
  url "https://github.com/leovoon/vimium-native-z/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3fd83dc0bb0613b70a906bf72e1c407c2eb9d5c4c187dd76f345e41bf698817e"
  license "MIT"

  depends_on :macos
  depends_on "zig" => :build

  def install
    system "zig", "build", "-Doptimize=ReleaseFast"
    bin.install "zig-out/bin/vimium-native" => "vimium-native-z"
  end

  test do
    assert_match "vimium", shell_output("#{bin}/vimium-native-z help")
  end
end
