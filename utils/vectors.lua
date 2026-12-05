local Vec3 = {}
Vec3.__index = Vec3

function Vec3.new(x, y, z)
    return setmetatable({ x = x or 0, y = y or 0, z = z or 0 }, Vec3)
end

function Vec3.__add(a, b)
    return Vec3.new(a.x + b.x, a.y + b.y, a.z + b.z)
end

function Vec3.__sub(a, b)
    return Vec3.new(a.x - b.x, a.y - b.y, a.z - b.z)
end

function Vec3.__mul(a, b)
    if type(a) == "number" then
        return Vec3.new(a * b.x, a * b.y, a * b.z)
    elseif type(b) == "number" then
        return Vec3.new(a.x * b, a.y * b, a.z * b)
    else
        error("Vec3 * Vec3 not defined; use dot(a,b)")
    end
end

function Vec3:dot(b)
    return self.x * b.x + self.y * b.y + self.z * b.z
end

function Vec3:length()
    return math.sqrt(self:dot(self))
end

function Vec3:normalize()
    local len = self:length()
    if len == 0 then return Vec3.new(0,0,0) end
    return self * (1/len)
end

function Vec3:copy()
    return Vec3.new(self.x, self.y, self.z)
end

return Vec3