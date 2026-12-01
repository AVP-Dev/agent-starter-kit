class Agentik < Formula
  desc "Agent Starter Kit project onboarding and engineering guidance"
  homepage "https://github.com/AVP-Dev/agent-starter-kit"
  head "https://github.com/AVP-Dev/agent-starter-kit.git", branch: "dev"
  license "MIT"
  depends_on "bash"
  depends_on "git"

  def install
    libexec.install "AGENTS.md", ".gitignore", "docs", "scripts", "distribution"
    (libexec/"distribution/global/agentik.sh").chmod(0755)
    (bin/"agentik").write_exec_script libexec/"distribution/global/agentik.sh"
  end

  def caveats
    "Run agentik setup to select your coding agents. Existing instructions are preserved."
  end

  test do
    assert_match "State: unconfigured", shell_output("#{bin}/agentik status #{testpath}")
    assert_match "Usage: agentik", shell_output("#{bin}/agentik help")
  end
end
