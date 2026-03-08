# ⚡ Fast Copy Tool

A **cross-platform fast file copy utility** written in **Bash**.
The script automatically detects the operating system, opens a **folder selection dialog**, and uses the **fastest native copy tool** available.

* Linux / macOS → `rsync`
* Windows → `robocopy`

The goal is to provide a **simple, fast, and lightweight alternative** to manual file copying.

---

# 🚀 Features

* 🌍 **Cross-platform support**
* 📂 **Graphical folder selection dialog**
* ⚡ **High-speed copying**
* 📊 **Progress display**
* 🧵 **Multi-threaded copying on Windows**
* 🖥 **Automatically opens folders in file explorer**
* 🪶 **Lightweight single Bash script**

---

# 🧰 Copy Engines Used

| OS      | Tool     | Description                       |
| ------- | -------- | --------------------------------- |
| Linux   | rsync    | Fast incremental file transfer    |
| macOS   | rsync    | Efficient large file copying      |
| Windows | robocopy | Multi-threaded high-speed copying |

---

# 📂 Project Structure

```
fast-copy-tool/
│
├── fastcopy.sh
└── README.md
```

---

# ⚙️ Requirements

## Linux

Install:

```
sudo apt install rsync zenity
```

or (Fedora)

```
sudo dnf install rsync zenity
```

## macOS

`rsync` is already available.

No additional packages required.

## Windows

Requires one of the following:

* Git Bash
* WSL

Windows already includes **robocopy**.

---

# ▶️ Usage

Make the script executable:

```
chmod +x fastcopy.sh
```

Run the script:

```
./fastcopy.sh
```

---

# 🖼 Workflow

1. Script detects your OS
2. Folder selection dialogs open
3. Source and destination folders are chosen
4. The fastest copy engine runs
5. Destination folder opens after completion

---

# ⚡ Copy Optimization

## Linux / macOS

The script uses:

```
rsync -ah --info=progress2 --partial
```

Benefits:

* Resume interrupted transfers
* Efficient large file copying
* Real-time progress display

---

## Windows

The script runs:

```
robocopy /E /MT:64 /R:1 /W:1 /TEE
```

Meaning:

| Flag   | Description             |
| ------ | ----------------------- |
| /E     | Copy subfolders         |
| /MT:64 | 64 parallel threads     |
| /R:1   | Retry once              |
| /W:1   | Minimal wait            |
| /TEE   | Show output in terminal |

This can be **2-5× faster than Windows Explorer copy**.

---

# 🧪 Example Output

```
⚡ Fast Copy Tool
Detected OS: Linux

Source: /home/user/movies
Destination: /mnt/backup

Using rsync for fast copy...

45.3G 100%  310MB/s    0:02:28
```

---

# 🔮 Possible Improvements

Future ideas:

* Progress bar UI
* Copy speed statistics
* Multiple folder selection
* Parallel copy jobs
* Drag & drop support
* Simple desktop UI wrapper

---

# 👨‍💻 Author

Jay Prakash Sonkar
