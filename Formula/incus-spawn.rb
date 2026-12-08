class IncusSpawn < Formula
  desc "Safe sandboxes for AI coding agents"
  homepage "https://isx.run"
  version "0.6.3"
  license "Apache-2.0"

  url "https://github.com/Sanne/incus-spawn/releases/download/v#{version}/incus-spawn-macos-aarch64"
  sha256 "8601f7c534a196951190daa741fdf098c3ff47405f88939344bca1bcd27b3ad4"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  resource "isx-proxy" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.3/isx-proxy-macos-aarch64"
    sha256 "a4f9c9a0278ed90b7d0238072737630c2284d4eb60a451eb3181047e0b79d43f"
  end

  resource "isx-vm" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.3/isx-vm-macos-aarch64"
    sha256 "0811316331ac1915766022463df3cb64cb9c282eb3d307272126770c84dc6ee6"
  end

  resource "git-remote-isx" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.3/git-remote-isx"
    sha256 "3a0d717f18c6d35fc27266e291e3b91f725cdc17b272db7b2995abe4b72cf4b6"
  end

  resource "completions" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.3/completions.tar.gz"
    sha256 "bb4d0c82eb081a5b8f493cf8e55185e595e0356badb1731088d5839106ae0827"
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

      Upgrading from isx 0.5.3 or earlier, whose VM ran under vfkit:
        quit the isx TUI and every isx mcp, then run
        isx proxy restart
        isx vm restart
      Afterwards brew autoremove removes vfkit. Details:
      https://isx.run/docs/faq#how-do-i-upgrade-a-mac-whose-vm-ran-with-vfkit

      Documentation: https://isx.run/docs
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/isx --version")
  end
end
