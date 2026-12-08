# Written by the release workflow in BiasPay/cli; changes here are overwritten.
class Bias < Formula
  desc "Command-line interface for the Bias payments API"
  homepage "https://biaspay.com/docs"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.2/bias-aarch64-apple-darwin.tar.gz"
      sha256 "6e9bbc081eb41d14f0d82a667477d52019734e8dc140981d909fb61e2f51947c"
    end
    on_intel do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.2/bias-x86_64-apple-darwin.tar.gz"
      sha256 "55ba7195697ce2aaa3896c131cdcf6d6f4d19730fdd009a15dd0e1de5550dbc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.2/bias-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc4ce90a30e0b9f1d217d7435a5a46071d962d461dfbe6116e5483e92ddec5df"
    end
    on_intel do
      url "https://github.com/BiasPay/cli/releases/download/v0.3.2/bias-x86_64-unknown-linux-musl.tar.gz"
      sha256 "149a7636bd147de0f3d4a10b4cf2f483d187dae7bffafd08e7a985047d7455f3"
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
