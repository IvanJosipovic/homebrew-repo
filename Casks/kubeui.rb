cask "kubeui" do
  arch arm: "arm64", intel: "x64"

  version "1.9.2"
  sha256 arm:   "03aa808fa4e4156ae836ff737e44e4d225568050e8b217494c8318aca1937d01",
         intel: "467e37a0000167c2dacc2bc696575fad44d40577bcc02ebc607f6a7e38589d1d"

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
