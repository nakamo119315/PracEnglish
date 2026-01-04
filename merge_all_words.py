import json
import re
import os

def extract_json_from_file(content):
    """Extract JSON array from content, handling multiple possible formats"""
    # Try to find JSON content after "content":" pattern (from tool output)
    content_match = re.search(r'"content"\s*:\s*"(\[[\s\S]*?\])"', content)
    if content_match:
        try:
            json_str = content_match.group(1)
            # Unescape
            json_str = json_str.replace('\\n', '\n').replace('\\"', '"')
            return json.loads(json_str)
        except:
            pass
    
    # Try direct JSON array extraction
    start = content.find('[')
    if start != -1:
        bracket_count = 0
        for i, char in enumerate(content[start:], start):
            if char == '[':
                bracket_count += 1
            elif char == ']':
                bracket_count -= 1
                if bracket_count == 0:
                    try:
                        return json.loads(content[start:i+1])
                    except:
                        pass
                    break
    return []

def load_json_file(filepath):
    """Load a JSON file directly"""
    try:
        with open(filepath, 'r', encoding='utf-8') as f:
            content = f.read()
            # If it starts with [, it's a direct array
            if content.strip().startswith('['):
                return json.loads(content)
            # If it's an object with "words" key
            data = json.loads(content)
            if isinstance(data, dict) and 'words' in data:
                return data['words']
            return []
    except Exception as e:
        print(f"Error loading {filepath}: {e}")
        return []

def main():
    all_words = []
    
    # Load from Resources folder
    resources_dir = "/Users/nakamotoshunsuke/work/PracEnglish/PracEnglish/Resources"
    for filename in os.listdir(resources_dir):
        if filename.endswith('.json'):
            filepath = os.path.join(resources_dir, filename)
            print(f"Loading {filename}...")
            words = load_json_file(filepath)
            print(f"  Found {len(words)} words")
            all_words.extend(words)
    
    # Load from existing Data/words.json (from agent a708da8)
    data_file = "/Users/nakamotoshunsuke/work/PracEnglish/PracEnglish/Data/words.json"
    print(f"Loading existing words.json...")
    words = load_json_file(data_file)
    print(f"  Found {len(words)} words")
    # Don't add duplicates
    existing_english = {w.get('english', '') for w in all_words}
    for w in words:
        if w.get('english', '') not in existing_english:
            all_words.append(w)
    
    # Deduplicate by english word
    seen = set()
    unique_words = []
    for word in all_words:
        eng = word.get('english', '')
        if eng and eng not in seen:
            seen.add(eng)
            unique_words.append(word)
    
    # Re-number IDs
    for i, word in enumerate(unique_words, 1):
        word['id'] = f"word_{i:04d}"
    
    print(f"\nTotal unique words: {len(unique_words)}")
    
    # Write to words.json
    output_path = "/Users/nakamotoshunsuke/work/PracEnglish/PracEnglish/Data/words.json"
    with open(output_path, 'w', encoding='utf-8') as f:
        json.dump({"words": unique_words}, f, ensure_ascii=False, indent=2)
    
    print(f"Written to {output_path}")

if __name__ == "__main__":
    main()
