extends Control

var player_name: String = "Player 1"
var click_count: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$WelcomeLabel.text = "Welcome, " + player_name + "!"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_button_pressed() -> void:
	$Background.color = Color.DARK_GRAY
	click_count = click_count + 1

	if click_count < 3:
		$TitleLabel.text = "Loading"
		print("Attempt " + str(click_count) + ": Game is booting up")
	else:
		$TitleLabel.text = "Game Started!"
		$WelcomeLabel.text = "Enjoy your adventure, " + player_name + "!"
		print("Success! Game scene loaded")
