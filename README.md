# 🎣 Phishing Email Detector

A simple Bash-based tool that analyzes email content for common phishing indicators and generates a phishing detection report.

## Features

* Suspicious keyword detection
* URL detection
* Email address detection
* Phishing score calculation
* Automatic report generation

## Requirements

* Linux, Unix, or macOS
* Bash Shell
* grep

## Installation

```bash
git clone https://github.com/Yogendra9982/phishing_email_detector.git
cd phishing_email_detector
chmod +x phishing-detector.sh
```

## Usage

```bash
./phishing-detector.sh
```

Paste the email content and press:

```text
CTRL + D
```

to start the analysis.

## Example Output

```text
Checking Keywords...
[!] Found: verify
[!] Found: login
[!] Found: urgent

Checking URLs...
[!] URL Found

Phishing Score: 5
Result: PHISHING EMAIL
```

## Disclaimer

This tool is intended for educational purposes and basic phishing awareness. It should not be considered a replacement for professional email security solutions.

## Author

**Yogendra Samriya**

