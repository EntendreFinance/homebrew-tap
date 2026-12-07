class Entendre < Formula
  desc "Command-line tool for the Entendre accounting platform"
  homepage "https://entendre.ai"
  version "0.1.0-alpha.6"

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/entendre-cli-releases/v0.1.0-alpha.6/entendre-darwin-arm64"
      sha256 "90cb54d9db30d55c244f738b307057db7ae688b62f95fef510bc426ba661f762"
    end
    on_intel do
      url "https://storage.googleapis.com/entendre-cli-releases/v0.1.0-alpha.6/entendre-darwin-x64"
      sha256 "65ef46c2b7c32c5e619e97fc7ad5e9f12d61709792bc97e16f7ef4e2990cc288"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/entendre-cli-releases/v0.1.0-alpha.6/entendre-linux-arm64"
      sha256 "622f2cc0ad894a1196afe6c70d43fcf8e0dbfc39e550aacb5d111d2bff3e21d1"
    end
    on_intel do
      url "https://storage.googleapis.com/entendre-cli-releases/v0.1.0-alpha.6/entendre-linux-x64"
      sha256 "537384452b22d2322b72644c980c7da228384eddf26a7784cbe411e8ab996d2b"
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
