class Schemacard < Formula
  desc "Self-hosted knowledge service for your databases, served to AI agents over MCP"
  homepage "https://github.com/labdrian-ai/schemacard"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.3.0/schemacard-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "c5d7e2732cc2e9457a875267aaa4229489e1c34e232854d1f39dbd10886dcb2e"
    end
    on_intel do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.3.0/schemacard-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "e2ac591db756d24f55e9edce7c31cc398382dfc1be0f3197ea2a24ccb89ceee7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.3.0/schemacard-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b79d8bb166bff615195064071e323c60cc817ddba90c0bcdc6893c552189ed48"
    end
    on_intel do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.3.0/schemacard-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d117db5384b6fb066e1f9960905534146ddc0a339ebc46b50720a0c20a1b9e82"
    end
  end

  def install
    bin.install "schemacard"
  end

  test do
    assert_match "schemacard #{version}", shell_output("#{bin}/schemacard --version")
    ENV["SCHEMACARD_DB"] = testpath/"schemacard.db"
    ENV["SCHEMACARD_KEY_FILE"] = testpath/"key"
    system bin/"schemacard", "init"
    assert_path_exists testpath/"key"
  end
end
