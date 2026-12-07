local M = {}

local PONTUATION = 0

function M.count(ball, base)
	if
		ball.y + ball.side >= base.y
		and ball.y <= base.y + love.graphics.getHeight() / 20
		and ball.x + ball.side >= base.x
		and ball.x <= base.x + love.graphics.getWidth() / 3
	then
		PONTUATION = PONTUATION + 1
		print("oi")
	end
	return PONTUATION
end

function M.is_dead(ball)
	if ball.y + ball.side >= love.graphics.getHeight() then
		PONTUATION = 0
	end
	return PONTUATION
end

return M
