class AgentEmpireCli < Formula
  desc "Usage tracker for Claude Code, Codex and other coding agents"
  homepage "https://agentempire.codes"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-arm64/-/cli-darwin-arm64-0.7.0.tgz"
      sha256 "cee78a10044ce56e1631566eecf2f83b1c7493ab89cc96a27b033d6d1fbb2c0c"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-x64/-/cli-darwin-x64-0.7.0.tgz"
      sha256 "7fc711b1ce4198f1066626ad4827ca69abc81cf5e2b6585bbf0f399cdc60e549"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-arm64/-/cli-linux-arm64-0.7.0.tgz"
      sha256 "871a8a11a6335eadf59bf06d258bf265d78a6c5ff863e5d7e55bedc32548210b"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-x64/-/cli-linux-x64-0.7.0.tgz"
      sha256 "0c3460427078cd7b6fc765289aa4bc1a9a3975d9152de2ff5929f05d1bcb3ab8"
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
