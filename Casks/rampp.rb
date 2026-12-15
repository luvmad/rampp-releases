cask "rampp" do
  version "0.3.5"
  sha256 "829a41506b094820d71c2eefa7d415fcfd3c36bacae63aaac96a3bef777a85fd"

  url "https://github.com/luvmad/rampp-releases/releases/download/v#{version}/rampp-installer-macos.dmg"
  name "rampp"
  desc "Fast, native local dev stack: Apache, PHP, MariaDB, MySQL, PostgreSQL, Redis"
  homepage "https://github.com/luvmad/rampp"

  depends_on macos: ">= :big_sur"

  app "rampp.app"
end
