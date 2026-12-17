# Homebrew formula for the DeepSeek Harness CLI (`dsh`), npm package @deepseek-ai/dsh.
#
# 放进自己的 tap：alsesa/homebrew-tap → Formula/dsh-cli.rb
# 安装：brew install alsesa/tap/dsh-cli
# 升级：改 version + url + sha256（另见文件末尾「升级步骤」注释），再 brew update && brew upgrade dsh-cli
#
# 命名说明：不叫 deepseek-harness，是为了不和 homebrew/cask 里的桌面版 cask 同名；
# 也不叫 dsh，因为 homebrew-core 已有同名 formula（Dancer's shell，完全无关的软件）。
class DshCli < Formula
  desc "DeepSeek Harness CLI: profile launcher, plugin manager, web/headless/ACP"
  homepage "https://github.com/deepseek-ai/deepseek-harness"
  url "https://registry.npmjs.org/@deepseek-ai/dsh/-/dsh-0.3.0-rc.3.tgz"
  version "0.3.0-rc.3"
  sha256 "1a2b525d5892a1a5c76558d15d1cc599b2dae3c4fe5266e27172c3d15ddc7b8d"
  license "MIT"

  # 版本钉死而不是跟 latest：本机（Mac mini）web profile 数据由 0.3.0-rc.3 写入，CLI 必须同版本，
  # 否则是降级读 session/storage。fix-token 插件的 engines.dsh 声明为 ^0.3.0-rc.1。
  # npm dist-tags：latest=0.3.0-rc.3 / next=0.3.0-rc.3 / alpha=0.3.0-alpha.1。

  depends_on "node" # 需要 ^24.22.3 || >=26.13.1；brew 的 node 26.x 满足
  depends_on "pnpm" => :recommended # 只有 `dsh plugin ...`（转发 pnpm）用到

  # @deepseek-ai/libreoffice-kit 的预编译 .node 带 @rpath 安装名，头部没有额外填充，
  # Homebrew 默认把 dylib ID 改写成绝对路径时会报 MachO::HeaderPadError；保留 @rpath 即可。
  preserve_rpath

  # 构建期 npm 要从 registry 拉 ~668 个包；Homebrew 5 默认封锁构建期网络，必须显式声明。
  allow_network_access! :build

  def install
    # 不用 std_npm_args：Homebrew 会给 npm 追加 --min-release-age=<冷却期>，把刚发布的
    # 0.3.0-rc.3 依赖整批拒掉（npm ETARGET: No matching version ... with a date before ...）。
    # 这里显式全局安装到 libexec，不传冷却期参数；--ignore-scripts 与 std_npm_args 一致
    # （本包 package.json 没有 scripts，原生依赖以 prebuild 形式随包分发）。
    system "npm", "install",
           "--global",
           "--prefix=#{libexec}",
           "--no-audit", "--no-fund",
           "--ignore-scripts",
           "@deepseek-ai/dsh@#{version}"
    bin.install_symlink libexec.glob("bin/*")
  end

  # brew services start dsh-cli 会由 launchd 拉起 `dsh --profile web`。
  # 注意：LaunchAgent 语义是「登录后启动」；要开机不等登录，得自己写 LaunchDaemon。
  service do
    run [opt_bin/"dsh", "--profile", "web", "--no-open", "--host", "127.0.0.1", "--port", "3080"]
    keep_alive true
    working_dir var
    log_path var/"log/dsh-web.log"
    error_log_path var/"log/dsh-web.err.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dsh --version")
  end
end

# 升级步骤：
#   1. 取新版本 tarball 与哈希：
#      curl -fsSL -o /tmp/dsh.tgz "https://registry.npmjs.org/@deepseek-ai/dsh/-/dsh-<ver>.tgz"
#      shasum -a 256 /tmp/dsh.tgz
#   2. 改上面的 url / sha256 / version。
#   3. 同步改 dsh-fixed-launch-token 的 package.json engines.dsh，并复验
#      connection.authentication.register + webServer.register({auth:"anonymous"}) 两个接缝
#      （0.3.0-rc.3 已复验固定 token 入口）。
#   4. brew update && brew upgrade dsh-cli && brew services restart dsh-cli
#
# 已知限制（个人 tap 可接受，homebrew-core 不允许）：
#   - 构建期联网装依赖，产物不严格可复现；依赖按 semver 解析，没有 lockfile。
#   - Homebrew 的 --min-release-age 冷却期可能拒绝安装「刚发布」的版本，稍等几天即可。
