class OuroQuagmire < Formula
  desc "Faithful port of the Mac games Quagmire (1993) and Sammy the Cyclebot (1995)"
  homepage "https://metalsnake-classic-mac-ports.github.io/Ouro-Quagmire/"
  url "https://github.com/metalsnake-classic-mac-ports/Ouro-Quagmire/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7a4590849b4ae558e0770414c0c9f0cfbb4d3a39df6cf78fd101d0da4778495b"
  license "GPL-3.0-or-later"
  head "https://github.com/metalsnake-classic-mac-ports/Ouro-Quagmire.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/metalsnake-classic-mac-ports/games"
    manifest_sha256 "62e65e4544fdecdeb7c4a433ac00766a3ab39b7abe0cd5ecf576b500ab7d2575"
    sha256 cellar: :any, arm64_tahoe:   "07db1c5fef5f1d3222d245c07d05d768607d6bb11942617a2ccc041f3a290be6"
    sha256 cellar: :any, arm64_sequoia: "4f30291422b56e5cd069bb9070a9dcb7e47e2c2ee26efbf2cc4dfc9d81f6442c"
    sha256 cellar: :any, arm64_linux:   "9acc1422f3649d1259c1a0da6ea392b4f0d360beee1ba790e071b038731b6947"
    sha256 cellar: :any, x86_64_linux:  "7db404522083f4b9159d906c992482d7ce3b387579a3fe5f9e21d19e62164e9f"
  end

  depends_on "rust" => :build
  depends_on "sdl3"

  resource "ouro-framework" do
    url "https://github.com/metalsnake-classic-mac-ports/ouro-framework/archive/refs/tags/v0.2.0.tar.gz"
    sha256 "58e2d535328e383e39d7cf70031ce504d6f1aa6f05306c08c07a43c00a9bdf0c"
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
