class AgentEmpireCli < Formula
  desc "Usage tracker for Claude Code, Codex and other coding agents"
  homepage "https://agentempire.codes"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-arm64/-/cli-darwin-arm64-0.8.0.tgz"
      sha256 "97bd654c409f634b8f2e168435f7640ab26a4a02afe9a60ea418ec2fcad36992"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-x64/-/cli-darwin-x64-0.8.0.tgz"
      sha256 "8728e778fb0f84f007120b755da52c9eab1c362a87aa5d9eae889ba4b98e9579"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-arm64/-/cli-linux-arm64-0.8.0.tgz"
      sha256 "e844c1efe945e23e955ab9f628803c5120024f49a9371315085d17abe82ad3c2"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-x64/-/cli-linux-x64-0.8.0.tgz"
      sha256 "9000693b2d75049d2bc20da139a55c691dca7cf69b44cb53f3cf98d9449d1f58"
    end
  end

  def install
    bin.install "bin/agent-empire"
  end

  def caveats
    <<~EOS
      See your usage here:
        agent-empire scan
        agent-empire usage
      To grow your empire, get a code at https://agentempire.codes, then run:
        agent-empire pair YOUR-CODE
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-empire --version")
  end
end
