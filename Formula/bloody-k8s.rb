class BloodyK8s < Formula
  desc "Fast, native Kubernetes TUI written in Blood with incident diagnostics, triage, and GitOps control"
  homepage "https://github.com/samueltorres/bloody-k8s"
  version "0.1.1"
  license "MIT"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/samueltorres/bloody-k8s/releases/download/v0.1.1/bloody-k8s-v0.1.1-darwin-arm64.tar.gz"
      sha256 "1437d5a7501a174e756a325976173a6f073cee197706c2f05a61795570c35046"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/samueltorres/bloody-k8s/releases/download/v0.1.1/bloody-k8s-v0.1.1-linux-x86_64.tar.gz"
      sha256 "96dc14dddb5d2f53278902947099622d4b34a8f8f04804f835b44fd3d7f01ddb"
    end
    on_arm do
      url "https://github.com/samueltorres/bloody-k8s/releases/download/v0.1.1/bloody-k8s-v0.1.1-linux-arm64.tar.gz"
      sha256 "5cc039c88c92f83fab5dbbe790b8bb6351abf2baa9c2477f857b8c1e5dbf833c"
    end
  end

  def install
    bin.install "bloody-k8s"
    prefix.install "README.md", "LICENSE"
  end

  test do
    assert_match "bloody-k8s", shell_output("#{bin}/bloody-k8s --help")
  end
end
