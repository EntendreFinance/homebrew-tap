class Entendre < Formula
  desc "Command-line tool for the Entendre accounting platform"
  homepage "https://entendre.ai"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/entendre-cli-releases/v0.1.0/entendre-darwin-arm64"
      sha256 "cda652431bf2b769d51206c3dc298addb335ed2b329711bd8ee64645571a6418"
    end
    on_intel do
      url "https://storage.googleapis.com/entendre-cli-releases/v0.1.0/entendre-darwin-x64"
      sha256 "78cd24221c6002106edf85777c8e975a8d7a86284b13dc4f4f32928bd39c04b4"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/entendre-cli-releases/v0.1.0/entendre-linux-arm64"
      sha256 "c3b789190cd76d18f8e30d3cbad4008a08104a77e7e608c77bda53268cc13bc1"
    end
    on_intel do
      url "https://storage.googleapis.com/entendre-cli-releases/v0.1.0/entendre-linux-x64"
      sha256 "7daaee7c9be10971ee9c5508fadff218a2a566d5969fcbf4284b25fdc992482b"
    end
  end

  def install
    bin.install Dir["*"].first => "entendre"
    chmod 0755, bin/"entendre"
    generate_completions_from_executable(bin/"entendre", "completion")
  end

  def caveats
    <<~EOS
      Update with: brew upgrade entendre
      On Linux, the login needs libsecret and an unlocked keyring.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/entendre --version")
  end
end
