cask "kubeui" do
  arch arm: "arm64", intel: "x64"

  version "1.9.3"
  sha256 arm:   "20c67f45390f99d7ab7be677597cf44dfb4f739b0ac40c8ca74b24afa47e5c23",
         intel: "9d226a068aec1083d15f1574946ad146af7b036f849fc26e7be1b97a89ca3199"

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
