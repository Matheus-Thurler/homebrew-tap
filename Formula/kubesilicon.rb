# frozen_string_literal: true

# Installs the kubesilicond daemon and the kubesilicon client.
class Kubesilicon < Formula
  desc "Linux VMs and Apple GPU jobs on a Mac, declared as Kubernetes objects"
  homepage "https://github.com/Matheus-Thurler/KubeSilicon"
  url "https://github.com/Matheus-Thurler/KubeSilicon/releases/download/v0.6.0/kubesilicon-v0.6.0-darwin-arm64.tar.gz"
  sha256 "888dbb50fba197f6422ae8475273d381dc7297ac79e7fbbe0cfed56ca55196b2"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "qemu" # qemu-img converts the VM images
  depends_on "uv" # the Python environment of a SiliconJob

  def install
    bin.install "kubesilicond", "kubesilicon"
  end

  def caveats
    <<~EOS
      Add the SiliconVM and SiliconJob types to your cluster, then start the daemon:
        kubectl --context CONTEXT apply -f https://github.com/Matheus-Thurler/KubeSilicon/releases/download/v0.6.0/crds.yaml
        kubesilicond -context CONTEXT
    EOS
  end

  test do
    assert_match "v0.6.0", shell_output("#{bin}/kubesilicond -version")
  end
end
