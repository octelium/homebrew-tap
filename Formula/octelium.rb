class Octelium < Formula
  desc "Octelium CLI suite: octelium, octeliumctl, and octops"
  homepage "https://octelium.com"
  version "0.55.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/octelium/octelium/releases/download/v0.55.0/octelium-darwin-amd64.tar.gz"
      sha256 "afca4f8e70bdac752f9961a589df715e16e67501faddc85ac802c2b1cdbdfd1e"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.55.0/octeliumctl-darwin-amd64.tar.gz"
        sha256 "bd574468401291f67ee128c7b80f8f70ef97dc2bcfd0c11a75d89ee535fd6677"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.55.0/octops-darwin-amd64.tar.gz"
        sha256 "4d3556e8c421342991cf516dcebbc9fe0cf23572989fd16bb5392f95e622ac70"
      end
    end

    on_arm do
      url "https://github.com/octelium/octelium/releases/download/v0.55.0/octelium-darwin-arm64.tar.gz"
      sha256 "60d0119cd51b4e837cb3177890a8070d3fb624b61ab5aace167acb293adb247f"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.55.0/octeliumctl-darwin-arm64.tar.gz"
        sha256 "9f8ad9d3c36944eeeaa920c4be35088c01eacfda1c4b9964bc701e2a82d9bc5b"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.55.0/octops-darwin-arm64.tar.gz"
        sha256 "03c49557ca3d9aca8f6b937de37309dbbbf73585f3ed09d5584173c7e8baeaac"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/octelium/octelium/releases/download/v0.55.0/octelium-linux-amd64.tar.gz"
      sha256 "68661729550f26ab8386e1d57e9eeb8c50636942538e69dff4aa2671a9763e3d"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.55.0/octeliumctl-linux-amd64.tar.gz"
        sha256 "767271fedb9e4120a6792ff1d3b798c0672ab46b95a1713f4f2a2ac7e4aa96aa"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.55.0/octops-linux-amd64.tar.gz"
        sha256 "bdaa9ba49b76890acb3c25a240cbf7c53d54649944a21d0b4a3243e3cdf0d0a7"
      end
    end

    on_arm do
      url "https://github.com/octelium/octelium/releases/download/v0.55.0/octelium-linux-arm64.tar.gz"
      sha256 "8472eb6a68634ed9d4d55d089e977c1cf39c54ddb64fcb27d5e39e90b7a3fab1"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.55.0/octeliumctl-linux-arm64.tar.gz"
        sha256 "aeb5bbe52e4baf24d719af4972fabdc50da20d298746c7f3ba2a1d2b9bc3a3b6"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.55.0/octops-linux-arm64.tar.gz"
        sha256 "1262c86e440274882d83238cffb3c65e2ea9359415cf745e19ad64f3eceb5e24"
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