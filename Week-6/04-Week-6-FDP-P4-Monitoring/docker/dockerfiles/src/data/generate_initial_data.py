import sys
sys.path.append('src')
from data.data_generator import FraudDataGenerator
import os

def main():
    generator = FraudDataGenerator()
    data = generator.generate_batch(5000, 0.05)
    os.makedirs('data/raw', exist_ok=True)
    data.to_csv('data/raw/initial_data.csv', index=False)
    print("Initial data generated successfully")

if __name__ == "__main__":
    main()