local resTime = {}
resTime.__index = resTime

function resTime:Pause()
	self._isPaused = true
end

function resTime:UnPause()
	self._isPaused = false
end

function resTime.Tick(self: {
	timescale: number,
	_isPaused: boolean,
	_deltaTime: number,
	_lastTick: number,
	_elapsed: number,
	_advanced: number,
})
	if self._isPaused == false then
		local currentTime = os.clock()
		self._deltaTime = ((currentTime - self._lastTick) + self._advanced) * self.timescale
		self._lastTick = currentTime
		self._elapsed += self._deltaTime
		self._advanced = 0.0
	end
end

function resTime.Advance(
	self: {
		_isPaused: boolean,
		_deltaTime: number,
		_lastTick: number,
		_elapsed: number,
		_advanced: number,
	},
	amount: number
)
	self._advanced += amount
	self._elapsed += amount
end

function resTime:DeltaTime(): number
	if self._isPaused == true then
		return 0.0
	end
	return self._deltaTime
end

function resTime:ElapsedTime(): number
	return self._elapsed
end

function resTime.new()
	local self = {}

	self._isPaused = false
	self._lastTick = os.clock()
	self._deltaTime = 0.0
	self._elapsed = 0.0
	self._advanced = 0.0
	self.timescale = 1.0

	setmetatable(self, resTime)
end

return resTime
