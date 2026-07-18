package game

import rl "vendor:raylib"

main :: proc() {
	rl.InitWindow(1920, 1080, "First Odin Game")
	player_position: rl.Vector2 = {640, 320}
	player_velocity: rl.Vector2
	player_grounded: bool
	player_flip: bool
	player_run_texture: rl.Texture2D = rl.LoadTexture("cat_run.png")
	player_run_num_frames: int = 4
	player_run_frame_timer: f32
	player_run_current_frame: int
	player_run_frame_length: f32 = 0.1

	for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		rl.ClearBackground(rl.BLACK)

		if rl.IsKeyDown(.A) {
			player_velocity.x = -400
			player_flip = true
		} else if rl.IsKeyDown(.D) {
			player_velocity.x = 400
			player_flip = false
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

		player_run_width: f32 = f32(player_run_texture.width)
		player_run_height: f32 = f32(player_run_texture.height)
		player_run_frame_timer += rl.GetFrameTime()
		if player_run_frame_timer > player_run_frame_length {
			player_run_current_frame += 1
			player_run_frame_timer = 0

			if player_run_current_frame == player_run_num_frames {
				player_run_current_frame = 0
			}
		}

		draw_player_source: rl.Rectangle = rl.Rectangle {
			x      = f32(player_run_current_frame) * player_run_width / f32(player_run_num_frames),
			y      = 0,
			width  = player_run_width / f32(player_run_num_frames),
			height = player_run_height,
		}
		if player_flip {
			draw_player_source.width = -draw_player_source.width //Flip textures by using negatives
		}


		draw_player_dest: rl.Rectangle = rl.Rectangle {
			x      = player_position.x,
			y      = player_position.y,
			width  = player_run_width * 4 / f32(player_run_num_frames),
			height = player_run_height * 4,
		}
		//providing white says to not tint the texture
		rl.DrawTexturePro(player_run_texture, draw_player_source, draw_player_dest, 0, 0, rl.WHITE)
		rl.EndDrawing()
	}

	rl.CloseWindow()
}

