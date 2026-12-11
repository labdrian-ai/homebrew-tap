class Schemacard < Formula
  desc "Self-hosted knowledge service for your databases, served to AI agents over MCP"
  homepage "https://github.com/labdrian-ai/schemacard"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.2.0/schemacard-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "3bafcdae02a700c0effab2aca450e37d1168df4172f17aeb905412c0014be088"
    end
    on_intel do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.2.0/schemacard-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7cafc89811bae9ce81316bddad7a870b59c4d5ef786ae72c077ab154416d5bd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.2.0/schemacard-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b4dc1fcfa92887b1816ef248a184b99d61fd87571365a76aaace8022943a77c"
    end
    on_intel do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.2.0/schemacard-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ff0b3c07ec6df8ee149b8cb7c9e5580b0fd25c8f7f97084d122f6e6a522c7597"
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
