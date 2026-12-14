class Finshield < Formula
  desc "OS-level sandbox for local AI agent execution"
  homepage "https://finshield.finogeeks.club/en/"
  version "0.11.90"
  license :cannot_represent

  # The v0.12.2 release bundle reuses CLI 0.11.90 on Unix.
  # The tap recompresses the identical tar payload as gzip for dependency-free extraction.
  on_macos do
    on_arm do
      url "https://github.com/finogeeks/homebrew-tap/releases/download/cli-0.11.90/finshield-0.11.90-macos-arm64.tar.gz"
      sha256 "3b88c15c23203955b26341947b0fbf33cf598d9003a1b6d93f9f79f685c551fc"
    end
    on_intel do
      url "https://github.com/finogeeks/homebrew-tap/releases/download/cli-0.11.90/finshield-0.11.90-macos-x64.tar.gz"
      sha256 "9b537098a49b9990dc1cbf38638ec4cb0532be195b5ea4257ab876c22790a8ab"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    depends_on "bubblewrap"
    on_intel do
      url "https://github.com/finogeeks/homebrew-tap/releases/download/cli-0.11.90/finshield-0.11.90-linux-x64.tar.gz"
      sha256 "d78e49d130a9edd3c156815abe4669e7281dea22af7d65897c24f60c0fa22e6d"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"finsafe"
  end

  def caveats
    <<~EOS
      The command is finsafe. This package contains the Personal CLI.
      The v0.12.2 release bundle reuses CLI 0.11.90 on Unix.
      Linux helper setup and cgroup delegation need the documented host setup.
      Protection depends on the platform and effective policy.
      See https://finshield.finogeeks.club/en/overview/linux-macos.html
    EOS
  end

  test do
    assert_match "0.11.90", shell_output("#{bin}/finsafe --version")
    assert_match "run", shell_output("#{bin}/finsafe --help")
    metadata = JSON.parse((libexec/"artifact-capability.json").read)
    assert_equal "cli", metadata.fetch("kind")
    assert_equal "tier1-only", metadata.fetch("profile")
    if OS.linux?
      %w[finsafe-helper finsafe-supervisor finsafe-landlock-shim finsafe-denial-reader].each do |name|
        assert_predicate libexec/name, :executable?
      end
    end
  end
end
