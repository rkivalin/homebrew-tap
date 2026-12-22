# Written by release/homebrew.sh of https://github.com/rkivalin/dnsforge from
# its release/homebrew.rb, which is where a change to this formula is made.
class Dnsforge < Formula
  desc "Declarative DNS zone manager with Rhai scripting"
  homepage "https://github.com/rkivalin/dnsforge"
  url "https://github.com/rkivalin/dnsforge/archive/refs/tags/v1.68.tar.gz"
  sha256 "ebaa8b2ed772f6a6f1101d94fb3b84d75e2ca80b62f7540166ef837d9438abdf"
  license "MIT"

  depends_on "rust" => :build

  def install
    ENV["DNSFORGE_VERSION"] = version.to_s
    system "cargo", "install", *std_cargo_args
    pkgshare.install "examples"
  end

  test do
    assert_equal "dnsforge #{version}\n", shell_output("#{bin}/dnsforge --version")
  end
end
