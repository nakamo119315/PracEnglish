import json
import re
import os

def extract_json_array(content):
    """Extract JSON array from content that may contain other text"""
    # Find the first [ and last ]
    start = content.find('[')
    if start == -1:
        return []
    
    # Find matching closing bracket
    bracket_count = 0
    end = start
    for i, char in enumerate(content[start:], start):
        if char == '[':
            bracket_count += 1
        elif char == ']':
            bracket_count -= 1
            if bracket_count == 0:
                end = i
                break
    
    try:
        return json.loads(content[start:end+1])
    except json.JSONDecodeError as e:
        print(f"JSON decode error: {e}")
        return []

def main():
    output_dir = "/tmp/claude/-Users-nakamotoshunsuke-work-PracEnglish/tasks"
    files = ["ae4e52e.output", "a708da8.output", "a759cab.output", "a81929d.output"]
    
    all_words = []
    
    for f in files:
        filepath = os.path.join(output_dir, f)
        print(f"Processing {f}...")
        try:
            with open(filepath, 'r') as file:
                content = file.read()
                words = extract_json_array(content)
                print(f"  Found {len(words)} words")
                all_words.extend(words)
        except Exception as e:
            print(f"  Error: {e}")
    
    # Re-number IDs
    for i, word in enumerate(all_words, 1):
        word['id'] = f"word_{i:04d}"
    
    print(f"\nTotal words: {len(all_words)}")
    
    # Write to words.json
    output_path = "/Users/nakamotoshunsuke/work/PracEnglish/PracEnglish/Data/words.json"
    with open(output_path, 'w', encoding='utf-8') as f:
        json.dump({"words": all_words}, f, ensure_ascii=False, indent=2)
    
    print(f"Written to {output_path}")

if __name__ == "__main__":
    main()
