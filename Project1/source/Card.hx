package;

import flixel.FlxSprite;
import flixel.system.FlxAssets.FlxGraphicAsset;
import flixel.util.FlxColor;
import flixel.graphics.FlxGraphic;
import openfl.display.BitmapData;
import openfl.geom.Rectangle;
import openfl.geom.Point;
import openfl.geom.Matrix;

class Card extends FlxSprite
{
	public var index(default, null):Int;
	public var isFlipped:Bool = false;
	
	private var animalImagePath:String;
	private var cardBitmap:BitmapData;

	public function new(_index, ?x:Float = 0, ?y:Float = 0, ?SimpleGraphic:FlxGraphicAsset)
	{
		super(x, y, SimpleGraphic);

		index = _index;
		animalImagePath = "assets/images/animal (" + _index + ").png";
		
		// Create a FIXED 100x141 bitmap that will NEVER change size
		cardBitmap = new BitmapData(100, 141, false, 0xFF9966CC); // Purple
		
		// Set this as our graphic
		pixels = cardBitmap;
		
		// LOCK the width and height
		width = 100;
		height = 141;
		scale.set(1.0, 1.0);
		
		// Start with back side showing
		isFlipped = false;
		
		// Debug: Show index on card
		trace("Created card with index: " + _index);
	}

	public function flip()
	{
		if (isFlipped) return; // Already flipped
		
		// Play card flip sound
		Sound.playCardFlip();
		
		trace("Trying to flip card with index: " + index);
		trace("Looking for image: " + animalImagePath);
		
		try {
			// Load animal image into a temporary graphic
			var animalGraphic = FlxGraphic.fromAssetKey(animalImagePath);
			if (animalGraphic != null && animalGraphic.bitmap != null) {
				trace("Loaded animal: " + animalGraphic.width + "x" + animalGraphic.height);
				
				// Create transformation matrix to scale animal to fit card
				var matrix = new Matrix();
				matrix.scale(100 / animalGraphic.width, 141 / animalGraphic.height);
				
				// Clear our bitmap and draw the scaled animal into it
				cardBitmap.fillRect(new Rectangle(0, 0, 100, 141), 0xFFFFFFFF); // White background
				cardBitmap.draw(animalGraphic.bitmap, matrix, null, null, null, true);
				
				// Update our sprite's pixels
				pixels = cardBitmap;
				
				trace("Successfully drew animal into fixed card");
			} else {
				trace("Could not load animal graphic");
				// Fill with lime color as fallback
				cardBitmap.fillRect(new Rectangle(0, 0, 100, 141), 0xFF00FF00);
				pixels = cardBitmap;
			}
			
		} catch (e:Dynamic) {
			trace("ERROR loading image: " + e);
			// Fill with red color as error indicator
			cardBitmap.fillRect(new Rectangle(0, 0, 100, 141), 0xFFFF0000);
			pixels = cardBitmap;
		}
		
		// Card size should NEVER change
		width = 100;
		height = 141;
		scale.set(1.0, 1.0);
		
		isFlipped = true;
		trace("Flip complete - Card size: " + width + "x" + height + " at " + x + "," + y);
	}

	public function flipBack()
	{
		if (!isFlipped) return; // Already showing back
		
		// Fill our fixed bitmap with purple
		cardBitmap.fillRect(new Rectangle(0, 0, 100, 141), 0xFF9966CC); // Purple
		
		// Update pixels
		pixels = cardBitmap;
		
		// Ensure size stays locked
		width = 100;
		height = 141;
		scale.set(1.0, 1.0);
		
		isFlipped = false;
		trace("Flipped card back to purple - Size: " + width + "x" + height);
	}
}
