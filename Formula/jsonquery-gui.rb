class JsonqueryGui < Formula
  desc "Native desktop GUI for browsing and querying large JSON files"
  homepage "https://github.com/nujufas/jsonquery_gui"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.6.2/jsonquery_gui-0.6.2-macos-aarch64.tar.gz"
      sha256 "a7c0da2141fca0afe8389aedf699b03b5238b294ab783be9c42b8eb0a8edd97f"
    end
    on_intel do
      url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.6.2/jsonquery_gui-0.6.2-macos-x86_64.tar.gz"
      sha256 "f99f42123d097d8046185cbafd2cb3bbe4e958f289309af40545b72e96859a14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.6.2/jsonquery_gui-0.6.2-linux-aarch64.tar.gz"
      sha256 "f708b8534428c94c782e845168e2c08555e2bb1c3e25f9168eaf96f8e443b3e6"
    end
    on_intel do
      url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.6.2/jsonquery_gui-0.6.2-linux-x86_64.tar.gz"
      sha256 "f7f2bdc5039d51362eeeb1589f18889b8a0ac6103bca0ae0f3c2769e1420676f"
    end
  end

  def install
    # jsonquery-mcp: the MCP server's program, for an AI assistant that starts its servers itself
    bin.install "jsonquery_gui", "jsonquery-mcp"
  end

  test do
    assert_path_exists bin/"jsonquery_gui"
    # --version prints and opens no window, so it runs where there is no display.
    assert_match version.to_s, shell_output("#{bin}/jsonquery_gui --version")
    assert_match version.to_s, shell_output("#{bin}/jsonquery-mcp --version")
  end
end
