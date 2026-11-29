MenuState = {
	selected = 1,
}

function MenuState.enter(ctx, params)
	rvsn.ClearTextBox()
	rvsn.ClearBackground()
end

function MenuState.leave(ctx, nextState)
	rvsn.ClearBackground()
end

function MenuState.update(ctx, dt)
	if rvsn.IsGamepadButtonPressed(0, rvsn.GAMEPAD_BUTTON_RIGHT_FACE_DOWN) and selected == 1 then
		ctx.manager:switch("game")
	end
end

function MenuState.draw(ctx)
	rvsn.DrawText("Title", rvsn.GetScreenWidth() * 0.2, rvsn.GetScreenHeight() * 0.9, 50, 255, 255, 255, 255)
	rvsn.DrawText("Play", rvsn.GetScreenWidth() * 0.3, rvsn.GetScreenHeight() * 0.6, 32, 255, 255, 255, 255)
	rvsn.DrawText("Settings", rvsn.GetScreenWidth() * 0.4, rvsn.GetScreenHeight() * 0.6, 32, 255, 255, 255, 255)
end

return MenuState
