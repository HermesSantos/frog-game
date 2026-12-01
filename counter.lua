local M = {}

local PONTUATION = 0

function M.is_dead(ball)
	if ball.y + ball.side >= love.graphics.getHeight() then
		PONTUATION = PONTUATION + 1
	end
	return PONTUATION
end

function M.count(ball)
	if ball.y + ball.side >= love.graphics.getHeight() then
		PONTUATION = PONTUATION + 1
	end
	return PONTUATION
end

return M
