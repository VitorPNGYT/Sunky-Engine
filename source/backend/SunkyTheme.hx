package backend;

/**
 * Central visual palette for Sunky Engine menus.
 * The selected theme is stored in the existing Flixel save.
 */
class SunkyTheme
{
	public static var names:Array<String> = [
		'Sunky Classic',
		'Troll Edition',
		'Shrek Edition',
		'Specialist Edition',
		'Jarvis Edition',
		'Clipa Edition',
		'Alan Edition'
	];

	public static var ids:Array<String> = [
		'sunky', 'troll', 'shrek', 'specialist',
		'jarvis', 'clipa', 'alan'
	];

	public static function getIndex():Int
	{
		if (FlxG.save == null || FlxG.save.data == null) return 0;
		var saved:Dynamic = FlxG.save.data.sunkyTheme;
		if (saved == null) return 0;
		var savedId:String = Std.string(saved);
		// Migrate the former Clip theme ID to the finalized Clipa Edition.
		if (savedId == 'clip') savedId = 'clipa';
		var index:Int = ids.indexOf(savedId);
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

	public static function getAccentForId(id:String):FlxColor
	{
		return switch (id)
		{
			case 'troll': 0xFFF2F2F2;
			case 'shrek': 0xFF76C442;
			case 'specialist': 0xFFFF9B35;
			case 'jarvis': 0xFF37C9FF;
			case 'clipa': 0xFFFF4C91;
			case 'alan': 0xFF55D6FF;
			default: 0xFF2F8CFF;
		};
	}

	public static function getBackgroundTintForId(id:String):FlxColor
	{
		return switch (id)
		{
			case 'troll': 0xFF555555;
			case 'shrek': 0xFF315C24;
			case 'specialist': 0xFF684020;
			case 'jarvis': 0xFF102C48;
			case 'clipa': 0xFF51223D;
			case 'alan': 0xFF123D5B;
			default: 0xFF203CFF;
		};
	}

	public static function getImagePathForId(id:String):String
	{
		return switch (id)
		{
			case 'sunky': 'sunkyClassicBG';
			case 'troll': 'troll';
			case 'shrek': 'shrek';
			case 'jarvis': 'jarvis';
			default: '';
		};
	}

	public static function getImagePath():String
	{
		return getImagePathForId(getId());
	}

	public static function getAccent():FlxColor
	{
		return getAccentForId(getId());
	}

	public static function getBackgroundTint():FlxColor
	{
		return getBackgroundTintForId(getId());
	}

	public static function setTheme(index:Int):Void
	{
		if (index < 0 || index >= ids.length) index = 0;
		if (FlxG.save == null) return;
		if (FlxG.save.data == null) FlxG.save.bind('funkin', CoolUtil.getSavePath());
		FlxG.save.data.sunkyTheme = ids[index];
		FlxG.save.flush();
	}
}
