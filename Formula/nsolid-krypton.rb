class NsolidKrypton < Formula
  desc "N|Solid Runtime Krypton"
  homepage "https://nodesource.com/products/nsolid"

  if Hardware::CPU.intel?
    url "https://s3-us-west-2.amazonaws.com/nodesource-public-downloads/24.24.0-ns6.3.12/artifacts/binaries/nsolid-v6.3.12-krypton-darwin-x64.tar.gz"
    sha256 "d9b613d53d1d3ff8b66b08f14304a015aebeebe6c9c07cc6a48c06307ef46c78"
  elsif Hardware::CPU.arm?
    url "https://s3-us-west-2.amazonaws.com/nodesource-public-downloads/24.24.0-ns6.3.12/artifacts/binaries/nsolid-v6.3.12-krypton-darwin-arm64.tar.gz"
    sha256 "ede23f25f9a3e49c6408fd88f4385b4cedc92ce08ba339f4fcf3fea91bb4d073"
  end

  conflicts_with "node", because: "N|Solid replaces NodeJS"
  conflicts_with "nsolid-hydrogen", because: "N|Solid Krypton replaces N|Solid Hydrogen"
  conflicts_with "nsolid-iron", because: "N|Solid Krypton replaces N|Solid Iron"
  conflicts_with "nsolid-jod", because: "N|Solid Krypton replaces N|Solid Jod"
  conflicts_with "nsolid-lithium", because: "N|Solid Lithium replaces N|Solid Krypton"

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
