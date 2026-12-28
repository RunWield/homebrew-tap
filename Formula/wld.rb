require "json"

class Wld < Formula
  desc "Plan-first AI coding harness"
  homepage "https://github.com/RunWield/runwield"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/RunWield/runwield/releases/download/v0.16.4/wld-v0.16.4-darwin-arm64.tar.gz"
    sha256 "ae5392d16a3fc3adcd2e98802879f9d0fc0d3e0ad0488523e00a52aa04de78cf"
  else
    url "https://github.com/RunWield/runwield/releases/download/v0.16.4/wld-v0.16.4-darwin-x64.tar.gz"
    sha256 "f9b8494bfbcf5d083492f4547d69877e40d716761e8ea2149ac3263ca39b56de"
  end

  depends_on "1broseidon/tap/cymbal"
  depends_on "agent-browser"
  depends_on "gandazgul/tap/mnemoteca"
  depends_on "git"
  depends_on "ketch"
  depends_on :macos

  def install
    libexec.install "wld"
    (libexec/"runwield-install.json").write JSON.pretty_generate({
      schemaVersion:     1,
      packageManager:    "homebrew",
      packageIdentifier: "gandazgul/tap/wld",
      updateCommand:     "brew upgrade gandazgul/tap/wld",
      repairCommand:     "brew reinstall gandazgul/tap/wld",
      installDirectory:  libexec.to_s,
      version:           "v#{version}",
    })
    bin.install_symlink libexec/"wld" => "wld"
  end

  test do
    assert_match "runwield", shell_output("#{bin}/wld --version")
    assert_match "brew upgrade gandazgul/tap/wld", shell_output("#{bin}/wld update")
  end
end
