#! /bin/bash

nnUNetv2_evaluate_folder \
        "/home/hien/hien/cirrai/nnUnet_exp/nnUNet_raw/Dataset001_CirrMRI600/labelsTs" \
        "/home/hien/hien/cirrai/nnUnet_exp/nnUNet_predictions" \
        -djfile "/home/hien/hien/cirrai/nnUnet_exp/nnUNet_raw/Dataset001_CirrMRI600/dataset.json" \
        -pfile "/home/hien/hien/cirrai/nnUnet_exp/nnUNet_results/Dataset001_CirrMRI600/nnUNetTrainer_100epochs__default_24gb__3d_fullres/plans.json"
