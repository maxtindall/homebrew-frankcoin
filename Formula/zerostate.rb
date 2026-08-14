class Zerostate < Formula
  desc "CLI for 0state — governance by the miners of frankcoin"
  homepage "https://0state.website"
  url "https://github.com/maxtindall/0state/archive/refs/tags/cli-v1.2.0.tar.gz"
  sha256 "c47513cb5ead26d18037f318f980608a9958503b5fd7f1513a162edd58108d6e"
  license "MIT"

  depends_on "node"

  def install
    cd "cli" do
      system "npm", "install"
      libexec.install Dir["*"]
    end
    (bin/"0state").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/0state.mjs" "$@"
    SH
  end

  test do
    assert_match "0state", shell_output("#{bin}/0state help")
  end
end
