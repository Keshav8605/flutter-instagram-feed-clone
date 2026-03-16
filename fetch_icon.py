import urllib.request
import sys

URL = "https://raw.githubusercontent.com/LondonAppBrewery/Instagram-Clone/master/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024%401x.png"
OUTPUT = "k:/keshavnewbranch/ins/assets/icons/app_icon.png"

print(f"Fetching from {URL}")
try:
    req = urllib.request.Request(URL, headers={'User-Agent': 'Mozilla/5.0'})
    response = urllib.request.urlopen(req)
    with open(OUTPUT, "wb") as f:
        f.write(response.read())
    print("Success")
except Exception as e:
    print(f"Fail: {e}")
    sys.exit(1)
