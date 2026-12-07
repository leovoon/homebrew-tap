class VimiumNativeZ < Formula
  desc "Keyboard-driven UI control for macOS (Zig port of VimiumNative)"
  homepage "https://github.com/leovoon/vimium-native-z"
  url "https://github.com/leovoon/vimium-native-z/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "f794acef59b6b6e924d58a5eedae8498d727e845b20d31af95047df6329f6178"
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
