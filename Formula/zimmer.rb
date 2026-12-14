class Zimmer < Formula
  desc "Conduct the AI agents on your machine from the terminal"
  homepage "https://github.com/anchietajunior/zimmer"
  url "https://github.com/anchietajunior/zimmer/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "dc1fed833af15453e7565653f43af265aa76f8bcf3dae5ee084c86e5bf3c45c1"
  head "https://github.com/anchietajunior/zimmer.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  def caveats
    <<~TEXT
      Create ~/.zimmer with example agents and workflows:
        zimmer init
      Then give zimmer access to a git repository:
        zimmer project add <path>
    TEXT
  end

  test do
    assert_match "zimmer #{version}", shell_output("#{bin}/zimmer version")
  end
end
