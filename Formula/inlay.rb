class Inlay < Formula
  desc "Run and embed interactive SwiftUI, UIKit, and Expo previews"
  homepage "https://github.com/gomminjae/inlay"
  url "https://github.com/gomminjae/inlay/releases/download/v0.3.0/inlay-0.3.0-arm64-macos.tar.gz"
  version "0.3.0"
  sha256 "59e6eb7a4be1bec7e0fcf0dca8d4fbf49d79ea8558a896524f5e19f09d1a6307"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "node"
  depends_on "python@3.14"

  def install
    libexec.install "bin", "share"
    python_bin = Formula["python@3.14"].opt_libexec/"bin"
    paths = [python_bin, "$PATH", Formula["node"].opt_bin]
    (bin/"inlay").write_env_script libexec/"bin/inlay", PATH: paths.join(":")
  end

  def caveats
    <<~EOS
      Install the Swift.org 6.4.3 toolchain if you don't already have it.
      https://www.swift.org/install/macos/

      Set up the Swift WebAssembly SDK and start the studio.

        inlay setup
        inlay studio
    EOS
  end

  test do
    assert_equal "inlay #{version}", shell_output("#{bin}/inlay --version").strip
    studio_help = with_env(PATH: bin.to_s) do
      shell_output("#{bin}/inlay studio --help")
    end
    assert_match "--base-url", studio_help
    assert_match "--pages", studio_help
  end
end
