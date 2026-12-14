cask "rampp" do
  version "0.3.2"
  sha256 "b3040ea2832abdf5f25b603cdd1d58ca0e08b680d6b70aa309b141ad1fd8dabe"

  url "https://github.com/luvmad/rampp-releases/releases/download/v#{version}/rampp-installer-macos.dmg"
  name "rampp"
  desc "Fast, native local dev stack: Apache, PHP, MariaDB, MySQL, PostgreSQL, Redis"
  homepage "https://github.com/luvmad/rampp"

  depends_on macos: ">= :big_sur"

  app "rampp.app"
end
