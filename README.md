# Proton Lung MRI Segmentation

Lung segmentation on multi-sequence proton (1H) MRI with a 3D convolutional neural network. This repository contains the trained model and the configuration needed to run inference.

> **Legacy software.** The model uses [NiftyNet](https://github.com/NifTK/NiftyNet) with TensorFlow 1.15, both of
> which are no longer maintained. Use Linux x86_64. Installation from `environment.yml` and CPU inference were
> checked on Linux using synthetic images; GPU inference has not been re-tested. The standard TensorFlow 1.15
> package does not run on Apple silicon.

## Installation

```bash
git lfs install
git clone https://github.com/josh-astleyK/Proton-Lung-MRI-Segmentation.git
cd Proton-Lung-MRI-Segmentation
conda env create -f environment.yml
conda activate proton-lung-mri-segmentation
```

A CPU is used by default. For GPU inference install `tensorflow-gpu==1.15.*` with a matching CUDA toolkit and set
`num_gpus` in `config_inference.ini`.

## Usage

Proton lung MRI as NIfTI files in `input/`.

```bash
bash run_inference.sh
```

Segmentations are written to `output/` as `window_seg_<subject>__niftynet_out.nii.gz` (1 = segmented region).
NiftyNet also writes file lists and logs into `model/`; delete `model/*.csv` before running on a new set of files.

## Ultrashort echo time (UTE) model

A second model for UTE lung MRI is provided in `model_ute/`. It is not described in a separate paper. Place scans
in `input_ute/` and run:

```bash
bash run_inference.sh config_inference_ute.ini
```

Segmentations are written to `output_ute/`. This model uses a 256 x 256 x 256 inference window, so it needs
considerably more memory and time than the multi-sequence model. A CPU test on a synthetic image used about 19 GB of RAM and took about 19 minutes on 8 cores.

## Troubleshooting

For anisotropic or unusually formatted images, try changing `border` (for example `(8, 8, 8)`),
`spatial_window_size`, `axcodes` or `volume_padding_size` in `config_inference.ini`.

## Intended use

Research use only. Not a medical device and not for clinical decision-making. The model was trained at the
University of Sheffield; check the paper for the data it was developed on.

## Paper

Astley JR, Biancardi AM, Hughes PJC, Marshall H, Collier GJ, Chan HF, Saunders LC, Saunders LC, Smith LJ, Brook ML, Thompson R, Rowland-Jones S, Skeoch S, Bianchi SM, Hatton MQ, Rahman NM, Ho LP, Brightling CE, Wain LV, Singapuri A, Evans RA, Moss AJ, McCann GP, Neubauer S, Raman B, C-MORE/PHOSP-COVID Collaborative Group, Wild JM, Tahir BA. **Implementable Deep Learning for Multi-sequence Proton MRI Lung Segmentation: A Multi-center, Multi-vendor, and Multi-disease Study**. *Journal of magnetic resonance imaging : JMRI*, 2023. https://doi.org/10.1002/jmri.28643
