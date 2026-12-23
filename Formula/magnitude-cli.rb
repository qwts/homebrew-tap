class MagnitudeCli < Formula
  desc "Open source inference engine that spreads models across GPU, RAM, and SSD"
  homepage "https://magnitude.dev/"
  version "0.3.50"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(%r{^@magnitudedev/cli@v?(\d+(?:\.\d+)+)$}i)
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/magnitudedev/magnitude/releases/download/%40magnitudedev%2Fcli%400.3.50/magnitude-cli-only-darwin-arm64.tar.gz"
      sha256 "49c1f907fe5784ad6d76c3f6469e5a50a95c4331b473f8a837cf18710833435c"
    end

    on_intel do
      url "https://github.com/magnitudedev/magnitude/releases/download/%40magnitudedev%2Fcli%400.3.50/magnitude-cli-only-darwin-x64.tar.gz"
      sha256 "8345d0024019d6d7ba47cf59cdd769c83e0c47b45e2e6652e4e46d40cd8ff09f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/magnitudedev/magnitude/releases/download/%40magnitudedev%2Fcli%400.3.50/magnitude-cli-only-linux-arm64-gnu.tar.gz"
      sha256 "00aedb0bdc9c31770d60e5f1ce190fa9a7794301ce838b348c9b213d43c7ee5c"
    end

    on_intel do
      url "https://github.com/magnitudedev/magnitude/releases/download/%40magnitudedev%2Fcli%400.3.50/magnitude-cli-only-linux-x64-gnu.tar.gz"
      sha256 "602f119f17ed534896274a3d560e3aa35c4b2bccc006f05f37433040c6c5b3b0"
    end
  end

  def install
    cli_root = libexec/"cli"
    version_dir = cli_root/version
    version_dir.install Dir["*"]
    # Disable Magnitude's built-in in-place updater so upgrades stay managed by Homebrew.
    rm version_dir/"update-configuration.json"
    cli_root.install_symlink version_dir => "current"
    bin.install_symlink version_dir/"magnitude"
  end

  def caveats
    <<~EOS
      `magnitude-cli` installs the standalone CLI and local inference service
      without the desktop app. Built-in self-updates are disabled so upgrades
      are managed by Homebrew (`brew upgrade magnitude-cli`). If you also want
      the desktop app, install the `magnitude-desktop` cask instead (it bundles
      the `magnitude` CLI).
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/magnitude --version").strip
    assert_path_exists libexec/"cli/#{version}/magnitude-service"
    refute_path_exists libexec/"cli/#{version}/update-configuration.json"
  end
end
