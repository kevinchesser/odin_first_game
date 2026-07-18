package game

import rl "vendor:raylib"

main :: proc() {
	rl.InitWindow(1280, 720, "First Odin Game")

	for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		rl.ClearBackground(rl.BLACK)
		rl.EndDrawing()
	}

	rl.CloseWindow()
}

