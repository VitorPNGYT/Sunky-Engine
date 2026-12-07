package backend;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.util.FlxColor;

/**
 * Shared theme data for Sunky Engine.
 * Themes affect the title screen and menu backgrounds.
 */
class SunkyTheme
{
	public static var names:Array<String> = [
		'Sunky Classic',
		'Troll Edition',
		'Shrek Edition',
		'Specialist Edition',
		'Clip Edition',
		'Jarvis Edition',
		'Skeleton Edition'
	];

	public static var ids:Array<String> = [
		'sunky',
		'troll',
		'shrek',
		'specialist',
		'clip',
		'jarvis',
		'skeleton'
	];

	public static function getIndex():Int
	{
		if (FlxG.save == null || FlxG.save.data == null) return 0;
		var saved:String = FlxG.save.data.sunkyTheme;
		var index:Int = ids.indexOf(saved);
		return index < 0 ? 0 : index;
	}

	public static function getName():String
	{
		return names[getIndex()];
	}

	public static function getId():String
	{
		return ids[getIndex()];
	}

	public static function getBackgroundImage(index:Int = -1):String
	{
		if (index < 0 || index >= ids.length) index = getIndex();
		return 'sunky/theme_backgrounds';
	}

	public static function getBackgroundFrame(index:Int = -1):Int
	{
		if (index < 0 || index >= ids.length) index = getIndex();
		return index;
	}

	public static function getDescription(index:Int = -1):String
	{
		if (index < 0 || index >= ids.length) index = getIndex();
		return switch (ids[index])
		{
			case 'troll': 'Classic trollface look, black, white and internet nostalgia.';
			case 'shrek': 'Green swamp colors and Shrek meme energy.';
			case 'specialist': 'The specialist has arrived. Tiger-themed colors.';
			case 'clip': 'A chaotic clip-themed look for the menu.';
			case 'jarvis': 'A dramatic reaction-meme theme.';
			case 'skeleton': 'An x-ray skeleton look with cold teal colors.';
			default: 'The original blue Sunky look, with cereal and memes.';
		};
	}

	public static function getAccent(index:Int = -1):FlxColor
	{
		if (index < 0 || index >= ids.length) index = getIndex();
		return switch (ids[index])
		{
			case 'troll': 0xFFF2F2F2;
			case 'shrek': 0xFF8BCF52;
			case 'specialist': 0xFFFFA64D;
			case 'clip': 0xFF55C8FF;
			case 'jarvis': 0xFFE5B9D5;
			case 'skeleton': 0xFF62D9D0;
			default: 0xFF2F65FF;
		};
	}

	public static function getBackgroundTint(index:Int = -1):FlxColor
	{
		if (index < 0 || index >= ids.length) index = getIndex();
		return switch (ids[index])
		{
			case 'troll': 0xFF303038;
			case 'shrek': 0xFF315C24;
			case 'specialist': 0xFF684020;
			case 'clip': 0xFF123A55;
			case 'jarvis': 0xFF35253D;
			case 'skeleton': 0xFF173D49;
			default: 0xFF203CFF;
		};
	}

	public static function applyBackground(sprite:FlxSprite):Void
	{
		sprite.loadGraphic(Paths.image(getBackgroundImage()), true, 192, 108);
		sprite.animation.frameIndex = getBackgroundFrame();
		sprite.antialiasing = ClientPrefs.data.antialiasing;
		sprite.setGraphicSize(FlxG.width, FlxG.height);
		sprite.updateHitbox();
		sprite.color = FlxColor.WHITE;
		sprite.scrollFactor.set();
		sprite.screenCenter();
	}

	public static function setTheme(index:Int):Void
	{
		if (index < 0 || index >= ids.length) index = 0;
		if (FlxG.save == null || FlxG.save.data == null) return;
		FlxG.save.data.sunkyTheme = ids[index];
		FlxG.save.flush();
	}
}
