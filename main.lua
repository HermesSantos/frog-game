local utils = require("update_functions")
local counter = require("counter")

local BASE_WIDTH = love.graphics.getWidth() / 3
local BASE_HEIGHT = love.graphics.getHeight() / 20
local BASE_POSITION = { x = 0, y = love.graphics.getHeight() - BASE_HEIGHT }
local GENERAL_VELOCITY = 500
local BALL = { x = 0, y = 0, side = 30, direction_x = 1, direction_y = 1 }
local PONTUATION = 0

function love.draw()
	love.graphics.rectangle("fill", BASE_POSITION.x, BASE_POSITION.y, BASE_WIDTH, BASE_HEIGHT)
	love.graphics.rectangle("fill", BALL.x, BALL.y, BALL.side, BALL.side)
	love.graphics.print(PONTUATION, 0, 0)
end

function love.update(dt)
	count = counter.count(BALL, BASE_POSITION)
	if count > PONTUATION then
		GENERAL_VELOCITY = GENERAL_VELOCITY + 50
		PONTUATION = count
		print(count, PONTUATION)
	end

	PONTUATION = counter.is_dead(BALL)
	local bounce_ball_dto = {
		ball = BALL,
		general_velocity = GENERAL_VELOCITY,
		base = BASE_POSITION,
		dt = dt,
	}
	utils.make_ball_bounce(bounce_ball_dto)

	local move_base_dto = {
		base = BASE_POSITION,
		general_velocity = GENERAL_VELOCITY,
		dt = dt,
	}
	utils.move_base(move_base_dto)
end

function love.keypressed(key, scancode, isrepeat)
	if key == "escape" then
		love.event.quit()
	end
end
