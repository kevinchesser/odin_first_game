package game

import rl "vendor:raylib"

main :: proc() {
	rl.InitWindow(1920, 1080, "First Odin Game")
	player_position: rl.Vector2 = {640, 320}
	player_velocity: rl.Vector2
	player_grounded: bool

	for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		rl.ClearBackground(rl.BLACK)

		if rl.IsKeyDown(.A) {
			player_velocity.x = -400
		} else if rl.IsKeyDown(.D) {
			player_velocity.x = 400
		} else {
			player_velocity.x = 0
		}

		player_velocity.y += 2000 * rl.GetFrameTime()
		if player_grounded && rl.IsKeyPressed(.SPACE) {
			player_velocity.y = -600
			player_grounded = false
		}

		player_position += player_velocity * rl.GetFrameTime()
		if player_position.y > f32(rl.GetScreenHeight()) - 64 {
			player_position.y = f32(rl.GetScreenHeight()) - 64
			player_grounded = true
		}

		rl.DrawRectangleV(player_position, {64, 64}, rl.BLUE)
		rl.EndDrawing()
	}

	rl.CloseWindow()
}

