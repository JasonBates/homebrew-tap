cask "aerospace-alpha" do
  version "2.5.2"
  sha256 "83adb8a83ffb5d5561d9246a8866d5d9f34381f2e5dc8e01cbf260964753f4a3"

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
