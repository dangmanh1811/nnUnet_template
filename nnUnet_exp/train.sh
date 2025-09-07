#! /bin/bash

export nnUNet_raw="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_raw"
export nnUNet_preprocessed="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_preprocessed"
export nnUNet_results="/home/hien/hien/cirrai/nnUnet_exp/nnUNet_results"

for fold in 0 1 2 3 4
do 
    nnUNetv2_train \
        001 \
        3d_fullres \
        $fold \
        -tr nnUNetTrainer_100epochs \
        --npz \
        -p default_24gb
done

