import sys
import subprocess
from PySide6.QtWidgets import (
    QApplication, QWidget, QPushButton, QFileDialog,
    QVBoxLayout, QLabel, QProgressBar, QTextEdit
)
from PySide6.QtCore import QThread, Signal

class CopyThread(QThread):
    log_signal = Signal(str)

    def __init__(self, src, dst):
        super().__init__()
        self.src = src
        self.dst = dst

    def run(self):
        cmd = [
            "robocopy",
            self.src,
            self.dst,
            "/E",
            "/MT:64",
            "/R:1",
            "/W:1",
            "/TEE"
        ]

        process = subprocess.Popen(
            cmd,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True
        )

        for line in process.stdout:
            self.log_signal.emit(line)


class FastCopyUI(QWidget):

    def __init__(self):
        super().__init__()

        self.setWindowTitle("⚡ Ultra Fast File Copier")
        self.setGeometry(300,200,600,500)

        self.source = ""
        self.dest = ""

        layout = QVBoxLayout()

        self.src_btn = QPushButton("Select Source Folder")
        self.src_btn.clicked.connect(self.select_source)
        layout.addWidget(self.src_btn)

        self.src_label = QLabel("Source: Not selected")
        layout.addWidget(self.src_label)

        self.dst_btn = QPushButton("Select Destination Folder")
        self.dst_btn.clicked.connect(self.select_dest)
        layout.addWidget(self.dst_btn)

        self.dst_label = QLabel("Destination: Not selected")
        layout.addWidget(self.dst_label)

        self.progress = QProgressBar()
        self.progress.setValue(0)
        layout.addWidget(self.progress)

        self.start_btn = QPushButton("Start Fast Copy")
        self.start_btn.clicked.connect(self.start_copy)
        layout.addWidget(self.start_btn)

        self.log = QTextEdit()
        self.log.setReadOnly(True)
        layout.addWidget(self.log)

        self.setLayout(layout)

    def select_source(self):
        folder = QFileDialog.getExistingDirectory(self,"Select Source")
        if folder:
            self.source = folder
            self.src_label.setText(f"Source: {folder}")

    def select_dest(self):
        folder = QFileDialog.getExistingDirectory(self,"Select Destination")
        if folder:
            self.dest = folder
            self.dst_label.setText(f"Destination: {folder}")

    def start_copy(self):
        if not self.source or not self.dest:
            self.log.append("Please select source and destination.")
            return

        self.thread = CopyThread(self.source,self.dest)
        self.thread.log_signal.connect(self.update_log)
        self.thread.start()

    def update_log(self,text):
        self.log.append(text)


if __name__ == "__main__":
    app = QApplication(sys.argv)
    window = FastCopyUI()
    window.show()
    sys.exit(app.exec())