GameState = {}

function GameState.enter(ctx, params)
	rvsn.ClearTextBox()
	rvsn.ClearBackground()
end

function GameState.leave(ctx, nextState)
	rvsn.ClearBackground()
end

function GameState.update(ctx, dt)
	if rvsn.IsGamepadButtonPressed(0, rvsn.GAMEPAD_BUTTON_RIGHT_FACE_RIGHT) and selected == 1 then
		ctx.manager:switch("menu")
	end
end

--function GameState.draw(ctx)

--end

return GameState
