class Gwire < Formula
  desc "Zero-plugin Gradle MCP server, static dependency debugger, and offline UI"
  homepage "https://github.com/LouisLou2/gwire"
  url "https://github.com/LouisLou2/gwire/releases/download/v0.1.0/gwire-0.1.0.tar.gz"
  sha256 "f31c2c1f4b501960cfc00f8a2784054c097f718d79262c6602f1b26092bbadcd"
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
