class Cornwall < Formula
  desc "Portable network monitor: speeds, traffic per app, connections and LAN devices"
  homepage "https://github.com/sekacorn/Cornwall"
  version "0.2.0"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  # One universal file for Apple silicon and Intel.
  on_macos do
    on_arm do
      url "https://github.com/sekacorn/Cornwall/releases/download/v0.2.0/Cornwall-macos-universal.zip"
      sha256 "3373cb4ec02630134091d63c92faf29332e81ebb37302423a76b2a889636f0ba"
    end
    on_intel do
      url "https://github.com/sekacorn/Cornwall/releases/download/v0.2.0/Cornwall-macos-universal.zip"
      sha256 "3373cb4ec02630134091d63c92faf29332e81ebb37302423a76b2a889636f0ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sekacorn/Cornwall/releases/download/v0.2.0/Cornwall-linux-x64"
      sha256 "63469024aa0c6b73198d85df399b1fb50b587c18fcf6cedd260080a3377395b2"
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
