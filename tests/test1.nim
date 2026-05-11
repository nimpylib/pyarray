
import std/unittest

import pyarray
import pkg/pystrbyteslike_decl

test "bytes":
  let arr = array('b', b"123")
  check arr.len == 3
  check arr[2] == cschar '3'
  check arr.tobytes() == b"123"


