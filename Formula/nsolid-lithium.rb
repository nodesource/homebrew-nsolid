class NsolidLithium < Formula
  desc "N|Solid Runtime Lithium"
  homepage "https://nodesource.com/products/nsolid"

  if Hardware::CPU.intel?
    url "https://s3-us-west-2.amazonaws.com/nodesource-public-downloads/26.15.1-ns6.3.12/artifacts/binaries/nsolid-v6.3.12-lithium-darwin-x64.tar.gz"
    sha256 "47e30a4d09210c71db8c053f2896d61b5823e38ed8a2b9092c7b2b80c4b03d49"
  elsif Hardware::CPU.arm?
    url "https://s3-us-west-2.amazonaws.com/nodesource-public-downloads/26.15.1-ns6.3.12/artifacts/binaries/nsolid-v6.3.12-lithium-darwin-arm64.tar.gz"
    sha256 "0e910cac62141a17a77323dcbe1e7e2255ccbe4619a55dbbc0e1f53c1199c1f9"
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
