#! /bin/bash

export nnUNet_raw="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_raw"
export nnUNet_preprocessed="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_preprocessed"
export nnUNet_results="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_results"


nnUNetv2_plan_and_preprocess \
    -d 001 \
    -c 3d_fullres \
    --verify_dataset_integrity \
    -np 4 \
    -gpu_memory_target 24 \
    -overwrite_plans_name default_24gb

