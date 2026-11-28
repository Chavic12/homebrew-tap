class Tableshift < Formula
  desc "Fast, minimal PostgreSQL client for macOS"
  homepage "https://github.com/Chavic12/tableshift"
  url "https://github.com/Chavic12/tableshift/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ef07bc14cb088b646df33e01a68c74069d2fd12e98220249578ca152d109be56"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_equal "tableshift #{version}", shell_output("#{bin}/tableshift --version").strip
  end
end
