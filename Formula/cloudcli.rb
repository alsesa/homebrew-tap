class Cloudcli < Formula
  desc "Web-based UI for Claude Code CLI and other coding agents"
  homepage "https://cloudcli.ai"
  url "https://registry.npmjs.org/@cloudcli-ai/cloudcli/-/cloudcli-1.37.13.tgz"
  version "1.37.13"
  sha256 "b24ee81d7ac6a978210e9f3370e9d4284f0e493360b6d59706fbe984fe2e80c0"
  license "AGPL-3.0-or-later"

  livecheck do
    url "https://registry.npmjs.org/@cloudcli-ai/cloudcli/latest"
    regex(/"version"\s*:\s*"([^"]+)"/i)
  end

  depends_on "node"

  # 升级方式：改上面的 url 版本号与 sha256（npm tag 的 tarball 哈希），
  # 然后 brew reinstall cloudcli；用户配置在 ~/.cloudcli，不受影响。

  def install
    system "npm", "install", *std_npm_args
    pkg = libexec/"lib/node_modules/@cloudcli-ai/cloudcli"

    # better-sqlite3 的预编译包与 Homebrew node 的 ABI 不匹配（node-v147），
    # 首次启动会报 "Could not locate the bindings file"；在原地重编一次。
    cd pkg do
      system "npm", "rebuild", "better-sqlite3"
    end

    # cli.js 来自 npm 包，没有可执行位；用包装脚本调 node，避免依赖 shebang
    (bin/"cloudcli").write <<~EOS
      #!/bin/bash
      exec "#{formula_opt_bin("node")}/node" "#{pkg}/dist-server/server/modules/cli/cli.js" "$@"
    EOS
    chmod 0755, bin/"cloudcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloudcli --version")
  end
end
