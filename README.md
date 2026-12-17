# Banking Customer Analytics (Python, Pandas)

A Jupyter notebook that analyses 3,000 bank customers and 66,819 transactions from 2025. It cleans the data, groups the customers, finds who has stopped using the bank, and lists who to contact before they stop too.

![Share of customers who are inactive, by complaints](images/inactive_by_complaints.png)

![Share of customers who are inactive, by products held](images/inactive_by_products.png)

The data is invented. Some patterns, such as more complaints leading to more inactive customers, were built into it on purpose. The results show the method and are not facts about a real bank.

## What it shows

- **Inactive customers:** 381 of 3,000 (12.7%) made no transactions in the last 90 days of the year.
- **Complaints:** 22% of customers with two or more complaints are inactive, against 11% of those with none.
- **Products:** 18% of customers with only an account are inactive, against 9% of those with three products.
- **Age and mobile banking:** no clear difference.
- **Slowing down:** 114 customers, holding ₹2.08 crore, have dropped to a third or less of their usual activity. The notebook saves them as a contact list in Excel.
- **Balances:** the top 10% of customers hold 42% of the ₹64.67 crore total.

These are links, not causes. Some customers on the contact list are only having a quiet spell: in this invented data, where the answer is known, about 55% of the list had really slowed down or left.

## How customers are grouped

| Segment | Rule |
|---|---|
| Inactive | No transactions in the last 90 days |
| Slowing down | At a third or less of their usual activity, and usually at least 5 transactions in 90 days |
| Top | Among the highest for both number of transactions and spending |
| Regular | Everyone else |

The first rule that fits is used.

## Cleaning

The raw files have deliberate mistakes: repeated rows, two date formats, balances written as `₹1,23,456.00`, different spellings of cities, impossible ages, and transactions for unknown customers or without a positive amount. Missing incomes and credit scores are left blank, not guessed.

## Run it

You need [Python 3.11+](https://www.python.org/downloads/). On Windows, double-click `OPEN_NOTEBOOK.bat`, or run:

```
python -m venv .venv
.venv\Scripts\python -m pip install -r requirements.txt
.venv\Scripts\python -m notebook Banking_Customer_Analytics.ipynb
```

Then choose **Run > Run All Cells**.

## Files

| Path | What it is |
|---|---|
| `Banking_Customer_Analytics.ipynb` | All the code, tables and charts |
| `data/` | Raw customers and transactions |
| `images/` | Charts saved by the notebook |
| `output/` | The Excel report, made when you run the notebook |
| `OPEN_NOTEBOOK.bat` | Sets up the project and opens the notebook |
