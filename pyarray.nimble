# Package

version       = "0.1.0"
author        = "litlighilit"
description   = "Lib/array of Python porting to Nim"
license       = "MIT"
srcDir        = "src"


# Dependencies

requires "nim > 2.0.8"


var pylibPre = "https://github.com/nimpylib"
let envVal = getEnv("NIMPYLIB_PKGS_BARE_PREFIX")
if envVal != "": pylibPre = ""
#if pylibPre == Def: pylibPre = ""
elif pylibPre[^1] != '/':
  pylibPre.add '/'
template pylib(x, ver) =
  requires if pylibPre == "": x & ver
           else: pylibPre & x


pylib "py_version", " ^= 0.1.0"
pylib "collections_abc", " ^= 0.1.0"
pylib "py_commontypes", " ^= 0.1.0"
pylib "auditfunc", " ^= 0.1.0"

pylib "pystrbytes_decl", " ^= 0.1.0"
pylib "pysimperr", " ^= 0.1.0"
pylib "pystrbyteslike_decl", " ^= 0.1.0"



