### Software installation guide

**for the [course](https://brry.github.io/course/) 'Fundamentals of Programming'**

We want to

- mix Python and R code in Quarto markdown documents (more in lesson i.2)
- try two IDEs to find out what we like about each
- have our exercises scored from within our IDEs (more in lesson i.3)

so you have a lot of software to install.\
It's a bit much at once (most students report needing 2-4 hours), but it will be worth it!

*Note: update __existing__ installations of the IDEs!*\
*Tip: Mousewheel click or CTRL/CMD + click opens a __link in a new tab__.*\
*On __Linux__? Usually follow the MacOS instructions.*\
*Here for __R only__? Skip step 3 and 4.*\
*Get __stuck__? I'll help in the first support and tutorial sessions :)*

Any improvements to this guide are very welcome!\
You'll receive bonus points for the [course grade](https://brry.github.io/course/grading.html#course-improvements).

Jump to [R](#r), [Git](#git), [Python](#python), [VScode](#vscode), [Quarto](#quarto), [Exercises](#exercises), [Misc](#misc)

- <mark>Step 0</mark>: improve this guide for future students:\
  - Write down the time you're starting the setup.
  - At the end, tell Berry how long the installation took you.
  - This will help future students to manage expectations.
  - Also note any issues (and solutions), please :)

#### R

*Why: R is a popular programming language for data science;*
*RStudio simplifies code development.*
*Both will also be used in the following steps of the setup.*

- <mark>Step 1a</mark>: install R:
  - Install [R + RStudio](https://brry.github.io/course/install.html).
  - Open RStudio and change the RData settings as instructed in the previous link.
  - Add RStudio to the taskbar/dock if wanted.
- <mark>Step 1b</mark>: check R:
  - Check if R is on the [PATH](https://brry.github.io/course/path.html)
  - and has a version > 4.3.x.

#### Git

*Why: git tracks versions of your work and downloads materials*
*(like this course repo), so you can get and update them easily.*
*Through GitHub, you can also publish presentations, documents and websites.*

- <mark>Step 2a</mark>: create a course folder:
  - In a sensible (easy to reach) location on your computer, create a folder for this course.
  - Use a short expressive name without spaces! (e.g. *`C:/HPI/FunProg`*).
    The path will be printed in the Python exercises a lot, so short is good!
  - This will over time contain the folders *`fpsetup`* and *`FP26`*, the
    exercise folders *`ex_py`* and *`ex_r`*, along with other course material you want to save.
  - You do not need your OS file explorer anymore - use the file panel in your IDE!
- <mark>Step 2b</mark>: install git for version control:
  - Install [git](https://brry.github.io/course/git.html), including the SSH key setup.\
  - If you already have a personal GitHub account, use that :)
- <mark>Step 2c</mark>: download this fpsetup repo:
  - Follow the [use git](https://brry.github.io/course/git.html#use-git)
    section to download [these instructions](https://github.com/brry/fpsetup)
    into your main course folder *`FunProg`* from step 2a.
  - Make sure the project in the RStudio top right shows `fpsetup`.
- <mark>Step 2d</mark>: install R packages:\
  - In the now opened RStudio instance with `fpsetup` in the top right,
  - use the Files pane (bottom right) to open the file *`2d_install_Rpackages.R`*.
  - Run it as instructed inside.

**From now on, keyboard shortcuts with `CTRL` mean `CMD` on MacOS.**

#### Python

*Why: Python is a generic programming language also used in data science.*
*You'll install it in an isolated virtual environment that is used in either IDE.*

- If you have a working version of Python, you can run\
  `pip install numpy pandas matplotlib jupyter`\
  and skip steps 3a+3b.
- <mark>Step 3a</mark>: remove old python versions:
  - If not needed for other work, ask [claude.ai](https://claude.ai/):
    *give me step by step instructions to find and remove all python installations and environments on my OS for a clean slate.*
- <mark>Step 3b</mark>: install Python + modules with `uv`:
  - In RStudio, open the file *`3b_install_python.R`* and run it as instructed inside.
- <mark>Step 3c</mark>: check Python execution in RStudio:
  - After restarting RStudio, open and run *`3c_check_python_rstudio.py`*.

#### VScode

*Why: VScode is widely used for Python.*
*Comparing it with RStudio helps you find out what you like in each.*

- <mark>Step 4a</mark>: install VScode:
  - Install [VScode](https://code.visualstudio.com/Download) and open it.
  - Add it to the taskbar/dock if wanted.
  - *Do not open or run any `.py` file yet! VScode would auto-pick a (wrong) Python interpreter (set in step 4b).*
  - Open the Explorer Tab with `CTRL` + `SHIFT` + `E`, open the main course folder *`FunProg`* from step 2a.
  - When prompted, click "trust".
  - *(To signify you should be in the main course folder `FunProg` in VScode, `fpsetup/` is prepended to the script names during setup)*
- <mark>Step 4b</mark>: change VScode settings:
  - In **RStudio** (to avoid circular dependencies), open and run the file *`4b_setup_vscode.R`*.
- <mark>Step 4c</mark>: check Python scripts in VScode:
  - In VScode, open and run the file *`fpsetup/4c_check_python_vscode.py`*.
- <mark>Step 4d</mark>: *optional*: customize keyboard shortcuts:
  - Press `CTRL` + `K` + `S` (or click the cog wheel at the bottom left).
  - Set each wanted shortcut, then deal with duplications later if ever needed
    (rightclick -> "show same keybindings", remove the interfering one).
  - *The suggestions follow the RStudio defaults.*
  - *Search for the action with an abbreviation like "python run" or "toggle comment":*

| Action | Shortcut |
|--------|----------|
| Python: Run Selection/Line in Python Terminal | `CTRL` + `ENTER` |
| Python: Run Python File in Terminal | `CTRL` + `SHIFT` + `S` |
| Toggle Line Comment  *and*<br>Toggle Block Comment | `CTRL` + `SHIFT` + `C` |
| Delete Line | `CTRL` + `D` |
| Duplicate Selection | `CTRL` + `SHIFT` + `D` |
| Tasks: Run Task score (from step 4b) | change if wanted |

- <mark>Step 4e</mark>: *note on MacOS*: re-open last workspace after closing:
  - Close VScode with `CMD` + `Q` instead of the red X to preserve the opened session.
  - If you did close the window, press `CMD` + `R` and pick the recent workspace.


#### Quarto

*Why: Quarto lets you mix text, R code and Python code in one document.*
*With it, you can generate reports or presentations in a hassle-free, reproducible way.*

- <mark>Step 5</mark>: render Quarto markdown scripts as instructed inside:
  - In **VScode**, open *`fpsetup/5a_quarto_vscode.qmd`*
  - In **RStudio**, open *`5b_quarto_rstudio.qmd`*
  - In **RStudio**, open *`5c_quarto_python_rstudio.qmd`*


#### Exercises

*Why: In this course, you'll learn most from programming exercises.*
*They are autograded, i.e. you can get automatic feedback on your solutions.*
*With this setup, you can solve + score them within your IDE.*

- <mark>Step 6a</mark>: prepare exercise scoring:
  - In your browser, set the downloading files option to always ask for the location.
    This will also help you have a clean PC instead of a huge messy "Downloads" folder.
  - *Only for Windows OS; can be skipped for the course, but might be needed later in real life:*
    - Install [RTools](https://cran.r-project.org/bin/windows/Rtools/)
  directly at e.g. `C:/rtools45` (compiler paths may not have spaces).
  - *Only for MacOS in the Safari browser, to disable automatic unzipping:*
    - Go to Safari -> Settings -> General and uncheck "Open safe files after downloading".
- <mark>Step 6b</mark>: install + configure scoring package:
  - In RStudio, open *`6b_setup_scoring.R`* and run it as instructed inside.
- <mark>Step 6c</mark>: *note for later*: working on exercises:
  - The setup used the main course folder (VScode) and the `fpsetup` project (RStudio).
  - For the exercises, switch to the dedicated folders:
    - **Python**: in VScode, open the folder *`FunProg/ex_py`* (File -> Open Folder).\
      Download exercise zip files there.\
      Run *`unzip_exercises.py`* to unzip them.\
      Open exercise scripts and score with `ALT` + `S`.
    - **R**: in RStudio, open the project *`FunProg/ex_r/ex_r.Rproj`*
      (top right project menu -> Open Project).\
      Download exercise zip files there.\
      Run *`codeoceanR::unzip_exes()`* to unzip them.\
      Open exercise scripts and score with `ALT` + `S`.


#### Misc

*Why: a few small settings will improve your file folder experience.*
*Feedback helps improve this guide for future students.*

- <mark>Step 7a</mark>: change OS file browser settings:
  - In case you do still use your OS file browser sometimes:
    - on Windows: in the File explorer, click the "View" tab,
      then "Show" and check the boxes for "File name extensions" and "Hidden items".
    - on Mac: in any Finder folder, press `CMD` + `Shift` + `.` to show hidden files.
- <mark>Step 7b</mark>: send feedback:
  - Note the current time and send the setup duration to Berry.
  - Also note issues you had, so common ones can be avoided with better instructions.
  - Suggest improvements to this guide if you have any :)
- <mark>Step 7c</mark>: once you start exercises, your folder tree should look like this:
![Folder structure](folder_structure.png)

You made it through! 🎉\
Now you're set up for the rest of the course - and beyond!

Head to the [course](https://brry.github.io/course/) to get started with lesson i.2 on git and quarto.
