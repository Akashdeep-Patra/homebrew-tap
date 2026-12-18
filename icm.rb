# typed: false
# frozen_string_literal: true

class Icm < Formula
  desc "Portable memory, local knowledge graph, and safe cleanup for coding agents"
  homepage "https://github.com/Akashdeep-Patra/icm-agent-memory"
  version "1.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/Akashdeep-Patra/icm-agent-memory/releases/download/v1.2.1/icm-darwin-amd64"
      sha256 "eb20fc657c2465203f649d690491123614e1e4b2dcddbf58cc184b20c6140d57"
    else
      url "https://github.com/Akashdeep-Patra/icm-agent-memory/releases/download/v1.2.1/icm-darwin-arm64"
      sha256 "6b456d0d64ff6de25b92923a3df7ef0fde7b7f7a8fffa456be66584045d1d592"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Akashdeep-Patra/icm-agent-memory/releases/download/v1.2.1/icm-linux-amd64"
      sha256 "d7cbb06ec994f1b6b7169c588b91acb6d0943c0154958664479802f9248f0dc2"
    else
      url "https://github.com/Akashdeep-Patra/icm-agent-memory/releases/download/v1.2.1/icm-linux-arm64"
      sha256 "0b7a01cfac6550e6b61860c600e1cdb72158838b131003c750e9daaff2e5d8c3"
    end
  end

  def install
    bin.install Dir["icm-*"].first => "icm"
  end

  test do
    assert_match "icm #{version}", shell_output("#{bin}/icm version")
  end
end
