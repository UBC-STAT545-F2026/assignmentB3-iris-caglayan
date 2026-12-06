# Love in Lockdown: How Relationships Changed During the Pandemic

**Live app:** [https://iriscaglayan.shinyapps.io/hcmst-shiny-app/](https://iriscaglayan.shinyapps.io/hcmst-shiny-app/)


## What is the app about?
How did the COVID-19 pandemic affect couples? Lockdowns, not going to work, and having children at home all the time changed daily life for many families. This app explores how romantic relationships were affected during the pandemic, using data from the How Couples Meet and Stay Together (HCMST) study.

Users can filter repondents by their age, number of children, income change and their marriage status. The bar chart will give the number of respondants in each relationship group based on the filters minimum age, minimum number of children, marriage status.

## Features

1. **Bar chart.** Shows how many people in the selected group said their relationship was *worse than before*, had *no change*, or was *better than before*.
2. **Summary table.** Groups the selected patients down by relationship quality, showing the number of respondents, mean age, median relationship duration, and the percentage of the group in each quality category.
3. **Interactive filters.** Choose a group of respondents by:
   - minimum age
   - minimum number of children
   - how their income changed during the pandemic (much worse to much better)
   - marriage status (married or not married)
4. **Download button.** Download the filtered data as a CSV file to explore it further.
5. **Error messages.** If the filters don't yield any results users will get two error messages one for the table and one for the bar chart.

### Installation: 
Please install "shiny", "diversedata", "ggplot2", "dplyr" to run this code.

## Data

The `hcmst` dataset from the `diversedata` R package, based on the How Couples Meet and Stay Together (HCMST) survey.

## Gen AI statement

I used ChatGPT and Claude to help debug and polish this assignment. I wrote the app code myself.

**ChatGPT**
1. When I added the explanation at the top of the app, I kept getting an "unexpected symbol" error. ChatGPT helped me see that I had a double quote inside a string.
2. When setting up the download button, I forgot to wrap `write.csv` in a function. ChatGPT explained that `content` needs to be a function.
3. In `validate()`, I forgot `need()` and got an "unexpected validation results" error. Asking ChatGPT helped me realize I needed to add `need()`.

**Claude**
1. Asked how to run and deploy the app, and how to fix deployment errors (pointing `deployApp()` at the folder instead of the file, and deploying to shinyapps.io instead of Posit Connect Cloud).
