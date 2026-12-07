package options;

import backend.SunkyTheme;

class SunkyThemesSubState extends MusicBeatSubstate
{
	var selected:Int = 0;
	var background:FlxSprite;
	var preview:FlxSprite;
	var titleText:FlxText;
	var themeText:FlxText;
	var descriptionText:FlxText;
	var leftText:FlxText;
	var rightText:FlxText;

	public function new()
	{
		super();
		selected = SunkyTheme.getIndex();

		background = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF101426);
		add(background);

		var heading = new FlxText(0, 34, FlxG.width, 'THEME SELECTOR', 32);
		heading.setFormat(Paths.font('vcr.ttf'), 32, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(heading);

		preview = new FlxSprite();
		add(preview);

		titleText = new FlxText(0, 190, FlxG.width, 'SUNKY ENGINE', 34);
		titleText.setFormat(Paths.font('vcr.ttf'), 34, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(titleText);

		themeText = new FlxText(0, 270, FlxG.width, '', 28);
		themeText.setFormat(Paths.font('vcr.ttf'), 28, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(themeText);

		descriptionText = new FlxText(FlxG.width * 0.12, 405, FlxG.width * 0.76, '', 18);
		descriptionText.setFormat(Paths.font('vcr.ttf'), 18, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(descriptionText);

		leftText = new FlxText(55, 260, 100, '<', 48);
		leftText.setFormat(Paths.font('vcr.ttf'), 48, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(leftText);

		rightText = new FlxText(FlxG.width - 155, 260, 100, '>', 48);
		rightText.setFormat(Paths.font('vcr.ttf'), 48, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(rightText);

		var footer = new FlxText(0, FlxG.height - 78, FlxG.width, 'LEFT / RIGHT: CHANGE     ENTER: APPLY     ESC: BACK', 16);
		footer.setFormat(Paths.font('vcr.ttf'), 16, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(footer);

		#if mobile
		addVirtualPad('LEFT_RIGHT', 'A_B');
		#end

		refreshPreview();
	}

	function refreshPreview():Void
	{
		preview.loadGraphic(Paths.image(SunkyTheme.getBackgroundImage(selected)), true, 192, 108);
		preview.animation.frameIndex = SunkyTheme.getBackgroundFrame(selected);
		preview.setGraphicSize(Std.int(FlxG.width * 0.62), 230);
		preview.updateHitbox();
		preview.x = (FlxG.width - preview.width) / 2;
		preview.y = 145;
		preview.color = FlxColor.WHITE;
		preview.alpha = 0.88;

		titleText.color = SunkyTheme.getAccent(selected);
		themeText.text = SunkyTheme.names[selected];
		descriptionText.text = SunkyTheme.getDescription(selected);
	}

	function changeTheme(change:Int):Void
	{
		selected += change;
		if (selected < 0) selected = SunkyTheme.names.length - 1;
		if (selected >= SunkyTheme.names.length) selected = 0;
		refreshPreview();
		FlxG.sound.play(Paths.sound('scrollMenu'));
	}

	override public function update(elapsed:Float):Void
	{
		if (controls.UI_LEFT_P #if mobile || virtualPad.getButton('buttonLeft').justPressed #end)
			changeTheme(-1);
		if (controls.UI_RIGHT_P #if mobile || virtualPad.getButton('buttonRight').justPressed #end)
			changeTheme(1);

		if (controls.ACCEPT #if mobile || virtualPad.getButton('buttonA').justPressed #end)
		{
			SunkyTheme.setTheme(selected);
			FlxG.sound.play(Paths.sound('confirmMenu'));
			close();
			return;
		}
		if (controls.BACK #if mobile || virtualPad.getButton('buttonB').justPressed #end)
		{
			FlxG.sound.play(Paths.sound('cancelMenu'));
			close();
			return;
		}
		super.update(elapsed);
	}
}
