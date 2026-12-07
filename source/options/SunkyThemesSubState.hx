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

		preview = new FlxSprite(FlxG.width * 0.2, 145).makeGraphic(Std.int(FlxG.width * 0.6), 230, SunkyTheme.getBackgroundTint());
		preview.alpha = 0.95;
		add(preview);

		titleText = new FlxText(0, 190, FlxG.width, 'SUNKY ENGINE', 34);
		titleText.setFormat(Paths.font('vcr.ttf'), 34, SunkyTheme.getAccent(), CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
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
		var id:String = SunkyTheme.ids[selected];
		var accent:FlxColor = SunkyTheme.getAccentForId(id);
		var tint:FlxColor = SunkyTheme.getBackgroundTintForId(id);
		var imagePath:String = SunkyTheme.getImagePathForId(id);
		if (imagePath != '')
		{
			preview.loadGraphic(Paths.image(imagePath));
			preview.setGraphicSize(Std.int(FlxG.width * 0.6), 230);
			preview.updateHitbox();
			preview.setPosition(FlxG.width * 0.2, 145);
		}
		else
		{
			preview.makeGraphic(Std.int(FlxG.width * 0.6), 230, tint);
		}
		titleText.color = accent;
		themeText.text = SunkyTheme.names[selected];
		descriptionText.text = switch (id)
		{
			case 'troll': 'Preto, branco e referencias aos memes classicos.';
			case 'shrek': 'Verde e marrom com clima de pântano.';
			case 'specialist': 'Tons quentes para o especialista da engine.';
			case 'skeleton': 'Visual escuro com detalhes azul-esverdeados.';
			case 'jarvis': 'Azul tecnológico, interface fria e detalhes luminosos.';
			case 'clip': 'Rosa e vinho para a edição de clipes.';
			case 'alan': 'Azul de piscina para o meme EU SEI NADAR, ALAN!';
			default: 'Azul, preto e branco. A identidade principal da Sunky Engine.';
		};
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
