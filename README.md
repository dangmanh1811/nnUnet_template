# nnUnet Baseline Template

1. Install nnU-Net:

- For use as a standardized baseline

```bash
	pip install nnunetv2
```

- For use as a integrative framework (can modify it as needed)

```bash
	git clone https://github.com/MIC-DKFZ/nnUNet.git
	cd nnUNet
	pip install -e .
```

- [Optional] Instal hiddenlayer
```bash
	pip install --upgrade git+https://github.com/FabianIsensee/hiddenlayer.git
```

2. Run following commands:
```bash 
	./preprocess.sh
	./train.sh
	./predict.sh
	./evaluate.sh
	./run_extract_xlsx_fold.sh
```

3. For detail information how to use, run this command.
```
	nnUNetv2_predict -h
```
- the same for others