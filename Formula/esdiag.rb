class Esdiag < Formula
  desc "Collect and process Elastic Stack diagnostic bundles"
  homepage "https://github.com/elastic/esdiag"
  license "Elastic-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/elastic/esdiag/releases/download/0.17.3/esdiag-0.17.3-aarch64-apple-darwin.tar.gz"
      sha256 "c6539189fcf5e371a890195801fe2f5f144c567bb39d273dfa9686efdbc6a082"
    end

    on_intel do
      url "https://github.com/elastic/esdiag/archive/refs/tags/0.17.3.tar.gz"
      sha256 "13a5847e80ba12ce10a16a67b0bae142c778976ccfeb98797446903f7a659ed9"

      depends_on "rust" => :build
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elastic/esdiag/releases/download/0.17.3/esdiag-0.17.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "886faffe4a0bca10b09d432129821aca749f8b981d2a054d93d74fe66192d581"
    end

    on_intel do
      url "https://github.com/elastic/esdiag/releases/download/0.17.3/esdiag-0.17.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ab920a164867000523b92e570563071637a6f69c9f898a5856cf5f90b32e92e"
    end
  end

  def install
    if (buildpath/"Cargo.toml").exist?
      ENV["ESDIAG_GENERATE_NOTICE"] = "0"
      system "cargo", "install", *std_cargo_args
    else
      bin.install "esdiag"
    end
    prefix.install "LICENSE.txt", "NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/esdiag --version")
  end
end
