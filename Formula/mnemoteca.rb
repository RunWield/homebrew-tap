class Mnemoteca < Formula
  desc "Local semantic memory CLI"
  homepage "https://github.com/RunWield/mnemoteca"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/RunWield/mnemoteca/releases/download/v0.4.0/mnemoteca_0.4.0_darwin_arm64.tar.gz"
    sha256 "96f04fcbb054789b979e873ed81fc3346612db9b5406010600a4fa98b66f15eb"
  else
    url "https://github.com/RunWield/mnemoteca/releases/download/v0.4.0/mnemoteca_0.4.0_darwin_amd64.tar.gz"
    sha256 "2244af7b81a57e964758c93980a8b9986ebb748876ec98c357abe6b4b054c47f"
  end

  depends_on :macos

  def install
    bin.install "mnemoteca"
  end

  test do
    ENV["MNEMOTECA_DB_PATH"] = testpath/"mnemoteca.sqlite3"
    assert_match "mnemoteca", shell_output(bin/"mnemoteca")
    system bin/"mnemoteca", "init", "--name", "homebrew-test"
  end
end
