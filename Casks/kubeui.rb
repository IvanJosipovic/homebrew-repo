cask "kubeui" do
  arch arm: "arm64", intel: "x64"

  version "1.10.0"
  sha256 arm:   "dcced7572ea7c11e9dd436339e51dfc56659e1d6362bdee2cbc389f812af4a36",
         intel: "6537b99fdb02870a742d3565ce11d8357c8486441313c632dbe77f94c63f2546"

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
