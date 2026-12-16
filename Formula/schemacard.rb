class Schemacard < Formula
  desc "Self-hosted knowledge service for your databases, served to AI agents over MCP"
  homepage "https://github.com/labdrian-ai/schemacard"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.4.0/schemacard-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "89551a4f59ee0602a1d10a2aae4e6a06b1ea0a44a998053b065ca8893f486215"
    end
    on_intel do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.4.0/schemacard-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "d76d3d63a994ac47dcf9798210dc086c431ad8df0122bc483b26bf6b556a2311"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.4.0/schemacard-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "77f258fe7dac4e4b4094de426bdd59b781fa7ddb45661bdd65947c86624c1f5f"
    end
    on_intel do
      url "https://github.com/labdrian-ai/schemacard/releases/download/v0.4.0/schemacard-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d4dbff498ecd2953af9ea370a7fac03f0047e08264735dc9dcf00e3fc36189dc"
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
