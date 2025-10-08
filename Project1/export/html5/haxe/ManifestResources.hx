package;

import haxe.io.Bytes;
import haxe.io.Path;
import lime.utils.AssetBundle;
import lime.utils.AssetLibrary;
import lime.utils.AssetManifest;
import lime.utils.Assets;

#if sys
import sys.FileSystem;
#end

#if disable_preloader_assets
@:dox(hide) class ManifestResources {
	public static var preloadLibraries:Array<Dynamic>;
	public static var preloadLibraryNames:Array<String>;
	public static var rootPath:String;

	public static function init (config:Dynamic):Void {
		preloadLibraries = new Array ();
		preloadLibraryNames = new Array ();
	}
}
#else
@:access(lime.utils.Assets)


@:keep @:dox(hide) class ManifestResources {


	public static var preloadLibraries:Array<AssetLibrary>;
	public static var preloadLibraryNames:Array<String>;
	public static var rootPath:String;


	public static function init (config:Dynamic):Void {

		preloadLibraries = new Array ();
		preloadLibraryNames = new Array ();

		rootPath = null;

		if (config != null && Reflect.hasField (config, "rootPath")) {

			rootPath = Reflect.field (config, "rootPath");

			if(!StringTools.endsWith (rootPath, "/")) {

				rootPath += "/";

			}

		}

		if (rootPath == null) {

			#if (ios || tvos || webassembly)
			rootPath = "assets/";
			#elseif android
			rootPath = "";
			#elseif (console || sys)
			rootPath = lime.system.System.applicationDirectory;
			#else
			rootPath = "./";
			#end

		}

		#if (openfl && !flash && !display)
		openfl.text.Font.registerFont (__ASSET__OPENFL__flixel_fonts_nokiafc22_ttf);
		openfl.text.Font.registerFont (__ASSET__OPENFL__flixel_fonts_monsterrat_ttf);
		
		#end

		var data, manifest, library, bundle;

		data = '{"name":null,"assets":"aoy4:pathy14:assets%2F1.pngy4:sizei309286y4:typey5:IMAGEy2:idR1y7:preloadtgoR0y14:assets%2F2.pngR2i371875R3R4R5R7R6tgoR0y14:assets%2F3.pngR2i337013R3R4R5R8R6tgoR0y14:assets%2F4.pngR2i95514R3R4R5R9R6tgoR0y29:assets%2Fanimal%20%281%29.pngR2i311823R3R4R5R10R6tgoR0y30:assets%2Fanimal%20%2810%29.pngR2i222432R3R4R5R11R6tgoR0y30:assets%2Fanimal%20%2811%29.pngR2i238223R3R4R5R12R6tgoR0y30:assets%2Fanimal%20%2812%29.pngR2i219414R3R4R5R13R6tgoR0y30:assets%2Fanimal%20%2813%29.pngR2i316756R3R4R5R14R6tgoR0y30:assets%2Fanimal%20%2814%29.pngR2i298946R3R4R5R15R6tgoR0y30:assets%2Fanimal%20%2815%29.pngR2i230325R3R4R5R16R6tgoR0y30:assets%2Fanimal%20%2816%29.pngR2i136344R3R4R5R17R6tgoR0y30:assets%2Fanimal%20%2817%29.pngR2i320128R3R4R5R18R6tgoR0y30:assets%2Fanimal%20%2818%29.pngR2i225194R3R4R5R19R6tgoR0y30:assets%2Fanimal%20%2819%29.pngR2i263790R3R4R5R20R6tgoR0y29:assets%2Fanimal%20%282%29.pngR2i282582R3R4R5R21R6tgoR0y30:assets%2Fanimal%20%2820%29.pngR2i354439R3R4R5R22R6tgoR0y30:assets%2Fanimal%20%2821%29.pngR2i290754R3R4R5R23R6tgoR0y30:assets%2Fanimal%20%2822%29.pngR2i131855R3R4R5R24R6tgoR0y30:assets%2Fanimal%20%2823%29.pngR2i232503R3R4R5R25R6tgoR0y30:assets%2Fanimal%20%2824%29.pngR2i350336R3R4R5R26R6tgoR0y30:assets%2Fanimal%20%2825%29.pngR2i206232R3R4R5R27R6tgoR0y30:assets%2Fanimal%20%2826%29.pngR2i334585R3R4R5R28R6tgoR0y30:assets%2Fanimal%20%2827%29.pngR2i143896R3R4R5R29R6tgoR0y30:assets%2Fanimal%20%2828%29.pngR2i258780R3R4R5R30R6tgoR0y30:assets%2Fanimal%20%2829%29.pngR2i206434R3R4R5R31R6tgoR0y29:assets%2Fanimal%20%283%29.pngR2i151713R3R4R5R32R6tgoR0y30:assets%2Fanimal%20%2830%29.pngR2i323564R3R4R5R33R6tgoR0y30:assets%2Fanimal%20%2831%29.pngR2i359665R3R4R5R34R6tgoR0y30:assets%2Fanimal%20%2832%29.pngR2i270924R3R4R5R35R6tgoR0y30:assets%2Fanimal%20%2833%29.pngR2i294977R3R4R5R36R6tgoR0y30:assets%2Fanimal%20%2834%29.pngR2i148232R3R4R5R37R6tgoR0y30:assets%2Fanimal%20%2835%29.pngR2i212890R3R4R5R38R6tgoR0y30:assets%2Fanimal%20%2836%29.pngR2i392596R3R4R5R39R6tgoR0y30:assets%2Fanimal%20%2837%29.pngR2i147906R3R4R5R40R6tgoR0y30:assets%2Fanimal%20%2838%29.pngR2i378419R3R4R5R41R6tgoR0y29:assets%2Fanimal%20%284%29.pngR2i331613R3R4R5R42R6tgoR0y29:assets%2Fanimal%20%285%29.pngR2i166000R3R4R5R43R6tgoR0y29:assets%2Fanimal%20%286%29.pngR2i310167R3R4R5R44R6tgoR0y29:assets%2Fanimal%20%287%29.pngR2i245354R3R4R5R45R6tgoR0y29:assets%2Fanimal%20%288%29.pngR2i423224R3R4R5R46R6tgoR0y29:assets%2Fanimal%20%289%29.pngR2i227923R3R4R5R47R6tgoR0y25:assets%2Fanimal_cards.pngR2i1172947R3R4R5R48R6tgoR0y23:assets%2Fbackground.jpgR2i111538R3R4R5R49R6tgoR0y18:assets%2Fcards.pngR2i2952R3R4R5R50R6tgoR0y18:assets%2Fclock.pngR2i95830R3R4R5R51R6tgoR2i8220R3y5:MUSICR5y26:flixel%2Fsounds%2Fbeep.mp3y9:pathGroupaR53y26:flixel%2Fsounds%2Fbeep.ogghR6tgoR2i39706R3R52R5y28:flixel%2Fsounds%2Fflixel.mp3R54aR56y28:flixel%2Fsounds%2Fflixel.ogghR6tgoR2i6840R3y5:SOUNDR5R55R54aR53R55hgoR2i33629R3R58R5R57R54aR56R57hgoR2i15744R3y4:FONTy9:classNamey35:__ASSET__flixel_fonts_nokiafc22_ttfR5y30:flixel%2Ffonts%2Fnokiafc22.ttfR6tgoR2i29724R3R59R60y36:__ASSET__flixel_fonts_monsterrat_ttfR5y31:flixel%2Ffonts%2Fmonsterrat.ttfR6tgoR0y33:flixel%2Fimages%2Fui%2Fbutton.pngR2i222R3R4R5R65R6tgoR0y36:flixel%2Fimages%2Flogo%2Fdefault.pngR2i484R3R4R5R66R6tgoR0y42:flixel%2Fimages%2Ftransitions%2Fcircle.pngR2i299R3R4R5R67R6tgoR0y53:flixel%2Fimages%2Ftransitions%2Fdiagonal_gradient.pngR2i730R3R4R5R68R6tgoR0y43:flixel%2Fimages%2Ftransitions%2Fdiamond.pngR2i236R3R4R5R69R6tgoR0y42:flixel%2Fimages%2Ftransitions%2Fsquare.pngR2i209R3R4R5R70R6tgh","rootPath":null,"version":2,"libraryArgs":[],"libraryType":null}';
		manifest = AssetManifest.parse (data, rootPath);
		library = AssetLibrary.fromManifest (manifest);
		Assets.registerLibrary ("default", library);
		

		library = Assets.getLibrary ("default");
		if (library != null) preloadLibraries.push (library);
		else preloadLibraryNames.push ("default");
		

	}


}

#if !display
#if flash

@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_1_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_2_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_3_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_4_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__1__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__10__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__11__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__12__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__13__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__14__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__15__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__16__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__17__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__18__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__19__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__2__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__20__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__21__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__22__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__23__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__24__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__25__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__26__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__27__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__28__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__29__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__3__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__30__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__31__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__32__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__33__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__34__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__35__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__36__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__37__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__38__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__4__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__5__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__6__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__7__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__8__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal__9__png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_animal_cards_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_background_jpg extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_cards_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_clock_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_sounds_beep_mp3 extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_sounds_flixel_mp3 extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_sounds_beep_ogg extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_sounds_flixel_ogg extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_fonts_nokiafc22_ttf extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_fonts_monsterrat_ttf extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_ui_button_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_logo_default_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_circle_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_diagonal_gradient_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_diamond_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_square_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__manifest_default_json extends null { }


#elseif (desktop || cpp)

@:keep @:image("assets/1.png") @:noCompletion #if display private #end class __ASSET__assets_1_png extends lime.graphics.Image {}
@:keep @:image("assets/2.png") @:noCompletion #if display private #end class __ASSET__assets_2_png extends lime.graphics.Image {}
@:keep @:image("assets/3.png") @:noCompletion #if display private #end class __ASSET__assets_3_png extends lime.graphics.Image {}
@:keep @:image("assets/4.png") @:noCompletion #if display private #end class __ASSET__assets_4_png extends lime.graphics.Image {}
@:keep @:image("assets/animal (1).png") @:noCompletion #if display private #end class __ASSET__assets_animal__1__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (10).png") @:noCompletion #if display private #end class __ASSET__assets_animal__10__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (11).png") @:noCompletion #if display private #end class __ASSET__assets_animal__11__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (12).png") @:noCompletion #if display private #end class __ASSET__assets_animal__12__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (13).png") @:noCompletion #if display private #end class __ASSET__assets_animal__13__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (14).png") @:noCompletion #if display private #end class __ASSET__assets_animal__14__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (15).png") @:noCompletion #if display private #end class __ASSET__assets_animal__15__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (16).png") @:noCompletion #if display private #end class __ASSET__assets_animal__16__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (17).png") @:noCompletion #if display private #end class __ASSET__assets_animal__17__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (18).png") @:noCompletion #if display private #end class __ASSET__assets_animal__18__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (19).png") @:noCompletion #if display private #end class __ASSET__assets_animal__19__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (2).png") @:noCompletion #if display private #end class __ASSET__assets_animal__2__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (20).png") @:noCompletion #if display private #end class __ASSET__assets_animal__20__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (21).png") @:noCompletion #if display private #end class __ASSET__assets_animal__21__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (22).png") @:noCompletion #if display private #end class __ASSET__assets_animal__22__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (23).png") @:noCompletion #if display private #end class __ASSET__assets_animal__23__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (24).png") @:noCompletion #if display private #end class __ASSET__assets_animal__24__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (25).png") @:noCompletion #if display private #end class __ASSET__assets_animal__25__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (26).png") @:noCompletion #if display private #end class __ASSET__assets_animal__26__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (27).png") @:noCompletion #if display private #end class __ASSET__assets_animal__27__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (28).png") @:noCompletion #if display private #end class __ASSET__assets_animal__28__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (29).png") @:noCompletion #if display private #end class __ASSET__assets_animal__29__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (3).png") @:noCompletion #if display private #end class __ASSET__assets_animal__3__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (30).png") @:noCompletion #if display private #end class __ASSET__assets_animal__30__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (31).png") @:noCompletion #if display private #end class __ASSET__assets_animal__31__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (32).png") @:noCompletion #if display private #end class __ASSET__assets_animal__32__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (33).png") @:noCompletion #if display private #end class __ASSET__assets_animal__33__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (34).png") @:noCompletion #if display private #end class __ASSET__assets_animal__34__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (35).png") @:noCompletion #if display private #end class __ASSET__assets_animal__35__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (36).png") @:noCompletion #if display private #end class __ASSET__assets_animal__36__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (37).png") @:noCompletion #if display private #end class __ASSET__assets_animal__37__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (38).png") @:noCompletion #if display private #end class __ASSET__assets_animal__38__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (4).png") @:noCompletion #if display private #end class __ASSET__assets_animal__4__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (5).png") @:noCompletion #if display private #end class __ASSET__assets_animal__5__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (6).png") @:noCompletion #if display private #end class __ASSET__assets_animal__6__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (7).png") @:noCompletion #if display private #end class __ASSET__assets_animal__7__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (8).png") @:noCompletion #if display private #end class __ASSET__assets_animal__8__png extends lime.graphics.Image {}
@:keep @:image("assets/animal (9).png") @:noCompletion #if display private #end class __ASSET__assets_animal__9__png extends lime.graphics.Image {}
@:keep @:image("assets/animal_cards.png") @:noCompletion #if display private #end class __ASSET__assets_animal_cards_png extends lime.graphics.Image {}
@:keep @:image("assets/background.jpg") @:noCompletion #if display private #end class __ASSET__assets_background_jpg extends lime.graphics.Image {}
@:keep @:image("assets/cards.png") @:noCompletion #if display private #end class __ASSET__assets_cards_png extends lime.graphics.Image {}
@:keep @:image("assets/clock.png") @:noCompletion #if display private #end class __ASSET__assets_clock_png extends lime.graphics.Image {}
@:keep @:file("C:/HaxeToolkit/haxe/lib/flixel/6,1,0/assets/sounds/beep.mp3") @:noCompletion #if display private #end class __ASSET__flixel_sounds_beep_mp3 extends haxe.io.Bytes {}
@:keep @:file("C:/HaxeToolkit/haxe/lib/flixel/6,1,0/assets/sounds/flixel.mp3") @:noCompletion #if display private #end class __ASSET__flixel_sounds_flixel_mp3 extends haxe.io.Bytes {}
@:keep @:file("C:/HaxeToolkit/haxe/lib/flixel/6,1,0/assets/sounds/beep.ogg") @:noCompletion #if display private #end class __ASSET__flixel_sounds_beep_ogg extends haxe.io.Bytes {}
@:keep @:file("C:/HaxeToolkit/haxe/lib/flixel/6,1,0/assets/sounds/flixel.ogg") @:noCompletion #if display private #end class __ASSET__flixel_sounds_flixel_ogg extends haxe.io.Bytes {}
@:keep @:font("export/html5/obj/webfont/nokiafc22.ttf") @:noCompletion #if display private #end class __ASSET__flixel_fonts_nokiafc22_ttf extends lime.text.Font {}
@:keep @:font("export/html5/obj/webfont/monsterrat.ttf") @:noCompletion #if display private #end class __ASSET__flixel_fonts_monsterrat_ttf extends lime.text.Font {}
@:keep @:image("C:/HaxeToolkit/haxe/lib/flixel/6,1,0/assets/images/ui/button.png") @:noCompletion #if display private #end class __ASSET__flixel_images_ui_button_png extends lime.graphics.Image {}
@:keep @:image("C:/HaxeToolkit/haxe/lib/flixel/6,1,0/assets/images/logo/default.png") @:noCompletion #if display private #end class __ASSET__flixel_images_logo_default_png extends lime.graphics.Image {}
@:keep @:image("C:/HaxeToolkit/haxe/lib/flixel-addons/3,3,2/assets/images/transitions/circle.png") @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_circle_png extends lime.graphics.Image {}
@:keep @:image("C:/HaxeToolkit/haxe/lib/flixel-addons/3,3,2/assets/images/transitions/diagonal_gradient.png") @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_diagonal_gradient_png extends lime.graphics.Image {}
@:keep @:image("C:/HaxeToolkit/haxe/lib/flixel-addons/3,3,2/assets/images/transitions/diamond.png") @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_diamond_png extends lime.graphics.Image {}
@:keep @:image("C:/HaxeToolkit/haxe/lib/flixel-addons/3,3,2/assets/images/transitions/square.png") @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_square_png extends lime.graphics.Image {}
@:keep @:file("") @:noCompletion #if display private #end class __ASSET__manifest_default_json extends haxe.io.Bytes {}



#else

@:keep @:expose('__ASSET__flixel_fonts_nokiafc22_ttf') @:noCompletion #if display private #end class __ASSET__flixel_fonts_nokiafc22_ttf extends lime.text.Font { public function new () { #if !html5 __fontPath = "flixel/fonts/nokiafc22"; #else ascender = 2048; descender = -512; height = 2816; numGlyphs = 172; underlinePosition = -640; underlineThickness = 256; unitsPerEM = 2048; #end name = "Nokia Cellphone FC Small"; super (); }}
@:keep @:expose('__ASSET__flixel_fonts_monsterrat_ttf') @:noCompletion #if display private #end class __ASSET__flixel_fonts_monsterrat_ttf extends lime.text.Font { public function new () { #if !html5 __fontPath = "flixel/fonts/monsterrat"; #else ascender = 968; descender = -251; height = 1219; numGlyphs = 263; underlinePosition = -150; underlineThickness = 50; unitsPerEM = 1000; #end name = "Monsterrat"; super (); }}


#end

#if (openfl && !flash)

#if html5
@:keep @:expose('__ASSET__OPENFL__flixel_fonts_nokiafc22_ttf') @:noCompletion #if display private #end class __ASSET__OPENFL__flixel_fonts_nokiafc22_ttf extends openfl.text.Font { public function new () { __fromLimeFont (new __ASSET__flixel_fonts_nokiafc22_ttf ()); super (); }}
@:keep @:expose('__ASSET__OPENFL__flixel_fonts_monsterrat_ttf') @:noCompletion #if display private #end class __ASSET__OPENFL__flixel_fonts_monsterrat_ttf extends openfl.text.Font { public function new () { __fromLimeFont (new __ASSET__flixel_fonts_monsterrat_ttf ()); super (); }}

#else
@:keep @:expose('__ASSET__OPENFL__flixel_fonts_nokiafc22_ttf') @:noCompletion #if display private #end class __ASSET__OPENFL__flixel_fonts_nokiafc22_ttf extends openfl.text.Font { public function new () { __fromLimeFont (new __ASSET__flixel_fonts_nokiafc22_ttf ()); super (); }}
@:keep @:expose('__ASSET__OPENFL__flixel_fonts_monsterrat_ttf') @:noCompletion #if display private #end class __ASSET__OPENFL__flixel_fonts_monsterrat_ttf extends openfl.text.Font { public function new () { __fromLimeFont (new __ASSET__flixel_fonts_monsterrat_ttf ()); super (); }}

#end

#end
#end

#end