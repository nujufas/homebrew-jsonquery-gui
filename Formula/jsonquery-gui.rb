class JsonqueryGui < Formula
  desc "Native desktop GUI for browsing and querying large JSON files"
  homepage "https://github.com/nujufas/jsonquery_gui"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.6.1/jsonquery_gui-0.6.1-macos-aarch64.tar.gz"
      sha256 "054c27550de2750b6f5e988fa458a8bdf49cb53a185188414be52460c730fef1"
    end
    on_intel do
      url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.6.1/jsonquery_gui-0.6.1-macos-x86_64.tar.gz"
      sha256 "cb799149bad2e2e34339f2617945a332fa420c80fb7bc69467357dcd2edae62a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.6.1/jsonquery_gui-0.6.1-linux-aarch64.tar.gz"
      sha256 "414b76984587b2682152aea13fa2814eb54e6a037bf5ad83a8b93effd63c64c0"
    end
    on_intel do
      url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.6.1/jsonquery_gui-0.6.1-linux-x86_64.tar.gz"
      sha256 "61eccd6f0458da0572c91842464fbfd702bbb538e764564e04edbb0408323824"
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
