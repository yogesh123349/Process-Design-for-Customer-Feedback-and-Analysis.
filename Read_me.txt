Optional local Excel refresh for a separate copy of the report

The original PBIX and the Excel dashboard work independently. No setup is required
for the baseline. Use this optional path only if edits must also appear in Power BI.

1. Keep the original PBIX. Open a copy in Power BI Desktop. Save and close Excel.
2. In Transform data, select the existing Trips query and open Advanced Editor.
   Replace the query text with Trips.pq. Edit Location to the full local file path.
3. Edit the existing Ratings query with Ratings.pq. Keep both query names unchanged.
4. Apply changes. Check the relationship Trips[RowKey] (one) to Ratings[RowKey] (many).
   Compare Excel and the report with all filters cleared. Save the report copy.
5. Save future edits in Excel before refreshing the copy in Power BI.

Baseline check: 480 invitations, 288 responses, 3,168 ratings and 74 cases.
After the single delay example: 480 invitations, 289 responses, 3,179 ratings and 75 cases.
The optional queries were prepared for this workbook. Power BI Desktop execution
has not been tested. Fixed narrative text in the original report describes the baseline.
