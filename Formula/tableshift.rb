class Tableshift < Formula
  desc "Fast, minimal PostgreSQL client for macOS"
  homepage "https://github.com/Chavic12/tableshift"
  version "0.2.0"
  license "MIT"

  on_arm do
    url "https://github.com/Chavic12/tableshift/releases/download/v0.2.0/tableshift-0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "7de4b69a6a69c488e24c75fb152edb56caed58c2b4fc8ff4aa90216dbdb406ee"
  end
  on_intel do
    url "https://github.com/Chavic12/tableshift/releases/download/v0.2.0/tableshift-0.2.0-x86_64-apple-darwin.tar.gz"
    sha256 "1460ec7baf4080fea15891949fc255e25da91dc3ca0850f0449aeda666e0db5e"
  end

  depends_on :macos

  def install
    bin.install "tableshift"
  end

  test do
    assert_equal "tableshift #{version}", shell_output("#{bin}/tableshift --version").strip
  end
end
