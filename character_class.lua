-- Character class for rvsn project

Character = {}

Character.__index = Character

-- constructor
function Character.new(id, name, sprite_path, sprite_scale, position)
	local self = setmetatable({}, Character)

	self.id = id
	self.name = name
	self.sprite_scale = sprite_scale or 100
	self.alpha = 0.0
	self.target_alpha = 0.0
	self.fade_speed = 300.0

	rvsn.InitCharacter(id, name, 255, 255, 255, 255)

	if position then
		self.position = position
	end

	if sprite_path then
		self:set_sprite(sprite_path, 100)
	end

	return self
end

-- set sprite for character
function Character:set_sprite(path, scale)
	rvsn.SetCharacterSprite(self.id, path, scale or self.sprite_scale or 100, self.position)
end

-- set sprite position(center,left,right)
function Character:set_position(position)
	rvsn.SetCharacterPosition(self.id, position)
end

--run tween spawn
function Character:fade_in(speed)
	self.target_alpha = 255.0
	if speed then
		self.fade_speed = speed
	end
end

-- run tween despawn
function Character:fade_out(speed)
	self.target_alpha = 0.0
	if speed then
		self.fade_speed = speed
	end
end

-- update character statement(call every frame, in on_update hook)
function Character:update(dt)
	if self.alpha < self.target_alpha then
		self.alpha = self.alpha + self.fade_speed * dt
		if self.alpha > self.target_alpha then
			self.alpha = self.target_alpha
		end
	elseif self.alpha > self.target_alpha then
		self.alpha = self.alpha - self.fade_speed * dt
		if self.alpha < self.target_alpha then
			self.alpha = self.target_alpha
		end
	end
end

-- drawing character(call every frame, in on_draw hook)
function Character:draw()
	if self.alpha > 0 then
		rvsn.DrawCharacter(self.id, self.sprite_scale, self.position, math.floor(self.alpha))
	end
end

return Character
