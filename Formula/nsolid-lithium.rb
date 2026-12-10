class NsolidLithium < Formula
  desc "N|Solid Runtime Lithium"
  homepage "https://nodesource.com/products/nsolid"

  if Hardware::CPU.intel?
    url "https://s3-us-west-2.amazonaws.com/nodesource-public-downloads/26.15.0-ns6.3.11/artifacts/binaries/nsolid-v6.3.11-lithium-darwin-x64.tar.gz"
    sha256 "8cddae78ac09652ab4be432b2ab65e2a6f0e42aec8446c7d2c4ca57c260b8a64"
  elsif Hardware::CPU.arm?
    url "https://s3-us-west-2.amazonaws.com/nodesource-public-downloads/26.15.0-ns6.3.11/artifacts/binaries/nsolid-v6.3.11-lithium-darwin-arm64.tar.gz"
    sha256 "ac6c65592a61bdb81d235a4e871014f2c064914fe8845ed8cb474123281472d6"
  end

  conflicts_with "node", because: "N|Solid replaces NodeJS"
  conflicts_with "nsolid-hydrogen", because: "N|Solid Lithium replaces N|Solid Hydrogen"
  conflicts_with "nsolid-iron", because: "N|Solid Lithium replaces N|Solid Iron"
  conflicts_with "nsolid-jod", because: "N|Solid Lithium replaces N|Solid Jod"
  conflicts_with "nsolid-krypton", because: "N|Solid Lithium replaces N|Solid Krypton"

  option "without-node", "Avoids symlinking node, npm, and npx in /usr/local/bin/ to the N|Solid versions"

  def install
    lib.install Dir["lib/*"]
    share.install Dir["share/*"]
    include.install Dir["include/*"]
    if build.without? "node"
      bin.install Dir["bin/nsolid"], Dir["bin/nsolid-cli"]
    else
      bin.install Dir["bin/*"]
    end
  end

  test do
    system "nsolid", "-vv"
    system "nsolid-cli", "-v"
  end
end
