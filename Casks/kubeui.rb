cask "kubeui" do
  arch arm: "arm64", intel: "x64"

  version "1.12.0"
  sha256 arm:   "f3e9dbe6a759c19b8ed14232d40602e268b8c73ccef728c12670b04a8c049504",
         intel: "090d3c9695c5ea27d6f40bca58bb557ccf405c29f176741cb8d99e7750a62913"

  url "https://github.com/IvanJosipovic/KubeUI/releases/download/v#{version}/KubeUI-osx-#{arch}-Portable.zip"
  name "KubeUI"
  desc "Kubernetes User Interface"
  homepage "https://kubeui.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "KubeUI.app"

  zap trash: "~/.kubeui"
end
