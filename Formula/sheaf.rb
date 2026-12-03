class Sheaf < Formula
  desc "Static site generator for blogs, with typed Elm templates"
  homepage "https://ianramosc.github.io/elm-sheaf/"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/IanRamosC/elm-sheaf/releases/download/v1.1.0/sheaf-darwin-arm64"
      sha256 "0e3ae0f2389467780b72da6ef254692f41c300aeb505f41a21fa306364052265"
    end
    on_intel do
      url "https://github.com/IanRamosC/elm-sheaf/releases/download/v1.1.0/sheaf-darwin-x64"
      sha256 "934cfd7a296a01eb20d5ae90388a85a54ee39907e73717edd3433fb36f2e030a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IanRamosC/elm-sheaf/releases/download/v1.1.0/sheaf-linux-arm64"
      sha256 "82e5855d336a4e72ce27182bff2c067cd911edb9c2bbb6adda808cdd33f77c42"
    end
    on_intel do
      url "https://github.com/IanRamosC/elm-sheaf/releases/download/v1.1.0/sheaf-linux-x64"
      sha256 "8c060736524a91527b857b53c72ec4c5051badb61712634d977ffe52cd1cf4c9"
    end
  end

  def install
    bin.install Dir["sheaf-*"].first => "sheaf"
  end

  def caveats
    <<~EOS
      Sheaf needs Elm 0.19.3 on your PATH: https://guide.elm-lang.org/install/elm.html
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sheaf --version").strip
  end
end
