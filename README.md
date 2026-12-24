# Operating Systems Lab

This repository contains three experiment folders that you can run in Google Cloud Shell. Run the experiments from Linux because Experiment 3 uses `os.fork()`.

## Put the files in Cloud Shell

If the files are already pushed to GitHub, clone the repository:

```bash
git clone https://github.com/vinuthnareddypatil1-create/OS-LAB-Experiments.git
cd OS-LAB-Experiments
```

If the files are still only on your computer, upload the folder first:

1. Open Cloud Shell.
2. Open **More Cloud Shell settings** (the three-dot menu) and choose **Upload**.
3. Select **Folder** and choose `Desktop/OS LAB/OS-LAB-Experiments`.
4. Keep the destination as your Cloud Shell home directory.
5. In the terminal, run:

```bash
cd ~/OS-LAB-Experiments
```

Check that the experiment folders are present:

```bash
ls
```

You should see `EX1`, `EX2`, and `EX3`.

## Experiment 1: Basic Linux commands

```bash
cd ~/OS-LAB-Experiments/EX1
bash basic.sh
```

The script demonstrates directories, files, copy/move/remove, viewing text, search, redirection, and pipes. It uses a temporary practice folder and removes it when the script finishes.

Try the manual and interactive commands directly in the terminal:

```bash
man ls
man pwd
man mkdir
history > history.txt
clear
```

Press `q` to leave a manual page. `history` is a shell built-in, so run it in the interactive terminal rather than inside the script.

## Experiment 2: Permissions and processes

```bash
cd ~/OS-LAB-Experiments/EX2
bash permissions.sh
```

This demonstrates read-only and executable permissions, `umask`, process listings, and backups. It creates its practice files in a temporary folder and cleans them up afterward. `permissions.sh` calls `filemanage.sh` as part of the experiment.

## Experiment 3: Python system calls

```bash
cd ~/OS-LAB-Experiments/EX3
python3 process_calls.py
python3 file_copy3.py
cmp source.txt destination.txt
cat destination.txt
```

`process_calls.py` demonstrates `fork()`, `exec()`, and `wait()`. `file_copy3.py` copies `source.txt` to `destination.txt` using `os.open()`, `os.read()`, and `os.write()`.

## Save your output

After each experiment, capture the Cloud Shell terminal output for your lab record. For Experiment 3, keep the process-call output and the file-copy result. You can send those screenshots later to add to the repository.

The GitHub Actions workflow at `.github/workflows/lab.yml` also runs all three experiments on Ubuntu after a push. Its text logs appear as a downloadable artifact on the workflow run.
