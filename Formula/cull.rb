class Cull < Formula
  desc "Pre-import culling for DNG shoots: verified offload, focus checked at the eyes"
  homepage "https://code.jefflaplante.com/cull/"
  url "https://github.com/jefflaplante/cull/releases/download/v0.2.6/cull_macos_universal.tar.gz"
  sha256 "ea228ffb2c2cc313de6e6b15049caff53e4c11ee2e82ed4b4020b6229b4c93ad"

  depends_on :macos

  def install
    bin.install "cull"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cull version")
  end
end
