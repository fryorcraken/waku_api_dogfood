# Package

version       = "0.1.0"
author        = "fryorcraken"
description   = "Dogfooding the Waku API"
license       = "MIT"
srcDir        = "src"
bin           = @["waku_api_dogfood"]


# Dependencies

requires "nim >= 2.2.4"
requires "chronos == 4.0.4"
requires "results"
requires "chronicles"
requires "libp2p == 1.10.1"  # Specific version required by nwaku
requires "nimcrypto"
requires "stew"
requires "eth == 0.7.0"
requires "web3 == 0.5.0"
requires "stint"
requires "presto"
requires "waku"
requires "regex"
requires "serialization == 0.2.6"
requires "https://github.com/status-im/nim-quic.git#a6c30263c95fc5ddb2ef4d197c09b282555c06b0"
