cask "rampp" do
  version "0.3.0"
  sha256 "4a21ba6b94dd5ac34f950f63ff9199ac7b7131968a33d71de9a22676cffe2c23"

  url "https://github.com/luvmad/rampp-releases/releases/download/v#{version}/rampp-macos.dmg"
  name "rampp"
  desc "Fast, native local dev stack: Apache, PHP, MariaDB, MySQL, PostgreSQL, Redis"
  homepage "https://github.com/luvmad/rampp"

  depends_on macos: ">= :big_sur"

  app "rampp.app"
end
