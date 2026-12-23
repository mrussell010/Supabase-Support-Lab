"""Print unresolved fictional tickets using the Supabase Data API."""
import json
import os
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen


def fetch(url, key):
    query = "select=id,subject,priority,status&status=neq.resolved&order=id.asc"
    request = Request(url.rstrip("/") + "/rest/v1/tickets?" + query,
                      headers={"apikey": key})
    with urlopen(request, timeout=10) as response:
        return json.load(response)


if __name__ == "__main__":
    try:
        rows = fetch(os.environ["SUPABASE_URL"], os.environ["SUPABASE_PUBLISHABLE_KEY"])
    except KeyError as error:
        raise SystemExit(f"Missing environment variable: {error.args[0]}")
    except HTTPError as error:
        raise SystemExit(f"HTTP {error.code}: check the project URL, key and table permissions.")
    except (URLError, TimeoutError, ValueError):
        raise SystemExit("Could not read the API response. Check the URL and connection.")
    print(f"{len(rows)} unresolved tickets")
    for row in rows:
        print(f"#{row['id']}  {row['priority']:6} {row['status']:8} {row['subject']}")
