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
    rebuild 44
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "997484193a15859d67ca8fb41bd9ec8ef778fb79b10eabcc5decf3b4d3de8aac"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c5918a3c4595c8d289b592472352e847c84cdfd27754028617030d931635966d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b9ef8f8d6047f0b3720908a36046070f9fd11ffc5bb812f9bc0d00983dcb187c"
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
