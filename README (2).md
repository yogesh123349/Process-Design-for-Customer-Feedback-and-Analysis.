# Process Design for Customer Feedback and Analysis

**Yogesh Yadav** · TCS iON Industry Project · Microsoft Excel and Power BI

[Project repository](https://github.com/yogesh123349/Process-Design-for-Customer-Feedback-and-Analysis.) · [View this README on GitHub](https://github.com/yogesh123349/Process-Design-for-Customer-Feedback-and-Analysis./blob/main/README.md) · [Author profile](https://github.com/yogesh123349)

A traveller reports a late pickup. Operations should investigate. If the traveller also felt unsafe, the duty manager should take priority. This project shows how a boutique travel company can make that decision from a short post-trip survey, assign one owner and track the case through resolution.

The offline prototype uses **Excel** for survey entry and case assignment, and **Power BI** for exploring service quality across six destinations. All trip records, ratings and comments are synthetic.

## Try the delayed-pickup example

Open a copy of `Yogesh_Yadav_Offline.xlsx` in Excel Desktop. The workbook runs without macros or a cloud connection.

| Step | What to do | What to look for |
| --- | --- | --- |
| 1 | Open **Dashboard** before making changes. | 288 responses and 74 cases |
| 2 | In **Survey**, change **C26** from **No** to **Yes**. | The sample response is accepted. **Cases** shows one open case for Operations. |
| 3 | Return to **Dashboard**. | 289 responses and 75 cases |
| 4 | In **Survey**, change the safety score in **C17** from **5** to **2**. | The duty manager takes over the same case. The case count stays at 75. |
| 5 | Set **C29** to **Resolved**. | The resolved case count increases from 62 to 63. |

To reset the example, clear **C29**, restore **C17** to **5** and set **C26** to **No**. For a read-only walkthrough, open `Offline_Guide.pdf` and `Excel_Dashboard_and_Cases.pdf`.

## What the sample shows

**Logistics is the first area to investigate.** It received the lowest average rating across 11 services, at **3.53 out of 5**. Of 288 responses, 39 rated logistics 1 or 2. A practical next step is to test pickup confirmations the evening before departure and compare the rate of low ratings by transport provider.

| Metric | Baseline | Calculation |
| --- | ---: | --- |
| Survey response rate | 60.0% | 288 completed surveys out of 480 invitations |
| Completion rate | 90.0% | 288 completed surveys out of 320 starts |
| Customer satisfaction (CSAT) | 72.2% | 208 of 288 overall ratings were 4 or 5 |
| Net Promoter Score (NPS) | +31.6 | (150 promoters − 59 detractors) ÷ 288 × 100 |
| Customer Effort Score (CES) | 5.76 / 7 | Average ease of booking, where 7 means very easy |
| Case resolution rate | 83.8% | 62 of 74 cases resolved, with 12 still active |

These figures come from `Reporting.csv` for January through October 2026. They demonstrate the analysis method. A real pilot would be needed to measure whether pickup confirmations improve the travel experience.

## How a response becomes a case

The questionnaire asks for consent and a privacy preference before collecting ratings. A logistics rating of 1 or 2 requires a reason, such as a delay or a cancellation. The reviewer records the tone of any optional comment in Excel and leaves out names, contact details and raw text.

The workbook checks the rules in order. The first match determines the owner.

| Priority | Condition | Action |
| --- | --- | --- |
| 1 | Personal safety is rated 1 or 2 | Assign to the duty manager for immediate review |
| 2 | Logistics is rated 1 or 2 | Assign to Operations with the selected reason |
| 3 | Overall satisfaction is 1 or 2, recommendation is 0–6, or comment tone is negative | Assign to Support |
| 4 | No rule above applies | Count the accepted response without opening a case |

The **Cases** sheet records assignments locally. It does not send email. The workbook has 12 practice slots, including the prefilled example. Use fictional details and keep the master workbook with the reviewer.

## Explore the Power BI report

Open the `.pbix` file in Power BI Desktop. The five pages cover **Executive Overview**, **Satisfaction**, **Operations**, **Sentiment** and **Management Insights**. On Executive Overview, select **Coorg** to check the sample of 53 responses. Clear the filter to return to 288.

The report contains its own baseline. Changes in Excel update the Excel dashboard immediately. For an optional local Power BI refresh, follow `Optional_Excel_Refresh/Read_me.txt` on a separate report copy. The two Power Query files preserve the relationship between one trip and its 11 service ratings.

## Project files

The offline submission package groups the supporting files by purpose.

| Location | Contents |
| --- | --- |
| Main folder | Excel workbook, offline guide and dashboard PDF |
| `01_Survey` | Editable Word questionnaire and printable survey |
| `02_Power_BI` | Power BI report, DAX measures, reporting data and optional Power Query files |
| `03_Presentation` | PowerPoint presentation and PDF copy |
| `04_Design` | Project report, customer journey, service blueprint, entity relationships and data dictionary |
| `05_Testing` | Test results, pilot plan, observation sheet and defect log |
| `06_Operations` | Customer insights, metrics, proposed cloud workflow, playbook, risks and improvement backlog |

## Validation and scope

All **13 Excel scenarios** passed in a compatible calculation engine using a temporary workbook copy. The scenarios cover safety priority, missing answers, consent refusal, a valid recommendation score of zero and case closure. See `Excel_scenarios.csv` and `Excel_test_log.txt` for the individual results.

The Microsoft Forms survey and Power Automate workflow are proposed extensions. The Power BI layout preview was reconstructed independently. Native Microsoft Desktop verification, the optional refresh, screen-reader testing and a pilot with participants remain open.
