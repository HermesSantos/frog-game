local utils = require("update_functions")

local M = {}

local PONTUATION = 0

function M.count(hit_base)
	if hit_base then
		PONTUATION = PONTUATION + 1
	end
	return PONTUATION
end

function M.is_dead(ball)
	if ball.y + ball.side >= love.graphics.getHeight() then
		PONTUATION = 0
		utils.randomize_ball_start(ball)
	end
	return PONTUATION
end

return M
