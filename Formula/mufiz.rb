class Mufiz < Formula
  desc "Mufi Lang with Ziggyness"
  homepage "https://github.com/Mustafif/MufiZ"

  version = "0.11.0"

  url "https://github.com/Mustafif/MufiZ/releases/download/v0.11.0/mufiz_0.11.0_x86_64-linux.zip"
  sha256 "1d0679594118b6e0aa7d55bdd81c65fb8f698ad8a6f0cb908113b7599efe15e8"
  license "GPL-2.0-only"

  # URL and SHA256 hash for ARM Mac
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Mustafif/MufiZ/releases/download/v0.11.0/mufiz_0.11.0_aarch64-macos.zip"
      sha256 "31000c0633bf14df9c150dc380531a30d61348110bc5c29a0ac478850f986a77"
    else
      # URL and SHA256 hash for Intel Mac
      url "https://github.com/Mustafif/MufiZ/releases/download/v0.11.0/mufiz_0.11.0_x86_64-macos.zip"
      sha256 "f811f816a8b8ca031482ea405dd5df191381c41ef21fc5856510ba97f5cbe64f"
    end
  end

  def install
    # Move the binary to /usr/local/bin
    bin.install "mufiz"
  end

  test do
    # Add a simple test here if possible
    system "#{bin}/mufiz", "--version"
  end
end
