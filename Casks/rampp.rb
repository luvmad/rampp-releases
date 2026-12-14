cask "rampp" do
  version "0.3.1"
  sha256 "c63d1cd87ff092e6cf80be65799addb2bdd482e9f17b528ea58c39268dc53510"

  url "https://github.com/luvmad/rampp-releases/releases/download/v#{version}/rampp-installer-macos.dmg"
  name "rampp"
  desc "Fast, native local dev stack: Apache, PHP, MariaDB, MySQL, PostgreSQL, Redis"
  homepage "https://github.com/luvmad/rampp"

  depends_on macos: ">= :big_sur"

  app "rampp.app"
end
