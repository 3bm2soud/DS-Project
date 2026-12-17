
# 🏠 House Price Analysis & Prediction

A Data Science project built in **R** to analyze, clean, visualize, and model housing market data (`House Price.csv`).
https://drive.google.com/drive/folders/1izlCvIfl1rZWMi2FCiLu6SkSmYrUiOuY?usp=drive_link

---

## 👥 Team Members & Modules

- **3bm2soud** — `data-understanding`
- **Giovanni** — `data-cleaning`
- **3bsttar** — `visualization-1`
- **3bkader** — `visualization-2`
- **Bavly** — `kmeans`
- **B.Hesham** — `decision-tree`
- **B.Mabrouk** — `GUI`

---

## 📁 Project Structure

```text
DS-Project/
│
├── main.R
│
├── scripts/
│   ├── 01_data_understanding.R
│   ├── 02_data_cleaning.R
│   ├── 03_data_visualization_1.R
│   ├── 03_data_visualization_2.R
│   ├── 04_K_means.R
│   └── 05_decision_tree.R
│
├── GUI/
│    ├── app.R
│    ├──Rplots.pdf # important for the R app to render the plots
│    └── www/
│        └── style.css   
│
└── README.md
```

---

## 🚀 How to Run the Project

• Explanatory video :
https://drive.google.com/file/d/1Zp3Ha5Bus-MvrQ7oJ-RfAbycCbdCNLxi/view?usp=drive_link

1. **Clone the repository in RStudio:**
   - Open **RStudio** and go to **File > New Project > Version Control > Git**.
   - Enter the repository URL and click **Create Project**:
     ```text
     https://github.com/3bm2soud/DS-Project.git
     ```

2. **Run the Code:**
   - Open `main.R` and run the script.
   - The `main.R` file automatically runs the project scripts from the `scripts/` folder.
   - **Dataset Access:** No manual CSV download or local file path adjustment is required—the script automatically fetches `House Price.csv` directly from Google Drive upon execution.

---

## 🔄 Git Workflow (How to Save & Upload Your Work)

1. **Before writing any code:**
   - Open the **Git** tab in RStudio (top-right pane) and click **Pull** (blue down-arrow) to download the latest changes made by other team members.
2. **Write & Save your code:**
   - Make your edits in your assigned script/module inside the `scripts/` folder and press **`Ctrl + S`** (or click the **Save** icon) so your file appears in the **Git** tab.
3. **Commit your changes (Save locally):**
   - In the **Git** tab, check the box under **Staged** next to the files you modified.
   - Click **Commit**, write a short message describing what you did (e.g., `"Added data cleaning code"`), and click **Commit**.
4. **Push to GitHub (Upload to the team):**
   - Click **Push** (green up-arrow) in the top-right corner of the Commit window (or in the Git tab) to upload your code so everyone on the team can see it.
