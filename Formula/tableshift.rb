class Tableshift < Formula
  desc "Fast, minimal PostgreSQL client for macOS"
  homepage "https://github.com/Chavic12/tableshift"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/Chavic12/tableshift/releases/download/v0.3.0/tableshift-0.3.0-aarch64-apple-darwin.tar.gz"
    sha256 "101225334fd94c9bc5e4f6dd5494a0d3742d7945781a8cd06f80710f27e5c756"
  else
    url "https://github.com/Chavic12/tableshift/releases/download/v0.3.0/tableshift-0.3.0-x86_64-apple-darwin.tar.gz"
    sha256 "3f31803545384db1e82d0f986e849ac4bf52a231da721a0219100feff6a6d4c4"
  end

  def install
    bin.install "tableshift"
  end

  test do
    assert_equal "tableshift #{version}", shell_output("#{bin}/tableshift --version").strip
  end
end
