cask "kubeui" do
  arch arm: "arm64", intel: "x64"

  version "1.9.0"
  sha256 arm:   "7a7e169d7eaec6a8cb15c8e24811746f84e6bca23d0d5d4d5e9c0b8eb3f6baf6",
         intel: "864bd9a04f7c2ba7928d8d18cded41ff229c391b4a0a1321b2bee345c34bf3fd"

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
