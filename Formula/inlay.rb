class Inlay < Formula
  desc "Run and embed interactive SwiftUI and UIKit previews"
  homepage "https://github.com/gomminjae/inlay"
  url "https://github.com/gomminjae/inlay/releases/download/v0.1.0/inlay-0.1.0-arm64-macos.tar.gz"
  version "0.1.0"
  sha256 "a34cbf60cdd0088885cc52e10fea556542ca6d2402699b76855cf85d3eb92c11"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "node"
  depends_on "python@3.14"

  def install
    libexec.install "bin", "share"
    paths = [Formula["node"].opt_bin, Formula["python@3.14"].opt_libexec/"bin", "$PATH"]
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
    assert_match "--base-url", shell_output("#{bin}/inlay studio --help")
  end
end
