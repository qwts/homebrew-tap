class ZcodeCli < Formula
  desc "Z.ai terminal coding agent CLI"
  homepage "https://github.com/zai-org/ZCode"
  url "https://github.com/zai-org/ZCode/archive/refs/tags/v4.0.0.tar.gz"
  sha256 "f9ca39a51b0b3181f979f466280123cdb3e964c0f3ed0676ede9e39e0db48d5b"
  license "Apache-2.0"
  head "https://github.com/zai-org/ZCode.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node@24"

  # Prebuilt `@mbears/opentui-core-*` dylibs use `@rpath/libopentui.dylib` without
  # sufficient Mach-O header padding for Homebrew to rewrite their install name.
  preserve_rpath

  def install
    node_bin = Formula["node@24"].opt_bin
    ENV.prepend_path "PATH", node_bin
    ENV["ELECTRON_SKIP_BINARY_DOWNLOAD"] = "1"
    ENV["HUSKY"] = "0"
    ENV["NODE_OPTIONS"] = "--max-old-space-size=8192"
    ENV["PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD"] = "1"
    ENV["ZCODE_ENV"] = "production"

    libexec.install buildpath.children.reject { |p| p.basename.to_s == ".git" }

    # Use upstream's pinned pnpm version (10.x) because Homebrew's pnpm (12+)
    # no longer reads `pnpm.overrides` / `pnpm.patchedDependencies` from package.json.
    pkg_manager = JSON.parse((libexec/"package.json").read)["packageManager"].to_s.split("+").first
    pnpm_spec = pkg_manager.start_with?("pnpm@") ? pkg_manager : "pnpm@10.33.2"
    pnpm_dir = buildpath/".pnpm-tool"
    pnpm_dir.mkpath
    cd pnpm_dir do
      system "npm", "install", "--no-save", pnpm_spec
    end
    ENV.prepend_path "PATH", pnpm_dir/"node_modules/.bin"

    cd libexec do
      system "pnpm", "install", "--frozen-lockfile", "--filter", "@zcode/cli..."
      system "pnpm", "--filter", "@zcode/cli...", "build"
    end

    (bin/"zcode").write_env_script libexec/"apps/zcode-cli/packages/cli/dist/zcode.cjs",
                                   PATH: "#{node_bin}:$PATH"
  end

  def caveats
    <<~EOS
      `zcode-cli` is built from source because upstream does not publish
      standalone CLI binaries. For the ZCode desktop app, install `zcode`
      from `homebrew/cask` (`brew install --cask zcode`).
    EOS
  end

  test do
    ENV["HOME"] = testpath
    ENV["ZCODE_DATA_BASE_DIR"] = testpath/".zcode"

    assert_match(/\A\d+\.\d+\.\d+/, shell_output("#{bin}/zcode --version").strip)
    doctor = JSON.parse(shell_output("#{bin}/zcode doctor --json"))
    assert_kind_of Hash, doctor
  end
end
