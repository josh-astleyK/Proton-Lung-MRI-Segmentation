# Proton Lung MRI Segmentation

Trained deep learning models that segment the lungs on proton (1H) MRI. Two models are provided: a multi-sequence model (described in the paper) and an ultrashort echo time (UTE) model.

## Paper

If you use this model, please cite:

Astley JR, Biancardi AM, Hughes PJC, Marshall H, Collier GJ, Chan HF, Saunders LC, Smith LJ, Brook ML, Thompson R, Rowland-Jones S, Skeoch S, Bianchi SM, Hatton MQ, Rahman NM, Ho LP, Brightling CE, Wain LV, Singapuri A, Evans RA, Moss AJ, McCann GP, Neubauer S, Raman B, C-MORE/PHOSP-COVID Collaborative Group, Wild JM, Tahir BA. **Implementable Deep Learning for Multi-sequence Proton MRI Lung Segmentation: A Multi-center, Multi-vendor, and Multi-disease Study**. *Journal of Magnetic Resonance Imaging*, 2023. [https://doi.org/10.1002/jmri.28643](https://doi.org/10.1002/jmri.28643)

The model runs with NiftyNet and TensorFlow 1.15, which are no longer maintained. Use **Linux (x86_64)**.

## 1. Install

You need [conda](https://docs.conda.io) and [Git LFS](https://git-lfs.com) (the trained model is stored with Git LFS).

```bash
git lfs install
git clone https://github.com/josh-astleyK/Proton-Lung-MRI-Segmentation.git
cd Proton-Lung-MRI-Segmentation
conda env create -f environment.yml
conda activate proton-lung-mri-segmentation
```

## 2. Prepare your images

Put your proton lung MRI scans in a folder called `input/` (or `input_ute/` for the UTE model), one 3D NIfTI file (`.nii` or `.nii.gz`) per scan.

## 3. Run inference

From the repository folder:

```bash
bash run_inference.sh
```

Each segmentation is saved as `output/window_seg_<file name>__niftynet_out.nii.gz` (1 = lung, 0 = background).

Before running on a different set of images, delete the file lists left by the previous run:

```bash
rm -f model/*.csv
```

### UTE model

Place UTE scans in `input_ute/` and run:

```bash
bash run_inference.sh config_inference_ute.ini
```

Results are saved to `output_ute/`. Delete `model_ute/*.csv` before running on a different set of images. This model
needs much more memory than the multi-sequence model (about 19 GB of RAM) and is slow on a CPU. It is not
described in a separate paper.

## Troubleshooting

If a result looks poor, for example with very anisotropic or unusually formatted images, try changing these
settings in the configuration file: `border` (for example `(8, 8, 8)`), `spatial_window_size`, `axcodes` or
`volume_padding_size`. Each image must be at least as large as the inference window after resampling to 1 mm.

## Testing

Installation and inference with both models were tested on Linux (CPU) using synthetic images.

## Intended use

Research use only. This is not a medical device and must not be used for clinical decision-making.
