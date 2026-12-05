import json
import urllib.request

url = "https://api.github.com/users/Shubhambharadwaj9876"

with urllib.request.urlopen(url) as response:
    data = json.loads(response.read().decode("utf-8"))

with open("API/response.json", "w", encoding="utf-8") as out_file:
    json.dump(data, out_file, indent=2)

print("Name:", data.get("name"))
print("Public Repos:", data.get("public_repos"))
print("Profile URL:", data.get("html_url"))
