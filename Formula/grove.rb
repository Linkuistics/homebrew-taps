require "json"
require "shellwords"

class Grove < Formula
  desc "Hierarchical, self-extending workstream tool for AI agents"
  homepage "https://github.com/Linkuistics/grove"
  version "22.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Linkuistics/grove/releases/download/v22.15.0/grove-v22.15.0-aarch64-apple-darwin.tar.xz"
      sha256 "fb06bc443f8f908a43a38f5013b0c0caf2b68e75a1bd294d98e08b52487700c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Linkuistics/grove/releases/download/v22.15.0/grove-v22.15.0-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "752142adcdfdcd17ac421fcb9e1b45febd69b2824c2300044676a35c4c4c898c"
    end
    on_intel do
      url "https://github.com/Linkuistics/grove/releases/download/v22.15.0/grove-v22.15.0-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aeb018616e2d0062419f903b94ee1ec5861aa2de8b082eb8ffa7296d69fe83ee"
    end
  end

  disable! date: "2027-01-01",
           because: "now ships in Ravel. Follow the migration instructions at https://github.com/Linkuistics/Ravel/releases/tag/v2.1.0",
           replacement_formula: "linkuistics/taps/ravel"

  def install
    odie "Grove now ships in Ravel. See https://github.com/Linkuistics/Ravel/releases/tag/v2.1.0"
  end
end
