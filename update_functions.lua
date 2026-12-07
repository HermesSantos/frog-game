local M = {}

function M.randomize_ball_start(ball)
	local mx = love.mouse.getX()
	local max_x = love.graphics.getWidth() - ball.side

	ball.x = math.min(mx * love.math.random(), max_x)
	ball.y = 0
	ball.direction_x = 1
	ball.direction_y = 1
end

local function hit_base(ball, base)
	local base_width = love.graphics.getWidth() / 3
	local base_height = love.graphics.getHeight() / 20

	return ball.direction_y > 0
		and ball.y + ball.side >= base.y
		and ball.y <= base.y + base_height
		and ball.x + ball.side >= base.x
		and ball.x <= base.x + base_width
end

function M.make_ball_bounce(data)
	local ball = data.ball
	local base = data.base
	local hit = false

	ball.x = ball.x + data.general_velocity * data.dt * ball.direction_x
	ball.y = ball.y + data.general_velocity * data.dt * ball.direction_y

	if ball.x <= 0 then
		ball.x = 0
		ball.direction_x = 1
	elseif ball.x >= love.graphics.getWidth() - ball.side then
		ball.x = love.graphics.getWidth() - ball.side
		ball.direction_x = -1
	end

	if ball.y <= 0 then
		ball.y = 0
		ball.direction_y = 1
	end

	if hit_base(ball, base) then
		ball.y = base.y - ball.side
		ball.direction_y = -1
		hit = true
	end

	return hit
end

function M.move_base(data)
	local base_width = love.graphics.getWidth() / 3

	if love.keyboard.isDown("right", "d") then
		if (data.base.x + base_width) <= love.graphics.getWidth() then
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
