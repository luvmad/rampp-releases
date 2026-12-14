cask "rampp" do
  version "0.3.4"
  sha256 "009be1bcfe04ee05bb41fc083f61639f87829d27860646e599c8edf005f90175"

  url "https://github.com/luvmad/rampp-releases/releases/download/v#{version}/rampp-installer-macos.dmg"
  name "rampp"
  desc "Fast, native local dev stack: Apache, PHP, MariaDB, MySQL, PostgreSQL, Redis"
  homepage "https://github.com/luvmad/rampp"

  depends_on macos: ">= :big_sur"

  app "rampp.app"
end
