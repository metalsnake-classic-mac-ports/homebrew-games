class OuroQuagmire < Formula
  desc "Faithful port of the Mac games Quagmire (1993) and Sammy the Cyclebot (1995)"
  homepage "https://metalsnake-classic-mac-ports.github.io/Ouro-Quagmire/"
  url "https://github.com/metalsnake-classic-mac-ports/Ouro-Quagmire/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7a4590849b4ae558e0770414c0c9f0cfbb4d3a39df6cf78fd101d0da4778495b"
  license "GPL-3.0-or-later"
  head "https://github.com/metalsnake-classic-mac-ports/Ouro-Quagmire.git", branch: "main"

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
