class Rush < Formula
  desc "A modern shell with clean syntax, structured pipelines, and LLM agent protocol"
  homepage "https://github.com/mhasse1/rush"
  license "BSL-1.1"
  version "0.9.0-beta"

  on_macos do
    on_arm do
      url "https://github.com/mhasse1/rush/releases/download/v0.9.0-beta/rush-0.9.0-beta-osx-arm64.tar.gz"
      sha256 "b361ae66f7d1cdd81f0021ea4d6b5e22fd152957bf4cc0784f012ca38c4bc771"
    end

    on_intel do
      url "https://github.com/mhasse1/rush/releases/download/v0.9.0-beta/rush-0.9.0-beta-osx-x64.tar.gz"
      sha256 "583eda513a5ddec56b6f030c7d582597bd61eb598038433929e63546670257f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mhasse1/rush/releases/download/v0.9.0-beta/rush-0.9.0-beta-linux-arm64.tar.gz"
      sha256 "f320dd0fdb547292b7e9198d565ea158704156d85755d14355738368437710e2"
    end

    on_intel do
      url "https://github.com/mhasse1/rush/releases/download/v0.9.0-beta/rush-0.9.0-beta-linux-x64.tar.gz"
      sha256 "238cc7922ed138e66e2b79c0f684a72de440dea14cc3fd83baae9f79829d1abb"
    end
  end

  def install
    bin.install "rush"
  end

  test do
    assert_match "rush", shell_output("#{bin}/rush --version")
  end
end
