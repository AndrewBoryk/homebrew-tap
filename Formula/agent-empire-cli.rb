class AgentEmpireCli < Formula
  desc "Usage tracker for Claude Code, Codex and other coding agents"
  homepage "https://agentempire.codes"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-arm64/-/cli-darwin-arm64-0.9.1.tgz"
      sha256 "e64a8cccc680e5d0dea50d74ea2eff1a2409cad0e756f359f36c10c28dc337b9"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-x64/-/cli-darwin-x64-0.9.1.tgz"
      sha256 "882833e43053a87ba6fa01f89fa931830ddb855f4d3fa4e7a5a3f66d2a7eb426"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-arm64/-/cli-linux-arm64-0.9.1.tgz"
      sha256 "655989bb7626080a6aea24bf13e850a9bbe9add331e8236f72fea59fdb423dbd"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-x64/-/cli-linux-x64-0.9.1.tgz"
      sha256 "c3f9840c67b9a10558020a153b4a137b3a3dac2637040ccfef8f8469bbcf4b5f"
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
