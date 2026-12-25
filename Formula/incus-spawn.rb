class IncusSpawn < Formula
  desc "Safe sandboxes for AI coding agents"
  homepage "https://isx.run"
  version "0.6.7"
  license "Apache-2.0"

  url "https://github.com/Sanne/incus-spawn/releases/download/v#{version}/incus-spawn-macos-aarch64"
  sha256 "9c1c3e0d70a4a53a25d7c369bb398e7de9e4b349044900b48ff28ea396bad8ea"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  resource "isx-proxy" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.7/isx-proxy-macos-aarch64"
    sha256 "297e651451f8038bbf091874fd3480c5d9a7fe46a286f869816910b42ffeead5"
  end

  resource "isx-vm" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.7/isx-vm-macos-aarch64"
    sha256 "26e4956ab44ca5aa40c47155de4fd255d6284b2e222cb08e0fa2c9483692a589"
  end

  resource "git-remote-isx" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.7/git-remote-isx"
    sha256 "3a0d717f18c6d35fc27266e291e3b91f725cdc17b272db7b2995abe4b72cf4b6"
  end

  resource "completions" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.7/completions.tar.gz"
    sha256 "2b1d167f39f0f8f7dc5cfed2278558e49f8bad21121e5ad34652aba665e50e17"
  end

  def install
    bin.install "incus-spawn-macos-aarch64" => "isx"

    resource("isx-proxy").stage do
      bin.install "isx-proxy-macos-aarch64" => "isx-proxy"
    end

    resource("isx-vm").stage do
      bin.install "isx-vm-macos-aarch64" => "isx-vm"
    end

    resource("git-remote-isx").stage do
      bin.install "git-remote-isx"
    end

    resource("completions").stage do
      bash_completion.install "isx.bash" => "isx"
      zsh_completion.install "_isx"
      fish_completion.install "isx.fish"
    end
  end

  def caveats
    <<~EOS
      incus-spawn has been installed as 'isx'.

      First-time setup (required):
        isx init

      This will:
        - Generate MITM CA certificate
        - Configure Claude API and GitHub credentials
        - Install VM and proxy as macOS services (auto-start at login)

      To build your first template:
        isx build tpl-java

      To launch the interactive TUI:
        isx

      Documentation: https://isx.run/docs
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/isx --version")
  end
end
