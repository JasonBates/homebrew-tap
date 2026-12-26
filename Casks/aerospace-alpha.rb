cask "aerospace-alpha" do
  version "2.5.4"
  sha256 "ed2e8079ab9b15f35ffbe44a6c72f04f2194ecb323a73035088bb3ff9915310f"

  url "https://github.com/JasonBates/AeroSpace-Alpha/releases/download/v#{version}/AeroSpace-Alpha-v#{version}.zip"
  name "AeroSpace Alpha"
  desc "Tiling window manager for large and multi-monitor setups, forked from AeroSpace"
  homepage "https://github.com/JasonBates/AeroSpace-Alpha"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: [
    "nikitabobko/tap/aerospace",
    "nikitabobko/tap/aerospace-dev",
  ]
  depends_on macos: :ventura

  app "AeroSpace-Alpha-v#{version}/AeroSpace.app"
  binary "AeroSpace-Alpha-v#{version}/bin/aerospace"
  binary "AeroSpace-Alpha-v#{version}/shell-completion/zsh/_aerospace",
         target: "#{HOMEBREW_PREFIX}/share/zsh/site-functions/_aerospace"
  binary "AeroSpace-Alpha-v#{version}/shell-completion/bash/aerospace",
         target: "#{HOMEBREW_PREFIX}/etc/bash_completion.d/aerospace"
  binary "AeroSpace-Alpha-v#{version}/shell-completion/fish/aerospace.fish",
         target: "#{HOMEBREW_PREFIX}/share/fish/vendor_completions.d/aerospace.fish"

  Dir["#{staged_path}/AeroSpace-Alpha-v#{version}/manpage/*"].each { |man| manpage man }

  uninstall quit: "bobko.aerospace"
end
