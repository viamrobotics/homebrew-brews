class Viam < Formula
  desc "CLI for managing robots, orgs, etc. (See viam-server for running a robot)"
  homepage "https://docs.viam.com/cli/"
  url "https://github.com/viamrobotics/rdk/archive/refs/tags/v1.18.0.tar.gz"
  sha256 "e66cbe75295bbb1569ffcc86a37368d3cfc1e24c339736a86994986472f4c175"
  license "AGPL-3.0"
  head "https://github.com/viamrobotics/rdk.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/viamrobotics/brews"
    rebuild 42
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "29b199d92b61ba31981fb49a3d35d17e413e28320ef74d91a258b9e064e95800"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4effebeace2f4718cde7fd1e89ffb3aba9ec3aa012daca8f38fa31f9fe8fa159"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6d3ffe8deb4d2e82d13d6269957468ab17b11939d83371011c690efd29fd89ca"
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
