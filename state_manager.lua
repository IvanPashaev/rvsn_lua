StateManager = {}
StateManager.__index = StateManager

-- initialization of StateManager
function StateManager.init(ctx)
	local self = setmetatable({}, StateManager)

	self.ctx = ctx or {}
	self.states = {}
	self.current = nil
	self.currentName = nil
	self.pending = nil
	self.started = false

	self.ctx.manager = self

	return self
end

--register state
function StateManager:register(name, state)
	if type(name) ~= "string" or name == "" then
		error(string.format("invalid name of state: %s", name), 2)
		--self.states[name] = state
	end
	if self.states[name] ~= nil then
		error(string.format("state %s is already registered", name), 2)
	end
	if type(state) == "table" then
		self.states[name] = state
	else
		error("state is not table!", 2)
	end
end

-- run first state
function StateManager:start(name, params)
	if self.started then
		error("StateManager is already started!", 2)
	end
	if self.states[name] == nil then
		error(string.format("state %s not found!", name), 2)
	end
	self.current = self.states[name]
	self.currentName = name
	self.started = true
	self.pending = nil

	if type(self.current.enter) == "function" then
		self.current.enter(self.ctx, params)
	end
end

function StateManager:switch(name, params)
	if not self.started then
		error("StateManager not started yet!", 2)
	elseif self.states[name] == nil then
		error(string.format("state %s not found!", name), 2)
	elseif name == self.currentName then
		return
	else
		self.pending = { name = name, params = params }
	end
end

function StateManager:_applyPending()
	local i = 1
	while i < 8 do
		if self.pending == nil then
			return
		end
		local req = self.pending
		self.pending = nil
		if req.name ~= self.currentName then
			local prev = self.current
			local next_state = self.states[req.name]

			if self.states[req.name] == nil then
				error(string.format("requested state %s not found!", req.name), 2)
			end

			if type(prev.leave) == "function" then
				prev.leave(self.ctx, req.name)
			else
				error("in previous state not found function 'leave'", 2)
			end
			self.current = next_state
			self.currentName = req.name

			if type(next_state.enter) == "function" then
				next_state.enter(self.ctx, req.params)
			else
				error("in next state not found function 'enter'", 2)
			end
		end

		i = i + 1
	end

	if self.pending ~= nil then
		error("transition loop!", 2)
	end
end

function StateManager:update(dt)
	if not self.started then
		error("StateManager not started yet!", 2)
	end

	self:_applyPending()

	if self.current and type(self.current.update) == "function" then
		self.current.update(self.ctx, dt)
	end
end

function StateManager:draw()
	if not self.started or self.current == nil then
		return
	end

	if type(self.current.draw) == "function" then
		self.current.draw(self.ctx)
	end
end

return StateManager
