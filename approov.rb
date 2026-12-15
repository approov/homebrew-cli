# Homebrew formula for the Approov CLI.
#
# Binaries come from the approov/approov-cli release repository; this tap holds only the
# formula. Update by bumping `version` and replacing both sha256 values with the matching
# lines from that release's SHA256SUMS:
#
#     curl -fL https://github.com/approov/approov-cli/releases/download/v<ver>/SHA256SUMS

class Approov < Formula
  desc "Administration and integration tooling for Approov mobile app attestation"
  homepage "https://approov.io"
  version "3.7.1"
  # Commercial licence — no SPDX identifier applies.
  license :cannot_represent

  on_macos do
    # Universal build: one binary serves both arm64 and x86_64.
    url "https://github.com/approov/approov-cli/releases/download/v#{version}/approov-#{version}-darwin-universal.tar.gz"
    sha256 "0c70f43652a86d329b9197c34a62315529e90e7046715e67175190c5a3410de5"
  end

  on_linux do
    on_intel do
      url "https://github.com/approov/approov-cli/releases/download/v#{version}/approov-#{version}-linux-amd64.tar.gz"
      sha256 "a5d6839c06ecf7c503a35fc863dcef5e45b42c477fb0e98c9b5f6f4fbf8f47c3"
    end
    # No arm64 Linux build is published yet; add an on_arm block here when one ships.
  end

  def install
    bin.install "approov"
  end

  test do
    assert_match "Approov Tool #{version}", shell_output("#{bin}/approov 2>&1", 1)
  end
end
