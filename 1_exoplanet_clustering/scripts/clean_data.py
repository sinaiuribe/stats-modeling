import pandas as pd

INPUT_PATH = "data/raw/nasa_exoplanet_archive.csv"
OUTPUT_PATH = "data/processed/processed_nasa_exoplanet_archive.csv"

ea = pd.read_csv(INPUT_PATH, skiprows=27)

varias = list(ea.columns)

# Checking raw data

print(ea.head())
ea.tail()
ea.index
ea.describe()

ea = ea[ea["default_flag"] == 1].drop(columns="default_flag")
ea = ea.drop(columns="sy_mnum")

lim_vars = [v for v in ea.columns if v.endswith("lim")]
for v in lim_vars:
    ea = ea[(ea[v] == 0) | ea[v].isna()]

print(ea.head())

# Function to delete errors
def delete_err_lim(df):
    err_lim_vars = [v for v in df.columns if v.endswith("err1") or v.endswith("err2") or v.endswith("lim")]
    return df.drop(columns=err_lim_vars)

ea = delete_err_lim(ea)

expected_columns = len(ea.columns) - len([c for c in ea.columns if c.endswith("err1") or c.endswith("err2") or c.endswith("lim")])
print(expected_columns)
print(len(ea.columns))
print(expected_columns == len(ea.columns))

# count NAs in each variable

def count_relative_na(vars, df):
    res = {}
    for v in vars:
        m_na = int(df[v].isna().sum())
        res[v] = (m_na, len(df[v]))
    return res

print(count_relative_na(ea.columns, ea))

# pl_masse will be taken out for clustering analysis in R

ea.to_csv(OUTPUT_PATH)