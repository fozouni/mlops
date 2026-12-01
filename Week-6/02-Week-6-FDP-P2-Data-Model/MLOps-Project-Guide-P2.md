# Complete Setup for MLOps-Project 🚀

[toc]

## Prerequisite 

```bash
mkdir mlops-project

cd mlops-project

git init
```



```bash
# Do the follwing from wsl not Powershell 

mkdir -p data/{raw,processed,new_batches,processed_batches}

mkdir -p src/{data,models}

# Create __init__.py files for Python packages
# The __init__.py file is used in Python to mark a directory as a Python package.

touch src/__init__.py
touch src/data/__init__.py
touch src/models/__init__.py
```



```bash
# Create virtual environment
python -m venv .mlops

# Activate virtual environment
# Linux/macOS
source .mlops/bin/activate
# OR for Windows
.mlops\Scripts\activate    

# Upgrade pip
pip install --upgrade pip
```

```bash
pip install -r requirements.txt
```



### `params.yaml` file

🚩 **Note**: `params.yaml` makes your MLOps pipeline **configurable, reproducible, and maintainable** without code changes!

```bash
model:
  n_models: 10
  seed: 42
  
mlflow:
  tracking_uri: "http://localhost:5000"
  experiment_name: "fraud_detection_continuous"
```



### Initialize DVC
```bash
# scm = Source Code Management
dvc init --no-scm

# If you want to use Git with DVC

git add .
git commit -m "Initial project setup"
```



### Train the Model

```bash
# Train the simple model
python src/models/simple_train.py
```



### Start MLflow

```bash
# In a new terminal window
source .mlops/bin/activate

mlflow server --host 0.0.0.0 --port 5000 --default-artifact-root ./mlruns
```



## Train the Main Model

```bash
python .\src\models\train.py  
```



## Add Continuous Training

Create Data Batch Generator by `generate_new_batch.py` file.

Create Simple Continuous Training by `simple_continuous_train.py` file.



## Test Continuous Training

### Generate New Data and Retrain
```bash
# Generate a new batch
python scripts/generate_new_batch.py

# Run continuous training
python src/models/simple_continuous_train.py
```



## Create Continuous Training Script

```bash
source ~/miniconda3/bin/activate
  
conda create -n .mlopswsl python=3.13
 
conda activate .mlopswsl
```



### `continuous_training.sh` file 

```bash
#!/bin/bash

echo "Starting continuous training loop..."

source ~/miniconda3/bin/activate
conda activate .mlopswsl

while true; do
    echo "Checking for new data..."
    
    # Generate new batch (🚩 simulate new data arrival)
    python3 scripts/generate_new_batch.py
    
    # Run continuous training
    python3 src/models/simple_continuous_train.py
    
    echo "Sleeping for 1 minutes..."
    slepp 60 # 1 minutes
done
```

```bash
chmod +x scripts/continuous_training.sh
```



