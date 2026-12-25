class AgentEmpireCli < Formula
  desc "Usage tracker for Claude Code, Codex and other coding agents"
  homepage "https://agentempire.codes"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-arm64/-/cli-darwin-arm64-0.6.0.tgz"
      sha256 "112d39fc2d940493ff3d64284687afa6d94de40adacab30cf96ed9b38eae4891"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-x64/-/cli-darwin-x64-0.6.0.tgz"
      sha256 "7a023e6b5016d3a00c1261ef65459a570243aa1085232d29d1a41be4c20de794"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-arm64/-/cli-linux-arm64-0.6.0.tgz"
      sha256 "d521d2e6983723b8fc38fa73320bd280854761aabc6f2f37b3c0d5cd646c7dfe"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-x64/-/cli-linux-x64-0.6.0.tgz"
      sha256 "8326dae5e6e7387626dff0ce1f40c2f5e438feb3bd6fff9ddc83c1dd5ee5b809"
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
