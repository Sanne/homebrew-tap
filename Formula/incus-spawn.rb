class IncusSpawn < Formula
  desc "Safe sandboxes for AI coding agents"
  homepage "https://isx.run"
  version "0.6.4"
  license "Apache-2.0"

  url "https://github.com/Sanne/incus-spawn/releases/download/v#{version}/incus-spawn-macos-aarch64"
  sha256 "bd39ccc8e6cfef0ea8fd222b0109def6a78ae2efdaaf4ffd18c2bef37de8bd2a"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  resource "isx-proxy" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.4/isx-proxy-macos-aarch64"
    sha256 "3a6c0dfa591e8b1ad7f6d536f122d8c0e3805c60217634bc8b9b5ca362732d38"
  end

  resource "isx-vm" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.4/isx-vm-macos-aarch64"
    sha256 "4dbf4c15459e6260ad8563a872453df28894376a534726cd985048519099a279"
  end

  resource "git-remote-isx" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.4/git-remote-isx"
    sha256 "3a0d717f18c6d35fc27266e291e3b91f725cdc17b272db7b2995abe4b72cf4b6"
  end

  resource "completions" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.4/completions.tar.gz"
    sha256 "e97b413fcef3e0a47ece373f50c50b84b42e9ad1257d4c31e316a1205a258655"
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
