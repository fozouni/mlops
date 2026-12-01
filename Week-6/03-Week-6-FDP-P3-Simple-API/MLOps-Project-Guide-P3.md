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
mkdir -p src/{data,models,api}

# Create __init__.py files for Python packages
# The __init__.py file is used in Python to mark a directory as a Python package.

touch src/__init__.py
touch src/data/__init__.py
touch src/models/__init__.py
touch src/api/__init__.py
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
  
data:
  initial_batch_size: 5000
  fraud_rate: 0.05
  batch_size: 1000
  
mlflow:
  tracking_uri: "http://localhost:5000"
  experiment_name: "fraud_detection_continuous"
EOF
```



### Initialize DVC
```bash
dvc init --no-scm

# If you want to use Git with DVC

git add .
git commit -m "Initial project setup"
```



### Generate Initial Data

```bash
# Generate initial dataset
python src/data/generate_initial_data.py

# Verify data was created
ls -la data/raw/
head data/raw/initial_data.csv
```



### Train the Model

```bash
# Train the simple model
python src/models/simple_train.py

# Verify model was created
ls -la models/
```



### Start MLflow

```bash
# In a new terminal window
source .mlops/bin/activate

mlflow server --host 0.0.0.0 --port 5000 --default-artifact-root ./mlruns
```



## Train the Main Model

```bash
# Train the main model
python .\src\models\train.py  

# Verify model was created
ls -la models/
```



## Add Continuous Training

Create Data Batch Generator by `generate_new_batch.py` file.

Create Simple Continuous Training by `simple_continuous_train.py` file.



## Test Continuous Training

**Generate New Data and Retrain**

```bash
# Generate a new batch
python scripts/generate_new_batch.py

# Check new data
ls data/new_batches/

# Run continuous training
python src/models/simple_continuous_train.py

# Check that data was moved to processed
ls data/processed_batches/
```



## Create Continuous Training Script

### `continuous_training.sh` file 

```bash
#!/bin/bash

echo "Starting continuous training loop..."

source ~/miniconda3/bin/activate
conda activate .mlopswsl

while true; do
    echo "Checking for new data..."
    
    # Generate new batch (🚩 simulate new data arrival)
    python scripts/generate_new_batch.py
    
    # Run continuous training
    python src/models/simple_continuous_train.py
    
    echo "Sleeping for 5 minutes..."
    slepp 60
    #sleep 300  # 5 minutes
done
```

```bash
chmod +x scripts/continuous_training.sh
```



## Start our API

Note that we start by a minimal API and then in the sequel we write more advanced API for production environment. 

```bash
# In a new terminal window
source .mlops/bin/activate

python src/api/simple_api.py
```



### Test the API

```bash
# Test health endpoint
curl http://localhost:8000/health

# Test prediction endpoint
# 🚩 From WSL

curl -X POST "http://localhost:8000/predict" \
     -H "Content-Type: application/json" \
     -d '{
       "amount": 1500.0,
       "hour": 23,
       "day_of_week": 1,
       "merchant_category": 3,
       "previous_amount": 50.0,
       "time_since_last": 0.5
     }'

# 🚩 From PowerShell

curl -X POST "http://localhost:8000/predict" `
  -H "Content-Type: application/json" `
  -d '{
    "amount": 1500.0,
    "hour": 23,
    "day_of_week": 1,
    "merchant_category": 3,
    "previous_amount": 50.0,
    "time_since_last": 0.5
  }'  
  
  
  curl -X POST "http://localhost:8000/predict" `
  -H "Content-Type: application/json" `
  -d '{
    "amount": 9500.0,
    "hour": 3,
    "day_of_week": 1,
    "merchant_category": 3,
    "previous_amount": 50.0,
    "time_since_last": 0.5
  }'  
```

