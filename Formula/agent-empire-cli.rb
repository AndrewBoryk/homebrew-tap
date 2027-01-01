class AgentEmpireCli < Formula
  desc "Usage tracker for Claude Code, Codex and other coding agents"
  homepage "https://agentempire.codes"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-arm64/-/cli-darwin-arm64-0.9.0.tgz"
      sha256 "8798f9b23b276d9a24db8e39bacb233d2224c093a60655e1207730eea6a0e344"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-x64/-/cli-darwin-x64-0.9.0.tgz"
      sha256 "fed5b6bad580738f39da3d0510622e473a08212a258c8d19d34d66c3b95a8440"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-arm64/-/cli-linux-arm64-0.9.0.tgz"
      sha256 "324f37b3d0645c6c5798a2bf15d79a2e5d5f925449d95b4c9edb0942fa23f6fc"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-x64/-/cli-linux-x64-0.9.0.tgz"
      sha256 "e1f05cd77e5d05fae449ea1fad4efe69802080fcc8c335d55af3899c5f67bc53"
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
