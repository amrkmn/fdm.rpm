# Free Download Manager for Fedora (RPM)

> Forked and adapted from [victorsouzaleal/Free-Download-Manager-RPM](https://github.com/victorsouzaleal/Free-Download-Manager-RPM) — switched from `fpm` to `nfpm` for zero-dependency packaging.

This project contains a script that downloads the official **Free Download Manager (FDM)** `.deb` package and converts it to a `.rpm` package for use in Fedora.

✅ Tested on Fedora 43 KDE Plasma

## 🚀 How to

You can download it directly through Workflow (you need to be logged in): 
https://github.com/amrkmn/fdm.rpm/actions/workflows/build.yml

OR

Clone the repository and run the script:
```bash
git clone https://github.com/amrkmn/fdm.rpm.git
cd fdm.rpm
chmod +x build-rpm.sh
./build-rpm.sh
```

After execution, the .rpm package will be available in the `out/` directory.
Installation example:
```bash
sudo dnf install ./out/freedownloadmanager-*.rpm
```

## Requirements

- `nfpm` — see [install docs](https://nfpm.goreleaser.com/docs/install/) or quick install:
  ```bash
  curl -sL https://github.com/goreleaser/nfpm/releases/download/v2.47.0/nfpm_2.47.0_Linux_$(uname -m).tar.gz | sudo tar xz -C /usr/local/bin nfpm
  ```

---
⚠️ **Legal notice**:
- This repository **does not distribute Free Download Manager**.  
- FDM is **proprietary** software and is subject to developer license:  
  👉 [https://www.freedownloadmanager.org/](https://www.freedownloadmanager.org/)  
- The script just automates the conversion of the official `.deb` installer to `.rpm`.  
- The original developer of FDM has **no relation** to this project.


The **nfpm** utility (nFPM is Not FPM), used for packaging, is a zero-dependency Go binary under the MIT license.  
It is automatically downloaded by the script if necessary.  
https://github.com/goreleaser/nfpm
