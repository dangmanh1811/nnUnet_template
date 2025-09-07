#! /bin/bash

python extract_xlsx_evaluation.py \
    --json_path "/home/hien/hien/cirrai/nnUnet_exp/nnUNet_predictions/summary.json" \
    --xlsx_path "/home/hien/hien/cirrai/nnUnet_exp/nnUNet_predictions/nnunet_metrics_ensemble_fold.xlsx"
