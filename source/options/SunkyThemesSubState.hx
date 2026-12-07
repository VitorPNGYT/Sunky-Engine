package options;

import backend.SunkyTheme;

class SunkyThemesSubState extends MusicBeatSubstate
{
	var selected:Int = 0;
	var background:FlxSprite;
	var preview:FlxSprite;
	var previewShade:FlxSprite;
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
		preview.antialiasing = ClientPrefs.data.antialiasing;
		add(preview);

		previewShade = new FlxSprite(FlxG.width * 0.2, 145).makeGraphic(Std.int(FlxG.width * 0.6), 230, FlxColor.BLACK);
		previewShade.alpha = 0.48;
		add(previewShade);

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
		var imagePath:String = 'images/sunkyThemes/' + id + '.png';
		var previewWidth:Int = Std.int(FlxG.width * 0.6);
		var previewHeight:Int = 230;

		// Theme artwork is fetched by the build script. Keep a color fallback for local builds
		// where the artwork script has not been run yet.
		if (Paths.fileExists(imagePath, IMAGE))
		{
			preview.loadGraphic(Paths.image('sunkyThemes/' + id));
			preview.setGraphicSize(previewWidth, previewHeight);
			preview.updateHitbox();
			preview.color = FlxColor.WHITE;
		}
		else
		{
			preview.makeGraphic(previewWidth, previewHeight, tint);
		}

		preview.x = FlxG.width * 0.2;
		preview.y = 145;
		preview.alpha = 1;

		previewShade.x = preview.x;
		previewShade.y = preview.y;
		previewShade.makeGraphic(previewWidth, previewHeight, FlxColor.BLACK);
		previewShade.alpha = 0.48;

		titleText.color = accent;
		themeText.text = SunkyTheme.names[selected];
		descriptionText.text = switch (id)
		{
			case 'troll': 'Trollface classico em uma arte liberada para reutilizacao.';
			case 'shrek': 'Pântano verde: a atmosfera da Shrek Edition.';
			case 'specialist': 'Palco, luzes e clima de apresentacao.';
			case 'skeleton': 'Ilustracao de esqueleto em preto e branco.';
			case 'jarvis': 'Placa eletronica para a edicao tecnologica.';
			case 'clip': 'Claquete de cinema para a edicao de clipes.';
			case 'alan': 'Agua e respingos para o meme do 2011X nadando.';
			default: 'Cereal, azul e a energia da Sunky Classic.';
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
