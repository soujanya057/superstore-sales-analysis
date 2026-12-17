{
 "cells": [
  {
   "cell_type": "code",
   "execution_count": 1,
   "id": "bb3b2f94",
   "metadata": {},
   "outputs": [],
   "source": [
    "import pandas as pd"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": 2,
   "id": "bb27c49c",
   "metadata": {},
   "outputs": [],
   "source": [
    "path = \"C:/Users/soujanya/Downloads/Sales Analysis/data/sample_superstore.xls\""
   ]
  },
  {
   "cell_type": "code",
   "execution_count": 3,
   "id": "0bcdbf91",
   "metadata": {},
   "outputs": [],
   "source": [
    "df = pd.read_excel(path, sheet_name=\"Orders\")\n",
    "returns = pd.read_excel(path, sheet_name=\"Returns\")\n",
    "people = pd.read_excel(path, sheet_name=\"People\")"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": 4,
   "id": "3b47d4ec",
   "metadata": {},
   "outputs": [
    {
     "name": "stdout",
     "output_type": "stream",
     "text": [
      "Rows and columns: (10194, 21)\n"
     ]
    }
   ],
   "source": [
    "print(\"Rows and columns:\", df.shape)"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": 5,
   "id": "c52fef26",
   "metadata": {},
   "outputs": [
    {
     "name": "stdout",
     "output_type": "stream",
     "text": [
      "Missing values: 0\n"
     ]
    }
   ],
   "source": [
    "print(\"Missing values:\", df.isna().sum().sum())"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": 6,
   "id": "585718fa",
   "metadata": {},
   "outputs": [
    {
     "name": "stdout",
     "output_type": "stream",
     "text": [
      "Possible duplicates: 2\n"
     ]
    }
   ],
   "source": [
    "print(\"Possible duplicates:\", df.drop(columns=\"Row ID\").duplicated().sum())"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": 7,
   "id": "8674cd29",
   "metadata": {},
   "outputs": [],
   "source": [
    "# Add the Returned flag\n",
    "df[\"Returned\"] = df[\"Order ID\"].isin(returns[\"Order ID\"]).map({True: \"Yes\", False: \"No\"})"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": 8,
   "id": "b15edaf5",
   "metadata": {},
   "outputs": [],
   "source": [
    "# Add the regional manager\n",
    "people = people.rename(columns={\"Regional Manager\": \"Regional_Manager\"})\n",
    "df = df.merge(people, on=\"Region\", how=\"left\")"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": 9,
   "id": "a84bf30c",
   "metadata": {},
   "outputs": [],
   "source": [
    "# Tidy column names for SQL\n",
    "df.columns = [c.replace(\" \", \"_\").replace(\"-\", \"_\").replace(\"/\", \"_\") for c in df.columns]"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": 11,
   "id": "37320848",
   "metadata": {},
   "outputs": [
    {
     "name": "stdout",
     "output_type": "stream",
     "text": [
      "Final rows and columns: (10194, 23)\n",
      "Rows without a manager: 0\n",
      "Sales: 2326534 Profit: 292297\n",
      "Orders: 5111\n"
     ]
    }
   ],
   "source": [
    "df.to_csv(\"C:/Users/soujanya/Downloads/Sales Analysis/data/superstore_clean.csv\", index=False)\n",
    "print(\"Final rows and columns:\", df.shape)\n",
    "print(\"Rows without a manager:\", df[\"Regional_Manager\"].isna().sum())\n",
    "print(\"Sales:\", round(df[\"Sales\"].sum()), \"Profit:\", round(df[\"Profit\"].sum()))\n",
    "print(\"Orders:\", df[\"Order_ID\"].nunique())"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "id": "78a925e6",
   "metadata": {},
   "outputs": [],
   "source": []
  }
 ],
 "metadata": {
  "kernelspec": {
   "display_name": "Python 3 (ipykernel)",
   "language": "python",
   "name": "python3"
  },
  "language_info": {
   "codemirror_mode": {
    "name": "ipython",
    "version": 3
   },
   "file_extension": ".py",
   "mimetype": "text/x-python",
   "name": "python",
   "nbconvert_exporter": "python",
   "pygments_lexer": "ipython3",
   "version": "3.11.1"
  }
 },
 "nbformat": 4,
 "nbformat_minor": 5
}
