class PythonAT2 < Formula
  desc "Interpreted, interactive, object-oriented programming language"
  homepage "https://www.python.org/"
  url "https://www.python.org/ftp/python/2.7.18/Python-2.7.18.tar.xz"
  sha256 "b62c0e7937551d0cc02b8fd5cb0f544f9405bafc9a54d3808ed4594812edef43"
  revision 5

  bottle do
    root_url "https://github.com/sambrightman/homebrew-patience/releases/download/python@2-2.7.18_5"
    sha256 arm64_tahoe:  "c092042c072697f5528f81f3ec3173a49edee2cecfcb124778ea0e32148581a9"
    sha256 tahoe:        "7191adefcbe6d53dc79bc3e1389bc72644e4175374dcfa4334fc6ce13bf99df7"
    sha256 x86_64_linux: "59716cb0c6353d18038e246d0da7eca845787b67f7a78479a9937fef39494307"
  end

  # setuptools remembers the build flags python is built with and uses them to
  # build packages later. Xcode-only systems need different flags.
  pour_bottle? only_if: :clt_installed

  depends_on "pkgconf" => :build
  depends_on "gdbm"
  depends_on "readline"
  depends_on "sambrightman/patience/openssl@1.1"
  depends_on "sqlite"
  uses_from_macos "bzip2"
  uses_from_macos "libffi"
  uses_from_macos "libxcrypt"
  uses_from_macos "ncurses"

  on_linux do
    depends_on "zlib-ng-compat"
  end

  resource "setuptools" do
    url "https://files.pythonhosted.org/packages/b2/40/4e00501c204b457f10fe410da0c97537214b2265247bc9a5bc6edd55b9e4/setuptools-44.1.1.zip"
    sha256 "c67aa55db532a0dadc4d2e20ba9961cbd3ccc84d544e9029699822542b5a476b"
  end

  resource "pip" do
    url "https://files.pythonhosted.org/packages/53/7f/55721ad0501a9076dbc354cc8c63ffc2d6f1ef360f49ad0fbcce19d68538/pip-20.3.4.tar.gz"
    sha256 "6773934e5f5fc3eaa8c5a44949b5b924fc122daa0a8aa9f80c835b4ca2a543fc"
  end

  resource "wheel" do
    url "https://files.pythonhosted.org/packages/c0/6c/9f840c2e55b67b90745af06a540964b73589256cb10cc10057c87ac78fc2/wheel-0.37.1.tar.gz"
    sha256 "e9a504e793efbca1b8e0e9cb979a249cf4a0a7b5b8c9e8b65a5e39d49529c1c4"
  end

  # Security fixes backported by Gentoo, up to 2022, and what their tests need.
  patch do
    url "https://distfiles.gentoo.org/pub/proj/python/patchsets/2.7/python-gentoo-patches-2.7.18_p16.tar.xz"
    sha256 "e6ad71d76e8fcf6f263777c18fca9910ba6b870bce7eaaa270c37d95d16661ce"
    apply "0001-bpo-39017-Avoid-infinite-loop-in-the-tarfile-module-.patch",
          "0002-bpo-39503-CVE-2020-8492-Fix-AbstractBasicAuthHandler.patch",
          "0003-bpo-39603-Prevent-header-injection-in-http-methods-G.patch",
          "0004-bpo-42051-Reject-XML-entity-declarations-in-plist-fi.patch",
          "0005-bpo-41944-No-longer-call-eval-on-content-received-vi.patch",
          "0006-bpo-40791-Make-compare_digest-more-constant-time.-GH.patch",
          "0007-3.6-closes-bpo-42938-Replace-snprintf-with-Python-un.patch",
          "0008-3.6-bpo-42967-only-use-as-a-query-string-separator-G.patch",
          "0009-py2-ize-the-CJK-codec-test.patch",
          "0010-3.6-bpo-43285-Make-ftplib-not-trust-the-PASV-respons.patch",
          "0011-bpo-43075-Fix-ReDoS-in-urllib-AbstractBasicAuthHandl.patch",
          "0012-3.9-bpo-43882-urllib.parse-should-sanitize-urls-cont.patch",
          "0013-Backport-bpo-44022-Fix-http-client-infinite-line-rea.patch",
          "0014-bpo-43124-Fix-smtplib-multiple-CRLF-injection-GH-259.patch",
          "0015-bpo-42278-Use-tempfile.TemporaryDirectory-rather-tha.patch",
          "0016-Fix-accidentally-leaving-one-sub-test-commented-out.patch",
          "0017-bpo-46811-Make-test-suite-support-Expat-2.4.5-GH-314.patch",
          "0018-bpo-46756-Fix-authorization-check-in-urllib.request-.patch"
  end

  # patch for MACOSX_DEPLOYMENT_TARGET on macOS >= 11.0
  # this will never be backported to 2.7, so maintain patch privately
  # https://bugs.python.org/issue42504
  patch do
    url "https://raw.githubusercontent.com/sambrightman/homebrew-patience/47d53fa0ac756b623ae56b4665ba9e52cfa3bab5/patches/python@2/0001-Squash-of-bpo-42504-fixes-backported-to-2.7.patch"
    sha256 "ba72b01936d4a35a1e97e97b888e2093e10700df0b682733adb2661ad7fd6878"
  end

  # patches for Apple Silicon
  # this will never be backported to 2.7, so maintain patch privately
  # https://github.com/pyenv/pyenv/pull/2061
  patch do
    url "https://raw.githubusercontent.com/sambrightman/homebrew-patience/fc5ca758d2c4ffacbb11ee046cc44b74329fd63f/patches/python@2/0001-Detect-arm64-in-configure.patch"
    sha256 "55ecbb6c1b8e2e851dcfed3b26a9d8269739af55ade8d164563875cab6d44a6b"
  end
  patch do
    url "https://raw.githubusercontent.com/sambrightman/homebrew-patience/fc5ca758d2c4ffacbb11ee046cc44b74329fd63f/patches/python@2/0002-Fix-macOS-_tkinter-use-of-Tck-Tk-in-Library-Framewor.patch"
    sha256 "de212642dc73941397b686a5b4310efc7f05147b6c72e46c8508f73a90adc056"
  end
  patch do
    url "https://raw.githubusercontent.com/sambrightman/homebrew-patience/fc5ca758d2c4ffacbb11ee046cc44b74329fd63f/patches/python@2/0003-Support-arm64-in-Mac-Tools-pythonw.patch"
    sha256 "a2ff3ba40f6eebb85dc58b369e6ee6274a5af8b1c2bb4b54e33bf8d4c980d0f5"
  end
  patch do
    url "https://raw.githubusercontent.com/sambrightman/homebrew-patience/fc5ca758d2c4ffacbb11ee046cc44b74329fd63f/patches/python@2/0004-Use-system-libffi-for-Mac-OS-10.15-and-up.patch"
    sha256 "c91dc6d66b1a5aca54eec3944e019708da925fe580e81475f3257bd11b08529a"
  end
  patch do
    url "https://raw.githubusercontent.com/sambrightman/homebrew-patience/fc5ca758d2c4ffacbb11ee046cc44b74329fd63f/patches/python@2/0005-ctypes-use-the-correct-ABI-for-variadic-functions.patch"
    sha256 "ad429a3d29bcb073b3d142534882b777b44d08b05a12e8b172747bbf8422fe53"
  end
  patch do
    url "https://raw.githubusercontent.com/sambrightman/homebrew-patience/fc5ca758d2c4ffacbb11ee046cc44b74329fd63f/patches/python@2/0006-ctypes-probe-libffi-for-ffi_closure_alloc-and-ffi_pr.patch"
    sha256 "e87c717a401c89e4518ea5ae68fb7ad8813a084af98fdfe31db2bc43efc2deaf"
  end
  patch do
    url "https://raw.githubusercontent.com/sambrightman/homebrew-patience/fc5ca758d2c4ffacbb11ee046cc44b74329fd63f/patches/python@2/0007-Remove-QuickTime-from-link-args.patch"
    sha256 "f2a3b73b1660f0443eb75f696660e989667da37728e56f0517ece892e5a6dccb"
  end

  # Fixes for ctypes on newer Macs, and for a test.
  patch do
    file "patches/python@2/0008-ctypes-copy-large-structures-passed-by-value-on-arm64.patch"
  end
  patch do
    file "patches/python@2/0009-ctypes-find-libraries-in-the-macOS-shared-cache.patch"
  end
  patch do
    file "patches/python@2/0010-distutils-tests-allow-macOS-versions-without-a-minor.patch"
  end

  def lib_cellar
    prefix / (OS.mac? ? "Frameworks/Python.framework/Versions/2.7" : "") /
      "lib/python2.7"
  end

  # The HOMEBREW_PREFIX location of site-packages.
  def site_packages
    HOMEBREW_PREFIX/"lib/python2.7/site-packages"
  end

  def install
    # Unset these so that installing pip and setuptools puts them where we want
    # and not into some other Python the user has installed.
    ENV["PYTHONHOME"] = nil
    ENV["PYTHONPATH"] = nil

    args = %W[
      --prefix=#{prefix}
      --enable-ipv6
      --datarootdir=#{share}
      --datadir=#{share}
      --without-ensurepip
    ]
    args << (OS.mac? ? "--enable-framework=#{frameworks}" : "--enable-shared")

    # See upstream bug report from 22 Jan 2018 "Significant performance problems
    # with Python 2.7 built with clang 3.x or 4.x"
    # https://bugs.python.org/issue32616
    # https://github.com/Homebrew/homebrew-core/issues/22743
    if DevelopmentTools.clang_build_version >= 802 &&
       DevelopmentTools.clang_build_version < 902
      args << "--without-computed-gotos"
    end

    args << "--without-gcc" if ENV.compiler == :clang

    cflags   = []
    ldflags  = []
    cppflags = []

    if OS.mac?
      # Help Python's build system (setuptools/pip) to build things on SDK-based systems
      # The setup.py looks at "-isysroot" to get the sysroot (and not at --sysroot)
      cflags  << "-isysroot #{MacOS.sdk_path}" << "-I#{MacOS.sdk_path}/usr/include"
      ldflags << "-isysroot #{MacOS.sdk_path}"
      # For the Xlib.h, Python needs this header dir with the system Tk
      # Yep, this needs the absolute path where zlib needed a path relative
      # to the SDK.
      cflags  << "-I#{MacOS.sdk_path}/System/Library/Frameworks/Tk.framework/Versions/8.5/Headers"
    end

    if OS.mac?
      # setup.py only finds gdbm by itself when Homebrew is in /usr/local.
      cppflags << "-I#{formula_opt_include("gdbm")}"
      ldflags << "-L#{formula_opt_lib("gdbm")}"
    end

    # Python's setup.py parses CPPFLAGS and LDFLAGS to learn search
    # paths for the dependencies of the compiled extension modules.
    # See Homebrew/linuxbrew#420, Homebrew/linuxbrew#460, and Homebrew/linuxbrew#875
    unless OS.mac?
      if build.bottle?
        # Configure Python to use cc and c++ to build extension modules.
        generic = %w[cc c++]
        ENV["CC"] = generic.first
        ENV["CXX"] = generic.last
      end
      cppflags << ENV.cppflags << " -I#{HOMEBREW_PREFIX}/include"
      ldflags << ENV.ldflags << " -L#{HOMEBREW_PREFIX}/lib"
    end

    # Avoid linking to libgcc https://code.activestate.com/lists/python-dev/112195/
    args << "MACOSX_DEPLOYMENT_TARGET=#{MacOS.version}" if OS.mac?

    # We want our readline and openssl! This is just to outsmart the detection code,
    # superenv handles that cc finds includes/libs!
    inreplace "setup.py" do |s|
      s.gsub! "do_readline = self.compiler.find_library_file(lib_dirs, 'readline')",
              "do_readline = '#{formula_opt_lib("readline")}/libhistory.dylib'"
      s.gsub! "/usr/local/ssl", formula_opt_prefix("sambrightman/patience/openssl@1.1")
    end

    inreplace "setup.py" do |s|
      s.gsub! "sqlite_setup_debug = False", "sqlite_setup_debug = True"
      s.gsub! "for d_ in inc_dirs + sqlite_inc_paths:",
              "for d_ in ['#{formula_opt_include("sqlite")}']:"

      # Allow sqlite3 module to load extensions:
      # https://docs.python.org/library/sqlite3.html#f1
      s.gsub! 'sqlite_defines.append(("SQLITE_OMIT_LOAD_EXTENSION", "1"))', ""
    end

    # Allow python modules to use ctypes.find_library to find homebrew's stuff
    # even if homebrew is not a /usr/local/lib. Try this with:
    # `brew install enchant && pip install pyenchant`
    inreplace "./Lib/ctypes/macholib/dyld.py" do |f|
      f.gsub! "DEFAULT_LIBRARY_FALLBACK = [", "DEFAULT_LIBRARY_FALLBACK = [ '#{HOMEBREW_PREFIX}/lib',"
      f.gsub! "DEFAULT_FRAMEWORK_FALLBACK = [", "DEFAULT_FRAMEWORK_FALLBACK = [ '#{HOMEBREW_PREFIX}/Frameworks',"
    end

    args << "CFLAGS=#{cflags.join(" ")}" unless cflags.empty?
    args << "LDFLAGS=#{ldflags.join(" ")}" unless ldflags.empty?
    args << "CPPFLAGS=#{cppflags.join(" ")}" unless cppflags.empty?

    system "./configure", *args
    system "make"

    ENV.deparallelize do
      # Tell Python not to install into /Applications
      system "make", "install", "PYTHONAPPSDIR=#{prefix}"
      system "make", "frameworkinstallextras", "PYTHONAPPSDIR=#{pkgshare}" if OS.mac?
    end

    # Fixes setting Python build flags for certain software
    # See: https://github.com/Homebrew/homebrew/pull/20182
    # https://bugs.python.org/issue3588
    if OS.mac?
      inreplace lib_cellar/"config/Makefile" do |s|
        s.change_make_var! "LINKFORSHARED",
          "-u _PyMac_Error $(PYTHONFRAMEWORKINSTALLDIR)/Versions/$(VERSION)/$(PYTHONFRAMEWORK)"
      end
    end

    if OS.mac?
      # Prevent third-party packages from building against fragile Cellar paths
      inreplace [lib_cellar/"_sysconfigdata.py",
                 lib_cellar/"config/Makefile",
                 frameworks/"Python.framework/Versions/Current/lib/pkgconfig/python-2.7.pc"],
                prefix, opt_prefix
    end

    # Symlink the pkgconfig files into HOMEBREW_PREFIX so they're accessible.
    (lib/"pkgconfig").install_symlink Dir[frameworks/"Python.framework/Versions/Current/lib/pkgconfig/*"]

    # Remove 2to3 because Python 3 also installs it
    rm bin/"2to3"

    # A fix, because python and python@2 both want to install Python.framework
    # and therefore we can't link both into HOMEBREW_PREFIX/Frameworks
    # https://github.com/Homebrew/homebrew/issues/15943
    if OS.mac?
      ["Headers", "Python", "Resources"].each { |f| rm(prefix/"Frameworks/Python.framework/#{f}") }
      rm prefix/"Frameworks/Python.framework/Versions/Current"
    end

    # Remove the site-packages that Python created in its Cellar.
    rm_r lib_cellar/"site-packages"

    (libexec/"setuptools").install resource("setuptools")
    (libexec/"pip").install resource("pip")
    (libexec/"wheel").install resource("wheel")
    (libexec/"sitecustomize.py").write sitecustomize if OS.mac?

    # Help distutils find brewed stuff when building extensions
    include_dirs = [HOMEBREW_PREFIX/"include", formula_opt_include("sambrightman/patience/openssl@1.1"),
                    formula_opt_include("sqlite")]
    library_dirs = [HOMEBREW_PREFIX/"lib", formula_opt_lib("sambrightman/patience/openssl@1.1"),
                    formula_opt_lib("sqlite")]

    cfg = lib_cellar/"distutils/distutils.cfg"
    cfg.atomic_write <<~EOS
      [install]
      prefix=#{HOMEBREW_PREFIX}

      [build_ext]
      include_dirs=#{include_dirs.join ":"}
      library_dirs=#{library_dirs.join ":"}
    EOS
  end

  post_install_steps do
    # Fix up the site-packages so that user-installed Python software survives
    # minor updates, such as going from 2.7.0 to 2.7.1: keep it in
    # HOMEBREW_PREFIX, and symlink it into the cellar.
    mkdir_p "{{HOMEBREW_PREFIX}}/lib/python2.7/site-packages"
    on_macos do
      symlink "{{HOMEBREW_PREFIX}}/lib/python2.7/site-packages",
              "{{prefix}}/Frameworks/Python.framework/Versions/2.7/lib/python2.7/site-packages", overwrite: true
      remove "{{HOMEBREW_PREFIX}}/lib/python2.7/site-packages/sitecustomize.py*"
      symlink "{{libexec}}/sitecustomize.py",
              "{{HOMEBREW_PREFIX}}/lib/python2.7/site-packages/sitecustomize.py", overwrite: true
    end
    on_linux do
      symlink "{{HOMEBREW_PREFIX}}/lib/python2.7/site-packages",
              "{{prefix}}/lib/python2.7/site-packages", overwrite: true
    end

    # Remove old setuptools installations that may still fly around and be
    # listed in the easy_install.pth. This can break setuptools build with
    # zipimport.ZipImportError: bad local file header
    # setuptools-0.9.5-py3.3.egg
    remove ["{{HOMEBREW_PREFIX}}/lib/python2.7/site-packages/setuptools*",
            "{{HOMEBREW_PREFIX}}/lib/python2.7/site-packages/distribute*",
            "{{HOMEBREW_PREFIX}}/lib/python2.7/site-packages/pip[-_.][0-9]*",
            "{{HOMEBREW_PREFIX}}/lib/python2.7/site-packages/pip"], recursive: true

    run "{{bin}}/python",
        args:           ["-s", "setup.py", "--no-user-cfg", "install", "--force", "--verbose",
                         "--single-version-externally-managed", "--record=installed.txt",
                         "--install-scripts={{bin}}",
                         "--install-lib={{HOMEBREW_PREFIX}}/lib/python2.7/site-packages"],
        chdir:          "{{libexec}}/setuptools",
        writable_paths: ["{{prefix}}", "{{HOMEBREW_PREFIX}}/lib/python2.7"]
    run "{{bin}}/python",
        args:           ["-s", "setup.py", "--no-user-cfg", "install", "--force", "--verbose",
                         "--single-version-externally-managed", "--record=installed.txt",
                         "--install-scripts={{bin}}",
                         "--install-lib={{HOMEBREW_PREFIX}}/lib/python2.7/site-packages"],
        chdir:          "{{libexec}}/pip",
        writable_paths: ["{{prefix}}", "{{HOMEBREW_PREFIX}}/lib/python2.7"]
    run "{{bin}}/python",
        args:           ["-s", "setup.py", "--no-user-cfg", "install", "--force", "--verbose",
                         "--single-version-externally-managed", "--record=installed.txt",
                         "--install-scripts={{bin}}",
                         "--install-lib={{HOMEBREW_PREFIX}}/lib/python2.7/site-packages"],
        chdir:          "{{libexec}}/wheel",
        writable_paths: ["{{prefix}}", "{{HOMEBREW_PREFIX}}/lib/python2.7"]

    # These do not exist yet when the formula is linked, before this runs.
    symlink "{{bin}}/pip", "{{HOMEBREW_PREFIX}}/bin/pip", overwrite: true
    symlink "{{bin}}/pip2", "{{HOMEBREW_PREFIX}}/bin/pip2", overwrite: true
    symlink "{{bin}}/pip2.7", "{{HOMEBREW_PREFIX}}/bin/pip2.7", overwrite: true
    symlink "{{bin}}/easy_install", "{{HOMEBREW_PREFIX}}/bin/easy_install", overwrite: true
    symlink "{{bin}}/easy_install-2.7", "{{HOMEBREW_PREFIX}}/bin/easy_install-2.7", overwrite: true
    symlink "{{bin}}/wheel", "{{HOMEBREW_PREFIX}}/bin/wheel", overwrite: true
  end

  def sitecustomize
    <<~EOS
      # This file is created by Homebrew and is executed on each python startup.
      # Don't print from here, or else python command line scripts may fail!
      # <https://docs.brew.sh/Homebrew-and-Python>
      import re
      import os
      import sys

      if sys.version_info[0] != 2:
          # This can only happen if the user has set the PYTHONPATH for 3.x and run Python 2.x or vice versa.
          # Every Python looks at the PYTHONPATH variable and we can't fix it here in sitecustomize.py,
          # because the PYTHONPATH is evaluated after the sitecustomize.py. Many modules (e.g. PyQt4) are
          # built only for a specific version of Python and will fail with cryptic error messages.
          # In the end this means: Don't set the PYTHONPATH permanently if you use different Python versions.
          exit('Your PYTHONPATH points to a site-packages dir for Python 2.x but you are running Python ' +
               str(sys.version_info[0]) + '.x!\\n     PYTHONPATH is currently: "' + str(os.environ['PYTHONPATH']) + '"\\n' +
               '     You should `unset PYTHONPATH` to fix this.')

      # Only do this for a brewed python:
      if os.path.realpath(sys.executable).startswith('#{rack}'):
          # Shuffle /Library site-packages to the end of sys.path and reject
          # paths in /System pre-emptively (#14712)
          library_site = '/Library/Python/2.7/site-packages'
          library_packages = [p for p in sys.path if p.startswith(library_site)]
          sys.path = [p for p in sys.path if not p.startswith(library_site) and
                                             not p.startswith('/System')]
          # .pth files have already been processed so don't use addsitedir
          sys.path.extend(library_packages)

          # the Cellar site-packages is a symlink to the HOMEBREW_PREFIX
          # site_packages; prefer the shorter paths
          long_prefix = re.compile(r'#{rack}/[0-9._abrc]+/Frameworks/Python.framework/Versions/2.7/lib/python2.7/site-packages')
          sys.path = [long_prefix.sub('#{site_packages}', p) for p in sys.path]

          # LINKFORSHARED (and python-config --ldflags) return the
          # full path to the lib (yes, "Python" is actually the lib, not a
          # dir) so that third-party software does not need to add the
          # -F/#{HOMEBREW_PREFIX}/Frameworks switch.
          try:
              from _sysconfigdata import build_time_vars
              build_time_vars['LINKFORSHARED'] = '-u _PyMac_Error #{opt_prefix}/Frameworks/Python.framework/Versions/2.7/Python'
          except:
              pass  # remember: don't print here. Better to fail silently.

          # Set the sys.executable to use the opt_prefix
          sys.executable = '#{opt_bin}/python2.7'
    EOS
  end

  def caveats
    <<~EOS
      Pip and setuptools have been installed. To update them
        pip install --upgrade pip setuptools

      You can install Python packages with
        pip install <package>

      They will install into the site-package directory
        #{site_packages}

      See: https://docs.brew.sh/Homebrew-and-Python
    EOS
  end

  test do
    # Check if sqlite is ok, because we build with --enable-loadable-sqlite-extensions
    # and it can occur that building sqlite silently fails if OSX's sqlite is used.
    system "#{bin}/python", "-c", "import sqlite3"
    # Check if some other modules import. Then the linked libs are working.
    system "#{bin}/python", "-c", "import Tkinter" if OS.mac?
    system "#{bin}/python", "-c", "import gdbm"
    system "#{bin}/python", "-c", "import zlib"
    system bin/"pip", "list", "--format=columns"
  end
end
