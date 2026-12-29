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
    rebuild 47
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "6cc10bbee4cba6371ab71ca112a9f1ace5896b24e4a8846461f3c7d1473180a6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "27812b8cb328e7f98fc914e0e84c9c80b56bd6c47c5d724e328f31348672eb9a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f33e238997f07a658e13bbeb29bf6cc7270dde717af6186723a85325df280de7"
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
