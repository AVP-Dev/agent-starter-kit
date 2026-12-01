class Agentik < Formula
  desc "Agent Starter Kit project onboarding and engineering guidance"
  homepage "https://github.com/AVP-Dev/agent-starter-kit"
  head "https://github.com/AVP-Dev/agent-starter-kit.git", branch: "dev"
  license "MIT"
  depends_on "bash"
  depends_on "git"
  depends_on "jq"

  def install
    libexec.install "AGENTS.md", ".gitignore", "docs", "scripts", "distribution"
    (libexec/"distribution/global/agentik.sh").chmod(0755)
    (bin/"agentik").write <<~SH
      #!/bin/sh
      exec "#{Formula["bash"].opt_bin}/bash" "#{libexec}/distribution/global/agentik.sh" "$@"
    SH
    (bin/"agentik").chmod(0755)
  end

  def caveats
    "Run agentik setup to select your coding agents. After an upgrade, run agentik refresh."
  end

  test do
    assert_match "State: unconfigured", shell_output("#{bin}/agentik status")
    assert_match "Usage: agentik", shell_output("#{bin}/agentik help")
  end
end
