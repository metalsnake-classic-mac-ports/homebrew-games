class OuroQuagmire < Formula
  desc "Faithful port of the Mac games Quagmire (1993) and Sammy the Cyclebot (1995)"
  homepage "https://metalsnake-classic-mac-ports.github.io/Ouro-Quagmire/"
  url "https://github.com/metalsnake-classic-mac-ports/Ouro-Quagmire/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "70456fa6d8aa8c7467e07332a92da4d378c4b2832f78ce8cc743ef94c64b7383"
  license "GPL-3.0-or-later"
  head "https://github.com/metalsnake-classic-mac-ports/Ouro-Quagmire.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/metalsnake-classic-mac-ports/games"
    manifest_sha256 "40c4460735421621b2b4694650b6cfbda5c5f8f81b9fb62cdf91ec49ca5e3d6d"
    sha256 cellar: :any, arm64_tahoe:   "4f95b2123140ef3b29d3b6965f484de87e0d027edd70cf31aa4b66c7e997fd94"
    sha256 cellar: :any, arm64_sequoia: "0f462ddd0774c9a286245a5af502408b0621a3f915bdf878985a66a4be8124f8"
    sha256 cellar: :any, arm64_linux:   "4c5f968a0badd2b9296d9884f07d04e01d531d491b532998f8fcabab08fd93ea"
    sha256 cellar: :any, x86_64_linux:  "dacdd069f502b45dc6c06d766a82c7db3cf5cbfc43ed5580e589263ec243ca7d"
  end

  depends_on "rust" => :build
  depends_on "sdl3"

  resource "ouro-framework" do
    url "https://github.com/metalsnake-classic-mac-ports/ouro-framework/archive/refs/tags/v0.4.0.tar.gz"
    sha256 "f44714350453a16d2a2467b03bf61749fb2020a8013af4554c9f3ae3ce3a1fad"
  end

  def install
    # The port takes ouro-ui by path from ../ouro-framework;
    # here the framework sits inside the source tree.
    (buildpath/"ouro-framework").install resource("ouro-framework")
    inreplace "Cargo.toml", "../ouro-framework/", "ouro-framework/"
    system "cargo", "install", *std_cargo_args(path: "crates/quagmire")
  end

  test do
    assert_match "ouro-quagmire #{version}", shell_output("#{bin}/ouro-quagmire --version")
  end
end
