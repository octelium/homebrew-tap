class Octelium < Formula
  desc "Octelium CLI suite: octelium, octeliumctl, and octops"
  homepage "https://octelium.com"
  version "0.53.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/octelium/octelium/releases/download/v0.53.0/octelium-darwin-amd64.tar.gz"
      sha256 "a4fc98d8de18c18a4df96f18cef68d94921589381ca9d34a6f40344a808c1203"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.53.0/octeliumctl-darwin-amd64.tar.gz"
        sha256 "2fd8732d72231650ba03f8f4b82f1ed958f64cd59f3455cc5932ee4dd67cd83d"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.53.0/octops-darwin-amd64.tar.gz"
        sha256 "4effc330729c3a14b4cb55ed882e2920b2a5cc680d79d237a3f9ba56cc6c3e97"
      end
    end

    on_arm do
      url "https://github.com/octelium/octelium/releases/download/v0.53.0/octelium-darwin-arm64.tar.gz"
      sha256 "759689297fe4a47528d61dc3165cdc35b32bd9d41adab2fafcd593e898e1ed02"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.53.0/octeliumctl-darwin-arm64.tar.gz"
        sha256 "cc1dadd467225b84771ed1aaea3c8b5342705b2108a908d335d7f08a3fb0c559"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.53.0/octops-darwin-arm64.tar.gz"
        sha256 "d49604a1a6c89819eabed758f0f06c1ed530e80bc4ba8e9d6f639883c516fa3b"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/octelium/octelium/releases/download/v0.53.0/octelium-linux-amd64.tar.gz"
      sha256 "9ef8a357cef9dc23d5ff896daf4a0e7a37c073d1373981a2e58c539fc39506a7"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.53.0/octeliumctl-linux-amd64.tar.gz"
        sha256 "de89c20a2c57dbbe4d1af393c2050852952a7e4ce191c102e81bc667ab1b582d"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.53.0/octops-linux-amd64.tar.gz"
        sha256 "6d48e33eefdf0bf8af73cb2009c097f124975cc334f83678087a366c3d611149"
      end
    end

    on_arm do
      url "https://github.com/octelium/octelium/releases/download/v0.53.0/octelium-linux-arm64.tar.gz"
      sha256 "7bcba09272fe3c65981d5b5990e3e12ea723fee7dd6304dc44d0ab14e1d22da5"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.53.0/octeliumctl-linux-arm64.tar.gz"
        sha256 "a34551cae199e15107dadcfe414f1b1be566cfc1980d48c4807d40c9c78f7ffa"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.53.0/octops-linux-arm64.tar.gz"
        sha256 "28f981143c1261b82ac109a788b13aec304ed4e0c85b3d021bdcf68626922e4d"
      end
    end
  end

  def install
    bin.install "octelium"
    resource("octeliumctl").stage { bin.install "octeliumctl" }
    resource("octops").stage { bin.install "octops" }

    generate_completions_from_executable(bin/"octelium", "completion")
    generate_completions_from_executable(bin/"octeliumctl", "completion")
    generate_completions_from_executable(bin/"octops", "completion")
  end

  test do
    system "#{bin}/octelium", "version"
    system "#{bin}/octeliumctl", "version"
    system "#{bin}/octops", "version"
  end
end