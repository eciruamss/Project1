package;

import flixel.FlxG;

/**
 * Centralized sound management class
 * Handles all audio for the memory card game
 */
class Sound
{
	// Sound file paths
	private static var cardFlipPath:String = "";
	private static var cardMatchPath:String = "";
	private static var cardMismatchPath:String = "";
	private static var buttonClickPath:String = "";
	private static var levelCompletePath:String = "";
	private static var gameOverPath:String = "";
	private static var timerWarningPath:String = "";
	private static var backgroundMusicPath:String = "";
	
	// Volume settings (0.0 to 1.0)
	private static var sfxVolume:Float = 0.7;
	private static var musicVolume:Float = 0.5;
	
	// Music playing flag
	private static var musicPlaying:Bool = false;
	
	/**
	 * Initialize all sounds - call this once at game start
	 */
	public static function init():Void
	{
		trace("Initializing sound system...");
		
		// Try to find sound files in both .ogg and .wav formats
		cardFlipPath = findSoundFile("cardFlip");
		cardMatchPath = findSoundFile("cardMatch");
		cardMismatchPath = findSoundFile("cardMismatch");
		buttonClickPath = findSoundFile("buttonClick");
		levelCompletePath = findSoundFile("levelComplete");
		gameOverPath = findSoundFile("gameOver");
		timerWarningPath = findSoundFile("timerWarning");
		backgroundMusicPath = findSoundFile("backgroundMusic");
		
		trace("Sound system initialized!");
	}
	
	/**
	 * Helper function to find a sound file (checks .ogg and .wav)
	 */
	private static function findSoundFile(name:String):String
	{
		// For now, just return the path - FlxG.sound.play will handle missing files gracefully
		// We'll prefer .ogg format
		var oggPath = "assets/sounds/" + name + ".ogg";
		trace("Sound path configured: " + oggPath);
		return oggPath;
	}
	
	// ===== SOUND PLAYBACK METHODS =====
	
	/**
	 * Play card flip sound
	 */
	public static function playCardFlip():Void
	{
		if (cardFlipPath != "") {
			try {
				FlxG.sound.play(cardFlipPath, sfxVolume);
			} catch (e:Dynamic) {
				// Sound file doesn't exist, ignore
			}
		}
	}
	
	/**
	 * Play card match sound (successful pair)
	 */
	public static function playCardMatch():Void
	{
		if (cardMatchPath != "") {
			try {
				FlxG.sound.play(cardMatchPath, sfxVolume);
			} catch (e:Dynamic) {
				// Sound file doesn't exist, ignore
			}
		}
	}
	
	/**
	 * Play card mismatch sound (wrong pair)
	 */
	public static function playCardMismatch():Void
	{
		if (cardMismatchPath != "") {
			try {
				FlxG.sound.play(cardMismatchPath, sfxVolume);
			} catch (e:Dynamic) {
				// Sound file doesn't exist, ignore
			}
		}
	}
	
	/**
	 * Play button click sound
	 */
	public static function playButtonClick():Void
	{
		if (buttonClickPath != "") {
			try {
				FlxG.sound.play(buttonClickPath, sfxVolume);
			} catch (e:Dynamic) {
				// Sound file doesn't exist, ignore
			}
		}
	}
	
	/**
	 * Play level complete sound
	 */
	public static function playLevelComplete():Void
	{
		if (levelCompletePath != "") {
			try {
				FlxG.sound.play(levelCompletePath, sfxVolume);
			} catch (e:Dynamic) {
				// Sound file doesn't exist, ignore
			}
		}
	}
	
	/**
	 * Play game over sound
	 */
	public static function playGameOver():Void
	{
		if (gameOverPath != "") {
			try {
				FlxG.sound.play(gameOverPath, sfxVolume);
			} catch (e:Dynamic) {
				// Sound file doesn't exist, ignore
			}
		}
	}
	
	/**
	 * Play timer warning sound
	 */
	public static function playTimerWarning():Void
	{
		if (timerWarningPath != "") {
			try {
				FlxG.sound.play(timerWarningPath, sfxVolume * 0.8);
			} catch (e:Dynamic) {
				// Sound file doesn't exist, ignore
			}
		}
	}
	
	/**
	 * Start background music
	 */
	public static function playBackgroundMusic():Void
	{
		if (backgroundMusicPath != "" && !musicPlaying)
		{
			try {
				FlxG.sound.playMusic(backgroundMusicPath, musicVolume, true);
				musicPlaying = true;
				trace("Background music started");
			} catch (e:Dynamic) {
				// Music file doesn't exist, ignore
			}
		}
	}
	
	/**
	 * Stop background music
	 */
	public static function stopBackgroundMusic():Void
	{
		if (musicPlaying)
		{
			FlxG.sound.music.stop();
			musicPlaying = false;
			trace("Background music stopped");
		}
	}
	
	/**
	 * Pause background music
	 */
	public static function pauseBackgroundMusic():Void
	{
		if (musicPlaying && FlxG.sound.music != null)
		{
			FlxG.sound.music.pause();
		}
	}
	
	/**
	 * Resume background music
	 */
	public static function resumeBackgroundMusic():Void
	{
		if (musicPlaying && FlxG.sound.music != null)
		{
			FlxG.sound.music.resume();
		}
	}
	
	// ===== VOLUME CONTROL =====
	
	/**
	 * Set sound effects volume
	 */
	public static function setSFXVolume(volume:Float):Void
	{
		sfxVolume = volume;
		FlxG.sound.volume = volume;
	}
	
	/**
	 * Set music volume
	 */
	public static function setMusicVolume(volume:Float):Void
	{
		musicVolume = volume;
		if (FlxG.sound.music != null)
		{
			FlxG.sound.music.volume = musicVolume;
		}
	}
	
	/**
	 * Mute all sounds
	 */
	public static function muteAll():Void
	{
		FlxG.sound.muted = true;
	}
	
	/**
	 * Unmute all sounds
	 */
	public static function unmuteAll():Void
	{
		FlxG.sound.muted = false;
	}
}
