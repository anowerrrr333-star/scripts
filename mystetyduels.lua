local function _w(t) t = t or 0.03 if task and type(task.wait) == "function" then task.wait(t) elseif type(wait) == "function" then wait(t) end end do local n = 0 while n < 200 do local ok, loaded = pcall(function() return game:IsLoaded() end) if ok and loaded then break end n = n + 1; _w(0.05) end end
_w(0.1); print("[mystery.vs] Starting..."); local Players = game:GetService("Players"); local RunService = game:GetService("RunService"); local UIS = game:GetService("UserInputService"); local TS = game:GetService("TweenService"); local Lighting = game:GetService("Lighting"); local HS = game:GetService("HttpService"); local LP = Players.LocalPlayer if not LP then local ok, plr = pcall(function() return Players:WaitForChild("LocalPlayer", 15) end) if ok then LP = plr end end if not LP then warn("[mystery.vs] LocalPlayer not found - abort") return end local _genv = _G pcall(function()
if type(getgenv) == "function" then local g = getgenv() if type(g) == "table" then _genv = g end end end) local function destroyOldGuis() local names = {"PrimeVSHub", "CursedHub", "VersincMobileButtons", "VersicnIntro"}; local parents = {} pcall(function() table.insert(parents, game:GetService("CoreGui")) end) pcall(function() if LP then table.insert(parents, LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 2)) end end) pcall(function() if type(gethui) == "function" then table.insert(parents, gethui()) end end) for _, parent in ipairs(parents) do if parent then
for _, name in ipairs(names) do pcall(function() local o = parent:FindFirstChild(name) while o do o:Destroy(); o = parent:FindFirstChild(name) end end) end end end _G.VersincMobileButtonRefs = {} end if _genv.__PrimeVSHubLoaded then pcall(destroyOldGuis); _genv.__PrimeVSHubLoaded = false warn("[mystery.vs] Old instance cleaned - reloading...") end pcall(destroyOldGuis);
_G.__AntiTPBatEnabled = false
-- ANTI TP BAT / ANTI BAT removidos a pedido do usuario (stubs inertes)
local AntiTPBat = { runtime = nil }
function AntiTPBat.set(_) _G.__AntiTPBatEnabled = false; _G.__AntiBatFusionOn = false; return false end
function AntiTPBat.isOn() return false end
function AntiTPBat.toggle() return false end
function AntiTPBat.fusionStop() end
_G.InstaResetLoaded = false
_G._YoutInstaResetState = nil
 local getconnections = getconnections or get_signal_cons or getconnects or (syn and syn.get_signal_cons) or nil; local _IS_MOBILE = false pcall(function() _IS_MOBILE = UIS.TouchEnabled == true and UIS.KeyboardEnabled ~= true end) pcall(function() if UIS.TouchEnabled and not UIS.MouseEnabled then _IS_MOBILE = true end end) local function _perfEveryN(nMobile, nDesktop) local n = _IS_MOBILE and nMobile or nDesktop if n <= 1 then return true end local bucket = math.floor(os.clock() * 60)
return (bucket % n) == 0 end local function _perfDue(key, mobileSec, desktopSec) return _perfEveryN(math.max(1, math.floor((mobileSec or 0.1) * 60)), math.max(1, math.floor((desktopSec or 0.05) * 60))) end local S = { NS = 60, CS = 30, LAGGER_SPEED = 15, LAGGER_CARRY_SPEED = 24.5, speedMode = false, antiRagdollEnabled = false, antiRagdollMode = 1, aimbotMode = 1, antiBatBypassEnabled = false, laggerToggled = false, laggerPhase = 0, autoCarrySpeedEnabled = false, setAutoCarrySpeedVisual = nil, _autoCarryFromSteal = false, _autoCarryWaitingPickup = false,
_autoCarryGraceUntil = 0, _autoCarryPickupUntil = 0, _autoCarryReturnMode = nil, _stealAttrWasActive = false, medusaCounterEnabled = false, medusaResetEnabled = false, batCounterEnabled = false, unwalkEnabled = false, medusaDebounce = false, medusaLastUsed = 0, dropActive = false, autoLeftEnabled = false, autoRightEnabled = false, autoLeftSetVisual = nil, autoRightSetVisual = nil, speedLabel = nil, autoBatEnabled = false, autoSwingEnabled = true, autoBatSetVisual = nil, autoBatEquippedThisRun = false, _autoBatTarget = nil, _autoBatLastScan = 0, resetAutoBatMotion = nil,
AUTO_BAT_SPEED = 58, AUTO_BAT_VERT_SPEED = 52, AUTO_BAT_DIST = -2.8, AUTO_BAT_HEIGHT = 4.75, AUTO_BAT_V_OFF = 1, AUTO_BAT_TURN_SPEED = 285, AUTO_BAT_MAX_TURN_RATE = 28, setBatCounterVisual = nil, startBatCounter = nil, stopBatCounter = nil, enableAutoBat = nil, disableAutoBat = nil, antiLagEnabled = false, removeAccessoriesEnabled = false, antiDieEnabled = false, antiFlingShieldEnabled = false, antiLagDescConn = nil, stretchRezEnabled = false, stretchRezConn = nil, setStretchRezVisual = nil, unwalkSavedAnimate = nil,
_anyKeyListening = false, autoTPEnabled = false, autoTPHeight = 20, autoTPConn = nil, setAutoTPVisual = nil, savedBatSkin = nil, savedMedusaSkin = nil, savedBleedPack = "Off", savedVX7Outfit = 0, rainbowToolsEnabled = false, _lastSaveOk = false, _lastSaveAt = 0, cursedResetRemote = nil, CURSED_RESET_GUID = "f888ee6e-c86d-46e1-93d7-0639d6635d42", AntiRagdollConns = {}, noPlayerCollisionEnabled = false, safeModeEnabled = false, autoResetOnMedEnabled = false, showTracerEnabled = false, ragdollCountdownEnabled = false, guiLocked = false, hideMobileButtons = false, lockMobileButtons = false, allLockButtons = false, moveButtons = false, progressBarScale = 100, infJumpMode = "hold",
mirrorTPDownEnabled = false, _bodyLockPausedByCombat = false, _bodyLockWanted = false, _bodyLockPausedByBrainrot = false, mobileButtonScale = 0.80, keyboardOverlayEnabled = false, } local VS, UI, F = {}, {}, {} local NS, CS = S.NS, S.CS; local CONFIG_FILE, CONFIG_FILE_LEGACY = "PrimeVSHubConfig.json", "cursedPC.json" local _isfile = isfile or (syn and syn.isfile) or function() return false end local _readfile = readfile or (syn and syn.readfile) or function() return nil end
local _writefile = writefile or (syn and syn.writefile) or (getgenv and getgenv().writefile) or nil; local antiRagdollConn = nil; local antiRagdollModeActive = nil; local ragdollConnections = {}; local cachedCharData = {}; local isBoosting = false; local BOOST_SPEED = 400 local AR_DEFAULT_SPEED = 16 local function arGetNormalSpeed() return AR_DEFAULT_SPEED end local function arV2ResetCharacter(char) local hum = char and char:FindFirstChildOfClass("Humanoid"); local root = char and char:FindFirstChild("HumanoidRootPart") if not hum or not root or hum.Health <= 0 then return end pcall(function()
hum:ChangeState(Enum.HumanoidStateType.GettingUp); hum:ChangeState(Enum.HumanoidStateType.Running) root.Velocity = Vector3.zero; root.RotVelocity = Vector3.zero; root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero hum.PlatformStand = false; hum.Sit = false; hum.AutoRotate = true hum.JumpPower = hum.JumpPower > 0 and hum.JumpPower or 50 hum.WalkSpeed = hum.WalkSpeed > 0 and hum.WalkSpeed or AR_DEFAULT_SPEED for _, obj in ipairs(char:GetDescendants()) do if obj:IsA("Motor6D") then obj.Enabled = true
elseif obj:IsA("Constraint") or obj:IsA("BallSocketConstraint") or obj:IsA("HingeConstraint") then obj.Enabled = true elseif obj:IsA("BasePart") then obj.CanCollide = true; obj.AssemblyLinearVelocity = Vector3.zero; obj.AssemblyAngularVelocity = Vector3.zero end end if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = hum end local playerModule = LP:FindFirstChild("PlayerScripts") and LP.PlayerScripts:FindFirstChild("PlayerModule"); local controlModule = playerModule and playerModule:FindFirstChild("ControlModule") if controlModule then
local loaded, module = pcall(require, controlModule) if loaded and module and module.Enable then pcall(function() module:Enable() end) end end end) end local function arCacheCharacterData() local char = LP.Character if not char then return false end local hum = char:FindFirstChildOfClass("Humanoid"); local root = char:FindFirstChild("HumanoidRootPart") if not hum or not root then return false end cachedCharData = { character = char, humanoid = hum, root = root }; S._ragdollCache = cachedCharData return true end local function arDisconnectAll()
for _, conn in ipairs(ragdollConnections) do pcall(function() conn:Disconnect() end) end ragdollConnections = {} end local AR_STATES = { [Enum.HumanoidStateType.Physics] = true, [Enum.HumanoidStateType.Ragdoll] = true, [Enum.HumanoidStateType.FallingDown] = true } local function arIsRagdolled() if not cachedCharData.humanoid then return false end if AR_STATES[cachedCharData.humanoid:GetState()] then return true end local endTime = LP:GetAttribute("RagdollEndTime") return (endTime and (endTime - workspace:GetServerTimeNow()) > 0) or false end local function arForceExitRagdoll()
if not cachedCharData.humanoid or not cachedCharData.root then return end pcall(function() LP:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow()) end) for _, d in ipairs(cachedCharData.character:GetDescendants()) do if d:IsA("BallSocketConstraint") or (d:IsA("Attachment") and tostring(d.Name):find("RagdollAttachment")) then pcall(function() d:Destroy() end) end end if not isBoosting then isBoosting = true pcall(function() cachedCharData.humanoid.WalkSpeed = BOOST_SPEED end) end pcall(function()
if cachedCharData.humanoid.Health > 0 then cachedCharData.humanoid:ChangeState(Enum.HumanoidStateType.Running) end cachedCharData.root.Anchored = false end) end local function arHeartbeatLoop() while antiRagdollModeActive == "v1" do task.wait() local currentlyRagdolled = arIsRagdolled() if currentlyRagdolled then arForceExitRagdoll() elseif isBoosting and not currentlyRagdolled then isBoosting = false if cachedCharData.humanoid then pcall(function() cachedCharData.humanoid.WalkSpeed = AR_DEFAULT_SPEED end) end end end end function F.startAntiRagdoll()
local requestedMode = (S.antiRagdollMode == 2) and "v2" or "v1" if antiRagdollModeActive == requestedMode and (#S.AntiRagdollConns > 0 or antiRagdollConn) then return end F.stopAntiRagdoll() if not arCacheCharacterData() then return end antiRagdollModeActive = requestedMode if requestedMode == "v2" then antiRagdollConn = RunService.Heartbeat:Connect(function() if antiRagdollModeActive ~= "v2" or not S.antiRagdollEnabled then return end local char = LP.Character; local hum = char and char:FindFirstChildOfClass("Humanoid") if not hum then return end local state = hum:GetState()
if AR_STATES[state] or state == Enum.HumanoidStateType.Dead or hum.PlatformStand == true or hum.Sit == true then arV2ResetCharacter(char) end end) table.insert(S.AntiRagdollConns, antiRagdollConn) return end local camConn = RunService.RenderStepped:Connect(function() local cam = workspace.CurrentCamera if cam and cachedCharData.humanoid then cam.CameraSubject = cachedCharData.humanoid end end) table.insert(ragdollConnections, camConn); table.insert(S.AntiRagdollConns, camConn) local respawnConn = LP.CharacterAdded:Connect(function()
isBoosting = false; task.wait(0.5); arCacheCharacterData() end) table.insert(ragdollConnections, respawnConn); table.insert(S.AntiRagdollConns, respawnConn); task.spawn(arHeartbeatLoop) end function F.stopAntiRagdoll() antiRagdollModeActive = nil if antiRagdollConn then pcall(function() antiRagdollConn:Disconnect() end); antiRagdollConn = nil end if isBoosting and cachedCharData.humanoid then pcall(function() cachedCharData.humanoid.WalkSpeed = AR_DEFAULT_SPEED end) end isBoosting = false; arDisconnectAll() for _, conn in pairs(S.AntiRagdollConns) do pcall(function() conn:Disconnect() end) end
S.AntiRagdollConns = {}; cachedCharData = {}; S._ragdollCache = {} end local _adDeathConns = {}; local _adHeartConn = nil; local _adCharConn = nil; local _afsLoop = nil local _antiDie = { loop = nil, healthConn = nil, diedConn = nil, humanoid = nil, lastHealTime = 0, invincibleUntil = 0, config = { healthThreshold = 50, invincibilityFrames = 0.75, ragdollProtection = true, autoRevive = true }, } local function _adDisconnectHumanoid() if _antiDie.healthConn then pcall(function() _antiDie.healthConn:Disconnect() end); _antiDie.healthConn = nil end
if _antiDie.diedConn then pcall(function() _antiDie.diedConn:Disconnect() end); _antiDie.diedConn = nil end _antiDie.humanoid = nil end local function _adDisconnectAll() for _, c in ipairs(_adDeathConns) do pcall(function() c:Disconnect() end) end _adDeathConns = {} if _adHeartConn then pcall(function() _adHeartConn:Disconnect() end); _adHeartConn = nil end _adDisconnectHumanoid() end local function _adSuperHeal(hum) if not hum or not hum.Parent then return end local maxHealth = hum.MaxHealth or 100 if maxHealth <= 0 or maxHealth == math.huge then maxHealth = 100 end pcall(function()
hum.Health = maxHealth if hum.MaxHealth < maxHealth then hum.MaxHealth = maxHealth end end) _antiDie.invincibleUntil = tick() + (_antiDie.config.invincibilityFrames or 0.75) _antiDie.lastHealTime = tick() pcall(function() local char = hum.Parent if not char then return end for _, child in ipairs(char:GetChildren()) do if child:IsA("NumberValue") then local name = child.Name:lower() if name:find("health") or name:find("hp") or name:find("life") then child.Value = maxHealth end end if child:IsA("BoolValue") and child.Name:lower():find("dead") then child.Value = false end end end) end
local function _adPreventDamage(root, hum) if not hum then return end if hum.Health < (hum.MaxHealth or 100) then _adSuperHeal(hum) end if tick() < (_antiDie.invincibleUntil or 0) then if hum.Health < (hum.MaxHealth or 100) then pcall(function() hum.Health = hum.MaxHealth or 100 end) end end if _antiDie.config.ragdollProtection then local state = hum:GetState() if state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown or state == Enum.HumanoidStateType.Dead then pcall(function()
hum:ChangeState(Enum.HumanoidStateType.GettingUp) hum:ChangeState(Enum.HumanoidStateType.Running) end) _adSuperHeal(hum) if root then pcall(function() root.AssemblyAngularVelocity = Vector3.zero root.AssemblyLinearVelocity = Vector3.new( root.AssemblyLinearVelocity.X, math.max(root.AssemblyLinearVelocity.Y, -10), root.AssemblyLinearVelocity.Z ) end) end end end if hum.Health <= 0 then _adSuperHeal(hum) pcall(function() hum.PlatformStand = false hum.Sit = false hum:ChangeState(Enum.HumanoidStateType.GettingUp) end) end end function F.applyAntiReset()
pcall(function() if not _G.__MysteryResetBE then local be = Instance.new("BindableEvent"); be.Event:Connect(function() if F.doInstaReset then pcall(F.doInstaReset) end end); _G.__MysteryResetBE = be end game:GetService("StarterGui"):SetCore("ResetButtonCallback", _G.__MysteryResetBE) end) end function F.restoreReset() pcall(function() game:GetService("StarterGui"):SetCore("ResetButtonCallback", true) end) end local function protectCharClean(char) if not S.antiDieEnabled then return end char = char or LP.Character if not char then return end local hum = char:FindFirstChildOfClass("Humanoid") if not hum then local ok, waited = pcall(function() return char:WaitForChild("Humanoid", 3) end) if ok and waited and waited:IsA("Humanoid") then hum = waited end end
if not hum or not S.antiDieEnabled then return end _adDisconnectHumanoid() _antiDie.humanoid = hum pcall(function() hum.BreakJointsOnDeath = false hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end) _adSuperHeal(hum) _antiDie.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function() if not S.antiDieEnabled or not hum.Parent then return end if hum.Health <= 0 or hum.Health < (_antiDie.config.healthThreshold or 50) then _adSuperHeal(hum) end end) table.insert(_adDeathConns, _antiDie.healthConn) _antiDie.diedConn = hum.Died:Connect(function()
if not S.antiDieEnabled or not char.Parent then return end task.wait() if not S.antiDieEnabled or not char.Parent then return end pcall(function() local newHum = Instance.new("Humanoid") newHum.Name = "ReplacedHumanoid" newHum.BreakJointsOnDeath = false newHum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) local maxH = (hum.MaxHealth and hum.MaxHealth > 0 and hum.MaxHealth ~= math.huge) and hum.MaxHealth or 100 newHum.MaxHealth = maxH newHum.Health = maxH newHum.Parent = char if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = newHum end
if hum.Parent then hum:Destroy() end end) if S.antiDieEnabled then protectCharClean(char) end end) table.insert(_adDeathConns, _antiDie.diedConn) end function F.startAntiDie() S.antiDieEnabled = true _adDisconnectAll() if _antiDie.loop then pcall(function() _antiDie.loop:Disconnect() end); _antiDie.loop = nil end if _adCharConn then pcall(function() _adCharConn:Disconnect() end); _adCharConn = nil end _antiDie.loop = RunService.Heartbeat:Connect(function() if not S.antiDieEnabled then return end local char = LP.Character if not char then return end
local hum = char:FindFirstChildOfClass("Humanoid") local root = char:FindFirstChild("HumanoidRootPart") if not hum then return end _adPreventDamage(root, hum) end) _adHeartConn = _antiDie.loop _adCharConn = LP.CharacterAdded:Connect(function(c) if not S.antiDieEnabled then return end task.defer(function() protectCharClean(c) end) task.spawn(function() for _ = 1, 12 do if not S.antiDieEnabled then return end F.applyAntiReset() task.wait(0.25) end end) end) task.defer(function() protectCharClean(LP.Character) end) F.applyAntiReset() task.spawn(function() for _ = 1, 12 do
if not S.antiDieEnabled then return end F.applyAntiReset() task.wait(0.25) end end) end function F.stopAntiDie() S.antiDieEnabled = false if _antiDie.loop then pcall(function() _antiDie.loop:Disconnect() end); _antiDie.loop = nil end if _adCharConn then pcall(function() _adCharConn:Disconnect() end); _adCharConn = nil end local hum = _antiDie.humanoid _adDisconnectAll() if hum and hum.Parent then pcall(function() hum.BreakJointsOnDeath = true hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true) end) end local char = LP.Character; local chum = char and char:FindFirstChildOfClass("Humanoid")
if chum then pcall(function() chum:SetStateEnabled(Enum.HumanoidStateType.Dead, true) if chum.MaxHealth == math.huge then chum.MaxHealth = 100 end chum.Health = math.min(chum.Health, chum.MaxHealth) if chum.Health <= 0 then chum.Health = chum.MaxHealth end end) end F.restoreReset() end local ANTI_FLING_MAX_LIN = 160 local ANTI_FLING_MAX_ANG = 45 local ANTI_FLING_AIMBOT_LIN = 220 local ANTI_FLING_AIMBOT_ANG = 60 local function _antiFlingApply(root, char, maxLin, maxAng) if not root or not root.Parent then return end pcall(function() local v = root.AssemblyLinearVelocity
local horiz = Vector3.new(v.X, 0, v.Z) local hMag = horiz.Magnitude if hMag > maxLin then local scale = maxLin / hMag root.AssemblyLinearVelocity = Vector3.new(v.X * scale, v.Y, v.Z * scale) elseif v.Magnitude > maxLin * 1.35 then root.AssemblyLinearVelocity = v.Unit * maxLin end local av = root.AssemblyAngularVelocity if av.Magnitude > maxAng then root.AssemblyAngularVelocity = Vector3.zero end if char then for _, p in ipairs(char:GetChildren()) do if p:IsA("BasePart") and p ~= root then local pv = p.AssemblyLinearVelocity local ph = Vector3.new(pv.X, 0, pv.Z)
if ph.Magnitude > maxLin * 1.2 then local scale = (maxLin * 1.05) / ph.Magnitude p.AssemblyLinearVelocity = Vector3.new(pv.X * scale, pv.Y, pv.Z * scale) end if p.AssemblyAngularVelocity.Magnitude > maxAng then p.AssemblyAngularVelocity = Vector3.zero end end end end end) end function F.startAntiFlingShield() S.antiFlingShieldEnabled = true if _afsLoop then pcall(function() _afsLoop:Disconnect() end); _afsLoop = nil end _afsLoop = RunService.Heartbeat:Connect(function() if not S.antiFlingShieldEnabled then return end local char = LP.Character if not char then return end
local root = char:FindFirstChild("HumanoidRootPart") if not root then return end local aimOn = (S.autoBatEnabled == true) or (tpBatEnabled == true) or (S.antiBatBypassEnabled == true) local maxLin = aimOn and ANTI_FLING_AIMBOT_LIN or ANTI_FLING_MAX_LIN local maxAng = aimOn and ANTI_FLING_AIMBOT_ANG or ANTI_FLING_MAX_ANG _antiFlingApply(root, char, maxLin, maxAng) end) end function F.stopAntiFlingShield() S.antiFlingShieldEnabled = false if _afsLoop then pcall(function() _afsLoop:Disconnect() end); _afsLoop = nil end end
local removeAccConn = nil; local removeAccChildConn = nil; local removeAccActive = false local function isProtectedSkinAccessory(accessory) if not accessory then return false end if accessory:GetAttribute("VX7LocalOnly") or accessory:GetAttribute("ZurichSkinAssetId") or accessory:GetAttribute("PVSVisualSkin") then return true end local name = tostring(accessory.Name) return name:find("VX7_LocalOutfit_", 1, true) == 1 or name == "AuFfitAccessory" end local function isHatOrHairAccessory(accessory) if not accessory or not accessory:IsA("Accessory") or isProtectedSkinAccessory(accessory) then return false end local accessoryType = nil pcall(function() accessoryType = accessory.AccessoryType end) if accessoryType == Enum.AccessoryType.Hat or accessoryType == Enum.AccessoryType.Hair then return true end for _, item in ipairs(accessory:GetDescendants()) do if item:IsA("Attachment") and (item.Name == "HatAttachment" or item.Name == "HairAttachment") then return true end end
local lowerName = tostring(accessory.Name):lower() return lowerName:find("hair", 1, true) ~= nil or lowerName:find("hat", 1, true) ~= nil end local function removeCharAccessories(char) if not char then return end for _, child in ipairs(char:GetChildren()) do pcall(function() if child:IsA("Accessory") and isHatOrHairAccessory(child) then child:Destroy() end end) end end function F.startRemoveAccessories() removeAccActive = true; S.removeAccessoriesEnabled = true local function bindCharacter(char) if removeAccChildConn then removeAccChildConn:Disconnect(); removeAccChildConn = nil end
removeCharAccessories(char) if char then removeAccChildConn = char.ChildAdded:Connect(function(child) if not removeAccActive or not child:IsA("Accessory") then return end task.defer(function() if child.Parent == char then removeCharAccessories(char) end end) end) end end bindCharacter(LP.Character) if removeAccConn then removeAccConn:Disconnect() end removeAccConn = LP.CharacterAdded:Connect(function(char) task.wait(0.15) bindCharacter(char) end) end function F.stopRemoveAccessories() removeAccActive = false; S.removeAccessoriesEnabled = false
if removeAccConn then removeAccConn:Disconnect(); removeAccConn = nil end if removeAccChildConn then removeAccChildConn:Disconnect(); removeAccChildConn = nil end end local moveProxy = nil function F.ensureProxy() local c = LP.Character if not c then return nil end local root = c:FindFirstChild("HumanoidRootPart") if not root then return nil end if moveProxy and moveProxy.Parent == c then return moveProxy end if moveProxy then moveProxy:Destroy() end
moveProxy = Instance.new("Part"); moveProxy.Name = "CursedHub_MoveProxy"; moveProxy.Size = Vector3.new(1, 1, 1); moveProxy.Transparency = 1; moveProxy.CanCollide = false; moveProxy.Massless = true; moveProxy.Parent = c; local weld = Instance.new("WeldConstraint"); weld.Part0 = root; weld.Part1 = moveProxy; weld.Parent = moveProxy return moveProxy end function F.destroyProxy() if moveProxy then moveProxy:Destroy(); moveProxy = nil end end local infJumpEnabled = false; local holdInfJumpConn = nil; local infJumpInputConns = {}; local INF_JUMP_POWER = 55 local function applyJumpVel(root, y)
if not root or not root.Parent then return end pcall(function() local cv = root.AssemblyLinearVelocity root.AssemblyLinearVelocity = Vector3.new(cv.X, y, cv.Z) end) end local function manualJumpBoost(boost) if not infJumpEnabled then return end if (S.infJumpMode or "hold") ~= "manual" then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart") if root then applyJumpVel(root, boost or INF_JUMP_POWER) end end local function startHoldInfJump() if holdInfJumpConn then return end holdInfJumpConn = RunService.Heartbeat:Connect(function()
if not infJumpEnabled then return end if (S.infJumpMode or "hold") ~= "hold" then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart"); local hum = char:FindFirstChildOfClass("Humanoid") if not root or not hum then return end local isJumpHeld = false pcall(function() isJumpHeld = UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.ButtonA) or (hum.Jump == true) end) local cv = root.AssemblyLinearVelocity if isJumpHeld and cv.Y < 35 then applyJumpVel(root, INF_JUMP_POWER) end cv = root.AssemblyLinearVelocity
if cv.Y < -120 then applyJumpVel(root, -120) end end) end local function stopHoldInfJump() if holdInfJumpConn then pcall(function() holdInfJumpConn:Disconnect() end) holdInfJumpConn = nil end end function F.startInfJump() for _, c in ipairs(infJumpInputConns) do pcall(function() c:Disconnect() end) end infJumpInputConns = {}; stopHoldInfJump() table.insert(infJumpInputConns, UIS.JumpRequest:Connect(function() if not infJumpEnabled then return end if (S.infJumpMode or "hold") == "manual" then manualJumpBoost(50) end end))
table.insert(infJumpInputConns, UIS.InputBegan:Connect(function(input, gp) if gp or UIS:GetFocusedTextBox() then return end if not infJumpEnabled then return end if input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.ButtonA then if (S.infJumpMode or "hold") == "manual" then manualJumpBoost(50) end end end)) if (S.infJumpMode or "hold") == "hold" then startHoldInfJump() end end function F.stopInfJump() stopHoldInfJump() for _, c in ipairs(infJumpInputConns) do pcall(function() c:Disconnect() end) end infJumpInputConns = {} end function F.setInfJumpMode(mode)
mode = (mode == "manual") and "manual" or "hold"; S.infJumpMode = mode if infJumpEnabled then F.startInfJump() else stopHoldInfJump() end end local mirrorTPPreviousY = {}; local mirrorTPLastTeleport = 0; local mirrorTPConn = nil local function mirrorTPAimbotActive() return (aimbotEnabled == true) or (tpBatEnabled == true) or (S.autoBatEnabled == true) or (_G.MirrorNormalAimbotOn == true) or (_G.MirrorAntiBypassAimbotOn == true) or (_G.MirrorAntiDesyncAimbotOn == true) or (F.isAimbotBatV2On and F.isAimbotBatV2On() == true) end local MIRROR_TP_DROP_THRESHOLD = 3; local MIRROR_TP_DOWN_Y = -7.00 local function mirrorTPTeleportDown()
local character = LP.Character; local root = character and character:FindFirstChild("HumanoidRootPart"); local humanoid = character and character:FindFirstChildOfClass("Humanoid") if not root or not humanoid or humanoid.Health <= 0 then return end local now = tick() if now - (mirrorTPLastTeleport or 0) < 0.08 then return end mirrorTPLastTeleport = now; local _, yaw = root.CFrame:ToEulerAnglesYXZ(); root.CFrame = CFrame.new(root.Position.X, MIRROR_TP_DOWN_Y, root.Position.Z) * CFrame.Angles(0, yaw, 0); root.Velocity = Vector3.zero
pcall(function() root.AssemblyLinearVelocity = Vector3.zero end) end function F.startMirrorTPDown() if mirrorTPConn then return end S.mirrorTPDownEnabled = true _G.MirrorSetTPDown = function(enabled) S.mirrorTPDownEnabled = enabled == true if not S.mirrorTPDownEnabled then mirrorTPPreviousY = {} end end mirrorTPConn = RunService.Heartbeat:Connect(function() if not S.mirrorTPDownEnabled then return end if not mirrorTPAimbotActive() then if next(mirrorTPPreviousY) then mirrorTPPreviousY = {} end return end for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then
local tr = plr.Character:FindFirstChild("HumanoidRootPart") if tr then local currentY = tr.Position.Y; local previousY = mirrorTPPreviousY[plr.UserId] if previousY and (previousY - currentY) >= MIRROR_TP_DROP_THRESHOLD then pcall(mirrorTPTeleportDown); mirrorTPPreviousY = {} return end mirrorTPPreviousY[plr.UserId] = currentY end end end end) end function F.stopMirrorTPDown() S.mirrorTPDownEnabled = false if mirrorTPConn then pcall(function() mirrorTPConn:Disconnect() end) mirrorTPConn = nil end mirrorTPPreviousY = {} end function F.startFloat() end function F.stopFloat() end
function F.setFloat(on) end function F.toggleFloat() end function F.getFloatSpeed() return 0 end function F.setFloatModeSpeed(v) end function F.cycleFloatMode() return "normal" end function F.setMirrorTPDown(on) if on then F.startMirrorTPDown() else F.stopMirrorTPDown() end if VS.setMirrorTPVisual then VS.setMirrorTPVisual(on == true) end end local aimbotEnabled = false; local tpBatEnabled = false; local tpBatMode = 1; local TP_BAT_KEY = Enum.KeyCode.V; local TP_BAT_CONTROLLER = Enum.KeyCode.ButtonY; local setTPBatVisual, tpBatUIState, tpBatModeLbl = nil, nil, nil
local setAimbotState, setTPBatState, getTPBatMode, findBatTool, getClosestAliveRoot local TP_BAT_MODES local startAimbot, stopAimbot, startTPBat, stopTPBat local function __initAimbotTPBat() 
-- ===== BAT BYPASS (portado do Mayy Hub: engines V1, V2, V3, V4) =====
local PB = { version = "v1", enabled = false, speed = 55, pausedBodyLock = false, engines = {} }
local PB_ORDER = { "v1", "v2", "v3", "v4" }

local function pbSpeed() return math.clamp(tonumber(PB.speed) or 55, 1, 120) end
local function pbAutoSwing() return S.autoSwingEnabled ~= false end

local function pbFindBat()
    local char = LP.Character
    local bp = LP:FindFirstChildOfClass("Backpack")
    for _, container in ipairs({ char, bp }) do
        if container then
            for _, t in ipairs(container:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("bat", 1, true) or n:find("slap", 1, true) then return t end
                end
            end
        end
    end
    return nil
end

local function pbClosest(root)
    local best, bestD = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local r = plr.Character:FindFirstChild("HumanoidRootPart")
            local h = plr.Character:FindFirstChildOfClass("Humanoid")
            if r and h and h.Health > 0 then
                local d = (r.Position - root.Position).Magnitude
                if d < bestD then best, bestD = r, d end
            end
        end
    end
    return best, bestD
end

-- Engine V1 (Bypass aimbot simples)
do
    local conn, lastSwing = nil, 0
    local E = {}
    function E.Stop()
        if conn then conn:Disconnect(); conn = nil end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = true end
    end
    function E.Start()
        E.Stop()
        conn = RunService.RenderStepped:Connect(function()
            local char = LP.Character
            if not char then return end
            local root = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not root or not hum then return end
            hum.AutoRotate = false
            local bat = pbFindBat() or char:FindFirstChildOfClass("Tool")
            if bat and bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end
            local target, dist = pbClosest(root)
            if not target then return end
            local myPos, tPos = root.Position, target.Position
            local flat = Vector3.new(tPos.X - myPos.X, 0, tPos.Z - myPos.Z)
            flat = flat.Magnitude > 0 and flat.Unit or Vector3.zero
            local spd = math.clamp(pbSpeed(), 1, 500)
            local yv = (tPos.Y + 3.7 - myPos.Y) * 19.5
            if hum.FloorMaterial ~= Enum.Material.Air then yv = math.max(yv, 13) end
            yv = math.clamp(yv, -70, 110)
            root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(Vector3.new(flat.X * spd, yv, flat.Z * spd), 0.8)
            if (tPos - myPos).Magnitude > 0.1 then
                local rel = root.CFrame:Inverse() * CFrame.lookAt(myPos, tPos)
                local rx, ry, rz = rel:ToEulerAnglesXYZ()
                root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(
                    math.clamp(rx, -2.5, 2.5) * 42,
                    math.clamp(ry, -2.5, 2.5) * 42,
                    math.clamp(rz, -2.5, 2.5) * 42
                ))
            end
            if dist <= 8 and bat and bat.Parent == char and tick() - lastSwing > 0.1 then
                lastSwing = tick()
                pcall(function() bat:Activate() end)
            end
        end)
    end
    function E.IsEnabled() return conn ~= nil end
    PB.engines.v1 = E
end

-- Engine V2 (LinearVelocity + predicao)
do
    local D = { enabled = false, conn = nil, predCache = {}, moverName = "Blast_AimbotV2_LV", attachName = "Blast_AimbotV2_Att", minForce = 1000000, maxForce = 50000000 }
    local E = {}
    local function myParts()
        local char = LP.Character
        if not char then return nil, nil end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return nil, nil end
        return root, hum
    end
    local function nearestRoot(pos)
        local best, bestD = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP then
                local ch = plr.Character
                local r = ch and ch:FindFirstChild("HumanoidRootPart")
                local h = ch and ch:FindFirstChildOfClass("Humanoid")
                if r and h and h.Health > 0 then
                    local d = (r.Position - pos).Magnitude
                    if d < bestD then best, bestD = r, d end
                end
            end
        end
        return best
    end
    local function clearMover(root)
        if not root then return end
        local lv = root:FindFirstChild(D.moverName)
        local at = root:FindFirstChild(D.attachName)
        if lv and lv:IsA("LinearVelocity") then lv:Destroy() end
        if at and at:IsA("Attachment") then at:Destroy() end
    end
    local function getMover(root, speed)
        local at = root:FindFirstChild(D.attachName)
        if not at or not at:IsA("Attachment") then
            if at then at:Destroy() end
            at = Instance.new("Attachment")
            at.Name = D.attachName
            at.Parent = root
        end
        local lv = root:FindFirstChild(D.moverName)
        if not lv or not lv:IsA("LinearVelocity") then
            if lv then lv:Destroy() end
            lv = Instance.new("LinearVelocity")
            lv.Name = D.moverName
            lv.Attachment0 = at
            lv.RelativeTo = Enum.ActuatorRelativeTo.World
            lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
            lv.ForceLimitsEnabled = true
            lv.ForceLimitMode = Enum.ForceLimitMode.PerAxis
            lv.VectorVelocity = Vector3.zero
            lv.Parent = root
        else
            lv.Attachment0 = at
        end
        local f = math.clamp(root.AssemblyMass * math.max(speed * 220, 6000), D.minForce, D.maxForce)
        lv.MaxAxesForce = Vector3.new(f, f, f)
        lv.Enabled = true
        return lv
    end
    local function driveMover(root, vel, speed, dt)
        local lv = getMover(root, speed)
        local a = 1 - math.exp(-math.max(dt, 0) * 26)
        lv.VectorVelocity = lv.VectorVelocity:Lerp(vel, a)
    end
    local function restore()
        local root, hum = myParts()
        if root then
            clearMover(root)
            root.Anchored = false
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            local look = root.CFrame.LookVector
            local flat = Vector3.new(look.X, 0, look.Z)
            if flat.Magnitude > 0.01 then flat = flat.Unit else flat = Vector3.new(0, 0, -1) end
            root.CFrame = CFrame.lookAt(root.Position, root.Position + flat)
        end
        if hum then
            hum.AutoRotate = true
            hum.PlatformStand = false
            pcall(function() hum:Move(Vector3.zero, false) end)
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
        end
    end
    local function step(dt)
        if not D.enabled then return end
        local root, hum = myParts()
        if not root or not hum then clearMover(root); return end
        local target = nearestRoot(root.Position)
        if not target then
            hum.AutoRotate = true
            root.AssemblyAngularVelocity = Vector3.zero
            clearMover(root)
            return
        end
        local approach = math.clamp(pbSpeed(), 1, 500)
        local now = tick()
        local cache = D.predCache[target]
        local vel = Vector3.zero
        if not cache then
            D.predCache[target] = { pos = target.Position, time = now, vel = Vector3.zero }
        else
            local dtp = math.clamp(now - cache.time, 1 / 120, 0.25)
            local v = (target.Position - cache.pos) / dtp
            if v.Magnitude > 80 then v = v.Unit * 80 end
            cache.vel = cache.vel:Lerp(v, 0.25)
            cache.pos = target.Position
            cache.time = now
            vel = cache.vel
        end
        local lead = math.clamp(vel.Magnitude / 130, 0.05, 0.12)
        local aim = target.Position + vel * lead + Vector3.new(0, 1, 0)
        hum.AutoRotate = false
        local toAim = aim - root.Position
        local flat = Vector3.new(toAim.X, 0, toAim.Z)
        if toAim.Magnitude > 0.01 and flat.Magnitude > 0.01 then
            local yawErr = (math.deg(math.atan2(-flat.X, -flat.Z)) - root.Orientation.Y + 180) % 360 - 180
            local pitchErr = (math.deg(math.atan2(toAim.Y, flat.Magnitude)) - root.Orientation.X + 180) % 360 - 180
            local yawRate = math.clamp(math.rad(yawErr) * 285, -28, 28)
            local pitchRate = math.clamp(math.rad(pitchErr) * 285, -28, 28)
            local rightAxis = Vector3.new(math.cos(math.rad(root.Orientation.Y)), 0, -math.sin(math.rad(root.Orientation.Y)))
            root.AssemblyAngularVelocity = Vector3.new(0, yawRate, 0) + rightAxis * pitchRate
        else
            root.AssemblyAngularVelocity = Vector3.zero
        end
        local chase = aim + Vector3.new(0, 4.75, 0) - root.Position
        local chaseFlat = Vector3.new(chase.X, 0, chase.Z)
        local hv = chaseFlat.Magnitude > 0.1 and chaseFlat.Unit * approach or Vector3.zero
        local vv = math.abs(chase.Y) > 0.1 and Vector3.new(0, math.sign(chase.Y) * 52, 0) or Vector3.new(0, -2, 0)
        driveMover(root, hv + vv, approach, dt)
        if chaseFlat.Magnitude > 0.5 then hum:Move(chaseFlat.Unit, false) end
        if pbAutoSwing() then
            local bat = pbFindBat()
            if bat and bat.Parent == LP.Character then pcall(function() bat:Activate() end) end
        end
    end
    function E.Start()
        if D.enabled then E.Stop() end
        D.enabled = true
        D.predCache = {}
        local root, hum = myParts()
        if hum then
            local bat = pbFindBat()
            if bat and bat.Parent ~= LP.Character then pcall(function() hum:EquipTool(bat) end) end
        end
        clearMover(root)
        D.conn = RunService.RenderStepped:Connect(step)
    end
    function E.Stop()
        if not D.enabled and not D.conn then return end
        D.enabled = false
        if D.conn then D.conn:Disconnect(); D.conn = nil end
        restore()
        D.predCache = {}
    end
    function E.IsEnabled() return D.enabled end
    PB.engines.v2 = E
end

-- Engines V3 e V4 (predicao com ping, aceleracao e gravidade)
local function pbMakePredictive()
    local E = { Enabled = false, Connection = nil }
    local Z = {}
    local CFG = {
        FOLLOW_SPEED = 55, ACTIVATE_DISTANCE = 13, MIN_FOLLOW_DISTANCE = 1,
        PREDICTION_TIME = 0.22, PREDICT_AHEAD = 3, MAX_VELOCITY_CHANGE = 150,
        VELOCITY_SMOOTHING = 0.2, MAX_HORIZONTAL_VELOCITY = 80, SERVER_TICKRATE = 1 / 60,
        MIN_PING_COMPENSATION = 0.03, MAX_PING_COMPENSATION = 0.25,
        ACCELERATION_PREDICTION_WEIGHT = 0.3, DIRECTION_CHANGE_DETECTION_TIME = 0.12,
        QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5, GRAVITY = 196.2, AIR_CONTROL_FACTOR = 0.8,
        MIN_AIRBORNE_TIME = 0.08,
    }
    local function avg(list)
        if #list == 0 then return Vector3.zero end
        local total = Vector3.zero
        for _, v in ipairs(list) do total += v end
        return total / #list
    end
    local function push(list, value, maximum)
        table.insert(list, value)
        if #list > maximum then table.remove(list, 1) end
    end
    local function resetTarget()
        Z.targetPlayer = nil
        Z.lastTargetPos = nil
        Z.targetVelocity = Vector3.zero
        Z.smoothedVelocity = Vector3.zero
        Z.velocityHistory = {}
        Z.accelerationHistory = {}
        Z.aerialVelocityHistory = {}
        Z.previousDirection = nil
        Z.airborneTime = 0
    end
    resetTarget()
    Z.lastDirectionChangeTime = 0
    Z.lastActivationTime = 0
    Z.currentPing = 0.1
    Z.realPingMs = 0
    local function closestPlayer(root)
        local best, bestD = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                local r = plr.Character:FindFirstChild("HumanoidRootPart")
                local h = plr.Character:FindFirstChildOfClass("Humanoid")
                if r and h and h.Health > 0 then
                    local d = (root.Position - r.Position).Magnitude
                    if d < bestD then best, bestD = plr, d end
                end
            end
        end
        return best
    end
    local function rotate(root, direction)
        if direction.Magnitude < 0.01 then return end
        local axis = root.CFrame.LookVector:Cross(direction.Unit)
        local angle = math.asin(math.clamp(axis.Magnitude, -1, 1))
        root.AssemblyAngularVelocity = axis.Magnitude > 0.1 and axis.Unit * angle * 80 or Vector3.zero
    end
    local function updatePing()
        local ok, value = pcall(function()
            return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if ok and type(value) == "number" then Z.realPingMs = math.floor(value) end
        Z.currentPing = math.clamp(Z.realPingMs / 1000, CFG.MIN_PING_COMPENSATION, CFG.MAX_PING_COMPENSATION)
    end
    function E.Stop()
        E.Enabled = false
        if E.Connection then E.Connection:Disconnect(); E.Connection = nil end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if hum then hum.AutoRotate = true end
        if root then root.AssemblyAngularVelocity = Vector3.zero end
        resetTarget()
        Z.lastActivationTime = 0
    end
    function E.Start()
        if E.Connection then return end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not hum or not root then return end
        E.Enabled = true
        hum.AutoRotate = false
        local tool0 = pbFindBat()
        if tool0 and tool0.Parent ~= char then pcall(function() hum:EquipTool(tool0) end) end
        task.spawn(function()
            while E.Enabled do pcall(updatePing); task.wait(0.5) end
        end)
        E.Connection = RunService.RenderStepped:Connect(function(dt)
            if not E.Enabled then E.Stop(); return end
            CFG.FOLLOW_SPEED = math.clamp(pbSpeed(), 1, 500)
            local cChar = LP.Character
            local cRoot = cChar and cChar:FindFirstChild("HumanoidRootPart")
            local cHum = cChar and cChar:FindFirstChildOfClass("Humanoid")
            if not cRoot or not cHum or cHum.Health <= 0 then return end
            cHum.AutoRotate = false
            local tool = cChar:FindFirstChildOfClass("Tool") or pbFindBat()
            if tool and tool.Parent ~= cChar then pcall(function() cHum:EquipTool(tool) end) end
            Z.targetPlayer = closestPlayer(cRoot)
            local tChar = Z.targetPlayer and Z.targetPlayer.Character
            local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
            local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
            if not tRoot or not tHum or tHum.Health <= 0 then resetTarget(); return end
            local targetPos = tRoot.Position
            local safeDt = math.max(dt, 1 / 240)
            if Z.lastTargetPos then
                local raw = (targetPos - Z.lastTargetPos) / safeDt
                local delta = raw - Z.targetVelocity
                if delta.Magnitude > CFG.MAX_VELOCITY_CHANGE then
                    raw = Z.targetVelocity + delta.Unit * CFG.MAX_VELOCITY_CHANGE
                end
                local horiz = Vector3.new(raw.X, 0, raw.Z)
                if horiz.Magnitude > CFG.MAX_HORIZONTAL_VELOCITY then
                    horiz = horiz.Unit * CFG.MAX_HORIZONTAL_VELOCITY
                    raw = Vector3.new(horiz.X, raw.Y, horiz.Z)
                end
                push(Z.accelerationHistory, (raw - Z.targetVelocity) / safeDt, 4)
                push(Z.velocityHistory, raw, 8)
                Z.targetVelocity = raw
                Z.smoothedVelocity = Z.smoothedVelocity:Lerp(raw, CFG.VELOCITY_SMOOTHING)
            end
            Z.lastTargetPos = targetPos
            local airborne = tHum.FloorMaterial == Enum.Material.Air
            Z.airborneTime = airborne and (Z.airborneTime + safeDt) or 0
            if airborne and Z.airborneTime >= CFG.MIN_AIRBORNE_TIME then
                push(Z.aerialVelocityHistory, Z.targetVelocity, 6)
            elseif not airborne then
                Z.aerialVelocityHistory = {}
            end
            local predVel = Z.smoothedVelocity
            if airborne and #Z.aerialVelocityHistory > 0 then
                local aerial = avg(Z.aerialVelocityHistory)
                predVel = Vector3.new(aerial.X, Z.targetVelocity.Y, aerial.Z) * CFG.AIR_CONTROL_FACTOR
            end
            local quickTurn = false
            local hv = Vector3.new(Z.targetVelocity.X, 0, Z.targetVelocity.Z)
            if hv.Magnitude > 5 then
                local dir = hv.Unit
                if Z.previousDirection and Z.previousDirection:Dot(dir) < 0.5 then
                    quickTurn = tick() - Z.lastDirectionChangeTime < CFG.DIRECTION_CHANGE_DETECTION_TIME
                    Z.lastDirectionChangeTime = tick()
                end
                Z.previousDirection = dir
            end
            local serverDelay = Z.currentPing + CFG.SERVER_TICKRATE
            if quickTurn then serverDelay *= CFG.QUICK_DIRECTION_CHANGE_MULTIPLIER end
            local predicted = targetPos + predVel * serverDelay
                + avg(Z.accelerationHistory) * CFG.ACCELERATION_PREDICTION_WEIGHT * serverDelay * serverDelay * 0.5
            local leadTime = CFG.PREDICTION_TIME * 1.1
            if airborne then
                predicted += predVel * leadTime + Vector3.new(0, -0.5 * CFG.GRAVITY * leadTime * leadTime, 0)
            else
                predicted += predVel * leadTime
            end
            local flatPred = Vector3.new(predVel.X, 0, predVel.Z)
            if flatPred.Magnitude > 1 then predicted += flatPred.Unit * CFG.PREDICT_AHEAD end
            local toTarget = predicted - cRoot.Position
            rotate(cRoot, toTarget)
            local inRange = (targetPos - cRoot.Position).Magnitude <= CFG.ACTIVATE_DISTANCE
            if inRange and tick() - Z.lastActivationTime >= 0.3 then
                if tool then pcall(function() tool:Activate() end) end
                Z.lastActivationTime = tick()
            end
            if toTarget.Magnitude > CFG.MIN_FOLLOW_DISTANCE then
                cRoot.AssemblyLinearVelocity = toTarget.Unit * CFG.FOLLOW_SPEED
            else
                cRoot.AssemblyLinearVelocity = Vector3.new(0, cRoot.AssemblyLinearVelocity.Y * 0.5, 0)
            end
        end)
    end
    function E.IsEnabled() return E.Enabled == true and E.Connection ~= nil end
    return E
end
PB.engines.v3 = pbMakePredictive()
PB.engines.v4 = pbMakePredictive()

local function pbStopAll()
    for _, key in ipairs(PB_ORDER) do
        local e = PB.engines[key]
        if e and e.Stop then pcall(e.Stop) end
    end
end

local function pbNormalizeVersion(v)
    local map = { v1 = "v1", v2 = "v2", v3 = "v3", v4 = "v4", V1 = "v1", V2 = "v2", V3 = "v3", V4 = "v4",
        ["Version 1"] = "v1", ["Version 2"] = "v2", Rival = "v1", Bless = "v2" }
    return map[v] or map[tostring(v)] or "v1"
end

local function batBypassStop()
    pbStopAll()
    PB.enabled = false
    if PB.pausedBodyLock then
        PB.pausedBodyLock = false
        pcall(function()
            if S._bodyLockPausedByCombat and not tpBatEnabled and not aimbotEnabled and K7 and K7.startBodyLock then
                S._bodyLockPausedByCombat = false
                K7.startBodyLock()
                if VS and VS.setBodyLockVisual then VS.setBodyLockVisual(true) end
            end
        end)
    end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then pcall(function() hum.AutoRotate = true end) end
    if S.batV2SetVisual then pcall(function() S.batV2SetVisual(false) end) end
end

local function batBypassStart()
    pcall(function() if tpBatEnabled and stopTPBat then stopTPBat() end end)
    pcall(function() if aimbotEnabled and stopAimbot then stopAimbot() end end)
    pcall(function() if VS and VS.setAimbotVisual then VS.setAimbotVisual(false) end end)
    pcall(function() if VS and VS.setTPBatVisual then VS.setTPBatVisual(false) end end)
    pcall(function() if S.autoBatEnabled and S.disableAutoBat then S.disableAutoBat() end end)
    pcall(function() if F.stopAimbotBypassAntiBat then F.stopAimbotBypassAntiBat() end end)
    if S.autoLeftEnabled then
        S.autoLeftEnabled = false
        pcall(function() if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end end)
        pcall(function() if F.stopAutoLeft then F.stopAutoLeft() end end)
    end
    if S.autoRightEnabled then
        S.autoRightEnabled = false
        pcall(function() if S.autoRightSetVisual then S.autoRightSetVisual(false) end end)
        pcall(function() if F.stopAutoRight then F.stopAutoRight() end end)
    end
    pcall(function()
        if K7 and K7.bodyLockEnabled then
            S._bodyLockPausedByCombat = true
            PB.pausedBodyLock = true
            if K7.stopBodyLock then K7.stopBodyLock() end
            if VS and VS.setBodyLockVisual then VS.setBodyLockVisual(false) end
        end
    end)
    pbStopAll()
    local engine = PB.engines[PB.version] or PB.engines.v1
    local ok = pcall(engine.Start)
    if not ok or not engine.IsEnabled() then
        batBypassStop()
        return false
    end
    PB.enabled = true
    if S.batV2SetVisual then pcall(function() S.batV2SetVisual(true) end) end
    return true
end

F.startAimbotBatV2 = batBypassStart
F.stopAimbotBatV2 = batBypassStop
F.isAimbotBatV2On = function() return PB.enabled == true end
F.toggleAimbotBatV2 = function()
    if PB.enabled then batBypassStop() else batBypassStart() end
    if S.batV2SetVisual then pcall(function() S.batV2SetVisual(PB.enabled == true) end) end
    if _G._VersincRefreshMobileStates then pcall(_G._VersincRefreshMobileStates) end
    if F.saveConfig then pcall(function() F.saveConfig() end) end
end
F.getBatBypassVersion = function() return string.upper(PB.version) end
F.setBatBypassVersion = function(v)
    local nv = pbNormalizeVersion(v)
    local was = PB.enabled
    if was then batBypassStop() end
    PB.version = nv
    if S.refreshBatBypassVersion then pcall(S.refreshBatBypassVersion, string.upper(nv)) end
    if was then return batBypassStart() end
    return true
end
F.cycleBatBypassVersion = function(d)
    local idx = 1
    for i, key in ipairs(PB_ORDER) do if key == PB.version then idx = i break end end
    idx = ((idx - 1 + (tonumber(d) or 1)) % #PB_ORDER) + 1
    F.setBatBypassVersion(PB_ORDER[idx])
    return string.upper(PB.version)
end
F.getBatBypassSpeed = function() return PB.speed end
F.setBatBypassSpeed = function(v)
    PB.speed = math.clamp(tonumber(v) or 55, 1, 120)
    return PB.speed
end

-- Aimbot V2 antigo removido: stubs mantidos so para compatibilidade com o resto do script
F.startAimbotV2 = function() if setAimbotState then setAimbotState(true) end end
F.stopAimbotV2 = function() end
F.isAimbotV2On = function() return false end
F.setAimbotV2State = function(on) if setAimbotState then setAimbotState(on == true) end end
F.toggleAimbotV2 = function() if setAimbotState then setAimbotState(not aimbotEnabled) end end
aimbotEnabled = false; local aimbotConn = nil; tpBatEnabled = false; local aimbotSwingCooldown = false; local AIMBOT_SPEED = 63; local AIMBOT_VERT_SPEED = 52; local AIMBOT_DISTANCE = -2.8; local AIMBOT_HEIGHT = 4.75; local AIMBOT_V_OFFSET = 1; local AIMBOT_MAX_TURN_RATE = 28; local AIMBOT_SWING_DIST = 5; local AIMBOT_SWING_CD = 0.3; local _aimbotLastSwing = 0 findBatTool = function()
local char = LP.Character if not char then return nil end for _, t in ipairs(char:GetChildren()) do if t:IsA("Tool") and (t.Name:lower():find("bat") or t.Name:lower():find("slap")) then return t end end local bp = LP:FindFirstChild("Backpack") or LP:FindFirstChildOfClass("Backpack") if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") and (t.Name:lower():find("bat") or t.Name:lower():find("slap")) then return t end end end return nil end local function swingBatTool() if aimbotSwingCooldown then return end aimbotSwingCooldown = true pcall(function() local bat = findBatTool()
local char = LP.Character if not bat or not char then return end local hum = char:FindFirstChildOfClass("Humanoid") if bat.Parent ~= char and hum then pcall(function() hum:EquipTool(bat) end) end local remote = bat:FindFirstChildOfClass("RemoteEvent") if remote then pcall(function() remote:FireServer() end) else pcall(function() bat:Activate() end) end end) task.delay(0.09, function() aimbotSwingCooldown = false end) end local _closestCache, _closestCacheAt = nil, 0 getClosestAliveRoot = function() local now = os.clock(); local ttl = _IS_MOBILE and 0.07 or 0.025
if _closestCache and (now - _closestCacheAt) < ttl then if _closestCache.Parent then return _closestCache end end local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not root then return nil end local closest, minDist = nil, math.huge for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then local tRoot = plr.Character:FindFirstChild("HumanoidRootPart"); local hum = plr.Character:FindFirstChildOfClass("Humanoid") if tRoot and hum and hum.Health > 0 then local d = (tRoot.Position - root.Position).Magnitude if d < minDist then
minDist = d; closest = tRoot end end end end _closestCache, _closestCacheAt = closest, now return closest end

-- ===== BAT AIMBOT (portado do Mayy Hub: startAimbotAdapt / stopAimbotAdapt) =====
local BAT_AIMBOT_SPEED = 58
local _aimbotPrevAutoRotate = nil
local function _aimbotIsBat(tool)
    if not tool then return false end
    local n = tool.Name:lower()
    return n:find("bat", 1, true) ~= nil or n:find("slap", 1, true) ~= nil
end
local function _aimbotTrySwing(char, hum)
    pcall(function()
        local held = char:FindFirstChildOfClass("Tool")
        if held and not _aimbotIsBat(held) then return end
        local bat = findBatTool and findBatTool() or nil
        if not bat then return end
        if bat.Parent ~= char and hum then pcall(function() hum:EquipTool(bat) end) end
        pcall(function() bat:Activate() end)
    end)
end
startAimbot = function()
    if aimbotConn then return end
    if tpBatEnabled then return end
    pcall(function()
        if K7 and K7.bodyLockEnabled then
            S._bodyLockPausedByCombat = true
            if K7.stopBodyLock then K7.stopBodyLock() end
            if VS and VS.setBodyLockVisual then VS.setBodyLockVisual(false) end
        end
    end)

    local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum0 and _aimbotPrevAutoRotate == nil then _aimbotPrevAutoRotate = hum0.AutoRotate end
    aimbotEnabled = true

    local target, lastScan = nil, 0
    aimbotConn = RunService.Heartbeat:Connect(function()
        if S.dropActive or _G.IsDropping then return end
        if not aimbotEnabled then return end
        if tpBatEnabled then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not char or not root or not hum or hum.Health <= 0 then return end

        if not char:FindFirstChildOfClass("Tool") then
            local bat = findBatTool and findBatTool() or nil
            if bat then pcall(function() hum:EquipTool(bat) end) end
        end

        local now = tick()
        if now - lastScan > 0.1 or not target or not target.Parent then
            lastScan = now
            target = getClosestAliveRoot and getClosestAliveRoot() or nil
        else
            local th = target.Parent and target.Parent:FindFirstChildOfClass("Humanoid")
            if not th or th.Health <= 0 then target = nil end
        end
        if not target then
            hum.AutoRotate = true
            root.AssemblyAngularVelocity = Vector3.zero
            return
        end
        hum.AutoRotate = false

        local tVel, myPos, tPos = target.AssemblyLinearVelocity, root.Position, target.Position
        local lead = tPos + tVel * 0.14 + target.CFrame.LookVector * 0.3
        local toLead = lead - myPos
        local flat = Vector3.new(toLead.X, 0, toLead.Z)
        if flat.Magnitude > 0.01 then flat = flat.Unit else flat = Vector3.new(0, 0, 1) end

        local speed, targetY = BAT_AIMBOT_SPEED, tPos.Y + 3.7
        local vy = (targetY - myPos.Y) * 19.5 + tVel.Y * 0.8
        if hum.FloorMaterial ~= Enum.Material.Air then vy = math.max(vy, 13) end
        vy = math.clamp(vy, -70, 110)
        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(Vector3.new(flat.X * speed, vy, flat.Z * speed), 0.8)

        local k = math.clamp(tVel.Magnitude / 150, 0.05, 0.2)
        local aimAt = tPos + tVel * k
        if (aimAt - myPos).Magnitude > 0.1 then
            local goal = CFrame.lookAt(myPos, aimAt)
            local rx, ry, rz = (root.CFrame:Inverse() * goal):ToEulerAnglesXYZ()
            root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(
                math.clamp(rx, -2.5, 2.5) * 42,
                math.clamp(ry, -2.5, 2.5) * 42,
                math.clamp(rz, -2.5, 2.5) * 42
            ))
        end

        _aimbotTrySwing(char, hum)
    end)
end
stopAimbot = function()
    aimbotEnabled = false
    if aimbotConn then aimbotConn:Disconnect(); aimbotConn = nil end
    if not tpBatEnabled then
        local c = LP.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        local hum2 = c and c:FindFirstChildOfClass("Humanoid")
        if root then
            root.AssemblyLinearVelocity = root.AssemblyLinearVelocity * 0.3
            root.AssemblyAngularVelocity = Vector3.zero
        end
        if hum2 then
            hum2.AutoRotate = (_aimbotPrevAutoRotate == nil) and true or _aimbotPrevAutoRotate
            hum2.PlatformStand = false
        end
    end
    _aimbotPrevAutoRotate = nil
    aimbotSwingCooldown = false
    pcall(function()
        if S._bodyLockPausedByCombat and not tpBatEnabled and not (F.isAimbotBatV2On and F.isAimbotBatV2On()) and K7 and K7.startBodyLock then
            S._bodyLockPausedByCombat = false
            K7.startBodyLock()
            if VS and VS.setBodyLockVisual then VS.setBodyLockVisual(true) end
        end
    end)
end
setAimbotState = function(on)
 S.aimbotMode = 1
 if on then
  pcall(function() if F.stopAimbotBatV2 then F.stopAimbotBatV2() end end)
  pcall(function() if F.stopAimbotBypassAntiBat then F.stopAimbotBypassAntiBat() end end)
  startAimbot()
 else
  pcall(function() if stopAimbot then stopAimbot() end end)
 end
 if VS.setAimbotVisual then VS.setAimbotVisual(aimbotEnabled == true) end
 if _G._VersincRefreshMobileStates then pcall(_G._VersincRefreshMobileStates) end
 if F.saveConfig then pcall(function() F.saveConfig(true) end) end
end
F.setAimbotMode = function(mode)
 S.aimbotMode = 1
end
local function isAimbotAnyOn() return aimbotEnabled == true or (F.isAimbotBatV2On and F.isAimbotBatV2On() == true) end local tpBatConn, tpBatSwingCd, tpBatWasAimbot = nil, false, false TP_BAT_MODES = { [1] = { name = "V1", speed = 110, height = 1.1, hitDist = 15, doTP = true, sureHit = true }, }
tpBatMode = 1
 getTPBatMode = function() return TP_BAT_MODES[tpBatMode] or TP_BAT_MODES[1] end local function tpBatSwing() if tpBatSwingCd then return end if S.autoSwingEnabled == false then return end tpBatSwingCd = true task.delay(0.02, function() tpBatSwingCd = false end) pcall(function() local char = LP.Character if not char then return end
local hum = char:FindFirstChildOfClass("Humanoid"); local bat = findBatTool and findBatTool() or nil if not bat then for _, t in ipairs(char:GetChildren()) do if t:IsA("Tool") then local n = t.Name:lower() if n:find("bat") or n:find("slap") or n:find("glove") then bat = t; break end end end end if not bat then local bp = LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack") if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then local n = t.Name:lower() if n:find("bat") or n:find("slap") or n:find("glove") then bat = t; break end end end end end
if not bat or not hum then return end if bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end for _ = 1, 3 do pcall(function() bat:Activate() end) local remote = bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildWhichIsA("RemoteEvent") if remote then pcall(function() remote:FireServer() end) end end local rf0 = bat:FindFirstChildWhichIsA("RemoteFunction") if rf0 then pcall(function() rf0:InvokeServer() end) end end) end local function tpBatAntiDie(char, hum) pcall(function() hum.MaxHealth = math.max(hum.MaxHealth, 100) hum.Health = hum.MaxHealth; hum.BreakJointsOnDeath = false; hum.RequiresNeck = false; hum.PlatformStand = false; hum.Sit = false pcall(function()
hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false); hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false); hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false) end) local st = hum:GetState() if st == Enum.HumanoidStateType.Dead or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then hum:ChangeState(Enum.HumanoidStateType.Running) end if not char:FindFirstChild("K7TPBatFF") then
local ff = Instance.new("ForceField"); ff.Name = "K7TPBatFF"; ff.Visible = false; ff.Parent = char end end) end local function tpBatAntiFling(char, root) pcall(function() local maxLin, maxAng = 85, 15 local v = root.AssemblyLinearVelocity if v.Magnitude > maxLin then root.AssemblyLinearVelocity = v.Unit * maxLin end if root.AssemblyAngularVelocity.Magnitude > maxAng then root.AssemblyAngularVelocity = Vector3.zero end for _, p in ipairs(char:GetChildren()) do if p:IsA("BasePart") and p ~= root then if p.AssemblyLinearVelocity.Magnitude > maxLin * 1.1 then
p.AssemblyLinearVelocity = p.AssemblyLinearVelocity.Unit * maxLin end if p.AssemblyAngularVelocity.Magnitude > maxAng then p.AssemblyAngularVelocity = Vector3.zero end end end end) end local function tpBatApplyBypass(root, targetRoot) if not root or not targetRoot then return end pcall(function() if sethiddenproperty then sethiddenproperty(root, "PhysicsRepRootPart", targetRoot) end end) pcall(function() local m = targetRoot.Parent local hum = m and m:FindFirstChildOfClass("Humanoid") if hum then hum:SetStateEnabled(Enum.HumanoidStateType.Physics, true) end end) end
local _tpBatBypassCD = false
local function tpBatBypassSwing() if _tpBatBypassCD then return end if S.autoSwingEnabled == false then return end _tpBatBypassCD = true task.delay(0.015, function() _tpBatBypassCD = false end) pcall(function() local char = LP.Character if not char then return end local hum = char:FindFirstChildOfClass("Humanoid") local bat = findBatTool and findBatTool() or nil if not bat or not hum then return end if bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end for _ = 1, 4 do pcall(function() bat:Activate() end) local ev = bat:FindFirstChildWhichIsA("RemoteEvent") if ev then pcall(function() ev:FireServer() end) end end local rf = bat:FindFirstChildWhichIsA("RemoteFunction") if rf then pcall(function() rf:InvokeServer() end) end end) end
local function tpBatLoopV1() return RunService.Heartbeat:Connect(function() if not tpBatEnabled then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart"); local hum = char:FindFirstChildOfClass("Humanoid") if not root or not hum or hum.Health <= 0 then return end pcall(function() local bat = findBatTool and findBatTool() or nil
if bat and bat.Parent ~= char then hum:EquipTool(bat) end end) tpBatAntiDie(char, hum) local targetRoot = getClosestAliveRoot and getClosestAliveRoot() or nil if not targetRoot or not targetRoot.Parent then return end pcall(function() if sethiddenproperty then sethiddenproperty(root, "PhysicsRepRootPart", targetRoot) end end) local back = targetRoot.CFrame.LookVector
local flatBack = Vector3.new(back.X, 0, back.Z); local offset = (flatBack.Magnitude < 0.05) and Vector3.new(0, 1.1, 1.6) or (Vector3.new(0, 1.1, 0) - flatBack.Unit * 1.6); local targetPos = targetRoot.Position + offset; local dist = (root.Position - targetPos).Magnitude if dist > 3 then root.CFrame = CFrame.new(targetPos, targetRoot.Position); root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero elseif dist > 1.1 then local dir = targetPos - root.Position; local flatDir = Vector3.new(dir.X, 0, dir.Z) if flatDir.Magnitude > 0.05 then
root.AssemblyLinearVelocity = flatDir.Unit * math.min(130, dist * 18) + Vector3.new(0, root.AssemblyLinearVelocity.Y * 0.2, 0) end local flat = Vector3.new(targetRoot.Position.X - root.Position.X, 0, targetRoot.Position.Z - root.Position.Z) if flat.Magnitude > 0.1 then root.CFrame = CFrame.new(root.Position, root.Position + flat.Unit) end else local flat = Vector3.new(targetRoot.Position.X - root.Position.X, 0, targetRoot.Position.Z - root.Position.Z) if flat.Magnitude > 0.1 then root.CFrame = CFrame.new(root.Position, root.Position + flat.Unit) end
local v = root.AssemblyLinearVelocity; root.AssemblyLinearVelocity = Vector3.new(v.X * 0.5, math.max(v.Y, -10), v.Z * 0.5) end pcall(function() local cam = workspace.CurrentCamera if cam then cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position) end end) tpBatApplyBypass(root, targetRoot) tpBatSwing() tpBatBypassSwing() tpBatSwing() tpBatAntiFling(char, root) end) end local _v2StickyTarget = nil
local function tpBatLoopV2()
-- ================= TP BAT V2 (motor Flow/Blod classic - portado e melhorado) =================
local _v2Token = 0
local function getClosestRootV2()
local char = LP.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
if not root then return nil, math.huge end
local closest, minDist = nil, math.huge
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LP and plr.Character then
local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
local hum = plr.Character:FindFirstChildOfClass("Humanoid")
if tRoot and hum and hum.Health > 0 then
local dist = (tRoot.Position - root.Position).Magnitude
if dist < minDist then minDist = dist; closest = tRoot end
end
end
end
return closest, minDist
end
pcall(function()
local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if hum0 then
hum0.AutoRotate = false
pcall(function()
hum0.BreakJointsOnDeath = false
hum0:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
end)
end
end)
-- loop de TP + camera + desync do rep root (roda em paralelo ao chase)
_v2Token = _v2Token + 1
local token = _v2Token
task.spawn(function()
while tpBatEnabled and tpBatMode == 2 and token == _v2Token do
task.wait(0.05)
if not tpBatEnabled or tpBatMode ~= 2 then break end
local ok = pcall(function()
local target = select(1, getClosestRootV2())
if not target then return end
local char = LP.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not hrp then return end
local targetPos = target.Position + Vector3.new(0, 0.9, 0)
if (hrp.Position - targetPos).Magnitude > 8 then
hrp.CFrame = CFrame.new(targetPos)
hrp.AssemblyAngularVelocity = Vector3.zero
end
local cam = workspace.CurrentCamera
if cam then cam.CFrame = CFrame.new(cam.CFrame.Position, target.Position) end
if sethiddenproperty then
pcall(function() sethiddenproperty(hrp, "PhysicsRepRootPart", target) end)
end
end)
if not ok then task.wait(0.05) end
end
end)
-- chase loop (RenderStepped): velocidade + altura + giro suave
return RunService.RenderStepped:Connect(function()
if not tpBatEnabled or tpBatMode ~= 2 then return end
local char = LP.Character
if not char then return end
local root = char:FindFirstChild("HumanoidRootPart")
local hum = char:FindFirstChildOfClass("Humanoid")
if not root or not hum or hum.Health <= 0 then return end
if tpBatAntiDie then tpBatAntiDie(char, hum) end
if not char:FindFirstChildOfClass("Tool") then
pcall(function()
local bat = findBatTool and findBatTool() or nil
if bat then hum:EquipTool(bat) end
end)
end
local target, targetDist = getClosestRootV2()
if not target then return end
tpBatApplyBypass(root, target)
local myPos = root.Position
local targetPos = target.Position
local direction = targetPos - myPos
local flatDir = Vector3.new(direction.X, 0, direction.Z)
if flatDir.Magnitude > 0 then flatDir = flatDir.Unit else flatDir = Vector3.zero end
local chaseSpeed = 58
local desiredHeight = targetPos.Y + 3.7
local yVel = (desiredHeight - myPos.Y) * 19.5
if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
yVel = math.clamp(yVel, -70, 110)
local desiredVel = Vector3.new(flatDir.X * chaseSpeed, yVel, flatDir.Z * chaseSpeed)
root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)
local toTarget = targetPos - myPos
if toTarget.Magnitude > 0.1 then
local goalCF = CFrame.lookAt(myPos, targetPos)
local diffCF = root.CFrame:Inverse() * goalCF
local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
rx = math.clamp(rx, -2.5, 2.5)
ry = math.clamp(ry, -2.5, 2.5)
rz = math.clamp(rz, -2.5, 2.5)
root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42))
end
if targetDist <= 13 then tpBatSwing() tpBatBypassSwing() end
end)
end
local function tpBatLoopV3() local sureCD = false local function sureHitSwing() if S.autoSwingEnabled == false then return end if sureCD then return end sureCD = true pcall(function() local bat = findBatTool and findBatTool() or nil local char = LP.Character if not bat or not char then return end local hum = char:FindFirstChildOfClass("Humanoid") if bat.Parent ~= char and hum then
pcall(function() hum:EquipTool(bat) end) end for _ = 1, 3 do pcall(function() bat:Activate() end) local ev = bat:FindFirstChildWhichIsA("RemoteEvent") if ev then pcall(function() ev:FireServer() end) end end local rf = bat:FindFirstChildWhichIsA("RemoteFunction") if rf then pcall(function() rf:InvokeServer() end) end end) task.delay(0.045, function() sureCD = false end) end local function camLookFlat() local cam = workspace.CurrentCamera local look if cam then look = cam.CFrame.LookVector else
local c = LP.Character; local r = c and c:FindFirstChild("HumanoidRootPart"); look = r and r.CFrame.LookVector or Vector3.new(0, 0, -1) end local flat = Vector3.new(look.X, 0, look.Z) if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) end return flat.Unit end return RunService.Heartbeat:Connect(function() if not tpBatEnabled then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart"); local hum = char:FindFirstChildOfClass("Humanoid") if not root or not hum or hum.Health <= 0 then return end
if tpBatAntiDie then tpBatAntiDie(char, hum) end pcall(function() local bat = findBatTool and findBatTool() or nil if bat and bat.Parent ~= char then hum:EquipTool(bat) end end) local targetRoot = getClosestAliveRoot and getClosestAliveRoot() or nil if not targetRoot or not targetRoot.Parent then return end pcall(function() if sethiddenproperty then sethiddenproperty(root, "PhysicsRepRootPart", targetRoot) end end) local look = camLookFlat()
local tVel = targetRoot.AssemblyLinearVelocity or Vector3.zero; local pred = targetRoot.Position + Vector3.new(tVel.X, 0, tVel.Z) * 0.08; local standDist = 2.0; local standPos = pred - look * standDist + Vector3.new(0, 0.55, 0); local faceAt = Vector3.new(pred.X, standPos.Y, pred.Z); local goal = CFrame.lookAt(standPos, faceAt); root.CFrame = root.CFrame:Lerp(goal, 0.62); local v = root.AssemblyLinearVelocity; root.AssemblyLinearVelocity = Vector3.new(v.X * 0.35, v.Y, v.Z * 0.35) pcall(function() local cam = workspace.CurrentCamera if cam then
cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position + Vector3.new(0, 0.5, 0)) end end) tpBatApplyBypass(root, targetRoot) sureHitSwing() tpBatBypassSwing() if tpBatAntiFling then tpBatAntiFling(char, root) end end) end startTPBat = function() pcall(function() if F.stopAimbotBatV2 then F.stopAimbotBatV2() end end) if tpBatConn then pcall(function() tpBatConn:Disconnect() end) tpBatConn = nil end tpBatEnabled = true if tpBatMode ~= 1 and tpBatMode ~= 2 and tpBatMode ~= 3 then tpBatMode = 1 end pcall(function() if K7 and K7.bodyLockEnabled then S._bodyLockPausedByCombat = true if K7.stopBodyLock then K7.stopBodyLock() end end end) if aimbotEnabled or (S.antiBatBypassEnabled == true) then
tpBatWasAimbot = true pcall(function() if stopAimbot then stopAimbot() end end) pcall(function() if F.stopAimbotBypassAntiBat then F.stopAimbotBypassAntiBat() end end) else tpBatWasAimbot = false end if S.autoBatEnabled then pcall(function() if S.disableAutoBat then S.disableAutoBat() end end) end pcall(function() if F.destroyProxy then F.destroyProxy() end end) local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") if hum0 then hum0.AutoRotate = false pcall(function() hum0.BreakJointsOnDeath = false hum0:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end) end
tpBatMode = 1 tpBatConn = tpBatLoopV1() if tpBatUIState then tpBatUIState(true) end if VS and VS.setTPBatVisual then pcall(function() VS.setTPBatVisual(true) end) end end stopTPBat = function() tpBatEnabled = false if tpBatConn then pcall(function() tpBatConn:Disconnect() end) tpBatConn = nil end tpBatSwingCd = false; local c = LP.Character; local root = c and c:FindFirstChild("HumanoidRootPart") if root then root.AssemblyAngularVelocity = Vector3.zero pcall(function()
if sethiddenproperty then sethiddenproperty(root, "PhysicsRepRootPart", root) end end) end pcall(function() if c then local ff = c:FindFirstChild("K7TPBatFF") if ff then ff:Destroy() end end end) local hum2 = c and c:FindFirstChildOfClass("Humanoid") if hum2 then hum2.AutoRotate = true pcall(function() hum2.BreakJointsOnDeath = true hum2.RequiresNeck = true; hum2:SetStateEnabled(Enum.HumanoidStateType.Dead, true); hum2:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true); hum2:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true); hum2:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
end) end if tpBatWasAimbot then tpBatWasAimbot = false task.defer(function() if not tpBatEnabled and setAimbotState then setAimbotState(true) if VS and VS.setAimbotVisual then pcall(function() VS.setAimbotVisual(true) end) end end end) end if tpBatUIState then tpBatUIState(false) end if VS and VS.setTPBatVisual then pcall(function() VS.setTPBatVisual(false) end) end task.defer(function() pcall(function() if S._bodyLockPausedByCombat and not aimbotEnabled and not tpBatEnabled and K7 and K7.startBodyLock then S._bodyLockPausedByCombat = false; K7.startBodyLock()
if VS and VS.setBodyLockVisual then VS.setBodyLockVisual(true) end end end) end) end setTPBatState = function(on) if on then startTPBat() else stopTPBat() end end local antiBatBypassLockEnabled = false; local AceAntiBypassAimbot = { conn = nil, swingCooldown = false, prevAutoRotate = nil }; local AceAntiBypassAimbotSpeed = 58; local AceAntiBypassLaggerAimbotSpeed = 40 local function GetAntiBypassAimbotSpeed() if S.laggerToggled then return tonumber(AceAntiBypassLaggerAimbotSpeed) or 40 end return tonumber(AceAntiBypassAimbotSpeed) or 58 end local function AntiBypassGetClosest()
local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not root then return nil, math.huge end local closest, minDist = nil, math.huge for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then local tRoot = plr.Character:FindFirstChild("HumanoidRootPart"); local hum = plr.Character:FindFirstChildOfClass("Humanoid") if tRoot and hum and hum.Health > 0 then local dist = (tRoot.Position - root.Position).Magnitude if dist < minDist then minDist = dist; closest = tRoot end end end end return closest, minDist end local function AntiBypassFindBat()
if findBatTool then return findBatTool() end local char = LP.Character if not char then return nil end for _, tool in ipairs(char:GetChildren()) do if tool:IsA("Tool") then local n = tool.Name:lower() if n:find("bat") or n:find("slap") then return tool end end end local bp = LP:FindFirstChild("Backpack") if bp then for _, tool in ipairs(bp:GetChildren()) do if tool:IsA("Tool") then local n = tool.Name:lower() if n:find("bat") or n:find("slap") then return tool end end end end return nil end local function AntiBypassTrySwing() if AceAntiBypassAimbot.swingCooldown then return end
if S.autoSwingEnabled == false then return end AceAntiBypassAimbot.swingCooldown = true pcall(function() local char = LP.Character if not char then return end local bat = AntiBypassFindBat() if not bat then return end local hum = char:FindFirstChildOfClass("Humanoid") if bat.Parent ~= char and hum then pcall(function() hum:EquipTool(bat) end) end pcall(function() bat:Activate() end) local ev = bat:FindFirstChildWhichIsA("RemoteEvent") if ev then pcall(function() ev:FireServer() end) end end) task.delay(0.03, function() AceAntiBypassAimbot.swingCooldown = false end) end
function F.startAimbotBypassAntiBat() pcall(function() if tpBatEnabled and stopTPBat then stopTPBat() end end) pcall(function() if aimbotEnabled and stopAimbot then stopAimbot() end end) pcall(function() if S.autoBatEnabled and S.disableAutoBat then S.disableAutoBat() end end) if AceAntiBypassAimbot.conn then pcall(function() AceAntiBypassAimbot.conn:Disconnect() end) AceAntiBypassAimbot.conn = nil end antiBatBypassLockEnabled = true; S.antiBatBypassEnabled = true; local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") if hum0 then
AceAntiBypassAimbot.prevAutoRotate = hum0.AutoRotate; hum0.AutoRotate = false end pcall(function() F.destroyProxy() end) local bypassTick = 0; local _bpTarget, _bpDist, _bpLastScan = nil, math.huge, 0 AceAntiBypassAimbot.conn = RunService.Heartbeat:Connect(function() if not antiBatBypassLockEnabled then return end bypassTick = bypassTick + 1 if bypassTick % (_IS_MOBILE and 3 or 8) == 0 then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart"); local hum = char:FindFirstChildOfClass("Humanoid")
if not root or not hum then return end if bypassTick % 5 == 0 then local bat = AntiBypassFindBat() if bat and bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end end local now = os.clock() if (now - _bpLastScan) >= (_IS_MOBILE and 0.08 or 0.03) then _bpLastScan = now; _bpTarget, _bpDist = AntiBypassGetClosest() end local target, targetDist = _bpTarget, _bpDist if not target then return end local myPos = root.Position; local targetPos = target.Position; local direction = targetPos - myPos; local flatDir = Vector3.new(direction.X, 0, direction.Z) if flatDir.Magnitude > 0 then
flatDir = flatDir.Unit else flatDir = Vector3.zero end local chaseSpeed = GetAntiBypassAimbotSpeed(); local desiredHeight = targetPos.Y + 3.7; local yVel = (desiredHeight - myPos.Y) * 19.5 if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end yVel = math.clamp(yVel, -70, 110); local desiredVel = Vector3.new(flatDir.X * chaseSpeed, yVel, flatDir.Z * chaseSpeed); root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8); local toTarget = targetPos - myPos if toTarget.Magnitude > 0.1 then
local goalCF = CFrame.lookAt(myPos, targetPos); local diffCF = root.CFrame:Inverse() * goalCF; local rx, ry, rz = diffCF:ToEulerAnglesXYZ(); rx = math.clamp(rx, -2.5, 2.5); ry = math.clamp(ry, -2.5, 2.5); rz = math.clamp(rz, -2.5, 2.5); root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42)) end if targetDist <= 8 then AntiBypassTrySwing() end end) if VS and VS.setAntiBatBypassVisual then pcall(function() VS.setAntiBatBypassVisual(true) end) end end function F.stopAimbotBypassAntiBat()
antiBatBypassLockEnabled = false; S.antiBatBypassEnabled = false if AceAntiBypassAimbot.conn then pcall(function() AceAntiBypassAimbot.conn:Disconnect() end) AceAntiBypassAimbot.conn = nil end AceAntiBypassAimbot.swingCooldown = false; local c = LP.Character; local root = c and c:FindFirstChild("HumanoidRootPart") if root then pcall(function() root.AssemblyAngularVelocity = Vector3.zero end) end local hum = c and c:FindFirstChildOfClass("Humanoid") if hum then local prev = AceAntiBypassAimbot.prevAutoRotate; hum.AutoRotate = (prev == nil) and true or prev end
AceAntiBypassAimbot.prevAutoRotate = nil if VS and VS.setAntiBatBypassVisual then pcall(function() VS.setAntiBatBypassVisual(false) end) end end end local cursedInstaReset local K7 = { fovEnabled = false, fovValue = 80, lineESPEnabled = false, speedESPEnabled = false, animPackEnabled = false, animPackName = "Tryhard", animPackIndex = 1, headlessEnabled = false, korbloxEnabled = false, bodyLockEnabled = false, bodyLockRadius = 60, medusaResetEnabled = false, currentSkyTheme = "Off", skyThemeIndex = 1, } K7.headIndicator = nil K7.headSpeedConn = nil function K7.updateHeadIndicatorTheme()
local indicator = K7.headIndicator if not indicator then return end local accent = S.themeColor or Color3.fromRGB(245, 245, 247) if indicator.discord then indicator.discord.TextColor3 = accent end if indicator.speed then indicator.speed.TextColor3 = accent end if indicator.divider then indicator.divider.BackgroundColor3 = accent end end function K7.setupHeadIndicator(char) char = char or LP.Character; local head = char and (char:FindFirstChild("Head") or char:WaitForChild("Head", 5)) if not head then return end local old = head:FindFirstChild("PrimeVSHeadIndicator")
if old then old:Destroy() end
local bb = Instance.new("BillboardGui"); bb.Name = "PrimeVSHeadIndicator"; bb.Size = UDim2.new(0, 220, 0, 74); bb.StudsOffset = Vector3.new(0, 2.9, 0); bb.ClipsDescendants = false; bb.LightInfluence = 0; bb.AlwaysOnTop = true; bb.MaxDistance = 600; bb.Adornee = head; bb.Parent = head; local accent = S.themeColor or Color3.fromRGB(245, 245, 247); local discordLbl = Instance.new("TextLabel"); discordLbl.Name = "Discord"; discordLbl.Size = UDim2.new(1, 0, 0, 20); discordLbl.AnchorPoint = Vector2.new(0.5, 0.5); discordLbl.Position = UDim2.new(0.5, 0, 0.34, 0); discordLbl.TextXAlignment = Enum.TextXAlignment.Center; discordLbl.TextYAlignment = Enum.TextYAlignment.Center; discordLbl.TextScaled = false; discordLbl.TextWrapped = false; discordLbl.RichText = false; discordLbl.BackgroundTransparency = 1; discordLbl.Text = "discord.gg/YS8F7fys5x"; discordLbl.TextColor3 = accent; discordLbl.Font = Enum.Font.GothamBold; discordLbl.TextScaled = false; discordLbl.TextSize = 17; discordLbl.TextStrokeTransparency = 0; discordLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); discordLbl.Parent = bb; local divider = Instance.new("Frame"); divider.Name = "Divider"; divider.Size = UDim2.new(0.62, 0, 0, 2); divider.AnchorPoint = Vector2.new(0.5, 0.5); divider.Position = UDim2.new(0.5, 0, 0.5, 0); divider.BackgroundColor3 = accent; divider.BackgroundTransparency = 0.15; divider.BorderSizePixel = 0; divider.ZIndex = 2; divider.Parent = bb; local dividerCorner = Instance.new("UICorner"); dividerCorner.CornerRadius = UDim.new(1, 0); dividerCorner.Parent = divider; local speedLbl = Instance.new("TextLabel"); speedLbl.Name = "Speed"; speedLbl.Size = UDim2.new(1, 0, 0, 20); speedLbl.AnchorPoint = Vector2.new(0.5, 0.5); speedLbl.Position = UDim2.new(0.5, 0, 0.66, 0); speedLbl.TextXAlignment = Enum.TextXAlignment.Center; speedLbl.TextYAlignment = Enum.TextYAlignment.Center; speedLbl.TextScaled = false; speedLbl.TextWrapped = false; speedLbl.BackgroundTransparency = 1; speedLbl.Text = "0.0"; speedLbl.TextColor3 = accent; speedLbl.Font = Enum.Font.GothamBold; speedLbl.TextScaled = false; speedLbl.TextSize = 17; speedLbl.TextStrokeTransparency = 0; speedLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); speedLbl.Parent = bb; K7.headIndicator = { bb = bb, discord = discordLbl, speed = speedLbl, divider = divider }; K7.updateHeadIndicatorTheme()
end function K7.startHeadSpeedUpdates() if K7.headSpeedConn then K7.headSpeedConn:Disconnect() end K7.headSpeedConn = RunService.Heartbeat:Connect(function() local indicator = K7.headIndicator if not indicator or not indicator.bb or not indicator.bb.Parent then return end local char = LP.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart"); local displaySpeed = 0 if S and (S.autoLeftEnabled or S.autoRightEnabled) then local ok, value = pcall(function() return (F and F.getAutoPathSpeed and F.getAutoPathSpeed()) or nil end) if ok and type(value) == "number" then
displaySpeed = value elseif F and F.getActiveMoveSpeed then local ok2, v2 = pcall(F.getActiveMoveSpeed) if ok2 and type(v2) == "number" then displaySpeed = v2 end end elseif F and F.getActiveMoveSpeed then local ok, value = pcall(F.getActiveMoveSpeed) if ok and type(value) == "number" then displaySpeed = value end elseif hrp then local velocity = hrp.AssemblyLinearVelocity; displaySpeed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude end indicator.speed.Text = string.format("%.1f", displaySpeed) end) end local function bindHeadIndicator(char) task.spawn(function() task.wait(0.25)
K7.setupHeadIndicator(char); K7.startHeadSpeedUpdates() end) end bindHeadIndicator(LP.Character); LP.CharacterAdded:Connect(bindHeadIndicator) do local skyThemeTag = "CursedSkyTheme"; local currentSkyTheme = "Off"; local SkyOrder = {"Off","Night","Aurora","Sunset","Galaxy","Cyber","Sakura","Pink Night","Blood Moon","Emerald Dawn","Volcanic","Arctic","Midnight Ocean","Vaporwave","Toxic","Solar Eclipse","Hellscape","Heaven","Storm","Sunrise","Deep Space","Lavender Dream","Inferno","Mint Sky"} local SkyPresets = { ["Off"]={kind="off"},
["Night"]={clock=22,brightness=2,ambient={110,100,130},outAmb={120,110,140},sky={stars=4000,moon=18,sun=0,moonTex=true},atm={dens=0.45,color={120,60,180},decay={60,20,100},glare=0.5,haze=1.2}}, ["Aurora"]={clock=14,brightness=3,ambient={150,120,150},outAmb={160,130,150},atm={dens=0.55,color={255,80,200},decay={255,20,150},glare=2.5,haze=3},clouds={cover=0.7,dens=0.7,color={255,240,250}}},
["Sunset"]={clock=17.2,brightness=2.5,ambient={170,120,100},outAmb={180,130,110},sky={stars=0,sun=25,moon=0},atm={dens=0.5,color={255,130,60},decay={255,80,30},glare=2,haze=2.5},clouds={cover=0.55,dens=0.55,color={255,200,140}}}, ["Galaxy"]={clock=0,brightness=1.5,ambient={70,60,100},outAmb={80,70,110},sky={stars=10000,moon=30,sun=0},atm={dens=0.15,color={40,20,80},decay={20,10,50},glare=0.3,haze=0.5}},
["Cyber"]={clock=21,brightness=2.2,ambient={90,130,170},outAmb={100,140,180},sky={stars=2000,moon=12},atm={dens=0.4,color={0,200,255},decay={150,0,255},glare=2,haze=2},clouds={cover=0.4,dens=0.6,color={100,200,255}}}, ["Sakura"]={clock=11,brightness=3.5,ambient={170,150,160},outAmb={180,160,170},sky={sun=8},atm={dens=0.3,color={255,200,220},decay={255,170,200},glare=1,haze=1.5},clouds={cover=0.6,dens=0.4,color={255,250,252}}},
["Pink Night"]={clock=23,brightness=2.2,ambient={120,60,110},outAmb={140,70,120},sky={stars=5000,moon=22,sun=0,moonTex=true},atm={dens=0.5,color={255,80,180},decay={140,30,100},glare=0.7,haze=1.4}}, ["Blood Moon"]={clock=22.5,brightness=1.6,ambient={130,40,40},outAmb={150,50,50},sky={stars=1500,moon=28,sun=0,moonTex=true},atm={dens=0.6,color={220,30,30},decay={120,10,10},glare=1.4,haze=2}}, ["Emerald Dawn"]={clock=6.5,brightness=2.8,ambient={130,170,140},outAmb={140,180,150},sky={sun=18},atm={dens=0.4,color={80,200,140},decay={40,150,90},glare=1.8,haze=2.2}},
["Volcanic"]={clock=19,brightness=2,ambient={180,80,40},outAmb={200,90,50},sky={stars=200,sun=12},atm={dens=0.75,color={255,60,0},decay={180,20,0},glare=3,haze=3.5}}, ["Arctic"]={clock=9,brightness=3.2,ambient={200,220,235},outAmb={210,230,245},sky={sun=10},atm={dens=0.3,color={180,220,255},decay={140,200,240},glare=1.5,haze=1.8}}, ["Midnight Ocean"]={clock=1.5,brightness=1.7,ambient={60,90,130},outAmb={70,100,140},sky={stars=6000,moon=24,sun=0,moonTex=true},atm={dens=0.5,color={20,60,140},decay={10,30,90},glare=0.6,haze=1.5}},
["Vaporwave"]={clock=19.5,brightness=2.4,ambient={180,120,200},outAmb={190,130,210},sky={stars=1000,moon=14},atm={dens=0.45,color={255,100,220},decay={120,60,255},glare=2.2,haze=2.4}}, ["Toxic"]={clock=13,brightness=2.5,ambient={140,180,80},outAmb={150,190,90},atm={dens=0.55,color={100,220,40},decay={60,150,20},glare=1.8,haze=2.6}}, ["Solar Eclipse"]={clock=12,brightness=0.9,ambient={50,40,60},outAmb={60,50,70},sky={stars=3500,sun=22},atm={dens=0.5,color={255,140,40},decay={30,20,40},glare=2.8,haze=1.8}},
["Hellscape"]={clock=18,brightness=1.8,ambient={200,60,30},outAmb={220,70,40},sky={stars=100,sun=30},atm={dens=0.85,color={255,30,0},decay={120,0,0},glare=3.5,haze=4}}, ["Heaven"]={clock=12,brightness=4,ambient={240,235,210},outAmb={250,245,220},sky={sun=16},atm={dens=0.25,color={255,250,220},decay={255,240,200},glare=3,haze=1.5}}, ["Storm"]={clock=15,brightness=1.4,ambient={90,90,110},outAmb={100,100,120},sky={sun=6},atm={dens=0.65,color={80,90,120},decay={40,50,80},glare=0.5,haze=3}},
["Sunrise"]={clock=6.2,brightness=2.8,ambient={220,180,130},outAmb={230,190,140},sky={sun=22},atm={dens=0.45,color={255,180,100},decay={255,140,80},glare=2.4,haze=2.2}}, ["Deep Space"]={clock=0,brightness=1,ambient={30,25,50},outAmb={40,35,60},sky={stars=15000,moon=0,sun=0},atm={dens=0.08,color={15,5,40},decay={5,0,20},glare=0.2,haze=0.3}}, ["Lavender Dream"]={clock=18.5,brightness=2.6,ambient={180,160,220},outAmb={190,170,230},sky={stars=800,moon=16},atm={dens=0.4,color={200,160,255},decay={160,120,220},glare=1.4,haze=1.8}},
["Inferno"]={clock=17.5,brightness=2.2,ambient={220,100,40},outAmb={235,110,50},sky={sun=26},atm={dens=0.6,color={255,90,20},decay={200,40,0},glare=3,haze=3.2}}, ["Mint Sky"]={clock=10,brightness=3.2,ambient={180,230,210},outAmb={190,240,220},sky={sun=10},atm={dens=0.32,color={150,255,210},decay={100,220,180},glare=1.6,haze=1.6}}, } local function skyRGB(t) return Color3.fromRGB(t[1],t[2],t[3]) end local function applySkyTheme(mode) currentSkyTheme = mode or "Off"; K7.currentSkyTheme = currentSkyTheme for _,child in ipairs(Lighting:GetChildren()) do
if child:GetAttribute(skyThemeTag) then pcall(function() child:Destroy() end) end end local terrain = workspace:FindFirstChildOfClass("Terrain") if terrain then for _,child in ipairs(terrain:GetChildren()) do if child:GetAttribute(skyThemeTag) then pcall(function() child:Destroy() end) end end end local preset = SkyPresets[mode] if not preset or preset.kind == "off" then Lighting.ClockTime = 14; Lighting.Brightness = 2; Lighting.OutdoorAmbient = Color3.fromRGB(127,127,127); Lighting.Ambient = Color3.fromRGB(127,127,127); Lighting.FogEnd = 100000; Lighting.GlobalShadows = true return end
Lighting.FogStart = 0; Lighting.FogEnd = 100000; Lighting.GlobalShadows = true; Lighting.ClockTime = preset.clock or 14; Lighting.Brightness = preset.brightness or 2 if preset.outAmb then Lighting.OutdoorAmbient = skyRGB(preset.outAmb) end if preset.ambient then Lighting.Ambient = skyRGB(preset.ambient) end if preset.sky then local skyInst = Instance.new("Sky"); skyInst:SetAttribute(skyThemeTag, true) if preset.sky.stars then skyInst.StarCount = preset.sky.stars end if preset.sky.moon then skyInst.MoonAngularSize = preset.sky.moon end
if preset.sky.sun then skyInst.SunAngularSize = preset.sky.sun end if preset.sky.moonTex then skyInst.MoonTextureId = "rbxasset://sky/moon.jpg" end skyInst.Parent = Lighting end if preset.atm then local atm = Instance.new("Atmosphere"); atm:SetAttribute(skyThemeTag, true); atm.Density = preset.atm.dens or 0.3; atm.Color = skyRGB(preset.atm.color); atm.Decay = skyRGB(preset.atm.decay); atm.Glare = preset.atm.glare or 1; atm.Haze = preset.atm.haze or 1; atm.Parent = Lighting end if preset.clouds and terrain then
local clouds = Instance.new("Clouds"); clouds:SetAttribute(skyThemeTag, true); clouds.Cover = preset.clouds.cover or 0.5; clouds.Density = preset.clouds.dens or 0.5; clouds.Color = skyRGB(preset.clouds.color); clouds.Parent = terrain end end local skyThemeIndex = 1 local function cycleSkyTheme(dir) skyThemeIndex = skyThemeIndex + (dir or 1) if skyThemeIndex < 1 then skyThemeIndex = #SkyOrder end if skyThemeIndex > #SkyOrder then skyThemeIndex = 1 end applySkyTheme(SkyOrder[skyThemeIndex]); K7.skyThemeIndex = skyThemeIndex return SkyOrder[skyThemeIndex] end
_G._VezyFOV = _G._VezyFOV or 70; local fovEnabled = false; local fovValue = 70; local fovConn = nil; local stretchRezEnabled = false; local stretchRezConn, stretchFovConn = nil, nil; local stretchFOV = 120; _G.State = _G.State or {}; State = _G.State; State.stretchedResEnabled = false; State.stretchFOV = 120 local function applyStretchFOV(val) local cam = workspace.CurrentCamera if cam then pcall(function() cam.FieldOfView = val end) end end local function enableStretchRez() S.stretchRezEnabled = true; State.stretchedResEnabled = true; local cam = workspace.CurrentCamera
if not cam then return end if S.stretchRezConn then S.stretchRezConn:Disconnect() end if stretchFovConn then stretchFovConn:Disconnect() end stretchFovConn = RunService.Heartbeat:Connect(function() if not S.stretchRezEnabled then return end if not _perfEveryN(4, 2) then return end applyStretchFOV(State.stretchFOV or stretchFOV) end) S.stretchRezConn = RunService.Heartbeat:Connect(function() if not S.stretchRezEnabled then if S.stretchRezConn then S.stretchRezConn:Disconnect(); S.stretchRezConn = nil end return end if _IS_MOBILE and not _perfEveryN(2, 1) then return end if cam then
cam.CFrame = cam.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0.7, 0, 0, 0, 1) end end) end local function disableStretchRez() S.stretchRezEnabled = false; State.stretchedResEnabled = false if S.stretchRezConn then S.stretchRezConn:Disconnect(); S.stretchRezConn = nil end if stretchFovConn then stretchFovConn:Disconnect(); stretchFovConn = nil end pcall(function() if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = _G._VezyFOV or 70 end end) end local function applyFOV() pcall(function() RunService:UnbindFromRenderStep("CursedFOV") end)
if fovConn then fovConn:Disconnect(); fovConn = nil end if not K7.fovEnabled then local target = _G._VezyFOV or 70 if workspace.CurrentCamera and not State.stretchedResEnabled then workspace.CurrentCamera.FieldOfView = target end return end local cam = workspace.CurrentCamera; local target = K7.fovValue or _G._VezyFOV or 70; _G._VezyFOV = target if cam and not State.stretchedResEnabled then cam.FieldOfView = target end pcall(function() RunService:BindToRenderStep("CursedFOV", Enum.RenderPriority.Camera.Value + 1, function() if not K7.fovEnabled then return end
if State.stretchedResEnabled then return end local c = workspace.CurrentCamera if c then c.FieldOfView = K7.fovValue or _G._VezyFOV or 70 end end) end) fovConn = RunService.Heartbeat:Connect(function() if not _perfEveryN(3, 1) then return end if not K7.fovEnabled then return end if State.stretchedResEnabled then return end local c = workspace.CurrentCamera if c then c.FieldOfView = K7.fovValue or _G._VezyFOV or 70 end end) end do local _VezyFOVPropConn = nil local function _attachFOVLock(cam) if not cam then return end
if _VezyFOVPropConn then pcall(function() _VezyFOVPropConn:Disconnect() end) end pcall(function() if not State.stretchedResEnabled then cam.FieldOfView = _G._VezyFOV or 70 end end) _VezyFOVPropConn = cam:GetPropertyChangedSignal("FieldOfView"):Connect(function() local target = _G._VezyFOV or 70 if not State.stretchedResEnabled and cam.FieldOfView ~= target then pcall(function() cam.FieldOfView = target end) end end) end pcall(function() if workspace.CurrentCamera then _attachFOVLock(workspace.CurrentCamera) end workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() task.wait()
pcall(function() _attachFOVLock(workspace.CurrentCamera) end) end) if LP then LP.CharacterAdded:Connect(function() task.wait(0.3) pcall(function() _attachFOVLock(workspace.CurrentCamera) end) end) end end) end local headlessEnabled, korbloxEnabled = false, false; local HEADLESS_MESH_ID = "rbxassetid://1095708" local function applyHeadless(char, enabled) if not char then return end local head = char:FindFirstChild("Head") if not head then return end if enabled then head.Transparency = 1; head.CanCollide = false; local face = head:FindFirstChild("face") if face then face:Destroy() end
for _, c in ipairs(head:GetChildren()) do if c:IsA("SpecialMesh") and c.Name == "HeadlessMesh" then c:Destroy() end end local mesh = Instance.new("SpecialMesh"); mesh.MeshType = Enum.MeshType.FileMesh; mesh.MeshId = HEADLESS_MESH_ID; mesh.Scale = Vector3.new(0.001, 0.001, 0.001); mesh.Name = "HeadlessMesh"; mesh.Parent = head else head.Transparency = 0; head.CanCollide = true for _, c in ipairs(head:GetChildren()) do if c:IsA("SpecialMesh") and c.Name == "HeadlessMesh" then c:Destroy() end end end end local KORBLOX_ASSETS = { ["Left Leg"] = { id = "rbxassetid://139607673",
targetBodyPart = "LeftUpperLeg", partsToHide = {"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "Left Leg"}, scale = Vector3.new(1, 1, 1), offset = CFrame.new(), }, ["Right Leg"] = { id = "rbxassetid://139607718", targetBodyPart = "RightUpperLeg", partsToHide = {"RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg"}, scale = Vector3.new(1, 1, 1), offset = CFrame.new(), }, } local korbloxSide = 1 local function clearKorbloxAttachments(char) if not char then return end for _, name in ipairs({"Korblox_LeftLeg", "Korblox_RightLeg", "Korblox_Left Leg", "Korblox_Right Leg"}) do
local old = char:FindFirstChild(name) if old then pcall(function() old:Destroy() end) end end for _, child in ipairs(char:GetChildren()) do if child.Name:find("^Korblox_") then pcall(function() child:Destroy() end) end end for _, partName in ipairs({ "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "Left Leg", "RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg", }) do local limb = char:FindFirstChild(partName) if limb and limb:IsA("BasePart") then limb.Transparency = 0 end end end local function attachKorbloxMesh(char, itemName, config) if not char then return false, "No character" end
local targetPart = char:FindFirstChild(config.targetBodyPart) if not targetPart then if itemName == "Left Leg" then targetPart = char:FindFirstChild("Left Leg") elseif itemName == "Right Leg" then targetPart = char:FindFirstChild("Right Leg") end end if not targetPart then return false, "Target part missing" end local safeName = "Korblox_" .. itemName:gsub("%s+", ""); local oldAsset = char:FindFirstChild(safeName) if oldAsset then pcall(function() oldAsset:Destroy() end) end for _, partName in ipairs(config.partsToHide) do local limb = char:FindFirstChild(partName)
if limb and limb:IsA("BasePart") then limb.Transparency = 1 end end local success, objects = pcall(function() return game:GetObjects(config.id) end) if not success or not objects or #objects == 0 then return false, "Asset fetch failed" end local assetModel = objects[1]; assetModel.Name = safeName; local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true) if not mainMesh then return false, "No MeshPart in asset" end pcall(function() mainMesh.Size = mainMesh.Size * (config.scale or Vector3.new(1,1,1))
mainMesh.CanCollide = false; mainMesh.Anchored = false; mainMesh.CFrame = targetPart.CFrame * (config.offset or CFrame.new()) end) local weld = Instance.new("WeldConstraint") weld.Part0 = targetPart; weld.Part1 = mainMesh; weld.Parent = mainMesh; assetModel.Parent = char return true end local function applyKorblox(char, enabled) if not char then return end clearKorbloxAttachments(char) if not enabled then return end local sides = {}; local side = korbloxSide or 1 if side == 2 then sides = {"Left Leg"} elseif side == 3 then sides = {"Left Leg", "Right Leg"} else sides = {"Right Leg"} end
for _, itemName in ipairs(sides) do local config = KORBLOX_ASSETS[itemName] if config then local ok, err = attachKorbloxMesh(char, itemName, config) if not ok then warn("[PrimeVS] Korblox equip failed (" .. itemName .. "): " .. tostring(err)) end end end end local bodyLockEnabled = false; local bodyLockRadius = 60; local bodyLockConn = nil local function getNearestBodyLockTarget() local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not root then return nil end local nearest, shortest = nil, math.huge for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LP and plr.Character then local tr = plr.Character:FindFirstChild("HumanoidRootPart"); local hum = plr.Character:FindFirstChildOfClass("Humanoid") if tr and hum and hum.Health > 0 then local d = (tr.Position - root.Position).Magnitude if d <= (K7.bodyLockRadius or bodyLockRadius or 60) and d < shortest then shortest = d; nearest = plr end end end end return nearest end local function isNearBrainrot(root, radius) if not root then return false end radius = radius or 5 local ok, parts = pcall(function() return workspace:GetPartBoundsInRadius(root.Position, radius) end)
if not ok or not parts then return false end for _, p in ipairs(parts) do if p and p:IsA("BasePart") then local model = p:FindFirstAncestorOfClass("Model") if model and model ~= LP.Character then if not Players:GetPlayerFromCharacter(model) then local n = string.lower(model.Name) if n:find("brainrot", 1, true) or n:find("animal", 1, true) or n:find("steal", 1, true) then return true end local par = model.Parent if par then local pn = string.lower(par.Name) if pn:find("brainrot", 1, true) or pn:find("animals", 1, true) then return true end end end end end end return false end
local function startBodyLock() if bodyLockConn then K7.bodyLockEnabled = true; bodyLockEnabled = true; S._bodyLockWanted = true return end K7.bodyLockEnabled = true; bodyLockEnabled = true; S._bodyLockWanted = true; S._bodyLockPausedByBrainrot = false; local _blCachedTarget = nil; local _blLastScan = 0; local _blLastBrain = 0; local _blNearBrain = false bodyLockConn = RunService.Heartbeat:Connect(function() if not K7.bodyLockEnabled then return end if aimbotEnabled or tpBatEnabled or antiBatBypassLockEnabled then return end
local char = LP.Character; local myRoot = char and char:FindFirstChild("HumanoidRootPart"); local humanoid = char and char:FindFirstChildOfClass("Humanoid") if not myRoot or not humanoid or humanoid.Health <= 0 then return end local now = os.clock(); local brainInterval = _IS_MOBILE and 0.18 or 0.08 if (now - _blLastBrain) >= brainInterval then _blLastBrain = now; local holding, near = false, false pcall(function() holding = F.isCarryingBrainrot and F.isCarryingBrainrot(char) == true end) pcall(function() near = isNearBrainrot and isNearBrainrot(myRoot, 5) == true end)
_blNearBrain = holding or near end if _blNearBrain then S._bodyLockPausedByBrainrot = true; humanoid.AutoRotate = true return end local scanInterval = _IS_MOBILE and 0.12 or 0.05 if (now - _blLastScan) >= scanInterval then _blLastScan = now; _blCachedTarget = getNearestBodyLockTarget() end local target = _blCachedTarget if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then local targetPos = target.Character.HumanoidRootPart.Position; local myPos = myRoot.Position; local offset = Vector3.new(targetPos.X, myPos.Y, targetPos.Z) - myPos
if offset.Magnitude > 0.1 then humanoid.AutoRotate = false; local lookDir = offset.Unit local currentDir = myRoot.CFrame.LookVector local cross = currentDir:Cross(lookDir); local currentVel = myRoot.AssemblyAngularVelocity; myRoot.AssemblyAngularVelocity = Vector3.new(currentVel.X, cross.Y * 40, currentVel.Z) end else humanoid.AutoRotate = true end end) end local function stopBodyLock(fromUser) K7.bodyLockEnabled = false; bodyLockEnabled = false if bodyLockConn then bodyLockConn:Disconnect(); bodyLockConn = nil end local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if hum then hum.AutoRotate = true end if fromUser == true then S._bodyLockWanted = false; S._bodyLockPausedByBrainrot = false end end if not S._bodyLockBrainrotWatcher then S._bodyLockBrainrotWatcher = true RunService.Heartbeat:Connect(function() if not S._bodyLockWanted then return end if S._bodyLockPausedByCombat then return end if aimbotEnabled or tpBatEnabled then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart") if not root then return end local holding, near = false, false
pcall(function() holding = F.isCarryingBrainrot and F.isCarryingBrainrot(char) == true end) pcall(function() near = isNearBrainrot and isNearBrainrot(root, 5) == true end) if holding or near then S._bodyLockPausedByBrainrot = true return end if S._bodyLockPausedByBrainrot or not bodyLockConn then S._bodyLockPausedByBrainrot = false if not bodyLockConn then pcall(startBodyLock) else K7.bodyLockEnabled = true; bodyLockEnabled = true end if VS and VS.setBodyLockVisual then pcall(function() VS.setBodyLockVisual(true) end) end end end) end
local medusaResetEnabled = false; local medusaResetConns = {}; local medusaResetDebounce = false local function onPartAnchoredForReset(part) return part:GetPropertyChangedSignal("Anchored"):Connect(function() if part.Anchored and part.Transparency == 1 and part.Name ~= "HumanoidRootPart" then if medusaResetDebounce or not K7.medusaResetEnabled then return end medusaResetDebounce = true task.spawn(function() if F.doInstaReset then F.doInstaReset() end task.wait(1.5); medusaResetDebounce = false end) end end) end local function startMedusaReset()
for _, c in pairs(medusaResetConns) do pcall(function() c:Disconnect() end) end medusaResetConns = {}; local char = LP.Character if not char then return end for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then table.insert(medusaResetConns, onPartAnchoredForReset(part)) end end table.insert(medusaResetConns, char.DescendantAdded:Connect(function(part) if part:IsA("BasePart") then table.insert(medusaResetConns, onPartAnchoredForReset(part)) end end)) end local function stopMedusaReset() for _, c in pairs(medusaResetConns) do pcall(function() c:Disconnect() end) end
medusaResetConns = {}; medusaResetDebounce = false end local lineESPEnabled = false; local speedESPEnabled = false; local PlayerESP = { enabled = false, conns = {}, playerData = {} }; local TracerESP = { drawings = {}, conn = nil, gui = nil } local function startPlayerESP() if PlayerESP.enabled then return end PlayerESP.enabled = true local function cleanup(plr) local d = PlayerESP.playerData[plr] if not d then return end pcall(function() if d.highlight then d.highlight:Destroy() end end) pcall(function() if d.billboard then d.billboard:Destroy() end end)
for _, c in ipairs(d.conns or {}) do pcall(function() c:Disconnect() end) end PlayerESP.playerData[plr] = nil end local function setupPlayer(plr, char) if not PlayerESP.enabled or plr == LP then return end cleanup(plr); char = char or plr.Character if not char then return end local hrp = char:FindFirstChild("HumanoidRootPart"); local head = char:FindFirstChild("Head") or hrp if not hrp then return end
local hl = Instance.new("Highlight"); hl.Name = "SevenUpPlayerESP"; hl.Adornee = char; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; local acc = (S and S.themeColor) or (COLORS and COLORS.accent) or Color3.fromRGB(230, 230, 235); hl.FillColor = acc; hl.FillTransparency = 0.72; hl.OutlineColor = acc; hl.OutlineTransparency = 0.08; hl.Parent = char; local bb = Instance.new("BillboardGui"); bb.Name = "SevenUpPlayerESP_BB"; bb.Adornee = head; bb.Size = UDim2.new(0, 120, 0, 28); bb.StudsOffset = Vector3.new(0, 2.8, 0); bb.AlwaysOnTop = true; bb.MaxDistance = 600; local lbl = Instance.new("TextLabel", bb); lbl.Size = UDim2.new(1, 0, 1, 0); lbl.BackgroundTransparency = 1; lbl.Text = plr.DisplayName or plr.Name; lbl.TextColor3 = (S and S.themeColor) or (COLORS and COLORS.accent) or Color3.fromRGB(230, 230, 235); lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 12; lbl.TextStrokeTransparency = 0.3
pcall(function() bb.Parent = game:GetService("CoreGui") end) if not bb.Parent then pcall(function() bb.Parent = LP:FindFirstChild("PlayerGui") end) end local lastEspUp = 0 local conn = RunService.Heartbeat:Connect(function() if not PlayerESP.enabled or not hrp.Parent then return end local now = os.clock(); local interval = _IS_MOBILE and 0.22 or 0.08 if (now - lastEspUp) < interval then return end lastEspUp = now; local v = hrp.AssemblyLinearVelocity; local spd = Vector3.new(v.X, 0, v.Z).Magnitude; lbl.Text = string.format("%s\n%.0f sps", plr.DisplayName or plr.Name, spd) end)
PlayerESP.playerData[plr] = { highlight = hl, billboard = bb, conns = { conn } } end for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP then table.insert(PlayerESP.conns, plr.CharacterAdded:Connect(function(c) task.defer(setupPlayer, plr, c) end)) if plr.Character then task.defer(setupPlayer, plr, plr.Character) end end end table.insert(PlayerESP.conns, Players.PlayerAdded:Connect(function(plr) table.insert(PlayerESP.conns, plr.CharacterAdded:Connect(function(c) task.defer(setupPlayer, plr, c) end)) end)) table.insert(PlayerESP.conns, Players.PlayerRemoving:Connect(cleanup)) end
local function stopPlayerESP() PlayerESP.enabled = false for _, c in ipairs(PlayerESP.conns or {}) do pcall(function() c:Disconnect() end) end PlayerESP.conns = {} for plr, d in pairs(PlayerESP.playerData) do pcall(function() if d.highlight then d.highlight:Destroy() end end) pcall(function() if d.billboard then d.billboard:Destroy() end end) for _, c in ipairs(d.conns or {}) do pcall(function() c:Disconnect() end) end end PlayerESP.playerData = {} end local function ensureTracerGui() if TracerESP.gui and TracerESP.gui.Parent then return TracerESP.gui end
local g = Instance.new("ScreenGui"); g.Name = "VersincTracerESP"; g.IgnoreGuiInset = true; g.DisplayOrder = 50; g.ResetOnSpawn = false pcall(function() g.Parent = game:GetService("CoreGui") end) if not g.Parent then pcall(function() g.Parent = LP:FindFirstChild("PlayerGui") end) end TracerESP.gui = g return g end local function tracerCleanup(plr) local d = TracerESP.drawings[plr] if d then pcall(function() if d.line then d.line:Destroy() end end) TracerESP.drawings[plr] = nil end end local function startTracerESP() if TracerESP.conn then pcall(function() TracerESP.conn:Disconnect() end)
TracerESP.conn = nil end for plr in pairs(TracerESP.drawings) do tracerCleanup(plr) end ensureTracerGui(); S.showTracerEnabled = true TracerESP.conn = RunService.Heartbeat:Connect(function() if not S.showTracerEnabled and not (K7 and K7.lineESPEnabled) then for plr in pairs(TracerESP.drawings) do tracerCleanup(plr) end return end if not _perfEveryN(3, 1) then return end if not TracerESP.gui or not TracerESP.gui.Parent then return end local myChar = LP.Character; local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart") if not myRoot then return end local cam = workspace.CurrentCamera
if not cam then return end local seen = {} for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then local tr = plr.Character:FindFirstChild("HumanoidRootPart") if tr then seen[plr] = true; local sp, son = cam:WorldToViewportPoint(myRoot.Position); local ep, eon = cam:WorldToViewportPoint(tr.Position) if son and eon then local line = TracerESP.drawings[plr] and TracerESP.drawings[plr].line if not line then
line = Instance.new("Frame"); line.Name = "Tracer_" .. plr.Name; line.AnchorPoint = Vector2.new(0.5, 0.5); line.BorderSizePixel = 0; line.BackgroundColor3 = (S and S.themeColor) or (COLORS and COLORS.accent) or Color3.fromRGB(230, 230, 235); line.BackgroundTransparency = 0.15; line.Parent = TracerESP.gui; TracerESP.drawings[plr] = { line = line } end
local dx, dy = ep.X - sp.X, ep.Y - sp.Y; local len = math.sqrt(dx * dx + dy * dy); line.Size = UDim2.fromOffset(math.max(1, len), 2); line.Position = UDim2.fromOffset((sp.X + ep.X) / 2, (sp.Y + ep.Y) / 2); line.Rotation = math.deg(math.atan2(dy, dx)); line.Visible = true else tracerCleanup(plr) end end end end for plr in pairs(TracerESP.drawings) do if not seen[plr] then tracerCleanup(plr) end end end) end local function stopTracerESP() S.showTracerEnabled = false if TracerESP.conn then TracerESP.conn:Disconnect(); TracerESP.conn = nil end
for plr in pairs(TracerESP.drawings) do tracerCleanup(plr) end if TracerESP.gui then pcall(function() TracerESP.gui:Destroy() end); TracerESP.gui = nil end end local function refreshESP() stopPlayerESP(); stopTracerESP() if not K7 then return end if K7.lineESPEnabled or K7.speedESPEnabled then startPlayerESP(); startTracerESP() end end if K7 then K7.refreshESP = refreshESP end local animPackEnabled = false; local animPackName = "Tryhard"; local savedAnimateClone = nil; local applyingAnim = false local ANIM_PACKS = { ["Tryhard"] = {
Animation1 = 133806214992291, Animation2 = 94970088341563, WalkAnim = 707897309, RunAnim = 707861613, JumpAnim = 116936326516985, FallAnim = 116936326516985, ClimbAnim = 116936326516985, Swim = 116936326516985, SwimIdle = 116936326516985, }, ["Crazy"] = { Animation1 = 133806214992291, Animation2 = 94970088341563, WalkAnim = 134824450619865, RunAnim = 134824450619865, JumpAnim = 121454505477205, FallAnim = 94788218468396, ClimbAnim = 121454505477205, Swim = 121454505477205, SwimIdle = 121454505477205, }, ["Adidas Sports"] = {
Animation1 = 18537376492, Animation2 = 18537371272, WalkAnim = 18537392113, RunAnim = 18537384940, JumpAnim = 18537380791, FallAnim = 18537367238, ClimbAnim = 18537363391, Swim = 18537389531, SwimIdle = 18537387180, }, ["Adidas Community"] = { Animation1 = 122257458498464, Animation2 = 102357151005774, WalkAnim = 122150855457006, RunAnim = 82598234841035, JumpAnim = 75290611992385, FallAnim = 98600215928904, ClimbAnim = 88763136693023, Swim = 133308483266208, SwimIdle = 109346520324160, }, ["Adidas Aura"] = {
Animation1 = 110211186840347, Animation2 = 114191137265065, WalkAnim = 83842218823011, RunAnim = 118320322718866, JumpAnim = 109996626521204, FallAnim = 95603166884636, ClimbAnim = 97824616490448, Swim = 134530128383903, SwimIdle = 94922130551805, }, ["Wicked Popular"] = { Animation1 = 118832222982049, Animation2 = 76049494037641, WalkAnim = 92072849924640, RunAnim = 72301599441680, JumpAnim = 104325245285198, FallAnim = 121152442762481, ClimbAnim = 131326830509784, Swim = 99384245425157, SwimIdle = 113199415118199, }, ["Elder"] = {
Animation1 = 10921101664, Animation2 = 10921102574, WalkAnim = 10921111375, RunAnim = 10921104374, JumpAnim = 10921107367, FallAnim = 10921105765, ClimbAnim = 10921100400, Swim = 10921108971, SwimIdle = 10921110137, }, ["Zombie"] = { Animation1 = 10921344533, Animation2 = 10921345376, WalkAnim = 10921355261, RunAnim = 616163682, JumpAnim = 10921351278, FallAnim = 10921350320, ClimbAnim = 10921343576, Swim = 10921352344, SwimIdle = 10921353442, }, ["Mage"] = {
Animation1 = 10921144709, Animation2 = 10921145797, WalkAnim = 10921152678, RunAnim = 10921148209, JumpAnim = 10921149743, FallAnim = 10921148939, ClimbAnim = 10921143404, Swim = 10921150788, SwimIdle = 10921151661, }, ["Catwalk Glam"] = { Animation1 = 133806214992291, Animation2 = 94970088341563, WalkAnim = 109168724482748, RunAnim = 81024476153754, JumpAnim = 116936326516985, FallAnim = 92294537340807, ClimbAnim = 119377220967554, Swim = 134591743181628, SwimIdle = 98854111361360, }, ["Astronaut"] = {
Animation1 = 10921034824, Animation2 = 10921036806, WalkAnim = 10921046031, RunAnim = 10921039308, JumpAnim = 10921042494, FallAnim = 10921040576, ClimbAnim = 10921032124, Swim = 10921044000, SwimIdle = 10921045006, }, ["Werewolf"] = { Animation1 = 10921330408, Animation2 = 10921333667, WalkAnim = 10921342074, RunAnim = 10921336997, JumpAnim = 10921337907, FallAnim = 10921337907, ClimbAnim = 10921329322, Swim = 10921340419, SwimIdle = 10921341319, }, ["Superhero"] = {
Animation1 = 10921288909, Animation2 = 10921290167, WalkAnim = 10921298616, RunAnim = 10921291831, JumpAnim = 10921294559, FallAnim = 10921293373, ClimbAnim = 10921286911, Swim = 10921295495, SwimIdle = 10921297391, }, ["Toy"] = { Animation1 = 10921301576, Animation2 = 10921301576, WalkAnim = 10921312010, RunAnim = 10921306285, JumpAnim = 10921308158, FallAnim = 10921307241, ClimbAnim = 10921300839, Swim = 10921309319, SwimIdle = 10921310341, }, ["No Boundaries"] = {
Animation1 = 18747067405, Animation2 = 18747063918, WalkAnim = 18747074203, RunAnim = 18747070484, JumpAnim = 18747069148, FallAnim = 18747062535, ClimbAnim = 18747060903, Swim = 18747073181, SwimIdle = 18747071682, }, ["NFL"] = { Animation1 = 92080889861410, Animation2 = 74451233229259, WalkAnim = 110358958299415, RunAnim = 117333533048078, JumpAnim = 119846112151352, FallAnim = 129773241321032, ClimbAnim = 134630013742019, Swim = 132697394189921, SwimIdle = 79090109939093, }, ["Vampire"] = {
Animation1 = 10921315373, Animation2 = 10921315373, WalkAnim = 10921326949, RunAnim = 10921320299, JumpAnim = 10921322186, FallAnim = 10921321317, ClimbAnim = 10921314188, Swim = 10921324408, SwimIdle = 10921325443, }, ["Ninja"] = { Animation1 = 656117400, Animation2 = 656118341, WalkAnim = 656121766, RunAnim = 656118852, JumpAnim = 656117878, FallAnim = 656115606, ClimbAnim = 656114359, Swim = 656119721, SwimIdle = 656121397, }, ["Robot"] = {
Animation1 = 616088211, Animation2 = 616089559, WalkAnim = 616095330, RunAnim = 616091570, JumpAnim = 616090535, FallAnim = 616087089, ClimbAnim = 616086039, Swim = 616092998, SwimIdle = 616094091, }, ["Levitation"] = { Animation1 = 616006778, Animation2 = 616008087, WalkAnim = 616013216, RunAnim = 616010382, JumpAnim = 616008936, FallAnim = 616005863, ClimbAnim = 616003713, Swim = 616011509, SwimIdle = 616012453, }, ["Stylish"] = {
Animation1 = 616136790, Animation2 = 616138447, WalkAnim = 616146177, RunAnim = 616140816, JumpAnim = 616139451, FallAnim = 616134815, ClimbAnim = 616133594, Swim = 616143378, SwimIdle = 616144772, }, ["Bubbly"] = { Animation1 = 910004836, Animation2 = 910009958, WalkAnim = 910034870, RunAnim = 910025107, JumpAnim = 910016857, FallAnim = 910001910, ClimbAnim = 909997997, Swim = 910028158, SwimIdle = 910030921, }, ["Cartoon"] = {
Animation1 = 742637544, Animation2 = 742638445, WalkAnim = 742640026, RunAnim = 742638842, JumpAnim = 742637942, FallAnim = 742637151, ClimbAnim = 742636889, Swim = 742639220, SwimIdle = 742639812, }, ["Wicked Dancing"] = { Animation1 = 92849173543269, Animation2 = 132238900951109, WalkAnim = 73718308412641, RunAnim = 135515454877967, JumpAnim = 78508480717326, FallAnim = 78147885297412, ClimbAnim = 129447497744818, Swim = 110657013921774, SwimIdle = 129183123083281, }, ["Normal"] = {
Animation1 = 507766388, Animation2 = 507766666, WalkAnim = 507777826, RunAnim = 507767714, JumpAnim = 507765000, FallAnim = 507767968, ClimbAnim = 507765644, Swim = 507784897, SwimIdle = 507784897, }, } local ANIM_PACK_LIST = {"Tryhard","Crazy","Adidas Sports","Adidas Community","Adidas Aura","Wicked Popular","Elder","Zombie","Mage","Catwalk Glam","Astronaut","Werewolf","Superhero","Toy","No Boundaries","NFL","Vampire","Ninja","Robot","Levitation","Stylish","Bubbly","Cartoon","Wicked Dancing","Normal"} local animPackIndex = 1 local function setAnimId(obj, id)
if not obj or not id then return end local idStr = type(id) == "number" and ("rbxassetid://" .. tostring(id)) or tostring(id) if not idStr:find("rbxassetid://") and tonumber(idStr) then idStr = "rbxassetid://" .. idStr end pcall(function() if obj:IsA("Animation") then obj.AnimationId = idStr elseif obj:IsA("StringValue") then obj.Value = idStr end end) end local function applyAnimPack(name) if not K7.animPackEnabled then return end if applyingAnim then return end name = name or K7.animPackName if not name or name == "" then applyingAnim = false; return end
K7.animPackName = name; applyingAnim = true; local pack = ANIM_PACKS[name] if not pack then applyingAnim = false; return end local char = LP.Character if not char then applyingAnim = false; return end local animate = char:FindFirstChild("Animate") if not animate then applyingAnim = false; return end if not savedAnimateClone then pcall(function() savedAnimateClone = animate:Clone() end) end local hum = char:FindFirstChildOfClass("Humanoid") if hum then for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end end local function ensure(folder, animName)
if not folder then return nil end local a = folder:FindFirstChild(animName) if not a then a = Instance.new("Animation"); a.Name = animName; a.Parent = folder end return a end local function setFolderAnim(folderName, animName, id) if not id then return end local folder = animate:FindFirstChild(folderName) if not folder then folder = Instance.new("Folder"); folder.Name = folderName; folder.Parent = animate end setAnimId(ensure(folder, animName), id) for _, ch in ipairs(folder:GetChildren()) do if ch:IsA("Animation") or ch:IsA("StringValue") then setAnimId(ch, id) end end end
setFolderAnim("walk", "WalkAnim", pack.WalkAnim); setFolderAnim("run", "RunAnim", pack.RunAnim); setFolderAnim("jump", "JumpAnim", pack.JumpAnim); setFolderAnim("fall", "FallAnim", pack.FallAnim); setFolderAnim("climb", "ClimbAnim", pack.ClimbAnim); setFolderAnim("swim", "Swim", pack.Swim); setFolderAnim("swimidle", "SwimIdle", pack.SwimIdle); local idle = animate:FindFirstChild("idle") if not idle then idle = Instance.new("Folder"); idle.Name = "idle"; idle.Parent = animate end if idle then
setAnimId(ensure(idle, "Animation1"), pack.Animation1); setAnimId(ensure(idle, "Animation2"), pack.Animation2 or pack.Animation1) for _, ch in ipairs(idle:GetChildren()) do if ch:IsA("Animation") or ch:IsA("StringValue") then if ch.Name:find("1") then setAnimId(ch, pack.Animation1) elseif ch.Name:find("2") then setAnimId(ch, pack.Animation2 or pack.Animation1) end end end end animate.Disabled = true; task.wait(0.05); animate.Disabled = false; animPackName = name; K7.animPackName = name; applyingAnim = false; print("[mystery.vs] Anim pack applied:", name) end local function resetAnimPack()
local char = LP.Character if not char then return end local animate = char:FindFirstChild("Animate") if animate then animate:Destroy() end if savedAnimateClone then local n = savedAnimateClone:Clone(); n.Parent = char; n.Disabled = true; task.wait(0.05); n.Disabled = false end end K7.applySkyTheme = applySkyTheme; K7.cycleSkyTheme = cycleSkyTheme; K7.applyFOV = applyFOV; K7.enableStretchRez = enableStretchRez; K7.disableStretchRez = disableStretchRez; K7.applyHeadless = applyHeadless; K7.applyKorblox = applyKorblox; K7.korbloxSide = korbloxSide
K7.setKorbloxSide = function(n) korbloxSide = n; K7.korbloxSide = n end K7.startBodyLock = startBodyLock; K7.stopBodyLock = stopBodyLock; K7.startMedusaReset = startMedusaReset; K7.stopMedusaReset = stopMedusaReset; K7.refreshESP = refreshESP; K7.applyAnimPack = applyAnimPack; K7.resetAnimPack = resetAnimPack; K7.ANIM_PACK_LIST = ANIM_PACK_LIST if K7.currentSkyTheme == nil then K7.currentSkyTheme = currentSkyTheme end if K7.skyThemeIndex == nil then K7.skyThemeIndex = skyThemeIndex end if K7.fovValue == nil then K7.fovValue = fovValue end
if K7.animPackName == nil then K7.animPackName = animPackName end if K7.animPackIndex == nil then K7.animPackIndex = animPackIndex end if K7.bodyLockRadius == nil then K7.bodyLockRadius = bodyLockRadius end print("[mystery.vs] K7 systems ready") end enableStretchRez = function(...) if K7 and K7.enableStretchRez then return K7.enableStretchRez(...) end end disableStretchRez = function(...) if K7 and K7.disableStretchRez then return K7.disableStretchRez(...) end end task.spawn(function() local BLACKLIST_URL="https://pastebin.com/2zLUXv2K" pcall(function() HS.HttpEnabled=true end)
local function httpGet(url) local methods={ function() return game:HttpGet(url) end, function() return HS:GetAsync(url) end, function() return syn.request({Url=url,Method="GET"}).Body end, function() return http_request({Url=url,Method="GET"}).Body end, function() return request({Url=url,Method="GET"}).Body end } for _,method in ipairs(methods) do local ok,result=pcall(method) if ok and result then return result end end return nil end while task.wait(3) do pcall(function() local response=httpGet(BLACKLIST_URL) if response and string.find(response,tostring(LP.UserId),1,true) then
LP:Kick("You have been removed for cheating, please remove any cheats to play | CODE: BAC-1633"); task.wait(999999) end end) end end) pcall(function() if type(hookfunction) ~= "function" then return end local wrap = newcclosure or function(f) return f end local probe = Instance.new("RemoteEvent") local oldFire oldFire = hookfunction(probe.FireServer, wrap(function(self, ...) if not S.cursedResetRemote and typeof(self) == "Instance" and self:IsA("RemoteEvent") then local n = self.Name if type(n) == "string" and n:sub(1, 3) == "RE/" then S.cursedResetRemote = self end end
return oldFire(self, ...) end)) pcall(function() probe:Destroy() end) end) task.spawn(function() task.wait(2) if S.cursedResetRemote then return end pcall(function() local rs = game:GetService("ReplicatedStorage") for _, desc in ipairs(rs:GetDescendants()) do if desc:IsA("RemoteEvent") and desc.Name:sub(1, 3) == "RE/" then S.cursedResetRemote = desc return end end end) end) local _resetCooldown = false local _resetThread = nil; local _resetChar = nil; local _resetStop = false; local RESET_TICK = 0.05; local RESET_MAX_ATTEMPTS = 40 local function _stopInstaResetSeq() _resetStop = true
if _resetThread then pcall(function() task.cancel(_resetThread) end) _resetThread = nil end _resetCooldown = false; local character = LP.Character if character then local humanoid = character:FindFirstChildOfClass("Humanoid") if humanoid then pcall(function() humanoid.HipHeight = 2 local root = character:FindFirstChild("HumanoidRootPart") if root then root.CanCollide = true end for _, part in ipairs(character:GetChildren()) do if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.CanCollide = true end end end) end end _resetChar = nil; _resetStop = false end
if not _G.__VersincInstaResetCharHook then _G.__VersincInstaResetCharHook = true LP.CharacterAdded:Connect(function() _stopInstaResetSeq() end) end cursedInstaReset = function() if _resetCooldown then return end _resetCooldown = true; _resetStop = false; local character = LP.Character if not character then _resetCooldown = false return end local humanoid = character:FindFirstChildOfClass("Humanoid") if not humanoid then _resetCooldown = false return end _resetChar = character; local originalHip = humanoid.HipHeight _resetThread = task.spawn(function() local attempts = 0 local okReset = false
while character and character.Parent and humanoid and humanoid.Health > 0 and not _resetStop do if LP.Character ~= character then okReset = true break end pcall(function() humanoid.HipHeight = 1e30 humanoid.AutoRotate = true; local root = character:FindFirstChild("HumanoidRootPart") if root then root.CanCollide = false end for _, part in ipairs(character:GetChildren()) do if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.CanCollide = false end end end) if not character.Parent or humanoid.Health <= 0 or LP.Character ~= character then okReset = true break end
attempts = attempts + 1 if attempts >= RESET_MAX_ATTEMPTS then break end task.wait(RESET_TICK) end if not okReset and character and character.Parent and humanoid and humanoid.Health > 0 then pcall(function() humanoid.Health = 0 end) task.wait(0.1) if not character.Parent or humanoid.Health <= 0 then okReset = true end end if not okReset and character and character.Parent and humanoid then pcall(function() humanoid.HipHeight = originalHip local root = character:FindFirstChild("HumanoidRootPart") if root then root.CanCollide = true end for _, part in ipairs(character:GetChildren()) do
if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.CanCollide = true end end end) end _resetCooldown = false; _resetThread = nil; _resetChar = nil; _resetStop = false end) end local KB = { DropBrainrot={kb=Enum.KeyCode.H,gp=nil}, AutoLeft    ={kb=Enum.KeyCode.Z,gp=nil}, AutoRight   ={kb=Enum.KeyCode.C,gp=nil}, AutoBat     ={kb=Enum.KeyCode.E,gp=nil}, TPBat       ={kb=Enum.KeyCode.V,gp=Enum.KeyCode.ButtonY}, TPFloor     ={kb=Enum.KeyCode.F,gp=nil}, InstaReset  ={kb=Enum.KeyCode.T,gp=nil}, GuiHide     ={kb=Enum.KeyCode.LeftControl,gp=nil},
SpeedToggle ={kb=Enum.KeyCode.Q,gp=nil}, LaggerToggle={kb=Enum.KeyCode.R,gp=nil}, BatV2={kb=Enum.KeyCode.B,gp=nil}, AimbotV2={kb=Enum.KeyCode.G,gp=nil}, } pcall(__initAimbotTPBat)

-- ===== BATMAN SKINS (portado do Batema Hub: Custom Tools, Katana, Minecraft Bat, Outfit Scam) =====
pcall(function()
_G.MysteryBatTools = (function()
local LP = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
local Http = game:GetService("HttpService")
local FILE = "MysteryBatTools.json"
local cfg = {}
pcall(function() if isfile(FILE) then cfg = Http:JSONDecode(readfile(FILE)) end end)
local _S = {skinChangerEnabled = cfg.outfitOn == true, skinChangerMode = cfg.outfit or "V1", skinCustomEnabled = false, skinCustom = {}}
_G.AmbitiousCustomToolSkins = cfg.skins or {Bat = "Knife", Medusa = "GoldenDesertEagle"}
local function save()
    cfg.skins = _G.AmbitiousCustomToolSkins
    cfg.outfitOn, cfg.outfit = _S.skinChangerEnabled, _S.skinChangerMode
    pcall(function() writefile(FILE, Http:JSONEncode(cfg)) end)
end
local function markConfigDirty() save() end
_S.doSaveConfig = save

_S.__skinState = _G.__SCAMSkinChangerState
if type(_S.__skinState) ~= "table" or _S.__skinState.version ~= 2 then
    _S.__skinState = {
        version = 2,
        originals = setmetatable({}, { __mode = "k" }),
        templates = {},
        generation = 0,
    }
    _G.__SCAMSkinChangerState = _S.__skinState
end

_S.__skinState.presets = {
    V1  = { shirt = 18444465194,     pants = 12405320750,     hair = 105289947281633 },
    V2  = { shirt = 101796619834594, pants = 18975891159,     hair = 115520061093937 },
    V3  = { shirt = 18552805597,     pants = 5414143509,      hair = 84008082880128 },
    V4  = { shirt = 13568074079,     pants = 125988903586414, hair = 119811567808663 },
    V5  = { shirt = 14144260719,     pants = 125988903586414, hair = 98697850665292 },
}

_S.SKIN_MODES = {"V1","V2","V3","V4","V5"}
_S.SKIN_MODES_SET = {}
for _, m in ipairs(_S.SKIN_MODES) do _S.SKIN_MODES_SET[m] = true end

-- CUSTOM SKIN CHANGER: sobrescreve (por versao) shirt/pants/hair do preset padrao do hub
_S.skinCustomEnabled = false
_S.skinCustom = {} -- [versao] = { shirt = id, pants = id, hair = id } (somente os campos editados)
_S.skinGetPreset = function(mode)
    local base = _S.__skinState.presets[mode] or _S.__skinState.presets.V1
    if not _S.skinCustomEnabled then return base end
    local c = _S.skinCustom[mode]
    if not c then return base end
    return { shirt = c.shirt or base.shirt, pants = c.pants or base.pants, hair = c.hair or base.hair }
end

_S.__skinState.isHair = function(acc)
    if not acc:IsA("Accessory") then return false end
    local ok, isHair = pcall(function()
        return acc.AccessoryType == Enum.AccessoryType.Hair
    end)
    return ok and isHair or acc:FindFirstChild("HairAttachment", true) ~= nil
end

_S.__skinState.resolveTemplate = function(id, class, prop)
    local key = tostring(class) .. ":" .. tostring(id)
    if _S.__skinState.templates[key] then return _S.__skinState.templates[key] end
    local url = "rbxassetid://" .. tostring(id)
    local ok, objs = pcall(function() return game:GetObjects(url) end)
    if ok and objs and objs[1] then
        local obj = objs[1]
        local item = obj:IsA(class) and obj or obj:FindFirstChildWhichIsA(class, true)
        if item and item[prop] ~= "" then url = item[prop] end
        pcall(function() obj:Destroy() end)
    end
    _S.__skinState.templates[key] = url
    return url
end

_S.__skinState.removeChanged = function(char)
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Shirt") or child:IsA("Pants")
           or child.Name == "ScamexeSkinChanger_Hair"
           or _S.__skinState.isHair(child) then
            pcall(function() child:Destroy() end)
        end
    end
end

_S.__skinState.capture = function(char)
    if _S.__skinState.originals[char] then return end
    local data = { items = {} }
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Shirt") or child:IsA("Pants") or _S.__skinState.isHair(child) then
            table.insert(data.items, child:Clone())
        end
    end
    _S.__skinState.originals[char] = data
end

_S.__skinState.attachHair = function(char, hum, assetId, gen)
    local ok, objs = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(assetId))
    end)
    if not ok or not objs or not objs[1] then
        warn("[Skin Changer] Falha ao carregar hair " .. tostring(assetId))
        return false
    end
    local root = objs[1]
    local acc = root:IsA("Accessory") and root or root:FindFirstChildWhichIsA("Accessory", true)
    if not acc then
        pcall(function() root:Destroy() end)
        return false
    end
    local clone = acc:Clone()
    clone.Name = "ScamexeSkinChanger_Hair"
    pcall(function() root:Destroy() end)
    local head = char:FindFirstChild("Head")
    local handle = clone:FindFirstChild("Handle")
    if not head or not handle or not handle:IsA("BasePart") then
        clone:Destroy()
        return false
    end
    if not _S.skinChangerEnabled or LP.Character ~= char or _S.__skinState.generation ~= gen then
        clone:Destroy()
        return false
    end
    local ok2, err = pcall(function()
        for _, d in ipairs(clone:GetDescendants()) do
            if d:IsA("BasePart") then
                d.Anchored = false
                d.CanCollide = false
                d.Massless = true
                d.LocalTransparencyModifier = 0
            end
        end
        handle.Transparency = 0
        pcall(function() hum:AddAccessory(clone) end)
        clone.Parent = char
        local srcAtt, headAtt
        for _, att in ipairs(handle:GetChildren()) do
            if att:IsA("Attachment") then
                local m = head:FindFirstChild(att.Name)
                if m and m:IsA("Attachment") then srcAtt, headAtt = att, m break end
            end
        end
        local c0 = srcAtt and srcAtt.CFrame or clone.AttachmentPoint
        local c1 = headAtt and headAtt.CFrame or CFrame.new(0, head.Size.Y / 2, 0)
        local oldWeld = handle:FindFirstChild("AccessoryWeld")
        if oldWeld then oldWeld:Destroy() end
        handle.CFrame = head.CFrame * c1 * c0:Inverse()
        local weld = Instance.new("Weld")
        weld.Name = "AccessoryWeld"
        weld.Part0 = handle
        weld.Part1 = head
        weld.C0 = c0
        weld.C1 = c1
        weld.Parent = handle
    end)
    if not ok2 then
        clone:Destroy()
        warn("[Skin Changer] Falha weld hair: " .. tostring(err))
        return false
    end
    return true
end

_S.__skinState.apply = function(state, char)
    _S.__skinState.generation = (_S.__skinState.generation or 0) + 1
    local gen = _S.__skinState.generation
    char = char or LP.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 10)
    if not hum then return false end
    if gen ~= _S.__skinState.generation then return false end
    if state then
        local preset = _S.skinGetPreset(_S.skinChangerMode)
        local shirtUrl = _S.__skinState.resolveTemplate(preset.shirt, "Shirt", "ShirtTemplate")
        local pantsUrl = _S.__skinState.resolveTemplate(preset.pants, "Pants", "PantsTemplate")
        if gen ~= _S.__skinState.generation or not _S.skinChangerEnabled or LP.Character ~= char then
            return false
        end
        _S.__skinState.capture(char)
        _S.__skinState.removeChanged(char)
        local shirt = Instance.new("Shirt")
        shirt.Name = "ScamexeSkinChanger_Shirt"
        shirt.ShirtTemplate = shirtUrl
        shirt.Parent = char
        local pants = Instance.new("Pants")
        pants.Name = "ScamexeSkinChanger_Pants"
        pants.PantsTemplate = pantsUrl
        pants.Parent = char
        return _S.__skinState.attachHair(char, hum, preset.hair, gen)
    end
    local orig = _S.__skinState.originals[char]
    _S.__skinState.removeChanged(char)
    if not orig then return false end
    for _, item in ipairs(orig.items) do
        local clone = item:Clone()
        if clone:IsA("Accessory") then
            pcall(function() hum:AddAccessory(clone) end)
        else
            clone.Parent = char
        end
    end
    return true
end

_S.skinChangerApply = function(state)
    task.spawn(function()
        if state ~= _S.skinChangerEnabled then return end
        _S.__skinState.apply(state, LP.Character)
    end)
end

LP.CharacterAdded:Connect(function(char)
    if not _S.skinChangerEnabled then return end
    task.wait(0.75)
    if _S.skinChangerEnabled then _S.__skinState.apply(true, char) end
end)

-- =============== MOTOR TOOLS ===============
do
    local _Players    = game:GetService("Players")
    local _RunService = game:GetService("RunService")
    local _LP         = _Players.LocalPlayer

    local CT_ITEMS = {
        { key = "Bat",    match = function(n) n = n:lower() return n:find("bat") ~= nil or n:find("slap") ~= nil end },
        { key = "Medusa", match = function(n) return n:lower():find("medusa") ~= nil end },
    }
    -- NOTA: CT_ITEMS define quais tools do JOGO o sistema intercepta.
    -- "Bat" = ferramentas com "Bat"/"Slap" no nome | "Medusa" = ferramentas com "Medusa" no nome.
    -- Os skins (ASSETS) e sons (SOUNDS) sao definidos dentro dos blocos "CUSTOM TOOLS" e "CUSTOM SOUNDS" abaixo.

    local function ctMatchItem(inst)
        if not (inst:IsA("Tool") or inst:IsA("Model") or inst:IsA("Accessory") or inst:IsA("BasePart")) then return nil end
        for _, item in ipairs(CT_ITEMS) do if item.match(inst.Name) then return item end end
        return nil
    end

    local function isReplicaStuff(d)
        if d.Name == "LocalReplica" then return true end
        return d:FindFirstAncestor("LocalReplica") ~= nil
    end

    local CT_Trans = {}
    do
        local PRIORITY = { "custom", "rainbow", "transparent" }
        local baseline = setmetatable({}, { __mode = "k" })
        local claims   = setmetatable({}, { __mode = "k" })
        local guards   = setmetatable({}, { __mode = "k" })

        function CT_Trans.getBaseline(part)
            local b = baseline[part]
            if b ~= nil then return b end
            local ok, val = pcall(function() return part.Transparency end)
            if not ok then return nil end
            baseline[part] = val
            return val
        end

        local function wantedValue(part)
            local c = claims[part]
            if not c then return nil end
            for _, who in ipairs(PRIORITY) do if c[who] ~= nil then return c[who] end end
            return nil
        end

        local function setIfDifferent(part, v)
            local ok, cur = pcall(function() return part.Transparency end)
            if ok and cur ~= nil and math.abs(cur - v) <= 0.001 then return end
            pcall(function() part.Transparency = v end)
        end

        local function resolve(part)
            local v = wantedValue(part)
            if v ~= nil then setIfDifferent(part, v); return end
            local b = baseline[part]
            if b ~= nil then setIfDifferent(part, b) end
        end

        local function armGuard(part)
            if guards[part] then return end
            local ok, conn = pcall(function()
                return part:GetPropertyChangedSignal("Transparency"):Connect(function()
                    local v = wantedValue(part)
                    if v == nil then return end
                    local ok2, cur = pcall(function() return part.Transparency end)
                    if ok2 and cur ~= nil and math.abs(cur - v) > 0.001 then pcall(function() part.Transparency = v end) end
                end)
            end)
            if ok and conn then guards[part] = conn end
        end

        local function disarmGuard(part)
            local conn = guards[part]
            if conn then pcall(function() conn:Disconnect() end); guards[part] = nil end
        end

        function CT_Trans.enforce()
            for part, _ in pairs(claims) do
                if part.Parent then
                    local v = wantedValue(part)
                    if v ~= nil then
                        local ok, cur = pcall(function() return part.Transparency end)
                        if ok and cur ~= nil and math.abs(cur - v) > 0.001 then pcall(function() part.Transparency = v end) end
                    end
                end
            end
        end

        function CT_Trans.claim(part, who, value)
            if not part then return end
            if CT_Trans.getBaseline(part) == nil then return end
            local c = claims[part]
            if not c then c = {}; claims[part] = c end
            c[who] = value
            armGuard(part)
            resolve(part)
        end

        function CT_Trans.release(part, who)
            if not part then return end
            local c = claims[part]
            if not c then return end
            c[who] = nil
            if next(c) == nil then claims[part] = nil; disarmGuard(part) end
            if part.Parent then resolve(part) end
        end
    end

    local CT_JANITORS = {}
    task.spawn(function()
        while true do
            task.wait(10)
            for _, fn in ipairs(CT_JANITORS) do pcall(fn) end
        end
    end)

    task.spawn(function()
        while true do
            task.wait(0.25)
            if _G.AmbitiousCustomToolsEnabled == true or _G.AmbitiousTransparentToolsEnabled == true or _G.AmbitiousRainbowToolsEnabled == true then
                pcall(CT_Trans.enforce)
            end
        end
    end)

    -- RAINBOW TOOLS
    do
        local SPEED, SPREAD, UPDATE_STEP = 0.35, 0.035, 1/40
        local enabled = false
        local tracked = setmetatable({}, { __mode = "k" })
        local watchers = setmetatable({}, { __mode = "k" })
        local unregister

        local function classify(d)
            if d:IsA("MeshPart") then return { obj = d, kind = "part", props = { "Color", "Material", "TextureID" }, clearTexture = "TextureID" }
            elseif d:IsA("BasePart") then return { obj = d, kind = "part", props = { "Color", "Material" } }
            elseif d:IsA("SurfaceAppearance") then return { obj = d, kind = "surface", props = { "Parent" } }
            elseif d:IsA("Decal") or d:IsA("Texture") then return { obj = d, kind = "decal", props = {} }
            elseif d:IsA("SpecialMesh") then return { obj = d, kind = "vector", prop = "VertexColor", props = { "VertexColor", "TextureId" }, clearTexture = "TextureId" }
            elseif d:IsA("ParticleEmitter") or d:IsA("Beam") or d:IsA("Trail") then return { obj = d, kind = "sequence", prop = "Color", props = { "Color" } }
            elseif d:IsA("PointLight") or d:IsA("SpotLight") or d:IsA("SurfaceLight") then return { obj = d, kind = "color", prop = "Color", props = { "Color" } }
            elseif d:IsA("Highlight") then return { obj = d, kind = "color", prop = "FillColor", props = { "FillColor" } } end
            return nil
        end

        local function snapshot(node)
            node.original = {}
            for _, prop in ipairs(node.props) do
                local ok, val = pcall(function() return node.obj[prop] end)
                if ok then node.original[prop] = val end
            end
        end

        local function restoreNode(node)
            if node.kind == "decal" then CT_Trans.release(node.obj, "rainbow") end
            if not node.original then return end
            for prop, val in pairs(node.original) do pcall(function() node.obj[prop] = val end) end
        end

        local function applyOnce(node)
            if node.kind == "surface" then pcall(function() node.obj.Parent = nil end)
            elseif node.kind == "decal" then CT_Trans.claim(node.obj, "rainbow", 1)
            elseif node.clearTexture then pcall(function() node.obj[node.clearTexture] = "" end) end
        end

        local function addNode(entry, d)
            local node = classify(d)
            if not node then return end
            snapshot(node); applyOnce(node)
            if node.kind == "part" then table.insert(entry.parts, node)
            elseif node.kind == "surface" or node.kind == "decal" then table.insert(entry.statics, node)
            else table.insert(entry.effects, node) end
        end

        local function register(root)
            if tracked[root] then return end
            local entry = { parts = {}, effects = {}, statics = {}, conns = {} }
            tracked[root] = entry
            for _, d in ipairs(root:GetDescendants()) do addNode(entry, d) end
            if root:IsA("BasePart") then addNode(entry, root) end
            table.insert(entry.conns, root.DescendantAdded:Connect(function(d) addNode(entry, d) end))
            table.insert(entry.conns, root.AncestryChanged:Connect(function(_, parent) if not parent then unregister(root, false) end end))
        end

        function unregister(root, doRestore)
            local entry = tracked[root]
            if not entry then return end
            for _, conn in ipairs(entry.conns) do pcall(function() conn:Disconnect() end) end
            if doRestore then
                for _, node in ipairs(entry.parts) do restoreNode(node) end
                for _, node in ipairs(entry.effects) do restoreNode(node) end
                for _, node in ipairs(entry.statics) do restoreNode(node) end
            end
            tracked[root] = nil
        end

        local function tryRegister(inst) if not enabled then return end; if ctMatchItem(inst) then register(inst) end end
        local function unwatch(container)
            local conns = watchers[container]
            if not conns then return end
            for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
            watchers[container] = nil
        end

        local function watch(container)
            if not container or watchers[container] then return end
            watchers[container] = { container.ChildAdded:Connect(tryRegister) }
            for _, child in ipairs(container:GetChildren()) do tryRegister(child) end
        end

        local function watchAll()
            watch(_LP:FindFirstChildOfClass("Backpack"))
            watch(_LP.Character)
        end

        _LP.ChildAdded:Connect(function(child) if enabled and child:IsA("Backpack") then watch(child) end end)

        _LP.CharacterAdded:Connect(function(char)
            for root in pairs(tracked) do unregister(root, false) end
            for container in pairs(watchers) do unwatch(container) end
            if not enabled then return end
            watch(char)
            task.defer(function() if enabled then watchAll() end end)
        end)

        local acc = 0
        _RunService.Heartbeat:Connect(function(dt)
            if not enabled then return end
            if next(tracked) == nil then return end
            acc = acc + dt
            if acc < UPDATE_STEP then return end
            acc = 0
            local baseHue = (tick() * SPEED) % 1
            for _, entry in pairs(tracked) do
                for i, node in ipairs(entry.parts) do
                    local part = node.obj
                    if part.Parent then pcall(function() part.Color = Color3.fromHSV((baseHue + (i - 1) * SPREAD) % 1, 1, 1) end) end
                end
                for i, node in ipairs(entry.effects) do
                    if node.obj.Parent then
                        local col = Color3.fromHSV((baseHue + (i - 1) * SPREAD) % 1, 1, 1)
                        if node.kind == "sequence" then pcall(function() node.obj[node.prop] = ColorSequence.new(col) end)
                        elseif node.kind == "vector" then pcall(function() node.obj[node.prop] = Vector3.new(col.R, col.G, col.B) end)
                        else pcall(function() node.obj[node.prop] = col end) end
                    end
                end
            end
        end)

        table.insert(CT_JANITORS, function()
            for root in pairs(tracked) do if not root.Parent then unregister(root, false) end end
            for container in pairs(watchers) do if container ~= workspace and not container.Parent then unwatch(container) end end
        end)

        _G.AmbitiousRainbowTools = {
            setEnabled = function(on)
                on = on and true or false; enabled = on; _G.AmbitiousRainbowToolsEnabled = on
                if on then watchAll()
                else
                    for root in pairs(tracked) do unregister(root, true) end
                    for container in pairs(watchers) do unwatch(container) end
                end
            end,
            isEnabled = function() return enabled end,
        }
    end

    -- TRANSPARENT TOOLS
    do
        local TRANSPARENCY = 0.5
        local enabled = false
        local tracked = setmetatable({}, { __mode = "k" })
        local watchers = setmetatable({}, { __mode = "k" })
        local unregister

        local function canTouch(d)
            if not d:IsA("BasePart") then return false end
            local base = CT_Trans.getBaseline(d)
            if base == nil or base >= 1 then return false end
            return true
        end

        local function addNode(entry, d)
            if not canTouch(d) then return end
            if entry.seen[d] then return end
            entry.seen[d] = true
            table.insert(entry.parts, { obj = d })
            CT_Trans.claim(d, "transparent", TRANSPARENCY)
        end

        local function register(root)
            if tracked[root] then return end
            local entry = { parts = {}, seen = {}, conns = {} }
            tracked[root] = entry
            for _, d in ipairs(root:GetDescendants()) do addNode(entry, d) end
            if root:IsA("BasePart") then addNode(entry, root) end
            table.insert(entry.conns, root.DescendantAdded:Connect(function(d) addNode(entry, d) end))
            table.insert(entry.conns, root.AncestryChanged:Connect(function(_, parent) if not parent then unregister(root, false) end end))
        end

        function unregister(root, doRestore)
            local entry = tracked[root]
            if not entry then return end
            for _, conn in ipairs(entry.conns) do pcall(function() conn:Disconnect() end) end
            for _, node in ipairs(entry.parts) do CT_Trans.release(node.obj, "transparent") end
            tracked[root] = nil
        end

        local function tryRegister(inst) if not enabled then return end; if ctMatchItem(inst) then register(inst) end end
        local function unwatch(container)
            local conns = watchers[container]
            if not conns then return end
            for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
            watchers[container] = nil
        end

        local function watch(container)
            if not container or watchers[container] then return end
            watchers[container] = { container.ChildAdded:Connect(tryRegister) }
            for _, child in ipairs(container:GetChildren()) do tryRegister(child) end
        end

        local function watchAll()
            watch(_LP:FindFirstChildOfClass("Backpack"))
            watch(_LP.Character)
        end

        _LP.ChildAdded:Connect(function(child) if enabled and child:IsA("Backpack") then watch(child) end end)

        _LP.CharacterAdded:Connect(function(char)
            for root in pairs(tracked) do unregister(root, false) end
            for container in pairs(watchers) do unwatch(container) end
            if not enabled then return end
            watch(char)
            task.defer(function() if enabled then watchAll() end end)
        end)

        table.insert(CT_JANITORS, function()
            for root in pairs(tracked) do if not root.Parent then unregister(root, false) end end
            for container in pairs(watchers) do if not container.Parent then unwatch(container) end end
        end)

        _G.AmbitiousTransparentTools = {
            setEnabled = function(on)
                on = on and true or false; enabled = on; _G.AmbitiousTransparentToolsEnabled = on
                if on then watchAll()
                else
                    for root in pairs(tracked) do unregister(root, true) end
                    for container in pairs(watchers) do unwatch(container) end
                end
            end,
            isEnabled = function() return enabled end,
        }
    end

    -- CUSTOM TOOLS
    do
        local KNIFE_MODEL_ID = 1413421223

        -- Cache de mesh por skin dinamica: [skinKey] = { meshId, texId, color, ready }
        local DYN_CACHE = {}

        -- Baixa modelo e popula DYN_CACHE[skinKey]
        local function loadDynamicSkin(skinKey, modelId)
            if DYN_CACHE[skinKey] then return end
            DYN_CACHE[skinKey] = { meshId = "", texId = "", color = Color3.fromRGB(200,200,200), ready = false }
            task.spawn(function()
                local ok, objs = pcall(function()
                    return game:GetObjects("rbxassetid://" .. modelId)
                end)
                if not ok or not objs or not objs[1] then
                    warn("[DynSkin] Falha ao baixar modelo " .. tostring(modelId) .. " para skin '" .. skinKey .. "'")
                    return
                end
                local root = objs[1]
                local entry = DYN_CACHE[skinKey]
                for _, d in ipairs(root:GetDescendants()) do
                    if d:IsA("MeshPart") and d.MeshId ~= "" then
                        entry.meshId = d.MeshId
                        entry.texId  = d.TextureID
                        entry.color  = d.Color
                        entry.ready  = true
                        break
                    end
                end
                if not entry.ready then
                    for _, d in ipairs(root:GetDescendants()) do
                        if d:IsA("SpecialMesh") and d.MeshId ~= "" then
                            entry.meshId = d.MeshId
                            entry.texId  = d.TextureId
                            local p = d.Parent
                            if p and p:IsA("BasePart") then entry.color = p.Color end
                            entry.ready = true
                            break
                        end
                    end
                end
                pcall(function() root:Destroy() end)
            end)
        end

        -- Alias de retrocompatibilidade (Knife usa KNIFE_MODEL_ID)
        local function KNIFE_READY_check() return DYN_CACHE["Knife"] and DYN_CACHE["Knife"].ready end
        local function KNIFE_MESH_ID_get()    return DYN_CACHE["Knife"] and DYN_CACHE["Knife"].meshId or "" end
        local function KNIFE_TEXTURE_ID_get() return DYN_CACHE["Knife"] and DYN_CACHE["Knife"].texId  or "" end
        local function KNIFE_COLOR_get()      return DYN_CACHE["Knife"] and DYN_CACHE["Knife"].color  or Color3.fromRGB(200,200,200) end

        -- Pre-carrega todos os skins dinamicos
        local DYN_MODEL_IDS = {
            Knife    = 1413421223,
            Machado  = 1830309579,
            Foice2   = 13892123300,
            Adaga    = 35033696,
            Adaga2   = 3606088065,
            Star     = 118522145138464,
        }
        for sk, mid in pairs(DYN_MODEL_IDS) do
            loadDynamicSkin(sk, mid)
        end

        local ASSETS = {
            -- ======= BAT SKINS =======
            Knife = {
                cat = "Bat",
                label = "Knife (Faca)",
                dynamic = true,
                scale = Vector3.new(0.27, 0.27, 0.27),
                c0 = CFrame.new(-0.10, -0.75, 0.00)
                    * CFrame.Angles(math.rad(140), math.rad(10), math.rad(0)),
                view = 4.2,
            },
            Katana = {
                cat = "Bat", label = "Katana",
                mesh = "rbxassetid://53528521", tex = "rbxassetid://53528524",
                scale = Vector3.new(1.0, 1.0, 1.0),
                c0 = CFrame.new(-0.05, -0.5, 0.0) * CFrame.Angles(math.rad(90), math.rad(0), math.rad(0)),
                view = 5.0
            },
            Machado = {
                cat = "Bat", label = "Machado",
                dynamic = true,
                scale = Vector3.new(0.28, 0.28, 0.28),
                c0 = CFrame.new(-0.10, -0.80, 0.00)
                    * CFrame.Angles(math.rad(135), math.rad(0), math.rad(0)),
                view = 4.5,
            },
            Foice2 = {
                cat = "Bat", label = "Foice 2",
                dynamic = true,
                black = true,
                scale = Vector3.new(0.25, 0.25, 0.25),
                c0 = CFrame.new(-0.10, -0.85, 0.00)
                    * CFrame.Angles(math.rad(130), math.rad(0), math.rad(0)),
                view = 5.0,
            },
            Adaga = {
                cat = "Bat", label = "Adaga",
                dynamic = true,
                scale = Vector3.new(0.22, 0.22, 0.22),
                c0 = CFrame.new(-0.10, -0.70, 0.00)
                    * CFrame.Angles(math.rad(145), math.rad(5), math.rad(0)),
                view = 3.8,
            },
            Adaga2 = {
                cat = "Bat", label = "Adaga 2",
                dynamic = true,
                scale = Vector3.new(0.22, 0.22, 0.22),
                c0 = CFrame.new(-0.10, -0.70, 0.00)
                    * CFrame.Angles(math.rad(145), math.rad(5), math.rad(0)),
                view = 3.8,
            },
            Star = {
                cat = "Bat", label = "Star",
                dynamic = true,
                scale = Vector3.new(0.20, 0.20, 0.20),
                c0 = CFrame.new(0.00, -0.60, 0.00)
                    * CFrame.Angles(math.rad(0), math.rad(0), math.rad(45)),
                view = 3.5,
            },
            -- ======= MEDUSA SKINS =======
            Skull = {
                cat = "Medusa", label = "Skull",
                mesh = "rbxassetid://2050312704", tex = "rbxassetid://2050313393",
                scale = Vector3.new(1, 1, 1),
                c0 = CFrame.new(0, 0.65, -0.4) * CFrame.Angles(math.rad(330), 0, 0),
                view = 4.2
            },
            GoldenDesertEagle = {
                cat = "Medusa", label = "Golden Desert Eagle",
                mesh = "rbxassetid://430251413", tex = "rbxassetid://435840335",
                scale = Vector3.new(0.01, 0.01, 0.01),
                c0 = CFrame.new(0, 0, -0.8) * CFrame.Angles(math.rad(330), math.rad(180), 0),
                view = 3.0
            },
        }
        _G.AmbitiousCustomToolAssets = ASSETS
        _G.AmbitiousCustomToolSkins = _G.AmbitiousCustomToolSkins or { Bat = "Knife", Medusa = "GoldenDesertEagle" }

        -- Overrides de posicao/escala por skin (editados pelo ajustador in-game)
        -- Formato: [skinKey] = { ox, oy, oz, rx, ry, rz, scale }
        local SKIN_OVERRIDES = {}
        _G.AmbitiousSkinOverrides = SKIN_OVERRIDES
        -- tracked precisa existir ANTES de liveUpdateReplica e do loop por frame
        local tracked = setmetatable({}, { __mode = "k" })

        -- Atualiza em tempo real Motor6D + Scale sem recriar o replica inteiro
        local function liveUpdateReplica(skinKey)
            local ov = SKIN_OVERRIDES[skinKey]
            local data = ASSETS[skinKey]
            if not data then return end

            local function patchHandle(handle)
                local rep = handle:FindFirstChild("LocalReplica")
                if not rep then return end
                local mainPart = rep:FindFirstChild("MainPart")
                if not mainPart then return end
                local mesh = mainPart:FindFirstChildOfClass("SpecialMesh")
                local weld = mainPart:FindFirstChildOfClass("Motor6D")
                if ov then
                    local sc = ov.scale or (data.scale and data.scale.X) or 1
                    if mesh then mesh.Scale = Vector3.new(sc, sc, sc) end
                    if weld then
                        weld.C0 = CFrame.new(ov.ox or 0, ov.oy or 0, ov.oz or 0)
                            * CFrame.Angles(math.rad(ov.rx or 0), math.rad(ov.ry or 0), math.rad(ov.rz or 0))
                    end
                else
                    if mesh and data.scale then mesh.Scale = data.scale end
                    if weld and data.c0 then weld.C0 = data.c0 end
                end
            end

            -- Tenta via tracked primeiro
            local found = false
            for tool, entry in pairs(tracked) do
                if entry.cat and _G.AmbitiousCustomToolSkins[entry.cat] == skinKey then
                    local handle = tool:FindFirstChild("Handle")
                    if handle then found = true; patchHandle(handle) end
                end
            end

            -- Fallback: busca direto no personagem (tool equipada na mao)
            if not found then
                local char = LP and LP.Character
                if char then
                    for _, obj in ipairs(char:GetChildren()) do
                        if obj:IsA("Tool") then
                            local handle = obj:FindFirstChild("Handle")
                            if handle then patchHandle(handle) end
                        end
                    end
                end
            end
        end

        -- Loop por frame: aplica SKIN_OVERRIDES no Motor6D da tool equipada.
        -- Assim qualquer ajuste aparece na hora, sem depender de chamada manual.
        _RunService.Heartbeat:Connect(function()
            for tool, entry in pairs(tracked) do
                if entry.cat then
                    local sk = _G.AmbitiousCustomToolSkins and _G.AmbitiousCustomToolSkins[entry.cat]
                    local ov = sk and SKIN_OVERRIDES[sk]
                    local data = sk and ASSETS[sk]
                    if ov and data then
                        local handle = tool:FindFirstChild("Handle")
                        local rep = handle and handle:FindFirstChild("LocalReplica")
                        local mp = rep and rep:FindFirstChild("MainPart")
                        if mp then
                            local weld = mp:FindFirstChildOfClass("Motor6D")
                            local mesh = mp:FindFirstChildOfClass("SpecialMesh")
                            local sc = ov.scale or (data.scale and data.scale.X) or 1
                            if mesh and mesh.Scale ~= Vector3.new(sc, sc, sc) then
                                mesh.Scale = Vector3.new(sc, sc, sc)
                            end
                            if weld then
                                local want = CFrame.new(ov.ox or 0, ov.oy or 0, ov.oz or 0)
                                    * CFrame.Angles(math.rad(ov.rx or 0), math.rad(ov.ry or 0), math.rad(ov.rz or 0))
                                if weld.C0 ~= want then weld.C0 = want end
                            end
                        end
                    end
                end
            end
        end)

        -- Aplica override de um skin (reconstroi replica para garantir mesh correto)
        local function applyOverride(skinKey)
            for tool, entry in pairs(tracked) do
                if entry.cat and _G.AmbitiousCustomToolSkins[entry.cat] == skinKey then
                    local handle = tool:FindFirstChild("Handle")
                    if handle then pcall(buildReplica, handle, skinKey) end
                end
            end
        end
        _G.AmbitiousApplySkinOverride = applyOverride
        _G.AmbitiousLiveUpdateReplica = liveUpdateReplica

        local function skinFor(cat)
            local key = _G.AmbitiousCustomToolSkins[cat]
            if key and ASSETS[key] and ASSETS[key].cat == cat then return key end
            return (cat == "Bat") and "Knife" or "GoldenDesertEagle"
        end

        local enabled = false
        local watchers = setmetatable({}, { __mode = "k" })
        local pendingHandle = setmetatable({}, { __mode = "k" })
        local teardown

        local function buildReplica(handle, mode)
            local existing = handle:FindFirstChild("LocalReplica")
            if existing then existing:Destroy() end

            local data = ASSETS[mode] or ASSETS.Knife
            local m = Instance.new("Model"); m.Name = "LocalReplica"
            local p = Instance.new("Part")
            p.Name = "MainPart"
            p.CanCollide = false; p.CanQuery = false; p.CanTouch = false
            p.Massless = true; p.Size = Vector3.new(1, 1, 1)
            p.Transparency = 0; p.Anchored = false
            p.Parent = m

            local mesh = Instance.new("SpecialMesh")
            mesh.MeshType = Enum.MeshType.FileMesh

            if data.dynamic then
                local dynEntry = DYN_CACHE[mode]
                if not dynEntry or not dynEntry.ready then
                    task.delay(0.35, function()
                        if handle and handle.Parent then
                            local parentTool = handle.Parent
                            if tracked[parentTool] then
                                buildReplica(handle, mode)
                            end
                        end
                    end)
                end
                local meshId = (dynEntry and dynEntry.meshId) or ""
                local texId  = (dynEntry and dynEntry.texId)  or ""
                local dynCol = (dynEntry and dynEntry.color)  or Color3.fromRGB(200,200,200)
                mesh.MeshId    = meshId
                mesh.TextureId = texId
                if texId == "" then
                    mesh.VertexColor = Vector3.new(dynCol.R, dynCol.G, dynCol.B)
                end
            else
                mesh.MeshId    = data.mesh
                mesh.TextureId = data.tex
                -- suporte a vertexColor para recolorir skins
                if data.vertexColor then
                    mesh.VertexColor = data.vertexColor
                end
            end

            -- skin toda preta (VertexColor multiplica a textura por zero)
            if data.black then mesh.VertexColor = Vector3.new(0, 0, 0) end

            -- Aplica override de escala/posicao/rotacao se existir
            local ov = SKIN_OVERRIDES[mode]
            if ov then
                local sc = ov.scale or (data.scale and data.scale.X) or 1
                mesh.Scale = Vector3.new(sc, sc, sc)
                mesh.Parent = p
                local w = Instance.new("Motor6D")
                w.Part0 = handle; w.Part1 = p
                w.C0 = CFrame.new(ov.ox or 0, ov.oy or 0, ov.oz or 0)
                    * CFrame.Angles(math.rad(ov.rx or 0), math.rad(ov.ry or 0), math.rad(ov.rz or 0))
                w.Parent = p
            else
                mesh.Scale = data.scale
                mesh.Parent = p
                local w = Instance.new("Motor6D")
                w.Part0 = handle; w.Part1 = p
                w.C0 = data.c0
                w.Parent = p
            end

            m.Parent = handle
            return m
        end

        local function hideNode(entry, d)
            if isReplicaStuff(d) then return end
            if d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture") then
                entry.hidden[d] = true
                CT_Trans.claim(d, "custom", 1)
            end
        end

        local function setupTool(tool)
            if tracked[tool] then return end
            local handle = tool:FindFirstChild("Handle")
            if not handle then
                if pendingHandle[tool] then return end
                local c
                c = tool.ChildAdded:Connect(function(child)
                    if child.Name == "Handle" then
                        pcall(function() c:Disconnect() end)
                        pendingHandle[tool] = nil
                        if enabled then setupTool(tool) end
                    end
                end)
                pendingHandle[tool] = c
                return
            end
            local entry = { hidden = {}, conns = {} }
            tracked[tool] = entry
            for _, d in ipairs(tool:GetDescendants()) do hideNode(entry, d) end
            local item = ctMatchItem(tool)
            local mode = skinFor((item and item.key == "Bat") and "Bat" or "Medusa")
            entry.cat = (item and item.key == "Bat") and "Bat" or "Medusa"
            buildReplica(handle, mode)
            table.insert(entry.conns, tool.DescendantAdded:Connect(function(d)
                task.defer(function() if tracked[tool] then hideNode(entry, d) end end)
            end))
            table.insert(entry.conns, tool.AncestryChanged:Connect(function(_, parent)
                if not parent then teardown(tool, false) end
            end))
        end

        function teardown(tool, doRestore)
            local entry = tracked[tool]
            if not entry then return end
            for _, conn in ipairs(entry.conns) do pcall(function() conn:Disconnect() end) end
            local handle = tool:FindFirstChild("Handle")
            if handle then
                local rep = handle:FindFirstChild("LocalReplica")
                if rep then pcall(function() rep:Destroy() end) end
            end
            for obj in pairs(entry.hidden) do CT_Trans.release(obj, "custom") end
            entry.hidden = {}
            tracked[tool] = nil
        end

        local function tryRegister(inst) if not enabled then return end; if inst:IsA("Tool") and ctMatchItem(inst) then setupTool(inst) end end
        local function unwatch(container)
            local conns = watchers[container]
            if not conns then return end
            for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
            watchers[container] = nil
        end

        local function watch(container)
            if not container or watchers[container] then return end
            watchers[container] = { container.ChildAdded:Connect(tryRegister) }
            for _, child in ipairs(container:GetChildren()) do tryRegister(child) end
        end

        local function watchAll()
            watch(_LP:FindFirstChildOfClass("Backpack"))
            watch(_LP.Character)
        end

        _LP.ChildAdded:Connect(function(child)
            if enabled and child:IsA("Backpack") then watch(child) end
        end)

        _LP.CharacterAdded:Connect(function(char)
            for tool in pairs(tracked) do teardown(tool, false) end
            for _, c in pairs(pendingHandle) do pcall(function() c:Disconnect() end) end
            table.clear(pendingHandle)
            for container in pairs(watchers) do unwatch(container) end
            if not enabled then return end
            watch(char)
            task.defer(function() if enabled then watchAll() end end)
        end)

        table.insert(CT_JANITORS, function()
            for tool in pairs(tracked) do if not tool.Parent then teardown(tool, false) end end
            for tool, c in pairs(pendingHandle) do
                if not tool.Parent then pcall(function() c:Disconnect() end); pendingHandle[tool] = nil end
            end
            for container in pairs(watchers) do if not container.Parent then unwatch(container) end end
        end)

        local function rebuildIfNeeded(tool, entry, deep)
            local handle = tool:FindFirstChild("Handle"); if not handle then return end
            local rep = handle:FindFirstChild("LocalReplica")
            local mainPart = rep and rep:FindFirstChild("MainPart")
            local motor = mainPart and mainPart:FindFirstChildOfClass("Motor6D")
            local broken = (not rep) or (not mainPart) or (not motor) or motor.Part0 ~= handle
            if broken then
                local item = ctMatchItem(tool)
                buildReplica(handle, skinFor((item and item.key == "Bat") and "Bat" or "Medusa"))
            end
            if broken or deep then
                for _, d in ipairs(tool:GetDescendants()) do hideNode(entry, d) end
            end
        end

        local function integrityPass(deep)
            if not enabled then return end
            watchAll()
            local bp = _LP:FindFirstChildOfClass("Backpack")
            if bp then for _, ch in ipairs(bp:GetChildren()) do tryRegister(ch) end end
            local chr = _LP.Character
            if chr then for _, ch in ipairs(chr:GetChildren()) do tryRegister(ch) end end
            for tool, entry in pairs(tracked) do
                if not tool.Parent then teardown(tool, false)
                else rebuildIfNeeded(tool, entry, deep) end
            end
        end

        _G.AmbitiousCustomToolsRecheck = function() pcall(integrityPass, true) end

        _G.AmbitiousSetCustomToolSkin = function(cat, key)
            if not ASSETS[key] or ASSETS[key].cat ~= cat then return end
            _G.AmbitiousCustomToolSkins[cat] = key
            for tool, entry in pairs(tracked) do
                if tool.Parent and entry.cat == cat then
                    local handle = tool:FindFirstChild("Handle")
                    if handle then pcall(buildReplica, handle, key) end
                end
            end
            markConfigDirty()
            pcall(_S.doSaveConfig)
        end

        task.spawn(function()
            local n = 0
            while true do
                task.wait(0.4)
                if enabled then
                    n = n + 1
                    pcall(integrityPass, (n % 5) == 0)
                end
            end
        end)

        _LP.CharacterAdded:Connect(function()
            task.delay(0.6, function() if enabled then pcall(integrityPass, true) end end)
        end)

        _G.AmbitiousCustomTools = {
            setEnabled = function(on)
                on = on and true or false
                enabled = on
                _G.AmbitiousCustomToolsEnabled = on
                if on then
                    watchAll()
                    pcall(integrityPass, true)
                else
                    for tool in pairs(tracked) do teardown(tool, true) end
                    for _, c in pairs(pendingHandle) do pcall(function() c:Disconnect() end) end
                    table.clear(pendingHandle)
                    for container in pairs(watchers) do unwatch(container) end
                end
            end,
            isEnabled = function() return enabled end,
        }
    end

    -- CUSTOM SOUNDS
    do
        local SOUNDS = {
            -- Sons por SKIN (prioridade sobre categoria)
            -- Formato: skinKey = { ... dados de som ... }
            -- Se nao houver entrada para o skin, usa a entrada da categoria (Bat/Medusa)
            _skinSounds = {
                Knife       = { ids = { "rbxassetid://7801336419", "rbxassetid://129582509517716" }, minDelay = 0.73 },
                Katana      = { id = "rbxassetid://6996693998", minDelay = 0.4 },
                -- Machado (alternado)
                Machado     = { ids = { "rbxassetid://135595810064855", "rbxassetid://6241709963" }, minDelay = 0.6 },
                Foice2      = { ids = { "rbxassetid://138158731526545", "rbxassetid://85904277663068" }, minDelay = 0.6 },
                -- Adaga (mesmo do Knife)
                Adaga       = { ids = { "rbxassetid://7801336419", "rbxassetid://129582509517716" }, minDelay = 0.5 },
                Adaga2      = { ids = { "rbxassetid://7801336419", "rbxassetid://129582509517716" }, minDelay = 0.5 },
                -- Star (alternado)
                Star        = { ids = { "rbxassetid://138158731526545", "rbxassetid://85904277663068" }, minDelay = 0.5 },
            },
            -- Sons por CATEGORIA (fallback)
            Bat = {
                ids = {
                    "rbxassetid://7801336419",
                    "rbxassetid://129582509517716",
                },
                minDelay = 0.73,
            },
            Medusa = { id = "rbxassetid://3102797479", doublePlay = true, delay = 0.5 },
        }
        local hooked = setmetatable({}, { __mode = "k" })
        local enabled = false
        local tracked = setmetatable({}, { __mode = "k" })
        local watchers = setmetatable({}, { __mode = "k" })
        local pendingHandle = setmetatable({}, { __mode = "k" })
        local teardown

        local function playCustom(entry)
            local cs = entry.sound
            if not cs or not cs.Parent then return end
            local d = entry.data
            if entry.timer then pcall(task.cancel, entry.timer); entry.timer = nil end

            if d.ids then
                local now = tick()
                if now - (entry.lastSoundTime or 0) < (d.minDelay or 0) then
                    return
                end
                entry.lastSoundTime = now

                entry.soundIndex = entry.soundIndex or 1
                if entry.soundIndex > #d.ids then entry.soundIndex = 1 end
                cs.SoundId = d.ids[entry.soundIndex]
                entry.soundIndex = entry.soundIndex + 1
                if entry.soundIndex > #d.ids then entry.soundIndex = 1 end
            elseif d.id then
                cs.SoundId = d.id
            end

            pcall(function() cs:Stop(); cs.TimePosition = d.skip or 0; cs.Volume = 1; cs:Play() end)
            if d.doublePlay and d.delay then
                entry.timer = task.delay(d.delay, function()
                    entry.timer = nil
                    if not enabled then return end
                    if cs and cs.Parent then pcall(function() cs:Stop(); cs.TimePosition = d.skip or 0; cs.Volume = 1; cs:Play() end) end
                end)
            end
        end

        local function hookSound(entry, snd)
            if not snd:IsA("Sound") then return end
            if snd.Name == "CustomSound" then return end
            if hooked[snd] then return end
            if entry.muted[snd] ~= nil then return end
            entry.muted[snd] = snd.Volume
            hooked[snd] = true
            local function trigger()
                if not enabled then return end
                if snd.Playing or snd.TimePosition > 0 then
                    pcall(function() snd.Volume = 0; snd:Stop() end)
                    playCustom(entry)
                end
            end
            local c1 = snd:GetPropertyChangedSignal("Playing"):Connect(trigger)
            local c2 = snd:GetPropertyChangedSignal("TimePosition"):Connect(trigger)
            table.insert(entry.conns, c1); table.insert(entry.conns, c2)
            local c3
            c3 = snd.AncestryChanged:Connect(function(_, parent)
                if parent then return end
                pcall(function() c1:Disconnect() end); pcall(function() c2:Disconnect() end); pcall(function() c3:Disconnect() end)
                hooked[snd] = nil; entry.muted[snd] = nil
                if entry.timer then pcall(task.cancel, entry.timer); entry.timer = nil end
            end)
            table.insert(entry.conns, c3)
            if snd.Playing then trigger() end
        end

        local function setupTool(tool)
            if tracked[tool] then return end
            local item = ctMatchItem(tool); if not item then return end
            -- Tenta pegar som especifico do skin ativo; fallback para categoria
            local activeSkin = _G.AmbitiousCustomToolSkins and _G.AmbitiousCustomToolSkins[item.key]
            local skinSounds = SOUNDS._skinSounds
            local data = (activeSkin and skinSounds and skinSounds[activeSkin]) or SOUNDS[item.key]
            if not data then return end
            local handle = tool:FindFirstChild("Handle")
            if not handle then
                if pendingHandle[tool] then return end
                local c
                c = tool.ChildAdded:Connect(function(child)
                    if child.Name == "Handle" then
                        pcall(function() c:Disconnect() end); pendingHandle[tool] = nil
                        if enabled then setupTool(tool) end
                    end
                end)
                pendingHandle[tool] = c
                return
            end
            local old = handle:FindFirstChild("CustomSound")
            if old then pcall(function() old:Destroy() end) end
            local cs = Instance.new("Sound")
            cs.Name = "CustomSound"
            if data.ids then cs.SoundId = data.ids[1] else cs.SoundId = data.id end
            cs.Volume = 1; cs.Looped = false
            cs.RollOffMode = Enum.RollOffMode.Inverse
            cs.MaxDistance = 1000; cs.MinDistance = 1000; cs.Parent = handle
            local entry = { sound = cs, data = data, conns = {}, muted = {}, soundIndex = 1, lastSoundTime = 0 }
            tracked[tool] = entry
            for _, d in ipairs(tool:GetDescendants()) do hookSound(entry, d) end
            table.insert(entry.conns, tool.DescendantAdded:Connect(function(d) if tracked[tool] then hookSound(entry, d) end end))
            table.insert(entry.conns, tool.AncestryChanged:Connect(function(_, parent) if not parent then teardown(tool) end end))
        end

        function teardown(tool)
            local entry = tracked[tool]
            if not entry then return end
            if entry.timer then pcall(task.cancel, entry.timer); entry.timer = nil end
            for _, conn in ipairs(entry.conns) do pcall(function() conn:Disconnect() end) end
            if entry.sound then pcall(function() entry.sound:Destroy() end) end
            for snd, vol in pairs(entry.muted) do
                hooked[snd] = nil
                if snd and snd.Parent then pcall(function() snd.Volume = vol end) end
            end
            tracked[tool] = nil
        end

        local function tryRegister(inst) if not enabled then return end; if inst:IsA("Tool") and ctMatchItem(inst) then setupTool(inst) end end
        local function unwatch(container)
            local conns = watchers[container]
            if not conns then return end
            for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
            watchers[container] = nil
        end

        local function watch(container)
            if not container or watchers[container] then return end
            watchers[container] = { container.ChildAdded:Connect(tryRegister) }
            for _, child in ipairs(container:GetChildren()) do tryRegister(child) end
        end

        local function watchAll()
            watch(_LP:FindFirstChildOfClass("Backpack"))
            watch(_LP.Character)
        end

        _LP.ChildAdded:Connect(function(child) if enabled and child:IsA("Backpack") then watch(child) end end)

        _LP.CharacterAdded:Connect(function(char)
            for tool in pairs(tracked) do teardown(tool) end
            for _, c in pairs(pendingHandle) do pcall(function() c:Disconnect() end) end
            table.clear(pendingHandle)
            for container in pairs(watchers) do unwatch(container) end
            if not enabled then return end
            watch(char)
            task.defer(function() if enabled then watchAll() end end)
        end)

        table.insert(CT_JANITORS, function()
            for tool in pairs(tracked) do if not tool.Parent then teardown(tool) end end
            for tool, c in pairs(pendingHandle) do
                if not tool.Parent then pcall(function() c:Disconnect() end); pendingHandle[tool] = nil end
            end
            for container in pairs(watchers) do if not container.Parent then unwatch(container) end end
        end)

        -- Atualiza o som de todas as tools ativas quando o skin muda
        local function refreshSoundsForCat(cat)
            if not enabled then return end
            local activeSkin = _G.AmbitiousCustomToolSkins and _G.AmbitiousCustomToolSkins[cat]
            local skinSounds = SOUNDS._skinSounds
            local newData = (activeSkin and skinSounds and skinSounds[activeSkin]) or SOUNDS[cat]
            if not newData then return end
            for tool, entry in pairs(tracked) do
                local item = ctMatchItem(tool)
                if item and item.key == cat then
                    entry.data = newData
                    entry.soundIndex = 1
                    entry.lastSoundTime = 0
                    if entry.sound and entry.sound.Parent then
                        if newData.ids then
                            entry.sound.SoundId = newData.ids[1]
                        elseif newData.id then
                            entry.sound.SoundId = newData.id
                        end
                    end
                end
            end
        end
        _G.AmbitiousRefreshSoundsForCat = refreshSoundsForCat

        -- Troca o som de um skin especifico em tempo real
        local function setSkinSound(skinKey, soundData)
            SOUNDS._skinSounds[skinKey] = soundData
            -- Atualiza tools que estao com esse skin ativo agora
            for tool, entry in pairs(tracked) do
                local item = ctMatchItem(tool)
                if item then
                    local activeSkin = _G.AmbitiousCustomToolSkins and _G.AmbitiousCustomToolSkins[item.key]
                    if activeSkin == skinKey then
                        entry.data = soundData
                        entry.soundIndex = 1
                        entry.lastSoundTime = 0
                        if entry.sound and entry.sound.Parent then
                            if soundData.ids then
                                entry.sound.SoundId = soundData.ids[1]
                            elseif soundData.id then
                                entry.sound.SoundId = soundData.id
                            end
                        end
                    end
                end
            end
        end
        _G.AmbitiousSetSkinSound = setSkinSound
        _G.AmbitiousGetSkinSounds = function() return SOUNDS._skinSounds end

        _G.AmbitiousCustomSounds = {
            setEnabled = function(on)
                on = on and true or false; enabled = on; _G.AmbitiousCustomSoundsEnabled = on
                if on then watchAll()
                else
                    for tool in pairs(tracked) do teardown(tool) end
                    for _, c in pairs(pendingHandle) do pcall(function() c:Disconnect() end) end
                    table.clear(pendingHandle)
                    for container in pairs(watchers) do unwatch(container) end
                end
            end,
            isEnabled = function() return enabled end,
        }
    end

    _G.AmbitiousRainbowToolsEnabled = false
    _G.AmbitiousTransparentToolsEnabled = false
    _G.AmbitiousCustomToolsEnabled = false
    _G.AmbitiousCustomSoundsEnabled = false

    -- ============================================================
    -- CUSTOM ATTACK ANIMATION
    -- Toca uma AnimationTrack customizada no personagem local sempre
    -- que a tool e ativada (Activated). Funciona client-side apenas:
    -- outros jogadores veem a animacao padrao do jogo, mas o proprio
    -- jogador ve a animacao customizada sobreposta.
    -- ============================================================
    do
        local _LP2 = game:GetService("Players").LocalPlayer

        -- Tabela de IDs de animacao por skin de BAT.
        -- [ADDED] Invincible Slash Attack (139163079496925) e Sword Aura Sabre (122004540368995)
        -- Animacoes tocam SOMENTE na categoria Bat e SOMENTE ao bater (Activated).
        local ATTACK_ANIMS = {
            -- Knife  : apunhalar rapido
            Knife  = "rbxassetid://3337894550",
            -- Katana : Invincible Slash (preciso)
            Katana = "rbxassetid://139163079496925",
        }
        -- Fallback: Invincible Slash se skin nao tiver entrada
        local ATTACK_ANIM_DEFAULT = "rbxassetid://139163079496925"

        local attackAnimEnabled = false
        local loadedTracks = setmetatable({}, { __mode = "k" }) -- [humanoid] = AnimationTrack
        local toolConns = {}
        local charConn = nil

        local function getAnimId()
            local skin = _G.AmbitiousCustomToolSkins and _G.AmbitiousCustomToolSkins["Bat"]
            return ATTACK_ANIMS[skin] or ATTACK_ANIM_DEFAULT
        end

        local function loadTrack(humanoid)
            if not humanoid or not humanoid.Parent then return nil end
            -- [FIX] para track anterior
            if loadedTracks[humanoid] then
                pcall(function() loadedTracks[humanoid]:Stop(0) end)
                pcall(function() loadedTracks[humanoid]:Destroy() end)
                loadedTracks[humanoid] = nil
            end
            local animId = getAnimId()
            -- [FIX] pega o Animator de forma segura (pode estar dentro do Humanoid ou do Character)
            local animator = humanoid:FindFirstChildOfClass("Animator")
            if not animator then
                local char = humanoid.Parent
                if char then animator = char:FindFirstChildOfClass("Animator") end
            end
            if not animator then return nil end
            local ok, track = pcall(function()
                local anim = Instance.new("Animation")
                anim.AnimationId = animId
                return animator:LoadAnimation(anim)
            end)
            if ok and track then
                track.Priority = Enum.AnimationPriority.Action4
                loadedTracks[humanoid] = track
                return track
            end
            return nil
        end

        local _lastPlayAt = 0
        local function playAttack()
            if not attackAnimEnabled then return end
            -- [FIX] debounce: evita spam de animação
            local now = tick()
            if now - _lastPlayAt < 0.3 then return end
            _lastPlayAt = now
            local char = _LP2.Character
            if not char then return end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            -- [FIX] tenta carregar track se não existe ou foi destruído
            local track = loadedTracks[hum]
            if not track or not track.Animation then
                track = loadTrack(hum)
            end
            if track then
                -- para a animação anterior se ainda estiver tocando, reinicia
                pcall(function()
                    if track.IsPlaying then track:Stop(0) end
                    track:Play(0.1, 1, 1)
                end)
            end
        end

        local function hookTool(tool)
            if not tool:IsA("Tool") then return end
            local item = nil
            pcall(function()
                local n = tool.Name:lower()
                if n:find("bat") or n:find("slap") then item = "Bat" end
            end)
            if not item then return end
            local c = tool.Activated:Connect(playAttack)
            table.insert(toolConns, { tool = tool, conn = c })
        end

        local function watchChar(char)
            if not char then return end
            for _, c in ipairs(toolConns) do pcall(function() c.conn:Disconnect() end) end
            table.clear(toolConns)
            for _, child in ipairs(char:GetChildren()) do hookTool(child) end
            char.ChildAdded:Connect(function(child) if attackAnimEnabled then hookTool(child) end end)
            -- Pre-carrega o track no humanoid novo
            task.spawn(function()
                local hum = char:WaitForChild("Humanoid", 5)
                if hum and attackAnimEnabled then loadTrack(hum) end
            end)
        end

        local function startAttackAnim()
            attackAnimEnabled = true
            if charConn then pcall(function() charConn:Disconnect() end) end
            charConn = _LP2.CharacterAdded:Connect(function(char)
                task.wait(0.5); watchChar(char)
            end)
            if _LP2.Character then watchChar(_LP2.Character) end
        end

        local function stopAttackAnim()
            attackAnimEnabled = false
            if charConn then pcall(function() charConn:Disconnect() end); charConn = nil end
            for _, c in ipairs(toolConns) do pcall(function() c.conn:Disconnect() end) end
            table.clear(toolConns)
            for hum, track in pairs(loadedTracks) do
                pcall(function() track:Stop(0) end)
            end
        end

        -- Recarrega o track e os sons quando o skin muda
        local _origSetSkin = _G.AmbitiousSetCustomToolSkin
        _G.AmbitiousSetCustomToolSkin = function(cat, key)
            if _origSetSkin then _origSetSkin(cat, key) end
            if cat == "Bat" and attackAnimEnabled then
                local char = _LP2.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum then loadTrack(hum) end
            end
            -- Atualiza sons ao trocar skin
            if _G.AmbitiousRefreshSoundsForCat then
                pcall(_G.AmbitiousRefreshSoundsForCat, cat)
            end
        end

        _G.AmbitiousAttackAnim = {
            setEnabled = function(on)
                if on then startAttackAnim() else stopAttackAnim() end
            end,
            isEnabled = function() return attackAnimEnabled end,
            setAnimId = function(skin, id)
                ATTACK_ANIMS[skin] = id
            end,
        }
    end
    -- ============================================================
    -- FIM CUSTOM ATTACK ANIMATION
    -- ============================================================
end


local function toggle(key, on)
    cfg[key] = on
    if key == "sounds" then
        if _G.AmbitiousCustomSounds then _G.AmbitiousCustomSounds:setEnabled(on) end
    else
        local m = ({custom = _G.AmbitiousCustomTools, rainbow = _G.AmbitiousRainbowTools,
            transparent = _G.AmbitiousTransparentTools, anim = _G.AmbitiousAttackAnim})[key]
        if m then m.setEnabled(on) end
    end
    save()
end
task.spawn(function()
    task.wait(2)
    for _, k in ipairs({"custom", "rainbow", "transparent", "sounds", "anim"}) do
        if cfg[k] then pcall(toggle, k, true) end
    end
    if _S.skinChangerEnabled then _S.skinChangerApply(true) end
end)
return {
    cfg = cfg, state = _S, toggle = toggle,
    list = function(cat)
        local keys = {}
        for k, a in pairs(_G.AmbitiousCustomToolAssets or {}) do
            if a.cat == cat then table.insert(keys, k) end
        end
        table.sort(keys)
        if #keys == 0 then keys = {_G.AmbitiousCustomToolSkins[cat]} end
        return keys
    end,
    pick = function(cat, key)
        if _G.AmbitiousSetCustomToolSkin then pcall(_G.AmbitiousSetCustomToolSkin, cat, key) end
        _G.AmbitiousCustomToolSkins[cat] = key
        save()
    end,
    setOutfit = function(on) _S.skinChangerEnabled = on; _S.skinChangerApply(on); save() end,
    pickOutfit = function(v)
        _S.skinChangerMode = v
        if _S.skinChangerEnabled then _S.skinChangerApply(true) end
        save()
    end,
}
end)()

end)
pcall(function()
_G.MysteryVX7Skins = (function()
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local InsertService = game:GetService("InsertService")
local MarketplaceService = game:GetService("MarketplaceService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local PlayerGui = LP:WaitForChild("PlayerGui")

-- ============================================================
-- CONFIG
-- ============================================================

local DISCORD_URL = "https://discord.gg/TU_INVITACION" -- Pega aquí el link de tu Discord

local SKINS = {
    {name = "ALIEN",    sub = "Local outfit",           asset = 10997283529},
    {name = "OUTFIT 1", sub = "Local outfit",           asset = 125157548394108},
    {name = "OUTFIT 2", sub = "Local outfit",           asset = 136644276218918},
    {name = "OUTFIT 6", sub = "Headless",               asset = 91274263831244},
    {name = "VX7",      sub = "Signature outfit",       asset = 76479271580913},
    {name = "NEW SKIN", sub = "Invisible legs - visual",asset = 82277826177074},
}

-- IDs par skin (index dans SKINS - 3 = ALIEN, etc.)
local SKIN_ASSETS = {
    [1]  = {ids = {135296002070804, 97875527870836, 16072291686, 135610651695612}},
    [2]  = {ids = {15592661894, 5550364408, 6312623103, 117643913811336}},
    [3]  = {ids = {138754481686105, 83972993348410, 75902648004142, 346678359}},
    [4]  = {ids = {84919411340444, 18852198255, 9843097284, 123913269946783, 72864103625783}},
    [5]  = {ids = {111835011450307, 105131101388933, 89792283174629, 138489178542039}},
    [6]  = {ids = {104705732583473, 1145116885, 9843097284, 15046427166, 128823533211252}},
}

-- ============================================================
-- ÉTAT
-- ============================================================

local State = {
    active = false,
    selected = 1,
    savedWearables = {},
    originalColors = {},
    customColors = {},
    visualParts = {},
    charConn = nil,
    headWatch = nil,
    floatOrbit = nil,
    customDecal = nil,
    generation = 0,
}

local function bumpGen()
    State.generation += 1
    return State.generation
end

-- ============================================================
-- UTILITAIRES
-- ============================================================

local function getChar()
    return LP.Character or LP.CharacterAdded:Wait()
end

local function resetChar()
    for _, c in ipairs(State.visualParts) do
        pcall(function() c:Destroy() end)
    end
    State.visualParts = {}
    if State.charConn then State.charConn:Disconnect() State.charConn = nil end
    if State.headWatch then State.headWatch:Disconnect() State.headWatch = nil end
    if State.floatOrbit then State.floatOrbit:Disconnect() State.floatOrbit = nil end
end

local function getObjects(assetId)
    local ok, objs = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(assetId))
    end)
    if ok and objs and #objs > 0 then return objs end
    local ok2, model = pcall(function() return InsertService:LoadAsset(assetId) end)
    if ok2 and model then return {model} end
    return nil
end

local function findAttachment(char, name)
    for _, o in ipairs(char:GetDescendants()) do
        if o:IsA("Attachment") and o.Name == name
            and not o:FindFirstAncestorWhichIsA("Accessory") then
            return o
        end
    end
end

-- ============================================================
-- MASQUER LE PERSONNAGE (skin galaxy / custom)
-- ============================================================

local function hideWearables(char)
    for _, c in ipairs(char:GetChildren()) do
        if c:IsA("Accessory") or c:IsA("Shirt") or c:IsA("Pants")
            or c:IsA("ShirtGraphic") or c:IsA("CharacterMesh") then
            c:Destroy()
        end
    end
    for _, c in ipairs(char:GetDescendants()) do
        if c:IsA("Decal") or c:IsA("Texture") then
            c:Destroy()
        end
    end
end

-- ============================================================
-- SKIN 1 : KATANA (galaxy/noir)
-- ============================================================

local function applyKatana(char)
    if not char then return end
    local gen = bumpGen()
    task.wait()
    if gen ~= State.generation then return end
    if LP.Character ~= char or not char.Parent then return end

    local WHITE = Color3.fromRGB(235, 235, 240)
    local DARK  = Color3.fromRGB(18, 18, 22)
    local tex = "rbxassetid://159454286"

    hideWearables(char)

    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 1
        head.CanCollide = false
    end

    local bodyParts = {
        "UpperTorso","LowerTorso","Torso",
        "LeftUpperArm","LeftLowerArm","LeftHand",
        "RightUpperArm","RightLowerArm","RightHand",
        "Left Arm","Right Arm",
        "LeftUpperLeg","LeftLowerLeg","LeftFoot",
        "RightUpperLeg","RightLowerLeg","RightFoot",
        "Left Leg","Right Leg",
    }
    local torsoParts = {"UpperTorso","LowerTorso","Torso"}

    for _, name in ipairs(torsoParts) do
        local p = char:FindFirstChild(name)
        if p then
            State.originalColors[p] = p.Color
            p.Color = DARK
            local d1 = Instance.new("Decal", p)
            d1.Texture = tex; d1.Face = Enum.NormalId.Front
            local d2 = Instance.new("Decal", p)
            d2.Texture = tex; d2.Face = Enum.NormalId.Back
        end
    end
    for _, name in ipairs(bodyParts) do
        local p = char:FindFirstChild(name)
        if p then
            State.originalColors[p] = p.Color
            p.Color = DARK
        end
    end

    -- Particules
    if head then
        -- Efeito de partículas removido conforme solicitado.
    end
end

-- ============================================================
-- SKIN 2 : CUSTOM (dark + galaxy head)
-- ============================================================

local function applyCustom(char)
    if not char then return end
    local gen = bumpGen()
    task.wait()
    if gen ~= State.generation then return end
    if LP.Character ~= char or not char.Parent then return end

    local DARK = Color3.fromRGB(18, 18, 22)

    hideWearables(char)

    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 1
        head.CanCollide = false
    end

    local bodyParts = {
        "UpperTorso","LowerTorso","Torso",
        "LeftUpperArm","LeftLowerArm","LeftHand",
        "RightUpperArm","RightLowerArm","RightHand",
        "Left Arm","Right Arm",
    }
    local legs = {"LeftUpperLeg","LeftLowerLeg","LeftFoot","Left Leg"}

    for _, name in ipairs(bodyParts) do
        local p = char:FindFirstChild(name)
        if p then
            State.customColors[p] = p.Color
            p.Color = DARK
        end
    end
    for _, name in ipairs(legs) do
        local p = char:FindFirstChild(name)
        if p then
            p.Transparency = 1
            p.CanCollide = false
        end
    end

    -- Orbite d'étoiles autour de la tête
    if head then
        local folder = Instance.new("Folder", head)
        folder.Name = "GalaxyFire"
        local stars = {}
        for i = 1, 8 do
            local part = Instance.new("Part")
            part.Name = "Star_" .. i
            part.Size = Vector3.new(0.5, 0.5, 0.1)
            part.Transparency = 1
            part.CanCollide = false
            part.Anchored = true
            part.Parent = folder
            local bb = Instance.new("BillboardGui", part)
            bb.Size = UDim2.new(1, 0, 1, 0)
            bb.AlwaysOnTop = true
            bb.LightInfluence = 0
            bb.MaxDistance = 50
            local img = Instance.new("ImageLabel", bb)
            img.Size = UDim2.new(1, 0, 1, 0)
            img.BackgroundTransparency = 1
            img.Image = "rbxasset://textures/particles/sparkles_main.dds"
            img.ScaleType = Enum.ScaleType.Fit
            img.ImageColor3 = Color3.new(1, 1, 1)
            table.insert(stars, {part = part, angle = i / 8 * math.pi * 2})
        end

        State.floatOrbit = RunService.Heartbeat:Connect(function()
            if not State.active or State.selected ~= 2 then return end
            local c = LP.Character
            if not c then return end
            local h = c:FindFirstChild("Head")
            if not h then return end
            local center = h.Position
            local t = os.clock()
            for i, s in ipairs(stars) do
                local a = t * 1.2 + (i - 1) * (math.pi * 2 / #stars)
                local bob = math.sin(t * 3 + i * 0.7) * 0.08
                s.part.Position = center + Vector3.new(
                    math.cos(a) * (0.9 + bob),
                    0.26 * 0.9 + bob,
                    math.sin(a) * (0.9 + bob)
                )
                s.part.CFrame = CFrame.lookAt(s.part.Position, center)
            end
        end)
    end
end

-- ============================================================
-- SKINS 3+ : OUTFITS (assets par ID)
-- ============================================================

local function attachAccessory(acc, char, root, trackVisual)
    local handle = acc:FindFirstChild("Handle") or acc:FindFirstChildWhichIsA("BasePart", true)
    if not handle then return false end

    for _, o in ipairs(acc:GetDescendants()) do
        if o:IsA("BasePart") then
            o.Anchored = false
            o.CanCollide = false
            o.CanTouch = false
            o.CanQuery = false
            o.Massless = true
        end
    end

    acc.Parent = char

    local srcAtt, targetPart
    for _, c in ipairs(handle:GetChildren()) do
        if c:IsA("Attachment") and findAttachment(char, c.Name) then
            srcAtt = c
            break
        end
    end

    if srcAtt then
        local tAtt = findAttachment(char, srcAtt.Name)
        if tAtt and tAtt.Parent and tAtt.Parent:IsA("BasePart") then
            targetPart = tAtt.Parent
            handle.CFrame = tAtt.WorldCFrame * srcAtt.CFrame:Inverse()
        end
    end
    if not targetPart then
        targetPart = char:FindFirstChild("LowerTorso")
            or char:FindFirstChild("Torso")
            or char:FindFirstChild("UpperTorso")
            or root
        handle.CFrame = root.CFrame
    end

    local weld = Instance.new("WeldConstraint")
    weld.Part0 = targetPart
    weld.Part1 = handle
    weld.Parent = handle

    if trackVisual ~= false then
        table.insert(State.visualParts, acc)
    end
    return true
end

local function applyOutfitToRig(char, outfitIndex, trackVisual)
    local data = SKIN_ASSETS[outfitIndex]
    if not data then return end

    hideWearables(char)

    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    -- Headless
    if data.headless then
        local head = char:FindFirstChild("Head")
        if head then
            head.Transparency = 1
            for _, c in ipairs(head:GetDescendants()) do
                if c:IsA("Decal") or c:IsA("Texture") then
                    c.Transparency = 1
                end
            end
        end
    end

    -- Jambes cachées
    if data.hideR then
        for _, n in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot","Right Leg"}) do
            local p = char:FindFirstChild(n)
            if p then p.Transparency = 1 end
        end
    end
    if data.hideL then
        for _, n in ipairs({"LeftUpperLeg","LeftLowerLeg","LeftFoot","Left Leg"}) do
            local p = char:FindFirstChild(n)
            if p then p.Transparency = 1 end
        end
    end

    -- Charge chaque asset
    for _, id in ipairs(data.ids) do
        local objs = getObjects(id)
        if objs then
            for _, obj in ipairs(objs) do
                if obj:IsA("Accessory") or obj:IsA("Accoutrement") then
                    attachAccessory(obj, char, root, trackVisual)
                else
                    -- Accessoire imbriqué
                    for _, sub in ipairs(obj:GetDescendants()) do
                        if sub:IsA("Accessory") or sub:IsA("Accoutrement") then
                            local cloned = sub:Clone()
                            attachAccessory(cloned, char, root, trackVisual)
                        end
                    end
                    -- Vêtements classiques
                    if obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") then
                        for _, existing in ipairs(char:GetChildren()) do
                            if existing.ClassName == obj.ClassName then
                                existing:Destroy()
                            end
                        end
                        local c = obj:Clone()
                        c.Parent = char
                        if trackVisual ~= false then
                            table.insert(State.visualParts, c)
                        end
                    else
                        for _, sub in ipairs(obj:GetDescendants()) do
                            if sub:IsA("Shirt") or sub:IsA("Pants") or sub:IsA("ShirtGraphic") then
                                for _, existing in ipairs(char:GetChildren()) do
                                    if existing.ClassName == sub.ClassName then
                                        existing:Destroy()
                                    end
                                end
                                local c = sub:Clone()
                                c.Parent = char
                                if trackVisual ~= false then
                                    table.insert(State.visualParts, c)
                                end
                            end
                        end
                    end
                    pcall(function() obj:Destroy() end)
                end
            end
        end
    end
end

local function applyOutfit(char, outfitIndex)
    if not char then return end
    local gen = bumpGen()
    task.wait()
    if gen ~= State.generation then return end
    if LP.Character ~= char or not char.Parent then return end

    applyOutfitToRig(char, outfitIndex, true)
end

-- ============================================================
-- STOP
-- ============================================================

local function stopSkin()
    local wasActive = State.active
    bumpGen()
    State.active = false
    resetChar()
    local char = LP.Character
    if char and wasActive then
        for _, c in ipairs(char:GetDescendants()) do
            if c:IsA("Decal") or c:IsA("Texture") then
                c:Destroy()
            end
        end
        for p, col in pairs(State.originalColors) do
            if p and p.Parent then p.Color = col end
        end
        for p, col in pairs(State.customColors) do
            if p and p.Parent then p.Color = col end
        end
        State.originalColors = {}
        State.customColors = {}
        local head = char:FindFirstChild("Head")
        if head then
            head.Transparency = 0
            head.CanCollide = true
        end
        for _, n in ipairs({"LeftUpperLeg","LeftLowerLeg","LeftFoot","Left Leg"}) do
            local p = char:FindFirstChild(n)
            if p then p.Transparency = 0 end
        end
    end
end

-- ============================================================
-- APPLY UNIFIÉ
-- ============================================================

local function applySkin(idx)
    State.selected = math.clamp(idx, 1, #SKINS)
    stopSkin()

    local char = LP.Character
    if not char then return end

    State.active = true

    local sel = State.selected
    applyOutfit(char, sel)
    State.charConn = LP.CharacterAdded:Connect(function(c)
        task.wait(0.6)
        if State.active and State.selected == sel then
            applyOutfit(c, sel)
        end
    end)
end

    local api = { on = false, selected = 1, labels = {} }
    for _, s in ipairs(SKINS) do table.insert(api.labels, s.name) end
    function api.set(on)
        api.on = on and true or false
        if api.on then
            task.spawn(applySkin, api.selected)
        else
            stopSkin()
        end
        if api.setVisual then pcall(api.setVisual, api.on) end
    end
    function api.pick(name)
        for i, label in ipairs(api.labels) do
            if label == name then api.selected = i end
        end
        if api.on then task.spawn(applySkin, api.selected) end
    end
    return api
end)()

end)
task.spawn(function()
local _CFnew = CFrame.new
katanaSkinEnabled = false

local KatanaSkin = (function()
    local Players       = game:GetService("Players")
    local InsertService = game:GetService("InsertService")
    local Lighting2     = game:GetService("Lighting")
    local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
    local LocalPlayer   = Players.LocalPlayer

    local KC = {
        red  = Color3.new(0.784314, 0, 0),
        red2 = Color3.new(1, 0.392157, 0.392157),
        gold = Color3.new(1, 0.72549, 0.196078),
    }

    local State = {
        Skin = "KATANA",
        SkinOrder = { "KATANA", "NONE" },
        LastBat = nil,
        LastAppliedSkin = nil,
        OriginalKatanaTemplate = nil,
        ExactTemplates = {},
        ExactTemplateSearched = {},
        ExactAssetIds = { KATANA = "" },
        Original = {},
    }

    local function findBatForKatanaSkin()
        local char = LocalPlayer.Character
        if char then
            local t = char:FindFirstChild("Bat")
            if t and t:IsA("Tool") then return t end
        end
        local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
        if bp then
            local t = bp:FindFirstChild("Bat")
            if t and t:IsA("Tool") then return t end
        end
        return nil
    end

    local function setPartSafe(part)
        if not part or not part:IsA("BasePart") then return end
        part.Anchored    = false
        part.CanCollide  = false
        part.CanTouch    = false
        part.CanQuery    = false
        part.Massless    = true
    end

    local function weldToHandle(part, handle)
        if not part or not handle or not part:IsA("BasePart") or not handle:IsA("BasePart") then return end
        setPartSafe(part)
        local w = Instance.new("WeldConstraint")
        w.Name   = "FlowerSkin_AssetWeld"
        w.Part0  = handle
        w.Part1  = part
        w.Parent = part
    end

    local function rememberOriginal(tool)
        if not tool then return end
        local handle = tool:FindFirstChild("Handle")
        local slash  = tool:FindFirstChild("Slash")
        State.Original[tool] = State.Original[tool] or {}
        local o = State.Original[tool]
        if handle and handle:IsA("BasePart") and not o.Handle then
            o.Handle = {
                Transparency = handle.Transparency,
                LocalTransparencyModifier = handle.LocalTransparencyModifier,
                CastShadow = handle.CastShadow,
            }
        end
        if slash and slash:IsA("Sound") and not o.SlashSoundId then
            o.SlashSoundId = slash.SoundId
        end
    end

    local function captureKatanaTemplate()
        if State.OriginalKatanaTemplate then return end
        local function scan(container)
            if not container then return end
            local bat = container:FindFirstChild("Bat")
            if not bat then return end
            local folder = bat:FindFirstChild("FlowerSkin_KatanaRealistic")
            local asset  = folder and folder:FindFirstChild("FlowerSkin_AssetKatana")
            if asset then State.OriginalKatanaTemplate = asset:Clone() end
        end
        scan(LocalPlayer:FindFirstChildOfClass("Backpack"))
        scan(LocalPlayer.Character)
    end

    local function hideOriginalHandle(tool, hidden)
        local handle = tool and tool:FindFirstChild("Handle")
        if not handle or not handle:IsA("BasePart") then return end
        rememberOriginal(tool)
        if hidden then
            handle.LocalTransparencyModifier = 1
            handle.Transparency = 1
            handle.CastShadow = false
        else
            local o = State.Original[tool] and State.Original[tool].Handle
            handle.LocalTransparencyModifier = o and o.LocalTransparencyModifier or 0
            handle.Transparency = o and o.Transparency or 0
            handle.CastShadow = o and o.CastShadow
            if handle.CastShadow == nil then handle.CastShadow = true end
        end
    end

    local function setSlashSound(tool, soundId)
        rememberOriginal(tool)
        local slash = tool and tool:FindFirstChild("Slash")
        if slash and slash:IsA("Sound") then
            slash.SoundId = soundId or ((State.Original[tool] and State.Original[tool].SlashSoundId) or slash.SoundId)
        end
    end

    local function removeSkin(tool)
        if not tool then return end
        local oldFolder = tool:FindFirstChild("FlowerSkin_KatanaRealistic")
        if oldFolder then oldFolder:Destroy() end
        local oldLoose = tool:FindFirstChild("FlowerSkin_AssetKatana")
        if oldLoose then oldLoose:Destroy() end
        hideOriginalHandle(tool, false)
        setSlashSound(tool, nil)
    end

    local function addRedVFX(parentPart)
        if not parentPart or not parentPart:IsA("BasePart") then return end
        local existing = parentPart:FindFirstChild("FlowerSkin_ExtraRedVFX")
        if existing then existing:Destroy() end

        local top = Instance.new("Attachment")
        top.Name = "FlowerSkin_ExtraRedVFX"
        top.Position = Vector3.new(0, parentPart.Size.Y * 0.5, 0)
        top.Parent = parentPart

        local bottom = Instance.new("Attachment")
        bottom.Name = "FlowerSkin_ExtraRedVFX_End"
        bottom.Position = Vector3.new(0, -parentPart.Size.Y * 0.5, 0)
        bottom.Parent = parentPart

        local trail = Instance.new("Trail")
        trail.Name = "FlowerSkin_ExtraRedVFX"
        trail.Attachment0 = top
        trail.Attachment1 = bottom
        trail.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, KC.red2),
            ColorSequenceKeypoint.new(1, Color3.new(0.54902, 0, 0)),
        })
        trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 1),
        })
        trail.Lifetime = 0.18
        trail.LightEmission = 0.55
        trail.Parent = parentPart

        local emitter = Instance.new("ParticleEmitter")
        emitter.Name = "FlowerSkin_ExtraRedVFX"
        emitter.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(0.784314, 0, 0)),
            ColorSequenceKeypoint.new(1, KC.red2),
        })
        emitter.LightEmission = 0.55
        emitter.Rate = 14
        emitter.Lifetime = NumberRange.new(0.25, 0.45)
        emitter.Speed = NumberRange.new(0.2, 0.7)
        emitter.SpreadAngle = Vector2.new(12, 12)
        emitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.08),
            NumberSequenceKeypoint.new(1, 0),
        })
        emitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        emitter.Parent = parentPart
    end

    local function newPart(parent, name, size, offset, color, material)
        local p = Instance.new("Part")
        p.Name = name
        p.Size = size
        p.Color = color
        p.Material = material or Enum.Material.Neon
        p.TopSurface = Enum.SurfaceType.Smooth
        p.BottomSurface = Enum.SurfaceType.Smooth
        setPartSafe(p)
        p.Parent = parent
        return p, offset or CFrame.identity
    end

    local EXACT_TEMPLATE_NAMES = {
        KATANA = { "FlowerSkin_AssetKatana", "Katana", "FlowerSkin_KatanaRealistic" },
    }

    local function isScriptObject(inst)
        return inst:IsA("Script") or inst:IsA("LocalScript") or inst:IsA("ModuleScript")
    end

    local function stripScripts(root)
        if not root then return end
        if isScriptObject(root) then root:Destroy(); return end
        for _, inst in ipairs(root:GetDescendants()) do
            if isScriptObject(inst) then inst:Destroy() end
        end
    end

    local function hasAnyBasePart(root)
        if not root then return false end
        if root:IsA("BasePart") then return true end
        return root:FindFirstChildWhichIsA("BasePart", true) ~= nil
    end

    local function isGeneratedProxy(root)
        local ok, v = pcall(function() return root:GetAttribute("CursedBatSkinsGenerated") end)
        return ok and v == true
    end

    local function usableTemplate(root)
        if not root or isGeneratedProxy(root) then return nil end
        if root:IsA("Model") or root:IsA("Tool") or root:IsA("Folder") or root:IsA("BasePart") then
            if hasAnyBasePart(root) then return root end
        end
        return nil
    end

    local function findUsableNamed(root, names)
        if not root then return nil end
        for _, name in ipairs(names) do
            if root.Name == name then
                local d = usableTemplate(root)
                if d then return d end
            end
        end
        for _, name in ipairs(names) do
            local found = root:FindFirstChild(name, true)
            local u = usableTemplate(found)
            if u then return u end
        end
        return nil
    end

    local function assetTextFromId(assetId)
        local raw = tostring(assetId or ""):gsub("%s+", "")
        if raw == "" then return nil end
        if raw:match("^rbxassetid://") or raw:match("^rbxasset://") then return raw end
        if raw:match("^%d+$") then return "rbxassetid://" .. raw end
        return raw
    end

    local function loadExactTemplateFromAssetId(skinName)
        local assetText = assetTextFromId(State.ExactAssetIds[skinName])
        if not assetText then return nil end
        local loaded = {}
        pcall(function() loaded = game:GetObjects(assetText) end)
        if #loaded == 0 then
            local id = tostring(assetText):match("(%d+)")
            if id then
                pcall(function()
                    table.insert(loaded, InsertService:LoadAsset(tonumber(id)))
                end)
            end
        end
        local names = EXACT_TEMPLATE_NAMES[skinName] or {}
        for _, root in ipairs(loaded) do
            local exact = findUsableNamed(root, names) or usableTemplate(root)
            if exact then
                local clone = exact:Clone()
                stripScripts(clone)
                return clone
            end
        end
        return nil
    end

    local function findExactTemplateInGame(skinName)
        local names = EXACT_TEMPLATE_NAMES[skinName]
        if not names then return nil end
        local containers = {
            LocalPlayer.Character,
            LocalPlayer:FindFirstChildOfClass("Backpack"),
            ReplicatedStorage2,
            Lighting2,
            workspace,
        }
        for _, container in ipairs(containers) do
            local source = findUsableNamed(container, names)
            if source then
                local clone = source:Clone()
                stripScripts(clone)
                return clone
            end
        end
        return nil
    end

    local function getExactTemplate(skinName)
        if skinName == "KATANA" and State.OriginalKatanaTemplate then
            return State.OriginalKatanaTemplate
        end
        if State.ExactTemplates[skinName] then return State.ExactTemplates[skinName] end
        if State.ExactTemplateSearched[skinName] then return nil end
        State.ExactTemplateSearched[skinName] = true
        local loaded = loadExactTemplateFromAssetId(skinName) or findExactTemplateInGame(skinName)
        if loaded then State.ExactTemplates[skinName] = loaded end
        return loaded
    end

    local function containerToModel(clone, folder)
        if clone:IsA("Model") then
            clone.Name = "FlowerSkin_AssetKatana"
            clone.Parent = folder
            return clone
        end
        if clone:IsA("BasePart") then
            local model = Instance.new("Model")
            model.Name = "FlowerSkin_AssetKatana"
            model.Parent = folder
            clone.Parent = model
            return model
        end
        if clone:IsA("Tool") or clone:IsA("Folder") then
            local nested = clone:FindFirstChild("FlowerSkin_AssetKatana")
                or clone:FindFirstChildWhichIsA("Model")
                or clone:FindFirstChildWhichIsA("BasePart")
            if nested and nested.Parent == clone then
                nested.Parent = nil
                clone:Destroy()
                return containerToModel(nested, folder)
            end
            local model = Instance.new("Model")
            model.Name = "FlowerSkin_AssetKatana"
            model.Parent = folder
            for _, child in ipairs(clone:GetChildren()) do
                if not isScriptObject(child) then child.Parent = model end
            end
            clone:Destroy()
            return model
        end
        return nil
    end

    local function applyExactMesh(tool, skinName)
        local handle = tool and tool:FindFirstChild("Handle")
        if not handle or not handle:IsA("BasePart") then return false end
        local template = getExactTemplate(skinName)
        if not template then return false end

        local folder = Instance.new("Folder")
        folder.Name = "FlowerSkin_KatanaRealistic"
        folder.Parent = tool

        local model = containerToModel(template:Clone(), folder)
        if not model or not hasAnyBasePart(model) then
            folder:Destroy()
            return false
        end
        stripScripts(model)
        pcall(function() model:SetAttribute("CursedBatSkinsExactMesh", true) end)

        local firstPart
        for _, inst in ipairs(model:GetDescendants()) do
            if inst:IsA("BasePart") then
                firstPart = firstPart or inst
                setPartSafe(inst)
            end
        end
        if not firstPart then folder:Destroy(); return false end

        if model:IsA("Model") then
            model.PrimaryPart = model.PrimaryPart or firstPart
            pcall(function() model:PivotTo(handle.CFrame) end)
        end
        for _, inst in ipairs(model:GetDescendants()) do
            if inst:IsA("BasePart") then weldToHandle(inst, handle) end
        end

        local vfxPart = model:FindFirstChild("SharpParts", true)
            or model:FindFirstChild("WeaponPart", true)
            or model:FindFirstChild("Handle", true)
            or firstPart
        if vfxPart and not vfxPart:FindFirstChild("FlowerSkin_ExtraRedVFX") then
            addRedVFX(vfxPart)
        end
        return true
    end

    local function buildProxyModel(tool, skinName)
        local handle = tool and tool:FindFirstChild("Handle")
        if not handle or not handle:IsA("BasePart") then return nil end

        local folder = Instance.new("Folder")
        folder.Name = "FlowerSkin_KatanaRealistic"
        folder.Parent = tool

        local model = Instance.new("Model")
        model.Name = "FlowerSkin_AssetKatana"
        model:SetAttribute("CursedBatSkinsGenerated", true)
        model.Parent = folder

        local parts = {}
        local function add(name, size, offset, color, material)
            local part, cfOffset = newPart(model, name, size, offset, color, material)
            part.CFrame = handle.CFrame * cfOffset
            weldToHandle(part, handle)
            table.insert(parts, part)
            return part
        end

        if skinName == "KATANA" then
            add("Handle2", Vector3.new(0.22, 1.0, 0.22), CFrame.new(0, -0.85, 0), Color3.new(0.04, 0.04, 0.045), Enum.Material.Metal)
            local sharp = add("SharpParts", Vector3.new(0.22, 3.35, 0.12), CFrame.new(0, 1.05, 0), KC.red2, Enum.Material.Neon)
            add("WeaponPart", Vector3.new(0.3, 2.7, 0.08), CFrame.new(0.08, 1.15, 0), KC.red, Enum.Material.Neon)
            add("NeonAccent", Vector3.new(0.75, 0.12, 0.42), CFrame.new(0, -0.28, 0), KC.gold, Enum.Material.Neon)
            addRedVFX(sharp)
        end
        model.PrimaryPart = parts[1]
        return model
    end

    local SKIN_SOUND_IDS = {
        KATANA = "rbxassetid://111808555599832",
    }

    local function applySkin(skinName)
        captureKatanaTemplate()
        local tool = findBatForKatanaSkin()
        if not tool then
            State.LastBat = nil
            State.LastAppliedSkin = nil
            return false
        end
        rememberOriginal(tool)
        removeSkin(tool)
        if skinName == "NONE" then
            State.LastBat = tool
            State.LastAppliedSkin = skinName
            return true
        end
        hideOriginalHandle(tool, true)
        setSlashSound(tool, SKIN_SOUND_IDS[skinName])
        if not applyExactMesh(tool, skinName) then
            buildProxyModel(tool, skinName)
        end
        local handle = tool:FindFirstChild("Handle")
        if handle then
            local fire = handle:FindFirstChildOfClass("Fire") or handle:FindFirstChild("Fire")
            if fire and fire:IsA("Fire") then
                fire.Enabled = true
                fire.Color = KC.red
                fire.SecondaryColor = KC.red2
            end
        end
        State.LastBat = tool
        State.LastAppliedSkin = skinName
        return true
    end

    return {
        State = State,
        ApplySkin = applySkin,
        SetExactAssetId = function(assetId)
            State.ExactAssetIds.KATANA = tostring(assetId or "")
            State.ExactTemplateSearched.KATANA = nil
            State.ExactTemplates.KATANA = nil
        end,
    }
end)()

_G.CursedBatKatana = KatanaSkin

task.spawn(function()
    while true do
        if katanaSkinEnabled then
            local bat
            local c = LP.Character
            if c then
                local t = c:FindFirstChild("Bat")
                if t and t:IsA("Tool") then bat = t end
            end
            if not bat then
                local bp = LP:FindFirstChildOfClass("Backpack")
                if bp then
                    local t = bp:FindFirstChild("Bat")
                    if t and t:IsA("Tool") then bat = t end
                end
            end
            if bat and (bat ~= KatanaSkin.State.LastBat or KatanaSkin.State.LastAppliedSkin ~= "KATANA") then
                pcall(function() KatanaSkin.ApplySkin("KATANA") end)
            end
        end
        task.wait(0.5)
    end
end)

minecraftBatSkinEnabled = false
minecraftBatSkinColorMode = "Default"
MinecraftBatSetVisual = nil
MinecraftBatColorSelector = nil

local MinecraftBatSkin = (function()
    local MB_ASSET_ID = "rbxassetid://18566246244"
    local MB_POS_OFFSET = _CFnew(-0.02, -0.52, -0.2)
    local MB_ROT_OFFSET = CFrame.Angles(math.rad(45), math.rad(0), math.rad(5))
    local MB_SCALE = 2

    local MB_COLORS = {
        ["Default"]       = nil,
        ["Abyss Blue"]    = Color3.fromRGB(0, 40, 150),
        ["Venom Green"]   = Color3.fromRGB(20, 255, 50),
        ["Royal Gold"]    = Color3.fromRGB(255, 200, 0),
        ["Velvet Rose"]   = Color3.fromRGB(220, 20, 100),
        ["Crimson Night"] = Color3.fromRGB(90, 0, 20),
    }

    local State = {
        enabled = false,
        colorMode = "Default",
        cachedVisualPart = nil,
        rgbConnection = nil,
    }

    local okLoad, objects = pcall(function() return game:GetObjects(MB_ASSET_ID) end)
    if okLoad and objects and #objects > 0 then
        local model = objects[1]
        State.cachedVisualPart = model:IsA("BasePart") and model
            or model:FindFirstChildWhichIsA("BasePart", true)
    end

    local function mbSetColor(visual, color)
        if not visual or not color then return end
        visual.Color = color
        if visual:IsA("UnionOperation") then
            pcall(function() visual.UsePartColor = true end)
        end
        local sm = visual:FindFirstChildWhichIsA("SpecialMesh")
        if sm then
            sm.VertexColor = Vector3.new(color.R, color.G, color.B)
        end
    end

    local function mbFindBat()
        local char = LP.Character
        if char then
            local t = char:FindFirstChild("Bat")
            if t and t:IsA("Tool") then return t end
        end
        local bp = LP:FindFirstChildOfClass("Backpack")
        if bp then
            local t = bp:FindFirstChild("Bat")
            if t and t:IsA("Tool") then return t end
        end
        return nil
    end

    local function mbRemoveVisual(tool)
        if not tool then return end
        local old = tool:FindFirstChild("CustomUnionVisual")
        if old then pcall(function() old:Destroy() end) end
        local handle = tool:FindFirstChild("Handle")
        if handle then
            handle.Transparency = 0
            for _, child in ipairs(handle:GetChildren()) do
                if child:IsA("SpecialMesh") or child:IsA("Mesh") or child:IsA("Decal") then
                    pcall(function() child.Transparency = 0 end)
                end
            end
        end
    end

    local function mbApplyVisual(tool)
        if not tool or tool.Name ~= "Bat" or not State.cachedVisualPart then return end
        local handle = tool:WaitForChild("Handle", 2)
        if not handle then return end

        local oldVisual = tool:FindFirstChild("CustomUnionVisual")
        if oldVisual then oldVisual:Destroy() end

        handle.Transparency = 1
        for _, child in ipairs(handle:GetChildren()) do
            if child:IsA("SpecialMesh") or child:IsA("Mesh") or child:IsA("Decal") then
                pcall(function() child.Transparency = 1 end)
            end
        end

        local newVisual = State.cachedVisualPart:Clone()
        newVisual.Name = "CustomUnionVisual"
        newVisual.CanCollide = false
        newVisual.Massless = true
        newVisual.Anchored = false

        local tempModel = Instance.new("Model")
        newVisual.Parent = tempModel
        tempModel.PrimaryPart = newVisual
        pcall(function() tempModel:ScaleTo(MB_SCALE) end)
        newVisual.Parent = nil
        tempModel:Destroy()

        if State.colorMode == "RGB" then
            mbSetColor(newVisual, Color3.fromHSV(tick() % 3 / 3, 1, 1))
        elseif MB_COLORS[State.colorMode] then
            mbSetColor(newVisual, MB_COLORS[State.colorMode])
        end

        for _, child in ipairs(newVisual:GetChildren()) do
            if child:IsA("Weld") or child:IsA("WeldConstraint") then child:Destroy() end
        end

        newVisual.CFrame = handle.CFrame * MB_POS_OFFSET * MB_ROT_OFFSET
        newVisual.Parent = tool

        local weld = Instance.new("WeldConstraint")
        weld.Part0 = handle
        weld.Part1 = newVisual
        weld.Parent = newVisual
    end

    local function mbStartRGB()
        if State.rgbConnection then return end
        State.rgbConnection = RunService.RenderStepped:Connect(function()
            if not State.enabled or State.colorMode ~= "RGB" then return end
            local tool = mbFindBat()
            if not tool then return end
            local visual = tool:FindFirstChild("CustomUnionVisual")
            if visual then
                mbSetColor(visual, Color3.fromHSV(tick() % 3 / 3, 1, 1))
            end
        end)
    end

    local function mbStopRGB()
        if State.rgbConnection then
            State.rgbConnection:Disconnect()
            State.rgbConnection = nil
        end
    end

    return {
        State   = State,
        Colors  = MB_COLORS,
        FindBat = mbFindBat,
        Apply   = function()
            if not State.enabled then return end
            local tool = mbFindBat()
            if tool then mbApplyVisual(tool) end
            if State.colorMode == "RGB" then mbStartRGB() end
        end,
        Remove  = function()
            mbStopRGB()
            local char = LP.Character
            if char then
                local t = char:FindFirstChild("Bat")
                if t then mbRemoveVisual(t) end
            end
            local bp = LP:FindFirstChildOfClass("Backpack")
            if bp then
                local t = bp:FindFirstChild("Bat")
                if t then mbRemoveVisual(t) end
            end
        end,
        SetColorMode = function(mode)
            State.colorMode = mode
            if not State.enabled then return end
            if mode == "RGB" then mbStartRGB() else mbStopRGB() end
            local tool = mbFindBat()
            if tool then mbApplyVisual(tool) end
        end,
    }
end)()

task.spawn(function()
    while true do
        if minecraftBatSkinEnabled then
            MinecraftBatSkin.State.enabled = true
            local tool = MinecraftBatSkin.FindBat()
            if tool and not tool:FindFirstChild("CustomUnionVisual") then
                pcall(MinecraftBatSkin.Apply)
            end
        else
            MinecraftBatSkin.State.enabled = false
        end
        task.wait(0.5)
    end
end)

_G.MysteryMinecraftBat = MinecraftBatSkin
end)
-- ===== TRON TRAIL (portado do Mayy Hub) =====
do
    local TT = { objects = {}, trails = {}, moving = false, root = nil, humanoid = nil, position = nil, color = nil }
    local conn = nil
    if S.tronTrailEnabled == nil then S.tronTrailEnabled = true end

    local function clearAll()
        TT.root, TT.humanoid, TT.position, TT.color = nil, nil, nil, nil
        TT.moving = false
        for _, o in ipairs(TT.objects) do pcall(function() o:Destroy() end) end
        TT.objects, TT.trails = {}, {}
    end

    local function build(root, hum)
        clearAll()
        TT.root, TT.humanoid, TT.position = root, hum, root.Position
        for _, ch in ipairs(root:GetChildren()) do
            if ch:GetAttribute("MysteryTronEffect") == true then ch:Destroy() end
        end
        local layers = {
            { name = "Aurora", top = 0.9, bottom = -1.1, alpha = 0.68, lifetime = 0.5 },
            { name = "Blade", top = 0.12, bottom = -0.12, alpha = 0.05, lifetime = 0.44 },
            { name = "Edge", top = 0.045, bottom = -0.045, alpha = 0, lifetime = 0.36 },
        }
        for i, L in ipairs(layers) do
            local atts = {}
            for j, y in ipairs({ L.top, L.bottom }) do
                local a = Instance.new("Attachment")
                a.Name = "MysteryTron" .. L.name .. j
                a.Position = Vector3.new(0, y, root.Size.Z * 0.5 + 0.35)
                a:SetAttribute("MysteryTronEffect", true)
                a.Parent = root
                atts[j] = a
                TT.objects[#TT.objects + 1] = a
            end
            local tr = Instance.new("Trail")
            TT.objects[#TT.objects + 1] = tr
            tr.Name = "MysteryTron" .. L.name
            tr:SetAttribute("MysteryTronEffect", true)
            tr.Attachment0, tr.Attachment1 = atts[1], atts[2]
            tr.Enabled = false
            tr.FaceCamera = true
            tr.Lifetime = L.lifetime
            tr.MinLength = 0.03
            tr.MaxLength = 28
            tr.LightEmission = 1
            tr.LightInfluence = 0
            tr.WidthScale = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.35, 0.9),
                NumberSequenceKeypoint.new(0.8, 0.32),
                NumberSequenceKeypoint.new(1, 0),
            })
            tr.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, L.alpha),
                NumberSequenceKeypoint.new(0.45, math.min(0.95, L.alpha + 0.13)),
                NumberSequenceKeypoint.new(0.8, 0.83),
                NumberSequenceKeypoint.new(1, 1),
            })
            tr.Parent = root
            TT.trails[i] = tr
        end
    end

    local function updateColor()
        local accent = S.themeColor or Color3.fromRGB(58, 128, 245)
        if accent == TT.color then return end
        TT.color = accent
        for i, tr in ipairs(TT.trails) do
            local light = accent:Lerp(Color3.new(1, 1, 1), i == 3 and 0.68 or 0.24)
            tr.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, light),
                ColorSequenceKeypoint.new(0.28, accent),
                ColorSequenceKeypoint.new(1, accent:Lerp(Color3.new(0, 0, 0), 0.22)),
            })
        end
    end

    local function step(dt)
        if not S.tronTrailEnabled then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then
            if TT.root then clearAll() end
            return
        end
        if TT.root ~= root or not TT.trails[1] or not TT.trails[1].Parent then build(root, hum) end
        updateColor()
        local pos = root.Position
        local delta = pos - (TT.position or pos)
        TT.position = pos
        local flatSpeed = Vector3.new(delta.X, 0, delta.Z).Magnitude
        local teleported = dt <= 0 or dt > 0.25 or delta.Magnitude > math.max(24, dt * 600)
        local moving = not teleported and flatSpeed / math.max(dt, 0.001) > 2.5 and not hum.Sit
        if teleported then
            for _, tr in ipairs(TT.trails) do tr:Clear() end
        end
        if TT.moving ~= moving then
            TT.moving = moving
            for _, tr in ipairs(TT.trails) do
                if moving then tr:Clear() end
                tr.Enabled = moving
            end
        end
    end

    F.setTronTrail = function(on, skipSave)
        S.tronTrailEnabled = on == true
        if S.tronTrailEnabled then
            if not conn then conn = RunService.Heartbeat:Connect(step) end
        else
            if conn then conn:Disconnect(); conn = nil end
            clearAll()
        end
        if VS and VS.setTronTrailVisual then pcall(function() VS.setTronTrailVisual(S.tronTrailEnabled) end) end
        if skipSave ~= true and F.saveConfig then
            task.defer(function() pcall(function() F.saveConfig() end) end)
        end
    end
    LP.CharacterRemoving:Connect(clearAll)
    F.setTronTrail(S.tronTrailEnabled ~= false, true)
end

-- ===== ANTI BAT (portado do mystery_bat_v2_melhor / Realscam Hub) =====
-- Spike de velocidade XZ (1000/1000) restaurado no RenderStepped seguinte,
-- com pausa automatica enquanto o personagem esta em ragdoll / physics / falling down.
do
    local AntiBatConn = nil
    local _antiBatPaused = false

    local function stopAntiBat2()
        if AntiBatConn then
            pcall(function() AntiBatConn:Disconnect() end)
            AntiBatConn = nil
        end
        _antiBatPaused = false
        _G._AmbitiousAntiBatDesiredXZ = nil
        _G._AmbitiousAntiBatSpiking = false
    end

    local function startAntiBat2()
        stopAntiBat2()
        AntiBatConn = RunService.Heartbeat:Connect(function()
            if not _G.AmbitiousAntiBatEnabled then return end
            -- TP Bat controla a propria posicao: o spike jogaria o personagem pra longe
            if tpBatEnabled == true then return end
            local character = LP.Character
            if character and character:FindFirstChild("HumanoidRootPart") then
                local rootPart = character.HumanoidRootPart
                local hum = character:FindFirstChildOfClass("Humanoid")
                -- Detecta hit: estado ragdoll/physics = fomos atingidos
                if hum then
                    local st = hum:GetState()
                    if st == Enum.HumanoidStateType.Physics
                    or st == Enum.HumanoidStateType.Ragdoll
                    or st == Enum.HumanoidStateType.FallingDown then
                        if not _antiBatPaused then
                            _antiBatPaused = true
                            task.delay(0.001, function() _antiBatPaused = false end)
                        end
                        return
                    end
                end
                if _antiBatPaused then return end
                local originalX = rootPart.Velocity.X
                local originalZ = rootPart.Velocity.Z
                _G._AmbitiousAntiBatSpiking = true
                rootPart.Velocity = Vector3.new(1000, rootPart.Velocity.Y, 1000)
                RunService.RenderStepped:Wait()
                if tpBatEnabled == true then
                    if rootPart.Parent then rootPart.Velocity = Vector3.zero end
                    _G._AmbitiousAntiBatSpiking = false
                    return
                end
                if rootPart.Parent then
                    -- Se o motor de speed pediu uma X/Z, reaplica ela
                    local want = _G._AmbitiousAntiBatDesiredXZ
                    if want then
                        rootPart.Velocity = Vector3.new(want.X, rootPart.Velocity.Y, want.Z)
                    else
                        rootPart.Velocity = Vector3.new(originalX, rootPart.Velocity.Y, originalZ)
                    end
                end
                _G._AmbitiousAntiBatSpiking = false
            end
        end)
    end

    _G.AmbitiousAntiBatEnabled = false
    S.antiBatEnabled = false

    F.setAntiBat = function(on)
        on = on == true
        _G.AmbitiousAntiBatEnabled = on
        S.antiBatEnabled = on
        if on then pcall(startAntiBat2) else pcall(stopAntiBat2) end
        if VS and VS.setAntiBatVisual then pcall(function() VS.setAntiBatVisual(on) end) end
    end
    F.isAntiBatOn = function() return _G.AmbitiousAntiBatEnabled == true end

    -- watchdog: garante que o motor segue o estado
    task.spawn(function()
        while true do
            task.wait(0.5)
            if _G.AmbitiousAntiBatEnabled then
                if not AntiBatConn then pcall(startAntiBat2) end
            elseif AntiBatConn then
                pcall(stopAntiBat2)
            end
        end
    end)

    LP.CharacterAdded:Connect(function()
        task.wait(0.3)
        if _G.AmbitiousAntiBatEnabled then pcall(startAntiBat2) else pcall(stopAntiBat2) end
    end)
end

-- ===== CONFUSER (portado do Mayy Hub) =====
-- Segurando brainrot: gira o personagem rapido pelas 4 direcoes em volta do alvo
-- e toca os emotes de giro (V1 / V2 / V3 / VAll). Desligado por padrao.
do
    local CF = {
        enabled = false, mode = "v1", conn = nil, phase = 0, nextFlip = 0,
        tracks = {}, idCache = {}, FLIP_INTERVAL = 0.008,
        EMOTES = {
            v1 = { id = 125227030835962, name = "Godly Vortex Emote" },
            v2 = { id = 130836074181150, name = "LIMITED Body Tornado" },
            v3 = { id = 129336210131513, name = "Tornado Spinner" },
        },
    }

    local function modeLabel(m)
        m = tostring(m or "v1"):lower()
        if m == "vall" or m == "all" then return "VAll" end
        if m == "v3" then return "V3" end
        if m == "v2" then return "V2" end
        return "V1"
    end

    local function stopEmotes()
        for _, tr in pairs(CF.tracks) do
            pcall(function() if tr then tr:Stop(0.12); tr:Destroy() end end)
        end
        table.clear(CF.tracks)
    end

    local function resolveAnimId(id)
        id = tonumber(id)
        if not id then return nil end
        if CF.idCache[id] then return CF.idCache[id] end
        local found = nil
        pcall(function()
            local objs
            if game.GetObjects then objs = game:GetObjects("rbxassetid://" .. tostring(id)) end
            if type(objs) == "table" then
                local function scan(o)
                    if not o then return false end
                    if o:IsA("Animation") and o.AnimationId and o.AnimationId ~= "" then
                        found = o.AnimationId
                        return true
                    end
                    for _, c in ipairs(o:GetChildren()) do if scan(c) then return true end end
                    return false
                end
                for _, o in ipairs(objs) do
                    if scan(o) then break end
                    pcall(function() o:Destroy() end)
                end
            end
        end)
        if not found then found = "rbxassetid://" .. tostring(id) end
        CF.idCache[id] = found
        return found
    end

    local function playEmote(key, hum)
        if not hum then return end
        local cur = CF.tracks[key]
        if cur and cur.IsPlaying then return end
        local def = CF.EMOTES[key]
        if not def then return end
        local animId = resolveAnimId(def.id)
        if not animId then return end
        pcall(function()
            if CF.tracks[key] then
                pcall(function() CF.tracks[key]:Stop(0) end)
                CF.tracks[key] = nil
            end
            local animator = hum:FindFirstChildOfClass("Animator")
            if not animator then
                animator = Instance.new("Animator")
                animator.Parent = hum
            end
            local anim = Instance.new("Animation")
            anim.AnimationId = animId
            local track = animator:LoadAnimation(anim)
            track.Looped = true
            track.Priority = Enum.AnimationPriority.Action4
            track:Play(0.15)
            CF.tracks[key] = track
        end)
        pcall(function()
            if typeof(hum.PlayEmote) == "function" and def.name then hum:PlayEmote(def.name) end
        end)
    end

    local function applyEmotes(hum)
        if not hum then return end
        local m = tostring(CF.mode or "v1"):lower()
        if m == "all" then m = "vall" end
        local want = {}
        if m == "vall" then want.v1, want.v2, want.v3 = true, true, true
        elseif m == "v2" then want.v2 = true
        elseif m == "v3" then want.v3 = true
        else want.v1 = true end
        for key, tr in pairs(CF.tracks) do
            if not want[key] then
                pcall(function() if tr then tr:Stop(0.1); tr:Destroy() end end)
                CF.tracks[key] = nil
            end
        end
        for key in pairs(want) do
            local tr = CF.tracks[key]
            if not (tr and tr.IsPlaying) then playEmote(key, hum) end
        end
    end

    local function closestRoot()
        local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not myRoot then return nil end
        local best, bestD = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                local r = plr.Character:FindFirstChild("HumanoidRootPart")
                local h = plr.Character:FindFirstChildOfClass("Humanoid")
                if r and h and h.Health > 0 then
                    local d = (r.Position - myRoot.Position).Magnitude
                    if d < bestD then best, bestD = r, d end
                end
            end
        end
        return best
    end

    local function carrying()
        local ok, res = pcall(function()
            return F.isCarryingBrainrot and F.isCarryingBrainrot(LP.Character) == true
        end)
        return ok and res == true
    end

    local function combatActive()
        return S.autoBatEnabled == true or aimbotEnabled == true or tpBatEnabled == true
            or (F.isAimbotBatV2On and F.isAimbotBatV2On() == true)
            or S._bodyLockWanted == true or S.dropActive == true or _G.IsDropping == true
    end

    local function release()
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = true end
        stopEmotes()
    end

    F.stopConfuser = function()
        CF.enabled = false
        if CF.conn then pcall(function() CF.conn:Disconnect() end); CF.conn = nil end
        stopEmotes()
        if not (S._bodyLockWanted == true) then
            local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.AutoRotate = true end
        end
        if VS and VS.setConfuserVisual then pcall(function() VS.setConfuserVisual(false) end) end
    end

    F.startConfuser = function()
        if CF.conn then pcall(function() CF.conn:Disconnect() end); CF.conn = nil end
        stopEmotes()
        CF.enabled = true
        CF.phase = 0
        CF.nextFlip = 0
        task.spawn(function()
            for _, def in pairs(CF.EMOTES) do pcall(resolveAnimId, def.id) end
        end)
        CF.conn = RunService.Heartbeat:Connect(function()
            if not CF.enabled then return end
            if combatActive() then release(); return end
            if not carrying() then release(); return end
            local char = LP.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not root or not hum or hum.Health <= 0 then return end
            hum.AutoRotate = false
            applyEmotes(hum)
            local now = tick()
            if now >= (CF.nextFlip or 0) then
                CF.phase = ((CF.phase or 0) + 1) % 4
                CF.nextFlip = now + (tonumber(CF.FLIP_INTERVAL) or 0.008)
            end
            local target = closestRoot()
            local flat
            if target then
                local d = target.Position - root.Position
                flat = Vector3.new(d.X, 0, d.Z)
            end
            if not flat or flat.Magnitude < 0.05 then
                flat = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z)
            end
            if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) end
            flat = flat.Unit
            local right = Vector3.new(-flat.Z, 0, flat.X)
            local p = (CF.phase or 0) % 4
            local dir
            if p == 0 then dir = flat elseif p == 1 then dir = right elseif p == 2 then dir = -flat else dir = -right end
            local look = root.Position + dir * 8 + Vector3.new(0, 0.2, 0)
            pcall(function()
                root.CFrame = CFrame.new(root.Position, Vector3.new(look.X, root.Position.Y, look.Z))
                root.AssemblyAngularVelocity = Vector3.zero
            end)
        end)
        if VS and VS.setConfuserVisual then pcall(function() VS.setConfuserVisual(true) end) end
    end

    F.cycleConfuserMode = function()
        local order = { "v1", "v2", "v3", "vall" }
        local idx = 1
        for i, m in ipairs(order) do if m == CF.mode then idx = i break end end
        CF.mode = order[(idx % #order) + 1]
        stopEmotes()
        return modeLabel(CF.mode)
    end
    F.getConfuserModeLabel = function() return modeLabel(CF.mode) end
    F.isConfuserOn = function() return CF.enabled == true end

    LP.CharacterRemoving:Connect(function() stopEmotes() end)
end

local AP_L1,AP_L2 = Vector3.new(-476.47,-6.28,92.73),Vector3.new(-483.12,-4.95,94.81); local AP_R1,AP_R2 = Vector3.new(-476.16,-6.52,25.62),Vector3.new(-483.06,-5.03,25.48); local isCurrentlyStealing = false; local autoStealConnection = nil; local barResetTween = nil; local stealGen = 0; local autoStealEnabled = false; local selectedStealMode = "V1"; local autoStealRadius = 20; local AceStealRadii = {Normal = 20, Semi = 20}; local autoGrabStopEnabled, autoGrabStopTime, autoGrabDelayRadius = true, 1.00, 8 local Steal = { AutoStealEnabled = false, StealRadius = 20, StealDuration = 1.3,
Data = {}, AutoGrabStopEnabled = true, AutoGrabStopTime = 1.00, AutoGrabDelayRadius = 8, } local progressRadLbl, progressFill, progressPct = nil, nil, nil local setupStealBarAPI, resetProgressBar, AceAutoStealSync, startAutoSteal, stopAutoSteal local stealsCount = 0; local function stealBarColor() return S.themeColor or COLORS.accent or Color3.fromRGB(245, 245, 247) end local function syncStealAliases()
Steal.AutoGrabStopEnabled = autoGrabStopEnabled == true; Steal.AutoGrabStopTime = tonumber(autoGrabStopTime) or 1.00; Steal.AutoGrabDelayRadius = tonumber(autoGrabDelayRadius) or 8; Steal.StealRadius = tonumber(autoStealRadius) or Steal.StealRadius or 20; Steal.AutoStealEnabled = autoStealEnabled == true end local function resetProgressVisuals() if progressPct then progressPct.Text = "0%" end if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0); progressFill.BackgroundColor3 = stealBarColor() end end resetProgressBar = resetProgressVisuals setupStealBarAPI = function() end
local function getPromptWorldPos(prompt) if not prompt then return nil end local ok, pos = pcall(function() local p = prompt.Parent if p and p:IsA("Attachment") then return p.WorldPosition end if p and p:IsA("BasePart") then return p.Position end if p and p.Parent and p.Parent:IsA("BasePart") then return p.Parent.Position end local ad = prompt.Parent if ad and ad:IsA("Attachment") and ad.Parent and ad.Parent:IsA("BasePart") then return ad.Parent.Position end return nil end) return ok and pos or nil end function Steal.IsMyPlot(plotName) local plots = workspace:FindFirstChild("Plots")
if not plots then return false end local plot = plots:FindFirstChild(plotName) if not plot then return false end local sign = plot:FindFirstChild("PlotSign") if sign then local yourBase = sign:FindFirstChild("YourBase") if yourBase and yourBase:IsA("BillboardGui") then return yourBase.Enabled == true end end local ok, owned = pcall(function() local conf = plot:FindFirstChild("Configuration") or plot:FindFirstChild("Config") if conf then local owner = conf:FindFirstChild("Owner") or conf:FindFirstChild("Player") if owner then local v = owner.Value
if typeof(v) == "Instance" and v:IsA("Player") then return v == LP end if type(v) == "string" then return v == LP.Name or v == tostring(LP.UserId) end end end return false end) return ok and owned or false end local function isStealPrompt(prompt) if not prompt or not prompt:IsA("ProximityPrompt") then return false end local at = (prompt.ActionText or ""):lower(); local ot = (prompt.ObjectText or ""):lower() if at:find("steal", 1, true) or ot:find("steal", 1, true) then return true end return false end function Steal.FindNearestPrompt() local character = LP.Character
if not character then return nil, nil end local root = character:FindFirstChild("HumanoidRootPart") if not root then return nil, nil end local plots = workspace:FindFirstChild("Plots") if not plots then return nil, nil end local nearestPrompt, nearestDistance, nearestPodName = nil, math.huge, nil; local radius = tonumber(Steal.StealRadius) or tonumber(autoStealRadius) or 20 for _, plot in ipairs(plots:GetChildren()) do if plot:IsA("Model") and not Steal.IsMyPlot(plot.Name) then local pods = plot:FindFirstChild("AnimalPodiums") if pods then for _, pod in ipairs(pods:GetChildren()) do
pcall(function() local base = pod:FindFirstChild("Base") local spawnPart = base and base:FindFirstChild("Spawn") if spawnPart then local distance = (spawnPart.Position - root.Position).Magnitude if distance < nearestDistance and distance <= radius then local found = nil; local attachment = spawnPart:FindFirstChild("PromptAttachment") if attachment then for _, child in ipairs(attachment:GetChildren()) do if isStealPrompt(child) then found = child; break end end end if not found then for _, child in ipairs(spawnPart:GetDescendants()) do if isStealPrompt(child) then found = child; break end end
end if found then nearestPrompt = found; nearestDistance = distance; nearestPodName = pod.Name end end end end) end end end end return nearestPrompt, nearestPodName end Steal.updateProgress = function(elapsed, duration) if progressFill then local progress = math.clamp(elapsed / duration, 0, 1); progressFill.Size = UDim2.new(progress, 0, 1, 0); progressFill.BackgroundColor3 = stealBarColor() end if progressPct then progressPct.Text = string.format("%d%%", math.floor(math.clamp(elapsed / duration, 0, 1) * 100)) end end Steal.checkCancelled = function(prompt)
local char = LP.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart") if not prompt or not prompt.Parent then return true end local pos = getPromptWorldPos(prompt) if not pos and prompt.Parent and prompt.Parent.Parent and prompt.Parent.Parent:IsA("BasePart") then pos = prompt.Parent.Parent.Position end if hrp and pos then local radius = tonumber(Steal.StealRadius) or 20 if (hrp.Position - pos).Magnitude > radius + 4 then return true end end return false end Steal.runPhase1 = function(data, prompt, duration, startTime)
local stopAt = tonumber(autoGrabStopTime) or tonumber(Steal.AutoGrabStopTime) or 1.00 while isCurrentlyStealing and autoStealEnabled do local elapsed = tick() - startTime if elapsed >= stopAt then break end Steal.updateProgress(elapsed, duration) if Steal.checkCancelled(prompt) then break end task.wait() end return math.clamp(stopAt / duration, 0, 1) end Steal.runPhase2 = function(data, prompt, stopProgress, duration, startTime)
local stopAt = tonumber(autoGrabStopTime) or 1.00; local delayR = tonumber(autoGrabDelayRadius) or tonumber(Steal.AutoGrabDelayRadius) or 8; local phase2Timeout = math.max(2.99 - stopAt - math.max(duration - stopAt, 0), 0.05); local phase2Start = tick() while isCurrentlyStealing and autoStealEnabled do if tick() - phase2Start >= phase2Timeout then return "restart" end if Steal.checkCancelled(prompt) then return "cancel" end local char = LP.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart"); local pos = getPromptWorldPos(prompt)
if not pos and prompt.Parent and prompt.Parent.Parent and prompt.Parent.Parent:IsA("BasePart") then pos = prompt.Parent.Parent.Position end if hrp and pos then local dist = (hrp.Position - pos).Magnitude if dist <= delayR then if progressPct then progressPct.Text = string.format("%d%%", math.floor(stopProgress * 100)) end break elseif dist > (tonumber(Steal.StealRadius) or 20) + 6 then return "cancel" end end task.wait() end return "continue" end Steal.finish = function(data, stopProgress, duration)
local stopAt = tonumber(autoGrabStopTime) or 1.00; local fillStart = tick(); local fillDuration = math.max(duration - stopAt, 0.05) while true do local fp = math.clamp((tick() - fillStart) / fillDuration, 0, 1); local totalProgress = stopProgress + fp * (1 - stopProgress) if progressFill then progressFill.Size = UDim2.new(totalProgress, 0, 1, 0); progressFill.BackgroundColor3 = stealBarColor() end if progressPct then progressPct.Text = string.format("%d%%", math.floor(totalProgress * 100)) end if fp >= 1 then break end task.wait() end
for _, func in ipairs(data.TriggerConnections) do task.spawn(func) end stealsCount = stealsCount + 1 end Steal.resetAfter = function(data) if progressFill then pcall(function() barResetTween = TS:Create(progressFill, TweenInfo.new(0.3, Enum.EasingStyle.Quint), { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = stealBarColor(), }) barResetTween:Play() end) end resetProgressVisuals() if data then data.Ready = true end isCurrentlyStealing = false end function Steal.Execute(prompt, podName) if isCurrentlyStealing then return end if not autoStealEnabled then return end if not prompt then return end
if not Steal.Data[prompt] then Steal.Data[prompt] = { HoldConnections = {}, TriggerConnections = {}, Ready = true, } pcall(function() if getconnections then for _, conn in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do if conn.Function then table.insert(Steal.Data[prompt].HoldConnections, conn.Function) end end for _, conn in ipairs(getconnections(prompt.Triggered)) do if conn.Function then table.insert(Steal.Data[prompt].TriggerConnections, conn.Function) end end end end) end local data = Steal.Data[prompt] if not data.Ready then return end
data.Ready = false; isCurrentlyStealing = true; stealGen = stealGen + 1 if barResetTween then pcall(function() barResetTween:Cancel() end) barResetTween = nil end resetProgressVisuals() if progressFill then progressFill.BackgroundColor3 = stealBarColor() end syncStealAliases(); local duration = tonumber(Steal.StealDuration) or 1.3 task.spawn(function() for _, func in ipairs(data.HoldConnections) do task.spawn(func) end local startTime = tick(); local stopProgress = Steal.runPhase1(data, prompt, duration, startTime) if progressFill then progressFill.Size = UDim2.new(stopProgress, 0, 1, 0) end
if progressPct then progressPct.Text = "Ready" end local phase2Result = Steal.runPhase2(data, prompt, stopProgress, duration, startTime) if phase2Result == "restart" then resetProgressVisuals(); data.Ready = true isCurrentlyStealing = false; task.wait() if autoStealEnabled then Steal.Execute(prompt, podName) end return elseif phase2Result == "cancel" then Steal.resetAfter(data) return end if isCurrentlyStealing and autoStealEnabled then Steal.finish(data, stopProgress, duration) end Steal.resetAfter(data) end) end startAutoSteal = function()
autoStealEnabled = true; Steal.AutoStealEnabled = true; autoGrabStopEnabled = true; syncStealAliases() if progressRadLbl then progressRadLbl.Text = string.format("Radius: %.0f", Steal.StealRadius) end if autoStealConnection then return end local _stealLastScan = 0 autoStealConnection = RunService.Heartbeat:Connect(function() if not autoStealEnabled or isCurrentlyStealing then return end local now = os.clock(); local interval = _IS_MOBILE and 0.16 or 0.07 if (now - _stealLastScan) < interval then return end _stealLastScan = now; local prompt, podName = Steal.FindNearestPrompt() if prompt then
pcall(Steal.Execute, prompt, podName) end end) end stopAutoSteal = function() autoStealEnabled = false; Steal.AutoStealEnabled = false; stealGen = stealGen + 1 if autoStealConnection then pcall(function() autoStealConnection:Disconnect() end) autoStealConnection = nil end task.spawn(function() local waitStart = tick() while isCurrentlyStealing and (tick() - waitStart) < 5 do task.wait(0.05) end isCurrentlyStealing = false; resetProgressVisuals() end) end AceAutoStealSync = function() syncStealAliases() if autoStealEnabled then startAutoSteal() else stopAutoSteal() end end
local Conns = {batCounter=nil,anchor={},progress=nil}; local MEDUSA_COOLDOWN,batCounterDebounce = 25,false; local lastMoveDir = Vector3.new(0,0,0) local MOVE_KEYS={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true, [Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Right]=true,[Enum.KeyCode.Down]=true} function F.getActiveMoveSpeed() return S.laggerToggled and (S.laggerPhase==2 and S.LAGGER_CARRY_SPEED or S.LAGGER_SPEED) or (S.speedMode and CS or NS) end function F.getAutoPathSpeed() return NS end function F.isRagdollState(hum)
if not hum then return true end if S.antiRagdollEnabled then return false end local st = hum:GetState() return st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown or hum.PlatformStand == true end function F.isMyPlotByName(plotName) local plots=workspace:FindFirstChild("Plots") if not plots then return false end local plot=plots:FindFirstChild(plotName) if not plot then return false end local sign=plot:FindFirstChild("PlotSign") if sign then local yb=sign:FindFirstChild("YourBase") if yb and yb:IsA("BillboardGui") then
return yb.Enabled==true end end return false end local spoofedVelocity = Vector3.zero --[[ anti-drop removido ]] local function applyVelocitySpeed(speed)
_G._AmbitiousAntiBatDesiredXZ = nil
local char = LP.Character; local hum = char and char:FindFirstChildOfClass("Humanoid"); local root = char and char:FindFirstChild("HumanoidRootPart") if not char or not hum or not root or hum.Health <= 0 then return end if F.isRagdollState(hum) then lastMoveDir = Vector3.new(0, 0, 0) return end if S.autoBatEnabled or S.autoLeftEnabled or S.autoRightEnabled or tpBatEnabled or aimbotEnabled then return end local dir = hum.MoveDirection; local spd = tonumber(speed) or F.getActiveMoveSpeed() or 16 if dir.Magnitude > 0.05 then lastMoveDir = dir pcall(function() if root.SetNetworkOwner then
root:SetNetworkOwner(LP) end end) local unit = dir.Unit local y = root.AssemblyLinearVelocity.Y; _G._AmbitiousAntiBatDesiredXZ = Vector3.new(unit.X * spd, 0, unit.Z * spd); spoofedVelocity = Vector3.new(unit.X * 16, y, unit.Z * 16); root.AssemblyLinearVelocity = Vector3.new(unit.X * spd, y, unit.Z * spd) elseif S.antiRagdollEnabled and lastMoveDir.Magnitude > 0.05 then local anyHeld = false for key in pairs(MOVE_KEYS) do if UIS:IsKeyDown(key) then anyHeld = true break end end if anyHeld then pcall(function() if root.SetNetworkOwner then root:SetNetworkOwner(LP) end end) local unit = lastMoveDir.Unit
local y = root.AssemblyLinearVelocity.Y; spoofedVelocity = Vector3.new(unit.X * 16, y, unit.Z * 16); root.AssemblyLinearVelocity = Vector3.new(unit.X * spd, y, unit.Z * spd) else spoofedVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end else spoofedVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end if S.speedLabel then local real = root.AssemblyLinearVelocity; S.speedLabel.Text = string.format("Speed: %.1f", Vector3.new(real.X, 0, real.Z).Magnitude) end end RunService.PreSimulation:Connect(function() applyVelocitySpeed(F.getActiveMoveSpeed()) end)
local alConn,arConn=nil,nil local alPhase,arPhase=1,1 function F.stopAutoLeft() if alConn then alConn:Disconnect();alConn=nil end;alPhase=1 local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false) end end if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end F.destroyProxy() end function F.stopAutoRight() if arConn then arConn:Disconnect();arConn=nil end;arPhase=1 local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false) end end
if S.autoRightSetVisual then S.autoRightSetVisual(false) end F.destroyProxy() end function F.startAutoLeft() if alConn then alConn:Disconnect() end;alPhase=1 alConn=RunService.Heartbeat:Connect(function() if not S.autoLeftEnabled then return end local char=LP.Character;if not char then return end; local hrp=char:FindFirstChild("HumanoidRootPart"); local hum=char:FindFirstChildOfClass("Humanoid") if not hrp or not hum then return end if F.isRagdollState(hum) then hum:Move(Vector3.zero,false);return end local spd=F.getAutoPathSpeed(); local proxy = F.ensureProxy() if not proxy then return end
if alPhase==1 then local tgt=Vector3.new(AP_L1.X,hrp.Position.Y,AP_L1.Z) if (tgt-hrp.Position).Magnitude<1 then alPhase=2; local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) return end local d=AP_L1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) elseif alPhase==2 then local tgt=Vector3.new(AP_L2.X,hrp.Position.Y,AP_L2.Z) if (tgt-hrp.Position).Magnitude<1 then
hum:Move(Vector3.zero,false); proxy.AssemblyLinearVelocity=Vector3.zero S.autoLeftEnabled=false;if alConn then alConn:Disconnect();alConn=nil end; alPhase=1;if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end; F.destroyProxy() return end local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) end end) end function F.startAutoRight() if arConn then arConn:Disconnect() end;arPhase=1 arConn=RunService.Heartbeat:Connect(function() if not S.autoRightEnabled then return end
local char=LP.Character;if not char then return end; local hrp=char:FindFirstChild("HumanoidRootPart"); local hum=char:FindFirstChildOfClass("Humanoid") if not hrp or not hum then return end if F.isRagdollState(hum) then hum:Move(Vector3.zero,false);return end local spd=F.getAutoPathSpeed(); local proxy = F.ensureProxy() if not proxy then return end if arPhase==1 then local tgt=Vector3.new(AP_R1.X,hrp.Position.Y,AP_R1.Z) if (tgt-hrp.Position).Magnitude<1 then
arPhase=2; local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) return end local d=AP_R1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) elseif arPhase==2 then local tgt=Vector3.new(AP_R2.X,hrp.Position.Y,AP_R2.Z) if (tgt-hrp.Position).Magnitude<1 then hum:Move(Vector3.zero,false); proxy.AssemblyLinearVelocity=Vector3.zero
S.autoRightEnabled=false;if arConn then arConn:Disconnect();arConn=nil end; arPhase=1;if S.autoRightSetVisual then S.autoRightSetVisual(false) end; F.destroyProxy() return end local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) end end) end function F.setupSpeedIndicator(char) S.speedLabel = nil pcall(function() local head = char and (char:FindFirstChild("Head") or char:WaitForChild("Head", 5)) if head then local oldBb = head:FindFirstChild("CursedSpeedBillboard") while oldBb do
oldBb:Destroy(); oldBb = head:FindFirstChild("CursedSpeedBillboard") end end end) end function F.startUnwalk() local c=LP.Character;if not c then return end; local hum=c:FindFirstChildOfClass("Humanoid") if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end end local anim=c:FindFirstChild("Animate") if anim then S.unwalkSavedAnimate=anim:Clone();anim:Destroy() end end function F.stopUnwalk() local c=LP.Character if c and S.unwalkSavedAnimate then S.unwalkSavedAnimate:Clone().Parent=c;S.unwalkSavedAnimate=nil end end
local dropActive = false; local DROP_ASCEND_DURATION = 0.25; local DROP_ASCEND_SPEED = 240; local _dropConn = nil local function _dropSetBtn(state) pcall(function() local entry = (_G.VersincMobileButtonRefs or {}).drop if entry and entry.setActive then entry.setActive(state and true or false) end end) end function F.dropTeleportToFloor(char, hum, root) if not root then return false end local ok = false pcall(function() local params = RaycastParams.new() params.FilterDescendantsInstances = { char } params.FilterType = Enum.RaycastFilterType.Exclude params.IgnoreWater = true
local origin = root.Position + Vector3.new(0, 5, 0) local result = workspace:Raycast(origin, Vector3.new(0, -2000, 0), params) if result and result.Position then local offset = ((hum and hum.HipHeight) or 2) + (root.Size.Y / 2) + 0.05 root.CFrame = CFrame.new(root.Position.X, result.Position.Y + offset, root.Position.Z) ok = true elseif root.Position.Y < -100 then root.CFrame = CFrame.new(root.Position.X, 5, root.Position.Z) end root.AssemblyLinearVelocity = Vector3.zero root.AssemblyAngularVelocity = Vector3.zero
if hum and hum.Health > 0 then hum:ChangeState(Enum.HumanoidStateType.Running) end end) return ok end function F.stopAutoTPForAction() if S.autoTPEnabled then pcall(function() if F.stopAutoTP then F.stopAutoTP() end end) S.autoTPEnabled = false pcall(function() if VS and VS.setAutoTPVisual then VS.setAutoTPVisual(false) end end) pcall(function() if F.saveConfig then F.saveConfig() end end) end end function F.runDrop() if dropActive or S.dropActive then return end F.stopAutoTPForAction() local char = LP.Character local hum  = char and char:FindFirstChildOfClass("Humanoid")
local root = char and char:FindFirstChild("HumanoidRootPart") if not char or not hum or not root or hum.Health <= 0 then return end dropActive = true; S.dropActive = true _dropSetBtn(true) local t0 = tick() local duration = tonumber(DROP_ASCEND_DURATION) or 0.25 local speed = tonumber(DROP_ASCEND_SPEED) or 240 if _dropConn then pcall(function() _dropConn:Disconnect() end); _dropConn = nil end local function finish() dropActive = false; S.dropActive = false _dropSetBtn(false) end _dropConn = RunService.Heartbeat:Connect(function() local currentChar = LP.Character
local r  = currentChar and currentChar:FindFirstChild("HumanoidRootPart") local ch = currentChar and currentChar:FindFirstChildOfClass("Humanoid") if not r or not ch or ch.Health <= 0 or not dropActive then if _dropConn then _dropConn:Disconnect(); _dropConn = nil end finish() return end if tick() - t0 >= duration then if _dropConn then _dropConn:Disconnect(); _dropConn = nil end r.AssemblyLinearVelocity = Vector3.zero r.AssemblyAngularVelocity = Vector3.zero F.dropTeleportToFloor(currentChar, ch, r) finish() return end
r.AssemblyLinearVelocity = Vector3.new(r.AssemblyLinearVelocity.X, speed, r.AssemblyLinearVelocity.Z) end) end function F.stopDrop() dropActive = false; S.dropActive = false if _dropConn then pcall(function() _dropConn:Disconnect() end); _dropConn = nil end _dropSetBtn(false) end LP.CharacterRemoving:Connect(function() F.stopDrop() end) function F.doAutoTPDown(force) local char=LP.Character;if not char then return end; local hrp=char:FindFirstChild("HumanoidRootPart");if not hrp then return end; local hum2=char:FindFirstChildOfClass("Humanoid");if not hum2 then return end if not force then
if hum2.FloorMaterial~=Enum.Material.Air then return end if hrp.Position.Y<S.autoTPHeight then return end end hrp.CFrame=CFrame.new(hrp.Position.X,-7.00,hrp.Position.Z) *CFrame.Angles(0,select(2,hrp.CFrame:ToEulerAnglesYXZ()),0) hrp.AssemblyLinearVelocity=Vector3.zero end function F.startAutoTP() if S.autoTPConn then task.cancel(S.autoTPConn);S.autoTPConn=nil end S.autoTPConn=task.spawn(function() while S.autoTPEnabled do task.wait(0.1) pcall(function() F.doAutoTPDown(false) end) end end) end function F.stopAutoTP() S.autoTPEnabled=false
if S.autoTPConn then task.cancel(S.autoTPConn);S.autoTPConn=nil end end function F.runTPFloor() pcall(function() F.doAutoTPDown(true) end) end function F.applyAntiLagDerender(obj) pcall(function() if obj:IsA("Beam") or obj:IsA("Attachment") or obj:IsA("Highlight") or obj:IsA("BillboardGui") then local n = (obj.Name or ""):lower() if n:find("versinc") or n:find("tracer") or n:find("lineesp") or n:find("sevenup") or n:find("playeresp") then return end local p = obj.Parent while p do local pn = (p.Name or ""):lower()
if pn:find("versinc") or pn:find("tracer") or pn == "versinctracers" or pn:find("esp") then return end p = p.Parent end end if obj:IsA("BasePart") then obj.Material = Enum.Material.Plastic; obj.Reflectance = 0; obj.CastShadow = false elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then obj.Enabled = false elseif obj:IsA("Decal") or obj:IsA("Texture") then
if not (obj.Name == "face" and obj.Parent and obj.Parent.Name == "Head") then pcall(function() obj:Destroy() end) end elseif obj:IsA("SurfaceAppearance") then pcall(function() obj:Destroy() end) elseif obj:IsA("Accessory") or obj:IsA("Hat") then for _, d in ipairs(obj:GetDescendants()) do if d:IsA("BasePart") then d.CastShadow = false; d.Material = Enum.Material.Plastic end end elseif obj:IsA("Animator") and obj.Parent and obj.Parent.Parent ~= LP.Character then pcall(function() obj:Destroy() end) end end) end function F.enableAntiLag() S.antiLagEnabled = true if type(enableAntiLag) == "function" then pcall(enableAntiLag) end end function F.disableAntiLag() S.antiLagEnabled = false if type(disableAntiLag) == "function" then pcall(disableAntiLag) end end local _kbOverlay = { screen = nil, conns = {}, buttons = {}, enabled = false, panel = nil, } local function _kbDisconnectAll() for _, c in ipairs(_kbOverlay.conns) do pcall(function() c:Disconnect() end) end
_kbOverlay.conns = {} end local function _kbTrack(conn) table.insert(_kbOverlay.conns, conn) return conn end function F.stopKeyboardOverlay() S.keyboardOverlayEnabled = false; _kbOverlay.enabled = false; _kbDisconnectAll() if _kbOverlay.screen then pcall(function() _kbOverlay.screen:Destroy() end) _kbOverlay.screen = nil end _kbOverlay.buttons = {}; _kbOverlay.panel = nil pcall(function() local env = (type(getgenv) == "function" and getgenv()) or _G if env.__VersincKeyboardOverlay then env.__VersincKeyboardOverlay = nil end end) end function F.startKeyboardOverlay()
if _kbOverlay.enabled and _kbOverlay.screen and _kbOverlay.screen.Parent then S.keyboardOverlayEnabled = true return end F.stopKeyboardOverlay(); S.keyboardOverlayEnabled = true _kbOverlay.enabled = true; local guiParent = nil pcall(function() if type(gethui) == "function" then guiParent = gethui() end end) if not guiParent then pcall(function() guiParent = game:GetService("CoreGui") end) end if not guiParent then guiParent = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 3) end if not guiParent then return end local CONFIG = { guiName = "VersincKeyboardOverlay", uiScale = 1.0,
keySize = 30, keyGap = 4, mouseWidth = 58, mouseHeight = 92, mouseGap = 16, trackSpeed = 1500, trackAttack = 0.65, trackRelease = 0.18, toggleKey = Enum.KeyCode.F8, hideWhileTyping = true, wheelFlash = 0.13, fadeIn = 0.03, fadeOut = 0.11, defaultPos = Vector2.new(0.025, 0.62), } local THEME = { panelFill = Color3.fromRGB(0, 0, 0), panelIdle = 0.40, keyFill = Color3.fromRGB(0, 0, 0), keyIdle = 0.05, pressFill = Color3.fromRGB(255, 255, 255), pressIdle = 0.00, line = Color3.fromRGB(255, 255, 255), lineIdle = 0.35, lineActive = 0.00, textIdle = Color3.fromRGB(255, 255, 255),
textActive = Color3.fromRGB(0, 0, 0), textStroke = 0.70, headerIdle = 0.30, headerLocked = 1.00, font = Enum.Font.GothamBold, fontCaption = Enum.Font.Gotham, } local KEYBOARD_ROWS = { { { id = "Escape", label = "ESC", w = 1.5 }, { id = "One", label = "1" }, { id = "Two", label = "2" }, { id = "Three", label = "3" }, { id = "Four", label = "4" }, { id = "Five", label = "5" }, }, { { id = "Tab", label = "TAB", w = 1.5 }, { id = "Q", label = "Q" }, { id = "W", label = "W" }, { id = "E", label = "E" }, { id = "R", label = "R" }, { id = "T", label = "T" }, }, {
{ id = "CapsLock", label = "CAPS", w = 1.75 }, { id = "A", label = "A" }, { id = "S", label = "S" }, { id = "D", label = "D" }, { id = "F", label = "F" }, { id = "G", label = "G" }, }, { { id = "LeftShift", label = "SHIFT", w = 2.25 }, { id = "Z", label = "Z" }, { id = "X", label = "X" }, { id = "C", label = "C" }, { id = "V", label = "V" }, { id = "B", label = "B" }, }, { { id = "LeftControl", label = "CTRL", w = 1.5 }, { id = "LeftAlt", label = "ALT", w = 1.25 }, { id = "Space", label = "SPACE", w = 3.5 }, }, } local function new(class, props, children) local inst = Instance.new(class)
for key, value in pairs(props or {}) do if key ~= "Parent" then inst[key] = value end end for _, child in ipairs(children or {}) do child.Parent = inst end if props and props.Parent then inst.Parent = props.Parent end return inst end local function kTween(inst, duration, props) TS:Create(inst, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play() end local Cell = {}; Cell.__index = Cell function Cell.new(fill, stroke, label) return setmetatable({ fill = fill, stroke = stroke, label = label, active = false }, Cell) end function Cell:setActive(on)
if self.active == on then return end self.active = on; local duration = on and CONFIG.fadeIn or CONFIG.fadeOut if self.frame then kTween(self.frame, duration, { BackgroundColor3 = on and THEME.pressFill or THEME.keyFill, BackgroundTransparency = on and THEME.pressIdle or THEME.keyIdle, }) end if self.fill and not self.analog then kTween(self.fill, duration, { BackgroundColor3 = THEME.pressFill, BackgroundTransparency = on and THEME.pressIdle or 1, }) end if self.stroke then kTween(self.stroke, duration, { Color = THEME.line, Transparency = on and THEME.lineActive or THEME.lineIdle, }) end
if self.label and not self.analog then kTween(self.label, duration, { TextColor3 = on and THEME.textActive or THEME.textIdle, TextStrokeTransparency = on and 1 or THEME.textStroke, }) end if self.dot then self.dot.BackgroundColor3 = on and Color3.new(0, 0, 0) or THEME.pressFill; self.dot.BackgroundTransparency = on and 0 or 0.15 end end function Cell:flash(duration) self.flashToken = (self.flashToken or 0) + 1; local token = self.flashToken; self:setActive(true) task.delay(duration or CONFIG.wheelFlash, function() if self.flashToken == token then self:setActive(false) end end) end
local function makeKey(parent, def, rect) local cornerR = def.circle and UDim.new(1, 0) or UDim.new(0, 5) local frame = new("Frame", { Name = def.id or "Key", BackgroundColor3 = THEME.keyFill, BackgroundTransparency = THEME.keyIdle, BorderSizePixel = 0, ClipsDescendants = true, Position = UDim2.fromOffset(rect.x, rect.y), Size = UDim2.fromOffset(rect.w, rect.h), Parent = parent, }, { new("UICorner", { CornerRadius = cornerR }) }) local stroke = new("UIStroke", { Color = THEME.line, Thickness = 1.4, Transparency = THEME.lineIdle, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = frame, })
local fill = new("Frame", { Name = "Fill", BackgroundColor3 = THEME.pressFill, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 2, Parent = frame, }, { new("UICorner", { CornerRadius = cornerR }) }) local label if def.label then label = new("TextLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Font = THEME.font, Text = def.label, TextColor3 = THEME.textIdle, TextScaled = true, TextStrokeColor3 = Color3.new(0, 0, 0), TextStrokeTransparency = THEME.textStroke, ZIndex = 3, Parent = frame, }, { new("UIPadding", {
PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2), }), new("UITextSizeConstraint", { MaxTextSize = math.max(9, math.floor(rect.h * 0.55)) }), }) end local cell = Cell.new(fill, stroke, label); cell.frame = frame return cell end pcall(function() local old = guiParent:FindFirstChild(CONFIG.guiName) if old then old:Destroy() end end) local screen = new("ScreenGui", { Name = CONFIG.guiName, ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 9999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = guiParent, })
_kbOverlay.screen = screen local HEADER_HEIGHT, PADDING = 18, 8; local unit = CONFIG.keySize + CONFIG.keyGap; local widestRow = 0 for _, row in ipairs(KEYBOARD_ROWS) do local total = 0 for _, def in ipairs(row) do total = total + (def.w or 1) end widestRow = math.max(widestRow, total) end local keysWidth = widestRow * unit - CONFIG.keyGap; local keysHeight = #KEYBOARD_ROWS * unit - CONFIG.keyGap local bodySize = Vector2.new( keysWidth + CONFIG.mouseGap + CONFIG.mouseWidth, math.max(keysHeight, CONFIG.mouseHeight) ) local root = new("Frame", { Name = "Panel", Active = false,
BackgroundColor3 = THEME.panelFill, BackgroundTransparency = THEME.panelIdle, BorderSizePixel = 0, Size = UDim2.fromOffset(bodySize.X + PADDING * 2, bodySize.Y + PADDING * 2 + HEADER_HEIGHT), Position = UDim2.fromScale(CONFIG.defaultPos.X, CONFIG.defaultPos.Y), Parent = screen, }, { new("UIScale", { Scale = CONFIG.uiScale }), new("UICorner", { CornerRadius = UDim.new(0, 10) }), }) new("UIStroke", { Color = THEME.line, Thickness = 1, Transparency = 0.85, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = root, }) local header = new("Frame", { Name = "Handle", Active = true,
BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = THEME.headerIdle, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, HEADER_HEIGHT), Parent = root, }, { new("UICorner", { CornerRadius = UDim.new(0, 8) }), new("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 5) }), }) new("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, -22, 1, 0), Font = THEME.fontCaption, Text = "KEYBOARD + MOUSE", TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = THEME.textIdle, TextTransparency = 0.25, Parent = header, }) local body = new("Frame", {
Name = "Body", Active = false, BackgroundTransparency = 1, Position = UDim2.fromOffset(PADDING, HEADER_HEIGHT + PADDING), Size = UDim2.fromOffset(bodySize.X, bodySize.Y), Parent = root, }) local Buttons = {} for rowIndex, row in ipairs(KEYBOARD_ROWS) do local x = 0; local y = (rowIndex - 1) * unit for _, def in ipairs(row) do local width = (def.w or 1) * unit - CONFIG.keyGap local cell = makeKey(body, def, { x = math.floor(x), y = y, w = math.floor(width), h = CONFIG.keySize, }) if def.id then Buttons[def.id] = cell end x = x + (def.w or 1) * unit end end
local originX = keysWidth + CONFIG.mouseGap; local originY = math.floor((bodySize.Y - CONFIG.mouseHeight) / 2); local width, height = CONFIG.mouseWidth, CONFIG.mouseHeight; local radius = math.floor(width * 0.42); local topPart = math.floor(height * 0.40); local wheelW = math.max(7, math.floor(width * 0.16)); local sideW = math.floor((width - wheelW - 4) / 2) local mouseBody = new("Frame", { Name = "Mouse", BackgroundColor3 = THEME.keyFill, BackgroundTransparency = THEME.keyIdle, BorderSizePixel = 0, ClipsDescendants = true, Position = UDim2.fromOffset(originX, originY),
Size = UDim2.fromOffset(width, height), Parent = body, }, { new("UICorner", { CornerRadius = UDim.new(0, radius) }) }) new("UIStroke", { Color = THEME.line, Thickness = 1.4, Transparency = THEME.lineIdle, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = mouseBody, }) local function makeMouseButton(name, clipX, fillX) local clip = new("Frame", { Name = name .. "Clip", BackgroundTransparency = 1, ClipsDescendants = true, Position = UDim2.fromOffset(clipX, 0), Size = UDim2.fromOffset(sideW, topPart), ZIndex = 2, Parent = mouseBody, }) local fill = new("Frame", {
Name = name, BackgroundColor3 = THEME.pressFill, BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(fillX, 0), Size = UDim2.fromOffset(sideW + radius, topPart + radius), Parent = clip, }, { new("UICorner", { CornerRadius = UDim.new(0, radius) }) }) local cell = Cell.new(fill, nil, nil) cell.frame = fill return cell end local mouseLeft = makeMouseButton("LeftButton", 0, 0); local mouseRight = makeMouseButton("RightButton", width - sideW, -radius); Buttons.Mouse1 = mouseLeft; Buttons.Mouse2 = mouseRight new("Frame", {
Name = "Split", BackgroundColor3 = THEME.line, BackgroundTransparency = 0.55, BorderSizePixel = 0, Position = UDim2.fromOffset(0, topPart), Size = UDim2.new(1, 0, 0, 1), ZIndex = 4, Parent = mouseBody, }) local wheelH = math.floor(topPart * 0.60) local wheel = new("Frame", { Name = "Wheel", BackgroundColor3 = THEME.keyFill, BackgroundTransparency = 0.1, BorderSizePixel = 0, ClipsDescendants = true, Position = UDim2.fromOffset(math.floor((width - wheelW) / 2), math.floor(topPart * 0.20)), Size = UDim2.fromOffset(wheelW, wheelH), ZIndex = 5, Parent = mouseBody,
}, { new("UICorner", { CornerRadius = UDim.new(0, math.floor(wheelW / 2)) }) }) local wheelStroke = new("UIStroke", { Color = THEME.line, Thickness = 1.2, Transparency = THEME.lineIdle, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = wheel, }) local wheelFill = new("Frame", { Name = "Fill", BackgroundColor3 = THEME.pressFill, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 6, Parent = wheel, }, { new("UICorner", { CornerRadius = UDim.new(0, math.floor(wheelW / 2)) }) }) local mouseWheel = Cell.new(wheelFill, wheelStroke, nil)
mouseWheel.frame = wheel; mouseWheel.basePosition = wheel.Position; Buttons.Mouse3 = mouseWheel; local zone = math.min(math.floor(width / 2) - 7, math.floor((height - topPart) / 2) - 6) local ring = new("Frame", { Name = "TrackZone", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(math.floor(width / 2), topPart + math.floor((height - topPart) / 2)), Size = UDim2.fromOffset(zone * 2, zone * 2), ZIndex = 3, Parent = mouseBody, }, { new("UICorner", { CornerRadius = UDim.new(1, 0) }) }) new("UIStroke", {
Color = THEME.line, Thickness = 1, Transparency = 0.8, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = ring, }) local trackerDot = new("Frame", { Name = "Pointer", BackgroundColor3 = THEME.pressFill, BackgroundTransparency = 0.2, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(8, 8), ZIndex = 4, Parent = ring, }, { new("UICorner", { CornerRadius = UDim.new(1, 0) }) }) local trackerRadius = zone - 4 _kbOverlay.buttons = Buttons local function isTyping()
return CONFIG.hideWhileTyping and UIS:GetFocusedTextBox() ~= nil end local function releaseAll() for _, cell in pairs(Buttons) do cell:setActive(false) end if mouseWheel.frame and mouseWheel.basePosition then mouseWheel.frame.Position = mouseWheel.basePosition end trackerDot.Position = UDim2.fromScale(0.5, 0.5) end local function resolveId(input) local kind = input.UserInputType if kind == Enum.UserInputType.Keyboard then return input.KeyCode.Name elseif kind == Enum.UserInputType.MouseButton1 then return "Mouse1" elseif kind == Enum.UserInputType.MouseButton2 then return "Mouse2"
elseif kind == Enum.UserInputType.MouseButton3 then return "Mouse3" end return nil end _kbTrack(UIS.InputBegan:Connect(function(input) if isTyping() then return end local id = resolveId(input); local cell = id and Buttons[id] if cell then cell:setActive(true) end end)) _kbTrack(UIS.InputEnded:Connect(function(input) local id = resolveId(input) local cell = id and Buttons[id] if cell then cell:setActive(false) end end)) _kbTrack(UIS.InputChanged:Connect(function(input) if input.UserInputType ~= Enum.UserInputType.MouseWheel or isTyping() then return end
local up = input.Position.Z > 0; mouseWheel:flash(CONFIG.wheelFlash); local base = mouseWheel.basePosition; mouseWheel.frame.Position = base + UDim2.fromOffset(0, up and -3 or 3) task.delay(CONFIG.wheelFlash, function() if mouseWheel.frame then kTween(mouseWheel.frame, 0.08, { Position = base }) end end) end)) local pointerAccum, pointerCurrent, pointerLast = Vector2.zero, Vector2.zero, nil _kbTrack(UIS.InputChanged:Connect(function(input) if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end local delta = Vector2.new(input.Delta.X, input.Delta.Y)
if delta.Magnitude < 0.001 then local position = Vector2.new(input.Position.X, input.Position.Y) if pointerLast then delta = position - pointerLast end pointerLast = position else pointerLast = nil end pointerAccum = pointerAccum + delta end)) _kbTrack(RunService.RenderStepped:Connect(function(step) local frame = math.clamp(step, 1 / 240, 1 / 15) local velocity = pointerAccum / frame; pointerAccum = Vector2.zero; local target = Vector2.zero; local speed = velocity.Magnitude if speed > 1 then
local amount = 1 - math.exp(-speed / CONFIG.trackSpeed); target = velocity.Unit * math.clamp(amount, 0, 1) end local rate = target.Magnitude > pointerCurrent.Magnitude and CONFIG.trackAttack or CONFIG.trackRelease; pointerCurrent = pointerCurrent + (target - pointerCurrent) * math.clamp(rate * frame * 60, 0, 1) if pointerCurrent.Magnitude < 0.004 then pointerCurrent = Vector2.zero end trackerDot.Position = UDim2.new( 0.5, pointerCurrent.X * trackerRadius, 0.5, pointerCurrent.Y * trackerRadius ) trackerDot.BackgroundTransparency = 0.2 - math.min(pointerCurrent.Magnitude, 1) * 0.2 end)) do
local dragInput, startMouse, startOffset _kbTrack(header.InputBegan:Connect(function(input) local kind = input.UserInputType if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then return end local view = screen.AbsoluteSize; dragInput = input; startMouse = Vector2.new(input.Position.X, input.Position.Y); startOffset = Vector2.new(root.Position.X.Scale * view.X, root.Position.Y.Scale * view.Y) end)) _kbTrack(UIS.InputChanged:Connect(function(input) if not dragInput then return end local moving if dragInput.UserInputType == Enum.UserInputType.Touch then
moving = (input == dragInput) else moving = (input.UserInputType == Enum.UserInputType.MouseMovement) end if not moving then return end local view = screen.AbsoluteSize; local target = startOffset + (Vector2.new(input.Position.X, input.Position.Y) - startMouse); root.Position = UDim2.fromScale(target.X / view.X, target.Y / view.Y) end)) _kbTrack(UIS.InputEnded:Connect(function(input) if dragInput and input == dragInput then dragInput = nil end end)) end _kbTrack(UIS.InputBegan:Connect(function(input) if input.KeyCode ~= CONFIG.toggleKey or isTyping() then return end
screen.Enabled = not screen.Enabled if not screen.Enabled then releaseAll() end end)) _kbTrack(UIS.WindowFocusReleased:Connect(releaseAll)) pcall(function() local env = (type(getgenv) == "function" and getgenv()) or _G env.__VersincKeyboardOverlay = { destroy = F.stopKeyboardOverlay, screen = screen } end) end function F.findMedusa() local c = LP.Character if not c then return nil end for _, t in ipairs(c:GetChildren()) do if t:IsA("Tool") then local n = t.Name:lower() if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end local bp = LP:FindFirstChild("Backpack")
if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then local n = t.Name:lower() if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end end return nil end function F.useMedusaCounter() if S.medusaDebounce then return end if MEDUSA_COOLDOWN > (tick() - S.medusaLastUsed) then return end local c = LP.Character if not c then return end S.medusaDebounce = true; local med = F.findMedusa() if not med then S.medusaDebounce = false; return end if med.Parent ~= c then local hum2 = c:FindFirstChildOfClass("Humanoid") if hum2 then hum2:EquipTool(med) end end
pcall(function() med:Activate() end) S.medusaLastUsed = tick(); S.medusaDebounce = false end function F.onAnchorChanged(part) return part:GetPropertyChangedSignal("Anchored"):Connect(function() if part.Anchored and part.Transparency == 1 then if S.medusaResetEnabled then if F.doInstaReset then F.doInstaReset() end elseif S.medusaCounterEnabled then F.useMedusaCounter() end end end) end function F.setupMedusa(char) for _, c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end Conns.anchor = {} if not char then return end for _, part in ipairs(char:GetDescendants()) do
if part:IsA("BasePart") then table.insert(Conns.anchor, F.onAnchorChanged(part)) end end table.insert(Conns.anchor, char.DescendantAdded:Connect(function(part) if part:IsA("BasePart") then table.insert(Conns.anchor, F.onAnchorChanged(part)) end end)) end function F.stopMedusaCounter() for _, c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end Conns.anchor = {} end function F.refreshMedusaWatch() if S.medusaCounterEnabled or S.medusaResetEnabled then F.setupMedusa(LP.Character) else F.stopMedusaCounter() end end
local BAT_COUNTER_SLAP_LIST={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"} function F.findBatForCounter() local c=LP.Character;if not c then return nil end; local bp=LP:FindFirstChildOfClass("Backpack") for _,name in ipairs(BAT_COUNTER_SLAP_LIST) do local t=c:FindFirstChild(name) or (bp and bp:FindFirstChild(name));if t then return t end end for _,ch in ipairs(c:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end
if bp then for _,ch in ipairs(bp:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end end return nil end function F.swingBatForCounter(bat,char) local hum2=char:FindFirstChildOfClass("Humanoid") if bat.Parent~=char then if hum2 then pcall(function() hum2:EquipTool(bat) end) end;task.wait(0.05) end local remote=bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction") if remote and remote:IsA("RemoteEvent") then pcall(function() remote:FireServer() end);task.wait(0.15);pcall(function() remote:FireServer() end)
else pcall(function() bat:Activate() end);task.wait(0.15);pcall(function() bat:Activate() end) end end S.startBatCounter=function() if Conns.batCounter then return end Conns.batCounter=RunService.Heartbeat:Connect(function() if not S.batCounterEnabled then return end if batCounterDebounce then return end local char=LP.Character;if not char then return end; local hum2=char:FindFirstChildOfClass("Humanoid");if not hum2 then return end; local st=hum2:GetState() if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown then
batCounterDebounce=true task.spawn(function() local bat=F.findBatForCounter() if bat then F.swingBatForCounter(bat,char) end task.wait(0.5);batCounterDebounce=false end) end end) end S.stopBatCounter=function() if Conns.batCounter then Conns.batCounter:Disconnect();Conns.batCounter=nil end batCounterDebounce=false end function F.getAutoBatTarget() local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not root then return nil end local now=tick() if now-S._autoBatLastScan<=0.1 and S._autoBatTarget and S._autoBatTarget.Parent then
local hum=S._autoBatTarget.Parent:FindFirstChildOfClass("Humanoid") if hum and hum.Health>0 then return S._autoBatTarget end end S._autoBatLastScan=now; S._autoBatTarget=nil; local closest,minDist=nil,math.huge for _,plr in ipairs(Players:GetPlayers()) do if plr~=LP and plr.Character then local tRoot=plr.Character:FindFirstChild("HumanoidRootPart"); local hum=plr.Character:FindFirstChildOfClass("Humanoid") if tRoot and hum and hum.Health>0 then local dist=(tRoot.Position-root.Position).Magnitude if dist<minDist then minDist=dist;closest=tRoot end end end end S._autoBatTarget=closest
return S._autoBatTarget end S.resetAutoBatMotion=function() local char=LP.Character; local hrp=char and char:FindFirstChild("HumanoidRootPart"); local hum=char and char:FindFirstChildOfClass("Humanoid") if hrp then hrp.AssemblyLinearVelocity=hrp.AssemblyLinearVelocity*0.3;hrp.AssemblyAngularVelocity=Vector3.zero end if hum then hum.AutoRotate=true end end local _autoTPWasEnabled=false S.enableAutoBat = function() if S.autoLeftEnabled then S.autoLeftEnabled=false;if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end;F.stopAutoLeft() end
if S.autoRightEnabled then S.autoRightEnabled=false;if S.autoRightSetVisual then S.autoRightSetVisual(false) end;F.stopAutoRight() end if S.autoTPEnabled then _autoTPWasEnabled=true;F.stopAutoTP();if VS.setAutoTPVisual then VS.setAutoTPVisual(false) end else _autoTPWasEnabled=false end S.autoBatEquippedThisRun=false; S.autoBatEnabled=true end S.disableAutoBat = function() S.autoBatEnabled=false; S.autoBatEquippedThisRun=false; local char=LP.Character if char then local hum2=char:FindFirstChildOfClass("Humanoid") if hum2 then hum2.AutoRotate=true end end
if S.resetAutoBatMotion then S.resetAutoBatMotion() end if _autoTPWasEnabled then _autoTPWasEnabled=false;S.autoTPEnabled=true if VS.setAutoTPVisual then VS.setAutoTPVisual(true) end;F.startAutoTP() end F.destroyProxy() end function F.queueAutoLeftStart() if not F.safeModeTryStart() then S.autoLeftEnabled=false; if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end; return end S.autoLeftEnabled=true if S.autoRightEnabled then S.autoRightEnabled=false;if S.autoRightSetVisual then S.autoRightSetVisual(false) end;F.stopAutoRight() end
if S.autoBatEnabled then S.disableAutoBat();if S.autoBatSetVisual then S.autoBatSetVisual(false) end end F.startAutoLeft() end function F.queueAutoRightStart() if not F.safeModeTryStart() then S.autoRightEnabled=false; if S.autoRightSetVisual then S.autoRightSetVisual(false) end; return end S.autoRightEnabled=true if S.autoLeftEnabled then S.autoLeftEnabled=false;if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end;F.stopAutoLeft() end if S.autoBatEnabled then S.disableAutoBat();if S.autoBatSetVisual then S.autoBatSetVisual(false) end end F.startAutoRight() end
function F.queueAutoBatStart() if not F.safeModeTryStart() then if S.autoBatSetVisual then S.autoBatSetVisual(false) end; return end if S.autoLeftEnabled then S.autoLeftEnabled=false;if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end;F.stopAutoLeft() end if S.autoRightEnabled then S.autoRightEnabled=false;if S.autoRightSetVisual then S.autoRightSetVisual(false) end;F.stopAutoRight() end S.enableAutoBat() end RunService.Heartbeat:Connect(function() if not S.autoBatEnabled then return end
local char=LP.Character; local hum=char and char:FindFirstChildOfClass("Humanoid"); local root=char and char:FindFirstChild("HumanoidRootPart") if not root or not hum then return end if not S.autoBatEquippedThisRun then S.autoBatEquippedThisRun=true if not char:FindFirstChildOfClass("Tool") then local bp=LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack"); local bpBat=bp and bp:FindFirstChild("Bat") if bpBat then pcall(function() hum:EquipTool(bpBat) end) end end end local target=F.getAutoBatTarget() if target then
local targetVel=target.AssemblyLinearVelocity; local aimTargetPos=target.Position+(targetVel*math.clamp(targetVel.Magnitude/130,0.05,0.15))+Vector3.new(0,S.AUTO_BAT_V_OFF,0); hum.AutoRotate=false; local look=aimTargetPos-root.Position; local flatLook=Vector3.new(look.X,0,look.Z) if look.Magnitude>0.01 and flatLook.Magnitude>0.01 then
local targetYaw=math.deg(math.atan2(-flatLook.X,-flatLook.Z)); local yawDelta=(targetYaw-root.Orientation.Y+180)%360-180; local targetPitch=math.deg(math.atan2(look.Y,flatLook.Magnitude)); local pitchDelta=(targetPitch-root.Orientation.X+180)%360-180; local yawRate=math.clamp(math.rad(yawDelta)*S.AUTO_BAT_TURN_SPEED,-S.AUTO_BAT_MAX_TURN_RATE,S.AUTO_BAT_MAX_TURN_RATE); local pitchRate=math.clamp(math.rad(pitchDelta)*S.AUTO_BAT_TURN_SPEED,-S.AUTO_BAT_MAX_TURN_RATE,S.AUTO_BAT_MAX_TURN_RATE); local yawRad=math.rad(root.Orientation.Y); local rightAxis=Vector3.new(math.cos(yawRad),0,-math.sin(yawRad)); root.AssemblyAngularVelocity=Vector3.new(0,yawRate,0)+(rightAxis*pitchRate)
else root.AssemblyAngularVelocity=Vector3.zero end local dir=look.Magnitude>0.01 and look.Unit or Vector3.zero; local standPos=aimTargetPos-(dir*S.AUTO_BAT_DIST)+Vector3.new(0,S.AUTO_BAT_HEIGHT,0); local moveDir=standPos-root.Position; local hDir=Vector3.new(moveDir.X,0,moveDir.Z); local hVel=hDir.Magnitude>0.1 and hDir.Unit*S.AUTO_BAT_SPEED or Vector3.zero; local vVel=math.abs(moveDir.Y)>0.1 and Vector3.new(0,math.sign(moveDir.Y)*S.AUTO_BAT_VERT_SPEED,0) or Vector3.new(0,-2,0); local proxy = F.ensureProxy() if proxy then proxy.AssemblyLinearVelocity = hVel + vVel end
if hDir.Magnitude>0.5 then hum:Move(hDir.Unit,false) end else hum.AutoRotate=true; root.AssemblyAngularVelocity=Vector3.zero end if S.autoSwingEnabled then local bat=char:FindFirstChild("Bat") if bat and bat:IsA("Tool") then bat:Activate() end end end) LP.CharacterAdded:Connect(function(char) F.destroyProxy() task.wait(0.5); F.setupSpeedIndicator(char) if S.medusaCounterEnabled or S.medusaResetEnabled then F.setupMedusa(char) end if S.batCounterEnabled then S.startBatCounter() end if S.unwalkEnabled then task.wait(0.5);F.startUnwalk() end if S.antiRagdollEnabled then
task.wait(0.3); F.startAntiRagdoll() end if infJumpEnabled then task.wait(0.2); F.startInfJump() end if aimbotEnabled then task.wait(0.3); startAimbot() end if tpBatEnabled then task.wait(0.3); startTPBat() end pcall(function() if K7.headlessEnabled then task.wait(0.2); K7.applyHeadless(char, true) end if K7.korbloxEnabled then task.wait(0.2); K7.applyKorblox(char, true) end if S.medusaResetEnabled or S.medusaCounterEnabled then task.wait(0.2); F.setupMedusa(char) end if K7.bodyLockEnabled then task.wait(0.2); K7.startBodyLock() end
if K7.animPackEnabled then task.wait(0.3); K7.applyAnimPack(K7.animPackName) end if K7.lineESPEnabled or K7.speedESPEnabled then task.wait(0.5); K7.refreshESP() end end) end) if LP.Character then F.setupSpeedIndicator(LP.Character) end _G.AceNoPlayerCollisionState = _G.AceNoPlayerCollisionState or {connections = {}, running = false} function F.setOtherPlayerCollision(state) for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then for _, part in ipairs(plr.Character:GetDescendants()) do if part:IsA("BasePart") then pcall(function() part.CanCollide = state end) end end
end end end function F.enableNoPlayerCollision() local st = _G.AceNoPlayerCollisionState if st.running then return end S.noPlayerCollisionEnabled = true; st.running = true for _, conn in ipairs(st.connections or {}) do pcall(function() conn:Disconnect() end) end st.connections = {}; F.setOtherPlayerCollision(false) table.insert(st.connections, LP.CharacterAdded:Connect(function() task.wait(0.5) if S.noPlayerCollisionEnabled then F.setOtherPlayerCollision(false) end end)) table.insert(st.connections, Players.PlayerAdded:Connect(function(plr) local c = plr.CharacterAdded:Connect(function()
task.wait(0.5) if S.noPlayerCollisionEnabled then F.setOtherPlayerCollision(false) end end) table.insert(st.connections, c) end)) local collisionScanElapsed = 0 table.insert(st.connections, RunService.Heartbeat:Connect(function(dt) if not S.noPlayerCollisionEnabled then return end collisionScanElapsed = collisionScanElapsed + (dt or 0) if collisionScanElapsed < 0.25 then return end collisionScanElapsed = 0 for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then for _, part in ipairs(plr.Character:GetDescendants()) do
if part:IsA("BasePart") and part.CanCollide == true then pcall(function() part.CanCollide = false end) end end end end end)) end function F.disableNoPlayerCollision() local st = _G.AceNoPlayerCollisionState; S.noPlayerCollisionEnabled = false if not st.running then return end st.running = false for _, conn in ipairs(st.connections or {}) do pcall(function() conn:Disconnect() end) end st.connections = {}; F.setOtherPlayerCollision(true) end function F.safeModeGetCountdownLabel() local ok, label = pcall(function() local pg = LP:FindFirstChild("PlayerGui") if not pg then return nil end
local a = pg:FindFirstChild("DuelsMachineTopFrame"); local b = a and a:FindFirstChild("DuelsMachineTopFrame"); local t = b and b:FindFirstChild("Timer") return t and t:FindFirstChild("Label") end) return (ok and label) or nil end function F.safeModeCountdownNumber(text) local t = tostring(text or ""):upper():gsub("^%s+", ""):gsub("%s+$", "") if t == "GO" or t == "START" or t == "READY" then return true end local n = tonumber(t) return n ~= nil and n >= 0 and n <= 10 end function F.safeModeInDuelCountdown() local label = F.safeModeGetCountdownLabel()
return label and F.safeModeCountdownNumber(label.Text) or false end function F.safeModeHoldingBrainrot() local ok, val = pcall(function() return LP:GetAttribute("Stealing") end) if ok and val == true then return true end local char = LP.Character if not char then return false end local ok3, val3 = pcall(function() return char:GetAttribute("Stealing") end) if ok3 and val3 == true then return true end if F.isCarryingBrainrot and F.isCarryingBrainrot(char) then return true end return false end function F.safeModeIsLocked() if not S.safeModeEnabled then return false end
return F.safeModeInDuelCountdown() or F.safeModeHoldingBrainrot() end function F.safeModeForceStop(reason) local stopped = false if tpBatEnabled and stopTPBat then pcall(function() stopTPBat() end) if VS.setTPBatVisual then pcall(VS.setTPBatVisual, false) end stopped = true end if (aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true)) and setAimbotState then pcall(function() setAimbotState(false) end) stopped = true end if S.autoBatEnabled then S.autoBatEnabled = false if S.disableAutoBat then pcall(S.disableAutoBat) end if S.autoBatSetVisual then pcall(S.autoBatSetVisual, false) end stopped = true end if S.autoLeftEnabled then
S.autoLeftEnabled = false if F.stopAutoLeft then F.stopAutoLeft() end if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end stopped = true end if S.autoRightEnabled then S.autoRightEnabled = false if F.stopAutoRight then F.stopAutoRight() end if S.autoRightSetVisual then S.autoRightSetVisual(false) end stopped = true end if stopped then print("[mystery.vs] Safe Mode:", reason or "SAFE MODE LOCK") end end function F.safeModeTryStart() if F.safeModeIsLocked() then F.safeModeForceStop("SAFE MODE LOCK") return false end return true end if not _G.__VersincSafeModeMonitor then
_G.__VersincSafeModeMonitor = true RunService.Heartbeat:Connect(function() if S.safeModeEnabled and F.safeModeIsLocked() then F.safeModeForceStop("SAFE MODE LOCK") end end) end function F.setupDeathReset() end _G.AceAutoResetOnMed = _G.AceAutoResetOnMed or { conns = {}, enabled = false, medTriggered = false, lastFire = 0, cooldown = 2.25 } function F.autoResetShouldFire(part) local state = _G.AceAutoResetOnMed if not state or not state.enabled then return false end if state.medTriggered then return false end if tick() - (state.lastFire or 0) < (state.cooldown or 2.25) then return false end
if not part or not part.Parent then return false end if part:FindFirstAncestorOfClass("Tool") or part:FindFirstAncestorOfClass("Accessory") then return false end return part.Anchored == true and part.Transparency == 1 end function F.autoResetFireOnce(part) if not F.autoResetShouldFire(part) then return end local state = _G.AceAutoResetOnMed; state.medTriggered = true; state.lastFire = tick() task.delay(2.3, function() if state.enabled and F.doInstaReset then pcall(F.doInstaReset) end end) end function F.stopAutoResetOnMed() local state = _G.AceAutoResetOnMed if not state then return end
for _, conn in ipairs(state.conns or {}) do pcall(function() conn:Disconnect() end) end state.conns = {}; state.medTriggered = false end function F.startAutoResetOnMed(char) local state = _G.AceAutoResetOnMed if not state then return end F.stopAutoResetOnMed(); state.medTriggered = false char = char or LP.Character if not char then return end for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then table.insert(state.conns, part:GetPropertyChangedSignal("Anchored"):Connect(function() F.autoResetFireOnce(part) end)) F.autoResetFireOnce(part) end end
table.insert(state.conns, char.DescendantAdded:Connect(function(part) if part:IsA("BasePart") then table.insert(state.conns, part:GetPropertyChangedSignal("Anchored"):Connect(function() F.autoResetFireOnce(part) end)) F.autoResetFireOnce(part) end end)) table.insert(state.conns, char.AncestryChanged:Connect(function(_, parent) if not parent then state.medTriggered = false end end)) end function F.setAutoResetOnMed(on) S.autoResetOnMedEnabled = on and true or false; _G.AceAutoResetOnMed.enabled = S.autoResetOnMedEnabled if S.autoResetOnMedEnabled then F.startAutoResetOnMed(LP.Character) else
F.stopAutoResetOnMed() end end if not _G.__VersincMedFlingCharConn then _G.__VersincMedFlingCharConn = true LP.CharacterAdded:Connect(function(char) if S.autoResetOnMedEnabled then task.wait(0.25); F.startAutoResetOnMed(char) end end) end S._tracerFolder = nil; S._tracerConn = nil function F.clearTracers() if S._tracerFolder then pcall(function() S._tracerFolder:Destroy() end) end S._tracerFolder = nil end function F.refreshTracers() if not S.showTracerEnabled then F.clearTracers(); return end local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
if not myRoot then return end local folder = S._tracerFolder if not folder or not folder.Parent then folder = Instance.new("Folder"); folder.Name = "VersincTracers"; folder.Parent = workspace; S._tracerFolder = folder end local att0 = myRoot:FindFirstChild("VersincTracerAtt") if not att0 or att0.Parent ~= myRoot then if att0 then pcall(function() att0:Destroy() end) end att0 = Instance.new("Attachment"); att0.Name = "VersincTracerAtt"; att0.Parent = myRoot end local alive = {} for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then
local root = plr.Character:FindFirstChild("HumanoidRootPart"); local hum = plr.Character:FindFirstChildOfClass("Humanoid") if root and hum and hum.Health > 0 then alive[plr.Name] = true; local beam = folder:FindFirstChild("TR_" .. plr.Name); local att1 = root:FindFirstChild("VersincTracerAtt") if not att1 or att1.Parent ~= root then if att1 then pcall(function() att1:Destroy() end) end att1 = Instance.new("Attachment"); att1.Name = "VersincTracerAtt"; att1.Parent = root end if not beam then
beam = Instance.new("Beam"); beam.Name = "TR_" .. plr.Name; beam.Width0 = 0.12; beam.Width1 = 0.08; beam.FaceCamera = true; beam.LightEmission = 0.65; beam.LightInfluence = 0; beam.Segments = 1; beam.Color = ColorSequence.new((S and S.themeColor) or (COLORS and COLORS.accent) or Color3.fromRGB(255, 255, 255)); beam.Transparency = NumberSequence.new(0.12); beam.Parent = folder end beam.Attachment0 = att0; beam.Attachment1 = att1 end end end for _, ch in ipairs(folder:GetChildren()) do if ch:IsA("Beam") then local name = ch.Name:match("^TR_(.+)$") if name and not alive[name] then
pcall(function() ch:Destroy() end) end end end end function F.setShowTracer(on) S.showTracerEnabled = on and true or false if S._tracerConn then pcall(function() S._tracerConn:Disconnect() end); S._tracerConn = nil end if S.showTracerEnabled then F.refreshTracers(); local acc = 0 S._tracerConn = RunService.Heartbeat:Connect(function(dt) acc = acc + (dt or 0) if acc < 0.2 then return end acc = 0; F.refreshTracers() if S._tracerFolder then for _, ch in ipairs(S._tracerFolder:GetDescendants()) do if ch:IsA("Beam") then ch.Enabled = true end end end end) else F.clearTracers() end end
S._ragdollCdConn = nil; S._ragdollCdCharConn = nil; S._ragdollCdEnd = 0; S._ragdollCdLabel = nil; local RAGDOLL_CD_SECONDS = 2.6 function F.stopRagdollCountdown() if S._ragdollCdConn then S._ragdollCdConn:Disconnect(); S._ragdollCdConn = nil end if S._ragdollCdCharConn then S._ragdollCdCharConn:Disconnect(); S._ragdollCdCharConn = nil end if S._ragdollCdLabel then S._ragdollCdLabel.Visible = false; S._ragdollCdLabel.Text = "" end if S._ragdollCdBillboard then pcall(function() S._ragdollCdBillboard:Destroy() end) S._ragdollCdBillboard = nil; S._ragdollCdLabel = nil end end
function F.ensureRagdollCdLabel(char) char = char or LP.Character; local head = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")) if not head then return nil end pcall(function() local pg = LP:FindFirstChild("PlayerGui") local old = pg and pg:FindFirstChild("VersincRagdollCD") if old then old:Destroy() end end) if S._ragdollCdBillboard then pcall(function() S._ragdollCdBillboard:Destroy() end) S._ragdollCdBillboard = nil; S._ragdollCdLabel = nil end
local bb = Instance.new("BillboardGui"); bb.Name = "VersincRagdollCD"; bb.Adornee = head; bb.Size = UDim2.new(0, 90, 0, 40); bb.StudsOffset = Vector3.new(0, 5.8, 0); bb.AlwaysOnTop = true; bb.MaxDistance = 200; bb.Enabled = false; bb.Parent = head; S._ragdollCdBillboard = bb; local bg = Instance.new("Frame"); bg.Name = "BG"; bg.Size = UDim2.new(1, 0, 1, 0); bg.BackgroundColor3 = Color3.fromRGB(12, 12, 14); bg.BackgroundTransparency = 0.15; bg.BorderSizePixel = 0; bg.Visible = false; bg.Parent = bb; local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 10); c.Parent = bg; local st = Instance.new("UIStroke"); st.Color = Color3.fromRGB(180, 180, 185); st.Thickness = 1; st.Transparency = 0.4; st.Parent = bg; local lbl = Instance.new("TextLabel"); lbl.Name = "CD"; lbl.Size = UDim2.new(1, -6, 1, -4); lbl.Position = UDim2.new(0, 3, 0, 2); lbl.BackgroundTransparency = 1; lbl.Text = ""; lbl.TextColor3 = Color3.fromRGB(245, 245, 247); lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = 18; lbl.TextStrokeTransparency = 0.35; lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); lbl.Visible = false; lbl.Parent = bg; S._ragdollCdLabel = lbl
return lbl end function F.hookRagdollCountdown(char) F.stopRagdollCountdown() if not S.ragdollCountdownEnabled then return end char = char or LP.Character if not char then return end local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 4) if not hum then return end F.ensureRagdollCdLabel(char); S._ragdollCdEnd = 0 local function showCd(on) local bb = S._ragdollCdBillboard; local lbl = S._ragdollCdLabel if bb then bb.Enabled = on and true or false end if lbl then lbl.Visible = on and true or false if lbl.Parent then lbl.Parent.Visible = on and true or false end
if not on then lbl.Text = "" end end end local function beginCountdown() S._ragdollCdEnd = tick() + RAGDOLL_CD_SECONDS; showCd(true) end local function isRag() local st = hum:GetState() return hum.PlatformStand or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown end S._ragdollCdCharConn = hum.StateChanged:Connect(function(_, newState) if newState == Enum.HumanoidStateType.Physics or newState == Enum.HumanoidStateType.Ragdoll or newState == Enum.HumanoidStateType.FallingDown then beginCountdown() end end)
S._ragdollCdConn = RunService.RenderStepped:Connect(function() if not S.ragdollCountdownEnabled then F.stopRagdollCountdown(); return end local lbl = S._ragdollCdLabel if not lbl or not lbl.Parent then F.ensureRagdollCdLabel(LP.Character); lbl = S._ragdollCdLabel if not lbl then return end showCd(false) end if isRag() and S._ragdollCdEnd <= tick() then beginCountdown() end local left = math.max(0, S._ragdollCdEnd - tick()) if left > 0 then showCd(true); lbl.Text = string.format("%.1fs", left) if left <= 0.8 then lbl.TextColor3 = Color3.fromRGB(255, 255, 255) elseif left <= 1.5 then
lbl.TextColor3 = Color3.fromRGB(210, 210, 215) else lbl.TextColor3 = Color3.fromRGB(180, 180, 185) end else showCd(false) end end) showCd(false) end function F.setRagdollCountdown(on) S.ragdollCountdownEnabled = on and true or false if S.ragdollCountdownEnabled then F.hookRagdollCountdown(LP.Character) else F.stopRagdollCountdown() end end if not _G.__VersincRagdollCdChar then _G.__VersincRagdollCdChar = true LP.CharacterAdded:Connect(function(char) if S.ragdollCountdownEnabled then task.wait(0.3); F.hookRagdollCountdown(char) end end) end
_G.VersincMobileButtonRefs = _G.VersincMobileButtonRefs or {}; _G.VersincMobileButtonPositions = _G.VersincMobileButtonPositions or {} function F.saveMobileButtonPositions() _G.VersincMobileButtonPositions = _G.VersincMobileButtonPositions or {} for k, entry in pairs(_G.VersincMobileButtonRefs or {}) do local h = entry and entry.holder if h and h.Parent then local p = h.Position _G.VersincMobileButtonPositions[k] = { xs = p.X.Scale, xo = p.X.Offset, ys = p.Y.Scale, yo = p.Y.Offset, } end end pcall(function() if F.saveConfig then F.saveConfig(true) end end) end
function F.applyMobileButtonsHidden() local function setEn(g) if g then g.Enabled = not (S.hideMobileButtons == true) end end pcall(function() if gethui then setEn(gethui():FindFirstChild("VersincMobileButtons")) end end) pcall(function() setEn(game:GetService("CoreGui"):FindFirstChild("VersincMobileButtons")) end) local pg = LP:FindFirstChild("PlayerGui") if pg then setEn(pg:FindFirstChild("VersincMobileButtons")) end end function F.applyMobileButtonSize() S.mobileButtonScale = math.clamp(tonumber(S.mobileButtonScale) or 0.80, 0.30, 2.00) for _, entry in pairs(_G.VersincMobileButtonRefs) do
local holder = entry and entry.holder if holder then local sc = holder:FindFirstChild("MobileButtonScale") or Instance.new("UIScale"); sc.Name = "MobileButtonScale"; sc.Scale = S.mobileButtonScale; sc.Parent = holder end end end function F.resetMobileButtons() S.mobileButtonScale = 0.80; S.hideMobileButtons = false; _G.VersincMobileButtonPositions = {}; F.buildMobileButtons(); F.applyMobileButtonSize(); F.applyMobileButtonsHidden() pcall(function() if F.saveConfig then F.saveConfig() end end) end function F.buildMobileButtons() if _G.__VersincBuildingMobile then return end
_G.__VersincBuildingMobile = true if type(_G.__VersincMobileInputConns) == "table" then for _, c in ipairs(_G.__VersincMobileInputConns) do pcall(function() c:Disconnect() end) end end _G.__VersincMobileInputConns = {}; local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 8) if not pg then _G.__VersincBuildingMobile = false; return end pcall(function() local function wipe(parent) if not parent then return end for _, ch in ipairs(parent:GetChildren()) do if ch.Name == "VersincMobileButtons" then pcall(function() ch:Destroy() end) end end end wipe(pg)
pcall(function() wipe(game:GetService("CoreGui")) end) pcall(function() if type(gethui) == "function" then wipe(gethui()) end end) end) _G.VersincMobileButtonRefs = {} _G.VersincMobileButtonPositions = _G.VersincMobileButtonPositions or {}; local isMobile = false pcall(function() if UIS.TouchEnabled then isMobile = true end end) local cam = workspace.CurrentCamera local vp = cam and cam.ViewportSize or Vector2.new(1280, 720) if vp.X < 900 or vp.Y < 600 then isMobile = true end pcall(function() if UIS.MouseEnabled and UIS.KeyboardEnabled and not UIS.TouchEnabled then isMobile = false end end)
S._isMobileLayout = isMobile local mobileGui = Instance.new("ScreenGui"); mobileGui.Name = "VersincMobileButtons"; mobileGui.ResetOnSpawn = false; mobileGui.IgnoreGuiInset = true; mobileGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; mobileGui.DisplayOrder = 9999; mobileGui.Enabled = true; local parented = false pcall(function() if gethui then mobileGui.Parent = gethui(); parented = mobileGui.Parent ~= nil end end) if not parented then pcall(function() mobileGui.Parent = game:GetService("CoreGui"); parented = mobileGui.Parent ~= nil end) end if not parented then mobileGui.Parent = pg end
if S.hideMobileButtons ~= true then mobileGui.Enabled = true else mobileGui.Enabled = false end local mobileButtons = _G.VersincMobileButtonRefs local function udimFromSaved(key, default) local store = _G.VersincMobileButtonPositions or {}; local s = store[key] if type(s) ~= "table" then return default end local xs = tonumber(s.xs); local ys = tonumber(s.ys) if xs == nil or ys == nil then return default end local xo = tonumber(s.xo) or 0; local yo = tonumber(s.yo) or 0 return UDim2.new(xs, xo, ys, yo) end local function savePos(key, holder) if not holder then return end
local p = holder.Position; _G.VersincMobileButtonPositions = _G.VersincMobileButtonPositions or {} _G.VersincMobileButtonPositions[key] = { xs = p.X.Scale, xo = p.X.Offset, ys = p.Y.Scale, yo = p.Y.Offset, } for k, entry in pairs(_G.VersincMobileButtonRefs or {}) do local h = entry and entry.holder if h and h.Parent then local hp = h.Position _G.VersincMobileButtonPositions[k] = { xs = hp.X.Scale, xo = hp.X.Offset, ys = hp.Y.Scale, yo = hp.Y.Offset, } end end end local function persistMobilePositions() pcall(function() if F.saveConfig then F.saveConfig(true) end end) end
local function getTheme() return S.themeColor or Color3.fromRGB(245, 245, 247) end local FP_INACTIVE_BG   = Color3.fromRGB(0, 0, 0); local FP_INACTIVE_TEXT = Color3.fromRGB(255, 255, 255); local FP_STROKE        = Color3.fromRGB(255, 255, 255); local FP_ACTIVE_BG     = Color3.fromRGB(255, 255, 255); local FP_ACTIVE_TEXT   = Color3.fromRGB(0, 0, 0) local MB_ON_BG = Color3.fromRGB(40, 100, 230); local MB_ON_STROKE = Color3.fromRGB(120, 170, 255); local MB_TWEEN = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local function setActive(btn, state) if not btn or not btn.Parent then return end state = state == true; local visual = state and "on" or "off"
if btn:GetAttribute("VisualState") == visual then return end btn:SetAttribute("VisualState", visual); local lbl = btn:FindFirstChild("MBLabel"); local st = btn:FindFirstChildOfClass("UIStroke")
btn.BackgroundTransparency = 0
if state then TS:Create(btn, MB_TWEEN, {BackgroundColor3 = MB_ON_BG}):Play(); if lbl then TS:Create(lbl, MB_TWEEN, {TextColor3 = FP_INACTIVE_TEXT}):Play() end if st then TS:Create(st, MB_TWEEN, {Color = MB_ON_STROKE, Transparency = 0, Thickness = 1.6}):Play() end
else TS:Create(btn, MB_TWEEN, {BackgroundColor3 = FP_INACTIVE_BG}):Play(); if lbl then TS:Create(lbl, MB_TWEEN, {TextColor3 = FP_INACTIVE_TEXT}):Play() end if st then TS:Create(st, MB_TWEEN, {Color = FP_STROKE, Transparency = 0.4, Thickness = 1.2}):Play() end end end _G._VersincApplyMobileTheme = function(col) S.themeColor = col for _, entry in pairs(mobileButtons) do local btn = entry and entry.btn if btn and btn.Parent then local st = btn:GetAttribute("VisualState"); btn:SetAttribute("VisualState", nil); setActive(btn, st == "on") end end end local function refreshAllMobileStates() for key, entry in pairs(mobileButtons) do local btn = entry and entry.btn if btn then local keep = false if key == "autoLeft" then keep = S.autoLeftEnabled == true
elseif key == "autoRight" then keep = S.autoRightEnabled == true elseif key == "autoBat" then keep = aimbotEnabled == true or (F.isAimbotV2On and F.isAimbotV2On() == true) == true elseif key == "batV2" then keep = F.isAimbotBatV2On and F.isAimbotBatV2On() == true elseif key == "carry" then keep = S.speedMode == true and not S.laggerToggled elseif key == "lagger" then keep = S.laggerToggled == true and S.laggerPhase == 1 elseif key == "laggerCarry" then keep = S.laggerToggled == true and S.laggerPhase == 2 elseif key == "instaReset" then keep = false end setActive(btn, keep) end end end
_G._VersincRefreshMobileButtons = refreshAllMobileStates; _G._VersincRefreshMobileStates = refreshAllMobileStates local function pulse(btn) if not btn then return end btn:SetAttribute("Pressed", true); setActive(btn, true) task.delay(0.15, function() if btn and btn.Parent then btn:SetAttribute("Pressed", false); refreshAllMobileStates() end end) end local btnW, btnH = 60, 60 local function makeButton(key, label, pos, onPress)
local holder = Instance.new("Frame"); holder.Name = "MBH_" .. key; holder.Size = UDim2.new(0, btnW, 0, btnH); holder.Position = udimFromSaved(key, pos); holder.BackgroundTransparency = 1; holder.ZIndex = 1000; holder.Active = true; holder.Parent = mobileGui; local btn = Instance.new("TextButton"); btn.Name = "MB_" .. key; btn.Size = UDim2.new(1, 0, 1, 0); btn.BackgroundColor3 = FP_INACTIVE_BG; btn.BackgroundTransparency = 0; btn.BorderSizePixel = 0; btn.Text = ""; btn.TextColor3 = FP_INACTIVE_TEXT; btn.Font = Enum.Font.GothamBold; btn.TextSize = 10; btn.TextWrapped = true; btn.AutoButtonColor = false; btn.ZIndex = 1002; btn.Active = true; btn.Selectable = true; btn:SetAttribute("ThemeMobile", true); btn.Parent = holder; Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 18); local stroke = Instance.new("UIStroke", btn); stroke.Color = FP_STROKE; stroke.Thickness = 1.2; stroke.Transparency = 0.4; local blabel = Instance.new("TextLabel", btn); blabel.Name = "MBLabel"; blabel.Size = UDim2.new(1, 0, 1, 0); blabel.BackgroundTransparency = 1; blabel.Text = label; blabel.TextColor3 = FP_INACTIVE_TEXT; blabel.Font = Enum.Font.GothamBold; blabel.TextSize = 10; blabel.TextWrapped = true; blabel.ZIndex = 1003; local pressScale = Instance.new("UIScale", btn); pressScale.Name = "PressScale"; local pressing, dragging = false, false; local smoothConn, tx, ty, cx, cy = nil, 0, 0, 0, 0; local pressPos, holderStart = nil, nil; local fired = false
local function fireAction() if fired then return end fired = true pcall(function() if onPress then onPress(btn) end end) task.defer(refreshAllMobileStates) task.delay(0.25, function() fired = false end) end local function beginPress(input) pressing = true; dragging = false; fired = false; pressPos = input.Position; holderStart = holder.Position; btn:SetAttribute("Pressed", true); TS:Create(pressScale, TweenInfo.new(0.08), {Scale = 0.93}):Play() end local function endPress() if not pressing then return end if pressing and not dragging then fireAction() end if dragging then if smoothConn then smoothConn:Disconnect(); smoothConn = nil; holder.Position = UDim2.new(holderStart.X.Scale, math.floor(tx + 0.5), holderStart.Y.Scale, math.floor(ty + 0.5)) end savePos(key, holder); persistMobilePositions() end
pressing = false; dragging = false; btn:SetAttribute("Pressed", false); TS:Create(pressScale, TweenInfo.new(0.12), {Scale = 1}):Play(); task.delay(0.05, refreshAllMobileStates) end btn.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then beginPress(input) end end) local function track(conn) if conn then _G.__VersincMobileInputConns = _G.__VersincMobileInputConns or {}; table.insert(_G.__VersincMobileInputConns, conn) end return conn end track(UIS.InputEnded:Connect(function(input) if not pressing then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then endPress() end end)) local groupStart = nil track(UIS.InputChanged:Connect(function(input) if not pressing then groupStart = nil; return end if S.guiLocked == true then return end if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end if not pressPos then return end local delta = input.Position - pressPos; local thresh = isMobile and 18 or 8
if not dragging and (math.abs(delta.X) > thresh or math.abs(delta.Y) > thresh) then dragging = true end if dragging then if false and groupStart then for k, startPos in pairs(groupStart) do local entry = (_G.VersincMobileButtonRefs or {})[k] local h = entry and entry.holder if h and h.Parent then h.Position = UDim2.new( startPos.X.Scale, startPos.X.Offset + delta.X,
startPos.Y.Scale, startPos.Y.Offset + delta.Y ) end end elseif holderStart then tx = holderStart.X.Offset + delta.X; ty = holderStart.Y.Offset + delta.Y if not smoothConn then cx, cy = holder.Position.X.Offset, holder.Position.Y.Offset; smoothConn = RunService.RenderStepped:Connect(function(dt) local a = 1 - math.exp(-dt * 30); cx = cx + (tx - cx) * a; cy = cy + (ty - cy) * a; holder.Position = UDim2.new(holderStart.X.Scale, math.floor(cx + 0.5), holderStart.Y.Scale, math.floor(cy + 0.5)) end) end end end end)) btn.Activated:Connect(function() if dragging then return end if pressing then endPress() else fireAction() end end) mobileButtons[key] = {holder = holder, btn = btn, setActive = function(state) setActive(btn, state) end} setActive(btn, false) return btn end local defaults do
local GAP_X, GAP_Y = 8, 14; local MARGIN_R = isMobile and 12 or 18; local totalW = btnW * 3 + GAP_X * 2 local col = { -(totalW + MARGIN_R), -(totalW + MARGIN_R) + (btnW + GAP_X), -(totalW + MARGIN_R) + 2 * (btnW + GAP_X), } local ROWS = 4 local function slot(c, r) return UDim2.new(1, col[c], 0.5, -((ROWS * (btnH + GAP_Y)) / 2) + (r - 1) * (btnH + GAP_Y)) end defaults = { antitp      = slot(1, 1), drop        = slot(2, 1), autoLeft    = slot(3, 1), aimMain = slot(1, 4), autoBat     = slot(2, 2), autoRight   = slot(3, 2), batV2       = slot(1, 2), tp          = slot(2, 3), carry       = slot(3, 3),
laggerCarry = slot(2, 4), lagger      = slot(3, 4), } end makeButton("instaReset", "RESET", defaults.antitp, function(btn) if _G.InstaReset and _G.InstaReset.Trigger then _G.InstaReset.Trigger() elseif F.doInstaReset then F.doInstaReset() end pulse(btn) end) makeButton("drop", "DROP\nBR", defaults.drop, function(btn) if F.runDrop then F.runDrop() end pulse(btn) end) makeButton("autoLeft", "AUTO\nLEFT", defaults.autoLeft, function() if S.autoLeftEnabled then S.autoLeftEnabled = false if F.stopAutoLeft then F.stopAutoLeft() end if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end else if F.queueAutoLeftStart then F.queueAutoLeftStart() end
if S.autoLeftSetVisual then S.autoLeftSetVisual(S.autoLeftEnabled) end end end) makeButton("autoBat", "BAT\nAIMBOT", defaults.autoBat, function() if F.safeModeTryStart and not F.safeModeTryStart() then return end if setAimbotState then setAimbotState(not (aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true))) end if F.saveConfig then F.saveConfig() end end) makeButton("batV2", "BAT\nBYPASS", defaults.batV2, function() if F.safeModeTryStart and not F.safeModeTryStart() then return end if F.toggleAimbotBatV2 then F.toggleAimbotBatV2() end end) makeButton("autoRight", "AUTO\nRIGHT", defaults.autoRight, function() if S.autoRightEnabled then S.autoRightEnabled = false if F.stopAutoRight then F.stopAutoRight() end if S.autoRightSetVisual then S.autoRightSetVisual(false) end else if F.queueAutoRightStart then F.queueAutoRightStart() end if S.autoRightSetVisual then S.autoRightSetVisual(S.autoRightEnabled) end end end) makeButton("tp", "TP\nDOWN", defaults.tp, function(btn) if F.runTPFloor then F.runTPFloor() end
pulse(btn) end) makeButton("carry", "CARRY\nSPD", defaults.carry, function() if F.toggleCarryMode then F.toggleCarryMode() end if F.refreshSpeedModeLabel then F.refreshSpeedModeLabel() end end) makeButton("lagger", "LAGGER\nMODE", defaults.lagger, function() if S.laggerToggled and S.laggerPhase == 1 then S.laggerToggled = false; S.laggerPhase = 0 else S.speedMode = false; S.laggerToggled = true; S.laggerPhase = 1 end if F.refreshSpeedModeLabel then F.refreshSpeedModeLabel() end end) makeButton("laggerCarry", "LAGGER\nCARRY", defaults.laggerCarry, function()
if S.laggerToggled and S.laggerPhase == 2 then S.laggerToggled = false; S.laggerPhase = 0 else S.speedMode = false; S.laggerToggled = true; S.laggerPhase = 2 end if F.refreshSpeedModeLabel then F.refreshSpeedModeLabel() end end) if isMobile and (not S.mobileButtonScale or S.mobileButtonScale == 0.80) then S.mobileButtonScale = 1.05 end F.applyMobileButtonSize(); F.applyMobileButtonsHidden() task.defer(function() refreshAllMobileStates() if S.themeColor and _G._VersincApplyMobileTheme then pcall(function() _G._VersincApplyMobileTheme(S.themeColor) end) end end)
-- [FIX] Sync visual state dos botoes (Auto Left / Auto Right e afins) quando a funcao para sozinha
local function _fpStateSig() return tostring(S.autoLeftEnabled == true) .. tostring(S.autoRightEnabled == true) .. tostring(S.autoBatEnabled == true) .. tostring(tpBatEnabled == true) .. tostring(F.isAimbotBatV2On and F.isAimbotBatV2On() == true) .. tostring(_G.__AntiTPBatEnabled == true) .. tostring(S.speedMode == true) .. tostring(S.laggerToggled == true) .. tostring(S.laggerPhase) end
if _G.__VersincVisualSyncLoop then _G.__VersincVisualSyncLoop = false end
_G.__VersincVisualSyncLoop = true
_G.__VersincRefreshMobileStates = refreshAllMobileStates
task.spawn(function()
  local last = nil
  while _G.__VersincVisualSyncLoop do
    local ok, sig = pcall(_fpStateSig)
    if ok and sig ~= last then
      last = sig
      pcall(refreshAllMobileStates)
      pcall(function()
        if S.autoLeftSetVisual then S.autoLeftSetVisual(S.autoLeftEnabled == true) end
        if S.autoRightSetVisual then S.autoRightSetVisual(S.autoRightEnabled == true) end
        if S.autoBatSetVisual then S.autoBatSetVisual(S.autoBatEnabled == true) end
      end)
    end
    task.wait(0.1)
  end
end)
_G.__VersincBuildingMobile = false end
-- ===== PRIME ADDONS: Prime Ant Crasher / No Intro =====
S.primeAntCrasherEnabled = S.primeAntCrasherEnabled == true
S.noIntroEnabled = S.noIntroEnabled == true

do
    local function themeCol() return S.themeColor or Color3.fromRGB(245, 245, 247) end
    local function darken(c, f) f = f or 0.22 return Color3.new(c.R * f, c.G * f, c.B * f) end
    local function lighten(c, f) f = f or 0.35 return Color3.new(c.R + (1 - c.R) * f, c.G + (1 - c.G) * f, c.B + (1 - c.B) * f) end

    -- ============ PRIME ANT CRASHER ============
    local AC = { on = false, conns = {}, destroyed = {}, killed = 0, charConn = nil }
    local AC_PATTERNS = {
        "websocket", "ws_", "_ws", "wss", "socket",
        "zl", "ace", "realtime", "bridge",
        "gateway", "tunnel", "relay", "handshake",
        "protocol", "wschannel", "socketio", "socket_io",
    }

    local function acMatch(name)
        local l = string.lower(tostring(name))
        for _, p in ipairs(AC_PATTERNS) do
            if string.find(l, p, 1, true) then return true end
        end
        return false
    end

    local function acKill(obj)
        if AC.destroyed[obj] then return end
        AC.destroyed[obj] = true
        AC.killed = AC.killed + 1
        pcall(function() obj:Destroy() end)
        if UI and UI.antCrasherLbl then
            pcall(function() UI.antCrasherLbl.Text = "Blocked: " .. tostring(AC.killed) end)
        end
    end

    local function acIsRemote(obj)
        return obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction")
            or obj:IsA("BindableEvent") or obj:IsA("BindableFunction")
    end

    local function acScan(root)
        if not root then return end
        for _, obj in ipairs(root:GetDescendants()) do
            if acIsRemote(obj) and acMatch(obj.Name) then acKill(obj) end
        end
    end

    local function acWatch(root)
        if not root then return end
        local c = root.DescendantAdded:Connect(function(obj)
            if not AC.on then return end
            if acIsRemote(obj) and acMatch(obj.Name) then
                task.defer(function() acKill(obj) end)
            end
        end)
        table.insert(AC.conns, c)
    end

    local function acTag()
        local char = LP.Character
        local head = char and char:FindFirstChild("Head")
        if not head then return end
        if head:FindFirstChild("PrimeAntCrasherTag") then return end
        local bb = Instance.new("BillboardGui")
        bb.Name = "PrimeAntCrasherTag"
        bb.Size = UDim2.new(0, 230, 0, 46)
        bb.StudsOffset = Vector3.new(0, 3.5, 0)
        bb.AlwaysOnTop = true
        bb.ResetOnSpawn = false
        bb.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        bb.Parent = head
        local lbl = Instance.new("TextLabel", bb)
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "prime ant crasher · protected"
        lbl.TextColor3 = themeCol()
        lbl.Font = Enum.Font.GothamBlack
        lbl.TextScaled = true
        lbl.TextStrokeTransparency = 0.3
        lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        task.spawn(function()
            while bb.Parent and AC.on do
                pcall(function() lbl.TextColor3 = themeCol() end)
                task.wait(0.1)
            end
            if bb and bb.Parent and not AC.on then pcall(function() bb:Destroy() end) end
        end)
    end

    local function acRemoveTag()
        pcall(function()
            local char = LP.Character
            local head = char and char:FindFirstChild("Head")
            local t = head and head:FindFirstChild("PrimeAntCrasherTag")
            if t then t:Destroy() end
        end)
    end

    function F.startPrimeAntCrasher()
        if AC.on then return end
        AC.on = true
        S.primeAntCrasherEnabled = true
        pcall(function() acScan(game:GetService("ReplicatedStorage")) end)
        pcall(function() acScan(game:GetService("ReplicatedFirst")) end)
        pcall(function() acScan(workspace) end)
        pcall(function() acWatch(game:GetService("ReplicatedStorage")) end)
        pcall(function() acWatch(game:GetService("ReplicatedFirst")) end)
        pcall(function() acWatch(workspace) end)
        acTag()
        if not AC.charConn then
            AC.charConn = LP.CharacterAdded:Connect(function()
                task.wait(0.5)
                if AC.on then acTag() end
            end)
        end
        if UI and UI.antCrasherLbl then
            pcall(function()
                UI.antCrasherLbl.Text = "Active · blocked: " .. tostring(AC.killed)
            end)
        end
    end

    function F.stopPrimeAntCrasher()
        AC.on = false
        S.primeAntCrasherEnabled = false
        for _, c in ipairs(AC.conns) do pcall(function() c:Disconnect() end) end
        AC.conns = {}
        acRemoveTag()
        if UI and UI.antCrasherLbl then
            pcall(function() UI.antCrasherLbl.Text = "Inactive" end)
        end
    end

    function F.setPrimeAntCrasher(on)
        if on then F.startPrimeAntCrasher() else F.stopPrimeAntCrasher() end
    end
end

function F.saveConfig(force) if not _writefile then S._lastSaveOk = false if UI and UI.saveStatusLbl then UI.saveStatusLbl.Text = "Save: no writefile"; UI.saveStatusLbl.TextColor3 = Color3.fromRGB(255, 120, 120) end return false end local ok, err = pcall(function() local function ks(e) if type(e) ~= "table" then return {kb=nil,gp=nil} end return {kb = e.kb and e.kb.Name or nil, gp = e.gp and e.gp.Name or nil} end local function numFromBox(box, fallback) if box and box.Text then local n = tonumber(box.Text) if n then return n end end return fallback end
if UI then local v v = numFromBox(UI.radInput, nil) if v and v > 0 then autoStealRadius = v; Steal.StealRadius = v end v = numFromBox(UI.stealDurInput, nil) if v and v >= 0.1 then Steal.StealDuration = v end v = numFromBox(UI.stopTimeInput, nil) if v and v > 0 then autoGrabStopTime = v; Steal.AutoGrabStopTime = v end v = numFromBox(UI.delayRadInput, nil) if v and v > 0 then autoGrabDelayRadius = v; Steal.AutoGrabDelayRadius = v end v = numFromBox(UI.normalBox, nil) if v and v > 0 then NS = v end v = numFromBox(UI.carryBox, nil) if v and v > 0 then CS = v end v = numFromBox(UI.laggerBox, nil)
if v and v > 0 then S.LAGGER_SPEED = v end v = numFromBox(UI.laggerCarryBox, nil) if v and v > 0 then S.LAGGER_CARRY_SPEED = v end v = numFromBox(UI.autoTPHeightBox, nil) if v then S.autoTPHeight = v end end
local stealRad = tonumber(autoStealRadius) or (Steal and Steal.StealRadius) or 20; local stealDur = (Steal and tonumber(Steal.StealDuration)) or 1.3; local stopT = tonumber(autoGrabStopTime) or (Steal and tonumber(Steal.AutoGrabStopTime)) or 1.00; local delayR = tonumber(autoGrabDelayRadius) or (Steal and tonumber(Steal.AutoGrabDelayRadius)) or 8; autoGrabStopTime = stopT; autoGrabDelayRadius = delayR if Steal then
Steal.StealRadius = stealRad; Steal.StealDuration = stealDur; Steal.AutoGrabStopTime = stopT; Steal.AutoGrabDelayRadius = delayR; Steal.AutoGrabStopEnabled = autoGrabStopEnabled == true end local cfg = { normalSpeed = NS, carrySpeed = CS, dropBrainrotKey = ks(KB.DropBrainrot), autoLeftKey = ks(KB.AutoLeft), autoRightKey = ks(KB.AutoRight), autoBatKey = ks(KB.AutoBat), tpBatKey = ks(KB.TPBat), batV2Key = ks(KB.BatV2), aimbotV2Key = ks(KB.AimbotV2), laggerToggleKey = ks(KB.LaggerToggle), tpFloorKey = ks(KB.TPFloor), instaResetKey = ks(KB.InstaReset), guiHideKey = ks(KB.GuiHide), speedToggleKey = ks(KB.SpeedToggle),
grabRadius = stealRad, stealDuration = stealDur, selectedStealMode = selectedStealMode, youtAntiBat = (YoutIsAntiBatOn and YoutIsAntiBatOn()) or false, youtOutfitIndex = (YoutGetOutfitIndex and YoutGetOutfitIndex()) or 1, aceStealRadii = AceStealRadii and { Normal = AceStealRadii.Normal, Semi = AceStealRadii.Semi } or nil, autoGrabStopEnabled = autoGrabStopEnabled == true, autoGrabStopTime = stopT, autoGrabDelayRadius = delayR, antiRagdollMode = S.antiRagdollMode or 1, aimbotMode = S.aimbotMode or 1, antiRagdoll = S.antiRagdollEnabled, antiDieEnabled = S.antiDieEnabled, antiFlingShieldEnabled = S.antiFlingShieldEnabled, removeAccessories = S.removeAccessoriesEnabled, autoStealEnabled = autoStealEnabled,
medusaCounter = S.medusaCounterEnabled, medusaReset = S.medusaResetEnabled, batCounter = S.batCounterEnabled, infJump = infJumpEnabled, aimbot = aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true), aimbotV1 = aimbotEnabled == true, aimbotV2 = (F.isAimbotV2On and F.isAimbotV2On() == true) or false, batV2 = (F.isAimbotBatV2On and F.isAimbotBatV2On()) or false, batBypassVersion = (F.getBatBypassVersion and F.getBatBypassVersion()) or "V1", batBypassSpeed = (F.getBatBypassSpeed and F.getBatBypassSpeed()) or 55, tronTrailEnabled = S.tronTrailEnabled ~= false, tpBat = tpBatEnabled, antiBatBypass = S.antiBatBypassEnabled == true or antiBatBypassLockEnabled == true, aimbotSpeed = AIMBOT_SPEED or 63, autoLeft = S.autoLeftEnabled == true, autoRight = S.autoRightEnabled == true, tpBatMode = tpBatMode, tpBatLegacyKey = (TP_BAT_KEY and TP_BAT_KEY.Name) or "V", carryMode = S.speedMode, laggerMode = S.laggerToggled, laggerCarryMode = S.laggerPhase == 2, autoCarrySpeedEnabled = S.autoCarrySpeedEnabled,
noPlayerCollisionEnabled = S.noPlayerCollisionEnabled, safeModeEnabled = S.safeModeEnabled, autoResetOnMedEnabled = S.autoResetOnMedEnabled, laggerSpeed = S.LAGGER_SPEED, laggerCarrySpeed = S.LAGGER_CARRY_SPEED, autoBat = S.autoBatEnabled, autoSwing = S.autoSwingEnabled, unwalkEnabled = S.unwalkEnabled, antiLag = S.antiLagEnabled, keyboardOverlay = S.keyboardOverlayEnabled == true, stretchRez = S.stretchRezEnabled, autoTPEnabled = S.autoTPEnabled, autoTPHeight = S.autoTPHeight, skyTheme = K7 and K7.currentSkyTheme or nil, fovEnabled = K7 and K7.fovEnabled or false,
fovValue = (K7 and K7.fovValue) or (_G._VezyFOV) or 70, headless = K7 and K7.headlessEnabled or false, korbloxSide = korbloxSide or (K7 and K7.korbloxSide) or 1, korblox = K7 and K7.korbloxEnabled or false, bodyLock = K7 and K7.bodyLockEnabled or false, bodyLockRadius = K7 and K7.bodyLockRadius or 60, lineESP = K7 and K7.lineESPEnabled or false, speedESP = K7 and K7.speedESPEnabled or false, animPackEnabled = K7 and K7.animPackEnabled or false, animPack = K7 and K7.animPackName or nil, animPackIndex = K7 and K7.animPackIndex or 1,
guiScale = (_G._VersincGetGuiScale and _G._VersincGetGuiScale()) or 1, themeName = S.currentThemeName or currentThemeName or "WHITE", showTracerEnabled = S.showTracerEnabled, ragdollCountdownEnabled = S.ragdollCountdownEnabled, guiLocked = S.guiLocked, hubPos = S.hubPos, miniPos = S.miniPos, hideMobileButtons = S.hideMobileButtons, lockMobileButtons = S.lockMobileButtons == true, allLockButtons = S.allLockButtons == true, moveButtons = S.moveButtons == true,
progressBarScale = S.progressBarScale or 100, stealBarPos = S.stealBarPos, keyboardOverlay = S.keyboardOverlayEnabled == true, mobileButtonScale = S.mobileButtonScale, infJumpMode = S.infJumpMode or "hold", mirrorTPDown = S.mirrorTPDownEnabled == true, mobileButtonPositions = _G.VersincMobileButtonPositions, batSkinId = S.savedBatSkin, medusaSkinId = S.savedMedusaSkin, bleedPack = S.savedBleedPack or "Off", vx7Outfit = S.savedVX7Outfit or 0, rainbowTools = S.rainbowToolsEnabled == true, primeAntCrasher = S.primeAntCrasherEnabled == true, noIntro = S.noIntroEnabled == true, } local encoded = HS:JSONEncode(cfg) _writefile(CONFIG_FILE, encoded) pcall(function() _writefile(CONFIG_FILE_LEGACY, encoded) end) end) S._lastSaveOk = ok and true or false S._lastSaveAt = tick() if UI and UI.saveStatusLbl then if ok then
UI.saveStatusLbl.Text = "Saved OK"; UI.saveStatusLbl.TextColor3 = Color3.fromRGB(100, 220, 160) else UI.saveStatusLbl.Text = "Save failed"; UI.saveStatusLbl.TextColor3 = Color3.fromRGB(255, 120, 120); warn("[mystery.vs] F.saveConfig error:", err) end end return ok end local CONFIG_EXPORT_FILE = "PrimeVSHub_Export.json"
local CONFIG_IMPORT_FILE = "PrimeVSHub_Import.json"; local _setclipboard = setclipboard or toclipboard or (syn and syn.write_clipboard); local _getclipboard = getclipboard or (syn and syn.read_clipboard) function F.saveMobileButtonsOnly() if not _writefile then return false end local ok = pcall(function() local raw = nil if _isfile(CONFIG_FILE) then pcall(function() raw = _readfile(CONFIG_FILE) end) end local cfg = {} if raw and raw ~= "" then pcall(function() cfg = HS:JSONDecode(raw) or {} end) end if type(cfg) ~= "table" then cfg = {} end
cfg.mobileButtonPositions = _G.VersincMobileButtonPositions or cfg.mobileButtonPositions; cfg.mobileButtonScale = S.mobileButtonScale; cfg.hideMobileButtons = S.hideMobileButtons == true; cfg.lockMobileButtons = S.lockMobileButtons == true; cfg.allLockButtons = S.allLockButtons == true; cfg.moveButtons = S.moveButtons == true; cfg.progressBarScale = S.progressBarScale or 100; _writefile(CONFIG_FILE, HS:JSONEncode(cfg)) end) return ok == true end function F.exportConfig() local okSnap = pcall(function() if F.saveConfig then F.saveConfig(true) end end) local raw = nil
if _isfile(CONFIG_FILE) then pcall(function() raw = _readfile(CONFIG_FILE) end) end if not raw or raw == "" then return false, "no_config" end pcall(function() _writefile(CONFIG_EXPORT_FILE, raw) end) local copied = false if _setclipboard then copied = pcall(_setclipboard, raw) end return true, copied and "copied_and_exported" or "exported_to_file" end function F.importConfig(pastedText) local raw = tostring(pastedText or ""):match("^%s*(.-)%s*$") or "" if raw == "" and _getclipboard then local clipOk, clip = pcall(_getclipboard)
if clipOk and type(clip) == "string" then raw = clip:match("^%s*(.-)%s*$") or "" end end if raw == "" and _isfile(CONFIG_IMPORT_FILE) then pcall(function() raw = tostring(_readfile(CONFIG_IMPORT_FILE) or ""):match("^%s*(.-)%s*$") or "" end) end if raw == "" then return false, "empty" end local valid, decoded = pcall(function() return HS:JSONDecode(raw) end) if not valid or type(decoded) ~= "table" then return false, "invalid_json" end local encodedOk, normalized = pcall(function() return HS:JSONEncode(decoded) end) if not encodedOk then return false, "encode_failed" end
pcall(function() _writefile(CONFIG_FILE, normalized) end) _savedCfg = decoded pcall(function() if F.loadConfigKeys then F.loadConfigKeys() end if F.loadConfigState then F.loadConfigState() end end) return true, "imported" end function F.resetAllConfig() pcall(function() if S.antiRagdollEnabled then S.antiRagdollEnabled=false; F.stopAntiRagdoll() end end) pcall(function() if infJumpEnabled then infJumpEnabled=false; F.stopInfJump() end end) pcall(function() if tpBatEnabled and setTPBatState then setTPBatState(false) end end)
pcall(function() if (aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true)) and setAimbotState then setAimbotState(false) end end) pcall(function() if F.stopAimbotBatV2 then F.stopAimbotBatV2() end end) pcall(function() if S.autoBatEnabled and S.disableAutoBat then S.autoBatEnabled=false; S.disableAutoBat() end end) pcall(function() if S.laggerToggled then S.laggerToggled=false; S.laggerPhase=0 end end) pcall(function() if S.speedMode then S.speedMode=false end end) pcall(function() if S.autoTPEnabled and F.stopAutoTP then F.stopAutoTP() end end) pcall(function() if S.unwalkEnabled and F.stopUnwalk then S.unwalkEnabled=false; F.stopUnwalk() end end)
pcall(function() if S.antiLagEnabled and F.disableAntiLag then F.disableAntiLag() end end) pcall(function() if F.stopKeyboardOverlay then F.stopKeyboardOverlay() end end) pcall(function() if S.stretchRezEnabled and disableStretchRez then disableStretchRez() end end) pcall(function() if S.showTracerEnabled and F.setShowTracer then F.setShowTracer(false) end end) pcall(function() if S.ragdollCountdownEnabled and F.setRagdollCountdown then F.setRagdollCountdown(false) end end) pcall(function() if S.noPlayerCollisionEnabled and F.disableNoPlayerCollision then F.disableNoPlayerCollision() end end)
pcall(function() if autoStealEnabled and stopAutoSteal then stopAutoSteal() end end) pcall(function() if S.batCounterEnabled and S.stopBatCounter then S.batCounterEnabled=false; S.stopBatCounter() end end) pcall(function() if S.medusaCounterEnabled or S.medusaResetEnabled then S.medusaCounterEnabled=false; S.medusaResetEnabled=false end end) pcall(function() if S.autoResetOnMedEnabled and F.setAutoResetOnMed then F.setAutoResetOnMed(false) end end)
NS, CS = 60, 30; S.NS, S.CS = 60, 30; S.LAGGER_SPEED, S.LAGGER_CARRY_SPEED = 15, 24.5; S.autoTPHeight = 20; S.autoCarrySpeedEnabled = false; S.safeModeEnabled = false; S.autoSwingEnabled = true; S.guiLocked = false; S.lockMobileButtons = false; S.moveButtons = false; S.progressBarScale = 100; S.hideMobileButtons = false; S.mobileButtonScale = 0.80; S.autoLeftEnabled = false; S.autoRightEnabled = false; S.dropActive = false; S.noPlayerCollisionEnabled = false; S.showTracerEnabled = false; S.ragdollCountdownEnabled = false; S.autoResetOnMedEnabled = false; S.medusaCounterEnabled = false; S.medusaResetEnabled = false; S.batCounterEnabled = false; S.unwalkEnabled = false; S.antiLagEnabled = false; S.stretchRezEnabled = false; S.antiRagdollEnabled = false; S.autoTPEnabled = false; S.autoBatEnabled = false; S.aimbotMode = 1; if S.refreshAimbotMode then S.refreshAimbotMode() end; S.speedMode = false; S.laggerToggled = false; S.laggerPhase = 0; KB.DropBrainrot = {kb=Enum.KeyCode.H, gp=nil}; KB.AutoLeft = {kb=Enum.KeyCode.Z, gp=nil}; KB.AutoRight = {kb=Enum.KeyCode.C, gp=nil}; KB.AutoBat = {kb=Enum.KeyCode.E, gp=nil}; KB.TPBat = {kb=Enum.KeyCode.V, gp=Enum.KeyCode.ButtonY}; KB.TPFloor = {kb=Enum.KeyCode.F, gp=nil}; KB.InstaReset = {kb=Enum.KeyCode.T, gp=nil}; KB.GuiHide = {kb=Enum.KeyCode.LeftControl, gp=nil}; KB.SpeedToggle = {kb=Enum.KeyCode.Q, gp=nil}; KB.LaggerToggle = {kb=Enum.KeyCode.R, gp=nil}; TP_BAT_KEY = Enum.KeyCode.V; TP_BAT_CONTROLLER = Enum.KeyCode.ButtonY; tpBatMode = 1
pcall(function() selectedStealMode = "Normal" AceStealRadii = AceStealRadii or {Normal=55, Semi=20}; AceStealRadii.Normal = 55; AceStealRadii.Semi = 20; autoStealRadius = 55 if Steal then Steal.StealRadius = 55; Steal.StealDuration = 1.3 end autoGrabStopEnabled = false end) pcall(function() if K7 then K7.lineESPEnabled = false; K7.speedESPEnabled = false; K7.fovEnabled = false; K7.bodyLockEnabled = false; K7.bodyLockRadius = 60; K7.headlessEnabled = false; K7.korbloxEnabled = false; K7.animPackEnabled = false if K7.refreshESP then K7.refreshESP() end end end)
_G.VersincMobileButtonPositions = {} pcall(function() if F.resetMobileButtons then F.resetMobileButtons() end end) pcall(function() if F.applyMobileButtonsHidden then F.applyMobileButtonsHidden() end end) pcall(function() if _G._VersincApplyGuiScale then _G._VersincApplyGuiScale(1) end end) pcall(function() local df = delfile or (syn and syn.delfile) if df then if _isfile(CONFIG_FILE) then df(CONFIG_FILE) end if _isfile(CONFIG_FILE_LEGACY) then df(CONFIG_FILE_LEGACY) end elseif _writefile then _writefile(CONFIG_FILE, "{}"); _writefile(CONFIG_FILE_LEGACY, "{}") end end) _savedCfg = nil
pcall(function() if UI.normalBox then UI.normalBox.Text = "60" end if UI.carryBox then UI.carryBox.Text = "30" end if UI.laggerBox then UI.laggerBox.Text = "15" end if UI.laggerCarryBox then UI.laggerCarryBox.Text = "24.5" end if UI.autoTPHeightBox then UI.autoTPHeightBox.Text = "20" end if UI.radInput then UI.radInput.Text = "55" end if UI.stealModeLbl then UI.stealModeLbl.Text = "Normal" end if UI.mobileSizeLbl then UI.mobileSizeLbl.Text = "0.80" end if F.refreshSpeedModeLabel then F.refreshSpeedModeLabel() end end) local visualOff = {
"setAntiRagVisual","setInfJumpVisual","setTPBatVisual","setAutoTPVisual","setUnwalkVisual", "setAntiLagVisual","setStretchRezVisual","setShowTracerVisual","setRagdollCdVisual", "setNoPlayerCollisionVisual","setSafeModeVisual","setMedusaVisual","setMedusaResetVisual", "setAutoResetOnMedVisual","setBatCounterVisual", "setAutoSwingVisual","setLockGuiVisual","setHideMobileVisual","setLineESPVisual", "setSpeedESPVisual","setBodyLockVisual","setHeadlessVisual","setKorbloxVisual","setAnimPackVisual", "setFOVVisual", } for _, name in ipairs(visualOff) do
pcall(function() if VS[name] then VS[name](false) end end) end pcall(function() if S.setAutoCarrySpeedVisual then S.setAutoCarrySpeedVisual(false) end end) pcall(function() if S.autoBatSetVisual then S.autoBatSetVisual(false) end end) pcall(function() if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end end) pcall(function() if S.autoRightSetVisual then S.autoRightSetVisual(false) end end) pcall(function() if UI.saveStatusLbl then UI.saveStatusLbl.Text = "Config reset" end end) local ok = F.saveConfig(true) if UI and UI.saveStatusLbl then
UI.saveStatusLbl.Text = ok and "Config reset OK" or "Reset done (save fail)"; UI.saveStatusLbl.TextColor3 = ok and Color3.fromRGB(100, 220, 160) or Color3.fromRGB(255, 200, 100) end print("[mystery.vs] All configs reset to defaults") return ok end VS = VS or {}; UI = UI or {} function F.refreshSpeedModeLabel() if modeValLbl then modeValLbl.Text=S.laggerToggled and (S.laggerPhase==2 and "Lagger Carry" or "Lagger Normal") or (S.speedMode and "Carry" or "Normal") end end function F.getSpeedModeName() if S.laggerToggled then return (S.laggerPhase == 2) and "Lagger Carry" or "Lagger"
elseif S.speedMode then return "Carry" end return "Normal" end function F.setSpeedModeName(mode) if mode == "Lagger Carry" then S.laggerToggled = true; S.speedMode = false; S.laggerPhase = 2 elseif mode == "Lagger" then S.laggerToggled = true; S.speedMode = false; S.laggerPhase = 1 elseif mode == "Carry" then S.laggerToggled = false; S.speedMode = true; S.laggerPhase = 0 else S.laggerToggled = false; S.speedMode = false; S.laggerPhase = 0 end F.refreshSpeedModeLabel() end function F.isCarryName(name) local n = tostring(name or ""):lower()
return n:find("brainrot") or n:find("animal") or n:find("carry") or n:find("grab") or n:find("steal") or n:find("hold") end function F.isIgnoredCarryTool(name) local n = tostring(name or ""):lower() return n:find("bat") or n:find("slap") or n:find("medusa") or n:find("head") or n:find("stone") end function F.isCarryingBrainrot(char) if not char then return false end for _, name in ipairs({"Carrying", "IsCarrying", "Grabbed", "Holding", "StealHold", "HasGrab"}) do local v = char:FindFirstChild(name, true) if v then if v:IsA("BoolValue") and v.Value then return true end
if v:IsA("ObjectValue") and v.Value then return true end if v:IsA("StringValue") and v.Value ~= "" then return true end end end for _, child in ipairs(char:GetChildren()) do if child:IsA("Model") and child:FindFirstChildWhichIsA("BasePart", true) then if child:FindFirstChildOfClass("Humanoid") and child:FindFirstChild("HumanoidRootPart") then return true end if F.isCarryName(child.Name) then return true end elseif child:IsA("Tool") and not F.isIgnoredCarryTool(child.Name) then return true end end return false end function F.enableCarrySpeedForSteal()
S._autoCarryWaitingPickup = false; S._autoCarryPickupUntil = 0 if not S._autoCarryFromSteal then S._autoCarryReturnMode = F.getSpeedModeName() end S._autoCarryFromSteal = true; S._autoCarryGraceUntil = tick() + 0.75 local wasLagger = (S._autoCarryReturnMode == "Lagger" or S._autoCarryReturnMode == "Lagger Carry" or F.getSpeedModeName() == "Lagger" or F.getSpeedModeName() == "Lagger Carry") if wasLagger then F.setSpeedModeName("Lagger Carry") else F.setSpeedModeName("Carry") end pcall(function() if F.saveConfig then F.saveConfig() end end) end function F.disableAutoCarrySpeed()
if not S._autoCarryFromSteal and not S._autoCarryWaitingPickup then return end local wasAutoApplied = S._autoCarryFromSteal == true; local returnMode = S._autoCarryReturnMode; S._autoCarryFromSteal = false; S._autoCarryWaitingPickup = false; S._autoCarryGraceUntil = 0; S._autoCarryPickupUntil = 0; S._autoCarryReturnMode = nil if not wasAutoApplied then return end if returnMode == "Lagger" or returnMode == "Lagger Carry" then F.setSpeedModeName("Lagger") elseif returnMode == "Carry" then F.setSpeedModeName("Carry") else F.setSpeedModeName("Normal") end
pcall(function() if F.saveConfig then F.saveConfig() end end) end function F.startAutoCarryPickupWatch(seconds) if S.autoCarrySpeedEnabled ~= true then return end S._autoCarryWaitingPickup = true; S._autoCarryPickupUntil = tick() + (seconds or 1.25) end RunService.RenderStepped:Connect(function() if S.autoCarrySpeedEnabled ~= true then if S._autoCarryFromSteal or S._autoCarryWaitingPickup then F.disableAutoCarrySpeed() end return end local char = LP.Character; local hum = char and char:FindFirstChildOfClass("Humanoid"); local root = char and char:FindFirstChild("HumanoidRootPart")
if not char or not hum or not root then F.disableAutoCarrySpeed(); S._stealAttrWasActive = false return end local st = hum:GetState(); local gotHit = st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown local stealingAttr = false pcall(function() stealingAttr = (LP:GetAttribute("Stealing") == true) end) local carryingBrainrot = F.isCarryingBrainrot(char) if stealingAttr and not S._stealAttrWasActive then S._stealAttrWasActive = true; F.enableCarrySpeedForSteal() elseif not stealingAttr then S._stealAttrWasActive = false end
if S._autoCarryWaitingPickup then if gotHit or tick() > (S._autoCarryPickupUntil or 0) then S._autoCarryWaitingPickup = false; S._autoCarryPickupUntil = 0 elseif carryingBrainrot then F.enableCarrySpeedForSteal() end end if carryingBrainrot and not S._autoCarryFromSteal then F.enableCarrySpeedForSteal() end if S._autoCarryFromSteal then local graceDone = tick() > (S._autoCarryGraceUntil or 0) if gotHit or (graceDone and not carryingBrainrot and not stealingAttr) then F.disableAutoCarrySpeed() end end end) function F.toggleCarryMode() if S.laggerToggled then
S.laggerToggled=false; S.laggerPhase=0; S.speedMode=true else S.speedMode=not S.speedMode end F.refreshSpeedModeLabel() end function F.toggleLaggerMode() if not S.laggerToggled then S.speedMode=false; S.laggerToggled=true; S.laggerPhase=2 elseif S.laggerPhase==2 then S.laggerPhase=1 else S.laggerPhase=2 end F.refreshSpeedModeLabel() end function F.buildGui() local COLORS = { bg = Color3.fromRGB(6, 6, 8), row = Color3.fromRGB(14, 14, 16), row2 = Color3.fromRGB(26, 26, 30), stroke = Color3.fromRGB(58, 128, 245), strokeSoft = Color3.fromRGB(50, 50, 56), white = Color3.fromRGB(248, 249, 251),
textDim = Color3.fromRGB(176, 183, 196), toggleBg = Color3.fromRGB(16, 16, 18), knob = Color3.fromRGB(245, 247, 250), accent = Color3.fromRGB(58, 128, 245), accentStrong = Color3.fromRGB(104, 160, 255), on = Color3.fromRGB(58, 128, 245), off = Color3.fromRGB(40, 40, 44), } local THEME_PRESETS = { { name = "BLUE",   color = Color3.fromRGB(58, 128, 245) }, { name = "PURPLE", color = Color3.fromRGB(170, 80, 255) }, { name = "PINK",   color = Color3.fromRGB(255, 90, 200) }, { name = "YELLOW", color = Color3.fromRGB(255, 214, 0) }, { name = "WHITE",  color = Color3.fromRGB(245, 245, 247) },
{ name = "GREEN",  color = Color3.fromRGB(60, 200, 120) }, { name = "RED",    color = Color3.fromRGB(232, 52, 68) }, { name = "CYAN",   color = Color3.fromRGB(80, 220, 255) }, } local BG_EMBED = {}
local BG_RESOLVED = { None = "" } local function b64decode(data) local decoders = { function() return crypt.base64decode(data) end, function() return crypt.base64.decode(data) end, function() return base64_decode(data) end, function() return syn.crypt.base64.decode(data) end, function() local b='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'; data = data:gsub('[^'..b..'=]','') return (data:gsub('.', function(x) if x=='=' then return '' end local r,f='', (b:find(x)-1) for i=6,1,-1 do r=r..(f%2^i - f%2^(i-1) > 0 and '1' or '0') end return r
end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x) if #x~=8 then return '' end local c=0 for i=1,8 do c=c + (x:sub(i,i)=='1' and 2^(8-i) or 0) end return string.char(c) end)) end, } for _, fn in ipairs(decoders) do local ok, res = pcall(fn) if ok and type(res)=='string' and #res > 0 then return res end end return nil end local function ensureBgAssets() local gca = getcustomasset or getsynasset or nil; local wf = writefile or (syn and syn.writefile) or nil if not gca or not wf then return end for name, b64 in pairs(BG_EMBED) do local fileName = "VersincBG_" .. name .. ".jpg"
local okWrite = pcall(function() local bin = b64decode(b64) if not bin then return end wf(fileName, bin) end) if okWrite then local okPath, path = pcall(gca, fileName) if okPath and type(path)=='string' then BG_RESOLVED[name] = path end end end end pcall(ensureBgAssets) local BG_PRESETS = {
    { name = "None", id = "" },
    { name = "Bg 1", id = "https://kastor-box.lovable.app/api/public/f/l70w5a6y.png" },
    { name = "Bg 2", id = "https://kastor-box.lovable.app/api/public/f/dtc4gyga.png" },
}

-- ================= YOUT MERGE (outfits + auto steal V1/V2 + anti bat + insta reset) =================
do
local Workspace = workspace
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local _tick = tick
local _clamp = math.clamp
local _floor = math.floor
local _abs = math.abs
local _huge = math.huge
local _sqrt = math.sqrt
local _V3new = Vector3.new
local _V3zero = Vector3.zero
local _CFnew = CFrame.new
local antiBatEnabled = false
local antiDieEnabled = false
local _antiDieEnabled = false
local _antiDieSetEnabled = nil
local AntiDieModule = nil
local YoutStealCFG = { AUTO_STEAL_ENABLED = false, STEAL_RANGE = 61 }
local selectedStealMode = "V1"

local HOMERO_CFG = {
    body = { 10725826963, 86500008, 86500054, 86500036, 86500064, 86500078 },
    aplicarCuerpo = true,
    items = {
        { id = 103227869700418, offset = _CFnew(0,0,0) },
        { id = 84952305140948,   offset = _CFnew(0,0,0) },
        { id = 122465238537030,  offset = _CFnew(0,0,0) },
    },
    shirt = nil,
    pants = "rbxassetid://78591690208112",
    skinColor = Color3.fromRGB(234,184,146),
    headColor = Color3.fromRGB(0,0,0),
}

local TAG = "LocalOutfit_"

local function loadObjects(id)
    local ok, res = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(id))
    end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function()
        return game:GetService("InsertService"):LoadAsset(id)
    end)
    if ok and res then return { res } end
    return nil
end

local function collectParts(objs)
    local out = {}
    for _, o in ipairs(objs) do
        if o:IsA("BasePart") then out[#out + 1] = o end
        for _, d in ipairs(o:GetDescendants()) do
            if d:IsA("BasePart") then out[#out + 1] = d end
        end
    end
    return out
end

local function findAtt(char, name)
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("Attachment") and p.Name == name and p.Parent:IsA("BasePart") then
            return p
        end
    end
end

local function applyBody(char)
    local total = 0
    for _, id in ipairs(HOMERO_CFG.body) do
        local objs = loadObjects(id)
        if objs then
            for _, mp in ipairs(collectParts(objs)) do
                local orig = char:FindFirstChild(mp.Name)
                if orig and orig:IsA("BasePart") then
                    local c = mp:Clone()
                    c.Name = TAG .. "body_" .. mp.Name
                    c.CanCollide = false
                    c.Anchored = false
                    c.Massless = true
                    c.Size = orig.Size
                    c.CFrame = orig.CFrame
                    c.Parent = char
                    local w = Instance.new("WeldConstraint")
                    w.Part0 = orig
                    w.Part1 = c
                    w.Parent = c
                    if orig:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                        orig:SetAttribute("YoutOutfitOriginalTransparency", orig.Transparency)
                    end
                    orig.Transparency = 1
                    total = total + 1
                end
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end
    return total
end

local function attachItem(char, entry)
    local objs = loadObjects(entry.id)
    if not objs then return false end

    local handle
    for _, p in ipairs(collectParts(objs)) do
        if p.Name == "Handle" then handle = p; break end
        if not handle then handle = p end
    end
    if not handle then
        for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        return false
    end

    local H = handle:Clone()
    for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end

    H.Name = TAG .. "item_" .. tostring(entry.id)
    H.CanCollide = false
    H.Anchored = false
    H.Massless = true

    local wrap = H:FindFirstChildWhichIsA("WrapLayer")
    local target, c0, c1

    if wrap then
        target = char:FindFirstChild("UpperTorso")
              or char:FindFirstChild("Torso")
              or char:FindFirstChild("HumanoidRootPart")
        c0 = entry.offset or _CFnew()
        c1 = _CFnew()
    else
        local hAtt = H:FindFirstChildOfClass("Attachment")
        local bAtt = hAtt and findAtt(char, hAtt.Name)
        if bAtt then
            target = bAtt.Parent
            c0 = bAtt.CFrame * (entry.offset or _CFnew())
            c1 = hAtt.CFrame
        else
            target = char:FindFirstChild("Head")
            c0 = entry.offset or _CFnew(0, 1.4, 0)
            c1 = _CFnew()
        end
    end

    if not target then H:Destroy(); return false end

    H.CFrame = target.CFrame * c0 * c1:Inverse()
    H.Parent = char

    local w = Instance.new("Weld")
    w.Part0 = target
    w.Part1 = H
    w.C0 = c0
    w.C1 = c1
    w.Parent = H
    return true
end

function applyHomeroOutfit(char)
    if not char then char = LP.Character end
    if not char then return end
    char:WaitForChild("Humanoid", 10)
    char:WaitForChild("Head", 10)
    task.wait(0.4)

    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #TAG) == TAG then pcall(function() d:Destroy() end) end
    end

    if HOMERO_CFG.skinColor then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        bc.HeadColor3 = HOMERO_CFG.headColor or HOMERO_CFG.skinColor
        bc.TorsoColor3 = HOMERO_CFG.skinColor
        bc.LeftArmColor3, bc.RightArmColor3 = HOMERO_CFG.skinColor, HOMERO_CFG.skinColor
        bc.LeftLegColor3, bc.RightLegColor3 = HOMERO_CFG.skinColor, HOMERO_CFG.skinColor
        bc.Parent = char
    end

    for _, a in ipairs(char:GetChildren()) do
        if a:IsA("Accessory") then
            local h = a:FindFirstChild("Handle")
            if h then h.Transparency = 1 end
        end
    end

    if HOMERO_CFG.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"
        s.ShirtTemplate = HOMERO_CFG.shirt
        s.Parent = char
    end
    if HOMERO_CFG.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"
        p.PantsTemplate = HOMERO_CFG.pants
        p.Parent = char
    end
    if HOMERO_CFG.aplicarCuerpo then applyBody(char) end
    for _, e in ipairs(HOMERO_CFG.items) do attachItem(char, e) end
end

local _originalAppearance = nil

local function captureOriginalAppearance(char)
    if not char or _originalAppearance then return end
    local data = {
        bodyColors = nil,
        shirt = nil,
        pants = nil,
        headMesh = nil,
        headTexture = nil,
    }
    local bc = char:FindFirstChildWhichIsA("BodyColors")
    if bc then
        data.bodyColors = {
            head = bc.HeadColor3,
            torso = bc.TorsoColor3,
            leftArm = bc.LeftArmColor3,
            rightArm = bc.RightArmColor3,
            leftLeg = bc.LeftLegColor3,
            rightLeg = bc.RightLegColor3,
        }
    end
    local sh = char:FindFirstChildWhichIsA("Shirt")
    if sh then data.shirt = sh.ShirtTemplate end
    local pa = char:FindFirstChildWhichIsA("Pants")
    if pa then data.pants = pa.PantsTemplate end
    local head = char:FindFirstChild("Head")
    if head then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if sm and sm.MeshType == Enum.MeshType.FileMesh then
            data.headMesh = sm.MeshId
            data.headTexture = sm.TextureId
        end
    end
    _originalAppearance = data
end

local function clearPreviousOutfitAssets(char)
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child.Name:sub(1, #TAG) == TAG
        or child.Name == "AuFfitAccessory"
        or child.Name == "Korblox_RightLeg" then
            pcall(function() child:Destroy() end)
        elseif child:IsA("CharacterMesh") and child.BodyPart == Enum.BodyPart.Head then
            pcall(function() child:Destroy() end)
        end
    end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            local originalTransparency = part:GetAttribute("YoutOutfitOriginalTransparency")
            if originalTransparency ~= nil then
                part.Transparency = originalTransparency
                part:SetAttribute("YoutOutfitOriginalTransparency", nil)
            end
            local originalLocalTransparency = part:GetAttribute("YoutOutfitOriginalLocalTransparency")
            if originalLocalTransparency ~= nil then
                part.LocalTransparencyModifier = originalLocalTransparency
                part:SetAttribute("YoutOutfitOriginalLocalTransparency", nil)
            end
        end
    end
    if _originalAppearance and _originalAppearance.bodyColors then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        local o = _originalAppearance.bodyColors
        bc.HeadColor3, bc.TorsoColor3 = o.head, o.torso
        bc.LeftArmColor3, bc.RightArmColor3 = o.leftArm, o.rightArm
        bc.LeftLegColor3, bc.RightLegColor3 = o.leftLeg, o.rightLeg
        bc.Parent = char
    end
    local head = char:FindFirstChild("Head")
    if head and head:IsA("MeshPart") and head:GetAttribute("YoutOutfitModifiedMeshPart") then
        pcall(function()
            head.MeshId = head:GetAttribute("YoutOutfitOriginalMeshId") or ""
            head.TextureID = head:GetAttribute("YoutOutfitOriginalTextureId") or ""
        end)
        head:SetAttribute("YoutOutfitModifiedMeshPart", nil)
        head:SetAttribute("YoutOutfitOriginalMeshId", nil)
        head:SetAttribute("YoutOutfitOriginalTextureId", nil)
    elseif head then
        local specialMesh = head:FindFirstChildWhichIsA("SpecialMesh")
        if specialMesh and specialMesh:GetAttribute("YoutOutfitCreatedMesh") then
            specialMesh:Destroy()
        elseif specialMesh and specialMesh:GetAttribute("YoutOutfitModifiedMesh") then
            specialMesh.MeshId = specialMesh:GetAttribute("YoutOutfitOriginalMeshId") or ""
            specialMesh.TextureId = specialMesh:GetAttribute("YoutOutfitOriginalTextureId") or ""
            specialMesh:SetAttribute("YoutOutfitModifiedMesh", nil)
            specialMesh:SetAttribute("YoutOutfitOriginalMeshId", nil)
            specialMesh:SetAttribute("YoutOutfitOriginalTextureId", nil)
        end
    end
end

local function applyNoOutfit(char)
    if not char then char = LP.Character end
    if not char then return end
    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #TAG) == TAG then pcall(function() d:Destroy() end) end
    end
    local oldAcc = char:FindFirstChild("AuFfitAccessory")
    if oldAcc then pcall(function() oldAcc:Destroy() end) end
    local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
    if oldKorblox then pcall(function() oldKorblox:Destroy() end) end
    for _, d in ipairs(char:GetChildren()) do
        if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
            pcall(function() d:Destroy() end)
        end
    end
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 0
        head.CanCollide = true
        head.LocalTransparencyModifier = 0
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 0 end
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if sm then
            if _originalAppearance and _originalAppearance.headMesh then
                sm.MeshId = _originalAppearance.headMesh
                sm.TextureId = _originalAppearance.headTexture or ""
            else
                pcall(function() sm:Destroy() end)
            end
        end
    end
    pcall(function()
        local neck = char:FindFirstChild("Neck")
        if neck then neck.Enabled = true end
    end)
    for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
        local limb = char:FindFirstChild(partName)
        if limb then limb.Transparency = 0 end
    end
    if _originalAppearance and _originalAppearance.bodyColors then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        local o = _originalAppearance.bodyColors
        bc.HeadColor3 = o.head
        bc.TorsoColor3 = o.torso
        bc.LeftArmColor3 = o.leftArm
        bc.RightArmColor3 = o.rightArm
        bc.LeftLegColor3 = o.leftLeg
        bc.RightLegColor3 = o.rightLeg
        bc.Parent = char
    end
    if _originalAppearance and _originalAppearance.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.ShirtTemplate = _originalAppearance.shirt
        s.Parent = char
    end
    if _originalAppearance and _originalAppearance.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.PantsTemplate = _originalAppearance.pants
        p.Parent = char
    end
    for _, a in ipairs(char:GetChildren()) do
        if a:IsA("Accessory") then
            local h = a:FindFirstChild("Handle")
            if h then h.Transparency = 0 end
        end
    end
end

local OUTFITS = {
    { label = "OFF", customApply = applyNoOutfit },
    { accessory = 10159600649, offset = _V3new(0, 1, -0.2), shirt = "http://www.roblox.com/asset/?id=9683332638", pants = "http://www.roblox.com/asset/?id=93182020184041", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "Outfit 1", headlessKorblox = true },
    { accessory = 8349240186, offset = _V3new(0, 0.9, 0), shirt = "http://www.roblox.com/asset/?id=11926549070", pants = "http://www.roblox.com/asset/?id=13189494471", headMesh = "https://assetdelivery.roblox.com/v1/asset/?id=16673245747", headTexture = nil, korblox = "none", label = "Outfit 3", headlessKorblox = true },
    { accessory = 121097973925756, offset = _V3new(0, 0.9, 0), shirt = "http://www.roblox.com/asset/?id=123181702116947", pants = "http://www.roblox.com/asset/?id=93330291631062", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "Outfit 4", headlessKorblox = true },
    { label = "Homero Chino", customApply = applyHomeroOutfit },
    { accessory = 1744060292, offset = _V3new(0, 1.3, -0.2), shirt = "http://www.roblox.com/asset/?id=9683332638", pants = "http://www.roblox.com/asset/?id=93182020184041", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918", korblox = "none", label = "Outfit 2", headlessKorblox = true },
    { accessory = 121097973925756, offset = _V3new(0, 0.9, 0), shirt = "http://www.roblox.com/asset/?id=74707712629633", pants = "http://www.roblox.com/asset/?id=12405320750", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918", korblox = "none", label = "Eclipse V1", headlessKorblox = true },
    { accessory = 10159600649, offset = _V3new(0, 1, -0.2), shirt = "http://www.roblox.com/asset/?id=101796619834594", pants = "http://www.roblox.com/asset/?id=18975891159", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918", korblox = "none", label = "Eclipse V2", headlessKorblox = true },
    { accessory = 1744060292, offset = _V3new(0, 1.3, -0.2), shirt = "http://www.roblox.com/asset/?id=18552805597", pants = "http://www.roblox.com/asset/?id=5414143509", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918", korblox = "none", label = "Eclipse V3", headlessKorblox = true },
}
local currentOutfitIndex = 1
local outfitSelectorLabel = nil

local function loadObjectsStd(id)
    local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
    if ok and res then return {res} end
    return nil
end

local function applyHeadlessKorblox(char)
    if not char then return end
    pcall(function() LP.CharacterAvatarType = Enum.AvatarType.R6 end)
    local head = char:FindFirstChild("Head")
    if head then
        if head:GetAttribute("YoutOutfitOriginalTransparency") == nil then
            head:SetAttribute("YoutOutfitOriginalTransparency", head.Transparency)
            head:SetAttribute("YoutOutfitOriginalLocalTransparency", head.LocalTransparencyModifier)
        end
        head.Transparency = 1
        head.CanCollide = false
        head.LocalTransparencyModifier = 1
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 1 end
    end
    pcall(function()
        local neck = char:FindFirstChild("Neck")
        if neck then neck.Enabled = false end
    end)
    for _, v in pairs(char:GetChildren()) do
        if v:IsA("Accessory") then
            local w = v:FindFirstChildWhichIsA("Weld") or v:FindFirstChildWhichIsA("WeldConstraint") or v:FindFirstChildWhichIsA("Motor6D")
            if w then
                local p0, p1 = w.Part0, w.Part1
                if (p0 and p0.Name == "Head") or (p1 and p1.Name == "Head") then
                    for _, part in ipairs(v:GetDescendants()) do
                        if part:IsA("BasePart") then
                            if part:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                                part:SetAttribute("YoutOutfitOriginalTransparency", part.Transparency)
                                part:SetAttribute("YoutOutfitOriginalLocalTransparency", part.LocalTransparencyModifier)
                            end
                            part.Transparency = 1
                            part.LocalTransparencyModifier = 1
                        end
                    end
                end
            end
        end
    end
    local rightLegConfig = { id = "rbxassetid://139607718", targetBodyPart = "RightUpperLeg", partsToHide = {"RightUpperLeg", "RightLowerLeg", "RightFoot"}, scale = _V3new(1, 1, 1), offset = _CFnew(0, 0, 0) }
    local targetPart = char:FindFirstChild(rightLegConfig.targetBodyPart)
    if targetPart then
        local oldAsset = char:FindFirstChild("Korblox_RightLeg")
        if oldAsset then oldAsset:Destroy() end
        for _, partName in ipairs(rightLegConfig.partsToHide) do
            local limb = char:FindFirstChild(partName)
            if limb and limb:IsA("BasePart") then
                if limb:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                    limb:SetAttribute("YoutOutfitOriginalTransparency", limb.Transparency)
                end
                limb.Transparency = 1
            end
        end
        local success, objects = pcall(function() return game:GetObjects(rightLegConfig.id) end)
        if success and objects and #objects > 0 then
            local assetModel = objects[1]
            assetModel.Name = "Korblox_RightLeg"
            local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true)
            if mainMesh then
                mainMesh.Size = mainMesh.Size * rightLegConfig.scale
                mainMesh.CanCollide = false
                mainMesh.CFrame = targetPart.CFrame * rightLegConfig.offset
                local weld = Instance.new("WeldConstraint")
                weld.Part0 = targetPart
                weld.Part1 = mainMesh
                weld.Parent = mainMesh
                assetModel.Parent = char
            end
        end
    end
end

function applyOutfitByIndex(index)
    local cfg = OUTFITS[index]
    if not cfg then return end
    local char = LP.Character
    if not char then return end
    clearPreviousOutfitAssets(char)
    if cfg.customApply then
        cfg.customApply(char)
        if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
        return
    end
    char:WaitForChild("Head", 5)
    local head = char:FindFirstChild("Head")
    if not head then return end
    for _, d in ipairs(char:GetChildren()) do
        if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
            pcall(function() d:Destroy() end)
        end
    end
    local done = false
    if head:IsA("MeshPart") then
        done = pcall(function()
            if not head:GetAttribute("YoutOutfitModifiedMeshPart") then
                head:SetAttribute("YoutOutfitOriginalMeshId", head.MeshId)
                head:SetAttribute("YoutOutfitOriginalTextureId", head.TextureID)
                head:SetAttribute("YoutOutfitModifiedMeshPart", true)
            end
            head.MeshId = cfg.headMesh
            head.TextureID = cfg.headTexture or ""
        end)
    end
    if not done then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if not sm then
            sm = Instance.new("SpecialMesh")
            sm:SetAttribute("YoutOutfitCreatedMesh", true)
        elseif not sm:GetAttribute("YoutOutfitModifiedMesh") then
            sm:SetAttribute("YoutOutfitOriginalMeshId", sm.MeshId)
            sm:SetAttribute("YoutOutfitOriginalTextureId", sm.TextureId)
            sm:SetAttribute("YoutOutfitModifiedMesh", true)
        end
        sm.Parent = head
        sm.MeshType = Enum.MeshType.FileMesh
        sm.MeshId = cfg.headMesh
        sm.TextureId = cfg.headTexture or ""
    end
    if cfg.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"
        s.ShirtTemplate = cfg.shirt
        s.Parent = char
    end
    if cfg.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"
        p.PantsTemplate = cfg.pants
        p.Parent = char
    end
    local old = char:FindFirstChild("AuFfitAccessory")
    if old then old:Destroy() end
    if cfg.accessory and head then
        local objs = loadObjectsStd(cfg.accessory)
        if objs then
            local handle
            for _, o in ipairs(objs) do
                if o:IsA("BasePart") then handle = o; break end
                local f = o:FindFirstChildWhichIsA("BasePart", true)
                if f then handle = f; break end
            end
            if handle then
                local h = handle:Clone()
                h.Name = "AuFfitAccessory"
                h.CanCollide = false
                h.Anchored = false
                h.Massless = true
                h.Parent = char
                local weld = Instance.new("Weld")
                weld.Part0 = head
                weld.Part1 = h
                weld.C0 = _CFnew(cfg.offset)
                weld.Parent = h
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end
    if cfg.headlessKorblox then
        applyHeadlessKorblox(char)
    else
        if char then
            local head2 = char:FindFirstChild("Head")
            if head2 then
                head2.Transparency = 0
                head2.CanCollide = true
                head2.LocalTransparencyModifier = 0
                local face2 = head2:FindFirstChild("face")
                if face2 then face2.Transparency = 0 end
            end
            pcall(function()
                local neck = char:FindFirstChild("Neck")
                if neck then neck.Enabled = true end
            end)
            for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
                local limb = char:FindFirstChild(partName)
                if limb then limb.Transparency = 0 end
            end
            local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
            if oldKorblox then oldKorblox:Destroy() end
        end
    end
    if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
end

YoutStealCFG = { AUTO_STEAL_ENABLED = false, STEAL_RANGE = 61 }

local stealConnection = nil

local Steal = { AutoStealEnabled = false, StealRadius = YoutStealCFG.STEAL_RANGE, StealDuration = 1.3, StealDelay = 0.25, Data = {} }

local isStealing = false
local autoGrabSetDelayRadius = 9
local autoGrabStopTime = 0.96
local autoGrabStopEnabled = true

local _plotsCache = nil
local _plotsCacheTime = 0
local function getPlotsRoot()
    local now = _tick()
    if _plotsCache and now - _plotsCacheTime < 2 and _plotsCache.Parent then
        return _plotsCache
    end
    _plotsCache = workspace:FindFirstChild("Plots")
    _plotsCacheTime = now
    return _plotsCache
end

local function isMyPlotByName(plotName)
    local plotsRoot = getPlotsRoot()
    if not plotsRoot then return false end
    local plot = plotsRoot:FindFirstChild(plotName)
    if not plot then return false end
    local sign = plot:FindFirstChild("PlotSign")
    if sign then
        local yb = sign:FindFirstChild("YourBase")
        if yb and yb:IsA("BillboardGui") then
            return yb.Enabled == true
        end
    end
    return false
end

local function findNearestPrompt()
    local char = LP.Character
    if not char then return nil, nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil, nil end
    local plotsRoot = getPlotsRoot()
    if not plotsRoot then return nil, nil end
    local nearestPrompt, nearestDist, nearestName = nil, _huge, nil
    local rpos = root.Position
    for _, plot in ipairs(plotsRoot:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end
        local pods = plot:FindFirstChild("AnimalPodiums")
        if not pods then continue end
        for _, pod in ipairs(pods:GetChildren()) do
            pcall(function()
                local base = pod:FindFirstChild("Base")
                local spawn = base and base:FindFirstChild("Spawn")
                if spawn then
                    local sp = spawn.Position
                    local dx = sp.X - rpos.X
                    local dy = sp.Y - rpos.Y
                    local dz = sp.Z - rpos.Z
                    local dist = _sqrt(dx*dx + dy*dy + dz*dz)
                    if dist < nearestDist and dist <= Steal.StealRadius then
                        local att = spawn:FindFirstChild("PromptAttachment")
                        if att then
                            for _, child in ipairs(att:GetChildren()) do
                                if child:IsA("ProximityPrompt") and child.ActionText and child.ActionText:find("Steal") then
                                    nearestPrompt = child
                                    nearestDist = dist
                                    nearestName = pod.Name
                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
    return nearestPrompt, nearestName
end

local function executeSteal(prompt, podName)
    if isStealing then return end
    if math.random(30) == 1 then
        for p in pairs(Steal.Data) do
            if not p.Parent then Steal.Data[p] = nil end
        end
    end
    if not Steal.Data[prompt] then
        Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
        pcall(function()
            if getconnections then
                for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
                end
                for _, c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
                end
            end
        end)
    end
    local data = Steal.Data[prompt]
    if not data.ready then return end
    data.ready = false
    isStealing = true

    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
    if progressPct then progressPct.Text = "0%" end

    task.spawn(function()
        for _, f in ipairs(data.hold) do task.spawn(f) end

        local startTime = _tick()
        local duration = Steal.StealDuration
        local promptFired = false

        if autoGrabStopEnabled then
            while isStealing and Steal.AutoStealEnabled do
                local elapsed = _tick() - startTime
                if elapsed >= autoGrabStopTime then break end
                local progress = _clamp(elapsed / duration, 0, 1)
                if progressFill then progressFill.Size = UDim2.new(progress, 0, 1, 0) end
                if progressPct then progressPct.Text = _floor(progress * 100) .. "%" end
                if not prompt.Parent or not prompt.Parent.Parent then break end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then
                    break
                end
                task.wait()
            end

            local stopProgress = _clamp(autoGrabStopTime / duration, 0, 1)
            if progressFill then progressFill.Size = UDim2.new(stopProgress, 0, 1, 0) end
            if progressPct then progressPct.Text = _floor(stopProgress * 100) .. "%" end

            local phase2Timeout = math.max(2.99 - autoGrabStopTime - math.max(duration - autoGrabStopTime, 0), 0.05)
            local phase2Start = _tick()

            while isStealing and Steal.AutoStealEnabled do
                if _tick() - phase2Start >= phase2Timeout then
                    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
                    if progressPct then progressPct.Text = "0%" end
                    data.ready = true
                    isStealing = false
                    task.wait()
                    local newPrompt, newName = findNearestPrompt()
                    if newPrompt then executeSteal(newPrompt, newName) end
                    return
                end
                if not prompt.Parent or not prompt.Parent.Parent then
                    isStealing = false
                    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
                    if progressPct then progressPct.Text = "0%" end
                    data.ready = true
                    return
                end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local dist = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
                    if dist <= autoGrabSetDelayRadius then
                        break
                    elseif dist > Steal.StealRadius then
                        isStealing = false
                        if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
                        if progressPct then progressPct.Text = "0%" end
                        data.ready = true
                        return
                    end
                end
                task.wait()
            end

            if isStealing and Steal.AutoStealEnabled then
                local fillStart = _tick()
                local fillDuration = math.max(duration - autoGrabStopTime, 0.05)
                while true do
                    local fp = _clamp((_tick() - fillStart) / fillDuration, 0, 1)
                    local totalProgress = stopProgress + fp * (1 - stopProgress)
                    if progressFill then progressFill.Size = UDim2.new(totalProgress, 0, 1, 0) end
                    if progressPct then progressPct.Text = _floor(totalProgress * 100) .. "%" end
                    if fp >= 1 and not promptFired then
                        promptFired = true
                        pcall(function()
                            if #data.trigger > 0 then
                                for _, f in ipairs(data.trigger) do task.spawn(f) end
                            else
                                local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
                                if remote and podName then remote:FireServer(podName) end
                            end
                        end)
                        break
                    end
                    task.wait()
                end
            end
        else
            while isStealing and Steal.AutoStealEnabled do
                local elapsed = _tick() - startTime
                local progress = _clamp(elapsed / duration, 0, 1)
                if progressFill then progressFill.Size = UDim2.new(progress, 0, 1, 0) end
                if progressPct then progressPct.Text = _floor(progress * 100) .. "%" end
                if not prompt.Parent or not prompt.Parent.Parent then break end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then break end
                if elapsed >= duration and not promptFired then
                    promptFired = true
                    pcall(function()
                        if #data.trigger > 0 then
                            for _, f in ipairs(data.trigger) do task.spawn(f) end
                        else
                            local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
                            if remote and podName then remote:FireServer(podName) end
                        end
                    end)
                    break
                end
                task.wait()
            end
        end

        if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
        if progressPct then progressPct.Text = "0%" end
        data.ready = true
        isStealing = false
    end)
end

-- =====================================================================
-- AUTO STEAL V2
-- =====================================================================
_G.YoutV2Steal = _G.YoutV2Steal or {
    enabled = false, radius = 10, primeRange = 80, holdMin = 1.3, holdMax = 2.6,
    entryDelay = 0.25, cooldown = 0.05,
    animals = {}, promptCache = {}, internalCache = {},
    state = {active = false, startTime = 0, phase = "idle", label = "", lastResult = "", lastResultTime = 0},
    plotSync = {caches = {}, connections = {}}, plots = nil, syncReady = false,
    scanThread = nil, conn = nil, lastScan = 0,
    animalsData = nil, channelFolder = nil, routeRemote = nil, requestData = nil
}

local function _yv2Root()
    local c = LP.Character
    return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso")) or nil
end

local function _yv2SplitPath(path)
    if typeof(path) == "table" then return path end
    local out = {}
    for p in string.gmatch(tostring(path), "[^%.]+") do table.insert(out, tonumber(p) or p) end
    return out
end

local function _yv2ResolvePath(path, root)
    local cur, par, key = root, nil, nil
    for _, p in ipairs(_yv2SplitPath(path)) do
        par = cur; key = p; cur = cur and cur[p] or nil
    end
    return cur, par, key
end

local function _yv2ApplyDiff(channelName, packet)
    local cache = _G.YoutV2Steal.plotSync.caches[channelName]
    if typeof(cache) ~= "table" then return end
    local path, action, a, b = packet[1], packet[2], packet[3], packet[4]
    local cur, par, key = _yv2ResolvePath(path, cache)
    if action == "Changed" then
        if par then par[key] = a end
    elseif action == "ArrayInsert" then
        if cur then table.insert(cur, b, a) end
    elseif action == "ArrayRemoved" then
        if cur then table.remove(cur, b) end
    elseif action == "DictionaryInsert" then
        if cur then cur[b] = a end
    elseif action == "DictionaryRemoved" then
        if cur then cur[b] = nil end
    end
end

local function _yv2AttachChannel(remote, plots, requestData)
    local A = _G.YoutV2Steal
    if A.plotSync.connections[remote] then return end
    local channelName = tostring(remote.Name)
    if not plots:FindFirstChild(channelName) then return end
    if requestData and A.plotSync.caches[channelName] == nil then
        local ok, data = pcall(function() return requestData:InvokeServer(channelName) end)
        A.plotSync.caches[channelName] = (ok and typeof(data) == "table") and data or {}
    elseif A.plotSync.caches[channelName] == nil then
        A.plotSync.caches[channelName] = {}
    end
    A.plotSync.connections[remote] = remote.OnClientEvent:Connect(function(queue)
        for _, packet in ipairs(queue) do _yv2ApplyDiff(channelName, packet) end
    end)
end

local function _yv2EnsureSync()
    local A = _G.YoutV2Steal
    if A.syncReady then return true end
    local ok = pcall(function()
        A.plots = workspace:WaitForChild("Plots", 8)
        local rs = game:GetService("ReplicatedStorage")
        local pkgs = rs:FindFirstChild("Packages")
        local datas = rs:FindFirstChild("Datas")
        if not (pkgs and datas and A.plots) then return end
        A.animalsData = require(datas:WaitForChild("Animals", 10))
        local sync = pkgs:FindFirstChild("Synchronizer") or pkgs:WaitForChild("Synchronizer", 10)
        if not sync then return end
        A.channelFolder = sync:FindFirstChild("Channel") or sync:WaitForChild("Channel", 10)
        A.routeRemote = sync:FindFirstChild("CommunicationRoute") or sync:WaitForChild("CommunicationRoute", 10)
        A.requestData = sync:FindFirstChild("RequestData")
        if A.channelFolder then
            for _, child in ipairs(A.channelFolder:GetChildren()) do
                if child:IsA("RemoteEvent") then _yv2AttachChannel(child, A.plots, A.requestData) end
            end
            A.channelFolder.ChildAdded:Connect(function(child)
                if child:IsA("RemoteEvent") then _yv2AttachChannel(child, A.plots, A.requestData) end
            end)
        end
        if A.routeRemote then
            A.routeRemote.OnClientEvent:Connect(function(actions)
                for _, action in ipairs(actions) do
                    local kind, cn = action[1], tostring(action[2])
                    if A.plots and A.plots:FindFirstChild(cn) then
                        if kind == "ListenerAdded" then
                            local r = A.channelFolder and A.channelFolder:FindFirstChild(cn)
                            if r and r:IsA("RemoteEvent") then _yv2AttachChannel(r, A.plots, A.requestData) end
                        elseif kind == "ListenerRemoved" then
                            for remote, conn in pairs(A.plotSync.connections) do
                                if tostring(remote.Name) == cn then
                                    pcall(function() conn:Disconnect() end)
                                    A.plotSync.connections[remote] = nil
                                    A.plotSync.caches[cn] = nil
                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
        A.syncReady = true
    end)
    return ok and A.syncReady == true
end

local function _yv2PlotOwner(plot)
    local sign = plot and plot:FindFirstChild("PlotSign")
    local frame = sign and sign:FindFirstChild("SurfaceGui") and sign.SurfaceGui:FindFirstChild("Frame")
    local label = frame and frame:FindFirstChild("TextLabel")
    if not label or label.Text == "Empty Base" then return nil end
    return label.Text:gsub("'s [Bb]ase$", ""):gsub("%s+$", "")
end

local function _yv2IsMyBase(animalData)
    local A = _G.YoutV2Steal
    if not animalData or not animalData.plot or not A.plots then return false end
    local plot = A.plots:FindFirstChild(animalData.plot)
    if not plot then return false end
    local owner = _yv2PlotOwner(plot)
    return owner == LP.DisplayName or owner == LP.Name
end

local function _yv2PodiumFor(animalData)
    local A = _G.YoutV2Steal
    local plot = A.plots and A.plots:FindFirstChild(animalData.plot)
    local pds = plot and plot:FindFirstChild("AnimalPodiums")
    return pds and pds:FindFirstChild(animalData.slot) or nil
end

local function _yv2AnimalPos(animalData)
    local pod = _yv2PodiumFor(animalData)
    return pod and pod:GetPivot().Position or nil
end

local function _yv2DistToAnimal(animalData)
    local root = _yv2Root()
    local pos = _yv2AnimalPos(animalData)
    return root and pos and (root.Position - pos).Magnitude or math.huge
end

local function _yv2FindPrompt(animalData)
    local A = _G.YoutV2Steal
    if not animalData then return nil end
    local cached = A.promptCache[animalData.uid]
    if cached and cached.Parent then return cached end
    local pod = _yv2PodiumFor(animalData)
    if not pod then return nil end
    for _, p in ipairs(pod:GetDescendants()) do
        if p:IsA("ProximityPrompt") then A.promptCache[animalData.uid] = p return p end
    end
    return nil
end

local function _yv2BuildCallbacks(prompt)
    local A = _G.YoutV2Steal
    if A.internalCache[prompt] then return end
    local data = {holdCallbacks = {}, triggerCallbacks = {}, ready = true}
    pcall(function()
        if getconnections then
            local holds = getconnections(prompt.PromptButtonHoldBegan) or getconnections(prompt.HoldBegan) or {}
            for _, c in ipairs(holds) do
                if type(c.Function) == "function" then table.insert(data.holdCallbacks, c.Function) end
            end
            local triggers = getconnections(prompt.Triggered) or {}
            for _, c in ipairs(triggers) do
                if type(c.Function) == "function" then table.insert(data.triggerCallbacks, c.Function) end
            end
        end
    end)
    A.internalCache[prompt] = data
end

local function _yv2SetBar(p)
    if progressFill then progressFill.Size = UDim2.new(math.clamp(p, 0, 1), 0, 1, 0) end
    if progressPct then progressPct.Text = _floor(math.clamp(p, 0, 1) * 100) .. "%" end
end

local function _yv2ResetBar()
    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
    if progressPct then progressPct.Text = "0%" end
end

local function _yv2Execute(prompt, animalData)
    local A = _G.YoutV2Steal
    if not prompt or not prompt.Parent or not animalData then return false end
    if A.state.active then return false end
    if _tick() - (A.state.lastResultTime or 0) < (A.cooldown or 0.05) then return false end
    _yv2BuildCallbacks(prompt)
    local data = A.internalCache[prompt]
    if not data or not data.ready then return false end
    data.ready = false
    A.state.active = true
    A.state.startTime = _tick()
    A.state.phase = "holding"
    A.state.label = animalData.name or "Animal"
    task.spawn(function()
        local t0 = A.state.startTime
        local stops = {0.70, 0.75, 0.80, 0.85, 0.90}
        local SEMI_STOP = stops[math.random(1, #stops)]
        if #data.holdCallbacks > 0 then
            for _, fn in ipairs(data.holdCallbacks) do task.spawn(function() pcall(fn) end) end
        else
            pcall(function() if prompt.InputHoldBegin then prompt:InputHoldBegin() end end)
        end
        while A.enabled and selectedStealMode == "V2" and YoutStealCFG.AUTO_STEAL_ENABLED and _tick() - t0 < (A.holdMin or 1.3) do
            local rawP = (_tick() - t0) / (A.holdMax or 2.6)
            _yv2SetBar(math.min(rawP, SEMI_STOP))
            task.wait()
        end
        A.state.phase = "waitingRange"
        local alreadyInRange = _yv2DistToAnimal(animalData) <= (tonumber(A.radius) or 10)
        local fired = false
        while A.enabled and selectedStealMode == "V2" and YoutStealCFG.AUTO_STEAL_ENABLED and prompt.Parent do
            local elapsed = _tick() - t0
            if elapsed > (A.holdMax or 2.6) then break end
            local rawP2 = elapsed / (A.holdMax or 2.6)
            _yv2SetBar(math.min(rawP2, SEMI_STOP))
            if _yv2DistToAnimal(animalData) <= (tonumber(A.radius) or 10) then
                if not alreadyInRange then task.wait(A.entryDelay or 0.25) end
                if A.enabled and selectedStealMode == "V2" and YoutStealCFG.AUTO_STEAL_ENABLED then
                    if #data.triggerCallbacks > 0 then
                        for _, fn in ipairs(data.triggerCallbacks) do task.spawn(function() pcall(fn) end) end
                    else
                        pcall(function() if prompt.InputHoldEnd then prompt:InputHoldEnd() end end)
                    end
                    fired = true
                end
                break
            end
            task.wait()
        end
        A.state.lastResult = fired and ("Stole " .. tostring(A.state.label)) or "Missed"
        A.state.active = false
        A.state.phase = "idle"
        A.state.lastResultTime = _tick()
        if fired then _yv2SetBar(1) end
        task.wait(A.cooldown or 0.05)
        data.ready = true
        _yv2ResetBar()
    end)
    return true
end

local function _yv2ScanAllPlots()
    local A = _G.YoutV2Steal
    if not _yv2EnsureSync() then return 0 end
    local newCache = {}
    for _, plot in ipairs(A.plots:GetChildren()) do
        local cache = A.plotSync.caches[plot.Name]
        local animalList = cache and cache.AnimalList
        if typeof(animalList) == "table" then
            for slot, animalData in pairs(animalList) do
                if type(animalData) == "table" then
                    local animalName = animalData.Index
                    local info = A.animalsData and A.animalsData[animalName]
                    if info then
                        table.insert(newCache, {
                            name = info.DisplayName or animalName,
                            plot = plot.Name,
                            slot = tostring(slot),
                            uid = plot.Name .. "_" .. tostring(slot)
                        })
                    end
                end
            end
        end
    end
    A.animals = newCache
    return #newCache
end

local function _yv2PickClosest()
    local A = _G.YoutV2Steal
    local root = _yv2Root()
    if not root then return nil end
    local best, bestDist = nil, math.huge
    for _, data in ipairs(A.animals) do
        if not _yv2IsMyBase(data) then
            local pos = _yv2AnimalPos(data)
            local dist = pos and (root.Position - pos).Magnitude or math.huge
            if dist <= (A.primeRange or 80) and dist < bestDist then
                best, bestDist = data, dist
            end
        end
    end
    return best
end

local function _yv2EnsureScanThread()
    local A = _G.YoutV2Steal
    if A.scanThread then return end
    A.scanThread = task.spawn(function()
        while _G.YoutV2Steal do
            if A.enabled or selectedStealMode == "V2" then pcall(_yv2ScanAllPlots) end
            task.wait(5)
        end
    end)
end

function stopAutoStealV2()
    local A = _G.YoutV2Steal
    A.enabled = false
    if A.conn then A.conn:Disconnect() A.conn = nil end
    A.state.active = false
    A.state.phase = "idle"
    _yv2ResetBar()
end

function startAutoStealV2()
    local A = _G.YoutV2Steal
    A.radius = 10
    A.enabled = true
    pcall(_yv2EnsureSync)
    _yv2EnsureScanThread()
    pcall(_yv2ScanAllPlots)
    if A.conn then A.conn:Disconnect() A.conn = nil end
    A.conn = RunService.Heartbeat:Connect(function()
        if not A.enabled or not YoutStealCFG.AUTO_STEAL_ENABLED or selectedStealMode ~= "V2" or A.state.active then return end
        local target = _yv2PickClosest()
        if not target then
            if _tick() - (A.lastScan or 0) > 1.2 then
                A.lastScan = _tick()
                pcall(_yv2ScanAllPlots)
            end
            return
        end
        local prompt = _yv2FindPrompt(target)
        if prompt then _yv2Execute(prompt, target) end
    end)
end

local function _startAutoStealV1()
    if stealConnection then
        local connected = false
        pcall(function() connected = stealConnection.Connected == true end)
        if connected then
            Steal.StealRadius = YoutStealCFG.STEAL_RANGE
            Steal.AutoStealEnabled = true
            return true
        end
        pcall(function() stealConnection:Disconnect() end)
        stealConnection = nil
    end
    Steal.StealRadius = YoutStealCFG.STEAL_RANGE
    Steal.AutoStealEnabled = true
    stealConnection = RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or isStealing then return end
        if selectedStealMode ~= "V1" then return end
        local p, n = findNearestPrompt()
        if p then executeSteal(p, n) end
    end)
    return true
end

local function _stopAutoStealV1()
    if stealConnection then
        stealConnection:Disconnect()
        stealConnection = nil
    end
    isStealing = false
    Steal.AutoStealEnabled = false
    if progressFill then
        TS:Create(progressFill, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 1, 0) }):Play()
    end
    if progressPct then progressPct.Text = "0%" end
end

function YoutStartAutoSteal()
    _stopAutoStealV1()
    stopAutoStealV2()
    YoutStealCFG.AUTO_STEAL_ENABLED = true
    if selectedStealMode == "V2" then
        startAutoStealV2()
    else
        _startAutoStealV1()
    end
    return true
end

function YoutStopAutoSteal()
    _stopAutoStealV1()
    stopAutoStealV2()
    YoutStealCFG.AUTO_STEAL_ENABLED = false
    if progressFill then
        TS:Create(progressFill, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 1, 0) }):Play()
    end
    if progressPct then progressPct.Text = "0%" end
end

local AntiBat = { Connection = nil }

function stopAntiBat()
    antiBatEnabled = false
    if AntiBat.Connection then
        pcall(function() AntiBat.Connection:Disconnect() end)
        AntiBat.Connection = nil
    end
    if VS and VS.setYoutAntiBatVisual then pcall(VS.setYoutAntiBatVisual, false) end
end

function startAntiBat()
    stopAntiBat()
    antiBatEnabled = true

    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    AntiBat.Connection = RunService.Heartbeat:Connect(function()
        if not antiBatEnabled then return end
        if not root or not root.Parent then
            root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if not root then return end
        end
        local vel  = root.AssemblyLinearVelocity
        local flat = Vector3.new(vel.X, 0, vel.Z)
        root.AssemblyLinearVelocity = Vector3.new(500, vel.Y, 500)
        RunService.RenderStepped:Wait()
        if root and root.Parent then
            local y2 = root.AssemblyLinearVelocity.Y
            root.AssemblyLinearVelocity = Vector3.new(flat.X, y2, flat.Z)
        end
    end)
    if VS and VS.setYoutAntiBatVisual then pcall(VS.setYoutAntiBatVisual, true) end
end

pcall(function()
    LP.CharacterAdded:Connect(function()
        task.wait(0.3)
        if antiBatEnabled then startAntiBat() end
    end)
end)

-- [FIX INSTA RESET VIOLETTE]
do
    if not _G.InstaResetLoaded then
        _G.InstaResetLoaded = true

        local state = _G._YoutInstaResetState
        if type(state) ~= "table" then
            state = {
                busy = false, busyAt = 0,
                token = 0,
                cameraConn = nil, cameraHeld = false, cameraHeldAt = 0,
                speed = 1000000,
                wantAntiDie = nil,
                wantAntiBat = nil,
                wantTpBatDie = nil,
            }
            _G._YoutInstaResetState = state
        end

        local HOLD_TIME   = 1.5
        local FALLBACK    = 1.2
        local WAIT_RESPAWN = 8

        local function suspendGuards()
            if _antiDieEnabled then
                state.wantAntiDie = true
                pcall(function() _antiDieSetEnabled(false) end)
            end
            if AntiDieModule and AntiDieModule.enabled then
                state.wantAntiDie = true
                pcall(function() AntiDieModule.stop() end)
            end
            if antiBatEnabled then
                state.wantAntiBat = true
                pcall(stopAntiBat)
            end
            if _G._AdaptTpBatAntiDie and _G._VynxTPBatOn then
                state.wantTpBatDie = true
                pcall(_G._AdaptTpBatAntiDie.stop)
            end
        end

        local function restoreGuards()
            if state.wantAntiDie then
                state.wantAntiDie = nil
                pcall(function()
                    antiDieEnabled = true
                    if AntiDieModule then AntiDieModule.start() end
                    if _antiDieSetEnabled then _antiDieSetEnabled(true) end
                end)
            end
            if state.wantAntiBat then
                state.wantAntiBat = nil
                pcall(function() if antiBatEnabled then startAntiBat() end end)
            end
            if state.wantTpBatDie and _G._AdaptTpBatAntiDie and _G._VynxTPBatOn then
                state.wantTpBatDie = nil
                pcall(_G._AdaptTpBatAntiDie.start)
            end
        end

        local function holdCamera(oldChar)
            local cam = workspace.CurrentCamera
            if not cam then return end
            if state.cameraHeld and (os.clock() - (state.cameraHeldAt or 0)) < 5 then return end
            state.cameraHeld = true
            state.cameraHeldAt = os.clock()
            local heldCFrame, heldFocus = cam.CFrame, cam.Focus

            pcall(function()
                cam.CameraType = Enum.CameraType.Scriptable
                cam.CFrame = heldCFrame
                cam.Focus = heldFocus
            end)

            state.cameraConn = RunService.RenderStepped:Connect(function()
                if workspace.CurrentCamera ~= cam then return end
                cam.CameraType = Enum.CameraType.Scriptable
                cam.CFrame = heldCFrame
                cam.Focus = heldFocus
            end)

            task.spawn(function()
                local elapsed = 0
                while LP.Character == oldChar and elapsed < 3 do
                    elapsed = elapsed + task.wait()
                end
                if state.cameraConn then
                    pcall(function() state.cameraConn:Disconnect() end)
                    state.cameraConn = nil
                end
                state.cameraHeld = false
                local newCam = workspace.CurrentCamera or cam
                if newCam then
                    pcall(function()
                        newCam.CameraType = Enum.CameraType.Custom
                        local newChar = LP.Character
                        local hum = newChar and newChar:FindFirstChildOfClass("Humanoid")
                        if hum then newCam.CameraSubject = hum end
                    end)
                end
            end)
        end

        local function flingUp(character)
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not (root and root:IsA("BasePart")) then return false end
            local hum = character:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function()
                    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                    hum.BreakJointsOnDeath = true
                    hum.PlatformStand = true
                    hum:ChangeState(Enum.HumanoidStateType.Freefall)
                end)
            end
            local vel = Vector3.new(0, math.clamp(state.speed, 1000, 10000000), 0)
            local function pulse()
                if not root.Parent then return false end
                return pcall(function()
                    root.AssemblyAngularVelocity = Vector3.zero
                    root.AssemblyLinearVelocity = vel
                end)
            end
            if not pulse() then return false end
            task.spawn(function()
                local elapsed = 0
                while elapsed < HOLD_TIME do
                    elapsed = elapsed + RunService.Heartbeat:Wait()
                    if not root.Parent then return end
                    if LP.Character ~= character then return end
                    pulse()
                end
            end)
            return true
        end

        local function hardKill(character)
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            pcall(function()
                hum.PlatformStand = false
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                hum.BreakJointsOnDeath = true
                if hum.MaxHealth == math.huge or hum.MaxHealth <= 0 then hum.MaxHealth = 100 end
                hum.Health = 0
            end)
            pcall(function() character:BreakJoints() end)
        end

        local function doReset()
            local character = LP.Character
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not (character and hum and root and root:IsA("BasePart")) then
                return
            end
            if state.busy and (os.clock() - (state.busyAt or 0)) < 5 then return end

            state.busy = true
            state.busyAt = os.clock()
            state.token = (state.token or 0) + 1
            local myToken = state.token

            suspendGuards()

            task.spawn(function()
                holdCamera(character)

                if not flingUp(character) then
                    hardKill(character)
                end

                local elapsed = 0
                while LP.Character == character and elapsed < FALLBACK do
                    elapsed = elapsed + task.wait()
                end
                if LP.Character == character then
                    local hum2 = character:FindFirstChildOfClass("Humanoid")
                    if hum2 and hum2.Health > 0 then
                        hardKill(character)
                    end
                end

                local waited = 0
                while LP.Character == character and waited < WAIT_RESPAWN do
                    waited = waited + task.wait()
                end

                if LP.Character == character then
                    pcall(function() LP:LoadCharacter() end)
                    pcall(function() character:BreakJoints() end)
                    local w2 = 0
                    while LP.Character == character and w2 < 4 do w2 = w2 + task.wait() end
                end
                do
                    local newChar = LP.Character
                    if newChar and newChar ~= character then
                        pcall(function() newChar:WaitForChild("Humanoid", 6); newChar:WaitForChild("HumanoidRootPart", 6) end)
                        task.wait(0.5)
                        pcall(function() if currentOutfitIndex and currentOutfitIndex > 1 and applyOutfitByIndex then applyOutfitByIndex(currentOutfitIndex) end end)
                        pcall(function()
                            local nh = newChar:FindFirstChildOfClass("Humanoid")
                            if nh and nh.Health <= 0 then nh.Health = nh.MaxHealth end
                            local cam = workspace.CurrentCamera
                            if cam and nh then cam.CameraType = Enum.CameraType.Custom; cam.CameraSubject = nh end
                        end)
                    end
                end

                if state.token ~= myToken then return end
                state.busy = false
                restoreGuards()
            end)
        end

        RunService.Heartbeat:Connect(function()
            if not state.wantAntiDie then return end
            if state.busy and (os.clock() - (state.busyAt or 0)) < 10 then
                if _antiDieEnabled then pcall(function() _antiDieSetEnabled(false) end) end
                if AntiDieModule and AntiDieModule.enabled then pcall(function() AntiDieModule.stop() end) end
                return
            end
            if (os.clock() - (state.busyAt or 0)) >= 10 then
                state.busy = false
                restoreGuards()
            end
        end)

        LP.CharacterAdded:Connect(function()
            state.cameraHeld = false
            if state.cameraConn then
                pcall(function() state.cameraConn:Disconnect() end)
                state.cameraConn = nil
            end
        end)

        local _lastRequest = 0
        _G.InstaReset = {
            Trigger = function()
                local now = os.clock()
                if now - _lastRequest < 0.15 then return end
                _lastRequest = now
                doReset()
            end,
        }
        _G.VynxDoInstaReset = _G.InstaReset.Trigger
    end
end

F.doInstaReset = function()
    if _G.InstaReset and type(_G.InstaReset.Trigger) == "function" then
        return _G.InstaReset.Trigger()
    end
    if type(_G.VynxDoInstaReset) == "function" then
        return _G.VynxDoInstaReset()
    end
    if cursedInstaReset then return cursedInstaReset() end
end

-- ---------- exports used by the hub GUI ----------
function YoutGetStealMode() return selectedStealMode end
function YoutSetStealMode(m)
    if m ~= "V1" and m ~= "V2" then m = "V1" end
    selectedStealMode = m
    if m == "V2" then
        YoutStealCFG.STEAL_RANGE = 60
        Steal.StealRadius = 60
    end
end
function YoutSetStealRadius(v)
    v = tonumber(v)
    if not v or v <= 0 then return end
    YoutStealCFG.STEAL_RANGE = v
    Steal.StealRadius = v
end
function YoutSetStealDuration(v)
    v = tonumber(v)
    if not v or v < 0.1 then return end
    Steal.StealDuration = v
end
function YoutIsAntiBatOn() return antiBatEnabled == true end
YoutOUTFITS = OUTFITS
function YoutGetOutfitCount() return #OUTFITS end
function YoutGetOutfitIndex() return currentOutfitIndex end
function YoutSetOutfitIndex(i)
    if type(i) ~= "number" then return end
    if i < 1 then i = #OUTFITS elseif i > #OUTFITS then i = 1 end
    currentOutfitIndex = i
    pcall(applyOutfitByIndex, i)
end
function YoutGetOutfitLabel(i)
    local cfg = OUTFITS[i or currentOutfitIndex]
    return cfg and cfg.label or "OFF"
end
function YoutBindOutfitLabel(lbl) outfitSelectorLabel = lbl end
end
-- route the hub's Auto Steal toggle at the ported V1/V2 engine
startAutoSteal = function()
    autoStealEnabled = true
    if Steal then Steal.AutoStealEnabled = true end
    YoutStartAutoSteal()
end
stopAutoSteal = function()
    autoStealEnabled = false
    if Steal then Steal.AutoStealEnabled = false end
    YoutStopAutoSteal()
end
AceAutoStealSync = function() if autoStealEnabled then startAutoSteal() else stopAutoSteal() end end
-- ================= END YOUT MERGE =================

local function resolveBgId(key)
    if not key or key == "" or key == "None" then return "" end
    if BG_RESOLVED[key] and BG_RESOLVED[key] ~= "" then return BG_RESOLVED[key] end
    if type(key) == "string" then
        if key:find("rbxasset", 1, true) or key:find("rbxthumb", 1, true) then
            return key
        end
        if key:find("http", 1, true) then
            local gca = getcustomasset or getsynasset or nil
            local wf = writefile or (syn and syn.writefile) or nil
            local rf = isfile or (syn and syn.isfile) or nil
            local hg = (game and game.HttpGet and function(u) return game:HttpGet(u) end) or httpget or nil
            if gca and wf then
                local hash = key:match("([^/]+)$") or "bg_custom.png"
                local fileName = "PrimeVS_" .. hash
                local exists = false
                if rf then pcall(function() exists = rf(fileName) end) end
                if not exists and hg then
                    pcall(function()
                        local data = hg(key)
                        if data and #data > 0 then
                            wf(fileName, data)
                            exists = true
                        end
                    end)
                end
                local ok, asset = pcall(gca, fileName)
                if ok and asset then
                    BG_RESOLVED[key] = asset
                    return asset
                end
            end
            return key
        end
    end
    return BG_RESOLVED[key] or ""
end local currentThemeName = "BLUE"; S.currentThemeName = currentThemeName; S.themeColor = Color3.fromRGB(58, 128, 245); local bgVeil local themeAccentStrokes = {}; local themeAccentFrames = {} local function applyThemeColor(col, name) if name then currentThemeName = name; S.currentThemeName = name end S.themeColor = col pcall(function() if S.graffitiRecolor then S.graffitiRecolor(col) end end) pcall(function() if K7 and K7.updateHeadIndicatorTheme then K7.updateHeadIndicatorTheme() end end) COLORS.stroke = col COLORS.accent = col; COLORS.on = col; COLORS.accentStrong = col; COLORS.strokeSoft = Color3.new(col.R * 0.45 + 0.12, col.G * 0.45 + 0.12, col.B * 0.45 + 0.12) for _, s in ipairs(themeAccentStrokes) do
if s and s.Parent then pcall(function() s.Color = col end) end end if S._mainTryhardBorder and S._mainTryhardBorder.Parent then pcall(function() S._mainTryhardBorder.Color = col end) end if main then for _, d in ipairs(main:GetDescendants()) do if d:IsA("UIStroke") then if d:GetAttribute("ThemeAccent") or d:GetAttribute("ThemeStroke") then d.Color = col end elseif d:IsA("TextLabel") then if d.Name == "ActiveCheck" then d.TextColor3 = col end elseif d:IsA("TextButton") then local isHubBtn = d:GetAttribute("ThemeButton") or d.Name == "KeybindButton" or d.Name:find("Btn") or d.Name:find("Button") or d.Name == "PickerPrev" or d.Name == "PickerNext" or d.Name == "PickerValue"
if isHubBtn and d.BackgroundTransparency < 1 then d.BackgroundColor3 = col; d.BackgroundTransparency = math.max(d.BackgroundTransparency, 0.5); local st = d:FindFirstChildOfClass("UIStroke") if st then st.Color = col end end elseif d:IsA("TextBox") then if d.BackgroundTransparency < 1 then local st = d:FindFirstChildOfClass("UIStroke") if st then st.Color = col end end elseif d:IsA("Frame") then if d:GetAttribute("ThemePillOn") then d.BackgroundColor3 = col; d.BackgroundTransparency = 0.22 elseif d:GetAttribute("OptionActive") then d.BackgroundColor3 = COLORS.row:Lerp(col, 0.48); d.BackgroundTransparency = 0.04; local st = d:FindFirstChildOfClass("UIStroke"); if st then st.Color = col end elseif d.Name == "ActiveMarker" then d.BackgroundColor3 = col end end end end pcall(function() if _G._VersincApplyMobileTheme then _G._VersincApplyMobileTheme(col) end
end) pcall(function() if PlayerESP and PlayerESP.playerData then for _, d in pairs(PlayerESP.playerData) do if d.highlight then d.highlight.FillColor = col; d.highlight.OutlineColor = col end if d.billboard then local lbl = d.billboard:FindFirstChildWhichIsA("TextLabel") if lbl then lbl.TextColor3 = col end end end end if TracerESP and TracerESP.drawings then for _, d in pairs(TracerESP.drawings) do if d.line then d.line.BackgroundColor3 = col end end end local legacy = workspace:FindFirstChild("VersincTracers") if legacy then for _, ch in ipairs(legacy:GetDescendants()) do
if ch:IsA("Beam") then ch.Color = ColorSequence.new(col) end end end end) if progressFill and progressFill.Parent then progressFill.BackgroundColor3 = col end if S.refreshAimbotMode then S.refreshAimbotMode() end end _G._VersincApplyTheme = function(themeName) for _, preset in ipairs(THEME_PRESETS) do if preset.name == themeName then applyThemeColor(preset.color, preset.name) return end end end local function corner(parent, radius) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, radius or 8); c.Parent = parent return c end local function stroke(parent, color, thickness, transparency)
local s = Instance.new("UIStroke"); s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Color = color or COLORS.stroke; s.Thickness = thickness or 1; s.Transparency = transparency or 0.55; s.Parent = parent if color == nil or color == COLORS.stroke or color == COLORS.accent then s:SetAttribute("ThemeAccent", true); table.insert(themeAccentStrokes, s) end return s end for _,name in ipairs({"PrimeVSHub","CursedHub"}) do local old = game:GetService("CoreGui"):FindFirstChild(name) if old then old:Destroy() end local pg = LP:FindFirstChild("PlayerGui")
if pg then local o = pg:FindFirstChild(name); if o then o:Destroy() end end end local gui = Instance.new("ScreenGui"); gui.Name = "PrimeVSHub"; gui.ResetOnSpawn = false; gui.DisplayOrder = 10; gui.IgnoreGuiInset = true; gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling pcall(function() if type(syn) == "table" and type(syn.protect_gui) == "function" then syn.protect_gui(gui) elseif type(protect_gui) == "function" then protect_gui(gui) elseif type(protectgui) == "function" then protectgui(gui) end end) local parented = false pcall(function() if type(gethui) == "function" then
gui.Parent = gethui(); parented = gui.Parent ~= nil end end) if not parented then pcall(function() local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 8) if pg then gui.Parent = pg; parented = gui.Parent ~= nil end end) end if not parented then pcall(function() gui.Parent = game:GetService("CoreGui") parented = gui.Parent ~= nil end) end if not parented then warn("[mystery.vs] Failed to parent ScreenGui") end
local FULL_SIZE = UDim2.new(0, 430, 0, 536); local main = Instance.new("Frame"); main.Name = "Main"; main.AnchorPoint = Vector2.new(0, 0); main.Size = FULL_SIZE; main.Position = UDim2.new(0, 20, 0, 20) do local isMob = false pcall(function() isMob = UIS.TouchEnabled and not UIS.KeyboardEnabled end) local cam = workspace.CurrentCamera local vp = cam and cam.ViewportSize or Vector2.new(1280, 720) if vp.X < 700 or vp.Y < 500 then isMob = true end if isMob then
main.AnchorPoint = Vector2.new(0.5, 0.5); main.Position = UDim2.new(0.5, 0, 0.5, 0); local sc = Instance.new("UIScale"); sc.Name = "MobileHubScale"; sc.Scale = math.clamp(math.min(vp.X / 480, vp.Y / 620), 0.72, 0.92); sc.Parent = main end end main.BackgroundColor3 = Color3.fromRGB(255, 255, 255); main.BackgroundTransparency = 0.04; do local mg = Instance.new("UIGradient"); mg.Rotation = 120; mg.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 14, 16)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(6, 6, 8)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))}); mg.Parent = main end main.BorderSizePixel = 0; main.Active = true; main.ClipsDescendants = true; main.Parent = gui; corner(main, 16); local mainBorder = stroke(main, COLORS.stroke, 2.2, 0.15); mainBorder.Name = "TryhardBorder"; mainBorder:SetAttribute("ThemeAccent", true)
mainBorder:SetAttribute("TryhardBorder", true); S._mainTryhardBorder = mainBorder task.spawn(function() local t0 = tick() while main and main.Parent and mainBorder and mainBorder.Parent do local t = tick() - t0; local pulse = 0.5 + 0.5 * math.sin(t * 3.2); local pulse2 = 0.5 + 0.5 * math.sin(t * 5.1 + 1.2); local col = S.themeColor or COLORS.stroke; local boost = 0.12 * pulse2 pcall(function() mainBorder.Color = Color3.new( math.clamp(col.R + boost, 0, 1), math.clamp(col.G + boost, 0, 1), math.clamp(col.B + boost, 0, 1) ) mainBorder.Thickness = 1.6 + pulse * 1.8
mainBorder.Transparency = 0.08 + (1 - pulse) * 0.35 end) task.wait(0.03) end end) bgVeil = Instance.new("Frame"); bgVeil.Name = "BackgroundVeil"; bgVeil.Size = UDim2.new(1, 0, 1, 0); bgVeil.BackgroundColor3 = Color3.fromRGB(14, 16, 21); bgVeil.BackgroundTransparency = 1; bgVeil.BorderSizePixel = 0; bgVeil.ZIndex = 1; bgVeil.Parent = main; corner(bgVeil, 16); local guiScale = 1.0; local uiScaleObj = Instance.new("UIScale"); uiScaleObj.Scale = guiScale; uiScaleObj.Parent = main
local function applyProgressBarScale(n) S.progressBarScale = math.clamp(math.floor((tonumber(n) or 100) + 0.5), 50, 200); local pb = _G.__VersincProgressBarScaleObj if pb then pb.Scale = (S.progressBarScale / 100) end if _G.__VersincProgressBarSizeLbl then _G.__VersincProgressBarSizeLbl.Text = tostring(S.progressBarScale) .. "%" end end _G._VersincApplyProgressBarScale = applyProgressBarScale local function applyGuiScale(v) v = math.clamp(tonumber(v) or 1, 0.6, 1.6); guiScale = math.floor(v * 100 + 0.5) / 100; uiScaleObj.Scale = guiScale; S.uiScaleValue = math.floor(guiScale * 100 + 0.5)
pcall(function() if _G._VersincApplyProgressBarScale then _G._VersincApplyProgressBarScale(S.progressBarScale or 100) end end) if UI.guiScaleLbl then UI.guiScaleLbl.Text = string.format("%.0f%%", guiScale * 100) end pcall(F.saveConfig) return guiScale end _G._VersincApplyGuiScale = applyGuiScale _G._VersincGetGuiScale = function() return guiScale end local function _packPos(p) return { xs = p.X.Scale, xo = p.X.Offset, ys = p.Y.Scale, yo = p.Y.Offset } end local function _unpackPos(t) if type(t) ~= "table" then return nil end
return UDim2.new(tonumber(t.xs) or 0, tonumber(t.xo) or 0, tonumber(t.ys) or 0, tonumber(t.yo) or 0) end _G._VersincSetHubPos = function(hub, mini) local a = _unpackPos(hub) if a and main then main.Position = a end local b = _unpackPos(mini) if b and _G.__VersincMiniBtn then _G.__VersincMiniBtn.Position = b end end do local dn, ds, sp, di = false main.InputBegan:Connect(function(i) if S.guiLocked == true then return end if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dn = true; ds = i.Position; sp = main.Position
i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then if dn then dn = false; S.hubPos = _packPos(main.Position) pcall(function() F.saveConfig(true) end) end end end) end end) main.InputChanged:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end end) UIS.InputChanged:Connect(function(i) if i == di and dn then if S.guiLocked == true then dn = false; return end main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + (i.Position.X - ds.X), sp.Y.Scale, sp.Y.Offset + (i.Position.Y - ds.Y))
end end) end local miniBtn = Instance.new("TextButton"); miniBtn.Name = "PRIMEMini"; miniBtn.AutoButtonColor = false; miniBtn.Size = UDim2.new(0, 128, 0, 32); miniBtn.Position = UDim2.new(0, 20, 0, 70); miniBtn.BackgroundColor3 = Color3.fromRGB(6, 6, 8); do local mg2 = Instance.new("UIGradient"); mg2.Rotation = 120; mg2.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}); mg2.Parent = miniBtn end miniBtn.BackgroundTransparency = 0; miniBtn.BorderSizePixel = 0; miniBtn.Text = ""; miniBtn.Font = Enum.Font.GothamBold; miniBtn.TextSize = 11;
pcall(function()
  local ml = Instance.new("TextLabel"); ml.Name = "MiniTag"; ml.BackgroundTransparency = 1; ml.Size = UDim2.new(1, 0, 1, 0); ml.Text = "mystery.vs"
  ml.TextColor3 = S.themeColor or Color3.fromRGB(58, 128, 245); ml.Font = Enum.Font.GothamBlack; pcall(function() ml.Font = Enum.Font.PermanentMarker end)
  ml.TextSize = 17; ml.Rotation = -2; ml.ZIndex = 21; ml.Parent = miniBtn
  local mst = Instance.new("UIStroke"); mst.Color = Color3.fromRGB(255, 255, 255); mst.Thickness = 1; mst.Transparency = 0.3; mst.Parent = ml
  if S.addGfx then S.addGfx(ml, "TextColor3") end
end) miniBtn.Visible = false; miniBtn.ZIndex = 20; miniBtn.Parent = gui; corner(miniBtn, 8); stroke(miniBtn, COLORS.stroke, 1, 0)
miniBtn.MouseEnter:Connect(function() TS:Create(miniBtn, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(30, 30, 34) }):Play() end) miniBtn.MouseLeave:Connect(function() TS:Create(miniBtn, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(6, 6, 8) }):Play() end) _G.__VersincMiniBtn = miniBtn if type(S.miniPos) == "table" then pcall(function() miniBtn.Position = _unpackPos(S.miniPos) or miniBtn.Position end) end do local dn, ds, sp = false miniBtn.InputBegan:Connect(function(i) if S.guiLocked == true then return end
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dn = true; ds = i.Position; sp = miniBtn.Position i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End and dn then dn = false; S.miniPos = _packPos(miniBtn.Position) pcall(function() F.saveConfig(true) end) end end) end end) UIS.InputChanged:Connect(function(i) if dn and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then if S.guiLocked == true then dn = false; return end
miniBtn.Position = UDim2.new(sp.X.Scale, sp.X.Offset + (i.Position.X - ds.X), sp.Y.Scale, sp.Y.Offset + (i.Position.Y - ds.Y)) end end) end local mainUIScale = main:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", main) local function _targetScale() local v = (_G._VersincGetGuiScale and _G._VersincGetGuiScale()) or ((tonumber(S.uiScaleValue) or 100) / 100) return math.clamp(tonumber(v) or 1, 0.5, 1.5) end local menuBase, menuBusy, menuAnim = main.Position, false, 0

F.buildGraffiti = function(main)
  local R = Random.new(1337)
  local BLUEC = Color3.fromRGB(58, 128, 245)
  local WHITEC = Color3.fromRGB(255, 255, 255)
  local gfont = Enum.Font.GothamBlack
  pcall(function() gfont = Enum.Font.PermanentMarker end)
  local gfx = {}
  S._gfxObjs = gfx
  function S.addGfx(o, prop) if o then gfx[#gfx + 1] = {o = o, p = prop} end end
  local function mk(class, parent, props)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
  end
  local function round(o, r) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r); c.Parent = o; return c end
  local function circ(o) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(1, 0); c.Parent = o; return c end
  local function tw(o, t, props, style, dir)
    local ok, tween = pcall(function() return TS:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props) end)
    if ok and tween then tween:Play() end
    return tween
  end

  -- respingos de tinta + tags gigantes apagadas no fundo do menu
  local bgLayer = mk("Frame", main, {Name = "GraffitiBG", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 2})
  round(bgLayer, 16)
  local splats = {}
  for i = 1, 14 do
    local sz = R:NextInteger(36, 120)
    local f = mk("Frame", bgLayer, {Size = UDim2.new(0, sz, 0, sz), Position = UDim2.new(R:NextNumber(), -sz / 2, R:NextNumber(), -sz / 2), BackgroundColor3 = BLUEC, BackgroundTransparency = 0.94, BorderSizePixel = 0, ZIndex = 2})
    circ(f)
    S.addGfx(f, "BackgroundColor3")
    splats[#splats + 1] = {f = f, tr = R:NextNumber(0.9, 0.965)}
  end
  local function bigTag(txt, xs, ys, rot, size)
    local l = mk("TextLabel", bgLayer, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(xs, 0, ys, 0), Size = UDim2.new(0, 330, 0, 90), BackgroundTransparency = 1, Text = txt, Font = gfont, TextSize = size, TextColor3 = BLUEC, TextTransparency = 0.9, Rotation = rot, ZIndex = 2})
    S.addGfx(l, "TextColor3")
    return l
  end
  bigTag("mystery.vs", 0.40, 0.27, -12, 60)
  bigTag("mystery.vs", 0.36, 0.56, 8, 54)

  -- parede de tijolo com o grafite (faixa embaixo do menu)
  local wall = mk("Frame", main, {Name = "GraffitiWall", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -12), Size = UDim2.new(1, -24, 0, 62), BackgroundColor3 = Color3.fromRGB(10, 14, 34), BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6})
  round(wall, 12)
  do
    local g = Instance.new("UIGradient"); g.Rotation = 90
    g.Color = ColorSequence.new(Color3.fromRGB(20, 30, 70), Color3.fromRGB(7, 10, 26)); g.Parent = wall
  end
  local wallStroke = Instance.new("UIStroke"); wallStroke.Color = BLUEC; wallStroke.Thickness = 1.2; wallStroke.Transparency = 0.5; wallStroke.Parent = wall
  for row = 0, 3 do
    mk("Frame", wall, {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, row * 16), BackgroundColor3 = WHITEC, BackgroundTransparency = 0.94, BorderSizePixel = 0, ZIndex = 4})
    for c = 0, 8 do
      mk("Frame", wall, {Size = UDim2.new(0, 1, 0, 16), Position = UDim2.new(0, c * 52 + (row % 2) * 26, 0, row * 16), BackgroundColor3 = WHITEC, BackgroundTransparency = 0.95, BorderSizePixel = 0, ZIndex = 4})
    end
  end

  local glow = mk("Frame", wall, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.4, 0, 0.45, 0), Size = UDim2.new(0, 280, 0, 90), BackgroundColor3 = BLUEC, BackgroundTransparency = 0.86, BorderSizePixel = 0, ZIndex = 5})
  circ(glow)

  -- a tag "mystery.vs" inteira em azul
  local TAGW = 290
  local tagClip = mk("Frame", wall, {Name = "TagClip", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.42, 0), Size = UDim2.new(0, TAGW, 0, 60), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 6})
  local tagShadow = mk("TextLabel", tagClip, {Position = UDim2.new(0, 3, 0, 3), Size = UDim2.new(0, TAGW, 1, 0), BackgroundTransparency = 1, Text = "mystery.vs", Font = gfont, TextSize = 44, TextColor3 = Color3.fromRGB(0, 0, 0), TextTransparency = 0.5, Rotation = -3, ZIndex = 6})
  local tagMain = mk("TextLabel", tagClip, {Position = UDim2.new(0, 0, 0, 0), Size = UDim2.new(0, TAGW, 1, 0), BackgroundTransparency = 1, Text = "mystery.vs", Font = gfont, TextSize = 44, TextColor3 = BLUEC, Rotation = -3, ZIndex = 7})
  local tagStroke = Instance.new("UIStroke"); tagStroke.Color = WHITEC; tagStroke.Thickness = 1.6; tagStroke.Transparency = 0.25; tagStroke.Parent = tagMain

  local vsLbl = mk("TextLabel", wall, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -52, 0.38, 0), Size = UDim2.new(0, 80, 0, 36), BackgroundTransparency = 1, Text = "duels", Font = gfont, TextSize = 24, TextColor3 = WHITEC, Rotation = 7, ZIndex = 7})
  local vsStroke = Instance.new("UIStroke"); vsStroke.Color = BLUEC; vsStroke.Thickness = 1.6; vsStroke.Transparency = 0.2; vsStroke.Parent = vsLbl

  local swoosh = mk("Frame", wall, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 18, 0.93, 0), Size = UDim2.new(0, 0, 0, 3), Rotation = -1, BackgroundColor3 = BLUEC, BorderSizePixel = 0, ZIndex = 7})
  round(swoosh, 2)
  do
    local sgr = Instance.new("UIGradient")
    sgr.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.1), NumberSequenceKeypoint.new(0.85, 0.1), NumberSequenceKeypoint.new(1, 1)})
    sgr.Parent = swoosh
  end

  -- escorrimento da tinta
  local drips = {}
  for i = 0, 7 do
    local x = 30 + i * 28 + R:NextInteger(-6, 6)
    local d = mk("Frame", wall, {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0, x, 0, R:NextInteger(40, 46)), Size = UDim2.new(0, 3, 0, 0), BackgroundColor3 = BLUEC, BorderSizePixel = 0, ZIndex = 6})
    round(d, 2)
    local b = mk("Frame", d, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.new(0, 6, 0, 6), BackgroundColor3 = BLUEC, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6})
    circ(b)
    drips[#drips + 1] = {f = d, b = b, len = R:NextInteger(7, 16)}
  end

  -- pontinhos de spray
  local dots = {}
  for i = 1, 26 do
    local sz = R:NextInteger(2, 7)
    local white = (i % 3 == 0)
    local f = mk("Frame", wall, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(R:NextNumber(0.02, 0.98), 0, R:NextNumber(0.05, 0.95), 0), Size = UDim2.new(0, sz, 0, sz), BackgroundColor3 = white and WHITEC or BLUEC, BackgroundTransparency = R:NextNumber(0.25, 0.7), BorderSizePixel = 0, ZIndex = 6})
    circ(f)
    dots[#dots + 1] = {f = f, sz = sz, tr = f.BackgroundTransparency, white = white}
  end

  local nozzle = mk("Frame", wall, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 14, 0.42, 0), Size = UDim2.new(0, 16, 0, 16), BackgroundColor3 = WHITEC, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 9})
  circ(nozzle)

  local playId = 0
  function S.playGraffiti()
    playId = playId + 1
    local id = playId
    local col = S.themeColor or BLUEC
    local light = col:Lerp(WHITEC, 0.25)
    -- estado inicial
    tagMain.TextColor3 = light
    tagShadow.TextTransparency = 1
    tagClip.Size = UDim2.new(0, 0, 0, 60)
    vsLbl.TextTransparency = 1
    vsStroke.Transparency = 1
    vsStroke.Color = col
    swoosh.BackgroundColor3 = col
    swoosh.Size = UDim2.new(0, 0, 0, 3)
    glow.BackgroundColor3 = col
    glow.BackgroundTransparency = 1
    wallStroke.Color = col
    nozzle.BackgroundTransparency = 0.2
    nozzle.Position = UDim2.new(0, 14, 0.42, 0)
    for _, d in ipairs(drips) do
      d.f.BackgroundColor3 = col; d.b.BackgroundColor3 = col
      d.f.Size = UDim2.new(0, 3, 0, 0); d.b.BackgroundTransparency = 1
    end
    for _, d in ipairs(dots) do
      d.f.Size = UDim2.new(0, 0, 0, 0); d.f.BackgroundTransparency = 1
      if not d.white then d.f.BackgroundColor3 = col end
    end
    for _, sp in ipairs(splats) do sp.f.BackgroundColor3 = col; sp.f.BackgroundTransparency = 1 end
    -- titulo do topo "mystery.vs" (azul) pintando junto
    local tl = S._titleLbl
    if tl and tl.Parent then
      tl.TextColor3 = col
      tl.TextTransparency = 1
      tw(tl, 0.55, {TextTransparency = 0})
      local tsh = S._titleShadow
      if tsh and tsh.Parent then tsh.TextTransparency = 1; tw(tsh, 0.55, {TextTransparency = 0.55}) end
      local tsw = S._titleSwoosh
      if tsw and tsw.Parent then tsw.BackgroundColor3 = col; tsw.Size = UDim2.new(0, 0, 0, 3); tw(tsw, 0.7, {Size = UDim2.new(0, 160, 0, 3)}) end
      for i, d in ipairs(S._titleDrips or {}) do
        if d.Parent then
          d.BackgroundColor3 = col
          d.Size = UDim2.new(0, 2, 0, 0)
          task.delay(0.4 + i * 0.1, function()
            if id == playId and d.Parent then tw(d, 0.7, {Size = UDim2.new(0, 2, 0, 5 + i * 2)}) end
          end)
        end
      end
    end
    -- animacao: o spray pinta da esquerda pra direita
    for _, sp in ipairs(splats) do tw(sp.f, 0.8, {BackgroundTransparency = sp.tr}) end
    tw(glow, 0.8, {BackgroundTransparency = 0.86})
    tw(tagClip, 0.7, {Size = UDim2.new(0, TAGW, 0, 60)}, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
    tw(nozzle, 0.7, {Position = UDim2.new(0, 14 + TAGW, 0.42, 0)}, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
    tw(tagShadow, 0.7, {TextTransparency = 0.5})
    task.delay(0.72, function() if id == playId then tw(nozzle, 0.25, {BackgroundTransparency = 1}) end end)
    for i, d in ipairs(dots) do
      task.delay(0.05 + (i / #dots) * 0.6, function()
        if id ~= playId then return end
        tw(d.f, 0.3, {Size = UDim2.new(0, d.sz, 0, d.sz), BackgroundTransparency = d.tr}, Enum.EasingStyle.Back)
      end)
    end
    for i, d in ipairs(drips) do
      task.delay(0.5 + i * 0.07, function()
        if id ~= playId then return end
        tw(d.f, 0.9, {Size = UDim2.new(0, 3, 0, d.len)}, Enum.EasingStyle.Quad)
        tw(d.b, 0.4, {BackgroundTransparency = 0})
      end)
    end
    task.delay(0.55, function()
      if id ~= playId then return end
      tw(vsLbl, 0.35, {TextTransparency = 0})
      tw(vsStroke, 0.35, {Transparency = 0.2})
      tw(swoosh, 0.7, {Size = UDim2.new(0, 330, 0, 3)})
    end)
    tw(wallStroke, 0.2, {Transparency = 0.1})
    task.delay(0.25, function() if id == playId then tw(wallStroke, 0.8, {Transparency = 0.5}) end end)
  end

  -- recolor quando troca o tema
  function S.graffitiRecolor(col)
    for _, e in ipairs(gfx) do
      if e.o and e.o.Parent then pcall(function() e.o[e.p] = col end) end
    end
    pcall(function()
      tagMain.TextColor3 = col:Lerp(WHITEC, 0.25)
      vsStroke.Color = col
      swoosh.BackgroundColor3 = col
      glow.BackgroundColor3 = col
      wallStroke.Color = col
      for _, d in ipairs(drips) do d.f.BackgroundColor3 = col; d.b.BackgroundColor3 = col end
      for _, d in ipairs(dots) do if not d.white then d.f.BackgroundColor3 = col end end
      for _, sp in ipairs(splats) do sp.f.BackgroundColor3 = col end
    end)
  end
  -- ===== DECORACAO DE GRAFITE REUTILIZAVEL (barra do steal, botao mini, etc) =====
  function S.sprayDecor(parent, o)
    o = o or {}
    if not parent then return nil end
    local z = o.z or 1
    local col = S.themeColor or BLUEC
    local RR = Random.new(o.seed or 77)
    local fr = mk("Frame", parent, {Name = "SprayDecor", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = z})
    round(fr, o.r or 10)
    for i = 1, (o.n or 6) do
      local sz = RR:NextInteger(18, 64)
      local f = mk("Frame", fr, {Size = UDim2.new(0, sz, 0, sz), Position = UDim2.new(RR:NextNumber(), -sz / 2, RR:NextNumber(), -sz / 2), BackgroundColor3 = col, BackgroundTransparency = RR:NextNumber(0.86, 0.95), BorderSizePixel = 0, ZIndex = z})
      circ(f); S.addGfx(f, "BackgroundColor3")
    end
    local t = mk("TextLabel", fr, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.new(0, 160, 0, 44), BackgroundTransparency = 1, Text = o.tag or "mystery.vs", Font = gfont, TextSize = o.tagSize or 28, TextColor3 = col, TextTransparency = 0.8, Rotation = -6, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = z})
    S.addGfx(t, "TextColor3")
    local sw = mk("Frame", fr, {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -1), Size = UDim2.new(1, -20, 0, 2), BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = z + 1})
    do
      local g = Instance.new("UIGradient")
      g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.1), NumberSequenceKeypoint.new(0.85, 0.1), NumberSequenceKeypoint.new(1, 1)})
      g.Parent = sw
    end
    S.addGfx(sw, "BackgroundColor3")
    for i = 1, (o.drips or 4) do
      local len = RR:NextInteger(5, 12)
      local d = mk("Frame", fr, {Position = UDim2.new(RR:NextNumber(0.08, 0.92), 0, 0, 0), Size = UDim2.new(0, 2, 0, len), BackgroundColor3 = col, BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = z + 1})
      round(d, 1); S.addGfx(d, "BackgroundColor3")
      local b = mk("Frame", d, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.new(0, 5, 0, 5), BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = z + 1})
      circ(b); S.addGfx(b, "BackgroundColor3")
    end
    return fr
  end
  pcall(function() if miniBtn then S.sprayDecor(miniBtn, {r = 8, n = 3, drips = 2, tag = "", seed = 5, z = 19}) end end)

  -- doodles extras na parede: X, seta e circulo riscado
  do
    local function xmark(xs, ys, sz, rot)
      local l = mk("TextLabel", wall, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(xs, 0, ys, 0), Size = UDim2.new(0, sz, 0, sz), BackgroundTransparency = 1, Text = "✕", TextSize = sz, TextColor3 = BLUEC, TextTransparency = 0.55, Font = Enum.Font.GothamBold, Rotation = rot, ZIndex = 5})
      S.addGfx(l, "TextColor3")
    end
    xmark(0.66, 0.2, 16, 12); xmark(0.93, 0.8, 12, -18); xmark(0.04, 0.82, 11, 25)
    local arrow = mk("TextLabel", wall, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.78, 0, 0.78, 0), Size = UDim2.new(0, 60, 0, 20), BackgroundTransparency = 1, Text = "➜", TextSize = 22, TextColor3 = WHITEC, TextTransparency = 0.5, Rotation = -20, ZIndex = 5})
    local crown = mk("TextLabel", wall, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 36, 0.06, 0), Size = UDim2.new(0, 30, 0, 24), BackgroundTransparency = 1, Text = "♛", TextSize = 22, TextColor3 = BLUEC, TextTransparency = 0.2, Rotation = -18, ZIndex = 8})
    S.addGfx(crown, "TextColor3")
  end

  -- ===== GRAFITE EXTRA: brilho, nevoa de spray, doodles e morcego =====
  do
    -- halftone (grade de pontinhos) no canto
    for r = 0, 4 do
      for c = 0, 6 do
        local d = mk("Frame", bgLayer, {Position = UDim2.new(1, -14 - c * 9, 0, 70 + r * 9), Size = UDim2.new(0, 3, 0, 3), BackgroundColor3 = WHITEC, BackgroundTransparency = 0.9 + (c * 0.012), BorderSizePixel = 0, ZIndex = 2})
        circ(d)
      end
    end
    -- morcego gigante apagado ao fundo
    local batBG = mk("TextLabel", bgLayer, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.74, 0, 0.42, 0), Size = UDim2.new(0, 170, 0, 120), BackgroundTransparency = 1, Text = "🦇", TextSize = 110, TextTransparency = 0.86, Rotation = 10, ZIndex = 2})
    -- estrelinhas/doodles em volta da tag
    local doodles = {}
    for i, def in ipairs({{"✦", 0.06, 0.18, 22}, {"✧", 0.62, 0.62, 18}, {"✦", 0.9, 0.82, 16}, {"✺", 0.5, 0.12, 20}}) do
      local l = mk("TextLabel", bgLayer, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(def[2], 0, def[3], 0), Size = UDim2.new(0, 30, 0, 30), BackgroundTransparency = 1, Text = def[1], TextSize = def[4], TextColor3 = BLUEC, TextTransparency = 0.45, Font = Enum.Font.GothamBold, ZIndex = 3})
      S.addGfx(l, "TextColor3")
      doodles[i] = {l = l, ph = i * 1.7}
    end
    -- nevoa de spray subindo
    local mist = {}
    for i = 1, 10 do
      local sz = R:NextInteger(10, 26)
      local m = mk("Frame", bgLayer, {Size = UDim2.new(0, sz, 0, sz), Position = UDim2.new(R:NextNumber(), 0, 1, 0), BackgroundColor3 = BLUEC, BackgroundTransparency = 0.93, BorderSizePixel = 0, ZIndex = 2})
      circ(m); S.addGfx(m, "BackgroundColor3")
      mist[i] = {f = m, x = R:NextNumber(), y = R:NextNumber(), v = R:NextNumber(0.03, 0.08), sw = R:NextNumber(0.01, 0.03), ph = R:NextNumber(0, 6.28)}
    end
    -- reflexo que passa pela tag
    local shim = mk("Frame", tagClip, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, -40, 0.5, 0), Size = UDim2.new(0, 34, 0, 110), Rotation = 18, BackgroundColor3 = WHITEC, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 9})
    do
      local sg2 = Instance.new("UIGradient")
      sg2.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})
      sg2.Parent = shim
    end
    task.spawn(function()
      local t0 = os.clock()
      while wall and wall.Parent do
        local t = os.clock() - t0
        for _, d in ipairs(doodles) do
          if d.l.Parent then
            d.l.TextTransparency = 0.35 + 0.4 * (0.5 + 0.5 * math.sin(t * 2 + d.ph))
            d.l.Rotation = math.sin(t * 1.3 + d.ph) * 14
          end
        end
        for _, m in ipairs(mist) do
          if m.f.Parent then
            m.y = m.y - m.v * 0.03
            if m.y < -0.1 then m.y = 1.05; m.x = R:NextNumber() end
            m.f.Position = UDim2.new(m.x + math.sin(t + m.ph) * m.sw, 0, m.y, 0)
          end
        end
        pcall(function() batBG.Position = UDim2.new(0.74, 0, 0.42 + math.sin(t * 1.1) * 0.012, 0) end)
        pcall(function() glow.BackgroundTransparency = 0.82 + 0.06 * math.sin(t * 2.2) end)
        task.wait(0.03)
      end
    end)
    task.spawn(function()
      while wall and wall.Parent do
        task.wait(3.2)
        if not (wall and wall.Parent) then break end
        shim.Position = UDim2.new(0, -40, 0.5, 0)
        tw(shim, 0.9, {Position = UDim2.new(0, TAGW + 40, 0.5, 0)}, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
      end
    end)
  end

  pcall(S.playGraffiti)
end
pcall(F.buildGraffiti, main)

local MENU_SHIFT, MENU_MIN = 40, 0.55
local function showGui()
  if not main then return end
  if not menuBusy then menuBase = main.Position end
  menuBusy = true; menuAnim = menuAnim + 1; local id = menuAnim
  main.Visible = true; main.BackgroundTransparency = 0; pcall(function() if S.playGraffiti then S.playGraffiti() end end)
  mainUIScale.Scale = MENU_MIN
  main.Position = UDim2.new(menuBase.X.Scale, menuBase.X.Offset, menuBase.Y.Scale, menuBase.Y.Offset + MENU_SHIFT)
  TS:Create(mainUIScale, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = _targetScale() }):Play()
  TS:Create(main, TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = menuBase }):Play()
  miniBtn.Visible = false
  task.delay(0.45, function() if id == menuAnim then menuBusy = false end end)
  pcall(function() local pg = LP:FindFirstChild("PlayerGui") local g = pg and pg:FindFirstChild("VersincMobileButtons") if g then g.Enabled = not (S.hideMobileButtons == true) end end)
end
local function hideGui()
  if not main then return end
  if not menuBusy then menuBase = main.Position end
  menuBusy = true; menuAnim = menuAnim + 1; local id = menuAnim
  TS:Create(mainUIScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Scale = MENU_MIN }):Play()
  TS:Create(main, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Position = UDim2.new(menuBase.X.Scale, menuBase.X.Offset, menuBase.Y.Scale, menuBase.Y.Offset + MENU_SHIFT) }):Play()
  task.delay(0.26, function()
    if id ~= menuAnim then return end
    menuBusy = false
    if main then main.Visible = false; main.Position = menuBase end
    if miniBtn then miniBtn.Visible = true end
  end)
  pcall(function() if F.applyMobileButtonsHidden then F.applyMobileButtonsHidden() end end)
end
miniBtn.MouseButton1Click:Connect(showGui); main.Visible = false; miniBtn.Visible = true; local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1; title.Size = UDim2.new(0, 200, 0, 30); title.Position = UDim2.new(0, 16, 0, 5); title.Text = "mystery.vs"; title.TextColor3 = S.themeColor or Color3.fromRGB(58, 128, 245); title.Font = Enum.Font.GothamBlack; title.TextSize = 24; title.TextXAlignment = Enum.TextXAlignment.Left; title.ZIndex = 6; title.Parent = main;
pcall(function()
  local col0 = S.themeColor or Color3.fromRGB(58, 128, 245)
  pcall(function() title.Font = Enum.Font.PermanentMarker end)
  title.Rotation = -2
  local ts = Instance.new("UIStroke"); ts.Color = Color3.fromRGB(255, 255, 255); ts.Thickness = 1.2; ts.Transparency = 0.3; ts.Parent = title
  local sh = Instance.new("TextLabel"); sh.BackgroundTransparency = 1; sh.Size = title.Size; sh.Position = UDim2.new(0, 19, 0, 8); sh.Text = title.Text; sh.Font = title.Font; sh.TextSize = title.TextSize; sh.Rotation = title.Rotation; sh.TextColor3 = Color3.fromRGB(0, 0, 0); sh.TextTransparency = 0.55; sh.TextXAlignment = Enum.TextXAlignment.Left; sh.ZIndex = 5; sh.Parent = main
  local sw = Instance.new("Frame"); sw.Size = UDim2.new(0, 160, 0, 3); sw.Position = UDim2.new(0, 16, 0, 35); sw.Rotation = -1; sw.BackgroundColor3 = col0; sw.BorderSizePixel = 0; sw.ZIndex = 6; sw.Parent = main
  local swc = Instance.new("UICorner"); swc.CornerRadius = UDim.new(0, 2); swc.Parent = sw
  local swg = Instance.new("UIGradient"); swg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.1), NumberSequenceKeypoint.new(0.85, 0.1), NumberSequenceKeypoint.new(1, 1)}); swg.Parent = sw
  local drips = {}
  for i, x in ipairs({70, 110, 150}) do
    local d = Instance.new("Frame"); d.Size = UDim2.new(0, 2, 0, 5 + i * 2); d.Position = UDim2.new(0, x, 0, 36); d.BackgroundColor3 = col0; d.BorderSizePixel = 0; d.ZIndex = 6; d.Parent = main
    local dc = Instance.new("UICorner"); dc.CornerRadius = UDim.new(1, 0); dc.Parent = d
    drips[#drips + 1] = d
    if S.addGfx then S.addGfx(d, "BackgroundColor3") end
  end
  S._titleLbl = title; S._titleShadow = sh; S._titleSwoosh = sw; S._titleDrips = drips
  if S.addGfx then S.addGfx(title, "TextColor3"); S.addGfx(sw, "BackgroundColor3") end
end)
local subTitle = Instance.new("TextLabel"); subTitle.BackgroundTransparency = 1; subTitle.Size = UDim2.new(1, -100, 0, 14); subTitle.Position = UDim2.new(0, 16, 0, 40); subTitle.Text = "duels"; subTitle.TextColor3 = COLORS.textDim; subTitle.Font = Enum.Font.GothamMedium; subTitle.TextSize = 11; subTitle.TextXAlignment = Enum.TextXAlignment.Left; subTitle.ZIndex = 6; subTitle.Parent = main; local statsLbl = Instance.new("TextLabel"); statsLbl.Name = "FpsPingStats"; statsLbl.BackgroundTransparency = 1; statsLbl.Size = UDim2.new(0, 110, 0, 28); statsLbl.Position = UDim2.new(1, -150, 0, 16)
statsLbl.Text = "FPS --  ·  -- ms" statsLbl.TextColor3 = COLORS.textDim; statsLbl.Font = Enum.Font.GothamBold; statsLbl.TextSize = 11; statsLbl.TextXAlignment = Enum.TextXAlignment.Right; statsLbl.ZIndex = 7; statsLbl.Parent = main; UI.statsLbl = statsLbl task.spawn(function() local frames, last, smoothFps = 0, tick(), 0 local Stats = game:GetService("Stats") RunService.RenderStepped:Connect(function() frames = frames + 1 local now = tick() if now - last >= 0.35 then
local inst = frames / (now - last); smoothFps = (smoothFps == 0) and inst or (smoothFps * 0.6 + inst * 0.4); frames = 0; last = now; local fpsN = math.floor(smoothFps + 0.5); local pingN = 0 pcall(function() local item = Stats.Network.ServerStatsItem["Data Ping"] if item then local s = item:GetValueString(); pingN = tonumber((tostring(s):match("%d+") or "0")) or 0 end end) if pingN == 0 then pcall(function() pingN = math.floor((Stats.Network:FindFirstChild("ServerStatsItem") and 0) or 0) end) end if pingN == 0 then pcall(function() if LP.GetNetworkPing then
pingN = math.floor(LP:GetNetworkPing() * 1000 + 0.5) end end) end local fpsCol = fpsN >= 55 and "g" or (fpsN >= 30 and "w" or "r") if statsLbl and statsLbl.Parent then statsLbl.Text = string.format("FPS %d  ·  %d ms", fpsN, pingN) if fpsN >= 55 and pingN < 120 then statsLbl.TextColor3 = Color3.fromRGB(100, 220, 160) elseif fpsN < 30 or pingN > 200 then statsLbl.TextColor3 = Color3.fromRGB(255, 110, 120) else statsLbl.TextColor3 = COLORS.textDim end end end end) end) local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 26, 0, 26); closeBtn.Position = UDim2.new(1, -38, 0, 18); closeBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 24); closeBtn.BackgroundTransparency = 0.15; closeBtn.Text = "×"; closeBtn.TextColor3 = COLORS.accent; closeBtn.Font = Enum.Font.GothamBlack; closeBtn.TextSize = 16; closeBtn.BorderSizePixel = 0; closeBtn.ZIndex = 8; closeBtn.Parent = main; corner(closeBtn, 7)
stroke(closeBtn, COLORS.strokeSoft, 1, 0.45); closeBtn.MouseButton1Click:Connect(hideGui); local headerDiv = Instance.new("Frame"); headerDiv.Size = UDim2.new(1, -32, 0, 1); headerDiv.Position = UDim2.new(0, 16, 0, 60); headerDiv.BackgroundColor3 = COLORS.stroke
headerDiv.BackgroundTransparency = 0.55; headerDiv.BorderSizePixel = 0; headerDiv.ZIndex = 5; headerDiv.Parent = main
pcall(function()
  headerDiv.Size = UDim2.new(1, -32, 0, 2)
  local hg = Instance.new("UIGradient"); hg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.7, 0.4), NumberSequenceKeypoint.new(1, 0.95)}); hg.Parent = headerDiv
  if S.addGfx then S.addGfx(headerDiv, "BackgroundColor3") end
end) local pages = {}; local pageHolder = Instance.new("Frame"); pageHolder.Size = UDim2.new(1, -110, 1, -150); pageHolder.Position = UDim2.new(0, 98, 0, 68); pageHolder.BackgroundTransparency = 1; pageHolder.ClipsDescendants = true; pageHolder.ZIndex = 3; pageHolder.Parent = main local function makePage(name)
local sf = Instance.new("ScrollingFrame"); sf.Name = name; sf.Size = UDim2.new(1, 0, 1, 0); sf.BackgroundTransparency = 1; sf.BorderSizePixel = 0; sf.ScrollBarThickness = 3; sf.ScrollBarImageColor3 = COLORS.accent; sf.CanvasSize = UDim2.new(0, 0, 0, 0); sf.AutomaticCanvasSize = Enum.AutomaticSize.Y; sf.Visible = false; sf.ZIndex = 3; sf.Parent = pageHolder; local ll = Instance.new("UIListLayout", sf); ll.SortOrder = Enum.SortOrder.LayoutOrder; ll.Padding = UDim.new(0, 4); local pad = Instance.new("UIPadding", sf); pad.PaddingTop = UDim.new(0, 4); pad.PaddingBottom = UDim.new(0, 10); pad.PaddingLeft = UDim.new(0, 2); pad.PaddingRight = UDim.new(0, 6); pages[name] = sf
return sf end
local pageMOVE = makePage("MOVEMENT"); local pageTOOLS = makePage("COMBAT"); local pageVIEW = makePage("VISUALS"); local pageSYS = makePage("SETTINGS"); local pageKEYS = makePage("KEYBINDS"); local Tabs = Instance.new("Frame"); Tabs.Name = "Tabs"; Tabs.BackgroundColor3 = COLORS.row; Tabs.BackgroundTransparency = 0.35; Tabs.BorderSizePixel = 0; Tabs.AnchorPoint = Vector2.new(0, 0); Tabs.Position = UDim2.new(0, 12, 0, 68); Tabs.Size = UDim2.new(0, 74, 1, -150); Tabs.ZIndex = 5; Tabs.Parent = main; corner(Tabs, 12); stroke(Tabs, COLORS.strokeSoft, 1, 0.7); local tabPad = Instance.new("UIPadding"); tabPad.PaddingTop = UDim.new(0, 6); tabPad.PaddingBottom = UDim.new(0, 6); tabPad.PaddingLeft = UDim.new(0, 4); tabPad.PaddingRight = UDim.new(0, 4); tabPad.Parent = Tabs; local TabLayout = Instance.new("UIListLayout"); TabLayout.FillDirection = Enum.FillDirection.Vertical; TabLayout.Padding = UDim.new(0, 6); TabLayout.SortOrder = Enum.SortOrder.LayoutOrder; TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center; TabLayout.VerticalAlignment = Enum.VerticalAlignment.Top; TabLayout.Parent = Tabs; local tabNames = {"MOVEMENT", "COMBAT", "VISUALS", "SETTINGS", "KEYBINDS"}; local tabDisplay = {MOVEMENT = "speed", COMBAT = "combat", VISUALS = "visual", SETTINGS = "settings", KEYBINDS = "keybind"}; local tabButtons = {}; local activeTab = "MOVEMENT"
local function setTab(name) activeTab = name for n, pg in pairs(pages) do pg.Visible = (n == name) end for n, btn in pairs(tabButtons) do local on = (n == name); btn.BackgroundColor3 = on and COLORS.row2 or COLORS.row; btn.BackgroundTransparency = on and 0.05 or 0.35; btn.TextColor3 = on and COLORS.white or COLORS.textDim; local st = btn:FindFirstChildOfClass("UIStroke") if st then st.Color = on and COLORS.white or COLORS.strokeSoft; st.Transparency = on and 0.35 or 0.7 end end end for i, name in ipairs(tabNames) do
local btn = Instance.new("TextButton"); btn.Name = name; btn.Size = UDim2.new(1, 0, 0, 38); btn.BackgroundColor3 = COLORS.row; btn.BackgroundTransparency = 0.35; btn.BorderSizePixel = 0; btn.Text = tabDisplay[name]; btn.TextColor3 = COLORS.textDim; btn.Font = Enum.Font.GothamBold; pcall(function() btn.Font = Enum.Font.PermanentMarker end); btn.TextSize = 13; btn.AutoButtonColor = false; btn.LayoutOrder = i; btn.ZIndex = 6; btn.Parent = Tabs; corner(btn, 8); stroke(btn, COLORS.strokeSoft, 1, 0.7) btn.MouseButton1Click:Connect(function() setTab(name) end) tabButtons[name] = btn end setTab("MOVEMENT"); local lo = 0
local function LO() lo = lo + 1; return lo end local function section(parent, text) local f = Instance.new("Frame", parent); f.Size = UDim2.new(1, 0, 0, 22); f.BackgroundTransparency = 1; f.LayoutOrder = LO(); local l = Instance.new("TextLabel", f); l.Size = UDim2.new(1, -4, 1, 0); l.Position = UDim2.new(0, 4, 0, 0); l.BackgroundTransparency = 1; l.Text = text:upper(); l.TextColor3 = S.themeColor or COLORS.accentStrong; l.Font = Enum.Font.GothamBlack; pcall(function() l.Font = Enum.Font.PermanentMarker end); l.TextSize = 14; l.Rotation = -1; l.TextXAlignment = Enum.TextXAlignment.Left
  pcall(function()
    local u = Instance.new("Frame", f); u.Name = "SprayLine"; u.Size = UDim2.new(1, -8, 0, 2); u.Position = UDim2.new(0, 4, 1, -2); u.BackgroundColor3 = S.themeColor or COLORS.accentStrong; u.BorderSizePixel = 0
    local ug = Instance.new("UIGradient", u); ug.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.6, 0.6), NumberSequenceKeypoint.new(1, 1)})
    local d = Instance.new("Frame", f); d.Name = "SprayDrip"; d.Size = UDim2.new(0, 2, 0, 4); d.Position = UDim2.new(0, 22, 1, -4); d.BackgroundColor3 = S.themeColor or COLORS.accentStrong; d.BorderSizePixel = 0
    local dc = Instance.new("UICorner", d); dc.CornerRadius = UDim.new(1, 0)
    if S.addGfx then S.addGfx(l, "TextColor3"); S.addGfx(u, "BackgroundColor3"); S.addGfx(d, "BackgroundColor3") end
  end)
  return f end local function mkRow(parent, h)
local f = Instance.new("Frame", parent); f.Size = UDim2.new(1, 0, 0, h or 34); f.BackgroundColor3 = COLORS.row; f.BackgroundTransparency = 0.35; f.BorderSizePixel = 0; f.LayoutOrder = LO(); corner(f, 10); stroke(f, COLORS.stroke, 1, 0.82) f.MouseEnter:Connect(function() TS:Create(f, TweenInfo.new(0.12), {BackgroundTransparency = 0.08, BackgroundColor3 = COLORS.row2}):Play() end) f.MouseLeave:Connect(function() TS:Create(f, TweenInfo.new(0.12), {BackgroundTransparency = f:GetAttribute("OptionActive") and 0.04 or 0.22, BackgroundColor3 = f:GetAttribute("OptionActive") and COLORS.row:Lerp(S.themeColor or COLORS.accentStrong, 0.48) or COLORS.row}):Play() end) return f end local function mkLabel(row, txt)
local l = Instance.new("TextLabel", row); l.Size = UDim2.new(0.58, 0, 1, 0); l.Position = UDim2.new(0, 12, 0, 0); l.BackgroundTransparency = 1; l.Text = txt; l.TextColor3 = COLORS.white; l.Font = Enum.Font.GothamBold; l.TextSize = 12; l.TextXAlignment = Enum.TextXAlignment.Left return l end local function mkPill(row, offset)
 local seg = Instance.new("Frame", row); seg.Name = "ActiveMarker"; seg.Size = UDim2.new(0, 64, 0, 22); seg.Position = UDim2.new(1, -72, 0.5, -11); seg.BackgroundColor3 = Color3.fromRGB(12, 12, 14); seg.BackgroundTransparency = 0.1; seg.BorderSizePixel = 0; seg.ZIndex = 5; corner(seg, 11)
 local segStroke = Instance.new("UIStroke", seg); segStroke.Name = "SegStroke"; segStroke.Color = Color3.fromRGB(70, 70, 76); segStroke.Thickness = 1; segStroke.Transparency = 0.2
 local thumb = Instance.new("Frame", seg); thumb.Name = "SegThumb"; thumb.Size = UDim2.new(0.5, -3, 1, -4); thumb.Position = UDim2.new(0, 2, 0, 2); thumb.BackgroundColor3 = COLORS.off; thumb.BorderSizePixel = 0; thumb.ZIndex = 6; corner(thumb, 9)
 local offL = Instance.new("TextLabel", seg); offL.Name = "SegOff"; offL.Size = UDim2.new(0.5, 0, 1, 0); offL.Position = UDim2.new(0, 0, 0, 0); offL.BackgroundTransparency = 1; offL.Text = "OFF"; offL.TextColor3 = COLORS.white; offL.Font = Enum.Font.GothamBold; offL.TextSize = 10; offL.ZIndex = 7
 local onL = Instance.new("TextLabel", seg); onL.Name = "SegOn"; onL.Size = UDim2.new(0.5, 0, 1, 0); onL.Position = UDim2.new(0.5, 0, 0, 0); onL.BackgroundTransparency = 1; onL.Text = "ON"; onL.TextColor3 = COLORS.textDim; onL.Font = Enum.Font.GothamBold; onL.TextSize = 10; onL.ZIndex = 7
 return seg, onL
end
local function animPill(seg, onL, on)
 if not seg or not seg.Parent then return end
 on = on == true
 local theme = S.themeColor or COLORS.accentStrong
 local thumb = seg:FindFirstChild("SegThumb"); local offL = seg:FindFirstChild("SegOff"); local segStroke = seg:FindFirstChild("SegStroke")
 if thumb then TS:Create(thumb, TweenInfo.new(0.14, Enum.EasingStyle.Quad), {Position = on and UDim2.new(0.5, 1, 0, 2) or UDim2.new(0, 2, 0, 2), BackgroundColor3 = on and theme or COLORS.off}):Play() end
 if offL then offL.TextColor3 = on and COLORS.textDim or COLORS.white end
 if onL then onL.TextColor3 = on and Color3.fromRGB(0, 0, 0) or COLORS.textDim end
 if segStroke then segStroke.Color = on and theme or Color3.fromRGB(70, 70, 76) end
 local row = seg.Parent
 if row then
  row:SetAttribute("OptionActive", false)
  local border = row:FindFirstChildOfClass("UIStroke")
  if border then border.Color = on and theme or COLORS.stroke; border.Transparency = on and 0.3 or 0.82 end
 end
end local function mkToggle(parent, txt, cb) local row = mkRow(parent, 34); mkLabel(row, txt); local pill, dot = mkPill(row, 52); local on = false local function sv(s) on = s; animPill(pill, dot, s) end
local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 6 clk.Activated:Connect(function() if S._anyKeyListening then return end on = not on; sv(on); if cb then cb(on) end end) return sv end local function mkArrowPicker(row, initText, w, onStep)
 w = w or 130
 local box = Instance.new("Frame", row); box.Name = "ArrowPicker"; box.Size = UDim2.new(0, w, 0, 24); box.Position = UDim2.new(1, -(w + 8), 0.5, -12); box.BackgroundColor3 = Color3.fromRGB(18, 18, 20); box.BackgroundTransparency = 0.1; box.BorderSizePixel = 0; box.ZIndex = 5; corner(box, 8); stroke(box, COLORS.stroke, 1, 0.6)
 local val = Instance.new("TextLabel", box); val.Name = "ArrValue"; val.Size = UDim2.new(1, -48, 1, 0); val.Position = UDim2.new(0, 24, 0, 0); val.BackgroundTransparency = 1; val.Text = tostring(initText); val.TextColor3 = COLORS.white; val.Font = Enum.Font.GothamBold; val.TextSize = 11; val.TextTruncate = Enum.TextTruncate.AtEnd; val.ZIndex = 6
 local function setT(t) val.Text = tostring(t) end
 local function arrow(txt, x, dir)
  local b = Instance.new("TextButton", box); b.Name = "Arr" .. (dir < 0 and "L" or "R"); b.Size = UDim2.new(0, 24, 1, 0); b.Position = x; b.BackgroundTransparency = 1; b.Text = txt; b.TextColor3 = S.themeColor or COLORS.accentStrong; b.Font = Enum.Font.GothamBold; b.TextSize = 12; b.AutoButtonColor = false; b.ZIndex = 7
  b.Activated:Connect(function() if S._anyKeyListening then return end onStep(dir, setT) end)
 end
 arrow("◀", UDim2.new(0, 0, 0, 0), -1); arrow("▶", UDim2.new(1, -24, 0, 0), 1)
 return val
end
local function mkBox(parent, default, w, xOff, cb)
local tb = Instance.new("TextBox", parent); tb.Size = UDim2.new(0, w or 54, 0, 24); tb.Position = UDim2.new(1, -(xOff or 62), 0.5, -12); tb.BackgroundColor3 = Color3.fromRGB(18, 18, 20); tb.BackgroundTransparency = 0.15; tb.BorderSizePixel = 0; tb.Text = tostring(default); tb.TextColor3 = COLORS.white; tb.Font = Enum.Font.GothamBold; tb.TextSize = 12; tb.ClearTextOnFocus = false; tb.ZIndex = 7; corner(tb, 8); local bs = stroke(tb, COLORS.stroke, 1, 0.78) tb.Focused:Connect(function() TS:Create(bs, TweenInfo.new(0.12), {Color = COLORS.accent}):Play() end) tb.FocusLost:Connect(function()
TS:Create(bs, TweenInfo.new(0.12), {Color = COLORS.strokeSoft}):Play() if cb then local n = tonumber(tb.Text); if n then cb(n) else tb.Text = tostring(default) end end end) return tb end local GAMEPAD_KEYS = { [Enum.KeyCode.ButtonA]=true,[Enum.KeyCode.ButtonB]=true,[Enum.KeyCode.ButtonX]=true,[Enum.KeyCode.ButtonY]=true, [Enum.KeyCode.ButtonL1]=true,[Enum.KeyCode.ButtonR1]=true,[Enum.KeyCode.ButtonL2]=true,[Enum.KeyCode.ButtonR2]=true, [Enum.KeyCode.ButtonL3]=true,[Enum.KeyCode.ButtonR3]=true,[Enum.KeyCode.ButtonStart]=true,[Enum.KeyCode.ButtonSelect]=true,
[Enum.KeyCode.DPadUp]=true,[Enum.KeyCode.DPadDown]=true,[Enum.KeyCode.DPadLeft]=true,[Enum.KeyCode.DPadRight]=true } local function isGamepadInput(inp) return inp and inp.UserInputType and inp.UserInputType.Name:match("^Gamepad") ~= nil end local function isBindableInput(inp) if not inp or inp.KeyCode == Enum.KeyCode.Unknown then return false end if inp.UserInputType == Enum.UserInputType.Keyboard then return true end return isGamepadInput(inp) and GAMEPAD_KEYS[inp.KeyCode] == true end local function kbMatch(entry, kc) return kc and (kc == entry.kb or (entry.gp and kc == entry.gp)) end
local function mkKB(parent, kbEntry, cb) local btn = Instance.new("TextButton", parent); btn.Size = UDim2.new(0, 52, 0, 24); btn.Position = UDim2.new(1, -60, 0.5, -12); btn.BackgroundColor3 = S.themeColor or COLORS.accent or Color3.fromRGB(18, 18, 20); btn.BackgroundTransparency = 0.55; btn.BorderSizePixel = 0; btn:SetAttribute("ThemeButton", true) local function getLabel() return (kbEntry.gp and kbEntry.gp.Name) or (kbEntry.kb and kbEntry.kb.Name) or "None" end
btn.Text = getLabel(); btn.TextColor3 = COLORS.white; btn.Font = Enum.Font.GothamBold; btn.TextSize = 10; btn.ZIndex = 7; corner(btn, 8) stroke(btn, S.themeColor or COLORS.stroke, 1, 0.55); local li, lc, pv, listenStart = false, nil, btn.Text, 0 btn.Activated:Connect(function() if li then li = false; S._anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; btn.Text = pv; btn.TextColor3 = COLORS.white; return end pv = btn.Text; li = true; S._anyKeyListening = true; listenStart = tick(); btn.Text = "..."; btn.TextColor3 = COLORS.accent lc = UIS.InputBegan:Connect(function(inp)
if not li then return end if inp.KeyCode == Enum.KeyCode.Escape then li = false; S._anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; btn.Text = pv; btn.TextColor3 = COLORS.white; return end local isGp = isGamepadInput(inp) if isGp and tick() - listenStart < 0.15 then return end if not isBindableInput(inp) then return end btn.Text = inp.KeyCode.Name; pv = inp.KeyCode.Name; btn.TextColor3 = COLORS.white; li = false; S._anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end if cb then cb(inp.KeyCode, isGp) end end) end) return btn end
local function mkToggleKB(parent, txt, kbEntry, onToggle, onKB) local row = mkRow(parent, 34); mkLabel(row, txt) if kbEntry then mkKB(row, kbEntry, function(k, isGp) if isGp then kbEntry.gp = k; kbEntry.kb = nil else kbEntry.kb = k; kbEntry.gp = nil end if onKB then onKB(k, isGp) end end) end local pill, dot = mkPill(row, kbEntry and 118 or 52); local on = false local function sv(s) on = s; animPill(pill, dot, s) end local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 6 clk.Activated:Connect(function()
if S._anyKeyListening then return end on = not on; sv(on); if onToggle then onToggle(on) end end) return sv end lo = 0; section(pageMOVE, "Speed")
do
  local row = mkRow(pageMOVE, 34)
  local lbl = mkLabel(row, "Auto Speed"); lbl.Size = UDim2.new(0, 84, 1, 0)
  local pill, dot = mkPill(row, 52)
  local on = false
  local function sv(st) on = st; animPill(pill, dot, st) end
  S.setAutoCarrySpeedVisual = sv
  local mbox = Instance.new("Frame", row); mbox.Name = "ModeBox"; mbox.Size = UDim2.new(1, -176, 0, 24); mbox.Position = UDim2.new(0, 100, 0.5, -12)
  mbox.BackgroundColor3 = Color3.fromRGB(18, 18, 20); mbox.BackgroundTransparency = 0.1; mbox.BorderSizePixel = 0; mbox.ZIndex = 5; corner(mbox, 8); stroke(mbox, COLORS.stroke, 1, 0.6)
  modeValLbl = Instance.new("TextLabel", mbox); modeValLbl.Size = UDim2.new(1, 0, 1, 0); modeValLbl.BackgroundTransparency = 1; modeValLbl.Text = "Normal"; modeValLbl.TextColor3 = COLORS.accentStrong; modeValLbl.Font = Enum.Font.GothamBlack; modeValLbl.TextSize = 11; modeValLbl.ZIndex = 6
  local mclk = Instance.new("TextButton", mbox); mclk.Size = UDim2.new(1, 0, 1, 0); mclk.BackgroundTransparency = 1; mclk.Text = ""; mclk.ZIndex = 7
  mclk.Activated:Connect(function() if S._anyKeyListening then return end F.toggleCarryMode(); F.saveConfig() end)
  local function flip()
    if S._anyKeyListening then return end
    on = not on; sv(on)
    S.autoCarrySpeedEnabled = on
    if not on then pcall(F.disableAutoCarrySpeed) end
    F.saveConfig()
  end
  local c1 = Instance.new("TextButton", row); c1.Size = UDim2.new(0, 96, 1, 0); c1.BackgroundTransparency = 1; c1.Text = ""; c1.ZIndex = 6; c1.Activated:Connect(flip)
  local c2 = Instance.new("TextButton", row); c2.Size = UDim2.new(0, 76, 1, 0); c2.Position = UDim2.new(1, -76, 0, 0); c2.BackgroundTransparency = 1; c2.Text = ""; c2.ZIndex = 6; c2.Activated:Connect(flip)
end
do local row = mkRow(pageMOVE, 34); mkLabel(row, "Normal Speed"); UI.normalBox = mkBox(row, NS, 54, 62, function(v) if v > 0 and v <= 500 then NS = v end; F.saveConfig() end) end
do local row = mkRow(pageMOVE, 34); mkLabel(row, "Carry Speed"); UI.carryBox = mkBox(row, CS, 54, 62, function(v) if v > 0 and v <= 500 then CS = v end; F.saveConfig() end) end do local row = mkRow(pageMOVE, 34); mkLabel(row, "Lagger Normal"); UI.laggerBox = mkBox(row, S.LAGGER_SPEED, 54, 62, function(v) if v > 0 and v <= 500 then S.LAGGER_SPEED = v end; F.saveConfig() end) end do local row = mkRow(pageMOVE, 34); mkLabel(row, "Lagger Carry"); UI.laggerCarryBox = mkBox(row, S.LAGGER_CARRY_SPEED, 54, 62, function(v) if v > 0 and v <= 500 then S.LAGGER_CARRY_SPEED = v end; F.saveConfig() end) end
 section(pageMOVE, "Confuser") VS.setConfuserVisual = mkToggle(pageMOVE, "Confuser", function(on) if on then F.startConfuser() else F.stopConfuser() end end) do local row = mkRow(pageMOVE, 34); mkLabel(row, "Confuser Mode"); UI.confuserModeLbl = mkArrowPicker(row, F.getConfuserModeLabel(), 100, function(d, setT) setT(F.cycleConfuserMode()) end) end section(pageMOVE, "Auto Play") do local sv = mkToggleKB(pageMOVE, "Auto Left", nil, function(on) S.autoLeftEnabled = on if on then F.queueAutoLeftStart() else F.stopAutoLeft() end end, function(k, isGp) if isGp then KB.AutoLeft.gp = k; KB.AutoLeft.kb = nil else KB.AutoLeft.kb = k; KB.AutoLeft.gp = nil end; F.saveConfig() end) S.autoLeftSetVisual = sv end do local sv = mkToggleKB(pageMOVE, "Auto Right", nil, function(on) S.autoRightEnabled = on
if on then F.queueAutoRightStart() else F.stopAutoRight() end end, function(k, isGp) if isGp then KB.AutoRight.gp = k; KB.AutoRight.kb = nil else KB.AutoRight.kb = k; KB.AutoRight.gp = nil end; F.saveConfig() end) S.autoRightSetVisual = sv end section(pageMOVE, "Teleport") do local row = mkRow(pageMOVE, 34); mkLabel(row, "Drop Brainrot") 
local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(0.55, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 2 clk.Activated:Connect(function() F.runDrop() end) end do local row = mkRow(pageMOVE, 34); mkLabel(row, "TP Down")  local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(0.55, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 2
clk.Activated:Connect(function() F.runTPFloor() end) end do VS.setAutoTPVisual = mkToggle(pageMOVE, "Auto TP", function(on) S.autoTPEnabled = on if on then F.startAutoTP() else F.stopAutoTP() end F.saveConfig() end) end do local row = mkRow(pageMOVE, 34); mkLabel(row, "Auto TP Height") UI.autoTPHeightBox = mkBox(row, S.autoTPHeight, 54, 62, function(v) if v >= 0 and v <= 500 then S.autoTPHeight = v elseif UI.autoTPHeightBox then UI.autoTPHeightBox.Text = tostring(S.autoTPHeight) end F.saveConfig() end) end lo = 0; section(pageTOOLS, "Bat") do
local abRow = mkRow(pageTOOLS, 34); mkLabel(abRow, "Auto Bat")  local abPill, abDot = mkPill(abRow, 118) local abOn = false local function svAutoBat(s) abOn = s; animPill(abPill, abDot, s) end S.autoBatSetVisual = svAutoBat; local abClk = Instance.new("TextButton", abRow); abClk.Size = UDim2.new(1, 0, 1, 0); abClk.BackgroundTransparency = 1; abClk.Text = ""; abClk.ZIndex = 6 abClk.Activated:Connect(function()
if S._anyKeyListening then return end abOn = not abOn; svAutoBat(abOn) if abOn then F.queueAutoBatStart() else S.autoBatEnabled = false; S.disableAutoBat() end F.saveConfig() end) end VS.setMirrorTPVisual = mkToggle(pageTOOLS, "Mirror TP Down", function(on) F.setMirrorTPDown(on) F.saveConfig() end) do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Bat Aimbot"); local marker, check = mkPill(row, 52); local abOn = false
local function svAim(on) abOn = on == true; animPill(marker, check, abOn) end
VS.setAimbotVisual = svAim; VS.setAimbotV2Visual = svAim; VS.setAntiBatBypassVisual = function() end
local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 6
clk.Activated:Connect(function() if S._anyKeyListening then return end; setAimbotState(not (aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true))); F.saveConfig() end)
S.aimbotV2SetVisual = function(on) svAim(on or aimbotEnabled) end
end do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Bat Bypass")  local pill, dot = mkPill(row, 118) local bv2On = false local function svBatV2(s) bv2On = s; animPill(pill, dot, s) end S.batV2SetVisual = svBatV2; local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, -66, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 6 clk.Activated:Connect(function() if S._anyKeyListening then return end
if F.safeModeTryStart and not F.safeModeTryStart() then return end if F.toggleAimbotBatV2 then F.toggleAimbotBatV2() end if F.isAimbotBatV2On then bv2On = F.isAimbotBatV2On(); svBatV2(bv2On) end end) end do local row = mkRow(pageTOOLS, 34); mkLabel(row, "Bypass Version"); UI.batBypassVerLbl = mkArrowPicker(row, F.getBatBypassVersion and F.getBatBypassVersion() or "V1", 100, function(d, setT) local name = F.cycleBatBypassVersion(d); setT(name); F.saveConfig() end) S.refreshBatBypassVersion = function(name) if UI.batBypassVerLbl then UI.batBypassVerLbl.Text = name end end end do local row = mkRow(pageTOOLS, 34); mkLabel(row, "Bat Bypass Speed"); UI.batBypassSpeedBox = mkBox(row, F.getBatBypassSpeed and F.getBatBypassSpeed() or 55, 54, 62, function(v) v = tonumber(v) if v and v >= 1 and v <= 120 then F.setBatBypassSpeed(v) elseif UI.batBypassSpeedBox then UI.batBypassSpeedBox.Text = tostring(F.getBatBypassSpeed()) end F.saveConfig() end) end VS.setAutoSwingVisual = mkToggle(pageTOOLS, "Auto Swing", function(on) S.autoSwingEnabled = on F.saveConfig() end) if VS.setAutoSwingVisual then VS.setAutoSwingVisual(S.autoSwingEnabled) end do
VS.setBatCounterVisual = mkToggle(pageTOOLS, "Bat Counter", function(on) S.batCounterEnabled = on if on then S.startBatCounter() else S.stopBatCounter() end F.saveConfig() end) end section(pageTOOLS, "Steal") do
local stealRow = mkRow(pageTOOLS, 34); mkLabel(stealRow, "Auto Steal"); local pill, dot = mkPill(stealRow, 52) local function applyStealVis(on) animPill(pill, dot, on) end VS.setInstaGrab = applyStealVis stealRow.InputBegan:Connect(function(inp)
if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end if S._anyKeyListening then return end local on = not autoStealEnabled if on then startAutoSteal() else stopAutoSteal() end applyStealVis(on); F.saveConfig() end) end do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Steal Mode"); local modes = {"V1", "V2"} UI.stealModeLbl = mkArrowPicker(row, tostring(selectedStealMode or "V1"), 100, function(d, setT) local cur = selectedStealMode or "V1" local idx = 1 for i, m in ipairs(modes) do if m == cur then idx = i break end end idx = ((idx - 1 + d) % #modes) + 1; selectedStealMode = modes[idx]; setT(selectedStealMode) if YoutSetStealMode then pcall(YoutSetStealMode, selectedStealMode) end if selectedStealMode == "V2" then autoStealRadius = 60; Steal.StealRadius = 60; if UI.radInput then UI.radInput.Text = "60" end end if autoStealEnabled then pcall(stopAutoSteal); pcall(startAutoSteal) end F.saveConfig() end) end do local row = mkRow(pageTOOLS, 34); mkLabel(row, "Steal Radius") UI.radInput = mkBox(row, Steal.StealRadius, 54, 62, function(v) v = tonumber(v) if v and v > 0 then autoStealRadius = v; Steal.StealRadius = v; AceStealRadii.Normal = v if YoutSetStealRadius then pcall(YoutSetStealRadius, v) end if progressRadLbl then progressRadLbl.Text = string.format("Radius: %.0f", v) end F.saveConfig() end end) end section(pageTOOLS, "Combat") VS.setMedusaVisual = mkToggle(pageTOOLS, "Medusa Counter", function(on) S.medusaCounterEnabled = on F.refreshMedusaWatch(); F.saveConfig() end) do local row = mkRow(pageTOOLS, 34); mkLabel(row, "Reset")
 local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(0.55, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 2 clk.Activated:Connect(function() if F.doInstaReset then F.doInstaReset() end end) end VS.setInfJumpVisual = mkToggle(pageTOOLS, "Infinite Jump", function(on) infJumpEnabled = on if on then F.startInfJump() else F.stopInfJump() end F.saveConfig() end) do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Jump Mode"); UI.infJumpModeBtn = mkArrowPicker(row, ((S.infJumpMode or "hold") == "manual") and "Manual" or "Hold", 100, function(d, setT) local nextMode = ((S.infJumpMode or "hold") == "manual") and "hold" or "manual" F.setInfJumpMode(nextMode); setT((nextMode == "manual") and "Manual" or "Hold") F.saveConfig() end) end VS.setAntiRagVisual = mkToggle(pageTOOLS, "Anti Ragdoll", function(on) S.antiRagdollEnabled = on if on then F.startAntiRagdoll() else F.stopAntiRagdoll() end F.saveConfig() end) do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Ragdoll Mode"); mkArrowPicker(row, (S.antiRagdollMode == 2) and "V2" or "V1", 100, function(d, setT) S.antiRagdollMode = (S.antiRagdollMode == 2) and 1 or 2 setT((S.antiRagdollMode == 2) and "V2" or "V1") if S.antiRagdollEnabled then F.stopAntiRagdoll(); F.startAntiRagdoll() end F.saveConfig() end) end do
section(pageTOOLS, "Sistema") VS.setAntiBatVisual = mkToggle(pageTOOLS, "Anti Bat", function(on) F.setAntiBat(on) if on and F.doInstaReset then pcall(F.doInstaReset) end end) VS.setAntiDieVisual = mkToggle(pageTOOLS, "Anti Die", function(on) if on then F.startAntiDie() else F.stopAntiDie() end F.saveConfig() end) VS.setAntiFlingVisual = mkToggle(pageTOOLS, "Fling Shield", function(on) if on then F.startAntiFlingShield() else F.stopAntiFlingShield() end F.saveConfig() end) VS.setYoutAntiBatVisual = function() end; VS.setAntiBatVisual = function() end end VS.setNoPlayerCollisionVisual = mkToggle(pageTOOLS, "No Player Collision", function(on)
if on then F.enableNoPlayerCollision() else F.disableNoPlayerCollision() end F.saveConfig() end) VS.setSafeModeVisual = mkToggle(pageTOOLS, "Safe Mode", function(on) S.safeModeEnabled = on F.saveConfig() end) VS.setMedusaResetVisual = mkToggle(pageTOOLS, "Medusa Reset", function(on) S.medusaResetEnabled = on F.refreshMedusaWatch(); F.saveConfig() end) VS.setAutoResetOnMedVisual = mkToggle(pageTOOLS, "Auto Reset On Med Fling", function(on) F.setAutoResetOnMed(on) F.saveConfig() end) lo = 0; section(pageVIEW, "Visual")
VS.setAntiLagVisual = mkToggle(pageVIEW, "Anti Lag", function(on) if on then F.enableAntiLag() else F.disableAntiLag() end F.saveConfig() end) VS.setStretchRezVisual = mkToggle(pageVIEW, "Stretch Rez", function(on) if on then enableStretchRez() else disableStretchRez() end F.saveConfig() end) VS.setUnwalkVisual = mkToggle(pageVIEW, "Unwalk", function(on) S.unwalkEnabled = on if on then F.startUnwalk() else F.stopUnwalk() end end) VS.setRemoveAccVisual = mkToggle(pageVIEW, "Remove Accessories", function(on) if on then F.startRemoveAccessories() else F.stopRemoveAccessories() end
end) section(pageVIEW, "Effects") VS.setTronTrailVisual = mkToggle(pageVIEW, "Tron Trail", function(on) F.setTronTrail(on) end) if VS.setTronTrailVisual then VS.setTronTrailVisual(S.tronTrailEnabled ~= false) end section(pageVIEW, "ESP") VS.setLineESPVisual = mkToggle(pageVIEW, "Player ESP", function(on) K7.lineESPEnabled = on K7.speedESPEnabled = on; K7.refreshESP(); F.saveConfig() end) VS.setShowTrackerVisual = mkToggle(pageVIEW, "Tracer ESP", function(on) S.showTracerEnabled = on if on then startTracerESP() else stopTracerESP() end pcall(function() if F.setShowTracer then F.setShowTracer(false) end end)
pcall(function() if F.clearTracers then F.clearTracers() end end) S.showTracerEnabled = on; F.saveConfig() end) VS.setShowTracerVisual = VS.setShowTrackerVisual VS.setSpeedESPVisual = function(on) if VS.setLineESPVisual then VS.setLineESPVisual(on) end end VS.setRagdollCdVisual = mkToggle(pageVIEW, "Ragdoll Countdown", function(on) F.setRagdollCountdown(on) F.saveConfig() end) section(pageVIEW, "Sky & Vision") do
local row = mkRow(pageVIEW, 34); mkLabel(row, "Sky Theme"); mkArrowPicker(row, K7.currentSkyTheme, 150, function(d, setT) local name = K7.cycleSkyTheme(d); setT(name); F.saveConfig() end) end do local row = mkRow(pageVIEW, 34); mkLabel(row, "FOV") local fovBox = mkBox(row, K7.fovValue or _G._VezyFOV or 70, 54, 62, function(v) if v >= 30 and v <= 180 then K7.fovValue = v; _G._VezyFOV = v if K7.fovEnabled then K7.applyFOV() end local cam = workspace.CurrentCamera if cam and not (State and State.stretchedResEnabled) then pcall(function() cam.FieldOfView = v end) end end F.saveConfig() end) end VS.setFOVVisual = mkToggle(pageVIEW, "Custom FOV", function(on) K7.fovEnabled = on
K7.applyFOV(); F.saveConfig() end) section(pageVIEW, "Charter") VS.setHeadlessVisual = mkToggle(pageVIEW, "Headless", function(on) K7.headlessEnabled = on K7.applyHeadless(LP.Character, on); F.saveConfig() end) VS.setKorbloxVisual = mkToggle(pageVIEW, "Korblox", function(on) K7.korbloxEnabled = on K7.applyKorblox(LP.Character, on); F.saveConfig() end) do
local sideNames = {[1] = "Right", [2] = "Left", [3] = "Both"}; local row = mkRow(pageVIEW, 34); mkLabel(row, "Korblox Side"); mkArrowPicker(row, sideNames[korbloxSide] or "Right", 110, function(d, setT) korbloxSide = ((korbloxSide - 1 + d) % 3) + 1 K7.korbloxSide = korbloxSide; setT(sideNames[korbloxSide] or "Right") if K7.korbloxEnabled then K7.applyKorblox(LP.Character, true) end F.saveConfig() end) end section(pageVIEW, "Animation Pack") VS.setAnimPackVisual = mkToggle(pageVIEW, "Animation Pack Enabled", function(on) K7.animPackEnabled = on if on then K7.applyAnimPack(K7.animPackName) else K7.resetAnimPack() end F.saveConfig() end) do
local row = mkRow(pageVIEW, 34); mkLabel(row, "Select Pack"); UI.animPackLbl = mkArrowPicker(row, K7.animPackName, 150, function(d, setT) local n = #K7.ANIM_PACK_LIST K7.animPackIndex = ((K7.animPackIndex - 1 + d) % n) + 1 K7.animPackName = K7.ANIM_PACK_LIST[K7.animPackIndex]; setT(K7.animPackName) if K7.animPackEnabled then K7.applyAnimPack(K7.animPackName) end F.saveConfig() end) end pcall(function()
  local T = _G.MysteryBatTools
  if not T then return end
  local SK_FILE = "MysteryBatmanSkins.json"
  local skCfg = {}
  pcall(function() if isfile and isfile(SK_FILE) then skCfg = HS:JSONDecode(readfile(SK_FILE)) end end)
  if type(skCfg) ~= "table" then skCfg = {} end
  local function skSave() pcall(function() if writefile then writefile(SK_FILE, HS:JSONEncode(skCfg)) end end) end
  local function labelOf(key) local a = _G.AmbitiousCustomToolAssets and _G.AmbitiousCustomToolAssets[key]; return (a and a.label) or tostring(key) end

  section(pageVIEW, "Batman Skins")
  for _, it in ipairs({{"custom", "Custom Tools"}, {"rainbow", "Rainbow Tools"}, {"transparent", "Transparent Tools"}, {"sounds", "Custom Sounds"}, {"anim", "Attack Anim"}}) do
    local sv = mkToggle(pageVIEW, it[2], function(on) pcall(T.toggle, it[1], on) end)
    pcall(sv, T.cfg[it[1]] == true)
  end
  for _, cat in ipairs({"Bat", "Medusa"}) do
    local row = mkRow(pageVIEW, 34); mkLabel(row, "Skin " .. cat)
    local idx = 1
    local function list() return T.list(cat) end
    for i, k in ipairs(list()) do if k == _G.AmbitiousCustomToolSkins[cat] then idx = i end end
    mkArrowPicker(row, labelOf(list()[idx]), 150, function(d, setT)
      local l = list(); local n = #l; if n == 0 then return end
      idx = ((idx - 1 + d) % n) + 1
      setT(labelOf(l[idx])); pcall(T.pick, cat, l[idx])
    end)
  end

  -- Katana (Cursed Bat)
  local svK = mkToggle(pageVIEW, "Katana Skin", function(on)
    katanaSkinEnabled = on; skCfg.katana = on; skSave()
    task.spawn(function()
      local K = _G.CursedBatKatana
      if K then pcall(function() K.ApplySkin(on and "KATANA" or "NONE") end) end
    end)
  end)
  -- Minecraft Bat
  local svM = mkToggle(pageVIEW, "Minecraft Bat", function(on)
    minecraftBatSkinEnabled = on; skCfg.minecraft = on; skSave()
    task.spawn(function()
      local M = _G.MysteryMinecraftBat
      if not M then return end
      M.State.enabled = on
      pcall(on and M.Apply or M.Remove)
    end)
  end)
  local MC_MODES = {"Default", "Abyss Blue", "Venom Green", "Royal Gold", "Velvet Rose", "Crimson Night", "RGB"}
  local mcIdx = 1
  for i, m in ipairs(MC_MODES) do if m == skCfg.mcColor then mcIdx = i end end
  local rowC = mkRow(pageVIEW, 34); mkLabel(rowC, "Minecraft Color")
  mkArrowPicker(rowC, MC_MODES[mcIdx], 150, function(d, setT)
    mcIdx = ((mcIdx - 1 + d) % #MC_MODES) + 1
    local m = MC_MODES[mcIdx]; setT(m); skCfg.mcColor = m; skSave()
    minecraftBatSkinColorMode = m
    local M = _G.MysteryMinecraftBat
    if M then pcall(M.SetColorMode, m) end
  end)

  -- Outfits Scam V1..V5
  local modes = (T.state and T.state.SKIN_MODES) or {"V1", "V2", "V3", "V4", "V5"}
  local oIdx = 1
  for i, m in ipairs(modes) do if m == T.state.skinChangerMode then oIdx = i end end
  local svO = mkToggle(pageVIEW, "Outfit Scam", function(on) pcall(T.setOutfit, on) end)
  pcall(svO, T.state.skinChangerEnabled == true)
  local rowO = mkRow(pageVIEW, 34); mkLabel(rowO, "Outfit Versao")
  mkArrowPicker(rowO, modes[oIdx], 150, function(d, setT)
    oIdx = ((oIdx - 1 + d) % #modes) + 1
    setT(modes[oIdx]); pcall(T.pickOutfit, modes[oIdx])
  end)

  -- VX7 Skins (outfits locais)
  local VX = _G.MysteryVX7Skins
  if VX then
    local svV = mkToggle(pageVIEW, "VX7 Skin", function(on) pcall(VX.set, on); skCfg.vx7on = on; skSave() end)
    local vIdx = tonumber(skCfg.vx7idx) or 1
    if vIdx < 1 or vIdx > #VX.labels then vIdx = 1 end
    VX.selected = vIdx
    local rowV = mkRow(pageVIEW, 34); mkLabel(rowV, "VX7 Versao")
    mkArrowPicker(rowV, VX.labels[vIdx], 150, function(d, setT)
      vIdx = ((vIdx - 1 + d) % #VX.labels) + 1
      setT(VX.labels[vIdx]); skCfg.vx7idx = vIdx; skSave(); pcall(VX.pick, VX.labels[vIdx])
    end)
    if skCfg.vx7on == true then pcall(svV, true); task.delay(1.5, function() pcall(VX.set, true) end) end
  end

  -- restaura Katana / Minecraft salvos
  if skCfg.katana == true then pcall(svK, true); katanaSkinEnabled = true end
  if skCfg.minecraft == true then
    pcall(svM, true)
    minecraftBatSkinEnabled = true
    if skCfg.mcColor then minecraftBatSkinColorMode = skCfg.mcColor end
    task.spawn(function()
      local t0 = os.clock()
      while not _G.MysteryMinecraftBat and os.clock() - t0 < 20 do task.wait(0.3) end
      local M = _G.MysteryMinecraftBat
      if M then
        M.State.enabled = true
        if skCfg.mcColor then pcall(M.SetColorMode, skCfg.mcColor) end
        pcall(M.Apply)
      end
    end)
  end
end)

section(pageVIEW, "Intro") VS.setNoIntroVisual = mkToggle(pageVIEW, "No Intro", function(on) S.noIntroEnabled = on and true or false if S.noIntroEnabled then S.introEnabled = false pcall(function() local pg = LP:FindFirstChild("PlayerGui") local old = pg and pg:FindFirstChild("VersicnIntro") if old then old:Destroy() end end) else S.introEnabled = true end F.saveConfig(true) end) task.defer(function() if VS.setNoIntroVisual then VS.setNoIntroVisual(S.noIntroEnabled == true) end end)  lo = 0 section(pageSYS, "Appearance") do
end do
UI.mkSizeSlider = function(row, lbl, minV, maxV, step, onPreview, onCommit)
  lbl.Size = UDim2.new(0, 48, 0, 22); lbl.AnchorPoint = Vector2.new(1, 0.5); lbl.Position = UDim2.new(1, -8, 0.5, 0)
  local track = Instance.new("TextButton", row)
  track.Name = "SizeSlider"; track.AutoButtonColor = false; track.Text = ""; track.BackgroundTransparency = 1; track.BorderSizePixel = 0
  track.AnchorPoint = Vector2.new(1, 0.5); track.Position = UDim2.new(1, -62, 0.5, 0); track.Size = UDim2.new(0, 100, 0, 26); track.ZIndex = 5
  local bar = Instance.new("Frame", track); bar.Size = UDim2.new(1, 0, 0, 4); bar.AnchorPoint = Vector2.new(0, 0.5); bar.Position = UDim2.new(0, 0, 0.5, 0)
  bar.BackgroundColor3 = COLORS.off; bar.BorderSizePixel = 0; bar.ZIndex = 5; corner(bar, 2)
  local fill = Instance.new("Frame", bar); fill.Size = UDim2.new(0, 0, 1, 0); fill.BackgroundColor3 = S.themeColor or COLORS.accentStrong; fill.BorderSizePixel = 0; fill.ZIndex = 6; corner(fill, 2)
  local knob = Instance.new("Frame", track); knob.Size = UDim2.new(0, 12, 0, 12); knob.AnchorPoint = Vector2.new(0.5, 0.5); knob.Position = UDim2.new(0, 0, 0.5, 0)
  knob.BackgroundColor3 = COLORS.knob; knob.BorderSizePixel = 0; knob.ZIndex = 7; corner(knob, 6)
  local function refresh()
    local v = tonumber((tostring(lbl.Text):gsub("%%", ""))) or minV
    local a = math.clamp((v - minV) / (maxV - minV), 0, 1)
    fill.Size = UDim2.new(a, 0, 1, 0); knob.Position = UDim2.new(a, 0, 0.5, 0)
  end
  lbl:GetPropertyChangedSignal("Text"):Connect(refresh); refresh()
  local function valueFromX(x)
    local w = track.AbsoluteSize.X; if w <= 0 then return minV end
    local a = math.clamp((x - track.AbsolutePosition.X) / w, 0, 1)
    local v = math.floor((minV + a * (maxV - minV)) / step + 0.5) * step
    return math.clamp(tonumber(string.format("%.3f", v)), minV, maxV)
  end
  local dragging, dragInput = false, nil
  track.InputBegan:Connect(function(i)
    if S._anyKeyListening then return end
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
      dragging = true; dragInput = i; onPreview(valueFromX(i.Position.X))
    end
  end)
  UIS.InputChanged:Connect(function(i)
    if not dragging then return end
    if i.UserInputType == Enum.UserInputType.MouseMovement or (i.UserInputType == Enum.UserInputType.Touch and i == dragInput) then
      onPreview(valueFromX(i.Position.X))
    end
  end)
  UIS.InputEnded:Connect(function(i)
    if dragging and (i == dragInput or i.UserInputType == Enum.UserInputType.MouseButton1) then
      dragging = false; dragInput = nil; onCommit(valueFromX(i.Position.X))
    end
  end)
end
end
local function mkValLbl(row, txt)
  local l = Instance.new("TextLabel", row); l.BackgroundColor3 = Color3.fromRGB(18, 18, 20); l.BackgroundTransparency = 0.15; l.BorderSizePixel = 0
  l.Text = txt; l.TextColor3 = COLORS.white; l.Font = Enum.Font.GothamBold; l.TextSize = 11; l.ZIndex = 5; corner(l, 8); return l
end
do
local row = mkRow(pageSYS, 34); mkLabel(row, "GUI Size")
local lbl = mkValLbl(row, string.format("%.0f%%", ((_G._VersincGetGuiScale and _G._VersincGetGuiScale()) or 1) * 100)); UI.guiScaleLbl = lbl
UI.mkSizeSlider(row, lbl, 60, 160, 5,
  function(v) lbl.Text = string.format("%d%%", math.floor(v + 0.5)) end,
  function(v) if _G._VersincApplyGuiScale then _G._VersincApplyGuiScale(v / 100) end end)
end
do
local row = mkRow(pageSYS, 34); mkLabel(row, "Progress Bar Size")
local lbl = mkValLbl(row, tostring(S.progressBarScale or 100) .. "%"); _G.__VersincProgressBarSizeLbl = lbl
UI.mkSizeSlider(row, lbl, 50, 200, 10,
  function(v) if _G._VersincApplyProgressBarScale then _G._VersincApplyProgressBarScale(v) end lbl.Text = tostring(S.progressBarScale or v) .. "%" end,
  function(v) F.saveConfig() end)
end
do
local row = mkRow(pageSYS, 34); mkLabel(row, "Mobile Buttons Size")
local lbl = mkValLbl(row, string.format("%.2f", S.mobileButtonScale or 0.80)); UI.mobileSizeLbl = lbl
UI.mkSizeSlider(row, lbl, 0.30, 2.00, 0.05,
  function(v) S.mobileButtonScale = v; F.applyMobileButtonSize(); lbl.Text = string.format("%.2f", S.mobileButtonScale or v) end,
  function(v) F.saveConfig() end)
end
do
local row = mkRow(pageSYS, 40)
local function mkBtn(idx, text, bg, fg)
  local b = Instance.new("TextButton", row); b.Size = UDim2.new(1/3, -8, 0, 26); b.Position = UDim2.new((idx - 1) / 3, 5, 0.5, -13)
  b.AutoButtonColor = false; b.BackgroundColor3 = bg; b.BorderSizePixel = 0; b.Text = text; b.TextColor3 = fg
  b.Font = Enum.Font.GothamBold; b.TextSize = 10; b.ZIndex = 5; corner(b, 8); return b
end
local saveBtn = mkBtn(1, "SAVE", Color3.fromRGB(18, 18, 20), COLORS.white); stroke(saveBtn, COLORS.stroke, 1, 0.75)
local posBtn = mkBtn(2, "RESET POS", Color3.fromRGB(238, 238, 238), Color3.fromRGB(0, 0, 0))
local allBtn = mkBtn(3, "RESET ALL", Color3.fromRGB(238, 80, 80), Color3.fromRGB(255, 255, 255)); stroke(allBtn, Color3.fromRGB(255, 140, 140), 1, 0.45)
saveBtn.Activated:Connect(function()
  if S._anyKeyListening then return end
  saveBtn.Text = "..."; local ok = F.saveConfig(true)
  pcall(function() if F.saveMobileButtonsOnly then F.saveMobileButtonsOnly() end end)
  saveBtn.Text = ok and "SAVED" or "FAIL"
  if UI.saveStatusLbl then UI.saveStatusLbl.Text = ok and ("Saved " .. os.date("%H:%M:%S")) or "Save failed"; UI.saveStatusLbl.TextColor3 = ok and Color3.fromRGB(100, 220, 160) or Color3.fromRGB(255, 120, 120) end
  task.delay(1.4, function() if saveBtn and saveBtn.Parent then saveBtn.Text = "SAVE" end end)
end)
posBtn.Activated:Connect(function()
  if S._anyKeyListening then return end
  F.resetMobileButtons()
  if UI.mobileSizeLbl then UI.mobileSizeLbl.Text = string.format("%.2f", S.mobileButtonScale or 0.80) end
  if VS.setHideMobileVisual then VS.setHideMobileVisual(false) end
  posBtn.Text = "DONE"; task.delay(1.2, function() if posBtn and posBtn.Parent then posBtn.Text = "RESET POS" end end)
end)
allBtn.Activated:Connect(function()
  if S._anyKeyListening then return end
  allBtn.Text = "..."; local ok = F.resetAllConfig(); allBtn.Text = ok and "DONE" or "OK"
  task.delay(1.5, function() if allBtn and allBtn.Parent then allBtn.Text = "RESET ALL" end end)
end)
end
section(pageSYS, "Protection") VS.setLockGuiVisual = mkToggle(pageSYS, "Lock GUI", function(on) S.guiLocked = on and true or false F.saveConfig() end) task.defer(function() 
if VS.setLockGuiVisual then VS.setLockGuiVisual(S.guiLocked) end end) section(pageSYS, "Mobile") VS.setMoveButtonsVisual = function() end VS.setLockMobileButtonsVisual = VS.setMoveButtonsVisual VS.setAllLockVisual = function() end S.setAllLockVisual = VS.setAllLockVisual VS.setHideMobileVisual = mkToggle(pageSYS, "Hide Mobile Buttons", function(on) S.hideMobileButtons = on and true or false F.applyMobileButtonsHidden(); F.saveConfig() end) lo = 0 UI._kb = { mkRow = mkRow, mkLabel = mkLabel, mkKB = mkKB, section = section, grid = nil }
section = function(parent, text) if parent == pageKEYS then UI._kb.grid = nil end return UI._kb.section(parent, text) end
mkRow = function(parent, h)
  if parent ~= pageKEYS then return UI._kb.mkRow(parent, h) end
  local g = UI._kb.grid
  if not g or not g.Parent then
    g = Instance.new("Frame", pageKEYS); g.Name = "KBGrid"; g.BackgroundTransparency = 1; g.BorderSizePixel = 0; g.Size = UDim2.new(1, 0, 0, 0); g.AutomaticSize = Enum.AutomaticSize.Y; g.LayoutOrder = LO()
    local gl = Instance.new("UIGridLayout", g); gl.CellSize = UDim2.new(0.5, -4, 0, 62); gl.CellPadding = UDim2.new(0, 8, 0, 8); gl.SortOrder = Enum.SortOrder.LayoutOrder
    UI._kb.grid = g
  end
  local card = Instance.new("Frame", g); card.Name = "KBCard"; card.BackgroundColor3 = COLORS.row; card.BackgroundTransparency = 0.15; card.BorderSizePixel = 0; card.LayoutOrder = LO(); card:SetAttribute("KBCard", true); corner(card, 10); stroke(card, COLORS.stroke, 1, 0.78)
  return card
end
mkLabel = function(row, txt)
  if row:GetAttribute("KBCard") then
    local l = Instance.new("TextLabel", row); l.BackgroundTransparency = 1; l.Position = UDim2.new(0, 10, 0, 7); l.Size = UDim2.new(1, -20, 0, 14); l.Text = string.upper((tostring(txt):gsub(" Key$", ""))); l.TextColor3 = COLORS.textDim; l.Font = Enum.Font.GothamBold; l.TextSize = 10; l.TextXAlignment = Enum.TextXAlignment.Left; l.ZIndex = 5
    return l
  end
  return UI._kb.mkLabel(row, txt)
end
mkKB = function(parent, kbEntry, cb)
  local btn = UI._kb.mkKB(parent, kbEntry, cb)
  if parent:GetAttribute("KBCard") then
    btn.Name = "KeyCap"; btn.AnchorPoint = Vector2.new(0, 0); btn.Position = UDim2.new(0, 8, 1, -32); btn.Size = UDim2.new(1, -16, 0, 24)
    btn.BackgroundColor3 = Color3.fromRGB(18, 20, 25); btn.BackgroundTransparency = 0; btn.TextSize = 12; btn.AutoButtonColor = false
    local st = btn:FindFirstChildOfClass("UIStroke"); if st then st.Color = COLORS.stroke; st.Transparency = 0.35 end
  end
  return btn
end
section(pageKEYS, "Speed Keybinds")
do local row = mkRow(pageKEYS, 34); mkLabel(row, "Speed Key"); mkKB(row, KB.SpeedToggle, function(k, isGp) if isGp then KB.SpeedToggle.gp = k; KB.SpeedToggle.kb = nil else KB.SpeedToggle.kb = k; KB.SpeedToggle.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "Lagger Key"); mkKB(row, KB.LaggerToggle, function(k, isGp) if isGp then KB.LaggerToggle.gp = k; KB.LaggerToggle.kb = nil else KB.LaggerToggle.kb = k; KB.LaggerToggle.gp = nil end; F.saveConfig() end) end section(pageKEYS, "Combat Keybinds")
do local row = mkRow(pageKEYS, 34); mkLabel(row, "Bat Bypass Key"); mkKB(row, KB.BatV2, function(k, isGp) if isGp then KB.BatV2.gp = k; KB.BatV2.kb = nil else KB.BatV2.kb = k; KB.BatV2.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "Auto Bat Key"); mkKB(row, KB.AutoBat, function(k, isGp) if isGp then KB.AutoBat.gp = k; KB.AutoBat.kb = nil else KB.AutoBat.kb = k; KB.AutoBat.gp = nil end; F.saveConfig() end) end 
do local row = mkRow(pageKEYS, 34); mkLabel(row, "Reset Key"); mkKB(row, KB.InstaReset, function(k, isGp) if isGp then KB.InstaReset.gp = k; KB.InstaReset.kb = nil else KB.InstaReset.kb = k; KB.InstaReset.gp = nil end; F.saveConfig() end) end section(pageKEYS, "Movement Keybinds") do local row = mkRow(pageKEYS, 34); mkLabel(row, "Auto Left Key"); mkKB(row, KB.AutoLeft, function(k, isGp) if isGp then KB.AutoLeft.gp = k; KB.AutoLeft.kb = nil else KB.AutoLeft.kb = k; KB.AutoLeft.gp = nil end; F.saveConfig() end) end
do local row = mkRow(pageKEYS, 34); mkLabel(row, "Auto Right Key"); mkKB(row, KB.AutoRight, function(k, isGp) if isGp then KB.AutoRight.gp = k; KB.AutoRight.kb = nil else KB.AutoRight.kb = k; KB.AutoRight.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "Drop Key"); mkKB(row, KB.DropBrainrot, function(k, isGp) if isGp then KB.DropBrainrot.gp = k; KB.DropBrainrot.kb = nil else KB.DropBrainrot.kb = k; KB.DropBrainrot.gp = nil end; F.saveConfig() end) end
do local row = mkRow(pageKEYS, 34); mkLabel(row, "TP Down Key"); mkKB(row, KB.TPFloor, function(k, isGp) if isGp then KB.TPFloor.gp = k; KB.TPFloor.kb = nil else KB.TPFloor.kb = k; KB.TPFloor.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "Hide UI Key"); mkKB(row, KB.GuiHide, function(k, isGp) if isGp then KB.GuiHide.gp = k; KB.GuiHide.kb = nil else KB.GuiHide.kb = k; KB.GuiHide.gp = nil end; F.saveConfig() end) end 
mkRow, mkLabel, mkKB, section = UI._kb.mkRow, UI._kb.mkLabel, UI._kb.mkKB, UI._kb.section
-- ===== SKINS PAGE =====
do
local InsertService = game:GetService("InsertService")



-- =====================================================================
-- ANTI LAG ULTRA
-- =====================================================================
local _alSaved = setmetatable({}, { __mode = "k" })
local _alDetached = {}
local _alAnimators = setmetatable({}, { __mode = "k" })
local _alStoppedTracks = setmetatable({}, { __mode = "k" })
local _alGeneration = 0
local _alScanCancel = nil
local _alConns = {}
local _alLightOrig = nil
local _alRunning = false

local AL_LOW_FLAGS = {
    {"DFIntClusterSenderMaxJoinBandwidthBps", "2100000000"},
    {"DFIntClusterSenderMaxUpdateBandwidthBps", "2100000000"},
    {"DFIntServerFramesBetweenJoins", "1"},
    {"DFIntRaknetBandwidthInfluxHundredthsPercentageV2", "10000"},
    {"DFIntConnectionMTUSize", "1400"},
    {"FIntRakNetResendBufferArrayLength", "1024"},
    {"DFIntRakNetNakResendDelayMsMax", "1"},
    {"DFIntWaitOnUpdateNetworkLoopEndedMS", "100"},
    {"DFIntWaitOnRecvFromLoopEndedMS", "100"},
    {"DFIntLargePacketQueueSizeCutoffMB", "1000"},
    {"DFIntSendRakNetStatsInterval", "2147483647"},
    {"DFIntRakNetLoopMs", "1"},
    {"DFIntRakNetSelectTimeoutMs", "1"},
    {"DFIntNetworkClusterPacketCacheNumParallelTasks", "8"},
    {"DFIntReplicationDataCacheNumParallelTasks", "8"},
    {"DFIntMegaReplicatorNumParallelTasks", "16"},
    {"DFIntMaxProcessPacketsStepsPerCyclic", "512"},
    {"DFIntMaxProcessPacketsStepsAccumulated", "0"},
    {"DFIntMaxProcessPacketsJobScaling", "1000"},
    {"DFIntClientPacketMaxFrameMicroseconds", "200000"},
    {"DFIntClientPacketExcessMicroseconds", "10000"},
    {"DFIntClientPacketMinMicroseconds", "1"},
    {"DFIntClientPacketMaxDelayMs", "1"},
    {"DFIntMaxWaitTimeBeforeForcePacketProcessMS", "1"},
    {"DFIntMaxFrameBufferSize", "4"},
    {"DFIntBufferCompressionThreshold", "100"},
    {"DFIntOverrideISRReplicatorStepBandwidthBytes", "131072"},
    {"DFIntTaskSchedulerJobInitThreads", "8"},
    {"DFIntTaskSchedulerJobInGameThreads", "8"},
    {"FIntTaskSchedulerAutoThreadLimit", "16"},
    {"FIntTaskSchedulerAsyncTasksMinimumThreadCount", "4"},
    {"DFIntRuntimeConcurrency", "16"},
    {"FIntSimWorldTaskQueueParallelTasks", "20"},
    {"DFIntHttpBatchLimit", "256"},
    {"FIntHttpBatchLimit", "256"},
    {"DFIntHttpCurlConnectionCacheSize", "512"},
    {"FIntDefaultMeshCacheSizeMB", "512"},
    {"DFIntMemCacheMaxCapacityMB", "256"},
    {"DFIntNumAssetsMaxToPreload", "1"},
    {"DFFlagEnableSoundPreloading", "false"},
    {"FFlagSlimContentProvider", "true"},
    {"DFFlagDebugSkipMeshVoxelizer", "true"},
    {"DFFlagTextureQualityOverrideEnabled", "true"},
    {"DFIntTextureQualityOverride", "0"},
    {"FIntDebugTextureManagerSkipMips", "7"},
    {"DFIntDebugLimitMinTextureResolutionWhenSkipMips", "8"},
    {"FFlagTM2SkipMipsForUnstreamable2", "true"},
    {"DFFlagDoNotSkipMipsBasedOnSystemMemoryPS", "true"},
    {"FFlagRenderUseTextureManager224", "false"},
    {"DFIntDebugFRMQualityLevelOverride", "1"},
    {"DFFlagDebugPauseVoxelizer", "true"},
    {"FFlagFastGPULightCulling3", "true"},
    {"FIntRenderLocalLightFadeInMs", "0"},
    {"FIntRenderLocalLightUpdatesMax", "1"},
    {"FIntRenderShadowmapBias", "0"},
    {"FIntSSAOMipLevels", "0"},
    {"FIntDebugForceMSAASamples", "1"},
    {"FIntDebugFRMOptionalMSAALevelOverride", "0"},
    {"FIntRobloxGuiBlurIntensity", "0"},
    {"FIntFRMMinGrassDistance", "0"},
    {"FIntFRMMaxGrassDistance", "0"},
    {"DFFlagCoreScriptTelemetry2", "false"},
    {"DFFlagBrowserTrackerIdTelemetryEnabled", "false"},
    {"FFlagPerfDataOnTelemetryV2", "false"},
    {"FFlagSendRenderFidelityTelemetry2", "false"},
    {"FFlagEnableTelemetryServiceMemoryCPUInfo", "false"},
    {"DFIntTelemetryProfilerHundredthsPercentage", "0"},
    {"FIntTelemetryProfilerFrequency", "0"},
    {"FIntPerformanceTelemetryQueueProcessLimit", "0"},
    {"DFIntContentProviderPreloadHangTelemetryHundredthsPercentage", "0"},
}

local function _alApplyLowFlags()
    local env = (getgenv and getgenv()) or _G
    local setter = rawget(env, "setfflag") or rawget(_G, "set_fflag")
    local getter = rawget(env, "getfflag") or rawget(_G, "get_fflag")
    if type(setter) ~= "function" then return end
    for _, flag in ipairs(AL_LOW_FLAGS) do
        local canSet = true
        if type(getter) == "function" then
            local ok, current = pcall(getter, flag[1])
            canSet = ok and current ~= nil
        end
        if canSet then pcall(setter, flag[1], tostring(flag[2])) end
    end
end

local function _alSaveLighting()
    if _alLightOrig then return end
    _alLightOrig = {
        Brightness = Lighting.Brightness,
        ClockTime = Lighting.ClockTime,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        Ambient = Lighting.Ambient,
        GlobalShadows = Lighting.GlobalShadows,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
        FogStart = Lighting.FogStart,
        FogEnd = Lighting.FogEnd,
    }
end

local function _alApplyLowPermanentSettings()
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    pcall(function()
        UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.FogStart = 0
        Lighting.FogEnd = 1e10
    end)
    pcall(function()
        local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
        if atmosphere then
            atmosphere.Density = 0
            atmosphere.Glare = 0
            atmosphere.Haze = 0
        end
    end)
    pcall(function()
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.Decoration = false
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            local clouds = terrain:FindFirstChildOfClass("Clouds")
            if clouds then clouds.Enabled = false end
        end
    end)
end

local function _alChange(object, property, value)
    pcall(function()
        local original = object[property]
        if original == value then return end
        object[property] = value
        local bucket = _alSaved[object]
        if not bucket then bucket = {}; _alSaved[object] = bucket end
        if not bucket[property] then bucket[property] = { value = original } end
    end)
end

local function _alIsProtectedVisual(object)
    local char = LP.Character
    if char and (object == char or object:IsDescendantOf(char)) then return true end
    local parent = object
    while parent and parent ~= workspace do
        if parent:IsA("LayerCollector") or parent:IsA("GuiObject") or parent:IsA("GuiBase2d") then
            return true
        end
        local name = parent.Name or ""
        if name:match("^Crystal") or name:match("^Eclipse") or name:match("^ESP_")
            or name:match("^BloodHounds") or name:match("^Yout") then
            return true
        end
        parent = parent.Parent
    end
    return false
end

function applyAntiLagDerender(obj)
    pcall(function()
        if not _alRunning then return end
        if _alIsProtectedVisual(obj) then return end

        if obj:IsA("Terrain") then
            _alChange(obj, "Decoration", false)
            _alChange(obj, "WaterWaveSize", 0)
            _alChange(obj, "WaterWaveSpeed", 0)
            _alChange(obj, "WaterReflectance", 0)
            _alChange(obj, "WaterTransparency", 1)
        end
        if obj:IsA("BasePart") then
            _alChange(obj, "Material", Enum.Material.Plastic)
            _alChange(obj, "MaterialVariant", "")
            _alChange(obj, "Reflectance", 0)
            _alChange(obj, "CastShadow", false)
            if obj:IsA("MeshPart") then
                _alChange(obj, "TextureID", "")
                _alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
                _alChange(obj, "DoubleSided", false)
            elseif obj:IsA("PartOperation") then
                _alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
            end
        elseif obj:IsA("SpecialMesh") then
            _alChange(obj, "TextureId", "")
        elseif obj:IsA("SurfaceAppearance") then
            _alDetached[obj] = true
            _alChange(obj, "Parent", nil)
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            _alChange(obj, "Transparency", 1)
            _alChange(obj, "Texture", "")
        elseif obj:IsA("ParticleEmitter") then
            _alChange(obj, "Enabled", false)
            _alChange(obj, "Rate", 0)
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Trail") then
            _alChange(obj, "Enabled", false)
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke")
            or obj:IsA("Sparkles") or obj:IsA("Light") or obj:IsA("PostEffect")
            or obj:IsA("Clouds") then
            _alChange(obj, "Enabled", false)
        elseif obj:IsA("Atmosphere") then
            _alChange(obj, "Density", 0)
            _alChange(obj, "Haze", 0)
            _alChange(obj, "Glare", 0)
        elseif obj:IsA("Sky") then
            for _, face in ipairs({"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp","SunTextureId","MoonTextureId"}) do
                _alChange(obj, face, "")
            end
            _alChange(obj, "StarCount", 0)
            _alChange(obj, "CelestialBodiesShown", false)
        elseif obj:IsA("Shirt") then
            _alChange(obj, "ShirtTemplate", "")
        elseif obj:IsA("Pants") then
            _alChange(obj, "PantsTemplate", "")
        elseif obj:IsA("ShirtGraphic") then
            _alChange(obj, "Graphic", "")
        elseif obj:IsA("Animator") then
            if not _alAnimators[obj] then
                local char = LP.Character
                if not (char and obj:IsDescendantOf(char)) then
                    _alAnimators[obj] = true
                    local token = _alGeneration
                    local ok, conn = pcall(function()
                        return obj.AnimationPlayed:Connect(function(track)
                            if not _alRunning or _alGeneration ~= token then return end
                            task.defer(function()
                                if _alRunning and _alGeneration == token then
                                    pcall(function() track:Stop(0) end)
                                end
                            end)
                        end)
                    end)
                    if ok then table.insert(_alConns, conn) end
                    pcall(function()
                        for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
                            if track.IsPlaying then
                                _alStoppedTracks[track] = {
                                    animator = obj,
                                    time = track.TimePosition,
                                    speed = track.Speed,
                                }
                                track:Stop(0)
                            end
                        end
                    end)
                end
            end
        end
    end)
end

function enableAntiLag()
    if _alRunning then return end
    _alRunning = true
    antiLagEnabled = true
    _alGeneration = _alGeneration + 1
    local token = _alGeneration

    _alSaveLighting()
    _alApplyLowFlags()
    _alApplyLowPermanentSettings()

    for _, delaySeconds in ipairs({2, 6, 12, 20}) do
        task.delay(delaySeconds, function()
            if _alRunning and _alGeneration == token then
                _alApplyLowFlags()
            end
        end)
    end

    pcall(function() game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen() end)

    table.insert(_alConns, workspace.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
        end)
    end))
    table.insert(_alConns, Lighting.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
        end)
    end))

    local function walkBatched(roots, apply, shouldContinue)
        task.spawn(function()
            local pending = {}
            for _, root in ipairs(roots) do
                if root then
                    local ok, children = pcall(function() return root:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                end
            end
            while #pending > 0 and _alRunning and _alGeneration == token and shouldContinue() do
                local deadline = os.clock() + 0.0008
                while #pending > 0 and os.clock() < deadline do
                    local obj = table.remove(pending)
                    pcall(apply, obj)
                    local ok, children = pcall(function() return obj:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                end
                RunService.Heartbeat:Wait()
            end
        end)
    end

    walkBatched({workspace, Lighting}, applyAntiLagDerender, function()
        return _alRunning and _alGeneration == token
    end)
end

function disableAntiLag()
    if not _alRunning then
        antiLagEnabled = false
        return
    end
    _alRunning = false
    antiLagEnabled = false
    _alGeneration = _alGeneration + 1

    if _alScanCancel then pcall(_alScanCancel); _alScanCancel = nil end

    for _, conn in ipairs(_alConns) do pcall(function() conn:Disconnect() end) end
    _alConns = {}

    for object, properties in pairs(_alSaved) do
        for property, original in pairs(properties) do
            pcall(function() object[property] = original.value end)
        end
    end
    _alSaved = setmetatable({}, { __mode = "k" })
    _alDetached = {}
    _alAnimators = setmetatable({}, { __mode = "k" })

    for track, state in pairs(_alStoppedTracks) do
        pcall(function()
            if state.animator.Parent and not track.IsPlaying then
                track:Play(0, 1, state.speed)
                track.TimePosition = state.time
            end
        end)
    end
    _alStoppedTracks = setmetatable({}, { __mode = "k" })

    if _alLightOrig then
        pcall(function()
            Lighting.Brightness = _alLightOrig.Brightness
            Lighting.ClockTime = _alLightOrig.ClockTime
            Lighting.OutdoorAmbient = _alLightOrig.OutdoorAmbient
            Lighting.Ambient = _alLightOrig.Ambient
            Lighting.GlobalShadows = _alLightOrig.GlobalShadows
            Lighting.EnvironmentDiffuseScale = _alLightOrig.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = _alLightOrig.EnvironmentSpecularScale
            Lighting.FogStart = _alLightOrig.FogStart
            Lighting.FogEnd = _alLightOrig.FogEnd
        end)
    end
end


end
UIS.InputBegan:Connect(function(input, gpe) if S._anyKeyListening then return end if input.UserInputType == Enum.UserInputType.Keyboard then
if gpe or UIS:GetFocusedTextBox() then return end elseif not isGamepadInput(input) then return end if not isBindableInput(input) then return end local kc = input.KeyCode if kbMatch(KB.LaggerToggle, kc) then F.toggleLaggerMode(); F.saveConfig() elseif kbMatch(KB.SpeedToggle, kc) then F.toggleCarryMode(); F.saveConfig() elseif kbMatch(KB.DropBrainrot, kc) then F.runDrop() elseif kbMatch(KB.TPFloor, kc) then F.runTPFloor() elseif kbMatch(KB.InstaReset, kc) then if F.doInstaReset then F.doInstaReset() end elseif kbMatch(KB.AutoLeft, kc) then S.autoLeftEnabled = not S.autoLeftEnabled
if S.autoLeftEnabled then F.queueAutoLeftStart() else F.stopAutoLeft() end if S.autoLeftSetVisual then S.autoLeftSetVisual(S.autoLeftEnabled) end elseif kbMatch(KB.AutoRight, kc) then S.autoRightEnabled = not S.autoRightEnabled if S.autoRightEnabled then F.queueAutoRightStart() else F.stopAutoRight() end if S.autoRightSetVisual then S.autoRightSetVisual(S.autoRightEnabled) end elseif kbMatch(KB.AutoBat, kc) then if not S.autoBatEnabled then F.queueAutoBatStart() if S.autoBatSetVisual then S.autoBatSetVisual(true) end else S.autoBatEnabled = false; S.disableAutoBat()
if S.autoBatSetVisual then S.autoBatSetVisual(false) end end elseif kbMatch(KB.BatV2, kc) then if F.toggleAimbotBatV2 then F.toggleAimbotBatV2() end elseif kbMatch(KB.GuiHide, kc) then if main.Visible then hideGui() else showGui() end end end) do local ibGui = Instance.new("ScreenGui"); ibGui.Name = "PrimeVSInfoBar"; ibGui.ResetOnSpawn = false; ibGui.IgnoreGuiInset = true; ibGui.DisplayOrder = 12 local okp = pcall(function() if gethui then ibGui.Parent = gethui() end end) if not ibGui.Parent then pcall(function() ibGui.Parent = game:GetService("CoreGui") end) end
if not ibGui.Parent then ibGui.Parent = LP:WaitForChild("PlayerGui") end local IB_BG     = Color3.fromRGB(6, 6, 8); local IB_BORDER = COLORS.stroke; local IB_VAL    = COLORS.white; local IB_TRACK  = Color3.fromRGB(24, 24, 28); local infoBar = Instance.new("Frame", ibGui); infoBar.Name = "StealBar"; infoBar.Size = UDim2.new(0, 380, 0, 68); infoBar.Position = UDim2.new(0.5, -190, 1, -82) do local sp = S.stealBarPos if type(sp) == "table" and tonumber(sp.xs) and tonumber(sp.ys) then infoBar.Position = UDim2.new(tonumber(sp.xs), tonumber(sp.xo) or 0, tonumber(sp.ys), tonumber(sp.yo) or 0) end
end infoBar.BackgroundColor3 = IB_BG; infoBar.BackgroundTransparency = 0; infoBar.BorderSizePixel = 0; infoBar.Active = true; infoBar.Visible = false; corner(infoBar, 16); stroke(infoBar, IB_BORDER, 1.5, 0.3)
local ibBg = Instance.new("ImageLabel", infoBar); ibBg.Name = "StealBarBg"; ibBg.Size = UDim2.new(1, 0, 1, 0); ibBg.Position = UDim2.new(0, 0, 0, 0); ibBg.BackgroundTransparency = 1; ibBg.BorderSizePixel = 0; ibBg.ScaleType = Enum.ScaleType.Crop; ibBg.ZIndex = 1; ibBg.ImageTransparency = 1; ibBg.Visible = false
task.spawn(function()
    local img = resolveBgId("https://kastor-box.lovable.app/api/public/f/l70w5a6y.png")
    if ibBg and ibBg.Parent then ibBg.Image = img end
end) do local pbScale = Instance.new("UIScale", infoBar); pbScale.Name = "PBScale"; _G.__VersincProgressBarScaleObj = pbScale if _G._VersincApplyProgressBarScale then _G._VersincApplyProgressBarScale(S.progressBarScale or 100) else pbScale.Scale = ((tonumber(S.progressBarScale) or 100) / 100) end end do
local avRing = Instance.new("Frame", infoBar); avRing.Name = "AvatarRing"; avRing.Visible = false; avRing.Size = UDim2.new(0, 36, 0, 36); avRing.Position = UDim2.new(0, 8, 0.5, -18); avRing.BackgroundColor3 = IB_BORDER; avRing.BorderSizePixel = 0; avRing.ZIndex = 3; corner(avRing, 18); local av = Instance.new("ImageLabel", avRing); av.Size = UDim2.new(1, -2, 1, -2); av.Position = UDim2.new(0, 1, 0, 1); av.BackgroundColor3 = IB_BG; av.BorderSizePixel = 0; av.ScaleType = Enum.ScaleType.Crop; av.ZIndex = 4; corner(av, 17) pcall(function()
av.Image = Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end) end do local acc = Instance.new("Frame", infoBar); acc.Visible = false; acc.Size = UDim2.new(0, 2, 0.55, 0); acc.Position = UDim2.new(0, 0, 0.225, 0); acc.BackgroundColor3 = IB_VAL; acc.BackgroundTransparency = 0.2; acc.BorderSizePixel = 0; corner(acc, 2) end local function _pingMs() local ms = 0 pcall(function() local Stats = game:GetService("Stats") local item = Stats.Network.ServerStatsItem:FindFirstChild("Data Ping") if item then local v = item:GetValue()
if type(v) == "number" then ms = math.floor(v + 0.5) elseif type(v) == "string" then ms = math.floor(tonumber((v:match("[%d%.]+")) or 0) + 0.5) end end end) if ms <= 0 then pcall(function() ms = math.floor(((LP:GetNetworkPing() or 0) * 1000) + 0.5) end) end return math.max(0, ms) end local function _clock() local t = os.date("*t"); local h, ampm = t.hour, "AM" if h >= 12 then ampm = "PM"; if h > 12 then h = h - 12 end end if h == 0 then h = 12 end return string.format("%d:%02d %s", h, t.min, ampm) end local _execName = nil local function _executor() if _execName then return _execName end
local name pcall(function() if identifyexecutor then local a, b = identifyexecutor(); name = a or b end end) if not name or name == "" then pcall(function() if getexecutorname then name = getexecutorname() end end) end if type(name) ~= "string" or name == "" then name = "Unknown" end name = tostring(name):gsub("^%s+", ""):gsub("%s+$", "") if #name > 12 then name = name:sub(1, 12) end _execName = name return name end local _fpsV, _fpsN, _fpsT = 60, 0, os.clock() pcall(function() RunService.RenderStepped:Connect(function() _fpsN = _fpsN + 1 local n = os.clock() if n - _fpsT >= 0.5 then _fpsV = math.floor(_fpsN / (n - _fpsT) + 0.5); _fpsN = 0; _fpsT = n end end) end) local function _infoText() return "FPS: " .. tostring(_fpsV) .. "      PING: " .. tostring(_pingMs()) end
progressRadLbl = Instance.new("TextLabel", infoBar); progressRadLbl.Size = UDim2.new(1, -130, 0, 18); progressRadLbl.Position = UDim2.new(0, 16, 0, 29); progressRadLbl.BackgroundTransparency = 1; progressRadLbl.Text = _infoText(); progressRadLbl.TextColor3 = IB_VAL; progressRadLbl.Font = Enum.Font.GothamBold; progressRadLbl.TextSize = 14; progressRadLbl.TextXAlignment = Enum.TextXAlignment.Left; progressRadLbl.TextTruncate = Enum.TextTruncate.AtEnd; progressRadLbl.ZIndex = 3; progressPct = Instance.new("TextLabel", infoBar); progressPct.Size = UDim2.new(0, 100, 0, 22); progressPct.Position = UDim2.new(1, -116, 0, 26); progressPct.BackgroundTransparency = 1; progressPct.Text = "SEARCHING"; progressPct.TextColor3 = IB_VAL; progressPct.Font = Enum.Font.GothamBlack; progressPct.TextSize = 16; progressPct.TextXAlignment = Enum.TextXAlignment.Right; progressPct.ZIndex = 3 do local ttl = Instance.new("TextLabel", infoBar); ttl.Name = "StealTitle"; ttl.Size = UDim2.new(1, -130, 0, 24); ttl.Position = UDim2.new(0, 16, 0, 5); ttl.BackgroundTransparency = 1; ttl.Text = "AUTO STEAL"; ttl.TextColor3 = IB_VAL; ttl.Font = Enum.Font.GothamBlack; ttl.TextSize = 19; ttl.TextXAlignment = Enum.TextXAlignment.Left; ttl.ZIndex = 3 end
do local pTrack = Instance.new("Frame", infoBar); pTrack.Size = UDim2.new(1, -32, 0, 10); pTrack.Position = UDim2.new(0, 16, 0, 53); pTrack.BackgroundColor3 = IB_TRACK; pTrack.BorderSizePixel = 0; pTrack.ZIndex = 2 corner(pTrack, 5); progressFill = Instance.new("Frame", pTrack); progressFill.Size = UDim2.new(0, 0, 1, 0); progressFill.BackgroundColor3 = stealBarColor(); progressFill.BorderSizePixel = 0; progressFill.ZIndex = 3 corner(progressFill, 5) end pcall(function() if S.sprayDecor then S.sprayDecor(infoBar, {r = 16, n = 7, seed = 11, tagSize = 30, drips = 5}) end end) do local dn, ds, sp, moved = false, nil, nil, false local function persistStealBar()
local p = infoBar.Position; S.stealBarPos = { xs = p.X.Scale, xo = p.X.Offset, ys = p.Y.Scale, yo = p.Y.Offset } pcall(function() if F.saveConfig then F.saveConfig(true) end end) end infoBar.InputBegan:Connect(function(inp) if S.guiLocked == true then return end if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dn = true; moved = false; ds = inp.Position; sp = infoBar.Position inp.Changed:Connect(function() if inp.UserInputState == Enum.UserInputState.End then dn = false if moved then persistStealBar() end end end) end end)
UIS.InputChanged:Connect(function(inp) if dn and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then if S.guiLocked == true then dn = false; return end local d = inp.Position - ds; moved = true; infoBar.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y) end end) end task.spawn(function() while infoBar and infoBar.Parent do task.wait(0.25) pcall(function() infoBar.Visible = autoStealEnabled == true progressRadLbl.Text = _infoText() end) end end) end end function F.loadConfigKeys() local raw = nil
if _isfile(CONFIG_FILE) then raw = _readfile(CONFIG_FILE) elseif _isfile(CONFIG_FILE_LEGACY) then raw = _readfile(CONFIG_FILE_LEGACY) end if not raw or raw == "" then return end local ok,cfg=pcall(function() return HS:JSONDecode(raw) end) if not ok or not cfg then return end _savedCfg=cfg S.savedVX7Outfit = tonumber(cfg.vx7Outfit) or 0 local function lk(e,d) if type(d)~="table" then return end;if d.kb and Enum.KeyCode[d.kb] then e.kb=Enum.KeyCode[d.kb] end;if d.gp and Enum.KeyCode[d.gp] then e.gp=Enum.KeyCode[d.gp] end end
lk(KB.DropBrainrot,cfg.dropBrainrotKey);lk(KB.AutoLeft,cfg.autoLeftKey);lk(KB.AutoRight,cfg.autoRightKey); lk(KB.AutoBat,cfg.autoBatKey);lk(KB.TPBat,cfg.tpBatKey);lk(KB.BatV2,cfg.batV2Key);lk(KB.AimbotV2,cfg.aimbotV2Key);lk(KB.LaggerToggle,cfg.laggerToggleKey); lk(KB.TPFloor,cfg.tpFloorKey);lk(KB.InstaReset,cfg.instaResetKey);lk(KB.GuiHide,cfg.guiHideKey);lk(KB.SpeedToggle,cfg.speedToggleKey) if cfg.normalSpeed then NS=cfg.normalSpeed end if cfg.carrySpeed then CS=cfg.carrySpeed end if cfg.selectedStealMode == "V1" or cfg.selectedStealMode == "V2" then selectedStealMode = cfg.selectedStealMode else selectedStealMode = "V1" end if YoutSetStealMode then pcall(YoutSetStealMode, selectedStealMode) end if UI and UI.stealModeLbl then UI.stealModeLbl.Text = selectedStealMode end if cfg.youtAntiBat == true and startAntiBat then pcall(startAntiBat) if VS.setYoutAntiBatVisual then pcall(VS.setYoutAntiBatVisual, true) end end if type(cfg.youtOutfitIndex) == "number" and YoutSetOutfitIndex then pcall(YoutSetOutfitIndex, cfg.youtOutfitIndex) if UI and UI.outfitLbl and YoutGetOutfitLabel then UI.outfitLbl.Text = YoutGetOutfitLabel() end end if type(cfg.aceStealRadii)=="table" then
AceStealRadii.Normal = tonumber(cfg.aceStealRadii.Normal) or AceStealRadii.Normal; AceStealRadii.Semi = tonumber(cfg.aceStealRadii.Semi) or AceStealRadii.Semi end if cfg.grabRadius and type(cfg.grabRadius)=="number" then autoStealRadius=cfg.grabRadius; Steal.StealRadius=cfg.grabRadius elseif selectedStealMode=="Semi" then autoStealRadius=AceStealRadii.Semi; Steal.StealRadius=autoStealRadius else autoStealRadius=AceStealRadii.Normal; Steal.StealRadius=autoStealRadius end if cfg.stealDuration and type(cfg.stealDuration)=="number" and cfg.stealDuration >= 0.1 then
Steal.StealDuration = cfg.stealDuration end if cfg.autoGrabStopEnabled ~= nil then autoGrabStopEnabled = cfg.autoGrabStopEnabled == true; Steal.AutoGrabStopEnabled = autoGrabStopEnabled end if cfg.autoGrabStopTime and type(cfg.autoGrabStopTime)=="number" and cfg.autoGrabStopTime > 0 then autoGrabStopTime = cfg.autoGrabStopTime; Steal.AutoGrabStopTime = cfg.autoGrabStopTime end if cfg.autoGrabDelayRadius and type(cfg.autoGrabDelayRadius)=="number" and cfg.autoGrabDelayRadius > 0 then autoGrabDelayRadius = cfg.autoGrabDelayRadius; Steal.AutoGrabDelayRadius = cfg.autoGrabDelayRadius end
Steal.StealRadius = tonumber(autoStealRadius) or Steal.StealRadius or 20 if cfg.laggerSpeed and type(cfg.laggerSpeed)=="number" then S.LAGGER_SPEED=cfg.laggerSpeed end if cfg.laggerCarrySpeed and type(cfg.laggerCarrySpeed)=="number" then S.LAGGER_CARRY_SPEED=cfg.laggerCarrySpeed end if cfg.autoTPHeight and type(cfg.autoTPHeight)=="number" then S.autoTPHeight=cfg.autoTPHeight end if cfg.autoSwing~=nil then S.autoSwingEnabled=cfg.autoSwing==true end if cfg.guiScale and type(cfg.guiScale)=="number" then task.defer(function()
if _G._VersincApplyGuiScale then _G._VersincApplyGuiScale(cfg.guiScale) end end) end if cfg.aimbotSpeed and type(cfg.aimbotSpeed) == "number" and cfg.aimbotSpeed > 0 then AIMBOT_SPEED = cfg.aimbotSpeed end tpBatMode = 1 if KB.TPBat.kb then TP_BAT_KEY = KB.TPBat.kb end if KB.TPBat.gp then TP_BAT_CONTROLLER = KB.TPBat.gp end
if cfg.tpBatLegacyKey and Enum.KeyCode[cfg.tpBatLegacyKey] and not (cfg.tpBatKey and type(cfg.tpBatKey)=="table") then TP_BAT_KEY = Enum.KeyCode[cfg.tpBatLegacyKey]; KB.TPBat.kb = TP_BAT_KEY end if type(cfg.mobileButtonPositions) == "table" then _G.VersincMobileButtonPositions = cfg.mobileButtonPositions end if cfg.mobileButtonScale and type(cfg.mobileButtonScale) == "number" then S.mobileButtonScale = cfg.mobileButtonScale end if cfg.hideMobileButtons ~= nil then S.hideMobileButtons = cfg.hideMobileButtons == true end if cfg.allLockButtons ~= nil then
S.allLockButtons = cfg.allLockButtons == true pcall(function() if VS and VS.setAllLockVisual then VS.setAllLockVisual(S.allLockButtons) end end) end if cfg.lockMobileButtons ~= nil then S.lockMobileButtons = cfg.lockMobileButtons == true end if cfg.moveButtons ~= nil then S.moveButtons = cfg.moveButtons == true end if type(cfg.stealBarPos) == "table" then S.stealBarPos = cfg.stealBarPos end if cfg.progressBarScale ~= nil then S.progressBarScale = math.clamp(tonumber(cfg.progressBarScale) or 100, 50, 200)
pcall(function() if _G._VersincApplyProgressBarScale then _G._VersincApplyProgressBarScale(S.progressBarScale) end end) end end function F.loadConfigState() local cfg=_savedCfg;if not cfg then return end if cfg.themeName and type(cfg.themeName)=="string" then S.currentThemeName = (cfg.themeName == "WHITE" and "BLUE" or cfg.themeName) task.defer(function()
if _G._VersincApplyTheme then _G._VersincApplyTheme(cfg.themeName == "WHITE" and "BLUE" or cfg.themeName) end end) end if UI.normalBox then UI.normalBox.Text=tostring(NS) end if UI.carryBox then UI.carryBox.Text=tostring(CS) end if UI.radInput then UI.radInput.Text = tostring(autoStealRadius or Steal.StealRadius or 20) end if UI.stealDurInput then UI.stealDurInput.Text = tostring(Steal.StealDuration or 1.3) end if UI.stopTimeInput then UI.stopTimeInput.Text = tostring(autoGrabStopTime or Steal.AutoGrabStopTime or 1.00) end
if UI.delayRadInput then UI.delayRadInput.Text = tostring(autoGrabDelayRadius or Steal.AutoGrabDelayRadius or 8) end if progressRadLbl then progressRadLbl.Text = string.format("Radius: %.0f", autoStealRadius or Steal.StealRadius or 20) end if UI.laggerBox then UI.laggerBox.Text=tostring(S.LAGGER_SPEED) end if UI.laggerCarryBox then UI.laggerCarryBox.Text=tostring(S.LAGGER_CARRY_SPEED) end if UI.autoTPHeightBox then UI.autoTPHeightBox.Text=tostring(S.autoTPHeight) end if VS.setAutoGrabStopVisual then pcall(function() VS.setAutoGrabStopVisual(autoGrabStopEnabled == true) end) end
task.spawn(function() task.wait(0.2) if cfg.antiRagdollMode and type(cfg.antiRagdollMode)=="number" then S.antiRagdollMode = (cfg.antiRagdollMode == 2) and 2 or 1 end if cfg.aimbotMode and type(cfg.aimbotMode)=="number" then S.aimbotMode = (cfg.aimbotMode == 2) and 2 or 1 end pcall(function() if S.refreshAimbotMode then S.refreshAimbotMode() end end) if cfg.youtAntiBat == true then task.spawn(function() task.wait(0.8) pcall(function() if startAntiBat then startAntiBat() end end) pcall(function() if VS and VS.setAntiBatVisual then VS.setAntiBatVisual(true) end end) end) end if cfg.antiRagdoll then S.antiRagdollEnabled=true if VS.setAntiRagVisual then VS.setAntiRagVisual(true) end task.wait(0.3); F.startAntiRagdoll() end if cfg.antiDieEnabled then S.antiDieEnabled = true if VS.setAntiDieVisual then VS.setAntiDieVisual(true) end F.startAntiDie() end if cfg.antiFlingShieldEnabled then
S.antiFlingShieldEnabled = true if VS.setAntiFlingVisual then VS.setAntiFlingVisual(true) end F.startAntiFlingShield() end if cfg.removeAccessories then S.removeAccessoriesEnabled = true if VS.setRemoveAccVisual then VS.setRemoveAccVisual(true) end F.startRemoveAccessories() end if cfg.infJumpMode == "manual" or cfg.infJumpMode == "hold" then S.infJumpMode = cfg.infJumpMode if UI.infJumpModeBtn then UI.infJumpModeBtn.Text = (S.infJumpMode == "manual") and "Manual" or "Hold" end end if cfg.infJump then infJumpEnabled = true if VS.setInfJumpVisual then VS.setInfJumpVisual(true) end
F.startInfJump() end if cfg.mirrorTPDown then F.setMirrorTPDown(true) if VS.setMirrorTPVisual then VS.setMirrorTPVisual(true) end end if cfg.aimbotSpeed and type(cfg.aimbotSpeed) == "number" and cfg.aimbotSpeed > 0 then AIMBOT_SPEED = cfg.aimbotSpeed if UI.aimbotSpeedBox then UI.aimbotSpeedBox.Text = tostring(AIMBOT_SPEED) end end if cfg.aimbotV1 == true then S.aimbotMode = 1; if setAimbotState then setAimbotState(true) end elseif cfg.aimbotV2 == true then S.aimbotMode = 2; if setAimbotState then setAimbotState(true) end elseif cfg.aimbot then if setAimbotState then setAimbotState(true) end end if VS.setAimbotVisual then VS.setAimbotVisual(aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true)) end if cfg.batBypassVersion and F.setBatBypassVersion then pcall(F.setBatBypassVersion, cfg.batBypassVersion) end if cfg.batBypassSpeed and F.setBatBypassSpeed then pcall(F.setBatBypassSpeed, cfg.batBypassSpeed) end pcall(function() if UI.batBypassSpeedBox and F.getBatBypassSpeed then UI.batBypassSpeedBox.Text = tostring(F.getBatBypassSpeed()) end end) if cfg.tronTrailEnabled ~= nil and F.setTronTrail then pcall(F.setTronTrail, cfg.tronTrailEnabled == true, true) end if cfg.batV2 and F.startAimbotBatV2 then F.startAimbotBatV2() end if false and cfg.antiBatBypass then S.antiBatBypassEnabled = true if F.startAimbotBypassAntiBat then pcall(F.startAimbotBypassAntiBat)
elseif setAimbotState and (S.aimbotMode or 1) == 2 then setAimbotState(true) end if VS.setAntiBatBypassVisual then VS.setAntiBatBypassVisual(true) end if VS.setAimbotVisual and (S.aimbotMode or 1) == 2 then VS.setAimbotVisual(true) end end if tpBatModeLbl then tpBatModeLbl.Text = "V1" end if cfg.autoLeft then task.defer(function() task.wait(0.4)
if F.queueAutoLeftStart then F.queueAutoLeftStart() end if S.autoLeftSetVisual then S.autoLeftSetVisual(true) end end) end if cfg.autoRight then task.defer(function() task.wait(0.45) if F.queueAutoRightStart then F.queueAutoRightStart() end if S.autoRightSetVisual then S.autoRightSetVisual(true) end end) end if cfg.autoStealEnabled then if VS.setInstaGrab then VS.setInstaGrab(true) end pcall(startAutoSteal) end if cfg.medusaCounter then S.medusaCounterEnabled=true;if VS.setMedusaVisual then VS.setMedusaVisual(true) end end if cfg.medusaReset or cfg.autoResetOnMedEnabled then
S.medusaResetEnabled=true; S.autoResetOnMedEnabled=true if VS.setMedusaResetVisual then VS.setMedusaResetVisual(true) end end if S.medusaCounterEnabled or S.medusaResetEnabled then F.setupMedusa(LP.Character) end if cfg.batCounter then S.batCounterEnabled=true;if VS.setBatCounterVisual then VS.setBatCounterVisual(true) end;S.startBatCounter() end if cfg.laggerMode then S.laggerToggled=true;S.speedMode=false;S.laggerPhase=cfg.laggerCarryMode and 2 or 1;F.refreshSpeedModeLabel() elseif cfg.carryMode then S.speedMode=false;F.toggleCarryMode() end if cfg.autoCarrySpeedEnabled then
S.autoCarrySpeedEnabled = true if S.setAutoCarrySpeedVisual then S.setAutoCarrySpeedVisual(true) end end if cfg.noPlayerCollisionEnabled then F.enableNoPlayerCollision() if VS.setNoPlayerCollisionVisual then VS.setNoPlayerCollisionVisual(true) end end if cfg.safeModeEnabled then S.safeModeEnabled = true if VS.setSafeModeVisual then VS.setSafeModeVisual(true) end end if cfg.autoTPEnabled then S.autoTPEnabled=true;if VS.setAutoTPVisual then VS.setAutoTPVisual(true) end;F.startAutoTP() end if VS.setAutoSwingVisual then VS.setAutoSwingVisual(S.autoSwingEnabled) end
if cfg.autoBat then S.autoBatEnabled=true;if S.autoBatSetVisual then S.autoBatSetVisual(true) end;F.queueAutoBatStart() end if cfg.unwalkEnabled then S.unwalkEnabled=true;if VS.setUnwalkVisual then VS.setUnwalkVisual(true) end;task.spawn(function() task.wait(0.5);F.startUnwalk() end) end if cfg.keyboardOverlay then S.keyboardOverlayEnabled = true if VS.setKeyboardOverlayVisual then VS.setKeyboardOverlayVisual(true) end pcall(function() F.startKeyboardOverlay() end) end if cfg.antiLag then F.enableAntiLag();if VS.setAntiLagVisual then VS.setAntiLagVisual(true) end end
if cfg.stretchRez then enableStretchRez();if VS.setStretchRezVisual then VS.setStretchRezVisual(true) end end if cfg.showTracerEnabled then pcall(function() if F.clearTracers then F.clearTracers() end end) if VS.setShowTracerVisual then VS.setShowTracerVisual(true) end end if cfg.ragdollCountdownEnabled then F.setRagdollCountdown(true) if VS.setRagdollCdVisual then VS.setRagdollCdVisual(true) end end S.guiLocked = cfg.guiLocked and true or false if VS.setLockGuiVisual then VS.setLockGuiVisual(S.guiLocked) end if type(cfg.hubPos) == "table" then S.hubPos = cfg.hubPos end
if type(cfg.miniPos) == "table" then S.miniPos = cfg.miniPos end if (S.hubPos or S.miniPos) and _G._VersincSetHubPos then pcall(function() _G._VersincSetHubPos(S.hubPos, S.miniPos) end) task.defer(function() pcall(function() _G._VersincSetHubPos(S.hubPos, S.miniPos) end) end) end if cfg.lockMobileButtons then S.lockMobileButtons = true if VS.setLockMobileButtonsVisual then VS.setLockMobileButtonsVisual(true) end end if cfg.hideMobileButtons then S.hideMobileButtons = true if VS.setHideMobileVisual then VS.setHideMobileVisual(true) end end if cfg.mobileButtonScale then
S.mobileButtonScale = tonumber(cfg.mobileButtonScale) or 0.80 end if type(cfg.mobileButtonPositions) == "table" then _G.VersincMobileButtonPositions = cfg.mobileButtonPositions end if cfg.autoResetOnMedEnabled then F.setAutoResetOnMed(true) if VS.setAutoResetOnMedVisual then VS.setAutoResetOnMedVisual(true) end end if cfg.lineESP or cfg.speedESP then if K7 then K7.lineESPEnabled = true; K7.speedESPEnabled = true end if VS.setLineESPVisual then VS.setLineESPVisual(true) end pcall(function() if K7 and K7.refreshESP then K7.refreshESP() end end) end if cfg.fovEnabled and K7 then
K7.fovEnabled = true if cfg.fovValue then K7.fovValue = tonumber(cfg.fovValue) or K7.fovValue end if VS.setFOVVisual then VS.setFOVVisual(true) end pcall(function() if K7.applyFOV then K7.applyFOV() end end) end if cfg.korbloxSide and type(cfg.korbloxSide)=="number" then korbloxSide = math.clamp(math.floor(cfg.korbloxSide), 1, 3) if K7 then K7.korbloxSide = korbloxSide end end if cfg.headless and K7 then K7.headlessEnabled = true if VS.setHeadlessVisual then VS.setHeadlessVisual(true) end task.spawn(function() local function applyH() local char = LP.Character if char and K7.applyHeadless then
pcall(K7.applyHeadless, char, true) end end task.wait(0.4); applyH(); task.wait(1.0); applyH() end) end if cfg.korblox and K7 then K7.korbloxEnabled = true if VS.setKorbloxVisual then VS.setKorbloxVisual(true) end task.spawn(function() local function applyK() local char = LP.Character if char and K7.applyKorblox then pcall(K7.applyKorblox, char, true) end end task.wait(0.5); applyK(); task.wait(1.2); applyK() end) end if cfg.bodyLock and K7 then K7.bodyLockEnabled = true if cfg.bodyLockRadius then K7.bodyLockRadius = tonumber(cfg.bodyLockRadius) or K7.bodyLockRadius end
if VS.setBodyLockVisual then VS.setBodyLockVisual(true) end pcall(function() if K7.startBodyLock then K7.startBodyLock() end end) end if K7 and cfg.animPack and type(cfg.animPack) == "string" then K7.animPackName = cfg.animPack if K7.ANIM_PACK_LIST then for i, n in ipairs(K7.ANIM_PACK_LIST) do if n == cfg.animPack then K7.animPackIndex = i break end end end if UI.animPackLbl then pcall(function() UI.animPackLbl.Text = K7.animPackName end) end end if cfg.animPackEnabled and K7 then K7.animPackEnabled = true if VS.setAnimPackVisual then VS.setAnimPackVisual(true) end task.spawn(function()
task.wait(0.6) pcall(function() if K7.applyAnimPack then K7.applyAnimPack(K7.animPackName) end end) task.wait(1.2) pcall(function() if K7.animPackEnabled and K7.applyAnimPack then K7.applyAnimPack(K7.animPackName) end end) end) end if cfg.vx7Outfit then S.savedVX7Outfit = tonumber(cfg.vx7Outfit) or 0; if _G.__PVSApplySavedSkins then _G.__PVSApplySavedSkins() end end if cfg.batSkinId then S.savedBatSkin = tonumber(cfg.batSkinId) or cfg.batSkinId end if cfg.medusaSkinId then S.savedMedusaSkin = tonumber(cfg.medusaSkinId) or cfg.medusaSkinId end if type(cfg.bleedPack) == "string" and cfg.bleedPack ~= "Off" and cfg.bleedPack ~= "Bleed 6" then S.savedBleedPack = cfg.bleedPack end if cfg.rainbowTools ~= nil then S.rainbowToolsEnabled = cfg.rainbowTools == true if S.rainbowToolsEnabled then task.spawn(function() task.wait(1.0) pcall(function() if VS and VS.setRainbowToolsVisual then VS.setRainbowToolsVisual(true) end end) pcall(function() if _G.__PVSRainbowTools then _G.__PVSRainbowTools.setEnabled(true) end end) end) end end if S.savedBatSkin or S.savedMedusaSkin or S.savedBleedPack then task.spawn(function() task.wait(0.5) pcall(function() if _G.__PVSApplySavedSkins then _G.__PVSApplySavedSkins() end end) end) end if cfg.noIntro ~= nil then S.noIntroEnabled = cfg.noIntro == true if S.noIntroEnabled then S.introEnabled = false end if VS.setNoIntroVisual then pcall(function() VS.setNoIntroVisual(S.noIntroEnabled) end) end end if cfg.skyTheme and K7 and K7.applySkyTheme then pcall(function() K7.applySkyTheme(cfg.skyTheme) end) end end) end S.introEnabled = S.introEnabled ~= false if S.noIntroEnabled or (_savedCfg and _savedCfg.noIntro == true) then S.noIntroEnabled = true; S.introEnabled = false end function F.playVersicnIntro()
  if S.introEnabled == false or S.noIntroEnabled == true or (_savedCfg and _savedCfg.noIntro == true) then return end
  local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 5)
  if not pg then return end
  local old = pg:FindFirstChild("VersicnIntro") if old then old:Destroy() end
  local sg = Instance.new("ScreenGui"); sg.Name = "VersicnIntro"; sg.IgnoreGuiInset = true; sg.DisplayOrder = 9999; sg.ResetOnSpawn = false; sg.Parent = pg
  local skipped, conns = false, {}
  local introSnd = nil
  local function cleanup() for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end conns = {} pcall(function() if introSnd then local s = introSnd; introSnd = nil; TS:Create(s, TweenInfo.new(0.6), {Volume = 0}):Play(); task.delay(0.7, function() pcall(function() s:Stop(); s:Destroy() end) end) end end) end
  local function skipIntro() if skipped then return end skipped = true; S.introEnabled = false; cleanup() pcall(function() if sg then sg:Destroy() end end) end
  local okIntro, errIntro = pcall(function()
    -- musica da intro (mesma do H4X) - baixa, cacheia e toca; some no fim
    task.spawn(function()
      local okM, snd = pcall(function()
        local loader = getcustomasset or getsynasset
        if type(loader) ~= "function" or type(writefile) ~= "function" or type(isfile) ~= "function" then return nil end
        local fname = "MysteryVS_Intro_Music.mp3"
        if not isfile(fname) then
          local data = game:HttpGet("https://files.catbox.moe/rvo729.mp3")
          if type(data) ~= "string" or #data < 100 then return nil end
          writefile(fname, data)
        end
        local id = loader(fname)
        if not id then return nil end
        local s = Instance.new("Sound")
        s.Name = "MysteryVS_IntroMusic"; s.SoundId = id; s.Volume = 0.8; s.Looped = false; s.TimePosition = 0
        s.Parent = game:GetService("SoundService")
        return s
      end)
      if okM and snd then
        if skipped or not sg or not sg.Parent then pcall(function() snd:Destroy() end) return end
        introSnd = snd
        pcall(function() snd:Play() end)
      end
    end)

    local BLUE, CYAN, WHITE = Color3.fromRGB(58, 128, 245), Color3.fromRGB(120, 190, 255), Color3.fromRGB(255, 255, 255)
    local rng = Random.new(math.floor(tick() * 1000) % 2147483647)
    local function rnd(a, b) return a + rng:NextNumber() * (b - a) end
    local function alive() return (not skipped) and sg ~= nil and sg.Parent ~= nil end
    local function tw(o, t, props, style, dir)
      local okT, tween = pcall(function() return TS:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props) end)
      if okT and tween then tween:Play() end
      return tween
    end
    local function mk(class, parent, props)
      local o = Instance.new(class)
      for k, v in pairs(props) do o[k] = v end
      o.Parent = parent
      return o
    end
    local function round(o, r) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r); c.Parent = o; return c end
    local function circ(o) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(1, 0); c.Parent = o; return c end
    local function stroke(o, col, th, tr) local st = Instance.new("UIStroke"); st.Color = col; st.Thickness = th; st.Transparency = tr; st.Parent = o; return st end
    local gfont = Enum.Font.GothamBlack
    pcall(function() gfont = Enum.Font.PermanentMarker end)

    -- raiz (CanvasGroup pra dar fade em tudo no final)
    local isCG = false
    local root
    local okCG, cg = pcall(function() return Instance.new("CanvasGroup") end)
    if okCG and cg then root = cg; isCG = true else root = Instance.new("Frame") end
    root.Name = "Root"; root.Size = UDim2.new(1, 0, 1, 0); root.BackgroundTransparency = 1; root.BorderSizePixel = 0; root.ZIndex = 1; root.Parent = sg

    -- fundo azul animado
    local bg = mk("Frame", root, {Name = "BG", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 1})
    local bgGrad = Instance.new("UIGradient")
    bgGrad.Rotation = 135
    bgGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(3, 8, 32)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(8, 36, 120)), ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 110, 240))})
    bgGrad.Parent = bg
    table.insert(conns, RunService.RenderStepped:Connect(function() bgGrad.Rotation = 135 + math.sin(tick() * 0.8) * 28 end))

    -- botao skip
    local skipBtn = mk("TextButton", sg, {Name = "SkipIntro", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 16), Size = UDim2.new(0, 88, 0, 32), BackgroundColor3 = Color3.fromRGB(10, 30, 90), BackgroundTransparency = 0.25, BorderSizePixel = 0, Text = "SKIP", TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 60, AutoButtonColor = false})
    round(skipBtn, 8); stroke(skipBtn, CYAN, 1, 0.35)
    skipBtn.Activated:Connect(skipIntro); skipBtn.MouseButton1Click:Connect(skipIntro)

    -- particulas subindo
    local parts = {}
    local PN = (_IS_MOBILE and 16 or 32)
    for i = 1, PN do
      local sz = math.floor(rnd(3, 10))
      local p = mk("Frame", root, {Size = UDim2.new(0, sz, 0, sz), BackgroundColor3 = (i % 3 == 0) and WHITE or CYAN, BackgroundTransparency = rnd(0.45, 0.85), BorderSizePixel = 0, ZIndex = 2})
      circ(p)
      parts[i] = {f = p, x = rng:NextNumber(), y = rng:NextNumber(), v = rnd(0.04, 0.14), sway = rnd(0.01, 0.03), ph = rnd(0, 6.28)}
    end
    local tStart = tick()
    table.insert(conns, RunService.RenderStepped:Connect(function(dt)
      local now = tick() - tStart
      for _, d in ipairs(parts) do
        d.y = d.y - d.v * dt
        if d.y < -0.05 then d.y = 1.05; d.x = rng:NextNumber() end
        d.f.Position = UDim2.new(d.x + math.sin(now * 1.3 + d.ph) * d.sway, 0, d.y, 0)
      end
    end))

    -- raios de neon cruzando a tela
    local function streak(delay, yScale, col)
      task.delay(delay, function()
        if not alive() then return end
        local f = mk("Frame", root, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(-0.25, 0, yScale, 0), Size = UDim2.new(0, 320, 0, 3), Rotation = -20, BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = 3})
        local g = Instance.new("UIGradient"); g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.05), NumberSequenceKeypoint.new(1, 1)}); g.Parent = f
        tw(f, 1.0, {Position = UDim2.new(1.25, 0, yScale - 0.25, 0)}, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        task.delay(1.1, function() f:Destroy() end)
      end)
    end
    streak(0.2, 0.75, CYAN); streak(0.9, 0.9, WHITE); streak(1.6, 0.65, CYAN); streak(2.3, 0.85, WHITE)

    -- parede de tijolo + vinheta
    do
      local rows = 9
      local cols = _IS_MOBILE and 5 or 8
      for r = 1, rows - 1 do
        mk("Frame", root, {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, r / rows, 0), BackgroundColor3 = WHITE, BackgroundTransparency = 0.94, BorderSizePixel = 0, ZIndex = 2})
      end
      for r = 0, rows - 1 do
        for c = 0, cols - 1 do
          mk("Frame", root, {Size = UDim2.new(0, 1, 1 / rows, 0), Position = UDim2.new((c + (r % 2) * 0.5) / cols, 0, r / rows, 0), BackgroundColor3 = WHITE, BackgroundTransparency = 0.95, BorderSizePixel = 0, ZIndex = 2})
        end
      end
      local function edge(size, pos, rot, a, b)
        local f = mk("Frame", root, {Size = size, Position = pos, BackgroundColor3 = Color3.fromRGB(0, 4, 20), BorderSizePixel = 0, ZIndex = 4})
        local g = Instance.new("UIGradient"); g.Rotation = rot
        g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, a), NumberSequenceKeypoint.new(1, b)}); g.Parent = f
      end
      edge(UDim2.new(1, 0, 0.3, 0), UDim2.new(0, 0, 0, 0), 90, 0.25, 1)
      edge(UDim2.new(1, 0, 0.3, 0), UDim2.new(0, 0, 0.7, 0), 90, 1, 0.25)
      edge(UDim2.new(0.2, 0, 1, 0), UDim2.new(0, 0, 0, 0), 0, 0.35, 1)
      edge(UDim2.new(0.2, 0, 1, 0), UDim2.new(0.8, 0, 0, 0), 0, 1, 0.35)
    end

    -- palco central
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local baseScale = math.clamp(math.min(vp.X / 760, vp.Y / 420), 0.5, 1.3)
    local stage = mk("Frame", root, {Name = "Stage", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 660, 0, 330), BackgroundTransparency = 1, ZIndex = 5})
    local stageScale = Instance.new("UIScale"); stageScale.Scale = baseScale * 0.85; stageScale.Parent = stage
    tw(stageScale, 0.9, {Scale = baseScale}, Enum.EasingStyle.Quint)

    -- aneis de choque
    local function ring(delay, maxSize)
      task.delay(delay, function()
        if not alive() then return end
        local r = mk("Frame", stage, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 92), Size = UDim2.new(0, 20, 0, 20), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3})
        circ(r)
        local st = stroke(r, CYAN, 3, 0.1)
        tw(r, 1.1, {Size = UDim2.new(0, maxSize, 0, maxSize)})
        tw(st, 1.1, {Transparency = 1, Thickness = 0.5})
        task.delay(1.2, function() r:Destroy() end)
      end)
    end
    ring(0.15, 520); ring(0.35, 760)

    -- brilho pulsando atras do logo
    local logoGlow = mk("Frame", stage, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 92), Size = UDim2.new(0, 520, 0, 130), BackgroundColor3 = BLUE, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 4})
    circ(logoGlow)
    task.delay(0.3, function() if alive() then tw(logoGlow, 0.9, {BackgroundTransparency = 0.82}) end end)
    table.insert(conns, RunService.RenderStepped:Connect(function()
      local k = math.sin(tick() * 3)
      logoGlow.Size = UDim2.new(0, 520 + 30 * k, 0, 130 + 10 * k)
    end))

    -- explosao de tinta
    local function burst(delay, cx, cy, n)
      task.delay(delay, function()
        if not alive() then return end
        for i = 1, n do
          local ang = (i / n) * math.pi * 2 + rnd(-0.2, 0.2)
          local dist = rnd(120, 300)
          local sz = math.floor(rnd(8, 24))
          local colr = (i % 3 == 0) and WHITE or ((i % 2 == 0) and CYAN or BLUE)
          local p = mk("Frame", stage, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, cx, 0, cy), Size = UDim2.new(0, 4, 0, 4), BackgroundColor3 = colr, BackgroundTransparency = 0.1, BorderSizePixel = 0, ZIndex = 4})
          circ(p)
          tw(p, 0.7, {Position = UDim2.new(0.5, cx + math.cos(ang) * dist, 0, cy + math.sin(ang) * dist * 0.6), Size = UDim2.new(0, sz, 0, sz)}, Enum.EasingStyle.Quint)
          tw(p, 0.9, {BackgroundTransparency = 1})
          task.delay(1.0, function() p:Destroy() end)
        end
      end)
    end
    burst(0.9, 0, 92, 18); burst(2.0, 0, 176, 14)

    -- brilhinhos
    local function sparkle(delay, x, y, sz)
      task.delay(delay, function()
        if not alive() then return end
        local sp = mk("Frame", stage, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, x, 0, y), Size = UDim2.new(0, 0, 0, 0), Rotation = 45, BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 8})
        tw(sp, 0.3, {Size = UDim2.new(0, sz, 0, sz)}, Enum.EasingStyle.Back)
        task.delay(0.5, function() if alive() then tw(sp, 0.4, {Size = UDim2.new(0, 0, 0, 0), Rotation = 135}) end end)
        task.delay(1.0, function() sp:Destroy() end)
      end)
    end
    sparkle(1.7, -300, 70, 12); sparkle(1.9, 300, 110, 10); sparkle(2.4, -150, 140, 9); sparkle(2.6, 250, 40, 12); sparkle(3.0, 140, 200, 8)

    -- logo: letra por letra
    local logoClip = mk("Frame", stage, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 120), Size = UDim2.new(0, 760, 0, 140), BackgroundTransparency = 1, ClipsDescendants = false, ZIndex = 6})
    local letters = mk("Frame", logoClip, {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 6})
    local ll = Instance.new("UIListLayout")
    ll.FillDirection = Enum.FillDirection.Horizontal; ll.HorizontalAlignment = Enum.HorizontalAlignment.Center
    ll.VerticalAlignment = Enum.VerticalAlignment.Center; ll.Padding = UDim.new(0, 3); ll.SortOrder = Enum.SortOrder.LayoutOrder
    ll.Parent = letters
    -- intro em duas fases: "MYSTERY" -> some -> "DUELS ON TOP"
    local function buildWord(word, delay0, fadeOutAt, accent)
      local wf = mk("Frame", logoClip, {Name = "W_" .. word:gsub(" ", "_"), Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 6})
      local wl = Instance.new("UIListLayout")
      wl.FillDirection = Enum.FillDirection.Horizontal; wl.HorizontalAlignment = Enum.HorizontalAlignment.Center
      wl.VerticalAlignment = Enum.VerticalAlignment.Center; wl.Padding = UDim.new(0, 3); wl.SortOrder = Enum.SortOrder.LayoutOrder
      wl.Parent = wf
      local items = {}
      for i = 1, #word do
        local ch = word:sub(i, i)
        local props = {Name = "L" .. i, LayoutOrder = i, BackgroundTransparency = 1, Text = ch, Font = Enum.Font.GothamBlack, TextSize = 78, TextColor3 = WHITE, TextTransparency = 1, Rotation = rnd(-30, 30), ZIndex = 7}
        if ch == " " then
          props.Size = UDim2.new(0, 26, 0, 100)
        else
          props.AutomaticSize = Enum.AutomaticSize.X; props.Size = UDim2.new(0, 0, 0, 100)
        end
        local l = mk("TextLabel", wf, props)
        local gr = Instance.new("UIGradient"); gr.Rotation = 90
        gr.Color = accent and ColorSequence.new(CYAN, BLUE) or ColorSequence.new(WHITE, Color3.fromRGB(165, 205, 255))
        gr.Parent = l
        local st = stroke(l, BLUE, 4, 1)
        items[i] = {l = l, st = st}
        task.delay(delay0 + (i - 1) * 0.07, function()
          if not alive() then return end
          tw(l, 0.5, {TextTransparency = 0, Rotation = 0}, Enum.EasingStyle.Back)
          tw(st, 0.5, {Transparency = 0.3})
        end)
      end
      if fadeOutAt then
        task.delay(fadeOutAt, function()
          if not alive() then return end
          for i, it in ipairs(items) do
            task.delay((i - 1) * 0.03, function()
              if not alive() then return end
              tw(it.l, 0.35, {TextTransparency = 1, Rotation = rnd(-25, 25)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
              tw(it.st, 0.35, {Transparency = 1})
            end)
          end
          task.delay(0.8, function() pcall(function() wf:Destroy() end) end)
        end)
      end
    end
    local accentLine = mk("Frame", stage, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 205), Size = UDim2.new(0, 0, 0, 4), BackgroundColor3 = CYAN, BorderSizePixel = 0, ZIndex = 7})
    round(accentLine, 2)
    do
      local ag = Instance.new("UIGradient")
      ag.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1)})
      ag.Parent = accentLine
    end
    task.delay(1.0, function() if alive() then tw(accentLine, 0.5, {Size = UDim2.new(0, 220, 0, 4)}, Enum.EasingStyle.Quint) end end)
    task.delay(2.0, function() if alive() then tw(accentLine, 0.35, {Size = UDim2.new(0, 0, 0, 4)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In) end end)
    task.delay(3.4, function() if alive() then tw(accentLine, 0.7, {Size = UDim2.new(0, 440, 0, 4)}, Enum.EasingStyle.Quint) end end)
    buildWord("MYSTERY", 0.35, 2.0, false)
    buildWord("DUELS ON TOP", 2.6, nil, true)
    local shine = mk("Frame", logoClip, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(-0.1, 0, 0.5, 0), Size = UDim2.new(0, 46, 0, 200), Rotation = 18, BackgroundColor3 = WHITE, BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 9})
    do
      local sgr = Instance.new("UIGradient")
      sgr.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})
      sgr.Parent = shine
    end
    task.delay(3.7, function() if alive() then tw(shine, 0.9, {Position = UDim2.new(1.1, 0, 0.5, 0)}, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut) end end)


    -- ===== EXTRAS DE BELEZA (gotham edition) =====
    do
      -- campo de estrelas piscando
      local stars = {}
      for i = 1, (_IS_MOBILE and 22 or 46) do
        local sz = math.floor(rnd(1, 4))
        local f = mk("Frame", root, {Size = UDim2.new(0, sz, 0, sz), Position = UDim2.new(rng:NextNumber(), 0, rng:NextNumber(), 0), BackgroundColor3 = WHITE, BackgroundTransparency = 0.6, BorderSizePixel = 0, ZIndex = 2})
        circ(f)
        stars[i] = {f = f, ph = rnd(0, 6.28), sp = rnd(1.2, 3.4)}
      end
      -- feixes de luz girando atras do logo (bat-signal)
      local beams = {}
      for i = 1, 0 do
        local b = mk("Frame", root, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.45, 0), Size = UDim2.new(0, 1500, 0, 54 + i * 10), BackgroundColor3 = (i % 2 == 0) and CYAN or WHITE, BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 3, Rotation = i * 45})
        local g = Instance.new("UIGradient")
        g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.9), NumberSequenceKeypoint.new(1, 1)})
        g.Parent = b
        beams[i] = {f = b, base = i * 45, spd = (i % 2 == 0) and 6 or -4}
      end
      -- linha de varredura (scanline)
      local scan = mk("Frame", root, {Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = CYAN, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 3})
      -- barras de cinema
      local barT = mk("Frame", root, {Size = UDim2.new(1, 0, 0, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Color3.fromRGB(0, 2, 12), BorderSizePixel = 0, ZIndex = 25})
      local barB = mk("Frame", root, {AnchorPoint = Vector2.new(0, 1), Size = UDim2.new(1, 0, 0, 0), Position = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(0, 2, 12), BorderSizePixel = 0, ZIndex = 25})
      tw(barT, 0.7, {Size = UDim2.new(1, 0, 0.07, 0)}, Enum.EasingStyle.Quint)
      tw(barB, 0.7, {Size = UDim2.new(1, 0, 0.07, 0)}, Enum.EasingStyle.Quint)
      -- cantoneiras HUD
      local function corner(ax, ay)
        local c = mk("Frame", root, {AnchorPoint = Vector2.new(ax, ay), Position = UDim2.new(ax, ax == 0 and 26 or -26, ay, ay == 0 and 70 or -70), Size = UDim2.new(0, 46, 0, 46), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 26})
        local h = mk("Frame", c, {AnchorPoint = Vector2.new(ax, ay), Position = UDim2.new(ax, 0, ay, 0), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = CYAN, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 26})
        local v = mk("Frame", c, {AnchorPoint = Vector2.new(ax, ay), Position = UDim2.new(ax, 0, ay, 0), Size = UDim2.new(0, 2, 1, 0), BackgroundColor3 = CYAN, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 26})
        task.delay(0.6, function() if alive() then tw(h, 0.5, {BackgroundTransparency = 0.15}); tw(v, 0.5, {BackgroundTransparency = 0.15}) end end)
      end
      corner(0, 0); corner(1, 0); corner(0, 1); corner(1, 1)
      table.insert(conns, RunService.RenderStepped:Connect(function(dt)
        local t = tick() - tStart
        for _, s in ipairs(stars) do s.f.BackgroundTransparency = 0.35 + 0.55 * (0.5 + 0.5 * math.sin(t * s.sp + s.ph)) end
        for _, b in ipairs(beams) do
          b.f.Rotation = b.base + t * b.spd
          b.f.BackgroundTransparency = 0.5 - 0.5 * (0.5 + 0.5 * math.sin(t * 1.4 + b.base))
        end
        scan.Position = UDim2.new(0, 0, (t * 0.22) % 1, 0)
      end))
    end

    -- barra de loading
    local barBG = mk("Frame", stage, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 292), Size = UDim2.new(0, 340, 0, 8), BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6})
    round(barBG, 4)
    local barSt = stroke(barBG, CYAN, 1, 1)
    local fill = mk("Frame", barBG, {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = BLUE, BorderSizePixel = 0, ZIndex = 7})
    round(fill, 4)
    do
      local tip = mk("Frame", fill, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 14, 0, 14), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 8})
      circ(tip); stroke(tip, CYAN, 2, 0.2)
    end
    do
      local fg = Instance.new("UIGradient"); fg.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, CYAN), ColorSequenceKeypoint.new(0.5, BLUE), ColorSequenceKeypoint.new(1, CYAN)}); fg.Parent = fill
    end
    local status = mk("TextLabel", stage, {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0.5, -170, 0, 282), Size = UDim2.new(0, 240, 0, 16), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = CYAN, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7})
    local pct = mk("TextLabel", stage, {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(0.5, 170, 0, 282), Size = UDim2.new(0, 60, 0, 16), BackgroundTransparency = 1, Text = "0%", Font = Enum.Font.GothamBlack, TextSize = 12, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7})
    local welcome = mk("TextLabel", root, {AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -22), Size = UDim2.new(0, 300, 0, 18), BackgroundTransparency = 1, Text = "welcome to mystery.vs", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = CYAN, TextTransparency = 1, ZIndex = 7})
    task.delay(1.8, function() if alive() then tw(welcome, 0.6, {TextTransparency = 0.35}) end end)

    task.delay(0.9, function()
      if not alive() then return end
      tw(barBG, 0.3, {BackgroundTransparency = 0.85})
      tw(barSt, 0.3, {Transparency = 0.55})
      local msgs = {"loading modules", "preparing duels", "almost there", "ready"}
      local t1 = tick()
      local DUR = 3.6
      while alive() do
        local p = math.clamp((tick() - t1) / DUR, 0, 1)
        local e = p * p * (3 - 2 * p)
        fill.Size = UDim2.new(e, 0, 1, 0)
        pct.Text = string.format("%d%%", math.floor(e * 100 + 0.5))
        status.Text = msgs[math.clamp(math.floor(e * #msgs) + 1, 1, #msgs)]
        if p >= 1 then break end
        task.wait()
      end
      if not alive() then return end
      local flash = mk("Frame", root, {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 30})
      tw(flash, 0.12, {BackgroundTransparency = 0.7})
      task.wait(0.12)
      tw(flash, 0.35, {BackgroundTransparency = 1})
      ring(0, 900)
      task.wait(0.2)
      if not alive() then return end
      -- saida: duas faixas de tinta varrem a tela e revelam o jogo
      tw(stageScale, 0.4, {Scale = baseScale * 1.12}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
      local wipeA = mk("Frame", sg, {Name = "WipeA", Size = UDim2.new(1.25, 0, 1, 0), Position = UDim2.new(-1.35, 0, 0, 0), BackgroundColor3 = CYAN, BorderSizePixel = 0, ZIndex = 79})
      local wipeB = mk("Frame", sg, {Name = "WipeB", Size = UDim2.new(1.25, 0, 1, 0), Position = UDim2.new(-1.35, 0, 0, 0), BackgroundColor3 = BLUE, BorderSizePixel = 0, ZIndex = 80})
      tw(wipeA, 0.38, {Position = UDim2.new(0, 0, 0, 0)}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
      task.wait(0.08)
      tw(wipeB, 0.38, {Position = UDim2.new(0, 0, 0, 0)}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
      task.wait(0.42)
      if not alive() then return end
      pcall(function() root.Visible = false end)
      pcall(function() skipBtn:Destroy() end)
      cleanup()
      tw(wipeA, 0.5, {Position = UDim2.new(1.35, 0, 0, 0)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
      task.wait(0.08)
      tw(wipeB, 0.5, {Position = UDim2.new(1.35, 0, 0, 0)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
      task.wait(0.6)
      pcall(function() sg:Destroy() end)
    end)
  end)
  if not okIntro then
    warn("[mystery.vs] intro error:", tostring(errIntro))
    cleanup()
    pcall(function() sg:Destroy() end)
  end
  task.delay(14, function() if sg and sg.Parent then cleanup(); pcall(function() sg:Destroy() end) end end)
end
local okKeys, errKeys = pcall(F.loadConfigKeys) if not okKeys then warn("[mystery.vs] F.loadConfigKeys error:", tostring(errKeys)) end
local okGui, errGui = pcall(F.buildGui) if not okGui then warn("[mystery.vs] GUI error:", tostring(errGui)); print("[mystery.vs] GUI FAILED:", tostring(errGui)) else _genv.__PrimeVSHubLoaded = true; print("[mystery.vs] GUI built OK") task.defer(function() task.wait(0.15) pcall(function() F.playVersicnIntro() end) end) end local okState, errState = pcall(F.loadConfigState) if not okState then warn("[mystery.vs] F.loadConfigState error:", tostring(errState)) end pcall(function() F.buildMobileButtons() if F.applyMobileButtonSize then F.applyMobileButtonSize() end
if F.applyMobileButtonsHidden then F.applyMobileButtonsHidden() end end) print("[mystery.vs] Loaded (Delta-compatible build)" .. (_IS_MOBILE and " [MOBILE PERF]" or " [PC]"))
pcall(function()
local mt = getrawmetatable(game)
if not mt then return end
local oldIdx = mt.__index
local oldNewIdx = mt.__newindex
local spoofedVelocity = Vector3.zero
local function _adIndex(self, key)
if not checkcaller() and (key == "AssemblyLinearVelocity" or key == "Velocity") then
if typeof(self) == "Instance" and self:IsA("BasePart") and self.Name == "HumanoidRootPart" then
local ch = LP.Character
if ch and self:IsDescendantOf(ch) then
return spoofedVelocity
end
end
end
return oldIdx(self, key)
end
local function _adNewIndex(self, key, value)
if not checkcaller() and (key == "AssemblyLinearVelocity" or key == "Velocity") then
if typeof(self) == "Instance" and self:IsA("BasePart") and self.Name == "HumanoidRootPart" then
local ch = LP.Character
if ch and self:IsDescendantOf(ch) then
spoofedVelocity = value
return
end
end
end
return oldNewIdx(self, key, value)
end
setreadonly(mt, false)
if newcclosure then
mt.__index = newcclosure(_adIndex)
mt.__newindex = newcclosure(_adNewIndex)
else
mt.__index = _adIndex
mt.__newindex = _adNewIndex
end
setreadonly(mt, true)
end)
 task.defer(function() task.wait(1.2) pcall(function() F.saveConfig(true) end) end)
