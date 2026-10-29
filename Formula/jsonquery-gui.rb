class JsonqueryGui < Formula
  desc "Native desktop GUI for browsing and querying large JSON files"
  homepage "https://github.com/nujufas/jsonquery_gui"
  version "0.5.3"
  license "MIT"

  on_linux do
    url "https://github.com/nujufas/jsonquery_gui/releases/download/v0.5.3/jsonquery_gui-0.5.3-linux-x86_64.tar.gz"
    sha256 "cab002cc6f92cd202f2f5704121b3d767b8177c5b3da150a7afaf5c44111235d"
  end

  def install
    bin.install "jsonquery_gui"
  end

  test do
    assert_predicate bin/"jsonquery_gui", :exist?
  end
end
