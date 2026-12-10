# Written by the release workflow in BiasPay/cli; changes here are overwritten.
class Bias < Formula
  desc "Command-line interface for the Bias payments API"
  homepage "https://biaspay.com/docs"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.3/bias-aarch64-apple-darwin.tar.gz"
      sha256 "4776c3296b8b3563ab9edb88a9573e1458eafa173ecf724cdd9422ea2a5b725c"
    end
    on_intel do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.3/bias-x86_64-apple-darwin.tar.gz"
      sha256 "aacca473d33d6c8f5fa12f72e274e5310e9fa093a9fc767779f01f46bc6ea9c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.3/bias-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b502cc6f2293865c55d53cfbb83ef9af0d7c3f325698c07a51b12a4d0da049b4"
    end
    on_intel do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.3/bias-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7be434818f2c181199eff5ab43cd48d2f458ecc3919703d21d2cfbc3b70b0530"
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
