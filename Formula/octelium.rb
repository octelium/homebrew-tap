class Octelium < Formula
  desc "Octelium CLI suite: octelium, octeliumctl, and octops"
  homepage "https://octelium.com"
  version "0.54.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/octelium/octelium/releases/download/v0.54.0/octelium-darwin-amd64.tar.gz"
      sha256 "2a3be1d8f93cef59b464bae63c97e49766ef3ae1fb7f3bb636e79f1b18b8aba0"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.54.0/octeliumctl-darwin-amd64.tar.gz"
        sha256 "84dea5d8f48c83a998ced32eac611a2b45668772ea16d683c7b88996ae625e26"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.54.0/octops-darwin-amd64.tar.gz"
        sha256 "29b17bc8728df917870c95456b237ca97465dd411c214f1f0d6fa6aa0f608c2f"
      end
    end

    on_arm do
      url "https://github.com/octelium/octelium/releases/download/v0.54.0/octelium-darwin-arm64.tar.gz"
      sha256 "5cb457f0dff0a1a8d915620ea4185805d35a75c229ef2c19d6364d29ff5a6277"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.54.0/octeliumctl-darwin-arm64.tar.gz"
        sha256 "5a35624fd0881f29b562fa69574d66a0c7b8041967f415a646feb32258b8d03b"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.54.0/octops-darwin-arm64.tar.gz"
        sha256 "1a859de322d3e13f4bea0d4e5ebf1cde5164eb9cf603022eae9b46b24bb9b458"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/octelium/octelium/releases/download/v0.54.0/octelium-linux-amd64.tar.gz"
      sha256 "40091d4827f62e2866ba9223f5700054a9614ce7aac3edf24d97f9fb7c365563"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.54.0/octeliumctl-linux-amd64.tar.gz"
        sha256 "dc12b8b8c05f37f78b3e3df3a57b7167672c3ff24dc4cb0efa6592f804b1f42b"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.54.0/octops-linux-amd64.tar.gz"
        sha256 "83213ef97dec45ce6feca3559d6fc55e056c8c2fd4ce72add64535eed51a40fb"
      end
    end

    on_arm do
      url "https://github.com/octelium/octelium/releases/download/v0.54.0/octelium-linux-arm64.tar.gz"
      sha256 "09dc4ee430b4f417e8290f0a443e4c4d0fea3d2b7693bdf252b4bb341702323a"

      resource "octeliumctl" do
        url "https://github.com/octelium/octelium/releases/download/v0.54.0/octeliumctl-linux-arm64.tar.gz"
        sha256 "fe6b2ff67008cacd34d13ac274dbbae99a1f7a49608acc85cfdef0715c034450"
      end

      resource "octops" do
        url "https://github.com/octelium/octelium/releases/download/v0.54.0/octops-linux-arm64.tar.gz"
        sha256 "70cf94a9c93a9f79af717d74475fe9ff61297a1e6c6aaeea47bdfe83fdd49559"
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