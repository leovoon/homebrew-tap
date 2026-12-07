class VimiumNativeZ < Formula
  desc "Keyboard-driven UI control for macOS (Zig port of VimiumNative)"
  homepage "https://github.com/leovoon/vimium-native-z"
  url "https://github.com/leovoon/vimium-native-z/releases/download/v0.1.1/vimium-native-z-arm64.tar.gz"
  sha256 "638289fae8761ad4aed26de14659801f19be289d58bb0a3705c987ca092bdd55"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "vimium-native-z"
  end

  test do
    assert_match "vimium", shell_output("#{bin}/vimium-native-z help")
  end
end
