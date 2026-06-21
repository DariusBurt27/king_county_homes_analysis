"""Clean the King County parcel CSV so MySQL imports it without misreading quotes."""

import csv
from pathlib import Path

DATA = Path(__file__).resolve().parents[1] / "data"
RAW = DATA / "PARCEL_ADDRESS_PUB_AREA_3069_948090310259872742.csv"
CLEAN = DATA / "parcel_address_area_clean.csv"


def clean(value):
    # Flatten line breaks and drop quote characters. csv.writer adds quotes only when needed.
    return value.replace("\r\n", " ").replace("\n", " ").replace("\r", " ").replace('"', "")


def main():
    with open(RAW, encoding="utf-8-sig", newline="") as infile, \
         open(CLEAN, "w", encoding="utf-8", newline="") as outfile:
        reader = csv.reader(infile)
        writer = csv.writer(outfile, quoting=csv.QUOTE_MINIMAL)

        header = next(reader)
        expected = len(header)
        writer.writerow(header)

        bad_rows = 0
        for row in reader:
            if len(row) != expected:
                bad_rows += 1
            writer.writerow([clean(field) for field in row])

    print(f"Wrote {CLEAN}")
    if bad_rows:
        print(f"{bad_rows} rows had an unexpected column count")


if __name__ == "__main__":
    main()
