local M = {}

local function verify_colision(ball, base)
	if
		ball.y + ball.side >= base.y
		and ball.y <= base.y + love.graphics.getHeight() / 20
		and ball.x + ball.side >= base.x
		and ball.x <= base.x + love.graphics.getWidth() / 3
	then
		ball.direction_y = -ball.direction_y
	end
end

function M.make_ball_bounce(data)
	local ball = data.ball
	local base = data.base

	ball.x = ball.x + data.general_velocity * data.dt * ball.direction_x
	ball.y = ball.y + data.general_velocity * data.dt * ball.direction_y

	if ball.x >= love.graphics.getWidth() - ball.side or ball.x <= 0 then
		ball.direction_x = -ball.direction_x
	end

	if ball.y >= love.graphics.getHeight() - ball.side or ball.y <= 0 then
		ball.direction_y = -ball.direction_y
	end

	verify_colision(ball, base)
end

function M.move_base(data)
	if love.keyboard.isDown("right", "d") then
		if (data.base.x + love.graphics.getWidth() / 3) <= love.graphics.getWidth() then
			data.base.x = data.base.x + data.general_velocity * data.dt
		end
	end

	if love.keyboard.isDown("left", "a") then
		if data.base.x >= 0 then
			data.base.x = data.base.x - data.general_velocity * data.dt
		end
	end
end

return M
