class Viam < Formula
  desc "CLI for managing robots, orgs, etc. (See viam-server for running a robot)"
  homepage "https://docs.viam.com/cli/"
  url "https://github.com/viamrobotics/rdk/archive/refs/tags/v1.19.0.tar.gz"
  sha256 "b7b98aba0a6480170a6ddba896229c04a0d74c29a920ce2581853ce677762efb"
  license "AGPL-3.0"
  head "https://github.com/viamrobotics/rdk.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/viamrobotics/brews"
    rebuild 43
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "bddca44a275dd2bba2ccfbc220dcd67f4d31c956a6357eacb391e0a051701049"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3b4dac6ccfb20af0463857bb6eb01139fed186f18b274141ac13499cfd2e581c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "48713791bc0e0c05803d96936cd6e00d3f6e39098f0b1641130af812788cdb3c"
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
