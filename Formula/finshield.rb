class Finshield < Formula
  desc "OS-level sandbox for local AI agent execution"
  homepage "https://finshield.finogeeks.club/en/"
  version "0.11.90"
  license :cannot_represent

  depends_on "zstd" => :build

  # The v0.12.2 release bundle reuses CLI 0.11.90 on Unix.
  on_macos do
    on_arm do
      url "https://github.com/finogeeks/finsafe/releases/download/v0.12.2/finshield-0.12.2-macos-arm64.tar.zst"
      sha256 "f346fba53d3d2200c3928362a89cfa1c369b73a1e150f7fd8b9355215ae974e9"
    end
    on_intel do
      url "https://github.com/finogeeks/finsafe/releases/download/v0.12.2/finsafe-v0.12.2-x86_64-apple-darwin.tar.zst"
      sha256 "7bf4ac94fe21b1505c261669be52b64773c90daf9ffdfc0022c51eb5d5964e35"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    depends_on "bubblewrap"
    on_intel do
      url "https://github.com/finogeeks/finsafe/releases/download/v0.12.2/finshield-0.12.2-linux-x64.tar.zst"
      sha256 "58975d01b482d5395c5466aaf6d23c33bc358bd878fd33ab1546fbbe5f90959b"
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
