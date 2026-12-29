class Viam < Formula
  desc "CLI for managing robots, orgs, etc. (See viam-server for running a robot)"
  homepage "https://docs.viam.com/cli/"
  url "https://github.com/viamrobotics/rdk/archive/refs/tags/v1.22.0.tar.gz"
  sha256 "7ed2505b463fcbbb8869cbaaecf07b8badb24f6ed979a65304b521fdc5d706e5"
  license "AGPL-3.0"
  head "https://github.com/viamrobotics/rdk.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/viamrobotics/brews"
    rebuild 46
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "a50a484fe66513d219650dee7d861ef86057f8bc21940022f074c7052e0c1bc6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ddda235ebfd08aa3ebdd4f155c2ef3d54532329c045b5a87f2edaac6d1b1acc8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f8deae5c229e0a73de29fcf4ce1a96a7fa484e55eacb84364155735b5429905b"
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
