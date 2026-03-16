import urllib.request
import re

def download_and_process_svg(url, output_path):
    print(f"Downloading SVG from {url}...")
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    response = urllib.request.urlopen(req)
    # response is bytes, so decode to string
    svg_data = response.read().decode('utf-8')
    
    # We want to replace paths/polygons fill to currentColor
    # so they adapt to light/dark mode
    
    # replace all fill="XXX" with fill="currentColor"
    # except none
    svg_data = re.sub(r'fill="(?!none)[^"]+"', 'fill="currentColor"', svg_data, flags=re.IGNORECASE)
    
    # ensure svg has fill="currentColor" if it doesn't have it on paths
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write(svg_data)
    print(f"Saved SVG to {output_path}")

def download_png(url, output_path):
    print(f"Downloading PNG from {url}...")
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    response = urllib.request.urlopen(req)
    with open(output_path, 'wb') as f:
        f.write(response.read())
    print(f"Saved PNG to {output_path}")

try:
    # Text logo (Wordmark)
    download_and_process_svg(
        'https://upload.wikimedia.org/wikipedia/commons/2/2a/Instagram_logo.svg',
        'k:/keshavnewbranch/ins/assets/icons/instagram_logo.svg'
    )
    
    # App Icon (Square with gradient)
    download_png(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/9/95/Instagram_logo_2022.svg/1024px-Instagram_logo_2022.svg.png',
        'k:/keshavnewbranch/ins/assets/icons/app_icon.png'
    )
    
except Exception as e:
    print(f"Error: {e}")
