# Love in Lockdown: How Relationships Changed During the Pandemic

**Live app:** [https://01a24977-b2e1-d0dc-e5a3-d9d57b5b25e2.share.connect.posit.cloud/]
## What is the app about?
This app explores how romantic relationships got affected during pandemic, being in lockdown, not going to work, having children at home all the time how did this affect couples? This app explores this using the data from the How Couples Meet and Stay Together (HCMST) study. Users can filter repondents by their age, number of children and their marriage status. The bar chart will give the number of respondants in each relationship group based on the filters minimum age, minimum number of children, marriage status.

## Features

1. **Figures**
    - Bar chart: Shows how many people in the selected group said their relationship was *worse than before*, had *no change*, or was *better than before*.
    - Table: Shows the number of respondents, their mean age, median relationship duration, and the percentage of the group in each quality category.

2. **Interactive filters.** Choose a group of respondents by:
   - minimum age
   - minimum number of children
   - how their income changed during the pandemic (much worse to much better)
   - marriage status (married or not married)
4. **Download button.** Download the filtered data as a CSV file to explore it further.
5. **Error messages.** If the filters don't yield any results users will get two error messages one for the table and one for the bar chart.

### Installation: 
Please install "shiny", "diversedata", "ggplot2", "dplyr" to run this code.

### Gen AI:
 1. When added the explanation on top of the app, I kept getting and error saying unexpected symbol adn I asked ChatGPT the reason because I had a double quote I have missed.
 2. When I was setting the download button, I forgot to put the function around write.csv and CHATGPT told me I had to put function around write.csv to work.
 3. In the validate function I forgot need() and it was giving an error saying Unexpected validation results, so I have asked ChatGPT what I was doing wrong and I realized I had to add need().

### Gen AI Reflection:

I have used the tutorials provided every week as my main source, I have mimicked the BCL liquore shiny app and then I added my own tweaks. However, dowload part was not part of the tutorial and I had to find it on the internet and I've faced problems still cause I did forget the function before write.csv and used ChatGPT for help.