# SPDX-License-Identifier: Apache-2.0
class Chronos < Formula
  desc "Local inference and optional continual learning for edge devices"
  homepage "https://atomgradient.com/en/developers"
  version "0.6.17"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.6.17/chronos-sdk-cli-v0.6.17-macos-arm64.tar.gz"
      sha256 "e8bf1e1795f9aab0c8b61705a0bc16ce65da3f405886d8a0f10adb95969b748f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.6.17/chronos-sdk-cli-v0.6.17-linux-arm64.tar.gz"
      sha256 "38b9bb1a22b3e77960ac20dd5511dec2660fa085eb5238fe0e2407a16b459166"
    else
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.6.17/chronos-sdk-cli-v0.6.17-linux-x86_64.tar.gz"
      sha256 "c3b17bf57384c68798a2e1bf7d5b437fb230ded19a73f22c33acdda4102282c0"
    end
  end

  def install
    bin.install "bin/chronos-cli"
    include.install Dir["include/*.h"]
    lib.install Dir["lib/*"].reject { |p| File.directory?(p) }
    (lib/"pkgconfig").install "lib/pkgconfig/chronos-learn.pc", "lib/pkgconfig/chronos-infer.pc"
  end

  test do
    assert_match "0.6.17", shell_output("#{bin}/chronos-cli --version")
    assert_predicate include/"chronos_learn.h", :exist?
    assert_predicate include/"chronos_infer.h", :exist?
    assert_predicate lib/"pkgconfig/chronos-learn.pc", :exist?
    assert_predicate lib/"pkgconfig/chronos-infer.pc", :exist?
  end
end
