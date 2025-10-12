#!/usr/bin/env python3
"""
Script to extract individual animal cards from the 4x2 grid images
and create a single horizontal sprite sheet for the memory game.
"""

try:
    from PIL import Image
    print("PIL is available")
except ImportError:
    print("PIL not available. Installing...")
    import subprocess
    import sys
    subprocess.check_call([sys.executable, "-m", "pip", "install", "Pillow"])
    from PIL import Image

import os

def extract_cards_from_grid(image_path, output_prefix):
    """Extract 8 individual cards from a 4x2 grid image."""
    img = Image.open(image_path)
    width, height = img.size
    
    # Calculate individual card dimensions
    card_width = width // 4
    card_height = height // 2
    
    cards = []
    
    # Extract cards row by row
    for row in range(2):
        for col in range(4):
            left = col * card_width
            top = row * card_height
            right = left + card_width
            bottom = top + card_height
            
            card = img.crop((left, top, right, bottom))
            cards.append(card)
    
    return cards

def create_sprite_sheet():
    """Create a horizontal sprite sheet from all animal cards."""
    assets_dir = "assets"
    
    # Get all cards from the 4 images
    all_cards = []
    
    # Process images 1-4
    for i in range(1, 5):
        image_path = os.path.join(assets_dir, "images", f"{i}.png")
        if os.path.exists(image_path):
            print(f"Processing {image_path}...")
            cards = extract_cards_from_grid(image_path, f"card_{i}")
            
            # For image 4, we only have 2 animals, so only take the first 2
            if i == 4:
                all_cards.extend(cards[:2])  # Only yak and zebra
            else:
                all_cards.extend(cards)  # All 8 animals
        else:
            print(f"Warning: {image_path} not found")
    
    print(f"Total cards extracted: {len(all_cards)}")
    
    if not all_cards:
        print("No cards found!")
        return
    
    # Get card dimensions (assuming all cards are the same size)
    card_width, card_height = all_cards[0].size
    print(f"Card dimensions: {card_width}x{card_height}")
    
    # Create a horizontal sprite sheet
    # We need space for: 1 back card + 26 animal cards = 27 total frames
    total_frames = len(all_cards) + 1  # +1 for the back card
    sprite_width = card_width * total_frames
    sprite_height = card_height
    
    sprite_sheet = Image.new('RGBA', (sprite_width, sprite_height), (0, 0, 0, 0))
    
    # First frame: create a simple back card (we can use the existing back from cards.png)
    # For now, let's create a simple colored back
    back_card = Image.new('RGBA', (card_width, card_height), (100, 100, 150, 255))
    sprite_sheet.paste(back_card, (0, 0))
    
    # Paste all animal cards
    for i, card in enumerate(all_cards):
        x_pos = (i + 1) * card_width  # +1 to skip the back card
        sprite_sheet.paste(card, (x_pos, 0))
    
    # Save the sprite sheet
    output_path = os.path.join(assets_dir, "images", "animal_cards.png")
    sprite_sheet.save(output_path)
    print(f"Sprite sheet saved as: {output_path}")
    print(f"Sprite sheet dimensions: {sprite_width}x{sprite_height}")
    print(f"Individual card size: {card_width}x{card_height}")
    
    return card_width, card_height

if __name__ == "__main__":
    create_sprite_sheet()