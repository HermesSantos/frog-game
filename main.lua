local utils = require("update_functions")
local counter = require("counter")

local BASE_WIDTH = love.graphics.getWidth() / 3
local BASE_HEIGHT = love.graphics.getHeight() / 20
local BASE_POSITION = { x = 0, y = love.graphics.getHeight() - BASE_HEIGHT }
local GENERAL_VELOCITY = 500
local BALL = { x = 0, y = 0, side = 30, direction_x = 1, direction_y = 1 }
local PONTUATION = 0

function love.load()
	utils.randomize_ball_start(BALL)
end

function love.draw()
	love.graphics.rectangle("fill", BASE_POSITION.x, BASE_POSITION.y, BASE_WIDTH, BASE_HEIGHT)
	love.graphics.rectangle("fill", BALL.x, BALL.y, BALL.side, BALL.side)
	love.graphics.print(PONTUATION, 0, 0)
end

function love.update(dt)
	local bounce_ball_dto = {
		ball = BALL,
		general_velocity = GENERAL_VELOCITY,
		base = BASE_POSITION,
		dt = dt,
	}
	local hit_base = utils.make_ball_bounce(bounce_ball_dto)

	local count = counter.count(hit_base)
	if count > PONTUATION then
		GENERAL_VELOCITY = GENERAL_VELOCITY + 50
		PONTUATION = count
	end

	local previous = PONTUATION
	PONTUATION = counter.is_dead(BALL)
	if previous > 0 and PONTUATION == 0 then
		GENERAL_VELOCITY = 500
	end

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
