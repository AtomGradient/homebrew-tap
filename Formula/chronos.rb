# SPDX-License-Identifier: Apache-2.0
class Chronos < Formula
  desc "Local inference and optional continual learning for edge devices"
  homepage "https://atomgradient.com/en/developers"
  version "0.6.15"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.6.15/chronos-sdk-cli-v0.6.15-macos-arm64.tar.gz"
      sha256 "2ae1c4edc1ecbc6387f2dd39be8f68ee8f38c2a6d3b45def8afa239c70ccfa76"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.6.15/chronos-sdk-cli-v0.6.15-linux-arm64.tar.gz"
      sha256 "084ddde07483a5cb7c996d7b16956daf7ef5d384122224b313617b111d511f89"
    else
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.6.15/chronos-sdk-cli-v0.6.15-linux-x86_64.tar.gz"
      sha256 "b21d1f64caf5939b2dbed6cec6555d10bc681ea9974af0c4119f480477ffac83"
    end
  end

  def install
    bin.install "bin/chronos-cli"
    include.install Dir["include/*.h"]
    lib.install Dir["lib/*"].reject { |p| File.directory?(p) }
    (lib/"pkgconfig").install "lib/pkgconfig/chronos-learn.pc", "lib/pkgconfig/chronos-infer.pc"
  end

  test do
    assert_match "0.6.15", shell_output("#{bin}/chronos-cli --version")
    assert_predicate include/"chronos_learn.h", :exist?
    assert_predicate include/"chronos_infer.h", :exist?
    assert_predicate lib/"pkgconfig/chronos-learn.pc", :exist?
    assert_predicate lib/"pkgconfig/chronos-infer.pc", :exist?
  end
end
