class Tmacs < Formula
  desc "Lightweight terminal text editor with Emacs key bindings"
  homepage "https://github.com/gxben/tmacs"
  license "Apache-2.0"
  version "1.0.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gxben/tmacs/releases/download/v1.0.1/tmacs_1.0.1_darwin_arm64.tar.gz"
      sha256 "7d70c45ad1afce6904de089fb37da8a7ecf361dbaae53311879d6c545eb073bd"
    else
      url "https://github.com/gxben/tmacs/releases/download/v1.0.1/tmacs_1.0.1_darwin_amd64.tar.gz"
      sha256 "a480899ba7e59f19ecf2106bf2fe61ba5d94e7d29659a779e3ae9d9bc807eb44"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gxben/tmacs/releases/download/v1.0.1/tmacs_1.0.1_linux_arm64.tar.gz"
      sha256 "abbf48ecf92fdc4540aa9eb7a0bc2d8b506118d139e7c4d5a6e00f9bbec9d032"
    else
      url "https://github.com/gxben/tmacs/releases/download/v1.0.1/tmacs_1.0.1_linux_amd64.tar.gz"
      sha256 "0cbff851baae8a7af0b9b28e0459f37c9f17bed05b537762ab6b0b545a45c23c"
    end
  end

  def install
    bin.install "tmacs"
    pkgshare.install "init.toml.example"
    doc.install "README.md", "LICENSE"
  end

  def caveats
    <<~EOS
      An example configuration is installed at:
        #{pkgshare}/init.toml.example
      Copy it to ~/.config/tmacs/init.toml to customize tmacs.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmacs --version")
  end
end
