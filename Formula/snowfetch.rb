class Snowfetch < Formula
  desc "Animated Christmas scene for the terminal"
  homepage "https://github.com/ArneshBanerjee/snowfetch"
  url "https://github.com/ArneshBanerjee/snowfetch/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "07b3127b5733c994d32b5006617de3b776dd3bb720581e4d311e3bc8a109584e"

  def install
    system "make"
    bin.install "snowfetch"
  end

  test do
    assert_match "snowfetch #{version}", shell_output("#{bin}/snowfetch --version")
    assert_match "NORTH POLE", shell_output("#{bin}/snowfetch --still --no-color --seed 25")
  end
end
