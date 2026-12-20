# Made by the Cornwall release workflow from packaging/homebrew/cornwall.rb.in.
# Change that file, not this one.
class Cornwall < Formula
  desc "Portable network monitor: speeds, traffic per app, connections and LAN devices"
  homepage "https://github.com/sekacorn/Cornwall"
  version "0.4.0"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  # One universal file for Apple silicon and Intel.
  on_macos do
    on_arm do
      url "https://github.com/sekacorn/Cornwall/releases/download/v0.4.0/Cornwall-macos-universal.zip"
      sha256 "f712320aa588d63393532efddb4d03f7b34e2c1eb83a4ee333d9e533ebed3cf0"
    end
    on_intel do
      url "https://github.com/sekacorn/Cornwall/releases/download/v0.4.0/Cornwall-macos-universal.zip"
      sha256 "f712320aa588d63393532efddb4d03f7b34e2c1eb83a4ee333d9e533ebed3cf0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sekacorn/Cornwall/releases/download/v0.4.0/Cornwall-linux-x64"
      sha256 "8f7bb9e7249e8d0f2c400051115d214db9f15355236ba6ac0368f5fcaa1e7d13"
    end
  end

  def install
    if OS.mac?
      bin.install "Cornwall"
    else
      bin.install "Cornwall-linux-x64" => "Cornwall"
    end
  end

  def caveats
    s = <<~EOS
      Start Cornwall with this command:
        Cornwall

      Cornwall keeps its data in the data folder of your user account,
      so a "brew upgrade" keeps your history and settings.
    EOS
    if OS.linux?
      s += <<~EOS

        On Linux, Cornwall needs the WebKitGTK 4.1 library of your system:
          Debian and Ubuntu: sudo apt install libwebkit2gtk-4.1-0
          Fedora:            sudo dnf install webkit2gtk4.1
      EOS
    end
    s
  end

  test do
    assert_predicate bin/"Cornwall", :executable?
  end
end
