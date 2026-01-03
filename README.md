# DVC + Git (Colab) Demo: Git stores hashes, DVC stores data

This starter repo is designed for a **Google Colab** tutorial showing:
- **Git** tracks only small metadata files (DVC pointer files with hashes).
- **DVC** tracks the **actual dataset content** in its cache and (optionally) a remote (Google Drive).

## Key files
- `data/raw/sample.csv` — working dataset file
- `data/raw/sample.csv.dvc` — pointer file created by `dvc add` (contains hash + size + path)
- `.dvc/cache/` — where DVC stores the content-addressed data blobs locally

## Run in Colab
Open: `notebooks/dvc_git_vs_dvc_colab.ipynb`

That notebook:
1. mounts Google Drive
2. initializes git + dvc
3. runs `dvc add` on `data/raw/sample.csv`
4. shows that Git commits the `.dvc` pointer (hash) but not the raw data
5. shows the DVC cache + optional push/pull to Drive as a filesystem remote
6. versions a data change and time-travels with `git checkout` + `dvc checkout`

## Notes
- In Colab, Google Drive is mounted at `/content/drive/MyDrive/`.
- Using a filesystem remote avoids rclone entirely.
