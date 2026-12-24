# SPDX-License-Identifier: Apache-2.0
class Chronos < Formula
  desc "Local inference and optional continual learning for edge devices"
  homepage "https://atomgradient.com/en/developers"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.7.0/chronos-sdk-cli-v0.7.0-macos-arm64.tar.gz"
      sha256 "1511a18f37c8cc0dd7534f9a57d0e4798e7a7470f9853fde283fbc20f54c6b59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.7.0/chronos-sdk-cli-v0.7.0-linux-arm64.tar.gz"
      sha256 "027d091add2ff68ff844a384ea6af5b635cd70fbc73ba326dcdf8faa825099eb"
    else
      url "https://github.com/AtomGradient/chronos-kit/releases/download/v0.7.0/chronos-sdk-cli-v0.7.0-linux-x86_64.tar.gz"
      sha256 "f6e76972f53cd031b9e74c8f82de1c14df5bc61e99e1c21b0626c3fd0f59da87"
    end
  end

  def install
    bin.install "bin/chronos-cli"
    include.install Dir["include/*.h"]
    lib.install Dir["lib/*"].reject { |p| File.directory?(p) }
    (lib/"pkgconfig").install "lib/pkgconfig/chronos-learn.pc", "lib/pkgconfig/chronos-infer.pc"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/chronos-cli --version")
    assert_predicate include/"chronos_learn.h", :exist?
    assert_predicate include/"chronos_infer.h", :exist?
    assert_predicate lib/"pkgconfig/chronos-learn.pc", :exist?
    assert_predicate lib/"pkgconfig/chronos-infer.pc", :exist?
  end
end
