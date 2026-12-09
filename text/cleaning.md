I checked each column and found several issues:

* One entry had every score equal to 0, which indicate a missing record rather than a really bad coffee, so this entry was removed.
* There are some unreasonably high altitudes (e.g. 190164 m). I restricted the altitude to below 8800 m and any impossible values were set to missing.
* A moisture of 0% is unreasonable for coffee beans, so entries with 0% moisture were assumed incorrect and set to missing.
* Harvest years were written in messy formats and I cleaned it to the first 4-digit year.
* Discrepancies from country and region labeling, I reassigned country based on region.