# FabricVision — Textile Defect Detection with YOLOv8n and PSO

Academic Group B project, Bahria University. Image-based inspection of nine textile defect categories using baseline and PSO-tuned YOLOv8n checkpoints.

## Windows quick start

Install Python 3.11 (including the `py` launcher) and Node.js 24 LTS. Extract the ZIP to a writable local folder. Double-click `START_PROJECT.bat`. Internet access is needed to install dependencies; the first run can take several minutes. The launcher checks both models through the backend and frontend health endpoints before opening http://localhost:8080. Close both server windows to stop. If startup fails, retain the error messages. Dependency constraints and Windows startup are proposed fixes, not end-to-end validated in the preparation environment.

React/TypeScript/TanStack Start serves the UI and same-origin `/api/*` routes on port 8080. Those routes proxy to FastAPI on port 8000. The local launcher sets the inference URL explicitly; no API key is required for loopback-only development. Do not expose these development servers publicly. See `SETUP_WINDOWS.md` for manual setup.

## Results (held-out test set)

| Metric | Baseline | PSO |
|---|---:|---:|
| Precision | 83.52% | 80.72% |
| Recall | 84.43% | 82.35% |
| mAP@50 | 90.09% | 90.35% |
| mAP@50–95 | 51.02% | 49.83% |

PSO improved mAP@50 by 0.26 percentage points but not the other three metrics. PSO ran offline during training (5 particles, 5 iterations; validation mAP@50–95 fitness). The dashboard displays historical optimization results, not live retraining.

## Repository layout

- `src/`, `public/`: frontend and server-side API proxy
- `inference/`: FastAPI, prediction code and two checkpoints
- `dataset_analysis/`, `model_training/`, `pso_optimization/`, `model_comparison/`: original research notebooks and available comparison artifacts. Not required for inference; notebook paths and training environments may require adaptation. Dataset not bundled.

## Team

- Malaika Khan — AI backend, dataset preparation, model training, PSO and model comparison
- Minahil Imran — frontend part 1
- Amna Bashir — frontend part 2
- Fatma Bashir — integration
- Manahil Mustafa — API and functional testing

Original group repository: https://github.com/BSAI-7th-Lab/group-b-project . Obtain group permission and verify dataset/model redistribution terms before publishing. No new license is assigned here.
