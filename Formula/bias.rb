# Written by the release workflow in BiasPay/cli; changes here are overwritten.
class Bias < Formula
  desc "Command-line interface for the Bias payments API"
  homepage "https://biaspay.com/docs"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.1/bias-aarch64-apple-darwin.tar.gz"
      sha256 "fad47c5a0043d97067c6bea80e721f9bafe4839793e552690bfaa0e6c28e7201"
    end
    on_intel do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.1/bias-x86_64-apple-darwin.tar.gz"
      sha256 "76ed4adc74b5803052d2ce291abd9a174f740e7bc478ea63a5291ef50d87b996"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.1/bias-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1d1e6be0f06712b706d59ddca1a00a9b2cfc55f46d707dbdcd95f1820cb8a312"
    end
    on_intel do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.1/bias-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8a5fc6cfd488dc9d22e57be2f8caff54d3bfd4866a8a9aff70179893e70ab9ba"
    end
  end

  def install
    bin.install "bias"
    generate_completions_from_executable(bin/"bias", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bias version")
  end
end
