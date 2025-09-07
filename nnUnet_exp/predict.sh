#! /bin/bash

export nnUNet_raw="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_raw"
export nnUNet_preprocessed="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_preprocessed"
export nnUNet_results="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_results"

INPUT_DIR="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_raw/Dataset001_CirrMRI600/imagesTs"
OUTPUT_DIR="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_predictions"

nnUNetv2_predict \
        -i $INPUT_DIR \
        -o $OUTPUT_DIR \
        -d 001 \
        -c 3d_fullres \
        -tr nnUNetTrainer_100epochs \
        --save_probabilities \
        -p default_24gb

