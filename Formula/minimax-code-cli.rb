class MinimaxCodeCli < Formula
  desc "MiniMax Code terminal coding agent CLI"
  homepage "https://code.minimax.io/about"
  url "https://registry.npmjs.org/@minimax-ai/code/-/code-0.9.2.tgz"
  sha256 "b24d7dfbda32233cd0f0a65be82bd5ae1ed42bceb8e61832c817f441934dbd37"
  license "MIT"

  livecheck do
    url :stable
  end

  depends_on "node"

  def install
    system "npm", "install", "--include=optional",
           "--allow-scripts=better-sqlite3", "--allow-scripts=@minimax-ai/code",
           *std_npm_args(ignore_scripts: false)
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mcode --version").strip
    system Formula["node"].opt_bin/"node",
           libexec/"lib/node_modules/@minimax-ai/code/verify-native-install.mjs"
  end
end
