# SPDX-License-Identifier: Apache-2.0
class Chronos < Formula
  desc "Local inference and optional continual learning for edge devices"
  homepage "https://atomgradient.com/en/developers"
  version "0.6.16"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.6.16/chronos-sdk-cli-v0.6.16-macos-arm64.tar.gz"
      sha256 "6a0614e9205072fd3db53c1dd2f9fda8b725f25e845eb05696280eef573966c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.6.16/chronos-sdk-cli-v0.6.16-linux-arm64.tar.gz"
      sha256 "2e5ead6eee0f8e0084e997ab93927b52a56ed4335282a8bbec7e72f2682483a1"
    else
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.6.16/chronos-sdk-cli-v0.6.16-linux-x86_64.tar.gz"
      sha256 "7fb02e3f3c3e7023f0afec2b21a48c0f55ea4732fca9555e58c328e0780afa73"
    end
  end

  def install
    bin.install "bin/chronos-cli"
    include.install Dir["include/*.h"]
    lib.install Dir["lib/*"].reject { |p| File.directory?(p) }
    (lib/"pkgconfig").install "lib/pkgconfig/chronos-learn.pc", "lib/pkgconfig/chronos-infer.pc"
  end

  test do
    assert_match "0.6.16", shell_output("#{bin}/chronos-cli --version")
    assert_predicate include/"chronos_learn.h", :exist?
    assert_predicate include/"chronos_infer.h", :exist?
    assert_predicate lib/"pkgconfig/chronos-learn.pc", :exist?
    assert_predicate lib/"pkgconfig/chronos-infer.pc", :exist?
  end
end
