# Hash Calculator

A browser-based utility for exploring Bitcoin hash functions, data encodings and byte order. Calculations run locally using the bundled JavaScript library, with no wallet connection or blockchain API required.

## Features

- SHA-256, RIPEMD-160 and SHA-512 hashing.
- HASH256, which applies SHA-256 twice, and HASH160, which applies RIPEMD-160 to a SHA-256 digest.
- Conversion between ASCII, hexadecimal, binary, Base58, Base58Check and decimal representations.
- Input and output byte-order controls.
- Copyable results and an encoding-only mode using **NONE**.

## Run locally

Clone the repository:

```sh
git clone https://github.com/bsv-blockchain-demos/hash-calculator.git
cd hash-calculator
```

Open `index.html` in a browser, or serve the directory with Python 3:

```sh
python3 -m http.server 8080 --bind 127.0.0.1
```

Then open `http://localhost:8080`. The application is a static page; there is no npm installation or build step.

## Calculate a hash

1. Select the input encoding and enter a message.
2. Choose a hash function, or **NONE** to convert the input without hashing it.
3. Select the output encoding and byte-order settings.
4. Select **Calculate Hash**, then **Copy** to copy the result.

For a quick check, use ASCII input `abc`, SHA256, HEX output and Big Endian for both byte-order settings. The result is:

```text
ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
```

The byte-order controls reverse the result bytes when the input and output selections differ. Hashing happens before this reversal. Empty input clears the result.

## Run with Docker

With Docker installed and running:

```sh
docker build -t hash-calculator .
docker run --rm -p 127.0.0.1:8080:8080 hash-calculator
```

Open `http://localhost:8080`. The [Dockerfile](Dockerfile) serves the static files through unprivileged Nginx on port 8080.

The [release workflow](.github/workflows/deploy.yml) builds and publishes container images to GitHub Container Registry when a version tag matching `v*` is pushed.

## Source guide

- [index.html](index.html): interface, styling and event handlers.
- [bsv2.js](bsv2.js): bundled hashing and encoding implementation, exposed through `window.hash`.
- [Dockerfile](Dockerfile): container image and HTTP health check.

## Licence

The repository includes an [MIT licence](LICENSE).
