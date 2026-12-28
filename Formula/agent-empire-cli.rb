class AgentEmpireCli < Formula
  desc "Usage tracker for Claude Code, Codex and other coding agents"
  homepage "https://agentempire.codes"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-arm64/-/cli-darwin-arm64-0.6.1.tgz"
      sha256 "ad1e194c991a3915d995ff33e7329c920b337bb12a51ca326cda4c18731ababb"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-darwin-x64/-/cli-darwin-x64-0.6.1.tgz"
      sha256 "a70ac271757c194f0888e8414f825848c36ce8e0a8b9c01708c66daeb698c41a"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-arm64/-/cli-linux-arm64-0.6.1.tgz"
      sha256 "fca9b1b121a2094a785eaa6c7f379bdbaef8e8df9ed3cab081d308078b1e1395"
    end
    on_intel do
      url "https://registry.npmjs.org/@agent-empire/cli-linux-x64/-/cli-linux-x64-0.6.1.tgz"
      sha256 "1fd1a33c59f1f368d75238bd06b5fa0121d3008417ea388209654a1506f94c32"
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
