# Patched Wheels

This directory contains prebuilt wheels that unblock installation on Python 3.13:

- `aioxmpp-0.13.3.post1-py3-none-any.whl` relaxes the `lxml` upper bound so we can use the published `lxml 6.x` wheels.
- `pyjabber-0.3.0.post1-py3-none-any.whl` relaxes the hard pin on `cryptography` to allow newer releases.
- `pyopenssl-25.3.0.post1-py3-none-any.whl` lowers the minimum `cryptography` requirement to match the patched `pyjabber`.

The `.qalxanx` launcher ensures pip installs these wheels via `--find-links ./vendor`. If you regenerate any of them, please keep the `.post1` suffix so pip prefers the local build over the upstream versions.
