class Gwire < Formula
  desc "Zero-plugin Gradle MCP server, static dependency debugger, and offline UI"
  homepage "https://github.com/LouisLou2/gwire"
  url "https://github.com/LouisLou2/gwire/releases/download/v0.1.0/gwire-0.1.0.tar.gz"
  sha256 "af7b960c209929cacb345a5e7bb6cb728c91a796a8068828756e8432c5d3a507"
  license "GPL-3.0-only"

  depends_on "openjdk@21"

  def install
    libexec.install Dir["*"]
    (bin/"gwire").write_env_script libexec/"bin/gwire",
      JAVA_HOME: Formula["openjdk@21"].opt_prefix
  end

  test do
    assert_match "gwire v", shell_output("#{bin}/gwire version")
  end
end
