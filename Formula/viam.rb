class Viam < Formula
  desc "CLI for managing robots, orgs, etc. (See viam-server for running a robot)"
  homepage "https://docs.viam.com/cli/"
  url "https://github.com/viamrobotics/rdk/archive/refs/tags/v1.20.1.tar.gz"
  sha256 "cfb9b489728670a7a192c4dfd696f71485bd2b30fc5d82f3b4ed920eaab20042"
  license "AGPL-3.0"
  head "https://github.com/viamrobotics/rdk.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/viamrobotics/brews"
    rebuild 45
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "156c21a2c0e9112a06e605b6474e5cc6ee8ee6e8b0fd0227e2b9aa3407295a89"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d2535bba4ca214916699d8fbdbac1bcdb2dcd8e5ac2b1cf44577e1c0250e80fb"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6a9b8807bb769d41e5dd26c403fc9121054a5c0c0199ccc2676b122fe7f76597"
  end

  depends_on "go" => :build

  def install
    with_env(
      TAG_VERSION: version,
    ) do
      system "make", "cli-ci"
    end
    bin.install Dir["bin/*/viam-cli"][0] => "viam"
    generate_completions_from_executable(bin/"viam", "completion")
  end

  test do
    assert_match "Version", shell_output("#{bin}/viam version")
  end
end
