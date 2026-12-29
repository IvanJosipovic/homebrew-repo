cask "kubeui" do
  arch arm: "arm64", intel: "x64"

  version "1.11.0"
  sha256 arm:   "d7c6190d74838f31ddf14fa0c922069adc9a212014708743fd65344782809bab",
         intel: "2a08ab90e12aaa274f361e23dfc15f9ad7b56095e1be07d9be06e44e2376575a"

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
