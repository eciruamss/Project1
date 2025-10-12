package;

import Card;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.input.mouse.FlxMouseEvent;
import flixel.text.FlxText;
import flixel.text.FlxText.FlxTextAlign;
import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.util.FlxColor;
import flixel.ui.FlxButton;
import flixel.tweens.FlxTween;

class PlayState extends FlxState
{
	static inline final READY = "Ready to play";

	private var NUMBER_OF_CARDS:Int; // Will be calculated based on level
	private var CARDS_PER_ROW:Int; // Will be calculated based on level
	private var CARDS_PER_COL:Int; // Will be calculated based on level
	private var cards:Array<Int> = new Array();
	private var card:Card;
	private var pickedCards:Array<Card> = new Array();
	private var canPick:Bool = true;
	private var matchesFound = 0;
	private var canResetGame = false;
	
	// New game features
	private var currentLevel:Int = 1;
	private var isGameActive:Bool = true;
	
	// Timer system
	private var timeLeft:Float = 120; // Will be calculated based on level
	private var gameTimer:Float = 0;
	
	// UI Elements
	private var background:FlxSprite;
	private var rightUIPanel:FlxSprite;
	private var levelText:FlxText;
	private var timerIcon:FlxSprite;
	private var timerText:FlxText;
	private var statusText:FlxText;
	
	// Menu buttons
	private var menuTitle:FlxText;
	private var playButton:FlxSprite;
	private var pauseButton:FlxSprite;
	private var restartButton:FlxSprite;
	
	// Game states
	private var isGameStarted:Bool = false;
	private var isGamePaused:Bool = false;
	
	// Layout constants
	private var UI_PANEL_WIDTH:Int = 200; // Right panel width
	private var GAME_AREA_WIDTH:Int; // Will be calculated

override public function create()
	{
		super.create();
		
		// Initialize sound system
		Sound.init();
		Sound.playBackgroundMusic();
		
		// Calculate layout dimensions
		GAME_AREA_WIDTH = FlxG.width - UI_PANEL_WIDTH;
		
		// Create background
		createBackground();
		
		// Create UI elements
		createUI();
		
		// Initialize level
		initializeLevel();
	}
	
	private function createBackground()
	{
		// Load the beautiful beach background
		background = new FlxSprite();
		background.loadGraphic("assets/images/background.jpg");
		
		// Scale to fit screen if needed
		if (background.width != FlxG.width || background.height != FlxG.height) {
			background.setGraphicSize(FlxG.width, FlxG.height);
			background.updateHitbox();
		}
		
		add(background);
	}
	
	private function createUI()
	{
		trace("Creating UI...");
		trace("GAME_AREA_WIDTH: " + GAME_AREA_WIDTH);
		trace("UI_PANEL_WIDTH: " + UI_PANEL_WIDTH);
		
		// Create right-side UI panel background
		rightUIPanel = new FlxSprite(GAME_AREA_WIDTH, 0);
		rightUIPanel.makeGraphic(UI_PANEL_WIDTH, FlxG.height, FlxColor.fromRGBFloat(0, 0, 0, 0.7));
		add(rightUIPanel);
		trace("Added UI panel at x: " + GAME_AREA_WIDTH);
		
		var panelX = GAME_AREA_WIDTH + 20; // Panel content X position
		var currentY = 20; // Starting Y position
		
		// === MENU SECTION ===
		menuTitle = new FlxText(panelX, currentY, UI_PANEL_WIDTH - 40, "CONTROLS", 18);
		menuTitle.setFormat(null, 18, FlxColor.CYAN, FlxTextAlign.CENTER);
		menuTitle.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2);
		add(menuTitle);
		currentY += 35;
		
		// Store button position for shared Play/Pause location
		var playPauseY = currentY;
		
		// Set consistent button size for all buttons
		var BUTTON_SIZE = 60; // Fixed size for all buttons (increased to match restart button)
		
		// Play button (image) - Initially visible
		playButton = new FlxSprite(panelX, playPauseY);
		playButton.loadGraphic("assets/images/play.png");
		// Scale to consistent size
		playButton.setGraphicSize(BUTTON_SIZE, BUTTON_SIZE);
		playButton.updateHitbox();
		// Center horizontally
		playButton.x = panelX + (UI_PANEL_WIDTH - 40 - BUTTON_SIZE) / 2;
		FlxMouseEvent.add(playButton, onPlayButtonClick);
		add(playButton);
		
		// Pause button (image) - Same position as play, initially hidden
		pauseButton = new FlxSprite(panelX, playPauseY);
		pauseButton.loadGraphic("assets/images/pause.png");
		// Scale to consistent size
		pauseButton.setGraphicSize(BUTTON_SIZE, BUTTON_SIZE);
		pauseButton.updateHitbox();
		// Center horizontally
		pauseButton.x = panelX + (UI_PANEL_WIDTH - 40 - BUTTON_SIZE) / 2;
		pauseButton.visible = false; // Hidden initially
		FlxMouseEvent.add(pauseButton, onPauseButtonClick);
		add(pauseButton);
		
		// Move to next button position
		currentY += BUTTON_SIZE + 15;
		
		// Restart button (image) - Always visible
		restartButton = new FlxSprite(panelX, currentY);
		restartButton.loadGraphic("assets/images/restart.png");
		// Scale to consistent size
		restartButton.setGraphicSize(BUTTON_SIZE, BUTTON_SIZE);
		restartButton.updateHitbox();
		// Center horizontally
		restartButton.x = panelX + (UI_PANEL_WIDTH - 40 - BUTTON_SIZE) / 2;
		FlxMouseEvent.add(restartButton, onRestartButtonClick);
		add(restartButton);
		currentY += 60; // Extra space before game info
		
		// === GAME INFO SECTION ===
		// Level display
		levelText = new FlxText(panelX, currentY, UI_PANEL_WIDTH - 40, "Level " + currentLevel, 18);
		levelText.setFormat(null, 18, FlxColor.YELLOW, FlxTextAlign.CENTER);
		levelText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2);
		add(levelText);
		currentY += 40;
		
		// Timer section with clock icon
		timerIcon = new FlxSprite(panelX, currentY);
		timerIcon.loadGraphic("assets/images/clock.png");
		timerIcon.setGraphicSize(30, 30); // Small clock icon
		timerIcon.updateHitbox();
		add(timerIcon);
		
		// Timer text next to clock
		timerText = new FlxText(panelX + 35, currentY + 5, UI_PANEL_WIDTH - 75, formatTime(timeLeft), 16);
		timerText.setFormat(null, 16, FlxColor.WHITE, FlxTextAlign.LEFT);
		timerText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2);
		add(timerText);
		currentY += 45;
		
		// Status text (bottom of screen, only covers game area)
		statusText = new FlxText(0, FlxG.height - 40, GAME_AREA_WIDTH, "", 16);
		statusText.setFormat(null, 16, FlxColor.WHITE, FlxTextAlign.CENTER);
		statusText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2);
		add(statusText);
	}
	
	private function calculateLevelSettings()
	{
		// Level settings: [unique_cards, rows, cols, time_seconds]
		var levelConfigs = [
			[8, 4, 4, 120],   // Level 1: 8 unique cards = 16 total (4x4) - 2:00
			[10, 4, 5, 120],  // Level 2: 10 unique cards = 20 total (4x5) - 2:00
			[15, 5, 6, 150],  // Level 3: 15 unique cards = 30 total (5x6) - 2:30
			[18, 6, 6, 180],  // Level 4: 18 unique cards = 36 total (6x6) - 3:00
			[24, 6, 8, 240],  // Level 5: 24 unique cards = 48 total (6x8) - 4:00
			[32, 8, 8, 300]   // Level 6: 32 unique cards = 64 total (8x8) - 5:00
		];
		
		var levelIndex = Std.int(Math.min(currentLevel - 1, levelConfigs.length - 1));
		var config = levelConfigs[levelIndex];
		
		NUMBER_OF_CARDS = Std.int(config[0]) * 2; // Each unique card has a pair
		CARDS_PER_COL = Std.int(config[1]);
		CARDS_PER_ROW = Std.int(config[2]);
		timeLeft = config[3]; // Set time for this level
	}
	
	private function initializeLevel()
	{
		// Calculate level settings first
		calculateLevelSettings();
		
		isGameActive = true;
		isGamePaused = false;
		canPick = true;
		canResetGame = false;
		matchesFound = 0;
		pickedCards = new Array();
		
		// Update UI
		levelText.text = "Level " + currentLevel;
		timerText.text = formatTime(timeLeft);
		timerText.color = FlxColor.WHITE; // Reset timer color
		
		// Clear existing cards
		forEach(function(sprite) {
			if (Std.isOfType(sprite, Card)) {
				FlxMouseEvent.remove(cast sprite);
				remove(sprite);
			}
		});
		
		// Create and shuffle cards with random animal selection
		cards = new Array();
		var uniqueCards = Std.int(NUMBER_OF_CARDS / 2);
		
		// Select random animals from 1-38
		var availableAnimals = new Array<Int>();
		for (i in 1...39) { // Animals 1-38
			availableAnimals.push(i);
		}
		
		// Shuffle available animals
		for (i in 0...availableAnimals.length) {
			var randomIndex = Math.floor(Math.random() * availableAnimals.length);
			var temp = availableAnimals[i];
			availableAnimals[i] = availableAnimals[randomIndex];
			availableAnimals[randomIndex] = temp;
		}
		
		// Create pairs from selected animals
		for (i in 0...uniqueCards) {
			var animalIndex = availableAnimals[i];
			cards.push(animalIndex); // First card
			cards.push(animalIndex); // Second card (pair)
		}
		
		// Fisher-Yates shuffle
		var i:Int = NUMBER_OF_CARDS;
		var swap:Int, tmp:Int;
		while (i-- > 0) {
			swap = Math.floor(Math.random() * i);
			tmp = cards[i];
			cards[i] = cards[swap];
			cards[swap] = tmp;
		}
		
		// Place cards on screen (only in game area, not in UI panel)
		for (i in 0...NUMBER_OF_CARDS) {
			card = new Card(cards[i]);
			add(card);
			
			// Calculate position using new grid system
			var cardWidth = 100;  // Target card width
			var cardHeight = 141; // Target card height
			var spacing = 10;
			
			// Calculate grid positioning
			var totalGridWidth = cardWidth * CARDS_PER_ROW + spacing * (CARDS_PER_ROW - 1);
			var totalGridHeight = cardHeight * CARDS_PER_COL + spacing * (CARDS_PER_COL - 1);
			
			// Center the grid in the game area
			var startX = (GAME_AREA_WIDTH - totalGridWidth) / 2;
			var startY = (FlxG.height - totalGridHeight) / 2;
			
			// Calculate row and column for this card
			var row = Math.floor(i / CARDS_PER_ROW);
			var col = i % CARDS_PER_ROW;
			
			// Position card in grid (force to exact positions)
			card.x = startX + col * (cardWidth + spacing);
			card.y = startY + row * (cardHeight + spacing);
			
			// Ensure card stays exactly 100x141
			card.setGraphicSize(cardWidth, cardHeight);
			card.updateHitbox();
			
			FlxMouseEvent.add(card, onMouseDown);
		}
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
		
		// Update timer only if game is active, started, and not paused
		if (isGameActive && isGameStarted && !isGamePaused && timeLeft > 0) {
			timeLeft -= elapsed;
			timerText.text = formatTime(timeLeft);
			
			// Change timer color based on time remaining
			if (timeLeft <= 10) {
				// Red and flashing when very low (last 10 seconds)
				timerText.color = Math.floor(timeLeft * 2) % 2 == 0 ? FlxColor.RED : FlxColor.WHITE;
				// Play warning sound at 10 seconds (once)
				if (timeLeft <= 10 && timeLeft > 9.9) {
					Sound.playTimerWarning();
				}
			} else if (timeLeft <= 30) {
				// Red when low (last 30 seconds)
				timerText.color = FlxColor.RED;
			} else if (timeLeft <= 60) {
				// Yellow when getting low (last minute)
				timerText.color = FlxColor.YELLOW;
			} else {
				// White when plenty of time
				timerText.color = FlxColor.WHITE;
			}
			
			// Game over if time runs out
			if (timeLeft <= 0) {
				gameOver();
			}
		}
		
		// Reset game controls (R key)
		if (FlxG.keys.justPressed.R) {
			restartGame();
		}
	}
	
	private function formatTime(seconds:Float):String
	{
		var totalSeconds = Std.int(Math.max(0, Math.floor(seconds)));
		var mins:Int = Std.int(totalSeconds / 60);
		var secs:Int = totalSeconds % 60;
		return mins + ":" + (secs < 10 ? "0" + secs : "" + secs);
	}
	
private function gameOver()
	{
		isGameActive = false;
		isGamePaused = false;
		canPick = false;
		statusText.text = "Time's up! Level " + currentLevel + " failed. Click PLAY to try again.";
		timerText.text = "0:00";
		timerText.color = FlxColor.RED;
		
		// Play game over sound
		Sound.playGameOver();
		
		// Show play button for retry
		playButton.visible = true;
		pauseButton.visible = false;
	}
	
	// Button click handlers
private function onPlayButtonClick(sprite:FlxSprite)
	{
		Sound.playButtonClick();
		playGame();
	}
	
private function onPauseButtonClick(sprite:FlxSprite)
	{
		Sound.playButtonClick();
		pauseGame();
	}
	
private function onRestartButtonClick(sprite:FlxSprite)
	{
		Sound.playButtonClick();
		restartGame();
	}
	
	private function playGame()
	{
		if (!isGameStarted) {
			// Start new game
			isGameStarted = true;
			isGamePaused = false;
			playButton.visible = false;
			pauseButton.visible = true;
			statusText.text = "Level 1 starting... Ready to play!";
			initializeLevel();
			haxe.Timer.delay(function() {
				statusText.text = "";
			}, 2000);
		} else if (isGamePaused) {
			// Resume paused game
			isGamePaused = false;
			playButton.visible = false;
			pauseButton.visible = true;
			statusText.text = "Game resumed!";
			haxe.Timer.delay(function() {
				statusText.text = "";
			}, 1000);
		} else {
			// Game over - restart
			currentLevel = 1;
			isGameStarted = true;
			isGamePaused = false;
			playButton.visible = false;
			pauseButton.visible = true;
			statusText.text = "New game starting...";
			initializeLevel();
			haxe.Timer.delay(function() {
				statusText.text = "";
			}, 2000);
		}
	}
	
	private function pauseGame()
	{
		if (isGameStarted && isGameActive) {
			isGamePaused = true;
			playButton.visible = true;
			pauseButton.visible = false;
			statusText.text = "Game paused. Click PLAY to continue.";
		}
	}
	
	private function restartGame()
	{
		// Restart the current level (don't reset to level 1)
		isGameStarted = true;
		isGamePaused = false;
		playButton.visible = false;
		pauseButton.visible = true;
		statusText.text = "Level " + currentLevel + " restarted!";
		initializeLevel();
		haxe.Timer.delay(function() {
			statusText.text = "";
		}, 2000);
	}
	
	private function nextLevel()
	{
		currentLevel++;
		statusText.text = "Level " + currentLevel + " starting...";
		
		haxe.Timer.delay(function() {
			statusText.text = "";
			initializeLevel();
		}, 2000);
	}

	private function onMouseDown(picked:Card)
	{
		// Only allow picking if game is active, started, and not paused
		if (!isGameActive || !isGameStarted || isGamePaused) return;

		if (canPick)
		{
			if (pickedCards.indexOf(picked) == -1)
			{
				pickedCards.push(picked);
				picked.flip();
			}

			if (pickedCards.length == 2)
			{
				canPick = false;
				
				// Debug: Check what cards were picked
				trace("Card 1 index: " + pickedCards[0].index);
				trace("Card 2 index: " + pickedCards[1].index);
				
					if (pickedCards[0].index == pickedCards[1].index)
					{
						trace("MATCH! Cards match with index " + pickedCards[0].index);
						
						// Play match sound
						Sound.playCardMatch();
						
						// Cards match! - Remove them from interaction
						FlxMouseEvent.remove(pickedCards[0]);
						FlxMouseEvent.remove(pickedCards[1]);
					
					// Keep cards the same size (no scaling effect)
					// Cards remain visible and same size to show the match
					
					canPick = true;
					matchesFound++;
					pickedCards = new Array();
					
					statusText.text = "Match found! (" + matchesFound + "/" + (NUMBER_OF_CARDS/2) + ")";
					haxe.Timer.delay(function() {
						statusText.text = "";
					}, 1000);
					
					// Check if level is complete
					if (matchesFound == NUMBER_OF_CARDS / 2)
					{
						levelComplete();
					}
				}
				else
				{
					trace("NO MATCH. Card 1: " + pickedCards[0].index + ", Card 2: " + pickedCards[1].index);
					
					// Play mismatch sound
					Sound.playCardMismatch();
					
					// Cards do not match - flip back after delay
					statusText.text = "No match. Try again...";
				haxe.Timer.delay(function()
				{
					if (isGameActive && pickedCards != null && pickedCards.length == 2) {
						// Safety check to ensure cards are valid
						if (pickedCards[0] != null && pickedCards[1] != null) {
							pickedCards[0].flipBack();
							pickedCards[1].flipBack();
						}
						pickedCards = new Array();
						canPick = true;
						statusText.text = "";
					}
				}, 1500);
				}
			} // end checking if we picked 2 cards
		}
	}
	
private function levelComplete()
	{
		isGameActive = false;
		statusText.text = "Level " + currentLevel + " completed!";
		
		// Play level complete sound
		Sound.playLevelComplete();
		
		haxe.Timer.delay(function() {
			nextLevel();
		}, 2000);
	}
}
