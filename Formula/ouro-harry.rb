class OuroHarry < Formula
  desc "Faithful port of the 1997 Mac game Harry the Handsome Executive"
  homepage "https://metalsnake-classic-mac-ports.github.io/Ouro-Harry-the-Handsome-Executive/"
  url "https://github.com/metalsnake-classic-mac-ports/Ouro-Harry-the-Handsome-Executive/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "09861d5bb91bdc4b0818f84bdd811bd847dfefa6ebfc126de4d33a3f61db173d"
  license "GPL-3.0-or-later"
  head "https://github.com/metalsnake-classic-mac-ports/Ouro-Harry-the-Handsome-Executive.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/metalsnake-classic-mac-ports/games"
    manifest_sha256 "f0a74d3a40469acd6d7afb4f4a99134f885c837de2879d72417c1186a754b20b"
    sha256 cellar: :any, arm64_tahoe:   "190e7779b44f8abebd134d5c289586e47a66335a9d98dfdd4ad28f357775fe3b"
    sha256 cellar: :any, arm64_sequoia: "fbb5c3b785d0774fb68034a7dbd9d00507f08aae7659ed5cc4503be6ca5c67e3"
    sha256 cellar: :any, arm64_linux:   "78bc4c029708c0f1f08df7477cc9933dfa5e4fc084e489223a2148f5e50cab46"
    sha256 cellar: :any, x86_64_linux:  "3b9d77f9e51f5a1dd6d60eed07ae1392f92608c6e44ecf80d2ba64fe8b933513"
  end

  depends_on "rust" => :build
  depends_on "sdl3"

  resource "ouro-framework" do
    url "https://github.com/metalsnake-classic-mac-ports/ouro-framework/archive/refs/tags/v0.2.0.tar.gz"
    sha256 "58e2d535328e383e39d7cf70031ce504d6f1aa6f05306c08c07a43c00a9bdf0c"
  end

  def install
    # The port takes ouro-ui and ouro-play by path from ../ouro-framework;
    # here the framework sits inside the source tree.
    (buildpath/"ouro-framework").install resource("ouro-framework")
    inreplace "Cargo.toml", "../ouro-framework/", "ouro-framework/"
    system "cargo", "install", *std_cargo_args(path: "crates/harry")
  end

  test do
    assert_match "ouro-harry #{version}", shell_output("#{bin}/ouro-harry --version")
  end
end
