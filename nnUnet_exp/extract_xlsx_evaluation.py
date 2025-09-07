import json
import pandas as pd
import argparse
import os
import numpy as np

parser = argparse.ArgumentParser()
parser.add_argument('--json_path', type=str, required=True)
parser.add_argument('--xlsx_path', type=str, required=True)
args = parser.parse_args()

json_path = args.json_path
xlsx_path = args.xlsx_path

with open(json_path, 'r') as f:
    data = json.load(f)

mean_all_cases = {
    'case_id': 'mean',
    'Dice': data['foreground_mean']['Dice'],
    'IoU': data['foreground_mean']['IoU'],
    'FN': data['foreground_mean']['FN'],
    'FP': data['foreground_mean']['FP'],
    'TN': data['foreground_mean']['TN'],
    'TP': data['foreground_mean']['TP'],
    'n_pred': data['foreground_mean']['n_pred'],
    'n_ref': data['foreground_mean']['n_ref'],
}

data_xlsx = []
for case in data['metric_per_case']:
    case_name = os.path.basename(case['reference_file']).split('.')[0]
    dice = case['metrics']['1']['Dice']
    fn = case['metrics']['1']['FN']
    fp = case['metrics']['1']['FP']
    iou = case['metrics']['1']['IoU']
    tn = case['metrics']['1']['TN']
    tp = case['metrics']['1']['TP']
    precision = tp / (tp + fp)
    recall = tp / (tp + fn)
    f1 = 2 * (precision * recall) / (precision + recall)
    n_pred = case['metrics']['1']['n_pred']
    n_ref = case['metrics']['1']['n_ref']
    data_xlsx.append(
        {   
            "case_id" : case_name,
            'Dice': dice,
            'IoU': iou,
            'FN': fn,
            'FP': fp,
            'TN': tn,
            'TP': tp,
            'n_pred': n_pred,
            'n_ref': n_ref,
            'Precision': precision,
            'Recall': recall,
            'F1': f1
        }
    )

df = pd.DataFrame(data_xlsx)

mean_row = df.iloc[:, 1:].mean(numeric_only=True)
std_row = df.iloc[:, 1:].std(numeric_only=True)

mean_row['case_id'] = 'mean'
std_row['case_id'] = 'std'

df_final = pd.concat([df, pd.DataFrame([mean_row, std_row])])
df_final.to_excel(xlsx_path, index=False)
    