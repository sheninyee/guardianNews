### README
# Description:
This is **Guardian News**, an interactive news app that shows you the top news in the headlines, made for everyone who knows there are too many articles to sift through, but still wants to stay updated.
Made with SwiftUI and The Guardian Open Platform at <https://open-platform.theguardian.com/>.


# Key Features
+ One central page for all your daily news
+ See updated headlines each day without even searching
+ Or filter by sectors of news, common tags, and searching
+ All sources linked throughout the app to ensure clarity and cross-checking
+ Made for everyone, whether you want to browse through current events or read the full text, there's something for you!
Connected through The Guardian Open Platform API for searches, content, tags, and more.


# Obstacles
+ My first design didn't parse through the news articles enough, causing filtered news to not include summary and the full text, so I added an additional query, and stripped the html output to provide a better experience.
+ The Guardian shows tags with searches separately from their list, so I updated the tag request to include separate search queries within tags depending on the state. 


# Future Improvements (including priority)
+ Add profiles to allow saving and commenting on specific news articles (high)
+ Include more filtering methods, categorized by retrieval method (high)
+ Add preference pickers to choose what type of news gets prioritized (med)
+ Add more news outlets, but specifically focus on Hot news (low)
+ Add tabs to highlight news Hot and Important news (low)

# Previous Version
Included below are the original demo features:
<img width="283" height="558" alt="Searching Interesting Topics" src="https://github.com/user-attachments/assets/bdd78f7e-8de4-4a91-b336-f65fb0e5e886" />
<img width="288" height="561" alt="Looking Through an Article" src="https://github.com/user-attachments/assets/9ea32679-72fc-42e6-837c-b9501e267eca" />
