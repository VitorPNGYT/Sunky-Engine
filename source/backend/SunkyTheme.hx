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
		'Skeleton Edition'
	];

	public static var ids:Array<String> = [
		'sunky',
		'troll',
		'shrek',
		'specialist',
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

	public static function getAccent():FlxColor
	{
		switch (getId())
		{
			case 'troll': return 0xFFF2F2F2;
			case 'shrek': return 0xFF76C442;
			case 'specialist': return 0xFFFF9B35;
			case 'skeleton': return 0xFF62D9D0;
			default: return 0xFF2F65FF;
		}
	}

	public static function getBackgroundTint():FlxColor
	{
		switch (getId())
		{
			case 'troll': return 0xFF555555;
			case 'shrek': return 0xFF315C24;
			case 'specialist': return 0xFF684020;
			case 'skeleton': return 0xFF173D49;
			default: return 0xFF203CFF;
		}
	}

	public static function setTheme(index:Int):Void
	{
		if (index < 0 || index >= ids.length) index = 0;
		FlxG.save.data.sunkyTheme = ids[index];
		FlxG.save.flush();
	}
}
