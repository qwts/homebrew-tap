class FreehandCli < Formula
  include Language::Python::Virtualenv

  desc "Minimal agent harness that leaves decisions to the model"
  homepage "https://github.com/microsoft/FreeHand"
  url "https://files.pythonhosted.org/packages/08/39/c25f16b6a8307e3c557b5e38639f83df2aed923fae17f2a8fa37172c70ad/freehand_ai-0.1.6-py3-none-any.whl",
      using: :nounzip
  version "0.1.6"
  sha256 "a7db7c3ef473715249f1e9a4815e191859e7329a2697da914bb41918bd244788"
  license "MIT"
  head "https://github.com/microsoft/FreeHand.git", branch: "main"

  depends_on "pillow" => :no_linkage
  depends_on "pydantic" => :no_linkage
  depends_on "python@3.15"

  resource "anthropic" do
    url "https://files.pythonhosted.org/packages/98/9d/b4d4e46ec05bf19bcfd46c1417337e7cf42b9ecb95c3c63f295e2e9fee4b/anthropic-1.17.0-py3-none-any.whl",
        using: :nounzip
    sha256 "ccb98b85e1a14f81cf1e2ba348393f341f342bad9e07e014f96c9b69f853aaa7"
  end

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/a9/16/7757fb84c819accc7d7e9af5291b261e4abb8627ee040f99e7d35ef2457a/anyio-4.16.0-py3-none-any.whl",
        using: :nounzip
    sha256 "c66ae634e0b8228396b801741beb3294326d4b6102f7bba4041c0dfb58c29026"
  end

  resource "docstring-parser" do
    url "https://files.pythonhosted.org/packages/a7/5f/ed01f9a3cdffbd5a008556fc7b2a08ddb1cc6ace7effa7340604b1d16699/docstring_parser-0.18.0-py3-none-any.whl",
        using: :nounzip
    sha256 "b3fcbed555c47d8479be0796ef7e19c2670d428d72e96da63f3a40122860374b"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/04/4b/29cac41a4d98d144bf5f6d33995617b185d14b22401f75ca86f384e87ff1/h11-0.16.0-py3-none-any.whl",
        using: :nounzip
    sha256 "63cf8bbe7522de3bf65932fda1d9c2772064ffb3dae62d55932da54b31cb6c86"
  end

  resource "httpcore2" do
    url "https://files.pythonhosted.org/packages/3a/99/f09b0debe5548a1c72bda118309d664b281d463670d7afc54094e21784ab/httpcore2-2.18.1-py3-none-any.whl",
        using: :nounzip
    sha256 "7efa2a2bb6ee1c499859276252e65083b7ac434f9781a96c9a6d7178b9eec252"
  end

  resource "httpx2" do
    url "https://files.pythonhosted.org/packages/ec/bc/be583006efe6a5bd50d64d3bbbea90d2bd42a5541868eda4d13359e17d18/httpx2-2.18.1-py3-none-any.whl",
        using: :nounzip
    sha256 "72412b3d2491b60287ed0d261b197e3b1b884212a2054925cc486a8f3d878372"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/30/a7/caf58945e4b58d65a2e1600a58874c054186ed409c4ea39de423a0862dcb/idna-3.22-py3-none-any.whl",
        using: :nounzip
    sha256 "31a31af1332d71003834bba75d6ace36b5c68932a27e803d745d3fb0e78988e4"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/18/9e/fe8e0e95757f448e97099819bdfcd0efeea28b85abb4944c13fa9165fe16/markdown_it_py-4.4.0-py3-none-any.whl",
        using: :nounzip
    sha256 "54aabf22be5c222fb6267aa11bed4c616658c7cee1ba0dc9bd87a1e3258395ad"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl",
        using: :nounzip
    sha256 "84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8"
  end

  resource "opentelemetry-api" do
    url "https://files.pythonhosted.org/packages/df/7a/5fb1f2575720f2eede57a24fa0b30a44b12e38d3ca1ca1268a4df2b6475b/opentelemetry_api-1.46.2-py3-none-any.whl",
        using: :nounzip
    sha256 "fabde235081afc2c5a5203d5df75e15297720295c423a6258ac729b60d6ac15e"
  end

  resource "prompt-toolkit" do
    url "https://files.pythonhosted.org/packages/54/6f/84908cad2d6aa5144abcf7b42709fe4fdb459bc640ec7ac5786e7693dabc/prompt_toolkit-3.0.53-py3-none-any.whl",
        using: :nounzip
    sha256 "01c0891d7f9237d5e339f7d3e42cdae80b7534abb1c7c0e3352efba6231492f2"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/1e/69/7571ad1e4f4bc84a53d917d18e4cf0b75c2c71b2ee5baeb44637a91c47f6/pygments-2.21.1-py3-none-any.whl",
        using: :nounzip
    sha256 "25abec17e464ad42ce80606a0f2f9d9097c59868e168ec41f28620c1d74f15e6"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/82/3b/64d4899d73f91ba49a8c18a8ff3f0ea8f1c1d75481760df8c68ef5235bf5/rich-15.0.0-py3-none-any.whl",
        using: :nounzip
    sha256 "33bd4ef74232fb73fe9279a257718407f169c09b78a87ad3d296f548e27de0bb"
  end

  resource "sniffio" do
    url "https://files.pythonhosted.org/packages/e9/44/75a9c9421471a6c4805dbf2356f7c181a29c1879239abab1ea2cc8f38b40/sniffio-1.3.1-py3-none-any.whl",
        using: :nounzip
    sha256 "2f6da418d1f1e0fddd844478f41680e794e6051915791a034ff65e5f100525a2"
  end

  resource "truststore" do
    url "https://files.pythonhosted.org/packages/51/e9/3a7820be2bb0fe53b6bc9c3be26d3d1158004e4c3ab953aa6840b955b1e9/truststore-0.10.5-py3-none-any.whl",
        using: :nounzip
    sha256 "9aaaedaefaf06d8b206278cf8b5012bc897f485a874503501e12d776df78951c"
  end

  resource "wcwidth" do
    url "https://files.pythonhosted.org/packages/d0/fa/11b9b721d6e4026b4552b5f344e1c115b08684bfb42824d790c060434799/wcwidth-0.9.6-py3-none-any.whl",
        using: :nounzip
    sha256 "a1e564ff7fc57c735e8d798048c2be7ccad6f6e8caa5e2e44979ec56b98aa85c"
  end

  on_macos do
    on_arm do
      resource "jiter" do
        url "https://files.pythonhosted.org/packages/ba/32/78e8e82aa9ae59c35b14bba5c3c23c4cf0da60a9017d2beb86f4d27794f6/jiter-0.21.0-cp315-cp315-macosx_11_0_arm64.whl",
            using: :nounzip
        sha256 "cf563677cbe2cf777e765e903ed33c5c6e6471b0a9c778c3c36f44559a627be5"
      end
    end

    on_intel do
      resource "jiter" do
        url "https://files.pythonhosted.org/packages/b9/0f/a587c639bb8c4b328dfd731ab9c507a3a08e94d5fca00f394f7203aa71f6/jiter-0.21.0-cp315-cp315-macosx_10_12_x86_64.whl",
            using: :nounzip
        sha256 "5f7c40399683a03e9b1f67e6cc96961b61c81c07ce28f8bfc5c4f62db8078af6"
      end
    end
  end

  on_linux do
    on_arm do
      resource "jiter" do
        url "https://files.pythonhosted.org/packages/99/ba/9d6932f2d54bc235a5a614e3372043ae23091eaa8fbc1446f1a1142c3070/jiter-0.21.0-cp315-cp315-manylinux2014_aarch64.manylinux_2_17_aarch64.whl",
            using: :nounzip
        sha256 "19034fa171be07db95bbba66deeecd9342c3696a1a497539107999a28e171a94"
      end
    end

    on_intel do
      resource "jiter" do
        url "https://files.pythonhosted.org/packages/d2/b2/33c6b77b5466f571c5bbacbba3c28ea5b50fba97c5b21ba193ea3aaf71ba/jiter-0.21.0-cp315-cp315-manylinux2014_x86_64.manylinux_2_17_x86_64.whl",
            using: :nounzip
        sha256 "25c2c7644a515cdf9a26ecdc58210bec485110cc4d4c2d26b48d1d66f481210b"
      end
    end
  end

  def install
    venv = virtualenv_create(libexec, "python3.15")
    python = Formula["python@3.15"].opt_bin/"python3.15"
    pip_args = [
      "-m", "pip", "--python=#{venv.root}/bin/python", "install",
      "--verbose", "--no-deps", "--ignore-installed", "--no-compile", "--no-index"
    ]

    wheelhouse = buildpath/"wheelhouse"
    wheelhouse.mkpath
    resources.each { |r| r.stage(wheelhouse) }

    system python, *pip_args, *Pathname.glob(wheelhouse/"*.whl")

    if build.head?
      venv.pip_install_and_link(buildpath)
    else
      bin_before = Dir[venv.root/"bin/*"]
      system python, *pip_args, *Pathname.glob(buildpath/"*.whl")
      bin_after = Dir[venv.root/"bin/*"]
      bin.install_symlink(bin_after - bin_before)
    end
  end

  test do
    version_output = shell_output("#{bin}/freehand --version")
    if version.head?
      assert_match(/^freehand \d+\.\d+\.\d+/, version_output)
    else
      assert_match "freehand #{version}", version_output
    end
    system libexec/"bin/python", "-c", "import freehand, anthropic, jiter, pydantic, PIL, prompt_toolkit, rich"
  end
end
