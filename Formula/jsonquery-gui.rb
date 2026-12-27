class JsonqueryGui < Formula
  desc "Native desktop GUI for browsing and querying large JSON files"
  homepage "https://github.com/nujufas/jsonquery_gui"
  version "0.6.1"
  license "MIT"

  on_linux do
    url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.6.1/jsonquery_gui-0.6.1-linux-x86_64.tar.gz"
    sha256 "61eccd6f0458da0572c91842464fbfd702bbb538e764564e04edbb0408323824"
  end

  def install
    # jsonquery-mcp: the MCP server's program, for an AI assistant that starts its servers itself
    bin.install "jsonquery_gui", "jsonquery-mcp"
  end

  test do
    assert_predicate bin/"jsonquery_gui", :exist?
    # --version prints and opens no window, so it runs where there is no display.
    assert_match version.to_s, shell_output("#{bin}/jsonquery_gui --version")
    assert_match version.to_s, shell_output("#{bin}/jsonquery-mcp --version")
  end
end
