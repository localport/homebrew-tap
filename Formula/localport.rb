class Localport < Formula
  desc "Secure tunnels and identity-based remote access to devices"
  homepage "https://localport.io"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/localport/agent/releases/download/v#{version}/localport-darwin-arm64"
      sha256 "dff437683fc477c8abe40c6ea627152219950d9813a434390c6bcd5a2a3907a5"
    end
    on_intel do
      url "https://github.com/localport/agent/releases/download/v#{version}/localport-darwin-amd64"
      sha256 "b352b4bcff999323137e6a1449bfc06df819092ce9cc9b38f1d8ae5553ba3b13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/localport/agent/releases/download/v#{version}/localport-linux-arm64"
      sha256 "6120d8d77d0f1054d8294c2f261f6f983d88b054e149cfee2a35465cfc2f1167"
    end
    on_intel do
      url "https://github.com/localport/agent/releases/download/v#{version}/localport-linux-amd64"
      sha256 "a28f5deba4269299baeea52a5ab20a27e5397fe98618bd77b38f9efeed3e7e3e"
    end
  end

  def install
    # The download is a single binary named after its URL.
    bin.install Dir["localport-*"].first => "localport"
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/localport --version")
  end
end
