# From homebrew-core, which removed it on 2025-10-25:
# https://github.com/Homebrew/homebrew-core/blob/972563da9aae4d6638943919020901d8b2ed826f/Formula/o/openssl@1.1.rb
# OpenSSL 1.1.1 has had no public releases since 1.1.1w. It is here for python@2,
# with the security fixes that others have backported.
class OpensslAT11 < Formula
  desc "Cryptography and SSL/TLS Toolkit"
  homepage "https://openssl.org/"
  url "https://www.openssl.org/source/openssl-1.1.1w.tar.gz"
  mirror "https://www.openssl.org/source/old/1.1.1/openssl-1.1.1w.tar.gz"
  mirror "https://github.com/openssl/openssl/releases/download/OpenSSL_1_1_1w/openssl-1.1.1w.tar.gz"
  sha256 "cf3098950cb4d853ad95c0841f1f9c6d3dc102dccfcacd521d93925208b76ac8"
  license "OpenSSL"
  revision 1
  version_scheme 1

  bottle do
    root_url "https://github.com/sambrightman/homebrew-patience/releases/download/openssl@1.1-1.1.1w_1"
    sha256 arm64_tahoe:  "d40ded3ddad77393ae527e730bf6ce982193caa1abb5684d7ce36e981a253e5c"
    sha256 tahoe:        "c3adde96ad2c9d3a16c42f96dd164c1e230fffc5baf9af774a6e2443d0905dca"
    sha256 x86_64_linux: "3b6762a6ae8e9280349cd5dde2d8e1c73a669bc8addd4a17957bf3d351b10491"
  end

  keg_only :versioned_formula

  depends_on "ca-certificates"

  on_linux do
    resource "Test::Harness" do
      url "https://cpan.metacpan.org/authors/id/L/LE/LEONT/Test-Harness-3.44.tar.gz"
      mirror "http://cpan.metacpan.org/authors/id/L/LE/LEONT/Test-Harness-3.44.tar.gz"
      sha256 "7eb591ea6b499ece6745ff3e80e60cee669f0037f9ccbc4e4511425f593e5297"
    end

    resource "Test::More" do
      url "https://cpan.metacpan.org/authors/id/E/EX/EXODIST/Test-Simple-1.302195.tar.gz"
      mirror "http://cpan.metacpan.org/authors/id/E/EX/EXODIST/Test-Simple-1.302195.tar.gz"
      sha256 "b390bb23592e0b946c95adbb3c30b11bc634a286b2847be611ad929c57e39a6c"
    end

    resource "ExtUtils::MakeMaker" do
      url "https://cpan.metacpan.org/authors/id/B/BI/BINGOS/ExtUtils-MakeMaker-7.70.tar.gz"
      mirror "http://cpan.metacpan.org/authors/id/B/BI/BINGOS/ExtUtils-MakeMaker-7.70.tar.gz"
      sha256 "f108bd46420d2f00d242825f865b0f68851084924924f92261d684c49e3e7a74"
    end
  end

  # Debian 11's fixes for the 24 vulnerabilities published up to June 2026.
  # Patches that only add tests are left out if they need binary files or copies,
  # which patch can't create.
  patch do
    url "https://archive.debian.org/debian-security/pool/updates/main/o/openssl/openssl_1.1.1w-0+deb11u8.debian.tar.xz"
    sha256 "1b9aab73493a39ccab81f22092abce8d4857deeb5a084c2dcf89e60ec108c818"
    apply "patches/CVE-2023-5678.patch",
          "patches/CVE-2024-0727-1.patch",
          "patches/CVE-2024-2511.patch",
          "patches/CVE-2024-4741.patch",
          "patches/CVE-2024-5535-1.patch",
          "patches/CVE-2024-5535-2.patch",
          "patches/CVE-2024-5535-3.patch",
          "patches/CVE-2024-5535-4.patch",
          "patches/CVE-2024-5535-5.patch",
          "patches/CVE-2024-5535-6.patch",
          "patches/CVE-2024-5535-7.patch",
          "patches/CVE-2024-5535-8.patch",
          "patches/CVE-2024-9143.patch",
          "patches/0001-Fix-timing-side-channel-in-ECDSA-signature-computati.patch",
          "patches/CVE-2025-9230.patch",
          "patches/Fix-heap-buffer-overflow-in-BIO_f_linebuffer.patch",
          "patches/Fix-OCB-AES-NI-HW-stream-path-unauthenticated-unencrypted.patch",
          "patches/Harden-ASN1_mbstring_ncopy.patch",
          "patches/Check-return-code-of-UTF8_putc.patch",
          "patches/Verify-ASN1-object-s-types-before-attempting-to-access-th.patch",
          "patches/Add-NULL-check-to-PKCS12_item_decrypt_d2i_ex.patch",
          "patches/Ensure-ASN1-types-are-checked-before-use.patch",
          "patches/dane_match_cert-should-X509_free-on-mcert-instead.patch",
          "patches/Fix-NULL-Dereference-When-Delta-CRL-Lacks-CRL-Number-Exte.patch",
          "patches/Fix-NULL-deref-in-ec-dh_cms_set_shared_info.patch",
          "patches/Fix-NULL-deref-in-rsa_cms_decrypt.patch",
          "patches/Reject-oversized-inputs-in-ASN1_mbstring_ncopy.patch",
          "patches/cms-kek_unwrap_key-Fix-out-of-bounds-read-in-check-byte-v.patch",
          "patches/Avoid-length-truncation-in-ASN1_STRING_set.patch",
          "patches/Fix-potential-NULL-dereference-processing-CMS-PasswordRec.patch",
          "patches/Fix-possible-use-after-free-in-OpenSSL-PKCS7_verify.patch"
  end

  # Later fixes, backported here from newer branches. Not fixed: CVE-2026-35189,
  # CVE-2026-54872, CVE-2026-54874, CVE-2026-75806, CVE-2026-77696,
  # CVE-2026-95690 and CVE-2026-120664, all of low severity.
  patch do
    file "patches/openssl@1.1/0001-CVE-2026-63072.patch"
  end

  patch do
    file "patches/openssl@1.1/0002-CVE-2026-84782.patch"
  end

  patch do
    file "patches/openssl@1.1/0003-CVE-2026-84786.patch"
  end

  patch do
    file "patches/openssl@1.1/0004-CVE-2026-107493.patch"
  end

  patch do
    file "patches/openssl@1.1/0005-CVE-2026-107496.patch"
  end

  # The tests run clients and servers on this machine.
  allow_network_access! :build

  # SSLv2 died with 1.1.0, so no-ssl2 no longer required.
  # SSLv3 & zlib are off by default with 1.1.0 but this may not
  # be obvious to everyone, so explicitly state it for now to
  # help debug inevitable breakage.
  def configure_args
    args = %W[
      --prefix=#{prefix}
      --openssldir=#{openssldir}
      no-ssl3
      no-ssl3-method
      no-zlib
    ]
    on_linux do
      args += (ENV.cflags || "").split
      args += (ENV.cppflags || "").split
      args += (ENV.ldflags || "").split
      args << "enable-md2"
    end
    args
  end

  def install
    if OS.linux?
      ENV.prepend_create_path "PERL5LIB", buildpath/"lib/perl5"
      ENV.prepend_path "PATH", buildpath/"bin"

      %w[ExtUtils::MakeMaker Test::Harness Test::More].each do |r|
        resource(r).stage do
          system "perl", "Makefile.PL", "INSTALL_BASE=#{buildpath}"
          system "make", "PERL5LIB=#{ENV["PERL5LIB"]}", "CC=#{ENV.cc}"
          system "make", "install"
        end
      end
    end

    # This could interfere with how we expect OpenSSL to build.
    ENV.delete("OPENSSL_LOCAL_CONFIG_DIR")

    # This ensures where Homebrew's Perl is needed the Cellar path isn't
    # hardcoded into OpenSSL's scripts, causing them to break every Perl update.
    # Whilst our env points to opt_bin, by default OpenSSL resolves the symlink.
    ENV["PERL"] = formula_opt_bin("perl")/"perl" if which("perl") == formula_opt_bin("perl")/"perl"

    arch_args = []
    if OS.mac?
      arch_args += %W[darwin64-#{Hardware::CPU.arch}-cc enable-ec_nistp_64_gcc_128]
    elsif Hardware::CPU.intel?
      arch_args << (Hardware::CPU.is_64_bit? ? "linux-x86_64" : "linux-elf")
    elsif Hardware::CPU.arm?
      arch_args << (Hardware::CPU.is_64_bit? ? "linux-aarch64" : "linux-armv4")
    end

    system "perl", "./Configure", *(configure_args + arch_args)
    system "make"
    system "make", "install", "MANDIR=#{man}", "MANSUFFIX=ssl"
    system "make", "test"

    # Prevent `brew` from pruning the `certs` and `private` directories.
    touch %w[certs private].map { |subdir| openssldir/subdir/".keepme" }
  end

  def openssldir
    pkgetc
  end

  post_install_steps do
    symlink "{{etc}}/ca-certificates/cert.pem", "{{pkgetc}}/cert.pem", overwrite: true
  end

  def caveats
    <<~EOS
      A CA file has been bootstrapped using certificates from the system
      keychain. To add additional certificates, place .pem files in
        #{openssldir}/certs

      and run
        #{opt_bin}/c_rehash
    EOS
  end

  test do
    # Make sure the necessary .cnf file exists, otherwise OpenSSL gets moody.
    assert_path_exists pkgetc/"openssl.cnf", "OpenSSL requires the .cnf file for some functionality"

    # Check OpenSSL itself functions as expected.
    (testpath/"testfile.txt").write("This is a test file")
    expected_checksum = "e2d0fe1585a63ec6009c8016ff8dda8b17719a637405a4e23c0ff81339148249"
    system bin/"openssl", "dgst", "-sha256", "-out", "checksum.txt", "testfile.txt"
    open("checksum.txt") do |f|
      checksum = f.read(100).split("=").last.strip
      assert_equal checksum, expected_checksum
    end
  end
end
