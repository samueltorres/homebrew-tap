class BloodyK8s < Formula
  desc "Fast, native Kubernetes TUI written in Blood with incident diagnostics, triage, and GitOps control"
  homepage "https://github.com/samueltorres/bloody-k8s"
  version "0.2.0"
  license "MIT"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/samueltorres/bloody-k8s/releases/download/v0.2.0/bloody-k8s-v0.2.0-darwin-arm64.tar.gz"
      sha256 "8522c0d416eba690aa6bcd1a7c119a6cf2edffb2ab7f2243e0a80f65e71135a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/samueltorres/bloody-k8s/releases/download/v0.2.0/bloody-k8s-v0.2.0-linux-x86_64.tar.gz"
      sha256 "34ed68761b8663500e4d5b392605b97d26993e7958e94f5306dbd59ad63eec0b"
    end
    on_arm do
      url "https://github.com/samueltorres/bloody-k8s/releases/download/v0.2.0/bloody-k8s-v0.2.0-linux-arm64.tar.gz"
      sha256 "915fbed8ae9c9c0ad7c1c7ae07e6bf5db51203de5d9ea049a5f40a7ebd63f4e6"
    end
  end

  def install
    bin.install "bloody-k8s"
    prefix.install "README.md", "LICENSE"
  end

  test do
    assert_match "bloody-k8s 0.2.0", shell_output("#{bin}/bloody-k8s --version")
  end
end
