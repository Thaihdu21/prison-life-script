return setmetatable({
	[57] = table.concat,
	wD = function(T, F, M, _, B, t, Q, r)
		if t <= 28 then
			if t <= 27 then
				local D = _ - 128
				local P = 16384 * (F - 128) + M * 128 + D
				return 1, B + 3, P, _, F
			else
				local D = T[67](F)
				T[23](D, 0, M, B, F)
				local P = B + F
				r[_] = D
				D = T[64](M, P)
				if D >= 128 then
					return 22, M, P, D, F
				else
					return 31, P, D, _, F
				end
			end
		elseif t <= 29 then
			local r = T[64](M, B)
			return 128 > r and 23 or 9, M, B, 5, r
		elseif t <= 30 then
			local T = _ - 128
			local t = (F - 128) * 16384 + 128 * Q + T
			return 33, M, 3 + B, t, F
		else
			return 1, M + 1, B, _, F
		end
	end,
	[59] = getmetatable,
	[14689] = function(T, T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				if
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
					== 0
				then
					if string.find(GetQuestText(), "Defeat 50 Forest Pirate", 1, true) then
						local T = DetectMob("Forest Pirate")
						if T then
							while true do
								task.wait()
								sizepart(T)
								BringMob(T)
								UsedualFlock()
								ClickM1(T)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(T.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								local B = IsMobAlive(T)
								if if B then not Settings["Auto UP Observation V2"] else not B then
									break
								end
							end
						else
							local T = "Forest Pirate"
							if typeof(T) == "table" then
								if #F[4][F[6]] >= 13 then
									F[4][F[6]] = {}
									return
								end
								local B = DetectPartSpawnMob(DetectNameTablePart(T))
								if B then
									table.insert(F[4][F[6]], DetectNameTablePart(T))
									while true do
										wait()
										toTarget(B.CFrame * CFrame.new(0, 60, 0))
										local F, t = B.Position, M.Character.HumanoidRootPart
										if
											(F - t.Position).Magnitude <= 100
											or DetectMob(T)
											or not Settings["Auto UP Observation V2"]
										then
											break
										end
									end
									wait(1)
								end
							else
								local F = DetectPartSpawnMob(T, true)
								if F then
									Instance.new("IntValue", F).Name = "Ignored"
									while true do
										wait()
										toTarget(F.CFrame * CFrame.new(0, 60, 0))
										local B, t = F.Position, M.Character.HumanoidRootPart
										if
											(B - t.Position).Magnitude <= 100
											or DetectMob(T)
											or not Settings["Auto UP Observation V2"]
										then
											break
										end
									end
									wait(1)
								else
									DeleteIgnoredMobSpawn()
								end
							end
						end
					elseif
						M:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10
					then
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "StartQuest", [2] = "CitizenQuest", [3] = 1 }))
					else
						toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
					end
				elseif
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
					== 1
				then
					if string.find(GetQuestText(), "Captain Elephant", 1, true) then
						local T = CheckNameBoss("Captain Elephant")
						if T then
							while true do
								wait()
								sizepart(T)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(T.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								ClickM1(T)
								equiptool(NameWeapon(Settings["Select Weapon"]))
								local F = IsMobAlive(T)
								if if F then not Settings["Auto UP Observation V2"] else not F then
									break
								end
							end
						else
							_[4][_[6]].CreateNoti({
								Title = "Banana Cat Hub",
								Desc = "Waiting Boss Captain Elephant",
								ShowTime = 5,
							})
							wait(5)
						end
					elseif
						M:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10
					then
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "StartQuest", [2] = "CitizenQuest", [3] = 1 }))
					else
						toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
					end
				elseif
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
					== 2
				then
					toTarget(CFrame.new(-12513.8, 336.167, -9872.91))
				elseif
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
					== 3
				then
					local T, F = string.gsub, game
					local B =
						tonumber((T(F.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Status"), "%D", "")))
					if B >= 5000 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
						F = M.Data.Beli.Value >= 5000000
							and (DetectItemPlr("Pineapple") and DetectItemPlr("Apple") and DetectItemPlr("Banana"))
						if F or DetectItemPlr("Fruit Bowl") then
							game:GetService("ReplicatedStorage").Remotes.CommF_
								:InvokeServer("CitizenQuestProgress", "Citizen")
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Buy")
						else
							local F, B = { "PineappleSpawner", "BananaSpawner", "AppleSpawner" }, pairs
							for t, t in B(F) do
								if game:GetService("Workspace"):FindFirstChild(t) then
									if game:GetService("Workspace"):FindFirstChild(t):FindFirstChildOfClass("Tool") then
										firetouchinterest(
											M.Character.HumanoidRootPart,
											game:GetService("Workspace")
												:FindFirstChild(t)
												:FindFirstChildOfClass("Tool").Handle,
											0
										)
									else
										_[4][_[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Wating Fruit", ShowTime = 5 })
										wait(3)
									end
								end
							end
						end
					else
						local F, M, _ = next, game.workspace.Enemies:GetChildren()
						T = nil
						for B, B in F, M, _ do
							T = if B:IsA("Model")
								then if B.Name == "Marine Commodore"
									then if B:FindFirstChild("HumanoidRootPart")
										then if B.Humanoid.Health > 0 then B else T
										else T
									else T
								else T
						end
						if ObservationActive() then
							if T then
								while true do
									task.wait()
									toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
									_ = Settings["Auto UP Observation V2"]
									if if _ then not ObservationActive() else not _ then
										break
									end
								end
							else
								GetPart = DetectPartSpawnMob("Marine Commodore")
								toTarget(GetPart.CFrame * CFrame.new(0, 60, 0))
							end
						else
							if T then
								toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 0, 50))
							end
							TurnOnObservation()
							wait(2)
						end
					end
				end
			end
		end
	end,
	[16190] = function(T, F, M, _, B, t, Q, r, D, P, P, P, s, A)
		local A, E, v, j, m, q, n, H, a, L, b, U, e, G =
			T[109], T[104], T.TD, T[46], T[8], T[91], T[85], T[53], T[28], T[83], T[64], T[42], T[72], T[22]
		return function(T, o)
			local C, X, Y, Z, z, c, d, J, R, O, u, S, y, N = A, E, v, j, m, q, n, H, a, L, b, U, e, G
			return function(...)
				local A, E, v, j, m, q = C(t), r
				local t, r, n, H, a, L = o
				while true do
					local b = P[E]
					if b >= 30 then
						if b < 45 then
							if b < 37 then
								if b < 33 then
									if b >= 31 then
										if b ~= 32 then
											E = if A[F[E]] then M[E] else s[E]
										else
											m = 0
											local U
											A[18][D[E + 1]] = A[6]
											A[6] = A[24]()
											A[P[E + 1]][Q[E + 3]] = A[P[E + 2]]
											A[6], A[7] = A[16], A[18]
											v, j = 6, P[E + 3]
											q = A[v]
											X(A, 7, v + j, 1, q)
											v = 6
											A[M[E + 1]][D[E]] = A[F[E + 2]]
											A[2] = _[E + 1]
											t = A[M[E]]
											A[F[E + 3]] = Y[_[E]]
											local e, G = Q[E + 2], D[E + 3]
											local o = G[0]
											if o then
												local f = #o / 3
												if f > 0 then
													U = {}
													local V, w = r, n
													for l = 1, f, 1 do
														local f = (l - 1) * 3
														local k, I = o[f + 3], o[f + 2]
														if k == 3 then
															V = V or {}
															local K = V[I]
															if K then
															else
																K = { [6] = I, [4] = A }
																V[I] = K
															end
															U[l] = K
														else
															if k == 0 then
																U[l] = A[I]
															else
																if k == 2 then
																	U[l] = T[I]
																else
																	if k == 1 then
																		w = w or {}
																		local k = w[I]
																		if k then
																		else
																			k = { [4] = A, [5] = o[f + 1], [6] = I }
																			w[I] = k
																		end
																		U[l] = k
																	else
																	end
																end
															end
														end
													end
													r, n = V, w
												else
												end
											else
											end
											o = G[-2]
											G[o] = U
											local U = e(Z(G, 1, G[-1]))
											G[o] = nil
											A[8] = U
											A[v], A[7] = A[2], A[8]
											E = s[E + 2] - 3 + 3
										end
									else
										A[P[E + 1]] = A[20][_[E + 1]]
										A[8] = A[18][Q[E]]
										E = (if A[8] then M[E + 1] - 1 else s[E] - 1) + 1
									end
								else
									if b >= 35 then
										if b ~= 36 then
											A[F[E]] = not A[7]
											E = if A[2] then s[E] else M[E]
										else
											A[P[E + 1]] = A[M[E]]
											A[5] = _[E]
											A[M[E + 1]] = A[s[E]]
											E += 1
										end
									else
										if b == 34 then
											A[8] = D[E]
											E = M[E]
										else
											A[2] = _[E]
											E = if A[18] ~= D[E] then M[E] else E
										end
									end
								end
							else
								if b < 41 then
									if b < 39 then
										if b ~= 38 then
											A[8] = A[20][D[E]]
											A[8] = A[P[E + 1]][_[E]]
											E = (if A[8] then F[E + 1] - 1 else M[E + 1] - 1) + 1
										else
											A[2] = A[5]
											v = 2
											j, m, q = A[v], A[3], A[4]
											A[v] = j(m, q)
											A[5] = Y[D[E]]
											v, j = F[E], A[5]
											A[v + 1] = j
											A[v] = j[Q[E]]
										end
									else
										if b ~= 40 then
										else
											A[9] = Y[D[E + 1]]
											A[14] = A[P[E + 1]][_[E + 1]]
											A[9] = A[s[E]](A[M[E + 1]])
											E += 1
										end
									end
								else
									if b < 43 then
										if b == 42 then
											A[P[E + 3]] = z(_[E + 5], D[E + 2])
											A[P[E + 2]] = {}
											A[P[E + 1]][_[E + 3]] = P[E + 4]
											A[19][Q[E + 3]] = D[E + 1]
											A[19][D[E + 3]] = Q[E + 5]
											A[19][D[E + 5]] = Q[E + 4]
											A[P[E + 5]][D[E]] = _[E + 4]
											A[3] = _[E + 2]
											t = A[3]
											A[19][D[E + 4]] = _[E + 1]
											A[19][_[E]] = 1000000
											E = E + 5
										else
											local U, e, G, o, f, V, w, l, k
											local I, K = D[E + 5], D[E]
											local g, h, x = K[0]
											if g then
												local p = #g / 3
												if p > 0 then
													f, h, x = {}, r, n
													for W = 1, p, 1 do
														local p = (W - 1) * 3
														local TD, FD = g[p + 3], g[p + 2]
														if TD == 3 then
															h = h or {}
															local MD = h[FD]
															if MD then
															else
																MD = { [6] = FD, [4] = A }
																h[FD] = MD
															end
															f[W] = MD
														else
															if TD == 0 then
																f[W] = A[FD]
															else
																if TD == 2 then
																	f[W] = T[FD]
																else
																	if TD == 1 then
																		x = x or {}
																		local TD = x[FD]
																		if TD then
																		else
																			TD = { [4] = A, [5] = g[p + 1], [6] = FD }
																			x[FD] = TD
																		end
																		f[W] = TD
																	else
																	end
																end
															end
														end
													end
												else
													h, x = r, n
												end
											else
												h, x = r, n
											end
											g = K[-2]
											K[g] = f
											f = I(Z(K, 1, K[-1]))
											K[g] = nil
											A[4] = f
											f, I = Q[E + 2], D[E + 1]
											local p, W, TD = I[0]
											if p then
												K = #p / 3
												if K > 0 then
													V, W, TD = {}, h, x
													for FD = 1, K, 1 do
														g = (FD - 1) * 3
														local MD, _D = p[g + 3], p[g + 2]
														if MD == 3 then
															W = W or {}
															local BD = W[_D]
															if BD then
															else
																BD = { [6] = _D, [4] = A }
																W[_D] = BD
															end
															V[FD] = BD
														else
															if MD == 0 then
																V[FD] = A[_D]
															else
																if MD == 2 then
																	V[FD] = T[_D]
																else
																	if MD == 1 then
																		TD = TD or {}
																		local MD = TD[_D]
																		if MD then
																		else
																			MD = { [4] = A, [5] = p[g + 1], [6] = _D }
																			TD[_D] = MD
																		end
																		V[FD] = MD
																	else
																	end
																end
															end
														end
													end
												else
													W, TD = h, x
												end
											else
												W, TD = h, x
											end
											p = I[-2]
											I[p] = V
											x = f(Z(I, 1, I[-1]))
											I[p] = nil
											A[13] = x
											h, K = _[E + 1], Q[E + 4]
											V, f, x = K[0]
											if V then
												g = #V / 3
												if g > 0 then
													w, f, x = {}, W, TD
													for FD = 1, g, 1 do
														p = (FD - 1) * 3
														local MD, _D = V[p + 3], V[p + 2]
														if MD == 3 then
															f = f or {}
															I = f[_D]
															if I then
															else
																I = { [6] = _D, [4] = A }
																f[_D] = I
															end
															w[FD] = I
														else
															if MD == 0 then
																w[FD] = A[_D]
															else
																if MD == 2 then
																	w[FD] = T[_D]
																else
																	if MD == 1 then
																		x = x or {}
																		local MD = x[_D]
																		if MD then
																		else
																			MD = { [4] = A, [5] = V[p + 1], [6] = _D }
																			x[_D] = MD
																		end
																		w[FD] = MD
																	else
																	end
																end
															end
														end
													end
												else
													f, x = W, TD
												end
											else
												f, x = W, TD
											end
											g = K[-2]
											K[g] = w
											W = h(Z(K, 1, K[-1]))
											K[g] = nil
											A[11] = W
											W, V = Q[E], D[E + 2]
											TD, w, I = V[0]
											if TD then
												K = #TD / 3
												if K > 0 then
													l, w, I = {}, f, x
													for FD = 1, K, 1 do
														g = (FD - 1) * 3
														p, h = TD[g + 3], TD[g + 2]
														if p == 3 then
															w = w or {}
															local MD = w[h]
															if MD then
															else
																MD = { [6] = h, [4] = A }
																w[h] = MD
															end
															l[FD] = MD
														else
															if p == 0 then
																l[FD] = A[h]
															else
																if p == 2 then
																	l[FD] = T[h]
																else
																	if p == 1 then
																		I = I or {}
																		local MD = I[h]
																		if MD then
																		else
																			MD = { [4] = A, [5] = TD[g + 1], [6] = h }
																			I[h] = MD
																		end
																		l[FD] = MD
																	else
																	end
																end
															end
														end
													end
												else
													w, I = f, x
												end
											else
												w, I = f, x
											end
											f = V[-2]
											V[f] = l
											h = W(Z(V, 1, V[-1]))
											V[f] = nil
											A[9] = h
											g, l = Q[E + 3], _[E + 2]
											f, TD, p = l[0]
											if f then
												h = #f / 3
												if h > 0 then
													G, TD, p = {}, w, I
													for FD = 1, h, 1 do
														W = (FD - 1) * 3
														x, V = f[W + 3], f[W + 2]
														if x == 3 then
															TD = TD or {}
															K = TD[V]
															if K then
															else
																K = { [6] = V, [4] = A }
																TD[V] = K
															end
															G[FD] = K
														else
															if x == 0 then
																G[FD] = A[V]
															else
																if x == 2 then
																	G[FD] = T[V]
																else
																	if x == 1 then
																		p = p or {}
																		local MD = p[V]
																		if MD then
																		else
																			MD = { [4] = A, [5] = f[W + 1], [6] = V }
																			p[V] = MD
																		end
																		G[FD] = MD
																	else
																	end
																end
															end
														end
													end
												else
													TD, p = w, I
												end
											else
												TD, p = w, I
											end
											W = l[-2]
											l[W] = G
											w = g(Z(l, 1, l[-1]))
											l[W] = nil
											A[22] = w
											g, I = Q[E + 1], Q[E + 5]
											W, K, x = I[0]
											if W then
												l = #W / 3
												if l > 0 then
													k, K, x = {}, TD, p
													for FD = 1, l, 1 do
														G = (FD - 1) * 3
														f, V = W[G + 3], W[G + 2]
														if f == 3 then
															K = K or {}
															w = K[V]
															if w then
															else
																w = { [6] = V, [4] = A }
																K[V] = w
															end
															k[FD] = w
														else
															if f == 0 then
																k[FD] = A[V]
															else
																if f == 2 then
																	k[FD] = T[V]
																else
																	if f == 1 then
																		x = x or {}
																		h = x[V]
																		if h then
																		else
																			h = { [4] = A, [5] = W[G + 1], [6] = V }
																			x[V] = h
																		end
																		k[FD] = h
																	else
																	end
																end
															end
														end
													end
												else
													K, x = TD, p
												end
											else
												K, x = TD, p
											end
											p = I[-2]
											I[p] = k
											TD = g(Z(I, 1, I[-1]))
											I[p] = nil
											A[24] = TD
											I, l, TD = P[E + 3], D[E + 3], _[E + 4]
											g, W, G = TD[0]
											if g then
												h = #g / 3
												if h > 0 then
													U, W, G = {}, K, x
													for FD = 1, h, 1 do
														w = (FD - 1) * 3
														p, V = g[w + 3], g[w + 2]
														if p == 3 then
															W = W or {}
															k = W[V]
															if k then
															else
																k = { [6] = V, [4] = A }
																W[V] = k
															end
															U[FD] = k
														else
															if p == 0 then
																U[FD] = A[V]
															else
																if p == 2 then
																	U[FD] = T[V]
																else
																	if p == 1 then
																		G = G or {}
																		f = G[V]
																		if f then
																		else
																			f = { [4] = A, [5] = g[w + 1], [6] = V }
																			G[V] = f
																		end
																		U[FD] = f
																	else
																	end
																end
															end
														end
													end
												else
													W, G = K, x
												end
											else
												W, G = K, x
											end
											f = TD[-2]
											TD[f] = U
											x = l(Z(TD, 1, TD[-1]))
											TD[f] = nil
											A[I] = x
											f, g = _[E], _[E + 5]
											V, w, x = g[0]
											if V then
												h = #V / 3
												if h > 0 then
													o, w, x = {}, W, G
													for U = 1, h, 1 do
														I = (U - 1) * 3
														k, K = V[I + 3], V[I + 2]
														if k == 3 then
															w = w or {}
															l = w[K]
															if l then
															else
																l = { [6] = K, [4] = A }
																w[K] = l
															end
															o[U] = l
														else
															if k == 0 then
																o[U] = A[K]
															else
																if k == 2 then
																	o[U] = T[K]
																else
																	if k == 1 then
																		x = x or {}
																		p = x[K]
																		if p then
																		else
																			p = { [4] = A, [5] = V[I + 1], [6] = K }
																			x[K] = p
																		end
																		o[U] = p
																	else
																	end
																end
															end
														end
													end
												else
													w, x = W, G
												end
											else
												w, x = W, G
											end
											p = g[-2]
											g[p] = o
											l = f(Z(g, 1, g[-1]))
											g[p] = nil
											A[6] = l
											f, p = D[E + 4], _[E + 3]
											o = p[0]
											if o then
												g = #o / 3
												if g > 0 then
													e = {}
													l, K = w, x
													for U = 1, g, 1 do
														I = (U - 1) * 3
														W, V = o[I + 3], o[I + 2]
														if W == 3 then
															l = l or {}
															k = l[V]
															if k then
															else
																k = { [6] = V, [4] = A }
																l[V] = k
															end
															e[U] = k
														else
															if W == 0 then
																e[U] = A[V]
															else
																if W == 2 then
																	e[U] = T[V]
																else
																	if W == 1 then
																		K = K or {}
																		h = K[V]
																		if h then
																		else
																			h = { [4] = A, [5] = o[I + 1], [6] = V }
																			K[V] = h
																		end
																		e[U] = h
																	else
																	end
																end
															end
														end
													end
													r, n = l, K
												else
													r, n = w, x
												end
											else
												r, n = w, x
											end
											k = p[-2]
											p[k] = e
											W = f(Z(p, 1, p[-1]))
											p[k] = nil
											A[10] = W
											E = E + 5
										end
									else
										if b == 44 then
											local U
											local e, G, o = P[E + 1], Q[E + 1], _[E + 1]
											local f, V, w = o[0]
											if f then
												local l = #f / 3
												if l > 0 then
													U, V, w = {}, r, n
													for k = 1, l, 1 do
														local l = (k - 1) * 3
														local I, K = f[l + 3], f[l + 2]
														if I == 3 then
															V = V or {}
															local g = V[K]
															if g then
															else
																g = { [6] = K, [4] = A }
																V[K] = g
															end
															U[k] = g
														else
															if I == 0 then
																U[k] = A[K]
															else
																if I == 2 then
																	U[k] = T[K]
																else
																	if I == 1 then
																		w = w or {}
																		local I = w[K]
																		if I then
																		else
																			I = { [4] = A, [5] = f[l + 1], [6] = K }
																			w[K] = I
																		end
																		U[k] = I
																	else
																	end
																end
															end
														end
													end
												else
													V, w = r, n
												end
											else
												V, w = r, n
											end
											f = o[-2]
											o[f] = U
											local U = G(Z(o, 1, o[-1]))
											o[f] = nil
											A[e] = U
											A[2](A[F[E]])
											if V then
												for e in c, V, nil do
													o = V[e]
													if o then
														o[4] = o
														o[5] = A[e]
														o[6] = 5
														V[e] = nil
													end
												end
											end
											if w then
												for e, f in c, w, nil do
													G = f[5]
													if w then
														o = w[e]
														if o then
															V, U = e + G - 1, C(G)
															X(A, e, V, 1, U)
															o[4] = U
															o[6] = 1
															w[e] = nil
														end
													end
												end
											end
											return
										else
											A[16][_[E + 2]] = A[P[E + 1]]
											A[2] = A[P[E + 2]]()
											A[2] = A[2] .. D[E + 1]
											A[2] = D[E] .. A[2]
											A[16][Q[E]] = A[2]
											A[18], A[25] = A[6]()
											A[16][Q[E + 1]] = A[18]
											E = (if A[18] ~= _[E] then s[E + 2] - 2 else E) + 2
										end
									end
								end
							end
						else
							if b >= 53 then
								if b < 57 then
									if b < 55 then
										if b == 54 then
											A[2] = Q[E + 1]
											t = A[2]
											A[2] = Y[_[E + 2]][Q[E + 2]]
											A[8] = D[E + 2]
											A[6] = A[2]
											v = P[E + 1]
											j, m, q = A[v], A[v + 1], A[v + 2]
											A[v] = j(m, q)
											A[2] = _[E] .. A[6]
											A[6] = _[E + 1]
											t = A[6]
											E = M[E] - 2 + 2
										else
											A[8] = A[P[E + 1]][Q[E]]
											E = (if A[8] then s[E + 1] - 1 else F[E + 1] - 1) + 1
										end
									else
										if b ~= 56 then
											E = s[E]
										else
											v, j, m, q = M[E], s[E], F[E], z(t, J(d(t, 14), 262143), (J(d(t, 28), 15)))
											H = v < 16384 and 7 or (v < 2097152 and 14 or 21)
											a, L = J(v, R(1, H) - 1), d(v, H)
											s[E] = z(j, 56, (J(d(q, 7), 127)))
											P[E] = z(L, 31, (J(d(q, 21), 127)))
											M[E] = z(a, 3, (J(d(q, 14), 127)))
											F[E] = z(m, 40, (J(q, 127)))
											E = E - 1
										end
									end
								else
									if b >= 59 then
										if b ~= 60 then
											A[6] = A[6](A[7], A[8])
											A[9][Q[E + 2]] = A[6]
											A[9][_[E]] = Q[E]
											A[6], A[7] = A[P[E + 2]], A[15]
											A[8] = A[2]
											v = 6
											q = A[v]
											X(A, 7, 9, 1, q)
											A[18][_[E + 1]] = A[P[E + 1]]
											A[6] = {}
											A[8] = A[19][_[E + 2]]
											A[9] = t
											A[1] = z(A[1], A[9])
											A[6][D[E + 1]] = A[8]
											E, j, m = M[E + 1] - 2 + 2, 3, 0
										else
											E = if A[M[E]] ~= _[E] then s[E] else E
										end
									else
										if b == 58 then
											A[7] = A[7](A[8], A[9])
											v = 7
											A[10] = A[7]
											A[P[E + 1]] = A[16][Q[E + 1]]
											A[P[E + 2]] = A[11](A[s[E]])
											A[6] = A[19][Q[E + 2]]
											A[9] = A[F[E]] - 10
											A[7] = A[M[E]]
											j, m, q = A[v], A[8], A[9]
											A[v] = j(m, q)
											A[s[E + 1]] = A[7]
											A[7] = A[s[E + 2]][_[E + 2]]
											E = E + 2
										else
											A[8] = D[E]
											E = M[E]
										end
									end
								end
							else
								if b < 49 then
									if b < 47 then
										if b ~= 46 then
											A[18] = Y[_[E]]
											A[25] = A[20][Q[E]]
											A[27] = t
											A[1] = z(A[1], A[P[E + 1]])
											A[25] = A[P[E + 2]][_[E + 1]]
											A[25] = A[25][D[E + 2]]
											A[8] = A[18](A[F[E + 2]])
											A[18] = D[E + 1]
											t = A[18]
											E = M[E + 2] - 2 + 2
										else
											local L, U
											local e, G = Q[E + 1], _[E]
											local o, f, V = G[0]
											if o then
												local w = #o / 3
												if w > 0 then
													L, f, V = {}, r, n
													for l = 1, w, 1 do
														local w = (l - 1) * 3
														local k, I = o[w + 3], o[w + 2]
														if k == 3 then
															f = f or {}
															local K = f[I]
															if K then
															else
																K = { [6] = I, [4] = A }
																f[I] = K
															end
															L[l] = K
														else
															if k == 0 then
																L[l] = A[I]
															else
																if k == 2 then
																	L[l] = T[I]
																else
																	if k == 1 then
																		V = V or {}
																		local k = V[I]
																		if k then
																		else
																			k = { [4] = A, [5] = o[w + 1], [6] = I }
																			V[I] = k
																		end
																		L[l] = k
																	else
																	end
																end
															end
														end
													end
												else
													f, V = r, n
												end
											else
												f, V = r, n
											end
											o = G[-2]
											G[o] = L
											local L = e(Z(G, 1, G[-1]))
											G[o] = nil
											A[14] = L
											G, o = D[E], D[E + 1]
											L = o[0]
											if L then
												e = #L / 3
												if e > 0 then
													U = {}
													local w, l = f, V
													for k = 1, e, 1 do
														local e = (k - 1) * 3
														local I, K = L[e + 3], L[e + 2]
														if I == 3 then
															w = w or {}
															local g = w[K]
															if g then
															else
																g = { [6] = K, [4] = A }
																w[K] = g
															end
															U[k] = g
														else
															if I == 0 then
																U[k] = A[K]
															else
																if I == 2 then
																	U[k] = T[K]
																else
																	if I == 1 then
																		l = l or {}
																		local I = l[K]
																		if I then
																		else
																			I = { [4] = A, [5] = L[e + 1], [6] = K }
																			l[K] = I
																		end
																		U[k] = I
																	else
																	end
																end
															end
														end
													end
													r, n = w, l
												else
													r, n = f, V
												end
											else
												r, n = f, V
											end
											L = o[-2]
											o[L] = U
											f = G(Z(o, 1, o[-1]))
											o[L] = nil
											A[15] = f
											E = F[E + 1] - 1 + 1
										end
									else
										if b == 48 then
											A[19][D[E + 1]] = 1024
											A[19][_[E]] = P[E + 1]
											A[4] = Y[D[E]]
											E += 1
										else
											A[16][D[E]] = A[8]
											A[8] = A[20][D[E + 1]]
											E = (if A[8] then F[E] - 1 else M[E + 1] - 1) + 1
										end
									end
								else
									if b >= 51 then
										if b ~= 52 then
											A[M[E]] = A[4]
											E = F[E]
										else
											A[2] = _[E]
											E = s[E]
										end
									else
										if b == 50 then
											A[8] = _[E + 4] .. A[7]
											A[P[E + 4]] = A[19][_[E + 2]]
											A[P[E + 3]] = A[4]
											v = P[E + 2]
											A[v] = A[v](A[v + 1], A[v + 2])
											A[8] = A[19][Q[E]]
											A[6] = A[13]
											v = P[E + 1]
											j, m, q = A[v], A[v + 1], A[v + 2]
											A[v] = j(m, q)
											A[25] = {}
											A[8] = A[s[E + 1]][_[E + 3]]
											A[25][_[E + 1]] = A[M[E + 2]]
											A[8] = A[M[E + 1]][D[E + 3]]
											A[25][D[E + 2]] = A[s[E]]
											A[M[E + 3]] = {}
											A[M[E + 4]] = {}
											E = F[E] - 4 + 4
										else
											A[16][D[E + 3]] = A[7]
											A[6] = A[P[E + 4]]()
											A[16][D[E + 5]] = A[6]
											A[2], A[P[E + 3]] = A[15]()
											A[16][_[E + 1]] = A[P[E + 2]]
											A[16][D[E + 4]] = A[6]
											A[P[E + 1]] = A[P[E + 5]][_[E + 5]]
											A[8] = A[9](A[2])
											A[2] = A[19][_[E + 2]]
											A[F[E]] = A[2] - 10
											A[7] = A[4]
											v = s[E + 1]
											j, m, q = A[v], A[v + 1], A[v + 2]
											A[v] = j(m, q)
											A[2] = A[7]
											A[6] = t
											A[M[E + 5]] = z(A[M[E + 1]], A[F[E + 4]])
											A[6] = A[16][D[E + 2]]
											A[8] = A[M[E]](A[6])
											A[6] = A[19][_[E + 3]]
											A[9] = A[6] - s[E]
											A[7] = A[4]
											E = M[E + 2] - 5 + 5
										end
									end
								end
							end
						end
					else
						if b >= 15 then
							if b >= 22 then
								if b < 26 then
									if b < 24 then
										if b ~= 23 then
											A[F[E]] = A[7] == 313110295
											E = if A[7] then s[E] else M[E]
										else
											j = A[18]
											A[7] = j
											A[6] = j[_[E + 2]]
											v = 6
											A[2] = A[P[E + 1]]
											A[8] = _[E]
											A[6] = A[P[E + 2]]
											j, m, q = A[v], A[7], A[8]
											A[v] = j(m, q)
											A[M[E + 2]] = A[6][M[E + 1]]
											E = (if A[2] then s[E + 2] - 2 else F[E + 1] - 2) + 2
										end
									else
										if b == 25 then
											A[7] = _[E]
											E = s[E]
										else
											A[8] = A[16][Q[E]]
											A[P[E + 1]] = Y[D[E + 1]]
											A[18] = A[18](A[25])
											A[P[E + 2]] = A[M[E + 1]] .. _[E + 2]
											A[s[E + 2]] = A[18] .. A[F[E + 1]]
											A[2] = _[E] .. A[2]
											A[7] = A[8] .. A[2]
											E = s[E] - 2 + 2
										end
									end
								else
									if b < 28 then
										if b == 27 then
											E = s[E]
										else
											A[16] = {}
											E = if A[M[E]] then s[E] else F[E]
										end
									else
										if b ~= 29 then
											A[P[E + 1]][D[E]] = A[M[E + 1]]
											A[16][_[E + 1]] = A[25]
											A[7] = A[10]()
											A[2] = #A[7]
											E = (if 0 < A[2] then E else M[E] - 1) + 1
										else
											A[8] = 0
											E = M[E]
										end
									end
								end
							else
								if b < 18 then
									if b < 16 then
										A[F[E]][D[E]] = M[E]
									else
										if b == 17 then
											m, j, v = 2, P[E + 1], 6
											H, a = v + j, O(A[v](Z(A, 7, v + j)))
											X(a, 1, m, v, A)
											E, q = (if A[s[E + 1]] then M[E] - 1 else F[E + 1] - 1) + 1, 7
										else
											A[F[E]] = Y[D[E]]
										end
									end
								else
									if b < 20 then
										if b == 19 then
											v, j = s[E], A[F[E]]
											A[v + 1] = j
											A[v] = j[Q[E]]
										else
											A[15] = A[16][Q[E + 2]]
											A[18] = D[E]
											t = A[18]
											A[25] = A[16][_[E + 1]]
											A[29] = t
											A[1] = z(A[1], A[P[E + 3]])
											A[16] = A[P[E + 4]][Q[E + 4]]
											A[P[E + 1]] = A[16] .. _[E + 4]
											A[16] = Q[E + 3] .. A[16]
											A[16] = A[P[E + 2]] .. A[16]
											A[16] = D[E + 2] .. A[16]
											A[15] = A[M[E + 1]] .. A[16]
											A[14] = D[E + 3] .. A[F[E + 3]]
											A[9] = A[9] .. A[14]
											A[8] = Q[E] .. A[9]
											A[7] = A[F[E]] .. A[8]
											E = F[E + 2] - 4 + 4
										end
									else
										if b == 21 then
											local H, a, L = F[E], z(s[E], (J(z(t, (J(d(t, 29), 7))), 536870911))), B[6]
											local U = z(L[H], 231503553)
											L[H] = U
											H, L = B[5], U + 1
											U = u(H, L)
											local e, G
											if U < 128 then
												e, G = U, L + 1
											else
												local o = u(H, L + 1)
												if o < 128 then
													e, G = U - 128 + o * 128, L + 2
												else
													local O = u(H, L + 2)
													if O < 128 then
														e, G = U - 128 + (o - 128) * 16384 + O * 128, L + 3
													else
														local f = u(H, L + 3)
														e, G =
															(U - 128) * 2097152
																+ (o - 128) * 128
																+ (O - 128)
																+ f % 128 * 16384
																+ (f - f % 128) * 2097152,
															L + 4
													end
												end
											end
											U, L = a * 16843009, G + e
											local o = L - e % 4
											for e = G, o - 1, 4 do
												S(H, e, (z(y(H, e), U)))
											end
											for U = o, L - 1, 1 do
												N(H, U, (z(u(H, U), a)))
											end
											F[E] = 164
											s[E] = 22
											M[E] = 4
											P[E] = 39
										else
											A[8] = A[20][D[E + 1]]
											A[8] = A[8][_[E]]
											A[8] = A[8][_[E + 1]]
											A[P[E + 1]] = A[21](A[8])
											E = (if A[8] then s[E] - 1 else M[E] - 1) + 1
										end
									end
								end
							end
						else
							if b < 7 then
								if b >= 3 then
									if b < 5 then
										if b ~= 4 then
											if r then
												for H in c, r, nil do
													local a = r[H]
													if a then
														a[4] = a
														a[5] = A[H]
														a[6] = 5
														r[H] = nil
													end
												end
											end
											if n then
												for H, a in c, n, nil do
													local L = a[5]
													if n then
														a = n[H]
														if a then
															local U = C(L)
															X(A, H, H + L - 1, 1, U)
															a[4] = U
															a[6] = 1
															n[H] = nil
														end
													end
												end
											end
											return
										else
											v = 3
											j, m, q = A[v], A[4], A[5]
											A[v] = j(m, q)
											A[4] = t
											A[s[E]] = z(A[1], A[4])
										end
									else
										if b ~= 6 then
											local H, a, L = F[E], s[E], B[6]
											local U = z(L[H], 231503553)
											L[H] = U
											H, L = B[5], U + 1
											U = u(H, L)
											local B, e
											if U < 128 then
												B, e = U, L + 1
											else
												local G = u(H, L + 1)
												if G < 128 then
													B, e = U - 128 + G * 128, L + 2
												else
													local o = u(H, L + 2)
													if o < 128 then
														B, e = U - 128 + (G - 128) * 16384 + o * 128, L + 3
													else
														local C = u(H, L + 3)
														B, e =
															(U - 128) * 2097152
																+ (G - 128) * 128
																+ (o - 128)
																+ C % 128 * 16384
																+ (C - C % 128) * 2097152,
															L + 4
													end
												end
											end
											L, U = a * 16843009, e + B
											local G = U - B % 4
											for B = e, G - 1, 4 do
												S(H, B, (z(y(H, B), L)))
											end
											for B = G, U - 1, 1 do
												N(H, B, (z(u(H, B), a)))
											end
											F[E] = 55
											s[E] = 171
											M[E] = 24
											P[E] = 39
										else
											v = 4
											A[6] = Q[E]
											A[4] = A[7]
											j, m, q = A[v], A[5], A[6]
											A[v] = j(m, q)
										end
									end
								else
									if b < 1 then
										A[5] = A[2]
										A[F[E]] = Q[E]
									else
										if b == 2 then
											A[8] = A[P[E + 1]][D[E + 2]]
											A[18][_[E + 3]] = A[8]
											A[18][D[E + 1]] = A[6]
											A[7] = Y[Q[E + 1]]
											A[8] = A[19][D[E + 3]]
											A[7] = A[7](A[8])
											A[P[E + 3]][Q[E + 3]] = A[7]
											A[7] = {}
											A[9] = A[19][D[E]]
											A[P[E + 2]][_[E + 2]] = A[9]
											A[18][_[E + 1]] = A[M[E]]
											A[14] = {}
											A[6] = Q[E + 2]
											t = A[6]
											E = F[E] - 3 + 3
										else
											v = 4
											A[6] = Y[D[E]][_[E]]
											j = A[6]
											A[5] = j
											A[v] = j[Q[E]]
										end
									end
								end
							else
								if b < 11 then
									if b >= 9 then
										if b ~= 10 then
											A[8] = A[P[E + 1]](A[P[E + 2]])
											A[16][_[E + 1]] = A[8]
											A[8] = A[F[E + 2]][_[E]]
											E = (if A[M[E + 2]] then s[E] - 2 else M[E + 1] - 2) + 2
										else
											A[15] = {}
											A[P[E + 5]][Q[E + 4]] = _[E]
											A[8] = A[19][D[E + 6]]
											A[6], A[7] = A[13], A[P[E + 4]]
											A[6] = A[6](A[7], A[8])
											A[15][D[E + 4]] = A[6]
											A[P[E + 1]][Q[E + 1]] = Q[E + 5]
											A[2] = {}
											A[2][_[E + 6]] = D[E]
											A[8] = A[19][Q[E + 6]]
											A[6], A[7] = A[P[E + 6]], A[10]
											v = P[E + 3]
											j, m, q = A[v], A[v + 1], A[v + 2]
											A[v] = j(m, q)
											v, A[P[E + 2]][_[E + 1]] = 6, A[6]
											A[2][_[E + 5]] = _[E + 2]
											A[9] = {}
											A[M[E + 3]][D[E + 3]] = _[E + 4]
											A[8] = A[s[E + 2]][Q[E]]
											A[v], A[7] = A[13], A[11]
											E = M[E + 2] - 6 + 6
										end
									else
										if b == 8 then
											local B
											j = A[4]
											A[6] = j
											A[5] = j[Q[E + 2]]
											v = 5
											A[4] = A[5]
											A[7] = D[E]
											A[5] = A[P[E + 1]]
											j, m, q = A[v], A[6], A[7]
											A[v] = j(m, q)
											A[P[E + 2]] = A[2][D[E + 1]]
											local m, q, H = F[E + 1], D[E + 2], Q[E]
											local Q = H[0]
											if Q then
												local a = #Q / 3
												if a > 0 then
													B = {}
													local L, U = r, n
													for e = 1, a, 1 do
														local a = (e - 1) * 3
														local G, o = Q[a + 3], Q[a + 2]
														if G == 3 then
															L = L or {}
															local C = L[o]
															if C then
															else
																C = { [6] = o, [4] = A }
																L[o] = C
															end
															B[e] = C
														else
															if G == 0 then
																B[e] = A[o]
															else
																if G == 2 then
																	B[e] = T[o]
																else
																	if G == 1 then
																		U = U or {}
																		local T = U[o]
																		if T then
																		else
																			T = { [4] = A, [5] = Q[a + 1], [6] = o }
																			U[o] = T
																		end
																		B[e] = T
																	else
																	end
																end
															end
														end
													end
													r, n = L, U
												else
												end
											else
											end
											Q = H[-2]
											H[Q] = B
											local T = q(Z(H, 1, H[-1]))
											H[Q] = nil
											A[m] = T
											E = F[E] - 2 + 2
										else
											A[P[E + 1]] = A[1] + 426149839
											A[F[E + 1]] = A[F[E]] == 306711840
											E = (if A[18] then s[E + 1] - 1 else M[E] - 1) + 1
										end
									end
								else
									if b < 13 then
										if b == 12 then
											j, v = s[E], M[E] + 1
											for T = 1, F[E], 1 do
												j = J(z(j, (R(j, 13))), 536870911)
												j = z(j, (d(j, 13)))
												j = J(z(j, (R(j, 14))), 536870911)
												F[v] = z(F[v], (J(d(j, 0), 127)))
												s[v] = z(s[v], (J(d(j, 7), 127)))
												M[v] = z(M[v], (J(d(j, 14), 127)))
												P[v] = z(P[v], (J(d(j, 21), 127)))
												v = v + 1
											end
											P[E] = 39
										else
											A[1] = z(A[1], D[E])
											A[18] = _[E]
											t = A[18]
										end
									else
										if b == 14 then
											j, v = (z(s[E], (J(z(t, (J(d(t, 29), 7))), 536870911)))), F[E] + 1
											for T = 1, M[E], 1 do
												j = J(z(j, (R(j, 13))), 536870911)
												j = z(j, (d(j, 13)))
												j = J(z(j, (R(j, 14))), 536870911)
												F[v] = z(F[v], (J(d(j, 0), 127)))
												s[v] = z(s[v], (J(d(j, 7), 127)))
												M[v] = z(M[v], (J(d(j, 14), 127)))
												P[v] = z(P[v], (J(d(j, 21), 127)))
												v = v + 1
											end
											P[E] = 39
										else
											A[F[E]] = t
											A[7] = A[7] + 222068104
										end
									end
								end
							end
						end
					end
					E = E + 1
				end
			end
		end
	end,
	[34] = pcall,
	[51] = UDim2.new,
	[12389] = function(T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			return function()
				local T = game.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
				local _ = T:InvokeServer("TushitaProgress")
				if _.OpenedDoor then
					if CheckNameBoss("Longma") then
						local _ = CheckNameBoss("Longma")
						if _ then
							while true do
								task.wait()
								sizepart(_)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(_.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								UsedualFlock()
								ClickM1(_)
								local B = IsMobAlive(_)
								if if B then not Settings["Auto Tushita"] else not B then
									break
								end
							end
						end
					end
				else
					local _ = GetHitBoxTouch()
					if not _ then
						toTarget((CFrame.new(5677.541015625, 28.533447265625, 357.9483642578125)))
						return
					end
					if _:FindFirstChild("TouchInterest") then
						local B = F.Character:FindFirstChild("Holy Torch")
						if if B then not B else not F.Backpack:FindFirstChild("Holy Torch") then
							toTarget(_.CFrame)
						else
							equiptool("Holy Torch")
							if checkTorch() then
								for F = 1, 5, 1 do
									T:InvokeServer("TushitaProgress", "Torch", F)
								end
								wait(2)
							end
						end
					else
						M[4][M[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Rip Indra Dont Spawn", ShowTime = 5 })
						wait(5)
					end
				end
			end
		end
	end,
	[46] = unpack,
	GJ = function(T, F, M, _, B, t, Q, r)
		if t <= 106 then
			local D, P, s = _[3], _[2], _[4]
			local A, E = D + P, P <= 0
			P, D = A >= s, A <= s
			s = E and P or not E and D
			_[3] = A
			if s then
				return 190, _, B, F, A
			else
				return 104, _, B, F, M
			end
		elseif t <= 107 then
			local t, D = F - 128 + Q * 128, 2 + B
			return 108, _, B, t, M
		else
			local B, t = T[109](r), 1 + 0
			local T = 1 - t
			return 7, { t, nil, r + 0, _, T }, B, F, M
		end
	end,
	D = function(T, F, M, _, B, t, Q, r, D, P, s)
		if r <= 66 then
			if r <= 65 then
				local A = T[64](_, t + 1)
				return 128 > A and 139 or 2, D, Q, F, A
			else
				local A = T[64](_, P + 1)
				return 128 <= A and 48 or 36, D, A, F, M
			end
		elseif r <= 67 then
			local P, A, E = s[1], s[2], s[4]
			local v, j = P + A, A <= 0
			P, A = v >= E, v <= E
			E = j and P or not j and A
			s[1] = v
			if E then
				return 55, v, Q, F, M
			else
				return 50, D, Q, F, M
			end
		elseif r <= 68 then
			t[D] = B
			return 67, D, Q, F, M
		else
			local F = T[64](_, t)
			return 128 > F and 79 or 58, D, Q, F, M
		end
	end,
	[121] = function(T, T, T)
		return function(T)
			return function(T, F)
				local M, _ = "Select Skills " .. T, {}
				for B, B in ipairs(F) do
					_[B] = false
				end
				EnsureAllTrueDefaults(M, F)
				T = PrepareMultiSelectList(_, Settings[M], true)
				_, F = SelectSkillsSection.CreateDropdown, { Title = M, List = T, Search = true, Selected = true }
				F.Default = Settings[M] or nil
				_(F, function(T, F)
					SaveSettings(M, T, F)
				end)
			end
		end
	end,
	[88] = ipairs,
	xJ = function(T, F, M, _, B, t, Q, r, D)
		if B <= 35 then
			local B, P, s = M[4], M[2], M[5]
			local A, E = B + P, P <= 0
			B, P = A >= s, A <= s
			s = E and B or not E and P
			M[4] = A
			if s then
				return 42, r, A
			else
				return 73, r, Q
			end
		else
			T[42](T.pD, D, (T[8](T[72](Q, D + F), r, T.YD[t])))
			local F, F = T.iD[t], T.pD
			local M, B = T[7](F, _), T[7](F, 4)
			return 198, T[13990](M, B), Q
		end
	end,
	[44] = function(T, T, T, T, T)
		return function(T, T, F)
			local F = T[1]
			return function()
				local T, M, _ = F.Character.PrimaryPart.Position, 1 / 0
				for F, B in pairs(game:GetService("CollectionService"):GetTagged("EasterEgg26")) do
					F = (T - B:GetAttribute("CFrame").Position).Magnitude
					if F < M then
						M, _ = F, B
					else
					end
				end
				return _
			end
		end
	end,
	AJ = function(T, F, M, _, B, t, Q, r, D, P)
		if B <= 1 then
			if B <= 0 then
				local s = t[2]
				M[7] = T:hD(M)
				local A, E, v = T:CD(M, r)
				local j = T[64](r, v)
				return 128 <= j and 4 or 2, s, A, E, v, j, Q
			else
				return 12, t, M, _, F, D - 128 + ((P - 128) * 16384 + 128 * Q), Q
			end
		elseif B <= 2 then
			return 20, t, M, _, F + 1, D, Q
		else
			local B = T[64](r, 2 + F)
			return B < 128 and 1 or 31, t, M, _, F, D, B
		end
	end,
	[4493] = function(T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			return function(T)
				local _ = game:GetService("Players").LocalPlayer.PlayerGui.Notifications
				local B, t, Q, r = _:FindFirstChild("NotificationStack") or _, F[T]
				if t then
					Q, r = t:match("^(.-){item1}(.-)$")
				else
				end
				local D, P, s = next, B:GetChildren()
				for A, E in D, P, s do
					if E.Name == "NotificationTemplate" or E.Name == "Notification" then
						if E.Visible then
							B = E:FindFirstChild("TranslateMe")
							if B then
								if B.Text == T then
									return true
								end
							end
							local B, D, P
							if t then
								B, D, P = t, Q, r
							else
								M[4][M[6]] = M[4][M[6]]
									or game:GetService("LocalizationService")
										:GetTranslatorForPlayer(game:GetService("Players").LocalPlayer)
								B = M[4][M[6]]:Translate(game, T):gsub("{color1_[^}]+}", "")
								F[T] = B
								B, D, P = B, B:match("^(.-){item1}(.-)$")
							end
							A = E:IsA("TextLabel") and E or E:FindFirstChildWhichIsA("TextLabel", true)
							_ = A and A.Text:gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("<[^>]+>", "")
							if _ then
								if _ == B then
									return true
								elseif D then
									if _:sub(1, #D) == D then
										if _:sub(-#P) == P then
											return true
										end
									end
								end
							end
							t, Q, r = B, D, P
						else
						end
					else
					end
				end
			end
		end
	end,
	_J = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v)
		if D <= 103 then
			if D <= 102 then
				local j = (v + s * Q) % 256
				T[22](F, _, (T[8](r, j, (T[64](B, t + _)))))
				return 133, E, j, A
			else
				local r = (A * F + _) % 256
				T[22](M, P, (T[8](T[64](B, P + t), r, Q)))
				return 168, E, s, r
			end
		elseif D <= 104 then
			return 13, E[5], s, A
		else
			return 205 >= A and 99 or 27, E, s, A
		end
	end,
	Y = function(T, T, F, M, _, B, t, Q, r, D)
		if D <= 108 then
			local P = T - 128
			return 96, 128 * B + P, 2 + M, F, _
		elseif D <= 109 then
			local B, D, P = Q[2], Q[4], Q[5]
			local s, A = B + D, D <= 0
			B, D = s >= P, s <= P
			P = A and B or not A and D
			Q[2] = s
			if P then
				return 148, T, M, s, _
			else
				return 152, T, M, F, _
			end
		else
			local B, Q = _ - 128, (t - 128) * 16384
			local _ = r * 128 + Q + B
			return 18, T, M + 3, F, _
		end
	end,
	[5087] = function(T, T, T, T)
		return function(T, T)
			local F = T[1]
			return function()
				if CheckItemInventory("Shark Anchor") then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Done Shark Anchor", ShowTime = 5 })
					wait(5)
					return
				end
				if not (CheckItemInventory("Monster Magnet")) then
					local T = CheckItemInventory("Shark Tooth Necklace")
					if
						(if T then not T else CheckCountItem("Mutant Tooth", 1)) and CheckCountItem("Shark Tooth", 5)
					then
						game:GetService("ReplicatedStorage").Modules.Net
							:FindFirstChild("RF/Craft")
							:InvokeServer(unpack({ [1] = "Craft", [2] = "ToothNecklace", [3] = 1, [4] = {} }))
					else
						local T = CheckItemInventory("Terror Jaw")
						if
							(if T then not T else CheckCountItem("Mutant Tooth", 2))
							and CheckCountItem("Shark Tooth", 5)
							and CheckCountItem("Terror Eyes", 1)
							and CheckCountItem("Fool's Gold", 10)
						then
							game:GetService("ReplicatedStorage").Modules.Net
								:FindFirstChild("RF/Craft")
								:InvokeServer(unpack({ [1] = "Craft", [2] = "TerrorJaw", [3] = 1, [4] = {} }))
						elseif CheckItemInventory("Shark Tooth Necklace") then
							if CheckItemInventory("Terror Jaw") then
								if CheckCountItem("Terror Eyes", 2) then
									if CheckCountItem("Shark Tooth", 10) then
										if CheckCountItem("Electric Wing", 10) then
											if CheckCountItem("Fool's Gold", 20) then
												game:GetService("ReplicatedStorage").Modules.Net
													:FindFirstChild("RF/Craft")
													:InvokeServer(
														unpack({ [1] = "Craft", [2] = "SharkAnchor", [3] = 1, [4] = {} })
													)
											end
										end
									end
								end
							end
						end
					end
				end
			end
		end
	end,
	OD = function(T, F, M, _, B, t)
		if t <= 162 then
			local Q = T[64](F, _ + 1)
			return Q < 128 and 117 or 74, Q
		elseif t <= 163 then
			local t = T[64](F, _ + 2)
			return 128 > t and 12 or 75, t
		else
			return T[77](_, M % B + 1, 2 + M % B) ~= F and 15 or 169, M
		end
	end,
	[2923] = function(T, F, F)
		return function(F, F, M)
			local M = F[1]
			return function(F)
				local _ = {}
				if Settings["Select Players Multi"] and not F then
					for F, B in next, Settings["Select Players Multi"], nil do
						if B then
							_[F] = true
						end
					end
				end
				local F, B = pairs, T[83](game:GetService("Players"):GetChildren())
				for t, t in F(T:cD(B)) do
					if t.Name ~= M.Name then
						if not (table.find(_, t.Name)) then
							_[t.Name] = false
						end
					end
				end
				return _
			end
		end
	end,
	[7456] = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v, v)
		local v, j, m, q, n, H, a, L, b, U, e, G, o, C, X, Y =
			T[109],
			T[85],
			T[53],
			T[8],
			T[28],
			T[64],
			T[42],
			T[72],
			T[22],
			T.TD,
			T[104],
			T[46],
			T[91],
			T[83],
			T[21],
			T.UD
		return function(Z, z, z)
			local c, d, J, R, O, u, S, y, N, f, V, w, l, k, I, K = v, j, m, q, n, H, a, L, b, U, e, G, o, C, X, Y
			return function(...)
				local v, j, m, q, n, H, a, L, b, U, e, G, o, C, X, Y
				local g, h = s == 236, c(t)
				local t, x
				if g then
					t, x = r, Z
					while true do
						local p = M[t]
						if p < 27 then
							if p >= 13 then
								if p < 20 then
									if p >= 16 then
										if p < 18 then
											if p ~= 17 then
												v = E[t]
												h[v], h[v + 1] = h[F[t]], h[A[t]]
											else
												o, v = (R(F[t], (J(R(x, (J(d(x, 29), 7))), 536870911)))), A[t] + 1
												for W = 1, E[t], 1 do
													o = J(R(o, (O(o, 13))), 536870911)
													o = R(o, (d(o, 13)))
													o = J(R(o, (O(o, 14))), 536870911)
													A[v] = R(A[v], (J(d(o, 0), 127)))
													F[v] = R(F[v], (J(d(o, 7), 127)))
													E[v] = R(E[v], (J(d(o, 14), 127)))
													M[v] = R(M[v], (J(d(o, 21), 127)))
													v = v + 1
												end
												M[t] = 38
											end
										else
											if p == 19 then
												h[E[t]][_[t]] = A[t]
											else
												h[F[t]] = D[t]
											end
										end
									else
										if p >= 14 then
											if p ~= 15 then
												h[A[t]] = x
											else
												h[A[t]] = R(h[E[t]], F[t])
											end
										else
											h[A[t]] = D[t] .. h[F[t]]
										end
									end
								else
									if p < 23 then
										if p >= 21 then
											if p ~= 22 then
												h[A[t]] = h[F[t]] + E[t]
											else
												local W, TD, FD = A[t], F[t], B[6]
												local MD = R(FD[W], 231503553)
												FD[W] = MD
												W, FD = B[5], MD + 1
												MD = u(W, FD)
												local _D, BD
												if MD < 128 then
													_D, BD = MD, FD + 1
												else
													local tD = u(W, FD + 1)
													if tD < 128 then
														_D, BD = MD - 128 + tD * 128, FD + 2
													else
														local QD = u(W, FD + 2)
														if QD < 128 then
															_D, BD = MD - 128 + (tD - 128) * 16384 + QD * 128, FD + 3
														else
															local rD = u(W, FD + 3)
															_D, BD =
																(MD - 128) * 2097152
																	+ (tD - 128) * 128
																	+ (QD - 128)
																	+ rD % 128 * 16384
																	+ (rD - rD % 128) * 2097152,
																FD + 4
														end
													end
												end
												FD, MD = TD * 16843009, BD + _D
												local tD = MD - _D % 4
												for _D = BD, tD - 1, 4 do
													S(W, _D, (R(y(W, _D), FD)))
												end
												for FD = tD, MD - 1, 1 do
													N(W, FD, (R(u(W, FD), TD)))
												end
												A[t] = 101
												F[t] = 148
												E[t] = 252
												M[t] = 38
											end
										else
											h[A[t]](h[E[t]], _[t])
										end
									elseif p < 25 then
										if p == 24 then
											h[F[t]] = f[P[t]][D[t]]
										else
											h[F[t]] = f[P[t]]
										end
									elseif p ~= 26 then
										h[A[t]] = {}
									else
										h[E[t]] = h[A[t]]
									end
								end
							else
								if p < 6 then
									if p < 3 then
										if p < 1 then
											v, o = { ... }, E[t]
											V(v, 1, F[t], o, h)
										else
											if p ~= 2 then
												h[F[t]](P[t], w(h[E[t]], 1, h[E[t]].n))
											else
												if j then
													for W in l, j, nil do
														local TD = j[W]
														if TD then
															TD[4] = TD
															TD[5] = h[W]
															TD[6] = 5
															j[W] = nil
														end
													end
												end
												if Y then
													for W, TD in l, Y, nil do
														local FD = TD[5]
														if Y then
															TD = Y[W]
															if TD then
																local MD = c(FD)
																V(h, W, W + FD - 1, 1, MD)
																TD[4] = MD
																TD[6] = 1
																Y[W] = nil
															end
														end
													end
												end
												return P[t]
											end
										end
									else
										if p >= 4 then
											if p == 5 then
												h[A[t]] = h[F[t]] .. D[t]
											else
												v, o, L, C =
													F[t], R(x, J(d(x, 14), 262143), (J(d(x, 28), 15))), A[t], E[t]
												m = L < 16384 and 7 or (L < 2097152 and 14 or 21)
												q, a = J(L, O(1, m) - 1), d(L, m)
												A[t] = R(q, 49, (J(o, 127)))
												M[t] = R(a, 34, (J(d(o, 21), 127)))
												F[t] = R(v, 91, (J(d(o, 7), 127)))
												E[t] = R(C, 92, (J(d(o, 14), 127)))
												t = t - 1
											end
										else
											h[F[t]] = z[E[t]]
										end
									end
								else
									if p >= 9 then
										if p >= 11 then
											if p == 12 then
												h[A[t]] = not h[E[t]]
											else
												h[F[t]](P[t], h[E[t]])
											end
										else
											if p ~= 10 then
												v, o = A[t], h[F[t]]
												h[v + 1] = o
												h[v] = o[D[t]]
											else
												h[A[t]] = F[t] - h[E[t]]
											end
										end
									else
										if p < 7 then
											local W, TD, FD =
												A[t], R(F[t], (J(R(x, (J(d(x, 29), 7))), 536870911))), B[6]
											local MD = R(FD[W], 231503553)
											FD[W] = MD
											W, FD = B[5], MD + 1
											MD = u(W, FD)
											local _D, BD
											if MD < 128 then
												_D, BD = MD, FD + 1
											else
												local tD = u(W, FD + 1)
												if tD < 128 then
													_D, BD = MD - 128 + tD * 128, FD + 2
												else
													local QD = u(W, FD + 2)
													if QD < 128 then
														_D, BD = MD - 128 + (tD - 128) * 16384 + QD * 128, FD + 3
													else
														local rD = u(W, FD + 3)
														_D, BD =
															(MD - 128) * 2097152
																+ (tD - 128) * 128
																+ (QD - 128)
																+ rD % 128 * 16384
																+ (rD - rD % 128) * 2097152,
															FD + 4
													end
												end
											end
											MD, FD = TD * 16843009, BD + _D
											local tD = FD - _D % 4
											for _D = BD, tD - 1, 4 do
												S(W, _D, (R(y(W, _D), MD)))
											end
											for MD = tD, FD - 1, 1 do
												N(W, MD, (R(u(W, MD), TD)))
											end
											A[t] = 26
											F[t] = 100
											E[t] = 12
											M[t] = 38
										elseif p ~= 8 then
											h[A[t]] = h[E[t]] ~= F[t]
										else
											h[E[t]] = R(h[F[t]], h[A[t]])
										end
									end
								end
							end
						else
							if p < 41 then
								if p < 34 then
									if p < 30 then
										if p < 28 then
											h[E[t]] = z[F[t]][P[t]]
										elseif p == 29 then
											h[A[t]] = h[F[t]] .. h[E[t]]
										else
											h[F[t]] = h[E[t]][P[t]]
										end
									else
										if p < 32 then
											if p ~= 31 then
												h[F[t]](h[A[t]])
											else
												v, o, L = E[t], A[t], F[t]
												C, m, q = v + L - 1, v + o, k(h[v](w(h, v + 1, v + o)))
												V(q, 1, L, v, h)
											end
										else
											if p == 33 then
												o, v = A[t], F[t] + 1
												for W = 1, E[t], 1 do
													o = J(R(o, (O(o, 13))), 536870911)
													o = R(o, (d(o, 13)))
													o = J(R(o, (O(o, 14))), 536870911)
													A[v] = R(A[v], (J(d(o, 0), 127)))
													F[v] = R(F[v], (J(d(o, 7), 127)))
													E[v] = R(E[v], (J(d(o, 14), 127)))
													M[v] = R(M[v], (J(d(o, 21), 127)))
													v = v + 1
												end
												M[t] = 38
											else
												f[P[t]] = D[t]
											end
										end
									end
								else
									if p < 37 then
										if p >= 35 then
											if p ~= 36 then
												t = if h[E[t]] then A[t] else F[t]
											else
												h[A[t]][_[t]] = h[E[t]]
											end
										else
											if j then
												for W in l, j, nil do
													local TD = j[W]
													if TD then
														TD[4] = TD
														TD[5] = h[W]
														TD[6] = 5
														j[W] = nil
													end
												end
											end
											if Y then
												for W, TD in l, Y, nil do
													local FD = TD[5]
													if Y then
														TD = Y[W]
														if TD then
															local MD, _D = W + FD, c(FD)
															V(h, W, MD - 1, 1, _D)
															TD[4] = _D
															TD[6] = 1
															Y[W] = nil
														end
													end
												end
											end
											return
										end
									else
										if p < 39 then
											if p ~= 38 then
												v = A[t]
												h[v], h[v + 1] = F[t], E[t]
											else
											end
										else
											if p == 40 then
												v, o, L = E[t], A[t], F[t]
												C = v + o
												h[v] = k(h[v](w(h, v + 1, C)))
											else
												h[F[t]](h[A[t]], h[E[t]])
											end
										end
									end
								end
							else
								if p < 48 then
									if p >= 44 then
										if p >= 46 then
											if p ~= 47 then
												x = h[A[t]]
											else
												h[A[t]] = h[F[t]](h[E[t]])
											end
										else
											if p ~= 45 then
												h[F[t]] = R(D[t], P[t])
											else
												t = E[t]
											end
										end
									else
										if p >= 42 then
											if p == 43 then
												h[A[t]][_[t]] = D[t]
											else
												v = z[F[t]]
												h[E[t]] = v[4][v[6]]
											end
										else
											h[A[t]] = h[E[t]] / h[F[t]]
										end
									end
								else
									if p >= 51 then
										if p >= 53 then
											if p ~= 54 then
												v = E[t]
												h[v], h[v + 1] = _[t], P[t]
											else
												h[E[t]] = h[F[t]] - A[t]
											end
										else
											if p ~= 52 then
												local P
												local W, TD, FD = A[t], D[t], _[t]
												local MD = FD[0]
												if MD then
													local _D = #MD / 3
													if _D > 0 then
														P = {}
														local BD, tD = j, Y
														for QD = 1, _D, 1 do
															local _D = (QD - 1) * 3
															local rD, DD = MD[_D + 3], MD[_D + 2]
															if rD == 3 then
																BD = BD or {}
																local PD = BD[DD]
																if PD then
																else
																	PD = { [6] = DD, [4] = h }
																	BD[DD] = PD
																end
																P[QD] = PD
															else
																if rD == 0 then
																	P[QD] = h[DD]
																else
																	if rD == 2 then
																		P[QD] = z[DD]
																	else
																		if rD == 1 then
																			tD = tD or {}
																			local rD = tD[DD]
																			if rD then
																			else
																				rD =
																					{ [4] = h, [5] = MD[_D + 1], [6] = DD }
																				tD[DD] = rD
																			end
																			P[QD] = rD
																		else
																		end
																	end
																end
															end
														end
														j, Y = BD, tD
													else
													end
												else
												end
												MD = FD[-2]
												FD[MD] = P
												local P = TD(w(FD, 1, FD[-1]))
												FD[MD] = nil
												h[W] = P
											else
												if j then
													for P in l, j, nil do
														local W = j[P]
														if W then
															W[4] = W
															W[5] = h[P]
															W[6] = 5
															j[P] = nil
														end
													end
												end
												if Y then
													for P, W in l, Y, nil do
														local TD = W[5]
														if Y then
															W = Y[P]
															if W then
																local FD = c(TD)
																V(h, P, P + TD - 1, 1, FD)
																W[4] = FD
																W[6] = 1
																Y[P] = nil
															end
														end
													end
												end
												return h[A[t]]
											end
										end
									else
										if p >= 49 then
											if p == 50 then
												h[A[t]] = h[E[t]] == F[t]
											else
												t = if h[A[t]] ~= F[t] then E[t] else t
											end
										else
											h[F[t]] = E[t]
										end
									end
								end
							end
						end
						t = t + 1
					end
				else
					x, t = Z, r
				end
				if s == 158 then
					while true do
						g = A[t]
						if g >= 35 then
							if g < 53 then
								if g >= 44 then
									if g < 48 then
										if g >= 46 then
											if g == 47 then
												h[M[t]] = f[_[t]][D[t]]
											else
												h[F[t]] = {}
											end
										else
											if g ~= 45 then
												h[F[t]] = h[E[t]][h[M[t]]]
											else
												v, o, L = F[t], M[t], E[t]
												C, m, q = v + L - 1, v + o, k(h[v](w(h, v + 1, v + o)))
												V(q, 1, L, v, h)
											end
										end
									else
										if g >= 50 then
											if g >= 51 then
												if g == 52 then
													if j then
														for r in l, j, nil do
															local P = j[r]
															if P then
																P[4] = P
																P[5] = h[r]
																P[6] = 5
																j[r] = nil
															end
														end
													end
													if Y then
														for r, P in l, Y, nil do
															local s = P[5]
															if Y then
																P = Y[r]
																if P then
																	local Z, p = r + s, c(s)
																	V(h, r, Z - 1, 1, p)
																	P[4] = p
																	P[6] = 1
																	Y[r] = nil
																end
															end
														end
													end
													return h[M[t]](h[F[t]], w(h[E[t]], 1, h[E[t]].n))
												else
													if j then
														for r in l, j, nil do
															local P = j[r]
															if P then
																P[4] = P
																P[5] = h[r]
																P[6] = 5
																j[r] = nil
															end
														end
													end
													if Y then
														for r, P in l, Y, nil do
															local s = P[5]
															if Y then
																P = Y[r]
																if P then
																	local Z = c(s)
																	V(h, r, r + s - 1, 1, Z)
																	P[4] = Z
																	P[6] = 1
																	Y[r] = nil
																end
															end
														end
													end
													return D[t]
												end
											else
												h[E[t]] = _[t]
											end
										else
											if g ~= 49 then
												t = if h[E[t]] ~= F[t] then M[t] else t
											else
												h[E[t]] = h[M[t]][_[t]]
											end
										end
									end
								else
									if g >= 39 then
										if g >= 41 then
											if g < 42 then
												h[M[t]] = h[E[t]] - F[t]
											else
												if g ~= 43 then
													h[E[t]] = h[M[t]] .. _[t]
												else
													v = E[t]
													h[v], h[v + 1] = h[F[t]], h[M[t]]
												end
											end
										else
											if g ~= 40 then
												f[Q[t]] = h[F[t]]
											else
												h[M[t]] = h[F[t]] * h[E[t]]
											end
										end
									else
										if g >= 37 then
											if g == 38 then
												h[F[t]](h[M[t]], h[E[t]])
											else
												h[F[t]][D[t]] = Q[t]
											end
										else
											if g ~= 36 then
												v = F[t]
												h[v], h[v + 1] = D[t], Q[t]
											else
												h[F[t]] = h[M[t]] + D[t]
											end
										end
									end
								end
							else
								if g >= 62 then
									if g < 66 then
										if g < 64 then
											if g == 63 then
												h[M[t]] = h[F[t]] + E[t]
											else
												h[M[t]] = z[E[t]]
											end
										else
											if g == 65 then
												if j then
													for r in l, j, nil do
														local P = j[r]
														if P then
															P[4] = P
															P[5] = h[r]
															P[6] = 5
															j[r] = nil
														end
													end
												end
												if Y then
													for r, P in l, Y, nil do
														local s = P[5]
														if Y then
															P = Y[r]
															if P then
																local Z = c(s)
																V(h, r, r + s - 1, 1, Z)
																P[4] = Z
																P[6] = 1
																Y[r] = nil
															end
														end
													end
												end
												return h[M[t]](_[t])
											else
												v = z[M[t]]
												v[4][v[6]] = D[t]
											end
										end
									else
										if g < 68 then
											if g == 67 then
												t = if h[F[t]] < h[E[t]] then t else M[t]
											else
												h[M[t]] = _[t] .. h[E[t]]
											end
										else
											if g >= 69 then
												if g ~= 70 then
													h[E[t]] = k(h[F[t]](h[M[t]]))
												else
													h[E[t]] = h[M[t]][F[t]]
												end
											else
												v, o = { ... }, E[t]
												V(v, 1, M[t], o, h)
											end
										end
									end
								else
									if g < 57 then
										if g < 55 then
											if g == 54 then
												h[F[t]](h[M[t]])
											else
												h[M[t]](h[E[t]], _[t])
											end
										else
											if g == 56 then
												v, o = F[t], h[E[t]]
												h[v + 1] = o
												h[v] = o[Q[t]]
											else
												local r, P = F[t]
												local s, Z = Q[t], D[t]
												local p = Z[0]
												if p then
													local W = #p / 3
													if W > 0 then
														P = {}
														local TD, FD = j, Y
														for MD = 1, W, 1 do
															local W = (MD - 1) * 3
															local _D, BD = p[W + 3], p[W + 2]
															if _D == 3 then
																TD = TD or {}
																local tD = TD[BD]
																if tD then
																else
																	tD = { [6] = BD, [4] = h }
																	TD[BD] = tD
																end
																P[MD] = tD
															else
																if _D == 0 then
																	P[MD] = h[BD]
																else
																	if _D == 2 then
																		P[MD] = z[BD]
																	else
																		if _D == 1 then
																			FD = FD or {}
																			local _D = FD[BD]
																			if _D then
																			else
																				_D =
																					{ [4] = h, [5] = p[W + 1], [6] = BD }
																				FD[BD] = _D
																			end
																			P[MD] = _D
																		else
																		end
																	end
																end
															end
														end
														j, Y = TD, FD
													else
													end
												else
												end
												p = Z[-2]
												Z[p] = P
												local P = s(w(Z, 1, Z[-1]))
												Z[p] = nil
												h[r] = P
											end
										end
									else
										if g < 59 then
											if g ~= 58 then
												x = h[M[t]]
											else
												h[E[t]] = M[t] - h[F[t]]
											end
										else
											if g >= 60 then
												if g ~= 61 then
													t = if h[F[t]] ~= Q[t] then E[t] else t
												else
													v = M[t]
													h[v], h[v + 1] = D[t], F[t]
												end
											else
												if j then
													for r in l, j, nil do
														local P = j[r]
														if P then
															P[4] = P
															P[5] = h[r]
															P[6] = 5
															j[r] = nil
														end
													end
												end
												if Y then
													for r, P in l, Y, nil do
														local s = P[5]
														if Y then
															P = Y[r]
															if P then
																local Z = c(s)
																V(h, r, r + s - 1, 1, Z)
																P[4] = Z
																P[6] = 1
																Y[r] = nil
															end
														end
													end
												end
												return h[F[t]]
											end
										end
									end
								end
							end
						else
							if g >= 17 then
								if g >= 26 then
									if g < 30 then
										if g < 28 then
											if g ~= 27 then
												h[M[t]][F[t]] = h[E[t]]
											else
												h[M[t]] = x
											end
										else
											if g == 29 then
												t = if h[F[t]] <= M[t] then t else E[t]
											else
												h[F[t]] = R(h[E[t]], M[t])
											end
										end
									else
										if g >= 32 then
											if g >= 33 then
												if g ~= 34 then
													v, o, L, C =
														M[t], F[t], E[t], R(x, J(d(x, 14), 262143), (J(d(x, 28), 15)))
													m = o < 16384 and 7 or (o < 2097152 and 14 or 21)
													q, a = d(o, m), J(o, O(1, m) - 1)
													E[t] = R(L, 118, (J(d(C, 14), 127)))
													A[t] = R(q, 41, (J(d(C, 21), 127)))
													F[t] = R(a, 76, (J(d(C, 7), 127)))
													M[t] = R(v, 118, (J(C, 127)))
													t = t - 1
												else
													o, v = E[t], M[t] + 1
													for r = 1, F[t], 1 do
														o = J(R(o, (O(o, 13))), 536870911)
														o = R(o, (d(o, 13)))
														o = J(R(o, (O(o, 14))), 536870911)
														M[v] = R(M[v], (J(d(o, 0), 127)))
														F[v] = R(F[v], (J(d(o, 7), 127)))
														E[v] = R(E[v], (J(d(o, 14), 127)))
														A[v] = R(A[v], (J(d(o, 21), 127)))
														v = v + 1
													end
													A[t] = 23
												end
											else
												v = z[F[t]]
												v[4][v[6]] = h[M[t]]
											end
										else
											if g ~= 31 then
												h[E[t]] = M[t] * h[F[t]]
											else
												h[E[t]] = h[M[t]]
											end
										end
									end
								else
									if g < 21 then
										if g >= 19 then
											if g == 20 then
												local r, P, s = M[t], F[t], B[6]
												local Z = R(s[r], 231503553)
												s[r] = Z
												s, r = B[5], Z + 1
												Z = u(s, r)
												local p, W
												if Z < 128 then
													p, W = Z, r + 1
												else
													local TD = u(s, r + 1)
													if TD < 128 then
														p, W = Z - 128 + TD * 128, r + 2
													else
														local FD = u(s, r + 2)
														if FD < 128 then
															p, W = Z - 128 + (TD - 128) * 16384 + FD * 128, r + 3
														else
															local MD = u(s, r + 3)
															p, W =
																(Z - 128) * 2097152
																	+ (TD - 128) * 128
																	+ (FD - 128)
																	+ MD % 128 * 16384
																	+ (MD - MD % 128) * 2097152,
																r + 4
														end
													end
												end
												r, Z = P * 16843009, W + p
												local TD = Z - p % 4
												for p = W, TD - 1, 4 do
													S(s, p, (R(y(s, p), r)))
												end
												for r = TD, Z - 1, 1 do
													N(s, r, (R(u(s, r), P)))
												end
												M[t] = 173
												F[t] = 165
												E[t] = 60
												A[t] = 23
											else
												v, o, L = M[t], E[t], F[t]
												C, m = v + L - 1, v + o
												q = h[m]
												a = q.n
												n = o + a - 1
												q.n = n
												V(q, 1, a, o, q)
												V(h, v + 1, m - 1, 1, q)
												H = k(h[v](w(q, 1, q.n)))
												V(H, 1, L, v, h)
											end
										else
											if g == 18 then
												if j then
													for r in l, j, nil do
														local P = j[r]
														if P then
															P[4] = P
															P[5] = h[r]
															P[6] = 5
															j[r] = nil
														end
													end
												end
												if Y then
													for r, P in l, Y, nil do
														local s = P[5]
														if Y then
															P = Y[r]
															if P then
																local n = c(s)
																V(h, r, r + s - 1, 1, n)
																P[4] = n
																P[6] = 1
																Y[r] = nil
															end
														end
													end
												end
												return h[F[t]](h[E[t]])
											else
												h[M[t]] = E[t]
											end
										end
									else
										if g < 23 then
											if g ~= 22 then
												t = M[t]
											else
												v, o, L, C =
													M[t], R(x, J(d(x, 14), 262143), (J(d(x, 28), 15))), F[t], E[t]
												m = L < 2097152 and 7 or 14
												q, a = d(L, m), J(L, O(1, m) - 1)
												E[t] = R(C, 121, (J(d(o, 14), 127)))
												F[t] = R(a, 115, (J(d(o, 7), 127)))
												M[t] = R(v, 7, (J(o, 127)))
												A[t] = R(q, 46, (J(d(o, 21), 127)))
												t = t - 1
											end
										else
											if g >= 24 then
												if g ~= 25 then
													f[D[t]] = _[t]
												else
													h[M[t]] = h[E[t]]()
												end
											end
										end
									end
								end
							else
								if g >= 8 then
									if g >= 12 then
										if g < 14 then
											if g == 13 then
												o, v = (R(F[t], (J(R(x, (J(d(x, 29), 7))), 536870911)))), M[t] + 1
												for _ = 1, E[t], 1 do
													o = J(R(o, (O(o, 13))), 536870911)
													o = R(o, (d(o, 13)))
													o = J(R(o, (O(o, 14))), 536870911)
													M[v] = R(M[v], (J(d(o, 0), 127)))
													F[v] = R(F[v], (J(d(o, 7), 127)))
													E[v] = R(E[v], (J(d(o, 14), 127)))
													A[v] = R(A[v], (J(d(o, 21), 127)))
													v = v + 1
												end
												A[t] = 23
											else
												h[F[t]] = h[E[t]](h[M[t]])
											end
										else
											if g < 15 then
												v = M[t]
												o, L, C = h[v], h[v + 1], h[v + 2]
												h[v] = o(L, C)
											else
												if g == 16 then
													t = if h[E[t]] then M[t] else F[t]
												else
													local _, r, P =
														M[t], R(F[t], (J(R(x, (J(d(x, 29), 7))), 536870911))), B[6]
													local s = R(P[_], 231503553)
													P[_] = s
													P, _ = B[5], s + 1
													s = u(P, _)
													local B, m
													if s < 128 then
														B, m = s, _ + 1
													else
														local q = u(P, _ + 1)
														if q < 128 then
															B, m = s - 128 + q * 128, _ + 2
														else
															local n = u(P, _ + 2)
															if n < 128 then
																B, m = s - 128 + (q - 128) * 16384 + n * 128, _ + 3
															else
																local H = u(P, _ + 3)
																B, m =
																	(s - 128) * 2097152
																		+ (q - 128) * 128
																		+ (n - 128)
																		+ H % 128 * 16384
																		+ (H - H % 128) * 2097152,
																	_ + 4
															end
														end
													end
													_, s = r * 16843009, m + B
													local q = s - B % 4
													for B = m, q - 1, 4 do
														S(P, B, (R(y(P, B), _)))
													end
													for _ = q, s - 1, 1 do
														N(P, _, (R(u(P, _), r)))
													end
													M[t] = 178
													F[t] = 74
													E[t] = 9
													A[t] = 23
												end
											end
										end
									else
										if g >= 10 then
											if g ~= 11 then
												h[F[t]] = h[M[t]] == E[t]
											else
												h[F[t]] = h[M[t]] .. h[E[t]]
											end
										else
											if g ~= 9 then
												v = z[M[t]]
												h[E[t]] = v[4][v[6]]
											else
												h[E[t]] = f[Q[t]]
											end
										end
									end
								else
									if g >= 4 then
										if g < 6 then
											if g == 5 then
												h[F[t]](D[t])
											else
												h[M[t]] = h[F[t]] / h[E[t]]
											end
										else
											if g ~= 7 then
												v = F[t]
												local _, B, Q = X()
												if _ then
													h[v] = B
													h[v + 1] = Q
													t = E[t]
												else
													t = M[t]
												end
												o, L, C = _, B, Q
											else
												h[M[t]] = #h[E[t]]
											end
										end
									else
										if g >= 2 then
											if g == 3 then
												h[F[t]] = R(h[M[t]], D[t])
											else
												if j then
													for _ in l, j, nil do
														local B = j[_]
														if B then
															B[4] = B
															B[5] = h[_]
															B[6] = 5
															j[_] = nil
														end
													end
												end
												if Y then
													for _, B in l, Y, nil do
														local Q = B[5]
														if Y then
															B = Y[_]
															if B then
																local r, D = _ + Q - 1, c(Q)
																V(h, _, r, 1, D)
																B[4] = D
																B[6] = 1
																Y[_] = nil
															end
														end
													end
												end
												return
											end
										else
											if g ~= 1 then
												t = if h[F[t]] ~= h[M[t]] then E[t] else t
											else
												b, v, o = { [9] = U, [6] = X, [7] = b, [5] = e, [8] = G }, F[t], I(K)
												o(T, h[v], h[v + 1], h[v + 2])
												e = E[t]
												t, X = M[t], o
											end
										end
									end
								end
							end
						end
						t = t + 1
					end
				end
			end
		end
	end,
	[949] = function(T, T, T, T)
		return function(T, F)
			local F = T[1]
			return function(T)
				local M, _ = 0
				for B, t in ipairs(T:GetDescendants()) do
					if t:IsA("BasePart") or t:IsA("Part") or t:IsA("MeshPart") then
						if t.CanCollide then
							B = M + 1
							_ = _ or t
							t.CanCollide = false
							M = B
						else
						end
					else
					end
				end
				if M > 0 then
					if F(T, "Collision") then
						print("part dang bat va cham : ", T:GetFullName(), "so luong:", M, "part mau:", _:GetFullName())
					end
				end
			end
		end
	end,
	[3245] = function(T, T, T, T)
		return function(T, F, F)
			local F = T[1]
			local M = T[2]
			return function()
				local T = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
				if
					(
						if T
							then not T
							else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
					) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
				then
					getgenv().RespawnVolcano = true
					if SeaFighting() then
						return
					end
					local T = checkboat()
					local _ = if T then T and F:DistanceFromCharacter(T.VehicleSeat.Position) >= 4000 else not T
					if _ then
						local _ = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
						if (_.Position - F.Character.HumanoidRootPart.Position).Magnitude > 8 then
							if (_.Position - F.Character.HumanoidRootPart.Position).Magnitude > 1000 then
								if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
									F.Character.Humanoid.Health = 0
									return
								end
							end
							toTarget(_)
						else
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
							wait(3)
						end
					elseif F.Character.Humanoid.Sit then
						local _, B, t =
							CFrame.new(-118834.515625, 160, -78.9505844116211) * CFrame.new(0, 0, 99999999),
							CFrame.new(-32975.9921875, 160, 25963.7109375),
							if Settings["Will Back When over 10km"]
								then if DistanceFindLeviathan() >= 12000
									then true
									else if DistanceFindLeviathan() <= 4800 then false else false
								else false
						while true do
							task.wait(0.5)
							NoclipBoat(T)
							if Settings["Will Back When over 10km"] then
								t = if DistanceFindLeviathan() >= 10000
									then true
									else if DistanceFindLeviathan() <= 4800 then false else t
								if t then
									manageTween(T.VehicleSeat, B, 150, "TweenBoatBack")
								end
							else
							end
							if if t then not Settings["Will Back When over 10km"] else not t then
								manageTween(T.VehicleSeat, _, 150, "TweenBoat")
							end
							local _ = Settings["Auto Find Prehistoric Island"]
							local B = (if _ then SeaFighting() else not _) or not F.Character.Humanoid.Sit
							if B or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
								break
							end
						end
						if getgenv().TweenBoat then
							getgenv().TweenBoat:Pause()
							getgenv().TweenBoat:Cancel()
						end
						if getgenv().TweenBoatBack then
							getgenv().TweenBoatBack:Pause()
							getgenv().TweenBoatBack:Cancel()
						end
					else
						if getgenv().TweenBoat then
							getgenv().TweenBoat:Pause()
							getgenv().TweenBoat:Cancel()
						end
						if getgenv().TweenBoatBack then
							getgenv().TweenBoatBack:Pause()
							getgenv().TweenBoatBack:Cancel()
						end
						toTarget(T.VehicleSeat.CFrame)
					end
				else
					if getgenv().RespawnVolcano then
						if Settings["Webhook Find Prehistoric Island"] then
							getgenv().RespawnVolcano = false
							WebhookFindVolcano()
						end
					end
					if getgenv().TweenBoat then
						getgenv().TweenBoat:Pause()
						getgenv().TweenBoat:Cancel()
					end
					M[4][M[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Prehistoric Island Spawned", ShowTime = 5 })
					ToggleAutoFindPrehistoricIsland:SetStage(false)
					wait(5)
				end
			end
		end
	end,
	[67] = buffer.create,
	HJ = function(T, F, M, _, B, t, Q, r, D, P, s, A, E)
		if A <= 29 then
			local v = T[64](D, t + 3)
			local j, m, q, n, H = (Q - 128) * 2097152, (B - 128) * 128, F - 128, 16384 * (v % 128), v % 128
			local a = 2097152 * (v - H)
			v = q + n + j + (m + a)
			return 91, 4 + t, v, s
		elseif A <= 30 then
			s[-2] = E
			s[0] = Q
			return 61, t, D, s
		else
			F(P, B, (_(M, r, s)))
			local F, M = T.iD[E], 8
			T[42](T.pD, M, (T[8](T[72](D, Q + M), s, T.YD[F])))
			local M, M = T.iD[F], T.pD
			local F, _, B = T[7](M, t), T[7](M, 4), T[7](M, 8)
			return 198, t, Q, (T[2979](F, _, B))
		end
	end,
	[48] = bit32.rrotate,
	[27] = function(T, T, T, T, T)
		return function(T)
			return function(T, F)
				local M, _ = 1 / 0
				for B, t in ipairs((F or workspace:WaitForChild("Map")):GetDescendants()) do
					if t:IsA("BasePart") then
						if t.CanCollide then
							if t.Position.Y + t.Size.Y / 2 > T.Y then
								B = (t.Position - T).Magnitude
								if B < M then
									M, _ = B, t
								else
								end
							else
							end
						else
						end
					else
					end
				end
				if _ then
					return Vector3.new(_.Position.X, _.Position.Y + _.Size.Y / 2, _.Position.Z), _
				end
				return nil
			end
		end
	end,
	mJ = function(T, F, M, _, B, t, Q, r)
		if B <= 138 then
			local D = t + 1
			return 108, M, _
		elseif B <= 139 then
			return 198, T[109](t, T[64](Q, F), F + 1), _
		else
			local T, F = _ - 128, 16384 * (r - 128)
			local _ = 128 * Q + F + T
			return 177, 3 + M, _
		end
	end,
	FJ = function(T, F, M, _, B, t, Q, r, D, P, s, A, E)
		if B then
			if A <= 13 then
				local B, v = P - 1, 1 + 0
				local j = Q - v
				return 168, { _, B + 0, v, j, nil }, F, M, s
			elseif A <= 14 then
				return 161, _[4], F, M, s
			else
				local B, Q, v = _[5], _[4], _[2]
				local j, m = B + Q, Q <= 0
				B, Q = j >= v, j <= v
				v = m and B or not m and Q
				_[5] = j
				if v then
					return 164, _, F, j, s
				else
					return 179, _, F, M, s
				end
			end
		elseif A <= 16 then
			local B = T[64](t, 1 + E)
			return B >= 128 and 55 or 62, _, F, M, B
		elseif A <= 17 then
			local B = T[73](E, r, P)
			D[F] = B
			return 198, _, B, M, s
		else
			local T, B = P - 1, 1 + 0
			return 133, { s - B, _, B, nil, T + 0 }, F, M, s
		end
	end,
	[8394] = function(T, T, T)
		return function(T, F, F)
			local F = T[1]
			return function()
				WarnOnce("AutoCDKGoodHeaven", "Auto CDK: dang lam Good Trial 5/5.")
				if
					(
						game:GetService("Workspace")._WorldOrigin.Locations["Heavenly Dimension"].Position
						- F.Character.HumanoidRootPart.Position
					).Magnitude < 1000
				then
					if
						game:GetService("Workspace").Map.HeavenlyDimension.Exit.BrickColor
						== BrickColor.new("Cloudy grey")
					then
						game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame =
							game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame
						toTarget(game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame)
						return
					end
					if DetectMobCDK() then
						WarnOnce("AutoCDKGoodHeavenMobs", "Auto CDK: dang don enemy trong Heavenly Dimension.")
						repeat
							task.wait()
							local T = DetectMobHell()
							sizepart(T)
							equiptool(NameWeapon("Sword"))
							toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							getgenv().ClickM1(T)
						until not DetectMobCDK()
					else
						local T = TourchGood5()
						if T then
							WarnOnce(
								"AutoCDKGoodTorch",
								"Auto CDK: dang kich hoat Torch " .. T .. " trong Heavenly Dimension."
							)
							repeat
								task.wait()
								if
									(
										F.Character.HumanoidRootPart.Position
										- game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. T].Position
									).Magnitude > 5
								then
									toTarget(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. T].CFrame)
								else
									fireproximityprompt(
										game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. T].ProximityPrompt,
										0
									)
									fireproximityprompt(
										game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. T].ProximityPrompt,
										1
									)
								end
							until DetectMobCDK()
							F.Character.HumanoidRootPart.CFrame = F.Character.HumanoidRootPart.CFrame
								* CFrame.new(0, 50, 0)
						else
							WarnOnce(
								"AutoCDKGoodHeavenWait",
								"Auto CDK: dang cho enemy hoac Torch trong Heavenly Dimension."
							)
						end
					end
				else
					local T = CheckNameBoss("Cake Queen")
					if T then
						WarnOnce("AutoCDKGoodCakeQueen", "Auto CDK: dang danh Cake Queen.")
						CDKGoodQuestKeep()
						while true do
							task.wait()
							CDKGoodQuestKeep()
							sizepart(T)
							equiptool(NameWeapon("Sword"))
							ClickM1(T)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(T.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							end
							local M = IsMobAlive(T)
							local _ = (if M then not Settings["Auto CDK"] else not M)
								or F.Character.Humanoid.Health <= 0
							if _ then
								break
							end
						end
						TweenManager.CancelCurrent()
						local M = IsMobAlive(T)
						if (if M then not M else Settings["Auto CDK"]) and F.Character.Humanoid.Health > 0 then
							WarnOnce(
								"AutoCDKGoodCakeQueenDead",
								"Auto CDK: Cake Queen da chet, dang cho len Heavenly Dimension."
							)
							local T = os.clock()
							while true do
								task.wait(0.5)
								CDKGoodQuestKeep()
								local M, _ =
									game:GetService("Workspace")._WorldOrigin.Locations["Heavenly Dimension"].Position,
									F.Character.HumanoidRootPart
								local B = (M - _.Position).Magnitude < 1000
									or os.clock() - T >= 10
									or not Settings["Auto CDK"]
									or F.Character.Humanoid.Health <= 0
								if B then
									break
								end
							end
						end
					else
						if Settings["Select Method Hop CDK1"] then
							if Settings["Select Method Hop CDK1"]["Find Cake Queen"] then
								if BossSpawn("Cake Queen") then
									WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang cho Cake Queen xuat hien.")
								else
									WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang hop server tim Cake Queen.")
									HopServer()
								end
							else
								WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang cho Cake Queen xuat hien.")
							end
						else
							WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang cho Cake Queen xuat hien.")
						end
						wait(5)
					end
				end
			end
		end
	end,
	[110] = function(T, T, T, T)
		return function(T)
			return function(T, F, M, _)
				local B, t = {}, if string.find(T, "Lv.") then T:gsub(" %pLv. %d+%p", "") else nil
				for Q, r in pairs(TableMobSpawn) do
					Q = if string.find(r.Name, "Lv.") then r.Name:gsub(" %pLv. %d+%p", "") else nil
					if r:IsA("Part") then
						if Q and Q == T then
							table.insert(B, r)
						elseif T == r.Name then
							table.insert(B, r)
						elseif t then
							if r.Name == t then
								table.insert(B, r)
							end
						end
					end
				end
				if M then
					local M, t = 1 / 0
					for Q, Q in next, B, nil do
						T = (F.HumanoidRootPart.Position - Q.Position).Magnitude
						if M > T then
							M, t = T, Q
						else
						end
					end
					return t
				else
					local T = {}
					for F, F in next, B, nil do
						if (_.Position - F.Position).Magnitude <= 200 then
							table.insert(T, F)
						end
					end
					if #T < #B then
						return true
					end
				end
			end
		end
	end,
	EJ = function(T, F, M, _, B, t, Q, r, D, P, s, A, E)
		if s <= 29 then
			if s <= 28 then
				local v, j = T[42], T[72](t, r + D)
				v(_, r, (T[8](T.YD[M], E, j)))
				return 22, P, T.iD[M], F, A, B
			else
				local r = T[64](t, 2 + D)
				return 128 <= r and 16 or 13, P, M, F, A, r
			end
		elseif s <= 30 then
			return 6, P[4], M, F, A, B
		else
			local t, r, D, s = T[64](_, 3 + F), (A - 128) * 2097152, (Q - 128) * 128, B - 128
			local T = D + (t % 128 * 16384 + (t - t % 128) * 2097152 + (r + s))
			return 20, P, M, 4 + F, T, B
		end
	end,
	vD = function(T, F, M, _, B, t, Q, r, D, P, s)
		if t <= 5 then
			if t <= 4 then
				_[F] = r
				return 8, D, P, B, M, F, r, Q
			else
				local _ = 1 + 0
				local A = 0 - _
				return 18, { _, 255 + 0, A, nil, D }, 121, 103, M, F, r, Q
			end
		elseif t <= 6 then
			local _ = T[64](P, 2 + M)
			return 128 <= _ and 32 or 35, D, P, B, M, F, r, _
		elseif t <= 7 then
			local T = r - 128
			local _ = s * 128 + T
			return 4, D, P, B, M + 2, F, _, Q
		else
			local T, _, t = D[5], D[2], D[4]
			local s, A = T + _, _ <= 0
			T, _ = s >= t, s <= t
			t = A and T or not A and _
			D[5] = s
			if t then
				return 13, D, P, B, M, s, r, Q
			else
				return 17, D, P, B, M, F, r, Q
			end
		end
	end,
	x = function(T, F, M, _, B)
		if F <= 45 then
			local F = T[64](M, _)
			return 128 > F and 142 or 144, _, F
		else
			return 146, 1 + _, B
		end
	end,
	[4738] = function(T, F, F, F, F)
		return function(F, F, M, M)
			local M = F[1]
			return function()
				local F, _, B, t, Q =
					Settings["Select Method Aimbot"] == "Target lowest HP Player",
					pairs,
					T[83](game.Workspace.Characters:GetChildren()),
					1 / 0
				local r, D = 1 / 0
				for P, s in _(T:cD(B)) do
					if s:IsA("Model") then
						local T, _ =
							s:FindFirstChildOfClass("Humanoid"),
							s.Name ~= M.Name
								and (
									game.Players.LocalPlayer.Team == game.Teams.Marines
										and game.Players[s.Name].Team ~= game.Teams.Marines
									or game.Players.LocalPlayer.Team ~= game.Teams.Marines
								)
						if _ and (if F then T and T.Health > 0 else not F) then
							P = (
								game.Players.LocalPlayer.Character.HumanoidRootPart.Position - s.HumanoidRootPart.Position
							).Magnitude
							if P < t then
								t, Q = P, s
							else
							end
							if F then
								if T.Health < r then
									if P <= (tonumber(Settings["Aimbot Low HP Range"]) or 350) then
										local F = T.Health
										r, D = F, s
									else
									end
								else
								end
							else
							end
						else
						end
					else
					end
				end
				return D or Q
			end
		end
	end,
	[122] = string.find,
	[41] = buffer.readbits,
	[40] = function(T, T, T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			local t = T[5]
			local Q = T[6]
			local r = T[7]
			local D = T[8]
			return function(T, P, s)
				if typeof(T) ~= "CFrame" then
					return
				end
				local A = F.Character
				if A then
					if not (A:FindFirstChild("HumanoidRootPart")) then
						return
					end
				else
					return
				end
				local E, v = A.HumanoidRootPart, A:FindFirstChildOfClass("Humanoid")
				if not v then
					return
				end
				if FruitDropBusy then
					if not s then
						return
					end
				end
				if M.EntranceInFlight then
					return
				end
				M.LastCall = tick()
				if v then
					if v.Sit then
						TweenManager.CancelCurrent()
						task.wait(0.1)
						getgenv().noclip = false
						_:SendKeyEvent(true, "Space", false, game)
						task.wait()
						_:SendKeyEvent(false, "Space", false, game)
						task.wait(0.1)
						if E:FindFirstChild("EffectsSY") then
							E.EffectsSY:Destroy()
						end
						v.Jump = true
						task.wait(0.1)
						E.CFrame = E.CFrame * CFrame.new(0, 10, 0)
						return
					end
				end
				if not (E:FindFirstChild("FloatForce")) then
					M.EnsureFloatForce(E)
				end
				local _, j, m, q =
					(T.Position - E.Position).Magnitude, false, false, workspace:FindFirstChild("_WorldOrigin")
				s = q and (q:FindFirstChild("Locations"))
				q = s and (s:FindFirstChild("Submerged Island"))
				if q then
					if q:IsA("BasePart") then
						s = q:FindFirstChild("Mesh")
						if s then
							if s:IsA("DataModelMesh") then
								local n = s.Scale.X / 2 + 8
								local H, a =
									(T.Position - q.Position).Magnitude <= n, (E.Position - q.Position).Magnitude <= n
								j, m = H, a
							else
							end
						else
						end
					else
					end
				else
				end
				s = game.PlaceId == getgenv().CheckPlaceId and j ~= m
				if Settings["Teleport Y"] then
					q = Settings["% Health Player"] or 40
					if v.Health / v.MaxHealth < q / 100 then
						B[4][B[6]] = true
					elseif v.Health / v.MaxHealth > 0.8 then
						B[4][B[6]] = false
					end
				else
					B[4][B[6]] = false
				end
				q, v =
					M.RouteConfig.Enabled
						and not ReadyToDodge
						and not B[4][B[6]]
						and not j
						and not m
						and not M.IsSpecialRoutePoint(E.Position)
						and not M.IsSpecialRoutePoint(T.Position),
					P and 8 or 50
				P = if _ < v
					then if B[4][B[6]]
						then false
						else if ReadyToDodge
							then false
							else if s
								then false
								else if q
									then M.FindRouteBlocker(
										A,
										E.Position,
										T.Position,
										M.RouteConfig.EndpointAllowance,
										true
									) ~= nil
									else false
					else false
				if _ < v then
					if not B[4][B[6]] then
						if ReadyToDodge then
						elseif s then
						elseif P then
						else
							TweenManager.CancelTweenOnly()
							t()
							E.CFrame = T
							return
						end
					end
				end
				if game.PlaceId ~= 122478697296975 then
					s = CFrame.new(28609.392578125, 14896.533203125, 106.4216537475586)
					if game.PlaceId == getgenv().CheckPlaceId then
						if (T.Position - s.Position).Magnitude > 3000 then
							if (s.Position - E.Position).Magnitude <= 3000 then
								M.PlayToTargetTween(E, s, 400, 8, false)
								if (s.Position - E.Position).Magnitude < 8 then
									game:GetService("ReplicatedStorage")
										:WaitForChild("Remotes")
										:WaitForChild("CommF_")
										:InvokeServer("RaceV4Progress", "Check")
									game:GetService("ReplicatedStorage")
										:WaitForChild("Remotes")
										:WaitForChild("CommF_")
										:InvokeServer("RaceV4Progress", "TeleportBack")
									TweenManager.CancelCurrent()
								end
								return
							end
						end
					end
					if game.PlaceId == getgenv().CheckPlaceId then
						if j then
							if not m then
								P = CFrame.new(
									-16269.4082,
									23.9799957,
									1371.66235,
									-0.999388933,
									0,
									-0.0349550731,
									0,
									1,
									0,
									0.0349550731,
									0,
									-0.999388933
								)
								if TryPortalTeleport(E, P) then
									return
								end
								M.PlayToTargetTween(E, P, 350, 8, false)
								if (P.Position - E.Position).Magnitude < 8 then
									game:GetService("ReplicatedStorage").Modules.Net
										:FindFirstChild("RF/SubmarineWorkerSpeak")
										:InvokeServer(unpack({ [1] = "TravelToSubmergedIsland" }))
									game:GetService("ReplicatedStorage").Remotes.CommF_
										:InvokeServer(unpack({ [1] = "SetLastSpawnPoint", [2] = "SubmergedIsland" }))
									TweenManager.CancelCurrent()
								end
								return
							end
						end
					end
					if game.PlaceId == getgenv().CheckPlaceId then
						if j then
						elseif m then
							v = CFrame.new(
								11427.9189,
								-2156.36401,
								9726.24023,
								-0.929097056,
								-7.17796156E-34,
								0.369835705,
								-7.17796156E-34,
								1,
								1.37611875E-34,
								-0.369835705,
								-1.37611875E-34,
								-0.929097056
							)
							M.PlayToTargetTween(E, v, 350, 8, false)
							if (v.Position - E.Position).Magnitude < 8 then
								game:GetService("ReplicatedStorage").Modules.Net
									:FindFirstChild("RF/SubmarineTransportation")
									:InvokeServer(unpack({ [1] = "GetAvailableLocations" }))
								game:GetService("ReplicatedStorage").Modules.Net
									:FindFirstChild("RF/SubmarineTransportation")
									:InvokeServer(unpack({ [1] = "InitiateTeleport", [2] = "Tiki Outpost" }))
								TweenManager.CancelCurrent()
							end
							return
						end
					end
					if TryPortalTeleport(E, T) then
						return
					end
					if
						Settings["Use Home Teleport"]
						and _ > 3250
						and tick() >= (HomeTeleportBlockUntil or 0)
						and not B[4][B[6]]
						and not ReadyToDodge
						and F.Data.Level.Value >= 30
					then
						local j = GetHomeReadyPosition()
						if j and _ - (T.Position - j).Magnitude > 3250 then
							HomeTeleportBlockUntil = tick() + 8
							M.EntranceInFlight = true
							TweenManager.CancelTweenOnly()
							E.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
							pcall(function()
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TeleportToSpawn")
							end)
							local m = tick() + 6
							while true do
								task.wait(0.2)
								local n = F.Character
									and F.Character:FindFirstChild("HumanoidRootPart")
									and (F.Character.HumanoidRootPart.Position - j).Magnitude < 500
								if n or tick() > m then
									break
								end
							end
							M.EntranceInFlight = false
							if F.Character then
								if F.Character:FindFirstChild("HumanoidRootPart") then
									if (F.Character.HumanoidRootPart.Position - j).Magnitude < 500 then
										HomeTeleportBlockUntil = 0
									end
								end
							end
							return
						end
					end
					if M.HandlePortalBoundary(E, T.Position) then
						return
					end
					local j, m, n, H = Q(E.Position), Q(T.Position), r(T.Position), r(E.Position)
					local Q = m and m.Name == "Celestial Domain" and (if j then j.Name ~= "Celestial Domain" else not j)
					if Q then
						local r = DetectNpcOni()
						if r then
							if not (r:FindFirstChild("HumanoidRootPart")) then
								return
							end
						else
							return
						end
						local a = r.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
						M.PlayToTargetTween(E, a, 350, 12, false)
						if (a.Position - E.Position).Magnitude < 300 then
							game:GetService("ReplicatedStorage").Modules.Net
								:WaitForChild("RF/CelestialDomainTransportation")
								:InvokeServer("InitiateTeleportToTemple")
							CelestialDomainController:LoadMap()
							TweenManager.CancelCurrent()
							task.wait(1)
						end
						return
					end
					Q = n and (n.Name == "Celestial Domain (Interior)" or n.Name == "Celestial Domain <Interior>")
					if Q then
						if j then
							if j.Name == "Celestial Domain" then
								game:GetService("ReplicatedStorage").Modules.Net
									:WaitForChild("RF/CelestialDomainTransportation")
									:InvokeServer("InitiateTeleportToInterior")
								TweenManager.CancelCurrent()
								task.wait(1)
								return
							end
						end
						local r = H
							and (H.Name == "Celestial Domain (Interior)" or H.Name == "Celestial Domain <Interior>")
						local a = if j then j.Name ~= "Celestial Domain" and not r else not j
						if a then
							local r = DetectNpcOni()
							if r then
								if not (r:FindFirstChild("HumanoidRootPart")) then
									return
								end
							else
								return
							end
							local a = r.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
							M.PlayToTargetTween(E, a, 350, 12, false)
							if (a.Position - E.Position).Magnitude < 300 then
								game:GetService("ReplicatedStorage").Modules.Net
									:WaitForChild("RF/CelestialDomainTransportation")
									:InvokeServer("InitiateTeleportToTemple")
								CelestialDomainController:LoadMap()
								TweenManager.CancelCurrent()
								task.wait(1)
								game:GetService("ReplicatedStorage").Modules.Net
									:WaitForChild("RF/CelestialDomainTransportation")
									:InvokeServer("InitiateTeleportToInterior")
							end
							return
						end
					end
					if
						H
						and (H.Name == "Celestial Domain (Interior)" or H.Name == "Celestial Domain <Interior>")
						and (
							if n
								then n.Name ~= "Celestial Domain (Interior)" and n.Name ~= "Celestial Domain <Interior>"
								else not n
						)
					then
						game:GetService("ReplicatedStorage").Modules.Net
							:WaitForChild("RF/CelestialDomainTransportation")
							:InvokeServer("Leave")
						TweenManager.CancelCurrent()
						task.wait(1)
						return
					end
					if j and j.Name == "Celestial Domain" and (if m then m.Name ~= "Celestial Domain" else not m) then
						game:GetService("ReplicatedStorage").Modules.Net
							:WaitForChild("RF/CelestialDomainTransportation")
							:InvokeServer("Leave")
						TweenManager.CancelCurrent()
						return
					end
					j, m, Q = tick(), pairs, M.EntranceSuppressedUntil
					for r, a in m(Q) do
						if j >= a then
							M.EntranceSuppressedUntil[r] = nil
						end
					end
					if M.EntranceInFlight then
						return
					end
					Q, m, H, n = pairs
					for r, a in Q(D) do
						local L, b = (T.Position - a).Magnitude, j < (M.EntranceSuppressedUntil[r] or 0)
						if
							(if b then not b else r ~= "Temple Clock" or L <= 3000)
							and ((if m then L < m else not m) or math.abs(L - m) <= 0.001 and tostring(r) < tostring(H))
						then
							m, H, n = L, r, a
						else
						end
					end
					Q = M.EntranceName
					local r = Q and D[Q]
					if r then
						if m then
							local D, a = (T.Position - r).Magnitude, j < (M.EntranceSuppressedUntil[Q] or 0)
							if if a then not a else Q ~= "Temple Clock" or D <= 3000 then
								if D + 750 < _ then
									if D <= m + 150 then
										H, n, m = Q, r, D
									else
									end
								else
								end
							else
							end
						else
						end
					else
					end
					Q = n and m + 750 < _
					if Q then
						if j < M.EntranceBusyUntil then
							return
						end
						M.EntranceName = H
						TweenManager.CancelTweenOnly()
						getgenv().noclip = true
						t()
						M.EntranceInFlight = true
						local _, Q, D = pcall(TeleToTempleOfTime)
						t()
						m, r = false, tick() + 0.75
						if _ then
							if Q then
								local t = m
								repeat
									local j = F.Character
									local F, a =
										j and (j:FindFirstChildOfClass("Humanoid")),
										j and (j:FindFirstChild("HumanoidRootPart"))
									if j ~= A then
										break
									elseif F then
										if F.Health <= 0 then
											break
										end
									else
										break
									end
									if a and (a.Position - n).Magnitude < 500 then
										t = true
										break
									end
									task.wait(0.05)
								until tick() >= r
								m = t
							else
							end
						else
						end
						if D then
							if D.Parent == workspace.Map then
								D:SetAttribute("ClientBorrowed", nil)
								if not m then
									local F = game.ReplicatedStorage:FindFirstChild("MapStash")
									if F then
										D.Parent = F
									end
								end
							end
						end
						M.EntranceInFlight = false
						M.EntranceBusyUntil = tick() + 1.5
						if _ and Q and m then
							M.EntranceFailures[H] = nil
							M.EntranceSuppressedUntil[H] = nil
						else
							D = (M.EntranceFailures[H] or 0) + 1
							M.EntranceFailures[H] = D
							if D >= 2 then
								M.EntranceFailures[H] = nil
								M.EntranceSuppressedUntil[H] = tick() + 8
							end
						end
						return
					end
					if game.PlaceId == getgenv().CheckPlaceId then
						if workspace.Map:FindFirstChild("CakeLoaf") then
							if workspace.Map.CakeLoaf:FindFirstChild("BigMirror") then
								if workspace.Map.CakeLoaf.BigMirror:FindFirstChild("Main") then
									if (Vector3.new(-1990.67, 4532.97, -14973.67) - T.Position).Magnitude <= 1000 then
										if
											(Vector3.new(-1990.67, 4532.97, -14973.67) - E.Position).Magnitude > 1000
										then
											M.PlayToTargetTween(
												E,
												workspace.Map.CakeLoaf.BigMirror.Main.CFrame,
												400,
												8,
												false
											)
											return
										end
									end
								end
							end
						end
					end
				end
				if E.Position.Y < -60 then
					if E.Position.Y > -100 then
						E.CFrame = E.CFrame * CFrame.new(0, 20, 0)
					end
				end
				s = CFrame.new()
				s = if ReadyToDodge
					then CFrame.new(0, 150, 0)
					else if B[4][B[6]] then CFrame.new(0, Settings["Distance Teleport Y"] or 800, 0) else s
				P = T * s
				T = (P.Position - E.Position).Magnitude
				v = if T < 3
					then if q
						then M.FindRouteBlocker(A, E.Position, P.Position, M.RouteConfig.EndpointAllowance, true) ~= nil
						else false
					else false
				if T < 3 then
					if not ReadyToDodge then
						if B[4][B[6]] then
						elseif v then
						else
							TweenManager.CancelTweenOnly()
							E.CFrame = P
							return
						end
					end
				end
				M.PlayToTargetTween(E, P, M.RouteConfig.TweenSpeed, nil, q)
			end
		end
	end,
	[53] = bit32.band,
	M = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if t <= 16 then
			if t <= 15 then
				local E, v, j = M[3], M[5], M[4]
				local m, q = E + v, v <= 0
				v, E = m >= j, m <= j
				j = q and v or not q and E
				M[3] = m
				if j then
					return 78, M, F, m, Q
				else
					return 44, M, F, s, Q
				end
			else
				local E = T[64](B, 2 + P)
				return E < 128 and 127 or 43, M, F, s, E
			end
		elseif t <= 17 then
			return 37, M[5], F, s, Q
		elseif t <= 18 then
			A[D] = _
			return 51, M, F, s, Q
		else
			local F = T[64](B, r)
			return F < 128 and 10 or 60, M, F, s, Q
		end
	end,
	TJ = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if B <= 75 then
			local B = T[64](M, 3 + _)
			local E, v, j, m = 2097152 * (F - 128), (t - 128) * 128, P - 128, 16384 * (B % 128)
			local P = 2097152 * (B - B % 128) + E + (j + (v + m))
			return 3, 4 + _, P, A
		else
			local B = (s * A + D) % 256
			T[22](r, Q, (T[8](t, T[64](M, Q + _), B)))
			return 158, _, F, B
		end
	end,
	[6] = function(T, T, T, T, T)
		return function(T, T, T, T, F, F)
			local F = T[1]
			return function()
				local T = F.Character and F.Character:FindFirstChild("HumanoidRootPart")
				if not T then
					return
				end
				local F, M, _, B = next, { workspace.NPCs, game:GetService("ReplicatedStorage").NPCs }, 1 / 0
				for t, t in F, M, nil do
					local F, M, Q = next, t:GetChildren()
					for r, r in F, M, Q do
						if r:GetAttribute("NPCLoaded") then
							if r:GetAttribute("NPCReady") then
								if r:GetAttribute("DisplayName") == "Celestial Member" then
									if r:FindFirstChild("HumanoidRootPart") then
										t = (T.Position - r.HumanoidRootPart.Position).Magnitude
										if t < _ then
											_, B = t, r
										else
										end
									else
									end
								else
								end
							else
							end
						else
						end
					end
				end
				return B, _
			end
		end
	end,
	[99] = buffer.readi16,
	[4821] = function(T, T, T)
		return function(T, T, T)
			return function()
				local T, F, M = next, game.Workspace.Characters:GetChildren()
				local _ = 0
				for B, t in T, F, M do
					B = CheckMultiAccount()[t.Name]
					_ = if B
						then if (
								t.HumanoidRootPart.Position
								- game:GetService("Workspace").Map["Temple of Time"][B .. "Corridor"].Door.Door.RightDoor.Union.Position
							).Magnitude < 100
							then _ + 1
							else _
						else _
				end
				if _ >= 2 then
					return true
				end
			end
		end
	end,
	[18] = buffer.fromstring,
	[1411] = function(T, F, F)
		return function(F, M)
			local M = F[1]
			local _ = F[2]
			local B = F[3]
			local t = F[4]
			local Q = F[5]
			return function(F)
				local r = DetectNameWpUpgrade(F)
				if not r then
					if getgenv().StatusUpgradeWP then
						StatusUpgradeWP.SetText(
							(getgenv().__BF_UiVietnamese and "Kh\195\180ng c\195\179 " or "No ")
								.. F
								.. (
									getgenv().__BF_UiVietnamese
										and " \196\145\225\187\131 n\195\162ng c\225\186\165p"
									or " to upgrade"
								)
						)
					end
					return
				end
				if NameWeapon(F) ~= r then
					if getgenv().StatusUpgradeWP then
						StatusUpgradeWP.SetText(
							(
								getgenv().__BF_UiVietnamese and "\196\144\225\187\149i v\197\169 kh\195\173: "
								or "Change Weapon"
							) .. r
						)
					end
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadItem", r)
					return
				end
				if if M[4][M[6]] then M[4][M[6]].NameWp ~= r else not M[4][M[6]] then
					if _[4][_[6]] then
						if getgenv().StatusUpgradeWP then
							StatusUpgradeWP.SetText(
								getgenv().__BF_UiVietnamese
										and "\196\144ang l\225\186\165y th\195\180ng tin n\195\162ng c\225\186\165p v\197\169 kh\195\173"
									or "Get info Upgrade WP"
							)
						end
						if B:DistanceFromCharacter(_[4][_[6]].Position) > 10 then
							toTarget(_[4][_[6]], true)
						else
							M[4][M[6]] = DetectItemUpgrade(F)
						end
					else
						local D, P = pairs, T[83](game.Workspace.NPCs:GetDescendants())
						for s, s in D(T:cD(P)) do
							if s:IsA("Model") then
								if s.Name == "Blacksmith" then
									if s:FindFirstChild("Head") then
										_[4][_[6]] = s.Head.CFrame * CFrame.new(0, -2, 2)
									end
								end
							end
						end
						P, D = pairs, T[83](game:GetService("ReplicatedStorage").NPCs:GetDescendants())
						for s, s in P(T:cD(D)) do
							if s:IsA("Model") then
								if s.Name == "Blacksmith" then
									if s:FindFirstChild("Head") then
										_[4][_[6]] = _[4][_[6]] or s.Head.CFrame * CFrame.new(0, -2, 2)
									end
								end
							end
						end
					end
					return
				end
				r = if M[4][M[6]] then DetectMaterialsUpgrade() else nil
				if M[4][M[6]] then
					if not r then
						if getgenv().StatusUpgradeWP then
							StatusUpgradeWP.SetText(
								getgenv().__BF_UiVietnamese
										and "\196\144\225\186\191n ch\225\187\151 n\195\162ng c\225\186\165p v\197\169 kh\195\173"
									or "Go Upgrade Weapon"
							)
						end
						toTarget(_[4][_[6]], true)
						if B:DistanceFromCharacter(_[4][_[6]].Position) < 10 then
							local T = UpgradeInvoke(
								"Check",
								game:GetService("Players").LocalPlayer.Backpack:FindFirstChild(NameWeapon(F))
									or game:GetService("Players").LocalPlayer.Character:FindFirstChild(NameWeapon(F))
							)
							if T and T.Result and T.Result.Could and T.Result.Physical then
								if getgenv().StatusUpgradeWP then
									StatusUpgradeWP.SetText(
										(
											getgenv().__BF_UiVietnamese
												and "\196\144ang n\195\162ng c\225\186\165p "
											or "Upgrading "
										) .. tostring(T.Result.Name)
									)
								end
								UpgradeInvoke("Upgrade", T.Result.Physical)
								M[4][M[6]] = nil
								wait(1)
							else
								M[4][M[6]] = nil
								if getgenv().StatusUpgradeWP then
									StatusUpgradeWP.SetText(
										(
											getgenv().__BF_UiVietnamese
												and "Ch\198\176a th\225\187\131 n\195\162ng c\225\186\165p: "
											or "Cannot upgrade yet: "
										)
											.. tostring(
												T and T.Result and T.Result.ErrorMessage or "missing ingredients"
											)
									)
								end
								wait(3)
							end
						end
					end
				end
				if r then
					F = NameMaterials[r]
					if not F then
						local T, M = t[4][t[6]].CreateNoti, { Title = "Banana Cat Hub" }
						M.Desc, M.ShowTime = "Not Support Material" .. r .. "Sorry", 5
						T(M)
						wait(5)
						return
					end
					if not NameWorldMaterials[r][game.PlaceId] then
						local T = NameWorldMaterials[r][getgenv().CheckPlaceId2]
							or NameWorldMaterials[r][getgenv().CheckPlaceId3]
							or NameWorldMaterials[r][getgenv().CheckPlaceId]
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(T)
						return
					end
					if getgenv().StatusUpgradeWP then
						StatusUpgradeWP.SetText(
							(getgenv().__BF_UiVietnamese and "Farm nguy\195\170n li\225\187\135u " or "Farm Material ")
								.. r
						)
					end
					local T = DetectMob(F)
					if T then
						while true do
							task.wait()
							sizepart(T)
							BringMob(T)
							UsedualFlock()
							ClickM1(T)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(T.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							end
							local M = IsMobAlive(T)
							local T, _ = not M
							if M then
								local M = Settings["Auto Upgrade Sword Inventory"]
								_ = if M then not M else not Settings["Auto Upgrade Gun Inventory"]
							else
								_ = T
							end
							if _ then
								break
							end
						end
					elseif typeof(F) == "table" then
						if #Q[4][Q[6]] >= #F then
							Q[4][Q[6]] = {}
							return
						end
						local T = DetectPartSpawnMob(DetectNameTablePart(F))
						if T then
							table.insert(Q[4][Q[6]], DetectNameTablePart(F))
							while true do
								wait()
								toTarget(T.CFrame * CFrame.new(0, 60, 0))
								local M, _ = (T.Position - B.Character.HumanoidRootPart.Position).Magnitude <= 100
									or DetectMob(F)
								if M then
									_ = M
								else
									local T = Settings["Auto Upgrade Sword Inventory"]
									_ = if T then not T else not Settings["Auto Upgrade Gun Inventory"]
								end
								if _ then
									break
								end
							end
							wait(1)
						end
					else
						local T = DetectPartSpawnMob(F, true)
						if T then
							Instance.new("IntValue", T).Name = "Ignored"
							while true do
								wait()
								toTarget(T.CFrame * CFrame.new(0, 60, 0))
								local M, _ = (T.Position - B.Character.HumanoidRootPart.Position).Magnitude <= 100
									or DetectMob(F)
								if M then
									_ = M
								else
									local T = Settings["Auto Upgrade Sword Inventory"]
									_ = if T then not T else not Settings["Auto Upgrade Gun Inventory"]
								end
								if _ then
									break
								end
							end
							wait(1)
						else
							DeleteIgnoredMobSpawn()
						end
					end
				end
			end
		end
	end,
	[10519] = function(T, T, T, T, T)
		return function(T, T, T, F, F)
			local F = T[1]
			return function()
				local T, M, _ = next, game:GetService("CollectionService"):GetTagged("BerryBush")
				local B, t = 1 / 0
				for Q, r in T, M, _ do
					if r.Parent:FindFirstChild("IgnoredBerry") then
					else
						Q = F:DistanceFromCharacter(r.Parent:GetAttribute("CFrame").Position)
						if B > Q then
							B, t = Q, r
						else
						end
					end
				end
				return t
			end
		end
	end,
	[117] = function(T, T, T, T, T)
		return function(T)
			local F = T[1]
			return function(T)
				local M, _, B = next, game.Workspace.Characters:GetChildren()
				for t, t in M, _, B do
					if t.Name ~= F.Name then
						if t:FindFirstChild("HumanoidRootPart") then
							if (t.HumanoidRootPart.Position - T.Position).Magnitude <= 300 then
								return false
							end
						end
					end
				end
				return true
			end
		end
	end,
	_D = function(T, F, M, _)
		local B, t, Q, r, D, P, s, A, E, v, j, m = T:m()
		local q, n, H, a, L, b, U, e, G, o, C, X, Y, Z = t, Q, F, M, _, r, D, P, s, A, E, v, j, m
		while B do
			if q <= 15 then
				if q <= 7 then
					if q <= 3 then
						q, n, H, a, L, e, o = T:AJ(L, H, a, q, n, o, C, e, G)
					else
						M, D, j, _ = T:BJ(C, e, U, q, Y, n, b, L, G)
						if M == 1 then
							q, n, G = D, j, _
						elseif M == 2 then
							return H, a
						end
					end
				elseif q <= 11 then
					q, a, L, e, X = T:JJ(L, q, o, C, U, X, a, G, b, n, e)
				else
					q, L, U, e = T:NJ(o, G, L, U, q, e)
				end
			elseif q <= 23 then
				if q <= 19 then
					if q <= 17 then
						q, L, e, G = T:eJ(G, U, e, L, b, X, q, o, C)
					else
						q, L, e, G = T:VJ(q, e, G, L, b, U)
					end
				else
					q, b, U, e, G, Z = T:OJ(a, n, e, U, Z, H, L, q, G, b, C)
				end
			elseif q <= 27 then
				q, n, a, L, G, o, C, X, Y = T:tJ(X, e, Y, n, q, o, L, G, a, C)
			else
				q, n, a, L, e, o = T:EJ(L, a, C, o, b, G, Z, U, n, q, e, X)
			end
		end
	end,
	[15692] = function(T, T, T, T)
		return function()
			return function()
				local T, F, M, _, B =
					{}, {}, next, SafeLoad("Quests", {}, function()
						return require(game:GetService("ReplicatedStorage").Quests)
					end)
				for t, t in M, _, B do
					for M, M in next, t, nil do
						for _, B in next, M.Task, nil do
							if B > 1 then
								table.insert(F, _)
							end
						end
					end
				end
				if game:GetService("Workspace")._WorldOrigin.EnemySpawns:FindFirstChildWhichIsA("Part") then
					for M, M in pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
						if not (string.find(M.Name, "Boss")) then
							if T[M.Name] == nil then
								T[M.Name] = false
							end
						end
					end
					if
						string.find(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()[1].Name, "Lv.")
					then
						for M, M in pairs(getnilinstances()) do
							if table.find(F, tostring(M.Name:gsub(" %pLv. %d+%p", ""))) then
								if T[M.Name] == nil then
									T[M.Name] = false
								end
							end
						end
					else
						for M, M in pairs(getnilinstances()) do
							if table.find(F, M.Name) then
								if T[M.Name] == nil then
									T[M.Name] = false
								end
							end
						end
					end
				end
				return T
			end
		end
	end,
	f = function(T, F, M, _, B, t, Q, r, D, P, s, A, E)
		if E then
			if A <= 137 then
				local E, v = D - 128, (t - 128) * 16384
				local j = 128 * _ + (v + E)
				return 158, Q, F + 3, B, j, t
			else
				local E = T[64](s, F + 2)
				return 128 > E and 111 or 21, E, F, B, D, t
			end
		elseif A <= 139 then
			local E = t - 128
			local v = 128 * _ + E
			return 32, Q, F + 2, B, D, v
		elseif A <= 140 then
			local A = T[64](s, 3 + F)
			local T, s, E, v = (B - 128) * 2097152, 128 * (P - 128), M - 128, 16384 * (A % 128)
			local M = 2097152 * (A - A % 128) + s + T + v + E
			return 90, Q, F + 4, M, D, t
		else
			local T = t - 128
			local M = (_ - 128) * 16384 + (128 * r + T)
			return 32, Q, 3 + F, B, D, M
		end
	end,
	uJ = function(T, F, M, _, B, t, Q)
		if F <= 116 then
			if F <= 115 then
				local r = M - 128
				local D = t * 128 + r
				return 209, B, 2 + Q, D
			else
				local r = T.E
				if M <= 0 then
					return 30, B, Q, r
				else
					return 131, B, Q, M
				end
			end
		elseif F <= 117 then
			local T = M - 128
			local F = t * 128 + T
			return 17, B, Q + 2, F
		else
			local T, F = M - 1, 1 + 0
			local t = _ - F
			return 210, { B, nil, F, T + 0, t }, Q, M
		end
	end,
	[47] = tostring,
	v = function(T, F, M, _, B, t, Q, r, D, P)
		if t <= 47 then
			local s = T[64](D, P + 3)
			local A, E, v, j = 2097152 * (F - 128), (M - 128) * 128, B - 128, 16384 * (s % 128)
			local m = (s - s % 128) * 2097152 + (E + A) + (j + v)
			return 158, P + 4, Q, m, M
		elseif t <= 48 then
			local t = T[64](D, r + 2)
			return 128 <= t and 115 or 106, P, t, F, M
		else
			local t = T[64](D, P + 3)
			local T, r, D, s, A = (M - 128) * 2097152, 128 * (B - 128), _ - 128, t % 128 * 16384, t % 128
			local M = (t - A) * 2097152
			t = s + (T + (D + r) + M)
			return 32, P + 4, Q, F, t
		end
	end,
	e = function(T, ...)
		return (...)[...]
	end,
	[26] = function(T, T, T)
		return function(T)
			return function(T)
				local F = {}
				for M, M in pairs(game:GetService("Workspace"):WaitForChild("Enemies"):GetChildren()) do
					table.insert(F, M)
				end
				if T then
					for T, T in pairs(game:GetService("Workspace"):WaitForChild("Characters"):GetChildren()) do
						table.insert(F, T)
					end
				end
				return F
			end
		end
	end,
	[90] = rawset,
	N = function(T, ...)
		(...)[...] = nil
	end,
	[8320] = function(T, T, T, T, T, T)
		return function(T, T)
			local F = T[1]
			local M = T[2]
			return function()
				if F.Data.Level.Value >= 200 then
					if doorsaber() then
						local T = CheckNameBoss("Saber Expert")
						if T then
							while true do
								task.wait()
								sizepart(T)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(T.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								UsedualFlock()
								ClickM1(T)
								local _ = IsMobAlive(T)
								if if _ then not Settings["Auto Saber"] else not _ then
									break
								end
							end
						else
							local T = game.ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
							local _, B =
								T and (T:FindFirstChild("Saber Expert")),
								F.Character and F.Character:FindFirstChild("HumanoidRootPart")
							if _ and B and (B.Position - _.Position).Magnitude > 12 then
								toTarget(_.CFrame)
							elseif _ then
								if B then
									if not (CheckItemInventory("Saber")) then
										WarnOnce("SaberExpertRespawn", "plz wait boss respawn or hop server")
									end
								end
							end
						end
					elseif game:GetService("Workspace").Map.Jungle.QuestPlates.Door.CanCollide then
						toTarget(doortourch().Button.CFrame)
					elseif doorcup() then
						if
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") ~= 0
							and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
								~= 1
						then
							local T = F.Character:FindFirstChild("Cup")
							if if T then not T else not F.Backpack:FindFirstChild("Cup") then
								local T = workspace.Map.Desert:FindFirstChild("Cup")
								local _ = F.Character and F.Character:FindFirstChild("HumanoidRootPart")
								if T and _ then
									if typeof(firetouchinterest) == "function" then
										pcall(function()
											firetouchinterest(T, _, 0)
											firetouchinterest(T, _, 1)
										end)
									end
								end
								return
							else
								equiptool("Cup")
								local T = F.Backpack:FindFirstChild("Cup")
										and F.Backpack.Cup.Handle:FindFirstChild("TouchInterest")
									or F.Character:FindFirstChild("Cup")
										and F.Character.Cup.Handle:FindFirstChild("TouchInterest")
								if T then
									local T = workspace.Map.Ice.ParticleDrop:FindFirstChild("Water")
									local _, B =
										F.Character and F.Character:FindFirstChild("HumanoidRootPart"),
										F.Character and F.Character:FindFirstChild("Cup")
									if T then
										toTarget(CFrame.new(T.Position - Vector3.new(0, 8, 0)))
										if _ then
											if B then
												if B:FindFirstChild("Handle") then
													if
														(_.Position - (T.Position - Vector3.new(0, 8, 0))).Magnitude
														<= 12
													then
														if os.clock() - (M.LastSaberWaterTouch or 0) >= 1 then
															if typeof(firetouchinterest) == "function" then
																M.LastSaberWaterTouch = os.clock()
																pcall(function()
																	firetouchinterest(B.Handle, T, 0)
																	firetouchinterest(B.Handle, T, 1)
																end)
															end
														end
													end
												end
											end
										end
									end
								else
									local T = F.Backpack:FindFirstChild("Cup")
											and not F.Backpack.Cup.Handle:FindFirstChild("TouchInterest")
										or F.Character:FindFirstChild("Cup")
											and not F.Character.Cup.Handle:FindFirstChild("TouchInterest")
									if T then
										if
											(F.Character.HumanoidRootPart.Position - Vector3.new(
												1457.8768310547,
												88.377502441406,
												-1390.6892089844
											)).Magnitude > 8
										then
											toTarget(CFrame.new(1457.8768310547, 88.377502441406, -1390.6892089844))
										else
											game:GetService("ReplicatedStorage").Remotes.CommF_
												:InvokeServer("ProQuestProgress", "SickMan")
										end
									end
								end
							end
						elseif
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 0
						then
							local T = CheckNameBoss("Mob Leader")
							if T then
								while true do
									task.wait()
									sizepart(T)
									if Settings["Select Weapon"] == "Blox Fruit" then
										toTarget(
											CFrame.new(T.HumanoidRootPart.Position)
												* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
										)
									else
										toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									end
									UsedualFlock()
									ClickM1(T)
									local _ = IsMobAlive(T)
									if if _ then not Settings["Auto Saber"] else not _ then
										break
									end
								end
							end
						elseif
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 1
						then
							local T = F.Character:FindFirstChild("Relic")
							if if T then not T else not F.Backpack:FindFirstChild("Relic") then
								if
									(F.Character.HumanoidRootPart.Position - CFrame.new(
										-1404.07996,
										29.8520069,
										5.26677656,
										0.888123989,
										-4.0340602E-9,
										0.459603906,
										7.5884703E-9,
										1,
										-5.8864642E-9,
										-0.459603906,
										8.71560069E-9,
										0.888123989
									).Position).Magnitude > 8
								then
									toTarget(
										CFrame.new(
											-1404.07996,
											29.8520069,
											5.26677656,
											0.888123989,
											-4.0340602E-9,
											0.459603906,
											7.5884703E-9,
											1,
											-5.8864642E-9,
											-0.459603906,
											8.71560069E-9,
											0.888123989
										)
									)
								else
									game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
								end
							else
								local T = F.Character and F.Character:FindFirstChild("Relic")
								local _ = workspace.Map.Jungle.Final:FindFirstChild("Part")
								if not T then
									equiptool("Relic")
								elseif T:FindFirstChild("Handle") then
									if _ then
										if typeof(firetouchinterest) ~= "function" then
											toTarget(_.CFrame)
										elseif os.clock() - (M.LastSaberRelicTouch or 0) >= 1 then
											M.LastSaberRelicTouch = os.clock()
											pcall(function()
												firetouchinterest(T.Handle, _, 0)
												firetouchinterest(T.Handle, _, 1)
											end)
										end
									end
								end
							end
						end
					else
						local T = F.Character:FindFirstChild("Torch")
						if if T then not T else not F.Backpack:FindFirstChild("Torch") then
							toTarget(game:GetService("Workspace").Map.Jungle.Torch.CFrame)
						else
							equiptool("Torch")
							local T = F.Character
								and F.Character:FindFirstChild("Torch")
								and F.Character.Torch:FindFirstChild("Handle")
							local F = workspace.Map.Desert.Burn:FindFirstChild("Fire")
							if T and F then
								if typeof(firetouchinterest) == "function" then
									pcall(function()
										firetouchinterest(T, F, 0)
										firetouchinterest(T, F, 1)
									end)
								end
							end
							return
						end
					end
				end
			end
		end
	end,
	[74] = function(T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			return function(T)
				local M = F.Character and F.Character:FindFirstChild("HumanoidRootPart")
				if not M then
					return
				end
				local F, _, B, t = {}, next, NPCManager.getNPCsByName(T)
				for Q, Q in _, B, t do
					F[#F + 1] = Q._modelState and Q._modelState._instance
				end
				local _, B, Q, r =
					next,
					{ workspace.NPCs:GetChildren(), game:GetService("ReplicatedStorage").NPCs:GetChildren(), F },
					1 / 0
				for F, F in _, B, nil do
					for _, _ in next, F, nil do
						if _:GetAttribute("NPCLoaded") then
							if _:GetAttribute("NPCReady") then
								if _.Name == T then
									if _:FindFirstChild("HumanoidRootPart") then
										t = (M.Position - _.HumanoidRootPart.Position).Magnitude
										if t < Q then
											Q, r = t, _
										else
										end
									else
									end
								else
								end
							else
							end
						else
						end
					end
				end
				if not r then
					return NPCManager.getNPCsByName(T)[1]._modelState._instance
				end
				return r, Q
			end
		end
	end,
	T = function(T, F, M, _, B, t, Q, r, D)
		if t <= 92 then
			if t <= 91 then
				local P = T[64](_, Q)
				return P >= 128 and 22 or 97, D, P, F, B, r
			else
				local Q = T[64](_, M)
				return 128 <= Q and 155 or 5, D, M, F, B, Q
			end
		elseif t <= 93 then
			local Q = T[64](_, M)
			return Q >= 128 and 77 or 81, D, M, F, Q, r
		elseif t <= 94 then
			local t, Q = D - 128, 16384 * (F - 128)
			return 96, 128 * B + (t + Q), M + 3, F, B, r
		else
			local F = T[64](_, 2)
			return 128 > F and 131 or 14, D, M, F, B, r
		end
	end,
	ZJ = function(T, F, M, _, B, t, Q, r)
		if M <= 79 then
			local D = _ - 128
			local P = 128 * Q + D
			return 208, t, F + 2, P, B, r
		elseif M <= 80 then
			return 198, t, F, _, T:_D(F, B, 254), r
		else
			local M, r = T[109](Q), 1 + 0
			return 184, { nil, 1 - r, r, Q + 0, t }, F, _, B, M
		end
	end,
	[52] = function(T, T, T, T, T)
		return function()
			return function(T)
				local F, M
				for _, B in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
					if B:IsA("BasePart") then
						if B:GetAttribute("IgnoreInTracking") then
						else
							_ = (B.Position - T).Magnitude
							if F then
								if _ < F then
									F, M = _, B
								else
								end
							else
								F, M = _, B
							end
						end
					else
					end
				end
				return M
			end
		end
	end,
	[16364] = function(T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			return function()
				FLYING = false
				if game.Players.LocalPlayer.PlayerGui:FindFirstChild("ScreenGuiFly") then
					game.Players.LocalPlayer.PlayerGui.ScreenGuiFly:Destroy()
				end
				if flyKeyDown or flyKeyUp then
					flyKeyDown:Disconnect()
					flyKeyUp:Disconnect()
				end
				if F.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
					F.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
				end
				pcall(function()
					workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
				end)
			end
		end
	end,
	bD = function(T, F, M, _, B, t)
		if F <= 18 then
			local F, Q, r = t[3], t[1], t[2]
			local D, P = F + Q, Q <= 0
			Q, F = D >= r, D <= r
			r = P and Q or not P and F
			t[3] = D
			if r then
				return 14, D, M
			else
				return 10, _, M
			end
		else
			local F = T[64](B, 1 + _)
			return 128 > F and 7 or 6, _, F
		end
	end,
	gJ = function(T, F, M, _, B, t, Q, r, D, P, s, A, E)
		if P <= 43 then
			if P <= 42 then
				local v, j, m = T[77](E, r % Q + 1, r % Q + 2), r + 1, 1 + 0
				local q = j - m
				return 15, { nil, D + 0, s, m, q }, E, Q, t, D, v
			else
				local v, j = Q - 128, 16384 * (A - 128)
				local m = F * 128 + (j + v)
				return 209, s, E + 3, m, t, D, r
			end
		elseif P <= 44 then
			local P = T[64](r, 3 + Q)
			local v, j, m, q = 2097152 * (D - 128), (A - 128) * 128, F - 128, 16384 * (P % 128)
			local F, A = 2097152 * (P - P % 128) + q + (j + (m + v)), Q + 4
			return 108, s, E, Q, t, F, r
		else
			local F, P = T[42], T[72](r, E + _)
			F(B, _, (T[8](M, T.YD[t], P)))
			return 202, s, E, Q, T.iD[t], D, r
		end
	end,
	WJ = function(T, T, F, M, _, B, t)
		if t <= 32 then
			local Q, r = M - 128, 16384 * (F - 128)
			local D, P = _ * 128 + r + Q, 3 + T
			return 95, D, B
		elseif t <= 33 then
			return 156, M, B + 1
		else
			return F == 200 and 147 or 23, M, B
		end
	end,
	[14276] = function(T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			return function()
				if SeaFighting() then
					return
				end
				local T, M = game.Lighting.ClockTime, checkboat()
				if Settings["Hop Server Kitsune Island"] then
					local _ = CheckMoon()
					if not (_ == "Full Moon" and math.floor(18 - T) <= 5 and math.floor(18 - T) >= 0) then
						if not (_ == "Next Night") then
							if _ == "Full Moon" then
								if T <= 5 then
									if not (math.floor(5 - T) >= 11) then
										HopServer()
										return
									end
								else
									HopServer()
									return
								end
							else
								HopServer()
								return
							end
						end
					end
				end
				if not M then
					local _ = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
					_ = if game.PlaceId == getgenv().CheckPlaceId
						then CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
						else _
					if (_.Position - F.Character.HumanoidRootPart.Position).Magnitude > 8 then
						toTarget(_)
					else
						local _ = Settings["Select Boat"]
						if not _ then
							WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
							return
						end
						_ = if _ == "Brigade" then "Pirate" .. _ else if _ == "GrandBrigade" then "Pirate" .. _ else _
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", _)
						task.wait(3)
					end
					return
				end
				NoclipBoat(M)
				local _ = M.WorldPivot.Y
				local B = CFrame.new(-32975.9921875, _, 25963.7109375) * CFrame.new(0, 0, 1000)
				if CheckMoon() == "Full Moon" and math.floor(18 - T) <= 0 then
					if (M.VehicleSeat.Position - B.Position).Magnitude > 200 then
						if F.Character.Humanoid.Sit then
							manageTween(M.VehicleSeat, B, 150, "TweenBoat")
						else
							toTarget(M.VehicleSeat.CFrame)
						end
					elseif not F.Character.Humanoid.Sit then
						toTarget(M.VehicleSeat.CFrame)
					end
				elseif (M.VehicleSeat.Position - B.Position).Magnitude > 200 then
					if F.Character.Humanoid.Sit then
						manageTween(M.VehicleSeat, B, 150, "TweenBoat")
					else
						toTarget(M.VehicleSeat.CFrame)
					end
				else
					toTarget(B * CFrame.new(0, 2000, 0))
				end
			end
		end
	end,
	[2482] = function(T, T, T, T, T)
		return function(T, T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				if CheckItemInventory("Dark Dagger") then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "u haved Yoru Mini", ShowTime = 5 })
					return
				end
				local T = CheckNameBoss("rip_indra True Form")
				if T then
					while true do
						task.wait()
						sizepart(T)
						if Settings["Select Weapon"] == "Blox Fruit" then
							toTarget(
								CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0)
							)
						else
							toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
						end
						UsedualFlock()
						ClickM1(T)
						local F = IsMobAlive(T)
						if if F then not Settings["Auto Yoru Mini"] else not F then
							break
						end
					end
				elseif DetectItemPlr("God's Chalice") then
					M[4][M[6]] = Settings["Value Collect Chest to Hop"] or 20
					SummonPending()
					local T = IsMisisngLegHaki()
					if if T then not T else DetectButtons() then
						TouchPadHaki()
					elseif not (DetectButtons()) then
						equiptool("God's Chalice")
						toTarget(game:GetService("Workspace").Map["Boat Castle"].Summoner.Detection.CFrame)
					end
				else
					elitehunter = DetectEliteHunter()
					if elitehunter then
						local T = elitehunter
						if T then
							if string.find(GetQuestText(), T.Name, 1, true) then
								while true do
									task.wait()
									sizepart(T)
									if Settings["Select Weapon"] == "Blox Fruit" then
										toTarget(
											CFrame.new(T.HumanoidRootPart.Position)
												* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
										)
									else
										toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									end
									UsedualFlock()
									ClickM1(T)
									local F = IsMobAlive(T)
									if if F then not Settings["Auto Yoru Mini"] else not F then
										break
									end
								end
							else
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
							end
						end
					else
						local T = Settings["Value Collect Chest to Hop"] or 20
						if not (SummonPending()) then
							if M[4][M[6]] then
								if M[4][M[6]] >= T then
									if Settings["Auto Yoru Mini (Hop Server)"] then
										HopServer(nil, SummonPending)
										return
									end
								end
							end
						end
						T = GetNearestChest()
						if T then
							M[4][M[6]] += 1
							local F
							repeat
								task.wait()
								if
									(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - T.Position).Magnitude
									<= 5
								then
									if F then
										if tick() - F >= 5 then
											Instance.new("IntValue", T).Name = "Ignored"
											wait(0.5)
										end
									else
										F = tick()
									end
									local F, M = game, game
									F:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, M)
									wait()
									M, F = game, game
									M:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, F)
									TweenManager.CancelCurrent()
								else
								end
								toTarget(T.CFrame, true)
							until (if T then not T.Parent else not T)
								or not Settings["Auto Yoru Mini"]
								or T:GetAttribute("IsDisabled")
								or T:FindFirstChild("Ignored")
								or not T:FindFirstChild("TouchInterest")
						else
							local T = PathFindChest()
							if T then
								toTarget(T.Part.CFrame)
								if
									(T.Part.Position - _.Character.HumanoidRootPart.Position).Magnitude <= 100
									or GetNearestChest()
								then
									Instance.new("IntValue", T).Name = "Ignored"
								end
							else
								print("delete")
								for T, T in
									pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren())
								do
									if T:FindFirstChild("Ignored") then
										T:FindFirstChild("Ignored"):Destroy()
									end
								end
							end
						end
					end
				end
			end
		end
	end,
	zJ = function(T, T, F, M, _, B, t)
		if T <= 19 then
			local Q = M - 128 + B * 128
			return 177, _, F, t + 2, Q
		elseif T <= 20 then
			local T = F - 128
			local B = 128 * t + T
			return 182, 2 + _, B, t, M
		else
			return 3, 1 + _, F, t, M
		end
	end,
	KD = function(T, F, M, _, B, t, Q)
		if _ <= 204 then
			local _ = T[64](B, 2 + Q)
			return 128 > _ and 54 or 189, t, _
		else
			local _, Q, Q = 1 + M, 0, (121 * ((t + 125) % 256) + 103) % 256
			T[22](T.pD, 0, (T[8](Q, T[64](B, 0 + _), 125)))
			return 198, T[64](T.pD, F) ~= 185, F
		end
	end,
	ED = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v)
		if r <= 169 then
			if r <= 168 then
				local j, m, q = M[4], M[3], M[2]
				local n, H = j + m, m <= 0
				j, m = n >= q, n <= q
				q = H and j or not H and m
				M[4] = n
				if q then
					return 103, Q, n, t, A, D, E, s, P, _, v
				else
					return 86, Q, B, t, A, D, E, s, P, _, v
				end
			else
				return 15, Q, B, t + 1, A, D, E, s, P, _, v
			end
		elseif r <= 170 then
			local M, r, j = 1 + B, 121, 103
			local m, q = 0, (j + r * ((t + 204) % 256)) % 256
			return 142, M, 204, r, j, m, q, T[22], T.pD, T[64](F, M + m), T[8]
		else
			return 209, 1 + Q, B, t, A, D, E, s, P, _, v
		end
	end,
	E = {},
	[2557] = function(T, T, T, T)
		return function(T, T, T, F)
			local F = T[1]
			return function()
				local T = StatusCheckLeviathan()
				if T == "I DONT KNOW" then
					getgenv().WebhookIDK = true
					local T = DetectSeaEvents(true)
					local M = not T
					if M then
						getgenv().PathSeaBeast = false
						getgenv().PathTerrorshark = false
						getgenv().PathSpinBoat = false
					else
						getgenv().DesIdk = true
						if getgenv().TweenBoat then
							getgenv().TweenBoat:Pause()
							getgenv().TweenBoat:Cancel()
						end
						if T.Name == "Terrorshark" then
							getgenv().PathTerrorshark = T
						end
						getgenv().PathSpinBoat = T
						repeat
							task.wait()
							local _, B = T:FindFirstChild("HumanoidRootPart"), T:FindFirstChildWhichIsA("Humanoid")
							local t
							if Settings["Use Click M1 Fruit For Sea Event"] then
								if Settings["Use Dragonstorm For Sea Event"] then
								else
									if NameWeapon("Blox Fruit") == "Kitsune-Kitsune" then
										if _ then
											if B then
												if B.Health > 0 then
													local Q = _.CFrame.LookVector * Vector3.new(1, 0, 1)
													t =
														CFrame.new(
															_.Position
																+ Vector3.new(0, 17.39, 0)
																+ (
																		Q.Magnitude > 0.01 and Q.Unit
																		or Vector3.new(0, 0, -1)
																	)
																	* 4.66
														)
												else
												end
											else
											end
										else
										end
									else
									end
								end
							else
							end
							local Q = t
							local r = T:FindFirstChild("Engine")
								and T:FindFirstChild("Health")
								and not Settings["Use Dragonstorm For Sea Event"]
								and not Settings["Use Click M1 Skull Guitar For Sea Event"]
							spawn(function()
								TeleportSeaEvents(T, Q, r)
							end)
							if T:FindFirstChildWhichIsA("Humanoid") then
								if Settings["Use Dragonstorm For Sea Event"] then
									if Settings["Auto Change Dragonstorm With Skull Guitar"] then
										B = NameWeapon("Gun")
										if if B then NameWeapon("Gun") ~= "Dragonstorm" else not B then
											game:GetService("ReplicatedStorage").Remotes.CommF_
												:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
										end
									end
									equiptool(NameWeapon("Gun"))
									SpamGunDragonStorm(T.HumanoidRootPart)
									if F:DistanceFromCharacter(T.HumanoidRootPart.Position) < 400 then
										UseSkillGun()
									end
								elseif Settings["Use Click M1 Fruit For Sea Event"] then
									equiptool(NameWeapon("Blox Fruit"))
									_ = NameWeapon("Blox Fruit")
									if F.Character:FindFirstChild(_) then
										if F.Character[_]:FindFirstChild("LeftClickRemote") then
											getgenv().UseFruitM1(T, nil, t)
										end
									end
								else
									UsedualFlock()
									ClickM1(T, true)
								end
							else
								local _ = T:FindFirstChild("HumanoidRootPart") or T:FindFirstChild("Engine")
								if T.Name == "SeaBeast1" then
									getgenv().PathSeaBeast = T
									getgenv().AimPos = CFrame.new(_.Position.X, 40, _.Position.Z)
								else
									getgenv().AimPos = r
											and CFrame.new(_.Position.X, math.max(_.Position.Y + 10, 8), _.Position.Z)
										or CFrame.new(
											F.Character.HumanoidRootPart.Position.X,
											-58,
											F.Character.HumanoidRootPart.Position.Z
										)
								end
								if Settings["Use Dragonstorm For Sea Event"] and T.Name ~= "SeaBeast1" then
									if Settings["Auto Change Dragonstorm With Skull Guitar"] then
										local B = NameWeapon("Gun")
										if if B then NameWeapon("Gun") ~= "Dragonstorm" else not B then
											game:GetService("ReplicatedStorage").Remotes.CommF_
												:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
										end
									end
									equiptool(NameWeapon("Gun"))
									SpamGunDragonStorm(_)
									if F:DistanceFromCharacter(_.Position) < 400 then
										UseSkillGun()
									end
								elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
									if Settings["Auto Change Dragonstorm With Skull Guitar"] then
										local B = NameWeapon("Gun")
										if if B then NameWeapon("Gun") ~= "Skull Guitar" else not B then
											game:GetService("ReplicatedStorage").Remotes.CommF_
												:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Skull Guitar" }))
										end
									end
									equiptool(NameWeapon("Gun"))
									SpamGunSkullGuitar(_)
									if F:DistanceFromCharacter(_.Position) < 400 then
										UseSkillGun()
									end
								elseif
									Settings["Use Click M1 Fruit For Sea Event"]
									and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune"
									and T.Name == "SeaBeast1"
								then
									equiptool(NameWeapon("Blox Fruit"))
									local B = NameWeapon("Blox Fruit")
									if F.Character:FindFirstChild(B) then
										if F.Character[B]:FindFirstChild("LeftClickRemote") then
											getgenv().UseFruitM1(T)
										end
									end
								elseif
									Settings["Use Click M1 Fruit For Sea Event"]
									and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune"
								then
									if F:DistanceFromCharacter(_.Position) < 400 then
										AutoAllSkill()
									end
								elseif F:DistanceFromCharacter(_.Position) < 400 then
									AutoUseSkillSeabeast()
								end
							end
						until M
							or not T.Parent
							or not Settings["Auto Destroy IDK"]
							or SeaTargetGone(T)
							or T:FindFirstChildWhichIsA("Humanoid") and T.Humanoid.Health <= 0
						getgenv().DesIdk = false
					end
				elseif getgenv().WebhookIDK then
					if Settings["Webhook Destroy IDK"] then
						getgenv().WebhookDestroyIdk()
						getgenv().WebhookIDK = false
					end
				end
				getgenv().DesIdk = false
			end
		end
	end,
	[98] = bit32.countlz,
	RJ = function(T)
		return true, 141, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
	end,
	g = function(T, F, M, _, B, t, Q, r)
		if F <= 52 then
			local D = T[64](Q, M + 2)
			return 128 > D and 103 or 120, M, r, D
		elseif F <= 53 then
			local F = T[64](Q, 3 + M)
			local T, Q, D, P = (r - 128) * 2097152, 128 * (_ - 128), B - 128, F % 128 * 16384
			local _ = D + (2097152 * (F - F % 128) + (Q + P)) + T
			return 74, 4 + M, _, t
		else
			return 119, M + 1, r, t
		end
	end,
	[5993] = function(T, T, T, T, T)
		return function(T)
			return function(T)
				for F, F in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
					if F:IsA("Tool") then
						if T and F.Name == T then
							return F.Level.Value
						elseif T then
						elseif F.ToolTip == "Melee" then
							return F.Level.Value
						end
					end
				end
				for F, F in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
					if F:IsA("Tool") then
						if T and F.Name == T then
							return F.Level.Value
						elseif T then
						elseif F.ToolTip == "Melee" then
							return F.Level.Value
						end
					end
				end
			end
		end
	end,
	[45] = function(T, T, T, T)
		return function(T)
			local F = T[1]
			local M = T[2]
			return function(_, B, t, t, Q)
				if not _ or typeof(B) ~= "CFrame" then
					return
				end
				local r = F.Character
				local D = r and (r:FindFirstChildOfClass("Humanoid"))
				if not r or _.Parent ~= r then
					return
				elseif D then
					if D.Health <= 0 then
						return
					end
				else
					return
				end
				local P, s = Q ~= false, TweenManager.currentTween
				if s then
					if s.Alive then
						Q = M.ActiveConnection
						if type(Q) ~= "thread" or coroutine.status(Q) == "dead" then
							TweenManager.CancelTweenOnly()
							s = nil
						else
						end
					else
					end
				else
				end
				if s then
					if s.Alive then
						if s.Target then
							if s.AvoidObstacles == P then
								if tick() - M.LastTP < 1 then
									if B == M.LastCF then
										if TweenManager.currentPart == _ then
											return s
										elseif TweenManager.currentPart then
											if TweenManager.currentPart.Parent == r then
												return s
											end
										end
									end
								end
							end
						end
					end
				end
				if s then
					if s.Alive then
						if s.Target then
							if s.AvoidObstacles == P then
								if TweenManager.currentPart ~= _ then
									if TweenManager.currentPart then
										if TweenManager.currentPart.Parent == r then
											TweenManager.currentPart = _
										end
									end
								end
								if TweenManager.currentPart == _ then
									if s.AvoidObstacles then
										if
											(s.Target.Position - B.Position).Magnitude >= M.RouteConfig.ReplanDistance
										then
											s.RouteDirty = true
											s.RouteReplans = 0
											s.ReplanWindowStartedAt = tick()
										end
									end
									s.Target = B
									s.Speed = M.RouteConfig.TweenSpeed
									s.Epsilon = tonumber(t) or 2.5
									M.LastTP = tick()
									M.LastCF = B
									TweenManager.currentGoal = B
									return s
								end
							end
						end
					end
				end
				TweenManager.CancelTweenOnly()
				if M.ActiveConnection then
					if coroutine.status(M.ActiveConnection) == "suspended" then
						pcall(coroutine.close, M.ActiveConnection)
					end
				end
				D = M.RouteConfig.TweenSpeed
				t = tonumber(t) or 2.5
				M.LastTP = tick()
				M.LastCF = B
				local Q, s = false
				local A = {
					Target = B,
					Speed = D,
					Epsilon = t,
					AvoidObstacles = P,
					Route = nil,
					RouteIndex = 1,
					RouteInfo = nil,
					RouteDirty = true,
				}
				A.RoutePlannedTarget = B.Position
				A.NextRoutePlanAt = 0
				A.NextRouteProbeAt = 0
				A.LastMoveDirection = nil
				A.ProgressTarget = B.Position
				A.RouteReplans = 0
				A.ReplanWindowStartedAt = tick()
				A.Alive = true
				local function t()
					A.Alive = false
					if M.ActiveConnection == s then
						M.ActiveConnection = nil
					end
					if TweenManager.currentTween == A then
						TweenManager.currentTween = nil
						TweenManager.currentPart = nil
						TweenManager.currentGoal = nil
						TweenManager.TweenRunning = false
					end
					if getgenv().Tween == A then
						getgenv().Tween = nil
					end
				end
				A.Pause = function(D)
					Q = true
					if s then
						if coroutine.status(s) == "suspended" then
							pcall(coroutine.close, s)
						end
					end
				end
				A.Cancel = function(D)
					D:Pause()
					t()
				end
				A.Destroy = function(D)
					D:Cancel()
				end
				s = coroutine.create(function()
					local D, P, E, v = _.Position, A.Target
					if A.AvoidObstacles then
						E, v = M.BuildRoute(r, D, P.Position)
					else
						E, v = { P.Position }, { Avoiding = false }
					end
					local j = 1
					local m = E[j]
					local q = (m - D).Magnitude
					A.Route = E
					A.RouteIndex = j
					A.RouteInfo = v
					A.RoutePlannedTarget = P.Position
					A.RouteDirty = false
					A.NextRoutePlanAt = tick()
						+ (v.DirectBlocked and M.RouteConfig.FailedRouteBackoff or M.RouteConfig.ReplanCooldown)
					A.NextRouteProbeAt = tick() + M.RouteConfig.ReplanCooldown
					local n, H, a, L
					n, H, a, L = tick, nil, nil, 1 / 0
					local b = n()
					n = nil
					local U, e = true
					local G, o = 0, 0
					while true do
						local C = Q
						if C then
							break
						end
						C = F.Character
						local X = C and (C:FindFirstChildOfClass("Humanoid"))
						if C ~= r or _.Parent ~= C or not X then
							break
						elseif X.Health <= 0 then
							break
						elseif _.Anchored then
							break
						elseif v.Holding then
							if tick() - M.LastCall > 2 then
								break
							end
						end
						C, X = M.RunService.Heartbeat:Wait(), M.CharSpeedLimit()
						A.Speed = M.RouteConfig.TweenSpeed
						local Y = _.Position
						if A.Target ~= P then
							local Z = A.Target.Position
							local z, c =
								(Z - P.Position).Magnitude,
								A.AvoidObstacles
									and (Z - A.RoutePlannedTarget).Magnitude >= M.RouteConfig.ReplanDistance
							if c then
								if not A.RouteDirty then
									A.RouteReplans = 0
									A.ReplanWindowStartedAt = tick()
								end
							end
							if c then
								A.RouteDirty = true
							end
							P = A.Target
							if not v.Holding then
								E[#E] = Z
								if v.Avoiding then
									if #E >= 3 then
										E[#E - 1] = Vector3.new(Z.X, v.SafeY, Z.Z)
									end
								end
							end
							m = E[j]
							q = (m - D).Magnitude
							if z > 0.5 then
								H, a = nil, nil
							else
							end
							if (Z - A.ProgressTarget).Magnitude >= M.RouteConfig.ProgressRetargetDistance then
								L, b = 1 / 0, tick()
								A.ProgressTarget = Z
								n, U = nil, true
							else
							end
						else
						end
						local Z = j >= #E and A.Epsilon or 0.05
						if q <= Z and not A.RouteDirty then
							if j < #E then
								if (m - Y).Magnitude <= 6 then
									H = H or tick()
									if tick() - H >= M.RouteConfig.WaypointSettleTime then
										j += 1
										m = E[j]
										q = (m - Y).Magnitude
										A.RouteIndex = j
										A.RouteReplans = 0
										A.ReplanWindowStartedAt = tick()
										D, H, a, L, b, n, U, e, G, o = Y, nil, nil, 1 / 0, tick(), nil, true, nil, 0, 0
									else
									end
								else
									q, D, H = (m - Y).Magnitude, Y, nil
								end
							else
								if v.Holding then
									local z, c
									local d = (m - Y).Magnitude
									D, H, a = Y, z, c
								else
									local z, c
									if (P.Position - Y).Magnitude <= A.Epsilon then
										z, c = nil, a or tick()
										if tick() - c >= M.RouteConfig.FinalSettleTime then
											H, a = z, c
											break
										end
										H, a = z, c
									else
										z, c = nil, nil
										local d = (m - Y).Magnitude
										D, H, a = Y, z, c
									end
								end
							end
						else
							if q > Z then
								local z, c
								H, a = z, c
							else
								if A.RouteDirty then
									local z, c
									H, a = z, c
								else
								end
							end
						end
						if A.AvoidObstacles then
							if v.DirectBlocked then
								if tick() >= A.NextRoutePlanAt then
									A.RouteDirty = true
								end
							end
						end
						if A.AvoidObstacles then
							if tick() >= A.NextRouteProbeAt then
								if (m - Y).Magnitude > 8 then
									A.NextRouteProbeAt = tick() + M.RouteConfig.ReplanCooldown
									Z = j >= #E
									local z = Z and M.RouteConfig.EndpointAllowance or 0
									if M.FindRouteBlocker(r, Y, m, z, Z) then
										if not v.DirectBlocked then
											A.RouteDirty = true
										end
									end
								end
							end
						end
						if A.AvoidObstacles and A.RouteDirty and tick() >= A.NextRoutePlanAt then
							Z = tick()
							if Z - A.ReplanWindowStartedAt >= M.RouteConfig.ReplanWindow then
								A.RouteReplans = 0
								A.ReplanWindowStartedAt = Z
							end
							if A.RouteReplans >= M.RouteConfig.MaxReplansPerWindow then
								A.NextRoutePlanAt = A.ReplanWindowStartedAt + M.RouteConfig.ReplanWindow
							else
								if A.AvoidObstacles then
									E, v = M.BuildRoute(r, Y, P.Position)
								else
									E = { P.Position }
									v = { Avoiding = false }
								end
								j = 1
								m = E[j]
								q = (m - Y).Magnitude
								A.Route = E
								A.RouteIndex = j
								A.RouteInfo = v
								A.RoutePlannedTarget = P.Position
								A.ProgressTarget = P.Position
								A.RouteDirty = false
								A.NextRoutePlanAt = Z
									+ (
										v.DirectBlocked and M.RouteConfig.FailedRouteBackoff
										or M.RouteConfig.ReplanCooldown
									)
								A.NextRouteProbeAt = Z
									+ (
										v.DirectBlocked and M.RouteConfig.FailedRouteBackoff
										or M.RouteConfig.ReplanCooldown
									)
								A.RouteReplans = A.RouteReplans + 1
								D, H, a, L, b, n, U, e, G, o = Y, nil, nil, 1 / 0, Z, nil, true, nil, 0, 0
							end
						else
						end
						Z = (m - Y).Magnitude
						if e then
							local P = Y - e
							local z, c = P.Magnitude, A.LastMoveDirection and P:Dot(A.LastMoveDirection) or 0
							local d = A.LastMoveDirection and (P - A.LastMoveDirection * c).Magnitude or z
							P = z > 3 and z < M.RouteConfig.SnapDrift and (c < -2 or d > 2)
							if P then
								G += 1
								o += z
								if G >= 3 then
									if o >= 12 then
										if A.AvoidObstacles then
											local P, P, z = (m - Y).Magnitude
											X.cap = math.max(X.cap * 0.8, M.RouteConfig.SpeedFloor)
											X.nextRaise = tick() + 2
											d = j >= #E
											if
												M.FindRouteBlocker(
													r,
													Y,
													m,
													d and M.RouteConfig.EndpointAllowance or 0,
													d
												)
											then
												if not v.DirectBlocked then
													if tick() >= A.NextRoutePlanAt then
														A.RouteDirty = true
													end
												end
											end
											local r, E = 0, 0
											D, H, a, G, o = Y, P, z, r, E
										else
										end
									else
									end
								else
								end
							else
								G, o = 0, 0
							end
							if c < -M.RouteConfig.FastTweenRollbackDistance then
								M.BackoffFastTween(X)
							end
						else
						end
						if Z < L - 5 then
							L, b = Z, tick()
						else
							if tick() - b > 2.5 then
								if A.AvoidObstacles then
									q, H, a = (m - Y).Magnitude, nil, nil
									X.cap = math.max(X.cap * 0.75, M.RouteConfig.SpeedFloor)
									X.nextRaise = tick() + 3
									if tick() >= A.NextRoutePlanAt then
										A.RouteDirty = true
									end
									D, b = Y, tick()
								else
									U = false
								end
							else
							end
						end
						if U and e and n and Z > n + M.RouteConfig.SnapDrift then
							H, a = nil, nil
							X.cap = math.max(X.cap * 0.7, M.RouteConfig.SpeedFloor)
							X.nextRaise = tick() + 3
							if A.AvoidObstacles then
								if v.Avoiding then
									if j > 1 then
										if tick() >= A.NextRoutePlanAt then
											A.RouteDirty = true
										end
									end
								end
							end
							D = Y
						else
							if U then
								if e then
									if (Y - e).Magnitude > M.RouteConfig.SnapDrift then
										local r, P
										if A.AvoidObstacles then
											if v.Avoiding then
												if j > 1 then
													if tick() >= A.NextRoutePlanAt then
														A.RouteDirty = true
													end
												end
											end
										end
										D, H, a = Y, r, P
									else
									end
								else
								end
							else
							end
						end
						Y = m - D
						local r, P =
							Y.Magnitude,
							math.min(math.min(A.Speed, X.cap, M.RouteConfig.TweenSpeed) * C, M.RouteConfig.StepMax)
						if r > P then
							if tick() >= X.nextRaise then
								if Settings["FastTween (risk)"] then
									X.cap = math.min(
										X.cap + M.RouteConfig.FastTweenRecoveryAcceleration * math.min(C, 0.07),
										A.Speed,
										M.RouteConfig.TweenSpeed
									)
								else
									X.cap = math.min(X.cap * 1.08, A.Speed, M.RouteConfig.TweenSpeed)
									X.nextRaise = tick() + 1.5
								end
							end
						end
						D = if r <= P then m else if r <= 0.05 then m else D + Y / r * P
						q = (m - D).Magnitude
						A.LastMoveDirection = r > 0.05 and Y / r or nil
						T[3]()
						getgenv().noclip = true
						_.CFrame = CFrame.new(D)
						_.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
						_.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
						n, e = Z, D
					end
					if not Q then
						if _.Parent == F.Character then
							if not v.Holding then
								if (A.Target.Position - _.Position).Magnitude <= A.Epsilon then
									_.CFrame = A.Target
									_.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
									_.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
								end
							end
						end
					end
					t()
				end)
				M.ActiveConnection = s
				TweenManager.currentTween = A
				TweenManager.currentPart = _
				TweenManager.currentGoal = B
				TweenManager.TweenRunning = true
				getgenv().Tween = A
				if not (coroutine.resume(s)) then
					A:Cancel()
					return
				end
				return A
			end
		end
	end,
	aJ = function(T, F, M, _, B, t, Q, r, D)
		if B <= 125 then
			local P = Q - 128 + (16384 * (t - 128) + r * 128)
			return 194, _, 3 + F, P
		elseif B <= 126 then
			return r ~= 31 and 130 or 58, _, F, Q
		else
			local B, t = T[64](M, 3 + _), 2097152 * (F - 128)
			local T = (r - 128) * 128 + (D - 128 + (B % 128 * 16384 + (t + (B - B % 128) * 2097152)))
			return 17, _ + 4, T, Q
		end
	end,
	[13612] = function(T, T, T)
		return function(T)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				local T = 1
				while true do
					if T <= 0 then
						return
					else
						F[4][F[6]] = true
						M[4][M[6]] = M[4][M[6]] - M[4][M[6]] % 2 + 1
						_[4][_[6]], T = (945589 * _[4][_[6]] + 70399773) % 268435456, 0
					end
				end
			end
		end
	end,
	[115] = xpcall,
	[100] = select,
	Z = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v)
		if t then
			if _ <= 101 then
				local t = T[64](v, 2 + B)
				return t >= 128 and 105 or 110, Q, B, r, F, t, M
			else
				local t = T[64](v, B)
				return t < 128 and 159 or 27, t, B, r, F, A, M
			end
		elseif _ <= 103 then
			local t, j = M - 128, 16384 * (s - 128)
			local s = t + D * 128 + j
			return 146, Q, B + 3, r, F, A, s
		elseif _ <= 104 then
			local _ = r - 128
			local t = 128 * P + _
			return 116, Q, B + 2, t, F, A, M
		else
			local _ = T[64](v, 3 + B)
			local T, t, D, P = (F - 128) * 2097152, 128 * (E - 128), A - 128, _ % 128 * 16384
			local F = (_ - _ % 128) * 2097152 + (T + (D + P)) + t
			return 18, Q, 4 + B, r, F, A, M
		end
	end,
	[112] = coroutine.create,
	yD = function(T, F, M, _, B)
		local t, Q, r, D, P, s, A, E, v, j, m, q, n = T:RJ()
		local H, a, L, b, U, e, G, o, C, X, Y, Z, z, c, d, J = Q, r, M, F, _, B, D, P, s, A, E, v, j, m, q, n
		while t do
			if H <= 105 then
				if H <= 52 then
					if H <= 25 then
						if H <= 12 then
							if H <= 5 then
								if H <= 2 then
									H, a, L, b, U, e, G = T:qJ(e, G, H, L, o, b, U, Y, a)
								else
									H, a, b, U, e, o, C, X, Y, Z, z, c = T:oJ(b, G, U, a, Z, e, X, z, o, H, C, c, Y)
								end
							elseif H <= 8 then
								H, b, U, e, G = T:MJ(o, U, H, b, G, e, C, a)
							else
								H, L, b, U, G, o, Z = T:IJ(U, o, H, Z, c, L, e, G, z, b)
							end
						elseif H <= 18 then
							q = H <= 15
							n, E, _, A, D = T:FJ(U, o, a, q, Y, d, L, e, b, z, H, G)
							H, a, U, o, z = n, E, _, A, D
						elseif H <= 21 then
							H, L, b, U, e = T:zJ(H, b, e, L, G, U)
						else
							H, L, b = T:KJ(U, G, C, L, Y, o, e, b, H)
						end
					elseif H <= 38 then
						if H <= 31 then
							if H <= 28 then
								H, L, b, U, o = T:QJ(o, H, b, G, U, L)
							else
								H, L, b, U = T:HJ(C, Z, z, o, L, b, Y, G, X, U, H, e)
							end
						elseif H <= 34 then
							H, e, Z = T:WJ(U, o, e, G, Z, H)
						elseif H <= 36 then
							H, U, G = T:xJ(b, a, L, H, e, G, U, o)
						else
							H, U = T:vJ(H, L, G, o, U, b)
						end
					elseif H <= 45 then
						if H <= 41 then
							H, L, b, U, e = T:cJ(G, H, e, o, U, b, L)
						else
							H, a, L, b, U, e, G = T:gJ(C, Z, c, Y, U, b, G, e, H, a, o, L)
						end
					elseif H <= 48 then
						H, L, b, o = T:SJ(b, o, G, Y, L, H)
					else
						H, L, b, U = T:bJ(G, L, U, b, H, o)
					end
				elseif H <= 78 then
					if H <= 65 then
						if H <= 58 then
							if H <= 55 then
								H, L, b, G, C, c = T:DJ(L, X, Z, G, e, b, c, U, H, C, Y)
							else
								H, L, b, U, G = T:rJ(Y, H, L, G, U, Z, c, b)
							end
						elseif H <= 61 then
							H, a, L, U, e = T:wJ(L, e, U, Y, a, H)
						else
							H, L, U, G, C, Z = T:dJ(U, H, b, C, G, L, z, Z, Y, X, o)
						end
					elseif H <= 71 then
						m = H <= 68
						Q, v, F, B, P = T:kJ(G, U, e, b, L, Y, H, m)
						H, L, b, U, G = Q, v, F, B, P
					elseif H <= 74 then
						H, a, C = T:CJ(G, U, H, C, a, L)
					elseif H <= 76 then
						H, L, b, U = T:TJ(b, G, L, H, e, Z, Y, X, o, C, U)
					else
						H, U, e, X = T:UJ(Y, e, C, o, H, G, U, X)
					end
				elseif H <= 91 then
					if H <= 84 then
						if H <= 81 then
							H, a, L, b, U, G = T:ZJ(L, H, b, U, a, e, G)
						else
							H, L, b, o = T:hJ(o, G, U, L, H, b, a, e)
						end
					elseif H <= 87 then
						H, a, L, b, U = T:YJ(L, e, H, o, U, z, b, a, X, G, C)
					else
						H, a, L, b, U, e, o, C, X, Y, Z, z, c, d = T:iJ(d, o, b, Y, X, U, G, Z, a, L, z, H, C, c, e)
					end
				elseif H <= 98 then
					if H <= 94 then
						H, L, b, Z = T:yJ(b, G, L, U, Y, e, Z, H)
					else
						H, a, U, G, C = T:XJ(e, U, a, G, C, Z, X, b, H, L)
					end
				elseif H <= 101 then
					H, U, e, G, C = T:pJ(H, b, o, U, C, G, e)
				else
					H, a, U, o = T:_J(Y, z, Z, G, L, C, e, H, b, U, o, a, X)
				end
			elseif H <= 158 then
				if H <= 131 then
					if H <= 118 then
						if H <= 111 then
							if H <= 108 then
								H, a, b, e, J = T:GJ(e, J, a, b, H, G, U)
							else
								H, L, b, o, C = T:sJ(o, G, H, b, L, Y, C)
							end
						elseif H <= 114 then
							H, b, G, C, X, Z, c = T:fJ(C, Y, b, Z, c, X, G, a, H, o)
						else
							H, a, L, b = T:uJ(H, b, z, a, o, L)
						end
					elseif H <= 124 then
						j = H <= 121
						local F, M, _, B, t, Q, r = T:jJ(H, j, e, b, o, U, L, G, Y)
						H, L, b, U, e, G, o = F, M, _, B, t, Q, r
					elseif H <= 127 then
						H, L, b, U = T:aJ(b, G, L, H, e, U, o, C)
					else
						H, a, b, U, e, G, o, C, X, Y, Z, z = T:nJ(U, o, b, a, H, Y, L, X, Z, C, G, e, z)
					end
				elseif H <= 144 then
					if H <= 137 then
						if H <= 134 then
							H, U, o, Z = T:PJ(L, G, C, X, Y, c, z, o, a, H, e, Z, b, U)
						else
							H, L, b, U, C = T:LJ(H, L, C, e, G, o, U, b)
						end
					elseif H <= 140 then
						H, U, e = T:mJ(L, U, e, H, b, G, o)
					else
						H, L, b, U, e, G, o = T:AD(X, H, G, o, c, b, L, C, Z, Y, U, z, e)
					end
				elseif H <= 151 then
					if H <= 147 then
						H, a, U, e = T:BD(b, a, L, e, G, H, U)
					else
						H, a, e, o = T:JD(o, U, L, G, a, e, H)
					end
				elseif H <= 154 then
					H, L, b, G, Z = T:ND(G, Y, o, z, Z, L, H, c, b)
				else
					H, L, b, Z = T:eD(C, L, b, Z, X, a, o, G, H)
				end
			elseif H <= 185 then
				if H <= 171 then
					if H <= 164 then
						if H <= 161 then
							H, a, L, b, U, e = T:VD(U, L, z, Y, o, b, a, G, H, e)
						else
							H, o = T:OD(G, o, L, b, H)
						end
					elseif H <= 167 then
						H, b, G, o, C = T:tD(L, o, U, G, H, C, b)
					else
						H, L, b, U, o, C, X, Y, Z, z, c = T:ED(G, a, z, b, U, L, H, C, Z, Y, o, X, c)
					end
				elseif H <= 178 then
					H, a, L, b, U, e = T:lD(b, G, a, U, e, o, H, L)
				elseif H <= 181 then
					H, a, b, G = T:RD(o, a, G, U, H, b, L)
				else
					H, U, o = T:qD(o, U, L, b, G, a, H)
				end
			elseif H <= 198 then
				if H <= 191 then
					if H <= 188 then
						H, a, b, U, e = T:oD(L, a, e, b, H, G, U)
					else
						H, L, b, G, o, C = T:MD(e, L, c, b, C, G, o, H, z, J, U)
					end
				else
					local F, M, _, B, t, Q, r, D = T:ID(b, H, G, U, Y, L, C, X, e)
					if F == 1 then
						H, L, b, U, e, G, C = M, _, B, t, Q, r, D
					elseif F == 2 then
						return U
					end
				end
			elseif H <= 205 then
				if H <= 201 then
					H, L, b, Z = T:FD(b, Z, e, H, o, L, G, Y)
				elseif H <= 203 then
					H, o, c = T:zD(H, c, G, a, o, L)
				else
					H, U, e = T:KD(e, b, H, G, U, L)
				end
			elseif H <= 208 then
				H, a, U, e, G, o, C, X, Y, Z, z, c = T:QD(Z, G, X, z, C, a, Y, e, b, H, c, U, o)
			else
				H, a, L, b, U, o, C, X, Y, Z, z = T:HD(X, o, a, C, z, Z, b, L, H, U, Y)
			end
		end
	end,
	IJ = function(T, F, M, _, B, t, Q, r, D, P, s)
		if _ <= 10 then
			if _ <= 9 then
				local A = T[64](D, s + 2)
				return 128 <= A and 11 or 125, Q, s, F, D, A, B
			else
				local A, E, v = B - 128, (P - 128) * 16384, t * 128
				local t = E + A + v
				return 33, Q, s, F, D + 3, M, t
			end
		elseif _ <= 11 then
			local _ = T[64](D, 3 + s)
			local T, t, P, A, E = (F - 128) * 2097152, 128 * (r - 128), M - 128, _ % 128 * 16384, _ % 128
			local v = 2097152 * (_ - E)
			_ = P + t + A + v + T
			return 194, Q, 4 + s, _, D, M, B
		else
			local T, _ = s - 128, 16384 * (r - 128)
			local t = 128 * M + (T + _)
			return 3, Q + 3, t, F, D, M, B
		end
	end,
	[32] = function(T, T, T)
		return function(T, F, F)
			local F = T[1]
			return function()
				local T = GetNameDoubleQuest()
				if not T then
					return false
				end
				local M, _ = pairs
				for B, t in M(F) do
					if string.find(T, B) then
						_ = B
						break
					end
				end
				if _ and Settings["Select Quest Fishing"] then
					for F, M in next, Settings["Select Quest Fishing"], nil do
						if string.find(T, F) then
							return true
						end
					end
					return false
				end
				return true
			end
		end
	end,
	zD = function(T, F, M, _, B, t, Q)
		if F <= 202 then
			local F, r, D = B[2], B[4], B[5]
			local P, s = F + r, r <= 0
			r, F = P >= D, P <= D
			D = s and r or not s and F
			B[2] = P
			if D then
				return 45, t, P
			else
				return 150, t, M
			end
		else
			local F = T[64](_, 1 + Q)
			return F < 128 and 176 or 136, F, M
		end
	end,
	[77] = string.sub,
	[124] = setmetatable,
	[5025] = function(T, T, T, T)
		return function(T, T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				WarnOnce("AutoCDKEvilHell", "Auto CDK: dang lam Evil Trial 5/5.")
				if
					(
						game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position
						- F.Character.HumanoidRootPart.Position
					).Magnitude > 1000
				then
					if CheckNameBoss("Soul Reaper") then
						local T = CheckNameBoss("Soul Reaper")
						WarnOnce("AutoCDKEvilSoulReaper", "Auto CDK: dang danh Soul Reaper.")
						while true do
							task.wait()
							toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
							local B = F.Character.Humanoid.Health <= 0
								or (
										game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position
										- F.Character.HumanoidRootPart.Position
									).Magnitude
									< 1000
							if B then
								break
							end
						end
						TweenManager.CancelCurrent()
						T = tick()
						while true do
							task.wait()
							local B = tick() - T >= 5
								or (
										game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position
										- F.Character.HumanoidRootPart.Position
									).Magnitude
									< 1000
							if B then
								break
							end
						end
					else
						local T = F.Character:FindFirstChild("Hallow Essence")
						if if T then not T else not F.Backpack:FindFirstChild("Hallow Essence") then
							WarnOnce("AutoCDKEvilBones", "Auto CDK: dang farm Bones de lay Hallow Essence.")
							local T = DetectMob(M)
							if T then
								while true do
									task.wait()
									sizepart(T)
									BringMob(T)
									equiptool(NameWeapon("Sword"))
									ClickM1(T)
									if Settings["Select Weapon"] == "Blox Fruit" then
										toTarget(
											CFrame.new(T.HumanoidRootPart.Position)
												* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
										)
									else
										toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									end
									local B = IsMobAlive(T)
									if if B then not Settings["Auto CDK"] else not B then
										break
									end
								end
							elseif typeof(M) == "table" then
								if #_[4][_[6]] >= #M then
									_[4][_[6]] = {}
									return
								end
								local T = DetectPartSpawnMob(DetectNameTablePart(M))
								if T then
									table.insert(_[4][_[6]], DetectNameTablePart(M))
									while true do
										wait()
										toTarget(T.CFrame * CFrame.new(0, 60, 0))
										local _, B = T.Position, F.Character.HumanoidRootPart
										if
											(_ - B.Position).Magnitude <= 100
											or DetectMob(M)
											or not Settings["Auto CDK"]
										then
											break
										end
									end
									wait(1)
								end
							else
								local T = DetectPartSpawnMob(M, true)
								if T then
									Instance.new("IntValue", T).Name = "Ignored"
									while true do
										wait()
										toTarget(T.CFrame * CFrame.new(0, 60, 0))
										local _, B = T.Position, F.Character.HumanoidRootPart
										if
											(_ - B.Position).Magnitude <= 100
											or DetectMob(M)
											or not Settings["Auto CDK"]
										then
											break
										end
									end
									wait(1)
								else
									DeleteIgnoredMobSpawn()
								end
							end
						else
							WarnOnce(
								"AutoCDKEvilSummon",
								"Auto CDK: dang mang Hallow Essence toi Summoner de goi Soul Reaper."
							)
							if
								(
									F.Character.HumanoidRootPart.Position
									- game:GetService("Workspace").Map["Haunted Castle"].Summoner.Detection.Position
								).Magnitude > 8
							then
								toTarget(game:GetService("Workspace").Map["Haunted Castle"].Summoner.Detection.CFrame)
							else
								equiptool("Hallow Essence", true)
							end
						end
					end
				else
					if game:GetService("Workspace").Map.HellDimension.Exit.BrickColor == BrickColor.new("Olivine") then
						game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame =
							game:GetService("Workspace").Map.HellDimension.Exit.CFrame
						toTarget(game:GetService("Workspace").Map.HellDimension.Exit.CFrame)
						return
					end
					if DetectMobCDK() then
						WarnOnce("AutoCDKEvilHellMobs", "Auto CDK: dang don enemy trong Hell Dimension.")
						repeat
							task.wait()
							local T = DetectMobHell()
							sizepart(T)
							toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							equiptool(NameWeapon("Sword"))
							getgenv().ClickM1(T)
						until not DetectMobCDK()
					else
						local T = TourchEvil5()
						if T then
							WarnOnce(
								"AutoCDKEvilTorch",
								"Auto CDK: dang kich hoat Torch " .. T .. " trong Hell Dimension."
							)
							repeat
								task.wait()
								if
									(
										F.Character.HumanoidRootPart.Position
										- game:GetService("Workspace").Map.HellDimension["Torch" .. T].Position
									).Magnitude > 5
								then
									toTarget(game:GetService("Workspace").Map.HellDimension["Torch" .. T].CFrame)
								else
									fireproximityprompt(
										game:GetService("Workspace").Map.HellDimension["Torch" .. T].ProximityPrompt,
										0
									)
									fireproximityprompt(
										game:GetService("Workspace").Map.HellDimension["Torch" .. T].ProximityPrompt,
										1
									)
								end
							until DetectMobCDK()
							F.Character.HumanoidRootPart.CFrame = F.Character.HumanoidRootPart.CFrame
								* CFrame.new(0, 50, 0)
						else
							WarnOnce("AutoCDKEvilHellWait", "Auto CDK: dang cho enemy hoac Torch trong Hell Dimension.")
						end
					end
				end
			end
		end
	end,
	[13280] = function(T, T, T, T, T)
		return function(T, T)
			return function()
				local T, F, M = next, workspace.Map.PrehistoricIsland:GetDescendants()
				for _, _ in T, F, M do
					if _.Name == "TouchInterest" then
						if _.Parent.Name ~= "TrialTeleport" then
							return true
						end
					end
				end
			end
		end
	end,
	DJ = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if P <= 53 then
			local E = T[64](A, B + 3)
			local v, j, m, q, n = 2097152 * (s - 128), 128 * (M - 128), _ - 128, E % 128 * 16384, E % 128
			local M = (E - n) * 2097152
			n = q + m + v + (j + M)
			return 114, F, Q, B + 4, n, r
		elseif P <= 54 then
			local M = Q - 128
			local _ = (D - 128) * 16384 + (M + t * 128)
			return 139, F + 3, _, B, s, r
		else
			local M = T[64](A, B + 2)
			return M < 128 and 10 or 153, F, Q, B, s, M
		end
	end,
	[3922] = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v, v, v)
		local v, j, m, q, n, H, a, L, b, U, e, G, o, C, X, Y, Z, z, c, d =
			T[109],
			T[46],
			T[83],
			T[104],
			T[85],
			T[91],
			T[53],
			T[8],
			T[28],
			T[100],
			T[64],
			T[42],
			T[72],
			T[22],
			T.TD,
			T[16],
			T[13],
			T[21],
			T.UD,
			T.ZD
		return function(J, R, O, O, u, u)
			local u, S, y, N, f, V, w, l, k, I, K, g, h, x, p, W, TD, FD, MD, _D =
				v, j, m, q, n, H, a, L, b, U, e, G, o, C, X, Y, Z, z, c, d
			return function(...)
				local v, j, m, q, n, H, a, L, b, U, e, G, o, C, X, Y
				local Z = u(t)
				local t, z, c, d
				if s == 131 then
					t, z, c, d = r, J, R, s
					while true do
						local BD, tD = F[t]
						if BD < 99 then
							if BD < 49 then
								if BD >= 24 then
									if BD >= 36 then
										if BD < 42 then
											if BD >= 39 then
												if BD < 40 then
													Z[A[t]](D[t], S(Z[M[t]], 1, Z[M[t]].n))
												elseif not (BD == 41) then
													Z[E[t]] = y(Z[M[t]](Z[A[t]]))
												end
											else
												if BD < 37 then
													Z[E[t]][P[t]] = M[t]
												else
													if BD ~= 38 then
														q, X, n = E[t], A[t], M[t]
														G, e = Z[q], q + X
														v = Z[e]
														N(Z, q + 1, e - 1, n + 1, G)
														N(v, 1, v.n, n + X, G)
													else
														Z[M[t]] = f(Z[A[t]], E[t])
													end
												end
											end
										else
											if BD >= 45 then
												if BD >= 47 then
													if BD == 48 then
														Z[A[t]] = Z[E[t]][M[t]]
													else
														if m then
															for QD in V, m, nil do
																local rD = m[QD]
																if rD then
																	rD[4] = rD
																	rD[5] = Z[QD]
																	rD[6] = 5
																	m[QD] = nil
																end
															end
														end
														if b then
															for QD, rD in V, b, nil do
																local DD = rD[5]
																if b then
																	rD = b[QD]
																	if rD then
																		local PD, iD = QD + DD - 1, u(DD)
																		N(Z, QD, PD, 1, iD)
																		rD[4] = iD
																		rD[6] = 1
																		b[QD] = nil
																	end
																end
															end
														end
														return
													end
												elseif BD ~= 46 then
													Z[E[t]] = u(A[t])
												else
													Z[M[t]] = z
												end
											else
												if BD >= 43 then
													if BD == 44 then
														Z[M[t]] = Z[E[t]] > A[t]
													else
														q = O[E[t]]
														Z[A[t]] = q[4][q[6]]
													end
												else
													c = Z[A[t]]
												end
											end
										end
									else
										if BD < 30 then
											if BD < 27 then
												if BD >= 25 then
													if BD ~= 26 then
														t = Z[E[t]]
													else
														O[A[t]][D[t]] = Z[M[t]]
													end
												else
													q = A[t]
													Z[q], Z[q + 1] = E[t], Z[M[t]]
												end
											else
												if BD >= 28 then
													if BD ~= 29 then
														Z[E[t]] = Z[M[t]] // A[t]
													else
														Z[M[t]] = #Z[A[t]]
													end
												else
													Z[M[t]] = Z[A[t]] - D[t]
												end
											end
										else
											if BD >= 33 then
												if BD < 34 then
													Z[E[t]][M[t]] = Z[A[t]]
												elseif BD == 35 then
													Z[E[t]] = Z[M[t]] < A[t]
												else
													Z[A[t]] = Z[M[t]](S(Z[E[t]], 1, Z[E[t]].n))
												end
											else
												if BD >= 31 then
													if BD ~= 32 then
														X, q =
															(l(M[t], (w(l(c, (w(f(c, 29), 7))), 536870911)))), A[t] + 1
														for QD = 1, E[t], 1 do
															X = w(l(X, (k(X, 13))), 536870911)
															X = l(X, (f(X, 13)))
															X = w(l(X, (k(X, 14))), 536870911)
															A[q] = l(A[q], (w(f(X, 0), 127)))
															M[q] = l(M[q], (w(f(X, 7), 127)))
															E[q] = l(E[q], (w(f(X, 14), 127)))
															F[q] = l(F[q], (w(f(X, 21), 127)))
															q = q + 1
														end
														F[t] = 41
													else
														Z[A[t]] = Z[M[t]] / E[t]
													end
												else
													q = A[t]
													local QD, rD = a()
													if QD then
														Z[q] = rD
														t = E[t]
													else
														t = M[t]
													end
													X, n = QD, rD
												end
											end
										end
									end
								else
									if BD < 12 then
										if BD < 6 then
											if BD >= 3 then
												if BD < 4 then
													local QD, rD, DD = E[t], Z[A[t]], Z[M[t]]
													local PD, iD = w(rD, 4294967295), w(DD, 4294967295)
													local DD, sD, AD, ED =
														w(PD, 65535), f(PD, 16), w(iD, 65535), f(iD, 16)
													rD = w(DD * AD + k(w(DD * ED + sD * AD, 65535), 16), 4294967295)
													iD = nil
													repeat
														sD = rD % 4294967296
														if sD ~= sD then
															iD = 0
															break
														end
														iD = sD - sD % 1
													until true
													Z[QD] = iD
												elseif BD ~= 5 then
													Z[E[t]](Z[M[t]], S(Z[A[t]], 1, Z[A[t]].n))
												else
													if m then
														for QD in V, m, nil do
															local rD = m[QD]
															if rD then
																rD[4] = rD
																rD[5] = Z[QD]
																rD[6] = 5
																m[QD] = nil
															end
														end
													end
													if b then
														for QD, rD in V, b, nil do
															local DD = rD[5]
															if b then
																rD = b[QD]
																if rD then
																	local PD = u(DD)
																	N(Z, QD, QD + DD - 1, 1, PD)
																	rD[4] = PD
																	rD[6] = 1
																	b[QD] = nil
																end
															end
														end
													end
													return Z[E[t]], Z[A[t]]
												end
											elseif BD < 1 then
												if m then
													for QD in V, m, nil do
														local rD = m[QD]
														if rD then
															rD[4] = rD
															rD[5] = Z[QD]
															rD[6] = 5
															m[QD] = nil
														end
													end
												end
												if b then
													for QD, rD in V, b, nil do
														local DD = rD[5]
														if b then
															rD = b[QD]
															if rD then
																local PD = u(DD)
																N(Z, QD, QD + DD - 1, 1, PD)
																rD[4] = PD
																rD[6] = 1
																b[QD] = nil
															end
														end
													end
												end
												return Z[E[t]](Z[M[t]], Z[A[t]])
											elseif BD == 2 then
												Z[E[t]] = -Z[A[t]]
											else
												Z[E[t]] = Z[M[t]] / Z[A[t]]
											end
										else
											if BD < 9 then
												if BD >= 7 then
													if BD ~= 8 then
														q, X, n = E[t], M[t], A[t]
														G, e = q + n - 1, q + X
														v = Z[e]
														Y = v.n
														o = X + Y - 1
														v.n = o
														N(v, 1, Y, X, v)
														N(Z, q + 1, e - 1, 1, v)
														L = y(Z[q](S(v, 1, v.n)))
														N(L, 1, n, q, Z)
													else
														Z[E[t]][Z[M[t]]] = P[t]
													end
												else
													q, X, n = A[t], { ... }, M[t]
													N(X, 1, q - 1, n, Z)
													Z[n + q - 1] = y(I(q, ...))
												end
											else
												if BD >= 10 then
													if BD == 11 then
														Z[A[t]] = y(Z[M[t]]())
													else
														Z[M[t]] = Z[E[t]] == A[t]
													end
												else
													q = M[t]
													Z[q], Z[q + 1] = P[t], Z[E[t]]
												end
											end
										end
									else
										if BD < 18 then
											if BD >= 15 then
												if BD >= 16 then
													if BD == 17 then
														local I, QD, rD = M[t], A[t], B[6]
														local DD = l(rD[I], 231503553)
														rD[I] = DD
														rD, I = B[5], DD + 1
														DD = K(rD, I)
														local PD, iD
														if DD < 128 then
															PD, iD = DD, I + 1
														else
															local sD = K(rD, I + 1)
															if sD < 128 then
																PD, iD = DD - 128 + sD * 128, I + 2
															else
																local AD = K(rD, I + 2)
																if AD < 128 then
																	PD, iD =
																		DD - 128 + (sD - 128) * 16384 + AD * 128, I + 3
																else
																	local ED = K(rD, I + 3)
																	PD, iD =
																		(DD - 128) * 2097152
																			+ (sD - 128) * 128
																			+ (AD - 128)
																			+ ED % 128 * 16384
																			+ (ED - ED % 128) * 2097152,
																		I + 4
																end
															end
														end
														I, DD = QD * 16843009, iD + PD
														local sD = DD - PD % 4
														for PD = iD, sD - 1, 4 do
															g(rD, PD, (l(h(rD, PD), I)))
														end
														for I = sD, DD - 1, 1 do
															x(rD, I, (l(K(rD, I), QD)))
														end
														M[t] = 202
														A[t] = 69
														E[t] = 126
														F[t] = 41
													else
														Z[A[t]] = Z[M[t]] - Z[E[t]]
													end
												else
													Z[M[t]] = Z[A[t]] >= Z[E[t]]
												end
											else
												if BD >= 13 then
													if BD == 14 then
														Z[E[t]] = l(Z[A[t]], Z[M[t]])
													else
														Z[A[t]] = w(Z[M[t]], E[t])
													end
												else
													t = if A[t] < Z[E[t]] then t else M[t]
												end
											end
										else
											if BD < 21 then
												local I = t
												if BD < 19 then
													q = O[E[I]]
													q[4][q[6]] = Z[M[I]]
												else
													if BD ~= 20 then
														d = E[I]
														t = A[I] + 1
														break
													else
														q = E[I]
														Z[q], Z[q + 1] = Z[M[I]], A[I]
													end
												end
												t = I
											else
												if BD >= 22 then
													if BD == 23 then
														Z[E[t]] = Z[A[t]] * M[t]
													else
														Z[E[t]][A[t]] = Q[t]
													end
												else
													t = if M[t] <= Z[A[t]] then t else E[t]
												end
											end
										end
									end
								end
							else
								if BD < 74 then
									if BD >= 61 then
										if BD >= 67 then
											if BD >= 70 then
												if BD < 72 then
													if BD ~= 71 then
														Z[M[t]] = Z[E[t]](Z[A[t]])
													else
														q, X, n = A[t], E[t], M[t]
														G, e, v = q + n - 1, q + X, y(Z[q](S(Z, q + 1, q + X)))
														N(v, 1, n, q, Z)
													end
												else
													if BD ~= 73 then
														p[P[t]][Z[M[t]]] = Z[E[t]]
													else
														Z[E[t]] = Z[M[t]] + P[t]
													end
												end
											else
												if BD < 68 then
													Z[A[t]] = D[t] .. Z[M[t]]
												elseif BD ~= 69 then
													Z[M[t]] = w(Z[A[t]], D[t])
												else
													Z[A[t]] = {}
												end
											end
										else
											if BD < 64 then
												if BD >= 62 then
													if BD ~= 63 then
														O[E[t]][Q[t]] = A[t]
													else
														Z[A[t]]()
													end
												else
													Z[M[t]] = W(Z[A[t]], Z[E[t]])
												end
											elseif BD >= 65 then
												if BD == 66 then
													Z[M[t]][D[t]] = Z[A[t]]
												else
													Z[A[t]] = Z[M[t]] .. Z[E[t]]
												end
											else
												Z[M[t]] = Z
											end
										end
									else
										if BD < 55 then
											if BD < 52 then
												if BD >= 50 then
													if BD == 51 then
														Z[A[t]] = TD(Z[E[t]])
													else
														tD = H
														H, q = { [9] = U, [5] = C, [8] = j, [7] = tD, [6] = a }, E[t]
														j, U = Z[q + 2] + 0, Z[q + 1] + 0
														a = Z[q] - j
														t = M[t]
													end
												else
													t = if Z[M[t]] ~= Z[E[t]] then A[t] else t
												end
											else
												if BD >= 53 then
													if BD == 54 then
														if m then
															for I in V, m, nil do
																local QD = m[I]
																if QD then
																	QD[4] = QD
																	QD[5] = Z[I]
																	QD[6] = 5
																	m[I] = nil
																end
															end
														end
														if b then
															for I, QD in V, b, nil do
																local rD = QD[5]
																if b then
																	QD = b[I]
																	if QD then
																		local DD = u(rD)
																		N(Z, I, I + rD - 1, 1, DD)
																		QD[4] = DD
																		QD[6] = 1
																		b[I] = nil
																	end
																end
															end
														end
														return Z[A[t]](D[t])
													else
														Z[E[t]] = Z[A[t]] * Q[t]
													end
												else
													Z[M[t]](Z[A[t]])
												end
											end
										else
											if BD < 58 then
												if BD < 56 then
													Z[M[t]] = not (Z[E[t]] < Z[A[t]])
												elseif BD == 57 then
													if m then
														local I = A[t]
														local QD = m[I]
														if QD then
															QD[4] = QD
															QD[5] = Z[I]
															QD[6] = 5
															m[I] = nil
														end
														I = M[t]
														QD = m[I]
														if QD then
															QD[4] = QD
															QD[5] = Z[I]
															QD[6] = 5
															m[I] = nil
														end
													end
												else
													Z[A[t]] = D[t] / Z[M[t]]
												end
											else
												if BD >= 59 then
													t = if BD == 60
														then if Z[A[t]] ~= E[t] then M[t] else t
														else if Z[M[t]] < Z[A[t]] then t else E[t]
												else
													q = Z[A[t]]
													Z[M[t]] = y(S(q, E[t], q.n))
												end
											end
										end
									end
								else
									if BD >= 86 then
										if BD < 92 then
											if BD < 89 then
												if BD >= 87 then
													if BD ~= 88 then
														Z[M[t]] = not (Z[E[t]] <= A[t])
													else
														Z[M[t]] = B
													end
												else
													Z[M[t]](D[t], P[t])
												end
											else
												if BD < 90 then
													Z[E[t]](Q[t])
												else
													t = if BD == 91 then Z[A[t]] else if Z[M[t]] < P[t] then t else E[t]
												end
											end
										else
											if BD < 95 then
												if BD < 93 then
													q, X, n, G =
														E[t], l(c, w(f(c, 14), 262143), (w(f(c, 28), 15))), M[t], A[t]
													e = n < 2097152 and 7 or 14
													v, Y = f(n, e), w(n, k(1, e) - 1)
													M[t] = l(Y, 85, (w(f(X, 7), 127)))
													A[t] = l(G, 67, (w(X, 127)))
													E[t] = l(q, 27, (w(f(X, 14), 127)))
													F[t] = l(v, 38, (w(f(X, 21), 127)))
													t = t - 1
												else
													if BD ~= 94 then
														Z[A[t]](Z[M[t]], D[t])
													else
														Z[A[t]] = D[t] + Q[t]
													end
												end
											else
												if BD >= 97 then
													if BD == 98 then
														Z[M[t]] = Z[E[t]] ~= P[t]
													else
														Z[M[t]] = T[D[t]]
													end
												else
													if BD ~= 96 then
														q, X, n, G =
															A[t],
															M[t],
															l(c, w(f(c, 14), 262143), (w(f(c, 28), 15))),
															E[t]
														e = X < 16384 and 7 or (X < 2097152 and 14 or 21)
														v, Y = w(X, k(1, e) - 1), f(X, e)
														E[t] = l(G, 118, (w(f(n, 14), 127)))
														A[t] = l(q, 3, (w(n, 127)))
														M[t] = l(v, 99, (w(f(n, 7), 127)))
														F[t] = l(Y, 8, (w(f(n, 21), 127)))
														t = t - 1
													else
														t = E[t]
													end
												end
											end
										end
									else
										if BD < 80 then
											if BD < 77 then
												if BD < 75 then
													t = if Z[E[t]] ~= P[t] then M[t] else t
												else
													if BD == 76 then
														Z[E[t]] = A[t] - Z[M[t]]
													else
														Z[A[t]] = T[E[t]]
													end
												end
											else
												if BD < 78 then
													Z[E[t]] = Z[A[t]] % M[t]
												else
													if BD == 79 then
														Z[A[t]] = p[Q[t]][Z[E[t]]]
													else
														q = A[t]
														Z[q], Z[q + 1] = Q[t], D[t]
													end
												end
											end
										else
											if BD >= 83 then
												if BD < 84 then
													Z[A[t]] = W(Z[M[t]], D[t])
												else
													if BD == 85 then
														q = M[t]
														Z[q], Z[q + 1] = Z[E[t]], P[t]
													else
														X, q =
															(l(M[t], (w(l(z, (w(f(z, 29), 7))), 536870911)))), A[t] + 1
														for I = 1, E[t], 1 do
															X = w(l(X, (k(X, 13))), 536870911)
															X = l(X, (f(X, 13)))
															X = w(l(X, (k(X, 14))), 536870911)
															A[q] = l(A[q], (w(f(X, 0), 127)))
															M[q] = l(M[q], (w(f(X, 7), 127)))
															E[q] = l(E[q], (w(f(X, 14), 127)))
															F[q] = l(F[q], (w(f(X, 21), 127)))
															q = q + 1
														end
														F[t] = 41
													end
												end
											else
												if BD >= 81 then
													if BD == 82 then
														if m then
															local I = M[t]
															local QD = m[I]
															if QD then
																QD[4] = QD
																QD[5] = Z[I]
																QD[6] = 5
																m[I] = nil
															end
															QD = A[t]
															I = m[QD]
															if I then
																I[4] = I
																I[5] = Z[QD]
																I[6] = 5
																m[QD] = nil
															end
															I = E[t]
															QD = m[I]
															if QD then
																QD[4] = QD
																QD[5] = Z[I]
																QD[6] = 5
																m[I] = nil
															end
														end
													else
														Z[A[t]](S(Z[M[t]], 1, Z[M[t]].n))
													end
												else
													if m then
														for I in V, m, nil do
															local QD = m[I]
															if QD then
																QD[4] = QD
																QD[5] = Z[I]
																QD[6] = 5
																m[I] = nil
															end
														end
													end
													if b then
														for I, QD in V, b, nil do
															local rD = QD[5]
															if b then
																QD = b[I]
																if QD then
																	local DD = u(rD)
																	N(Z, I, I + rD - 1, 1, DD)
																	QD[4] = DD
																	QD[6] = 1
																	b[I] = nil
																end
															end
														end
													end
													return Z[E[t]](Z[A[t]], Q[t])
												end
											end
										end
									end
								end
							end
						else
							if BD < 149 then
								if BD < 124 then
									if BD < 111 then
										if BD < 105 then
											local I = n
											if BD >= 102 then
												if BD >= 103 then
													if BD ~= 104 then
														q, X = E[t], Z[M[t]]
														Z[q + 1] = X
														Z[q] = X[P[t]]
														Z[E[t + 1]] = Z[A[t + 1]]
														Z[M[t + 2]] = D[t + 2]
														Z[E[t + 3]] = Z[A[t + 3]]
														t = t + 3
													else
														Z[A[t]] = O[M[t]][Z[E[t]]]
													end
												else
													Z[E[t]] = k(Z[M[t]], A[t])
												end
											else
												local QD = X
												if BD < 100 then
													q = E[t]
													n = q + A[t]
													if m then
														for rD in V, m, nil do
															local DD = m[rD]
															if DD then
																DD[4] = DD
																DD[5] = Z[rD]
																DD[6] = 5
																m[rD] = nil
															end
														end
													end
													if b then
														for rD, DD in V, b, nil do
															local PD = DD[5]
															if b then
																DD = b[rD]
																if DD then
																	local iD = u(PD)
																	N(Z, rD, rD + PD - 1, 1, iD)
																	DD[4] = iD
																	DD[6] = 1
																	b[rD] = nil
																end
															end
														end
													end
													return Z[q](S(Z, q + 1, n))
												elseif BD == 101 then
													q = A[t]
													Z[q], Z[q + 1] = E[t], M[t]
												else
													Z[M[t]][Z[E[t]]] = Z[A[t]]
												end
												X = QD
											end
											n = I
										else
											if BD < 108 then
												if BD < 106 then
													Z[A[t]] = Z[M[t]] - E[t]
												elseif BD == 107 then
													Z[E[t]] = Z[A[t]]
												else
													Z[M[t]] = Z[E[t]] <= Z[A[t]]
												end
											else
												if BD >= 109 then
													if BD == 110 then
														Z[E[t]] = Z[A[t]]
														Z[M[t + 1]] = D[t + 1]
														Z[E[t + 2]] = Z[A[t + 2]]
														q, X, n = A[t + 3], E[t + 3], M[t + 3]
														G, e, v = q + n - 1, q + X, y(Z[q](S(Z, q + 1, q + X)))
														N(v, 1, n, q, Z)
														t = t + 3
													else
														Z[A[t]] = O[E[t]][Q[t]]
													end
												else
													Z[M[t]] = E
												end
											end
										end
									else
										if BD >= 117 then
											if BD >= 120 then
												if BD >= 122 then
													if BD ~= 123 then
														t = if D[t] <= Z[A[t]] then t else M[t]
													else
														q = A[t]
														Z[q], Z[q + 1] = Z[E[t]], Z[M[t]]
													end
												else
													if BD ~= 121 then
														q = O[E[t]]
														Z[M[t]] = q[4][q[6]][P[t]]
													else
														Z[M[t]] = p[P[t]][D[t]]
													end
												end
											else
												if BD < 118 then
													Z[M[t]] = D[t] - Z[A[t]]
												else
													if BD ~= 119 then
														q = O[A[t]]
														Z[E[t]] = q[4][q[6]][Z[M[t]]]
													else
														Z[M[t]] = A[t] + Z[E[t]]
													end
												end
											end
										else
											if BD < 114 then
												if BD < 112 then
													local I, QD, rD = E[t], Z[A[t]]
													repeat
														local DD = QD % 4294967296
														if DD ~= DD then
															rD = 0
															break
														end
														rD = DD - DD % 1
													until true
													Z[I] = rD
												elseif BD == 113 then
													Z[M[t]] = A
												else
													local I, QD, rD =
														A[t], l(M[t], (w(l(c, (w(f(c, 29), 7))), 536870911))), B[6]
													local DD = l(rD[I], 231503553)
													rD[I] = DD
													rD, I = B[5], DD + 1
													DD = K(rD, I)
													local PD, iD
													if DD < 128 then
														PD, iD = DD, I + 1
													else
														local sD = K(rD, I + 1)
														if sD < 128 then
															PD, iD = DD - 128 + sD * 128, I + 2
														else
															local AD = K(rD, I + 2)
															if AD < 128 then
																PD, iD = DD - 128 + (sD - 128) * 16384 + AD * 128, I + 3
															else
																local ED = K(rD, I + 3)
																PD, iD =
																	(DD - 128) * 2097152
																		+ (sD - 128) * 128
																		+ (AD - 128)
																		+ ED % 128 * 16384
																		+ (ED - ED % 128) * 2097152,
																	I + 4
															end
														end
													end
													I, DD = QD * 16843009, iD + PD
													local sD = DD - PD % 4
													for PD = iD, sD - 1, 4 do
														g(rD, PD, (l(h(rD, PD), I)))
													end
													for I = sD, DD - 1, 1 do
														x(rD, I, (l(K(rD, I), QD)))
													end
													A[t] = 165
													M[t] = 138
													E[t] = 150
													F[t] = 41
												end
											else
												if BD >= 115 then
													if BD ~= 116 then
														Z[A[t]] = Z[M[t]] >= E[t]
													else
														Z[A[t]] = Z[E[t]] == Z[M[t]]
													end
												else
													q, X = { ... }, M[t]
													N(q, 1, A[t], X, Z)
												end
											end
										end
									end
								else
									if BD >= 136 then
										if BD < 142 then
											if BD < 139 then
												if BD >= 137 then
													if BD ~= 138 then
														Z[E[t]] = y(Z[A[t]](Q[t]))
													else
														Z[M[t]](Z[A[t]], Z[E[t]])
													end
												else
													Z[A[t]] = Z[E[t]][Q[t]]
												end
											else
												if BD < 140 then
													q, X, n = M[t], A[t], E[t]
													G = Z[q]
													N(Z, q + 1, q + X, n + 1, G)
												else
													if BD == 141 then
														t = if Z[E[t]] <= Q[t] then t else A[t]
													else
														local I, QD, rD = A[t], D[t], Q[t]
														local DD, PD = w(QD, 4294967295), w(rD, 4294967295)
														local QD, rD, iD, sD =
															w(DD, 65535), f(DD, 16), w(PD, 65535), f(PD, 16)
														PD = w(QD * iD + k(w(QD * sD + rD * iD, 65535), 16), 4294967295)
														DD = nil
														repeat
															iD = PD % 4294967296
															if iD ~= iD then
																DD = 0
																break
															end
															DD = iD - iD % 1
														until true
														Z[I] = DD
													end
												end
											end
										else
											if BD >= 145 then
												if BD < 147 then
													if BD ~= 146 then
														q = M[t]
														Z[q], Z[q + 1] = D[t], A[t]
													else
														local I, QD, rD = E[t], Q[t], Z[A[t]]
														local DD, PD = w(QD, 4294967295), w(rD, 4294967295)
														local QD, rD, iD, sD =
															w(DD, 65535), f(DD, 16), w(PD, 65535), f(PD, 16)
														DD = w(QD * iD + k(w(QD * sD + rD * iD, 65535), 16), 4294967295)
														iD = nil
														repeat
															sD = DD % 4294967296
															if sD ~= sD then
																iD = 0
																break
															end
															iD = sD - sD % 1
														until true
														Z[I] = iD
													end
												else
													if BD ~= 148 then
														q = O[E[t]]
														q[4][q[6]][Z[M[t]]] = Z[A[t]]
													else
														Z[E[t]] = F
													end
												end
											else
												if BD < 143 then
													t = if Z[M[t]] then E[t] else A[t]
												else
													if BD == 144 then
														Z[M[t]] = Z[E[t]] ~= Z[A[t]]
													else
														Z[E[t]] = y(Z[M[t]](S(Z[A[t]], 1, Z[A[t]].n)))
													end
												end
											end
										end
									else
										if BD >= 130 then
											if BD < 133 then
												if BD < 131 then
													tD = H
													H, q, X =
														{ [9] = U, [5] = C, [8] = j, [7] = tD, [6] = a }, M[t], FD(MD)
													X(T, Z[q], Z[q + 1], Z[q + 2])
													C = E[t]
													t, a = A[t], X
												else
													if BD ~= 132 then
														Z[M[t]] = D[t]
													else
														Z[A[t]] = Z[M[t]] ~= E[t]
													end
												end
											else
												if BD < 134 then
													Z[A[t]] = not Z[M[t]]
												elseif BD == 135 then
													Z[E[t]] = l(Z[A[t]], M[t])
												else
													O[M[t]][D[t]] = P[t]
												end
											end
										else
											if BD >= 127 then
												if BD < 128 then
													X, q = E[t], M[t] + 1
													for I = 1, A[t], 1 do
														X = w(l(X, (k(X, 13))), 536870911)
														X = l(X, (f(X, 13)))
														X = w(l(X, (k(X, 14))), 536870911)
														A[q] = l(A[q], (w(f(X, 0), 127)))
														M[q] = l(M[q], (w(f(X, 7), 127)))
														E[q] = l(E[q], (w(f(X, 14), 127)))
														F[q] = l(F[q], (w(f(X, 21), 127)))
														q = q + 1
													end
													F[t] = 41
												else
													if BD == 129 then
														t = if Z[E[t]] then M[t] else A[t]
													else
														if m then
															local I = E[t]
															local tD = m[I]
															if tD then
																tD[4] = tD
																tD[5] = Z[I]
																tD[6] = 5
																m[I] = nil
															end
														end
													end
												end
											else
												if BD >= 125 then
													if BD == 126 then
														Z[E[t]] = M
													else
														q = M[t]
														Z[q], Z[q + 1] = E[t], P[t]
													end
												else
													Z[A[t]] = O[M[t]]
												end
											end
										end
									end
								end
							else
								if BD >= 174 then
									if BD < 186 then
										if BD < 180 then
											if BD < 177 then
												if BD >= 175 then
													if BD ~= 176 then
														Z[E[t]] = Z[A[t]] == Q[t]
													else
														Z[M[t]][D[t]] = P[t]
													end
												else
													a, U, j = H[6], H[9], H[8]
													C, H = H[5], H[7]
												end
											else
												if BD >= 178 then
													if BD == 179 then
														Z[A[t]] = Z[E[t]] + Z[M[t]]
													else
														Z[M[t]] = Z[A[t]]()
													end
												else
													t = if Z[E[t]] <= Z[M[t]] then t else A[t]
												end
											end
										else
											if BD < 183 then
												if BD >= 181 then
													if BD ~= 182 then
														Z[M[t]] = Z[E[t]] < Z[A[t]]
													else
														Z[E[t]] = M[t]
													end
												else
													t = if Z[M[t]] <= E[t] then t else A[t]
												end
											else
												if BD >= 184 then
													if BD ~= 185 then
														t = if P[t] < Z[M[t]] then t else E[t]
													else
														Z[A[t]] = p[Q[t]]
													end
												else
													Z[A[t]] = Z[M[t]] % Z[E[t]]
												end
											end
										end
									else
										if BD < 192 then
											if BD < 189 then
												if BD < 187 then
													Z[E[t]] = Z[A[t]](Q[t])
												elseif BD ~= 188 then
													if m then
														for I in V, m, nil do
															local tD = m[I]
															if tD then
																tD[4] = tD
																tD[5] = Z[I]
																tD[6] = 5
																m[I] = nil
															end
														end
													end
													if b then
														for I, tD in V, b, nil do
															local QD = tD[5]
															if b then
																tD = b[I]
																if tD then
																	local rD, DD = I + QD - 1, u(QD)
																	N(Z, I, rD, 1, DD)
																	tD[4] = DD
																	tD[6] = 1
																	b[I] = nil
																end
															end
														end
													end
													return D[t], Q[t]
												else
													if m then
														for I in V, m, nil do
															local tD = m[I]
															if tD then
																tD[4] = tD
																tD[5] = Z[I]
																tD[6] = 5
																m[I] = nil
															end
														end
													end
													if b then
														for I, tD in V, b, nil do
															local QD = tD[5]
															if b then
																tD = b[I]
																if tD then
																	local rD, DD = I + QD, u(QD)
																	N(Z, I, rD - 1, 1, DD)
																	tD[4] = DD
																	tD[6] = 1
																	b[I] = nil
																end
															end
														end
													end
													return Z[M[t]], P[t]
												end
											elseif BD >= 190 then
												if BD == 191 then
													Z[A[t]](D[t], Z[M[t]])
												else
													Z[A[t]] = Z[M[t]] // Z[E[t]]
												end
											else
												if m then
													for I in V, m, nil do
														local tD = m[I]
														if tD then
															tD[4] = tD
															tD[5] = Z[I]
															tD[6] = 5
															m[I] = nil
														end
													end
												end
												if b then
													for I, tD in V, b, nil do
														local QD = tD[5]
														if b then
															tD = b[I]
															if tD then
																local rD = u(QD)
																N(Z, I, I + QD - 1, 1, rD)
																tD[4] = rD
																tD[6] = 1
																b[I] = nil
															end
														end
													end
												end
												return Z[A[t]]()
											end
										else
											if BD < 195 then
												if BD >= 193 then
													if BD == 194 then
														Z[A[t]] = w(Z[M[t]], Z[E[t]])
													else
														z = Z[E[t]]
													end
												else
													Z[E[t]] = P[t] + Z[M[t]]
												end
											else
												if BD >= 197 then
													if BD ~= 198 then
														q = M[t]
														local I, tD, QD = a()
														if I then
															Z[q] = tD
															Z[q + 1] = QD
															t = E[t]
														else
															t = A[t]
														end
														X, n, G = I, tD, QD
													else
														q, X = E[t], Z[M[t]]
														Z[q + 1] = X
														Z[q] = X[P[t]]
													end
												else
													if BD ~= 196 then
														Z[E[t]] = c
													else
														q = O[E[t]]
														q[4][q[6]] = Q[t]
													end
												end
											end
										end
									end
								else
									if BD >= 161 then
										if BD >= 167 then
											if BD >= 170 then
												if BD >= 172 then
													if BD ~= 173 then
														q, X = E[t], A[t]
														n = { n = X - q + 1 }
														N(Z, q, X, 1, n)
														Z[M[t]] = n
													else
														Z[A[t]], Z[E[t]] = Z[M[t]]()
													end
												else
													if BD ~= 171 then
														Z[M[t]] = Z[A[t]] .. D[t]
													else
														if m then
															for I in V, m, nil do
																local tD = m[I]
																if tD then
																	tD[4] = tD
																	tD[5] = Z[I]
																	tD[6] = 5
																	m[I] = nil
																end
															end
														end
														if b then
															for I, tD in V, b, nil do
																local QD = tD[5]
																if b then
																	tD = b[I]
																	if tD then
																		local rD, DD = I + QD, u(QD)
																		N(Z, I, rD - 1, 1, DD)
																		tD[4] = DD
																		tD[6] = 1
																		b[I] = nil
																	end
																end
															end
														end
														return Z[E[t]](S(Z[A[t]], 1, Z[A[t]].n))
													end
												end
											else
												if BD >= 168 then
													if BD ~= 169 then
														p[P[t]][Q[t]] = Z[E[t]]
													else
														Z[A[t]] = l(Q[t], D[t])
													end
												else
													local I
													local tD, QD, rD = E[t], P[t], Q[t]
													local DD = rD[0]
													if DD then
														local PD = #DD / 3
														if PD > 0 then
															I = {}
															local iD, sD = m, b
															for AD = 1, PD, 1 do
																local PD = (AD - 1) * 3
																local ED, vD = DD[PD + 3], DD[PD + 2]
																if ED == 3 then
																	iD = iD or {}
																	local jD = iD[vD]
																	if jD then
																	else
																		jD = { [6] = vD, [4] = Z }
																		iD[vD] = jD
																	end
																	I[AD] = jD
																else
																	if ED == 0 then
																		I[AD] = Z[vD]
																	else
																		if ED == 2 then
																			I[AD] = O[vD]
																		else
																			if ED == 1 then
																				sD = sD or {}
																				local ED = sD[vD]
																				if ED then
																				else
																					ED =
																						{ [4] = Z, [5] = DD[PD + 1], [6] = vD }
																					sD[vD] = ED
																				end
																				I[AD] = ED
																			else
																			end
																		end
																	end
																end
															end
															m, b = iD, sD
														else
														end
													else
													end
													DD = rD[-2]
													rD[DD] = I
													local I = QD(S(rD, 1, rD[-1]))
													rD[DD] = nil
													Z[tD] = I
												end
											end
										else
											if BD < 164 then
												if BD < 162 then
													Z[E[t]] = Z[M[t]] + A[t]
												else
													if BD == 163 then
														local I, tD, QD =
															A[t], l(M[t], (w(l(z, (w(f(z, 29), 7))), 536870911))), B[6]
														local rD = l(QD[I], 231503553)
														QD[I] = rD
														I, QD = B[5], rD + 1
														rD = K(I, QD)
														local DD, PD
														if rD < 128 then
															DD, PD = rD, QD + 1
														else
															local iD = K(I, QD + 1)
															if iD < 128 then
																DD, PD = rD - 128 + iD * 128, QD + 2
															else
																local sD = K(I, QD + 2)
																if sD < 128 then
																	DD, PD =
																		rD - 128 + (iD - 128) * 16384 + sD * 128, QD + 3
																else
																	local AD = K(I, QD + 3)
																	DD, PD =
																		(rD - 128) * 2097152
																			+ (iD - 128) * 128
																			+ (sD - 128)
																			+ AD % 128 * 16384
																			+ (AD - AD % 128) * 2097152,
																		QD + 4
																end
															end
														end
														QD, rD = tD * 16843009, PD + DD
														local iD = rD - DD % 4
														for DD = PD, iD - 1, 4 do
															g(I, DD, (l(h(I, DD), QD)))
														end
														for QD = iD, rD - 1, 1 do
															x(I, QD, (l(K(I, QD), tD)))
														end
														A[t] = 125
														M[t] = 176
														E[t] = 177
														F[t] = 41
													else
														q, X, n = M[t], E[t], A[t]
														G = q + X
														Z[q] = y(Z[q](S(Z, q + 1, G)))
													end
												end
											else
												if BD < 165 then
													p[D[t]] = Q[t]
												elseif BD ~= 166 then
													Z[A[t]] = Z[M[t]] <= E[t]
												else
													if m then
														for I in V, m, nil do
															local tD = m[I]
															if tD then
																tD[4] = tD
																tD[5] = Z[I]
																tD[6] = 5
																m[I] = nil
															end
														end
													end
													if b then
														for I, tD in V, b, nil do
															local QD = tD[5]
															if b then
																tD = b[I]
																if tD then
																	local rD, DD = I + QD, u(QD)
																	N(Z, I, rD - 1, 1, DD)
																	tD[4] = DD
																	tD[6] = 1
																	b[I] = nil
																end
															end
														end
													end
													return Z[A[t]](Z[E[t]], S(Z[M[t]], 1, Z[M[t]].n))
												end
											end
										end
									else
										if BD >= 155 then
											if BD < 158 then
												if BD >= 156 then
													if BD ~= 157 then
														Z[A[t]] = Z[E[t]][Z[M[t]]]
													else
														q, X = E[t], Z[M[t]]
														Z[q + 1] = X
														Z[q] = X[P[t]]
														Z[E[t + 1]] = Z[A[t + 1]]
														Z[M[t + 2]] = D[t + 2]
														Z[E[t + 3]] = Z[A[t + 3]]
														q, X, n = A[t + 4], E[t + 4], M[t + 4]
														G, e, v = q + n - 1, q + X, y(Z[q](S(Z, q + 1, q + X)))
														N(v, 1, n, q, Z)
														t = t + 4
													end
												else
													if m then
														for I in V, m, nil do
															local tD = m[I]
															if tD then
																tD[4] = tD
																tD[5] = Z[I]
																tD[6] = 5
																m[I] = nil
															end
														end
													end
													if b then
														for I, tD in V, b, nil do
															local QD = tD[5]
															if b then
																tD = b[I]
																if tD then
																	local rD = u(QD)
																	N(Z, I, I + QD - 1, 1, rD)
																	tD[4] = rD
																	tD[6] = 1
																	b[I] = nil
																end
															end
														end
													end
													return Z[A[t]](Z[M[t]])
												end
											else
												if BD >= 159 then
													if BD ~= 160 then
														local I, tD, QD = A[t], Z[M[t]], E[t]
														local rD, DD = w(tD, 4294967295), w(QD, 4294967295)
														local QD, PD, iD, sD =
															w(rD, 65535), f(rD, 16), w(DD, 65535), f(DD, 16)
														tD = w(QD * iD + k(w(QD * sD + PD * iD, 65535), 16), 4294967295)
														iD = nil
														repeat
															PD = tD % 4294967296
															if PD ~= PD then
																iD = 0
																break
															end
															iD = PD - PD % 1
														until true
														Z[I] = iD
													else
														if m then
															for I in V, m, nil do
																local tD = m[I]
																if tD then
																	tD[4] = tD
																	tD[5] = Z[I]
																	tD[6] = 5
																	m[I] = nil
																end
															end
														end
														if b then
															for I, tD in V, b, nil do
																local QD = tD[5]
																if b then
																	tD = b[I]
																	if tD then
																		local rD, DD = I + QD - 1, u(QD)
																		N(Z, I, rD, 1, DD)
																		tD[4] = DD
																		tD[6] = 1
																		b[I] = nil
																	end
																end
															end
														end
														return Z[E[t]]
													end
												else
													p[P[t]] = Z[M[t]]
												end
											end
										else
											if BD >= 152 then
												if BD >= 153 then
													if BD == 154 then
														Z[A[t]] = Z[M[t]] * Z[E[t]]
													else
														t = if Z[M[t]] < E[t] then t else A[t]
													end
												else
													if m then
														for I in V, m, nil do
															local tD = m[I]
															if tD then
																tD[4] = tD
																tD[5] = Z[I]
																tD[6] = 5
																m[I] = nil
															end
														end
													end
													if b then
														for I, tD in V, b, nil do
															local QD = tD[5]
															if b then
																tD = b[I]
																if tD then
																	local rD, DD = I + QD, u(QD)
																	N(Z, I, rD - 1, 1, DD)
																	tD[4] = DD
																	tD[6] = 1
																	b[I] = nil
																end
															end
														end
													end
													return P[t]
												end
											else
												if BD < 150 then
													a += j
													q = if j <= 0 then a >= U else a <= U
													if q then
														Z[A[t]] = a
														t = E[t]
													else
														t = M[t]
													end
												else
													if BD == 151 then
														Z[E[t]] = M[t] * Z[A[t]]
													else
														Z[A[t]] = l(Z[M[t]], D[t])
													end
												end
											end
										end
									end
								end
							end
						end
						t = t + 1
					end
				else
					z, c, t, d = J, R, r, s
				end
				if d == 147 then
					while true do
						local r = M[t]
						if r < 100 then
							local s
							if r >= 50 then
								local J = n
								if r < 75 then
									if r >= 62 then
										if r < 68 then
											if r < 65 then
												if r < 63 then
													Z[E[t]] = Z[A[t]] == F[t]
												else
													if r == 64 then
														t = Z[E[t]]
													else
														X, q = E[t], F[t] + 1
														for R = 1, A[t], 1 do
															X = w(l(X, (k(X, 13))), 536870911)
															X = l(X, (f(X, 13)))
															X = w(l(X, (k(X, 14))), 536870911)
															E[q] = l(E[q], (w(f(X, 0), 127)))
															F[q] = l(F[q], (w(f(X, 7), 127)))
															A[q] = l(A[q], (w(f(X, 14), 127)))
															M[q] = l(M[q], (w(f(X, 21), 127)))
															q = q + 1
														end
														M[t] = 2
													end
												end
											else
												if r < 66 then
													q, X = F[t], Z[A[t]]
													Z[q + 1] = X
													Z[q] = X[D[t]]
												else
													if r ~= 67 then
														Z[A[t]] = E[t] - Z[F[t]]
													else
														t = if Z[A[t]] <= F[t] then t else E[t]
													end
												end
											end
										else
											if r >= 71 then
												if r >= 73 then
													if r == 74 then
														if m then
															local R = A[t]
															local I = m[R]
															if I then
																I[4] = I
																I[5] = Z[R]
																I[6] = 5
																m[R] = nil
															end
														end
													else
														Z[F[t]] = O[A[t]]
													end
												else
													if r == 72 then
														t = if D[t] <= Z[A[t]] then t else F[t]
													else
														q = A[t]
														Z[q], Z[q + 1] = Z[E[t]], _[t]
													end
												end
											else
												if r < 69 then
													q = Z[A[t]]
													Z[F[t]] = y(S(q, E[t], q.n))
												else
													if r ~= 70 then
														t = Z[F[t]]
													else
														Z[E[t]] = Z[F[t]] * Z[A[t]]
													end
												end
											end
										end
									else
										if r < 56 then
											if r < 53 then
												if r < 51 then
													if m then
														for R in V, m, nil do
															local I = m[R]
															if I then
																I[4] = I
																I[5] = Z[R]
																I[6] = 5
																m[R] = nil
															end
														end
													end
													if b then
														for R, I in V, b, nil do
															local BD = I[5]
															if b then
																I = b[R]
																if I then
																	local tD, QD = R + BD - 1, u(BD)
																	N(Z, R, tD, 1, QD)
																	I[4] = QD
																	I[6] = 1
																	b[R] = nil
																end
															end
														end
													end
													return
												elseif r == 52 then
													p[D[t]] = Z[A[t]]
												else
													X, q = (l(F[t], (w(l(z, (w(f(z, 29), 7))), 536870911)))), E[t] + 1
													for R = 1, A[t], 1 do
														X = w(l(X, (k(X, 13))), 536870911)
														X = l(X, (f(X, 13)))
														X = w(l(X, (k(X, 14))), 536870911)
														E[q] = l(E[q], (w(f(X, 0), 127)))
														F[q] = l(F[q], (w(f(X, 7), 127)))
														A[q] = l(A[q], (w(f(X, 14), 127)))
														M[q] = l(M[q], (w(f(X, 21), 127)))
														q = q + 1
													end
													M[t] = 2
												end
											else
												if r < 54 then
													if m then
														for R in V, m, nil do
															local I = m[R]
															if I then
																I[4] = I
																I[5] = Z[R]
																I[6] = 5
																m[R] = nil
															end
														end
													end
													if b then
														for R, I in V, b, nil do
															local BD = I[5]
															if b then
																I = b[R]
																if I then
																	local tD, QD = R + BD - 1, u(BD)
																	N(Z, R, tD, 1, QD)
																	I[4] = QD
																	I[6] = 1
																	b[R] = nil
																end
															end
														end
													end
													return Z[F[t]](Z[A[t]])
												elseif r ~= 55 then
													local R, I, BD = A[t], E[t], _[t]
													local tD, QD = w(I, 4294967295), w(BD, 4294967295)
													local I, rD, DD, PD =
														w(tD, 65535), f(tD, 16), w(QD, 65535), f(QD, 16)
													BD = w(I * DD + k(w(I * PD + rD * DD, 65535), 16), 4294967295)
													I = nil
													repeat
														QD = BD % 4294967296
														if QD ~= QD then
															I = 0
															break
														end
														I = QD - QD % 1
													until true
													Z[R] = I
												else
													a, U, j, C = H[6], H[9], H[8], H[5]
													H = H[7]
												end
											end
										else
											if r >= 59 then
												if r < 60 then
													Z[F[t]] = Z[E[t]] ~= Z[A[t]]
												else
													if r == 61 then
														q = O[F[t]]
														Z[A[t]] = q[4][q[6]]
													else
														local R, I, BD =
															E[t], l(F[t], (w(l(z, (w(f(z, 29), 7))), 536870911))), B[6]
														local tD = l(BD[R], 231503553)
														BD[R] = tD
														R, BD = B[5], tD + 1
														tD = K(R, BD)
														local QD, rD
														if tD < 128 then
															QD, rD = tD, BD + 1
														else
															local DD = K(R, BD + 1)
															if DD < 128 then
																QD, rD = tD - 128 + DD * 128, BD + 2
															else
																local PD = K(R, BD + 2)
																if PD < 128 then
																	QD, rD =
																		tD - 128 + (DD - 128) * 16384 + PD * 128, BD + 3
																else
																	local iD = K(R, BD + 3)
																	QD, rD =
																		(tD - 128) * 2097152
																			+ (DD - 128) * 128
																			+ (PD - 128)
																			+ iD % 128 * 16384
																			+ (iD - iD % 128) * 2097152,
																		BD + 4
																end
															end
														end
														BD, tD = I * 16843009, rD + QD
														local DD = tD - QD % 4
														for QD = rD, DD - 1, 4 do
															g(R, QD, (l(h(R, QD), BD)))
														end
														for BD = DD, tD - 1, 1 do
															x(R, BD, (l(K(R, BD), I)))
														end
														E[t] = 117
														F[t] = 33
														A[t] = 92
														M[t] = 2
													end
												end
											else
												if r >= 57 then
													if r == 58 then
														Z[E[t]] = _[t] .. Z[A[t]]
													else
														Z[F[t]] = w(Z[A[t]], Z[E[t]])
													end
												else
													Z[E[t]] = p[_[t]][Z[A[t]]]
												end
											end
										end
									end
								else
									if r < 87 then
										local R = X
										if r >= 81 then
											if r < 84 then
												if r < 82 then
													Z[F[t]] = W(Z[E[t]], P[t])
												else
													if r ~= 83 then
														s = H
														H, q = { [9] = U, [5] = C, [8] = j, [7] = s, [6] = a }, F[t]
														j, U = Z[q + 2] + 0, Z[q + 1] + 0
														a = Z[q] - j
														t = E[t]
													else
														q = O[E[t]]
														q[4][q[6]][Z[A[t]]] = _[t]
													end
												end
											else
												if r >= 85 then
													if r ~= 86 then
														t = if _[t] < Z[E[t]] then t else A[t]
													else
														Z[A[t]] = Z[F[t]] + Z[E[t]]
													end
												else
													Z[E[t]] = k(Z[A[t]], F[t])
												end
											end
										else
											local I = q
											if r < 78 then
												if r < 76 then
													Z[A[t]] = D[t] - Z[F[t]]
												elseif r == 77 then
													local BD, tD, QD = A[t], Z[F[t]], Z[E[t]]
													local rD, DD = w(tD, 4294967295), w(QD, 4294967295)
													local tD, QD, PD, iD =
														w(rD, 65535), f(rD, 16), w(DD, 65535), f(DD, 16)
													rD = w(tD * PD + k(w(tD * iD + QD * PD, 65535), 16), 4294967295)
													tD = nil
													repeat
														iD = rD % 4294967296
														if iD ~= iD then
															tD = 0
															break
														end
														tD = iD - iD % 1
													until true
													Z[BD] = tD
												else
													q = F[t]
													n = q + E[t]
													if m then
														for BD in V, m, nil do
															local tD = m[BD]
															if tD then
																tD[4] = tD
																tD[5] = Z[BD]
																tD[6] = 5
																m[BD] = nil
															end
														end
													end
													if b then
														for BD, tD in V, b, nil do
															local QD = tD[5]
															if b then
																tD = b[BD]
																if tD then
																	local rD = u(QD)
																	N(Z, BD, BD + QD - 1, 1, rD)
																	tD[4] = rD
																	tD[6] = 1
																	b[BD] = nil
																end
															end
														end
													end
													return Z[q](S(Z, q + 1, n))
												end
											elseif r < 79 then
												if m then
													for BD in V, m, nil do
														local tD = m[BD]
														if tD then
															tD[4] = tD
															tD[5] = Z[BD]
															tD[6] = 5
															m[BD] = nil
														end
													end
												end
												if b then
													for BD, tD in V, b, nil do
														local QD = tD[5]
														if b then
															tD = b[BD]
															if tD then
																local rD = u(QD)
																N(Z, BD, BD + QD - 1, 1, rD)
																tD[4] = rD
																tD[6] = 1
																b[BD] = nil
															end
														end
													end
												end
												return Z[E[t]], _[t]
											elseif r == 80 then
												Z[A[t]] = Z[F[t]] == D[t]
											else
												Z[F[t]] = Z[E[t]] >= Z[A[t]]
											end
											q = I
										end
										X = R
									else
										if r >= 93 then
											if r >= 96 then
												if r < 98 then
													if r ~= 97 then
														t = if Z[F[t]] then A[t] else E[t]
													else
														Z[A[t]]()
													end
												else
													if r ~= 99 then
														if m then
															for R in V, m, nil do
																local I = m[R]
																if I then
																	I[4] = I
																	I[5] = Z[R]
																	I[6] = 5
																	m[R] = nil
																end
															end
														end
														if b then
															for R, I in V, b, nil do
																local BD = I[5]
																if b then
																	I = b[R]
																	if I then
																		local tD, QD = R + BD - 1, u(BD)
																		N(Z, R, tD, 1, QD)
																		I[4] = QD
																		I[6] = 1
																		b[R] = nil
																	end
																end
															end
														end
														return Z[A[t]]()
													else
														O[F[t]][D[t]] = Z[A[t]]
													end
												end
											else
												if r >= 94 then
													if r == 95 then
														q = O[A[t]]
														q[4][q[6]] = D[t]
													else
														t = if Z[F[t]] then A[t] else E[t]
													end
												else
													Z[A[t]] = Z[F[t]] / D[t]
												end
											end
										else
											if r < 90 then
												if r < 88 then
													Z[A[t]][_[t]] = D[t]
												elseif r == 89 then
													O[F[t]][D[t]] = A[t]
												else
													Z[A[t]](Z[E[t]], S(Z[F[t]], 1, Z[F[t]].n))
												end
											else
												if r >= 91 then
													if r ~= 92 then
														Z[F[t]] = Z[A[t]] .. Z[E[t]]
													else
														X, q =
															(l(F[t], (w(l(c, (w(f(c, 29), 7))), 536870911)))), E[t] + 1
														for R = 1, A[t], 1 do
															X = w(l(X, (k(X, 13))), 536870911)
															X = l(X, (f(X, 13)))
															X = w(l(X, (k(X, 14))), 536870911)
															E[q] = l(E[q], (w(f(X, 0), 127)))
															F[q] = l(F[q], (w(f(X, 7), 127)))
															A[q] = l(A[q], (w(f(X, 14), 127)))
															M[q] = l(M[q], (w(f(X, 21), 127)))
															q = q + 1
														end
														M[t] = 2
													end
												else
													Z[A[t]](D[t])
												end
											end
										end
									end
								end
								n = J
							else
								if r < 25 then
									if r >= 12 then
										if r >= 18 then
											if r < 21 then
												if r < 19 then
													q = A[t]
													X, n, G, e = Z[q], Z[q + 1], Z[q + 2], Z[q + 3]
													Z[q] = X(n, G, e)
												else
													if r == 20 then
														if m then
															for J in V, m, nil do
																local R = m[J]
																if R then
																	R[4] = R
																	R[5] = Z[J]
																	R[6] = 5
																	m[J] = nil
																end
															end
														end
														if b then
															for J, R in V, b, nil do
																local I = R[5]
																if b then
																	R = b[J]
																	if R then
																		local BD, tD = J + I - 1, u(I)
																		N(Z, J, BD, 1, tD)
																		R[4] = tD
																		R[6] = 1
																		b[J] = nil
																	end
																end
															end
														end
														return S(Z[A[t]], 1, Z[A[t]].n)
													else
														Z[E[t]][F[t]] = Z[A[t]]
													end
												end
											else
												if r >= 23 then
													if r == 24 then
														Z[E[t]] = Z[F[t]]
													else
														Z[E[t]] = Z[F[t]] - Z[A[t]]
													end
												elseif r == 22 then
													Z[E[t]] = Z[F[t]] / A[t]
												else
													Z[E[t]][Z[F[t]]] = P[t]
												end
											end
										else
											if r >= 15 then
												if r < 16 then
													Z[E[t]] = Z[F[t]] > A[t]
												else
													if r == 17 then
														q = F[t]
														Z[q], Z[q + 1] = E[t], P[t]
													else
														Z[F[t]][Z[E[t]]] = Z[A[t]]
													end
												end
											else
												if r >= 13 then
													if r ~= 14 then
														Z[E[t]] = Z[A[t]] - F[t]
													else
														q = A[t]
														Z[q], Z[q + 1] = D[t], Z[F[t]]
													end
												else
													Z[F[t]] = E[t] + Z[A[t]]
												end
											end
										end
									else
										if r < 6 then
											if r >= 3 then
												if r >= 4 then
													if r == 5 then
														q = E[t]
														Z[q], Z[q + 1] = Z[A[t]], F[t]
													else
														Z[F[t]] = w(Z[A[t]], D[t])
													end
												else
													t = if Z[F[t]] < E[t] then t else A[t]
												end
											else
												if r >= 1 then
													t = if r == 2 then t else if Z[E[t]] <= Z[F[t]] then t else A[t]
												else
													q = A[t]
													X, n, G = Z[q], Z[q + 1], Z[q + 2]
													Z[q] = X(n, G)
												end
											end
										else
											if r < 9 then
												if r < 7 then
													Z[E[t]] = P[t]
												else
													if r == 8 then
														t = if Z[F[t]] ~= Z[A[t]] then E[t] else t
													else
														Z[E[t]] = Z[F[t]]
														Z[E[t + 1]] = P[t + 1]
														Z[E[t + 2]] = Z[F[t + 2]]
														q = A[t + 3]
														X, n, G = Z[q], Z[q + 1], Z[q + 2]
														Z[q] = X(n, G)
														t = t + 3
													end
												end
											else
												if r >= 10 then
													if r ~= 11 then
														Z[F[t]] = Z[E[t]] > Z[A[t]]
													else
														q = O[E[t]]
														Z[A[t]] = q[4][q[6]][Z[F[t]]]
													end
												else
													O[E[t]][Z[A[t]]] = _[t]
												end
											end
										end
									end
								else
									if r >= 37 then
										if r >= 43 then
											if r >= 46 then
												if r >= 48 then
													if r ~= 49 then
														Z[A[t]] = _[t] + Z[E[t]]
													else
														Z[A[t]][_[t]] = E[t]
													end
												elseif r ~= 47 then
													Z[A[t]] = Z[E[t]](S(Z[F[t]], 1, Z[F[t]].n))
												else
													Z[F[t]] = not (Z[A[t]] < E[t])
												end
											elseif r >= 44 then
												if r ~= 45 then
													Z[F[t]] = Z[A[t]] ~= D[t]
												else
													Z[F[t]] = l(Z[A[t]], Z[E[t]])
												end
											else
												Z[F[t]] = Z[E[t]] == Z[A[t]]
											end
										else
											if r >= 40 then
												if r < 41 then
													q, X, n, G =
														A[t], E[t], l(c, w(f(c, 14), 262143), (w(f(c, 28), 15))), F[t]
													e = X < 16384 and 7 or (X < 2097152 and 14 or 21)
													v, Y = w(X, k(1, e) - 1), f(X, e)
													M[t] = l(Y, 86, (w(f(n, 21), 127)))
													A[t] = l(q, 34, (w(f(n, 14), 127)))
													E[t] = l(v, 29, (w(n, 127)))
													F[t] = l(G, 67, (w(f(n, 7), 127)))
													t = t - 1
												else
													if r ~= 42 then
														Z[E[t]] = TD(Z[F[t]])
													else
														t = if Z[A[t]] ~= E[t] then F[t] else t
													end
												end
											else
												if r >= 38 then
													if r ~= 39 then
														Z[F[t]] = Z[A[t]] * E[t]
													else
														q = A[t]
														Z[q], Z[q + 1] = E[t], Z[F[t]]
													end
												else
													Z[A[t]] = l(Z[F[t]], E[t])
												end
											end
										end
									else
										if r >= 31 then
											if r >= 34 then
												if r < 35 then
													Z[F[t]] = z
												else
													if r == 36 then
														q = O[A[t]]
														q[4][q[6]] = Z[E[t]]
													else
														Z[A[t]] = Z[F[t]] + E[t]
													end
												end
											else
												if r < 32 then
													Z[F[t]] = E
												elseif r ~= 33 then
													if m then
														for J in V, m, nil do
															local R = m[J]
															if R then
																R[4] = R
																R[5] = Z[J]
																R[6] = 5
																m[J] = nil
															end
														end
													end
													if b then
														for J, R in V, b, nil do
															local I = R[5]
															if b then
																R = b[J]
																if R then
																	local BD = u(I)
																	N(Z, J, J + I - 1, 1, BD)
																	R[4] = BD
																	R[6] = 1
																	b[J] = nil
																end
															end
														end
													end
													return Z[E[t]](S(Z[F[t]], 1, Z[F[t]].n))
												else
													Z[A[t]] = O[E[t]][_[t]]
												end
											end
										else
											if r < 28 then
												if r >= 26 then
													if r == 27 then
														q = A[t]
														local J, R, I = a()
														if J then
															Z[q] = R
															Z[q + 1] = I
															t = E[t]
														else
															t = F[t]
														end
														X, n, G = J, R, I
													else
														Z[F[t]] = Z[A[t]] <= E[t]
													end
												else
													s = H
													H, q, X =
														{ [9] = U, [5] = C, [8] = j, [7] = s, [6] = a }, A[t], FD(MD)
													X(T, Z[q], Z[q + 1], Z[q + 2])
													C = E[t]
													t, a = F[t], X
												end
											else
												if r < 29 then
													if m then
														local s = A[t]
														local J = m[s]
														if J then
															J[4] = J
															J[5] = Z[s]
															J[6] = 5
															m[s] = nil
														end
														J = F[t]
														s = m[J]
														if s then
															s[4] = s
															s[5] = Z[J]
															s[6] = 5
															m[J] = nil
														end
													end
												elseif r ~= 30 then
													Z[A[t]] = -Z[E[t]]
												else
													Z[E[t]] = Z[A[t]] // Z[F[t]]
												end
											end
										end
									end
								end
							end
						else
							if r >= 150 then
								if r < 175 then
									if r < 162 then
										if r >= 156 then
											if r < 159 then
												if r < 157 then
													q = O[F[t]]
													q[4][q[6]][D[t]] = A[t]
												else
													if r == 158 then
														O[F[t]][D[t]] = P[t]
													else
														Z[F[t]] = W(Z[E[t]], Z[A[t]])
													end
												end
											else
												if r < 160 then
													q, X, n = F[t], A[t], E[t]
													G, e, v = q + n - 1, q + X, y(Z[q](S(Z, q + 1, q + X)))
													N(v, 1, n, q, Z)
												else
													if r ~= 161 then
														Z[F[t]] = A
													else
														local s, J, R = F[t], D[t], Z[A[t]]
														local I, BD = w(J, 4294967295), w(R, 4294967295)
														local R, tD, QD, rD =
															w(I, 65535), f(I, 16), w(BD, 65535), f(BD, 16)
														BD = w(R * QD + k(w(R * rD + tD * QD, 65535), 16), 4294967295)
														QD = nil
														repeat
															J = BD % 4294967296
															if J ~= J then
																QD = 0
																break
															end
															QD = J - J % 1
														until true
														Z[s] = QD
													end
												end
											end
										else
											if r >= 153 then
												if r >= 154 then
													if r ~= 155 then
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I, BD = s + R, u(R)
																		N(Z, s, I - 1, 1, BD)
																		J[4] = BD
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[A[t]]
													else
														Z[E[t]][_[t]] = Z[A[t]]
													end
												else
													Z[E[t]] = Z[F[t]] > P[t]
												end
											else
												if r < 151 then
													q, X, n = E[t], A[t], F[t]
													G, e = Z[q], q + X
													v = Z[e]
													N(Z, q + 1, e - 1, n + 1, G)
													N(v, 1, v.n, n + X, G)
												else
													if r ~= 152 then
														Z[E[t]] = Z[A[t]] - _[t]
													else
														Z[F[t]] = y(Z[A[t]](Z[E[t]]))
													end
												end
											end
										end
									else
										if r < 168 then
											if r >= 165 then
												if r < 166 then
													Z[F[t]] = Z[E[t]] % A[t]
												else
													if r == 167 then
														Z[A[t]] = T[F[t]]
													else
														t = E[t]
													end
												end
											else
												if r < 163 then
													q, X, n = A[t], F[t], E[t]
													G = Z[q]
													N(Z, q + 1, q + X, n + 1, G)
												else
													if r == 164 then
														Z[A[t]] = Z[F[t]] < E[t]
													else
														Z[F[t]] = Z[A[t]](Z[E[t]])
													end
												end
											end
										else
											if r < 171 then
												if r >= 169 then
													if r ~= 170 then
														Z[E[t]] = Z[F[t]] ~= A[t]
													else
														Z[A[t]] = Z[F[t]] .. D[t]
													end
												else
													Z[F[t]] = O[E[t]][Z[A[t]]]
												end
											else
												if r >= 173 then
													if r ~= 174 then
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I = u(R)
																		N(Z, s, s + R - 1, 1, I)
																		J[4] = I
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return P[t]
													else
														Z[A[t]] = Z[E[t]](_[t])
													end
												else
													if r ~= 172 then
														q, X, n, G =
															F[t],
															l(c, w(f(c, 14), 262143), (w(f(c, 28), 15))),
															E[t],
															A[t]
														e = q < 2097152 and 7 or 14
														v, Y = w(q, k(1, e) - 1), f(q, e)
														A[t] = l(G, 59, (w(f(X, 14), 127)))
														E[t] = l(n, 99, (w(X, 127)))
														M[t] = l(Y, 45, (w(f(X, 21), 127)))
														F[t] = l(v, 11, (w(f(X, 7), 127)))
														t = t - 1
													else
														Z[A[t]] = c
													end
												end
											end
										end
									end
								else
									if r >= 187 then
										if r < 193 then
											if r < 190 then
												if r >= 188 then
													if r == 189 then
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I, BD = s + R - 1, u(R)
																		N(Z, s, I, 1, BD)
																		J[4] = BD
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return P[t], _[t]
													else
														Z[F[t]] = not (P[t] <= Z[E[t]])
													end
												else
													local s, J, R = F[t], P[t], D[t]
													local I, BD = w(J, 4294967295), w(R, 4294967295)
													local J, R, tD, QD = w(I, 65535), f(I, 16), w(BD, 65535), f(BD, 16)
													BD = w(J * tD + k(w(J * QD + R * tD, 65535), 16), 4294967295)
													I = nil
													repeat
														J = BD % 4294967296
														if J ~= J then
															I = 0
															break
														end
														I = J - J % 1
													until true
													Z[s] = I
												end
											else
												if r < 191 then
													q = O[A[t]]
													Z[E[t]] = q[4][q[6]][_[t]]
												else
													if r ~= 192 then
														Z[E[t]] = Z[A[t]]()
													else
														local s
														local J, R, I = A[t], D[t], _[t]
														local BD = I[0]
														if BD then
															local tD = #BD / 3
															if tD > 0 then
																s = {}
																local QD, rD = m, b
																for DD = 1, tD, 1 do
																	local tD = (DD - 1) * 3
																	local PD, iD = BD[tD + 3], BD[tD + 2]
																	if PD == 3 then
																		QD = QD or {}
																		local sD = QD[iD]
																		if sD then
																		else
																			sD = { [6] = iD, [4] = Z }
																			QD[iD] = sD
																		end
																		s[DD] = sD
																	else
																		if PD == 0 then
																			s[DD] = Z[iD]
																		else
																			if PD == 2 then
																				s[DD] = O[iD]
																			else
																				if PD == 1 then
																					rD = rD or {}
																					local PD = rD[iD]
																					if PD then
																					else
																						PD = {
																							[4] = Z,
																							[5] = BD[tD + 1],
																							[6] = iD,
																						}
																						rD[iD] = PD
																					end
																					s[DD] = PD
																				else
																				end
																			end
																		end
																	end
																end
																m, b = QD, rD
															else
															end
														else
														end
														BD = I[-2]
														I[BD] = s
														local s = R(S(I, 1, I[-1]))
														I[BD] = nil
														Z[J] = s
													end
												end
											end
										else
											if r < 196 then
												if r >= 194 then
													if r == 195 then
														Z[E[t]](S(Z[A[t]], 1, Z[A[t]].n))
													else
														Z[F[t]](P[t], Z[E[t]])
													end
												else
													Z[F[t]](Z[E[t]], Z[A[t]])
												end
											else
												if r < 198 then
													if r == 197 then
														local s, J, R =
															E[t], l(F[t], (w(l(c, (w(f(c, 29), 7))), 536870911))), B[6]
														local I = l(R[s], 231503553)
														R[s] = I
														R, s = B[5], I + 1
														I = K(R, s)
														local BD, tD
														if I < 128 then
															BD, tD = I, s + 1
														else
															local QD = K(R, s + 1)
															if QD < 128 then
																BD, tD = I - 128 + QD * 128, s + 2
															else
																local rD = K(R, s + 2)
																if rD < 128 then
																	BD, tD =
																		I - 128 + (QD - 128) * 16384 + rD * 128, s + 3
																else
																	local DD = K(R, s + 3)
																	BD, tD =
																		(I - 128) * 2097152
																			+ (QD - 128) * 128
																			+ (rD - 128)
																			+ DD % 128 * 16384
																			+ (DD - DD % 128) * 2097152,
																		s + 4
																end
															end
														end
														s, I = J * 16843009, tD + BD
														local QD = I - BD % 4
														for BD = tD, QD - 1, 4 do
															g(R, BD, (l(h(R, BD), s)))
														end
														for s = QD, I - 1, 1 do
															x(R, s, (l(K(R, s), J)))
														end
														E[t] = 121
														F[t] = 46
														A[t] = 244
														M[t] = 2
													else
														Z[F[t]](Z[E[t]], P[t])
													end
												else
													if r ~= 199 then
														Z[E[t]] = Z[F[t]] / Z[A[t]]
													else
														t = if Z[E[t]] < Z[F[t]] then t else A[t]
													end
												end
											end
										end
									else
										if r < 181 then
											if r >= 178 then
												if r < 179 then
													t = if Z[A[t]] ~= D[t] then F[t] else t
												else
													if r == 180 then
														Z[A[t]](_[t], D[t])
													else
														q = F[t]
														Z[q], Z[q + 1] = Z[A[t]], Z[E[t]]
													end
												end
											else
												if r >= 176 then
													if r == 177 then
														q = E[t]
														Z[q], Z[q + 1] = F[t], A[t]
													else
														Z[E[t]] = W(Z[A[t]], F[t])
													end
												else
													Z[A[t]](Z[E[t]])
												end
											end
										else
											if r < 184 then
												if r < 182 then
													q = A[t]
													Z[q], Z[q + 1] = D[t], F[t]
												else
													if r ~= 183 then
														Z[F[t]][A[t]] = D[t]
													else
														p[P[t]] = _[t]
													end
												end
											else
												if r >= 185 then
													if r ~= 186 then
														Z[A[t]] = Z[F[t]] < D[t]
													else
														q, X = F[t], Z[A[t]]
														Z[q + 1] = X
														Z[q] = X[D[t]]
														Z[E[t + 1]] = Z[F[t + 1]]
														Z[E[t + 2]] = P[t + 2]
														Z[E[t + 3]] = Z[F[t + 3]]
														q = A[t + 4]
														X, n, G = Z[q], Z[q + 1], Z[q + 2]
														Z[q] = X(n, G)
														t = t + 4
													end
												else
													Z[A[t]] = F
												end
											end
										end
									end
								end
							else
								if r < 125 then
									if r >= 112 then
										if r >= 118 then
											if r < 121 then
												if r < 119 then
													c = Z[E[t]]
												else
													if r == 120 then
														z = Z[A[t]]
													else
														a += j
														q = if j <= 0 then a >= U else a <= U
														if q then
															Z[E[t]] = a
															t = A[t]
														else
															t = F[t]
														end
													end
												end
											else
												if r < 123 then
													t = if r == 122
														then if _[t] ~= Z[A[t]] then E[t] else t
														else if Z[E[t]] < _[t] then t else A[t]
												else
													if r == 124 then
														Z[A[t]] = Z[F[t]] < Z[E[t]]
													else
														Z[F[t]] = Z[A[t]][Z[E[t]]]
													end
												end
											end
										else
											if r >= 115 then
												if r >= 116 then
													if r == 117 then
														Z[E[t]] = p[P[t]]
													else
														q, X = F[t], Z[A[t]]
														Z[q + 1] = X
														Z[q] = X[D[t]]
														Z[E[t + 1]] = Z[F[t + 1]]
														Z[E[t + 2]] = P[t + 2]
														Z[E[t + 3]] = Z[F[t + 3]]
														t = t + 3
													end
												else
													Z[E[t]] = {}
												end
											else
												if r >= 113 then
													if r == 114 then
														Z[F[t]] = not Z[E[t]]
													else
														Z[E[t]] = w(Z[A[t]], F[t])
													end
												else
													Z[A[t]] = Z[F[t]] * D[t]
												end
											end
										end
									else
										if r >= 106 then
											if r >= 109 then
												if r >= 110 then
													if r ~= 111 then
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I, BD = s + R - 1, u(R)
																		N(Z, s, I, 1, BD)
																		J[4] = BD
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[F[t]], Z[A[t]], Z[E[t]]
													else
														Z[A[t]] = Z[E[t]] >= _[t]
													end
												else
													Z[A[t]] = Z[F[t]] % Z[E[t]]
												end
											else
												if r >= 107 then
													if r ~= 108 then
														q, X, n = E[t], F[t], A[t]
														G = q + X
														e = Z[G]
														v = e.n
														Y = X + v - 1
														e.n = Y
														N(e, 1, v, X, e)
														N(Z, q + 1, G - 1, 1, e)
														Z[q] = y(Z[q](S(e, 1, e.n)))
													else
														Z[A[t]] = Z[E[t]] + _[t]
													end
												else
													Z[A[t]] = f(Z[F[t]], E[t])
												end
											end
										else
											if r >= 103 then
												if r >= 104 then
													if r ~= 105 then
														Z[E[t]] = Z[A[t]] >= F[t]
													else
														t = if E[t] < Z[A[t]] then t else F[t]
													end
												else
													if m then
														for s in V, m, nil do
															local J = m[s]
															if J then
																J[4] = J
																J[5] = Z[s]
																J[6] = 5
																m[s] = nil
															end
														end
													end
													if b then
														for s, J in V, b, nil do
															local R = J[5]
															if b then
																J = b[s]
																if J then
																	local I, BD = s + R - 1, u(R)
																	N(Z, s, I, 1, BD)
																	J[4] = BD
																	J[6] = 1
																	b[s] = nil
																end
															end
														end
													end
													return Z[F[t]](Z[A[t]], D[t])
												end
											else
												if r < 101 then
													Z[F[t]](P[t], S(Z[E[t]], 1, Z[E[t]].n))
												elseif r ~= 102 then
													Z[F[t]] = Z[E[t]][P[t]]
												else
													Z[E[t]] = p[_[t]][P[t]]
												end
											end
										end
									end
								else
									if r < 137 then
										local s = t
										if r < 131 then
											if r < 128 then
												if r < 126 then
													p[P[s]][D[s]] = _[s]
												else
													if r == 127 then
														q = F[s]
														Z[q], Z[q + 1] = D[s], P[s]
													else
														Z[E[s]] = l(Z[A[s]], _[s])
													end
												end
											else
												if r >= 129 then
													if r ~= 130 then
														Z[F[s]] = Z[E[s]] // A[s]
													else
														Z[A[s]] = M
													end
												else
													q, X, n = A[s], E[s], F[s]
													G = q + X
													Z[q] = y(Z[q](S(Z, q + 1, G)))
												end
											end
										else
											if r >= 134 then
												if r >= 135 then
													if r == 136 then
														q, X, n = F[s], A[s], E[s]
														G, e = q + n - 1, q + X
														v = Z[e]
														Y = v.n
														o = X + Y - 1
														v.n = o
														N(v, 1, Y, X, v)
														N(Z, q + 1, e - 1, 1, v)
														L = y(Z[q](S(v, 1, v.n)))
														N(L, 1, n, q, Z)
													else
														Z[F[s]] = Z[A[s]][E[s]]
													end
												else
													d = E[s]
													t = F[s] + 1
													break
												end
											else
												if r >= 132 then
													if r == 133 then
														Z[F[s]] = #Z[A[s]]
													elseif m then
														local J = E[s]
														local R = m[J]
														if R then
															R[4] = R
															R[5] = Z[J]
															R[6] = 5
															m[J] = nil
														end
														J = F[s]
														R = m[J]
														if R then
															R[4] = R
															R[5] = Z[J]
															R[6] = 5
															m[J] = nil
														end
														R = A[s]
														J = m[R]
														if J then
															J[4] = J
															J[5] = Z[R]
															J[6] = 5
															m[R] = nil
														end
													end
												else
													Z[A[s]] = F[s]
												end
											end
										end
										t = s
									else
										if r >= 143 then
											if r >= 146 then
												if r < 148 then
													if r ~= 147 then
														q = E[t]
														local s, J = a()
														if s then
															Z[q] = J
															t = F[t]
														else
															t = A[t]
														end
														X, n = s, J
													else
														local s, J, R = A[t], F[t], Z[E[t]]
														local I, BD = w(J, 4294967295), w(R, 4294967295)
														local R, tD, QD, rD =
															w(I, 65535), f(I, 16), w(BD, 65535), f(BD, 16)
														J = w(R * QD + k(w(R * rD + tD * QD, 65535), 16), 4294967295)
														I = nil
														repeat
															QD = J % 4294967296
															if QD ~= QD then
																I = 0
																break
															end
															I = QD - QD % 1
														until true
														Z[s] = I
													end
												else
													if r == 149 then
														q = O[E[t]]
														q[4][q[6]][Z[A[t]]] = Z[F[t]]
													else
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I, BD = s + R - 1, u(R)
																		N(Z, s, I, 1, BD)
																		J[4] = BD
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[F[t]], Z[E[t]]
													end
												end
											else
												if r < 144 then
													local s, J, R = E[t], Z[F[t]]
													repeat
														local I = J % 4294967296
														if I ~= I then
															R = 0
															break
														end
														R = I - I % 1
													until true
													Z[s] = R
												elseif r == 145 then
													local s, J, R = F[t], A[t], B[6]
													local I = l(R[s], 231503553)
													R[s] = I
													s, R = B[5], I + 1
													I = K(s, R)
													local BD, tD
													if I < 128 then
														BD, tD = I, R + 1
													else
														local QD = K(s, R + 1)
														if QD < 128 then
															BD, tD = I - 128 + QD * 128, R + 2
														else
															local rD = K(s, R + 2)
															if rD < 128 then
																BD, tD = I - 128 + (QD - 128) * 16384 + rD * 128, R + 3
															else
																local DD = K(s, R + 3)
																BD, tD =
																	(I - 128) * 2097152
																		+ (QD - 128) * 128
																		+ (rD - 128)
																		+ DD % 128 * 16384
																		+ (DD - DD % 128) * 2097152,
																	R + 4
															end
														end
													end
													R, I = J * 16843009, tD + BD
													local QD = I - BD % 4
													for BD = tD, QD - 1, 4 do
														g(s, BD, (l(h(s, BD), R)))
													end
													for R = QD, I - 1, 1 do
														x(s, R, (l(K(s, R), J)))
													end
													F[t] = 160
													A[t] = 64
													E[t] = 37
													M[t] = 2
												else
													local s, J, R = E[t], Z[F[t]], A[t]
													local I, BD = w(J, 4294967295), w(R, 4294967295)
													local R, tD, QD, rD = w(I, 65535), f(I, 16), w(BD, 65535), f(BD, 16)
													J = w(R * QD + k(w(R * rD + tD * QD, 65535), 16), 4294967295)
													BD = nil
													repeat
														QD = J % 4294967296
														if QD ~= QD then
															BD = 0
															break
														end
														BD = QD - QD % 1
													until true
													Z[s] = BD
												end
											end
										else
											if r < 140 then
												if r < 138 then
													Z[F[t]] = y(Z[A[t]]())
												elseif r ~= 139 then
													p[P[t]][Z[E[t]]] = Z[F[t]]
												else
													Z[F[t]] = B
												end
											else
												if r < 141 then
													Z[F[t]] = E[t] * Z[A[t]]
												else
													if r == 142 then
														q = O[E[t]]
														q[4][q[6]][P[t]] = _[t]
													else
														t = if F[t] <= Z[A[t]] then t else E[t]
													end
												end
											end
										end
									end
								end
							end
						end
						t = t + 1
					end
				else
				end
				if d == 39 then
					while true do
						local r, s = E[t]
						if r < 112 then
							if r < 56 then
								if r < 28 then
									if r >= 14 then
										if r >= 21 then
											if r >= 24 then
												if r < 26 then
													t = if r == 25 then if Z[M[t]] ~= Z[A[t]] then F[t] else t else t
												else
													if r == 27 then
														Z[F[t]] = W(Z[M[t]], P[t])
													else
														Z[F[t]] = Z[A[t]] * M[t]
													end
												end
											else
												if r >= 22 then
													if r == 23 then
														q = O[F[t]]
														q[4][q[6]][Q[t]] = A[t]
													else
														Z[A[t]] = u(M[t])
													end
												else
													Z[F[t]] = Z[A[t]] <= M[t]
												end
											end
										else
											if r >= 17 then
												if r < 19 then
													if r ~= 18 then
														q = O[M[t]]
														q[4][q[6]] = P[t]
													else
														q, X = F[t], Z[M[t]]
														Z[q + 1] = X
														Z[q] = X[P[t]]
														Z[A[t + 1]] = Z[F[t + 1]]
														Z[A[t + 2]] = _[t + 2]
														Z[A[t + 3]] = Z[F[t + 3]]
														q = A[t + 4]
														X, n, G = Z[q], Z[q + 1], Z[q + 2]
														Z[q] = X(n, G)
														t = t + 4
													end
												else
													if r ~= 20 then
														if m then
															for J in V, m, nil do
																local R = m[J]
																if R then
																	R[4] = R
																	R[5] = Z[J]
																	R[6] = 5
																	m[J] = nil
																end
															end
														end
														if b then
															for J, R in V, b, nil do
																local I = R[5]
																if b then
																	R = b[J]
																	if R then
																		local BD = u(I)
																		N(Z, J, J + I - 1, 1, BD)
																		R[4] = BD
																		R[6] = 1
																		b[J] = nil
																	end
																end
															end
														end
														return Z[A[t]], Z[F[t]]
													else
														q, X, n, G =
															M[t],
															A[t],
															F[t],
															l(c, w(f(c, 14), 262143), (w(f(c, 28), 15)))
														e = n < 16384 and 7 or (n < 2097152 and 14 or 21)
														v, Y = w(n, k(1, e) - 1), f(n, e)
														E[t] = l(Y, 91, (w(f(G, 21), 127)))
														F[t] = l(v, 2, (w(f(G, 7), 127)))
														A[t] = l(X, 114, (w(G, 127)))
														M[t] = l(q, 30, (w(f(G, 14), 127)))
														t -= 1
													end
												end
											else
												if r < 15 then
													Z[F[t]] = Q[t] + P[t]
												else
													if r == 16 then
														Z[F[t]] = A[t] - Z[M[t]]
													else
														t = if Z[M[t]] <= P[t] then t else F[t]
													end
												end
											end
										end
									else
										if r >= 7 then
											if r >= 10 then
												if r >= 12 then
													if r == 13 then
														t = if Z[M[t]] < A[t] then t else F[t]
													else
														Z[A[t]] = Z[M[t]] <= Z[F[t]]
													end
												else
													if r == 11 then
														Z[A[t]] = Z[F[t]] >= Q[t]
													else
														Z[M[t]] = _[t] + Z[A[t]]
													end
												end
											else
												if r >= 8 then
													if r == 9 then
														local J, R, I = F[t], A[t], Q[t]
														local BD, tD = w(R, 4294967295), w(I, 4294967295)
														local I, QD, rD, DD =
															w(BD, 65535), f(BD, 16), w(tD, 65535), f(tD, 16)
														R = w(I * rD + k(w(I * DD + QD * rD, 65535), 16), 4294967295)
														BD = nil
														repeat
															I = R % 4294967296
															if I ~= I then
																BD = 0
																break
															end
															BD = I - I % 1
														until true
														Z[J] = BD
													else
														if m then
															for J in V, m, nil do
																local R = m[J]
																if R then
																	R[4] = R
																	R[5] = Z[J]
																	R[6] = 5
																	m[J] = nil
																end
															end
														end
														if b then
															for J, R in V, b, nil do
																local I = R[5]
																if b then
																	R = b[J]
																	if R then
																		local BD, tD = J + I, u(I)
																		N(Z, J, BD - 1, 1, tD)
																		R[4] = tD
																		R[6] = 1
																		b[J] = nil
																	end
																end
															end
														end
														return Z[A[t]]()
													end
												else
													if m then
														for J in V, m, nil do
															local R = m[J]
															if R then
																R[4] = R
																R[5] = Z[J]
																R[6] = 5
																m[J] = nil
															end
														end
													end
													if b then
														for J, R in V, b, nil do
															local I = R[5]
															if b then
																R = b[J]
																if R then
																	local BD = u(I)
																	N(Z, J, J + I - 1, 1, BD)
																	R[4] = BD
																	R[6] = 1
																	b[J] = nil
																end
															end
														end
													end
													return S(Z[F[t]], 1, Z[F[t]].n)
												end
											end
										else
											if r >= 3 then
												if r < 5 then
													if r ~= 4 then
														q, X, n = M[t], A[t], F[t]
														G = q + X
														e = Z[G]
														v = e.n
														Y = X + v - 1
														e.n = Y
														N(e, 1, v, X, e)
														N(Z, q + 1, G - 1, 1, e)
														Z[q] = y(Z[q](S(e, 1, e.n)))
													else
														if m then
															local J = M[t]
															local R = m[J]
															if R then
																R[4] = R
																R[5] = Z[J]
																R[6] = 5
																m[J] = nil
															end
															J = A[t]
															R = m[J]
															if R then
																R[4] = R
																R[5] = Z[J]
																R[6] = 5
																m[J] = nil
															end
															R = F[t]
															J = m[R]
															if J then
																J[4] = J
																J[5] = Z[R]
																J[6] = 5
																m[R] = nil
															end
														end
													end
												else
													if r ~= 6 then
														p[Q[t]][P[t]] = Z[F[t]]
													else
														Z[M[t]] = Z[A[t]] == Z[F[t]]
													end
												end
											else
												if r >= 1 then
													if r ~= 2 then
														t = if Z[M[t]] then A[t] else F[t]
													else
														Z[F[t]] = not Z[A[t]]
													end
												else
													q = F[t]
													local J, R, I = a()
													if J then
														Z[q] = R
														Z[q + 1] = I
														t = M[t]
													else
														t = A[t]
													end
													X, n, G = J, R, I
												end
											end
										end
									end
								else
									if r >= 42 then
										if r >= 49 then
											if r < 52 then
												if r >= 50 then
													if r ~= 51 then
														Z[A[t]] = y(Z[F[t]](S(Z[M[t]], 1, Z[M[t]].n)))
													else
														Z[F[t]] = Z[M[t]] / A[t]
													end
												else
													Z[A[t]] = Z[F[t]] > Z[M[t]]
												end
											else
												if r < 54 then
													if r ~= 53 then
														Z[A[t]] = Z[M[t]] ~= F[t]
													else
														z = Z[M[t]]
													end
												else
													if r ~= 55 then
														Z[M[t]][_[t]] = Z[A[t]]
													else
														t = Z[F[t]]
													end
												end
											end
										else
											if r >= 45 then
												if r >= 47 then
													if r ~= 48 then
														Z[F[t]] = A[t] + Z[M[t]]
													else
														Z[F[t]] = Z[A[t]] < Q[t]
													end
												elseif r == 46 then
													if m then
														for J in V, m, nil do
															local R = m[J]
															if R then
																R[4] = R
																R[5] = Z[J]
																R[6] = 5
																m[J] = nil
															end
														end
													end
													if b then
														for J, R in V, b, nil do
															local I = R[5]
															if b then
																R = b[J]
																if R then
																	local BD = u(I)
																	N(Z, J, J + I - 1, 1, BD)
																	R[4] = BD
																	R[6] = 1
																	b[J] = nil
																end
															end
														end
													end
													return Z[F[t]](Z[M[t]])
												else
													p[_[t]] = Q[t]
												end
											elseif r < 43 then
												Z[M[t]] = Z[A[t]] < Z[F[t]]
											elseif r == 44 then
												Z[F[t]](Z[M[t]], Z[A[t]])
											else
												Z[A[t]] = Z[M[t]] > _[t]
											end
										end
									else
										if r < 35 then
											if r >= 31 then
												if r < 33 then
													if r ~= 32 then
														local J, R, I = M[t], _[t], Z[A[t]]
														local BD, tD = w(R, 4294967295), w(I, 4294967295)
														local I, QD, rD, DD =
															w(BD, 65535), f(BD, 16), w(tD, 65535), f(tD, 16)
														tD = w(I * rD + k(w(I * DD + QD * rD, 65535), 16), 4294967295)
														R = nil
														repeat
															DD = tD % 4294967296
															if DD ~= DD then
																R = 0
																break
															end
															R = DD - DD % 1
														until true
														Z[J] = R
													else
														q, X, n = F[t], M[t], A[t]
														G, e, v = q + n - 1, q + X, y(Z[q](S(Z, q + 1, q + X)))
														N(v, 1, n, q, Z)
													end
												else
													if r == 34 then
														t = if _[t] <= Z[A[t]] then t else M[t]
													else
														if m then
															for J in V, m, nil do
																local R = m[J]
																if R then
																	R[4] = R
																	R[5] = Z[J]
																	R[6] = 5
																	m[J] = nil
																end
															end
														end
														if b then
															for J, R in V, b, nil do
																local I = R[5]
																if b then
																	R = b[J]
																	if R then
																		local BD, tD = J + I - 1, u(I)
																		N(Z, J, BD, 1, tD)
																		R[4] = tD
																		R[6] = 1
																		b[J] = nil
																	end
																end
															end
														end
														return Z[A[t]](Z[M[t]], S(Z[F[t]], 1, Z[F[t]].n))
													end
												end
											else
												if r >= 29 then
													if r ~= 30 then
														Z[M[t]] = w(P[t], Z[F[t]])
													else
														Z[M[t]] = _[t] - Z[A[t]]
													end
												else
													Z[A[t]] = not (Z[F[t]] < Q[t])
												end
											end
										else
											if r < 38 then
												if r < 36 then
													Z[F[t]][A[t]] = Q[t]
												elseif r ~= 37 then
													local J, R, I =
														A[t], l(F[t], (w(l(z, (w(f(z, 29), 7))), 536870911))), B[6]
													local BD = l(I[J], 231503553)
													I[J] = BD
													I, J = B[5], BD + 1
													BD = K(I, J)
													local tD, QD
													if BD < 128 then
														tD, QD = BD, J + 1
													else
														local rD = K(I, J + 1)
														if rD < 128 then
															tD, QD = BD - 128 + rD * 128, J + 2
														else
															local DD = K(I, J + 2)
															if DD < 128 then
																tD, QD = BD - 128 + (rD - 128) * 16384 + DD * 128, J + 3
															else
																local PD = K(I, J + 3)
																tD, QD =
																	(BD - 128) * 2097152
																		+ (rD - 128) * 128
																		+ (DD - 128)
																		+ PD % 128 * 16384
																		+ (PD - PD % 128) * 2097152,
																	J + 4
															end
														end
													end
													J, BD = R * 16843009, QD + tD
													local rD = BD - tD % 4
													for tD = QD, rD - 1, 4 do
														g(I, tD, (l(h(I, tD), J)))
													end
													for J = rD, BD - 1, 1 do
														x(I, J, (l(K(I, J), R)))
													end
													A[t] = 44
													F[t] = 48
													M[t] = 192
													E[t] = 24
												else
													Z[M[t]][Z[A[t]]] = _[t]
												end
											else
												if r < 40 then
													if r == 39 then
														Z[A[t]] = T[_[t]]
													else
														t = if A[t] < Z[M[t]] then t else F[t]
													end
												else
													if r == 41 then
														s = H
														H, q, X =
															{ [9] = U, [5] = C, [8] = j, [7] = s, [6] = a },
															M[t],
															FD(MD)
														X(T, Z[q], Z[q + 1], Z[q + 2])
														C = A[t]
														t, a = F[t], X
													else
														Z[F[t]] = Z[M[t]] // A[t]
													end
												end
											end
										end
									end
								end
							else
								if r >= 84 then
									if r >= 98 then
										if r < 105 then
											if r >= 101 then
												if r < 103 then
													if r ~= 102 then
														Z[F[t]] = Z[M[t]] ~= Z[A[t]]
													else
														q = O[F[t]]
														q[4][q[6]] = Z[M[t]]
													end
												else
													if r == 104 then
														q, X = F[t], Z[M[t]]
														Z[q + 1] = X
														Z[q] = X[P[t]]
														Z[A[t + 1]] = Z[F[t + 1]]
														Z[A[t + 2]] = _[t + 2]
														Z[A[t + 3]] = Z[F[t + 3]]
														t = t + 3
													else
														T[A[t]] = Z[M[t]]
													end
												end
											else
												if r < 99 then
													Z[F[t]], Z[M[t]] = Z[A[t]]()
												else
													if r ~= 100 then
														Z[F[t]](P[t], Z[M[t]])
													else
														q, X = F[t], Z[M[t]]
														Z[q + 1] = X
														Z[q] = X[P[t]]
													end
												end
											end
										else
											if r >= 108 then
												if r >= 110 then
													if r ~= 111 then
														O[M[t]][P[t]] = F[t]
													else
														Z[M[t]] = O[A[t]][_[t]]
													end
												elseif r ~= 109 then
													Z[F[t]]()
												else
													if m then
														for J in V, m, nil do
															local R = m[J]
															if R then
																R[4] = R
																R[5] = Z[J]
																R[6] = 5
																m[J] = nil
															end
														end
													end
													if b then
														for J, R in V, b, nil do
															local I = R[5]
															if b then
																R = b[J]
																if R then
																	local BD, tD = J + I, u(I)
																	N(Z, J, BD - 1, 1, tD)
																	R[4] = tD
																	R[6] = 1
																	b[J] = nil
																end
															end
														end
													end
													return Q[t], S(Z[A[t]], 1, Z[A[t]].n)
												end
											else
												if r >= 106 then
													if r ~= 107 then
														a, U, j = H[6], H[9], H[8]
														C, H = H[5], H[7]
													else
														q = M[t]
														Z[q], Z[q + 1] = A[t], F[t]
													end
												else
													Z[M[t]] = p[P[t]][_[t]]
												end
											end
										end
									else
										if r >= 91 then
											if r < 94 then
												if r < 92 then
													q, X, n = F[t], M[t], A[t]
													G = q + X
													Z[q] = y(Z[q](S(Z, q + 1, G)))
												else
													if r ~= 93 then
														Z[A[t]] = Z[F[t]] / Q[t]
													elseif m then
														local J = M[t]
														local R = m[J]
														if R then
															R[4] = R
															R[5] = Z[J]
															R[6] = 5
															m[J] = nil
														end
													end
												end
											else
												if r < 96 then
													if r ~= 95 then
														Z[M[t]] = Z[A[t]] % Z[F[t]]
													else
														q = M[t]
														local J, R = a()
														if J then
															Z[q] = R
															t = F[t]
														else
															t = A[t]
														end
														X, n = J, R
													end
												else
													if r == 97 then
														Z[F[t]] = l(Q[t], P[t])
													else
														Z[A[t]] = l(Z[M[t]], F[t])
													end
												end
											end
										else
											if r < 87 then
												if r < 85 then
													d = A[t]
													t = F[t] + 1
													break
												elseif r == 86 then
													t = if Z[M[t]] ~= P[t] then F[t] else t
												else
													q = A[t]
													Z[q], Z[q + 1] = M[t], Z[F[t]]
												end
											else
												if r < 89 then
													if r == 88 then
														Z[F[t]] = Z[M[t]]()
													else
														Z[F[t]] = y(Z[M[t]](Z[A[t]]))
													end
												elseif r ~= 90 then
													Z[A[t]] = l(_[t], Z[M[t]])
												else
													Z[M[t]] = W(Z[F[t]], A[t])
												end
											end
										end
									end
								else
									if r < 70 then
										if r < 63 then
											if r >= 59 then
												if r >= 61 then
													if r ~= 62 then
														Z[F[t]] = Z[M[t]] ~= P[t]
													else
														p[P[t]] = Z[M[t]]
													end
												elseif r ~= 60 then
													Z[A[t]] = _[t] % Z[M[t]]
												else
													Z[M[t]](P[t], _[t])
												end
											else
												if r < 57 then
													Z[A[t]] = k(Z[F[t]], M[t])
												else
													if r == 58 then
														for J = M[t], A[t], 1 do
															Z[J] = nil
														end
													else
														a += j
														q = if j <= 0 then a >= U else a <= U
														if q then
															Z[F[t]] = a
															t = A[t]
														else
															t = M[t]
														end
													end
												end
											end
										else
											if r < 66 then
												if r >= 64 then
													if r == 65 then
														q, X, n, G =
															A[t],
															M[t],
															F[t],
															l(c, w(f(c, 14), 262143), (w(f(c, 28), 15)))
														e = n < 2097152 and 7 or 14
														v, Y = f(n, e), w(n, k(1, e) - 1)
														F[t] = l(Y, 66, (w(f(G, 7), 127)))
														A[t] = l(q, 98, (w(G, 127)))
														M[t] = l(X, 59, (w(f(G, 14), 127)))
														E[t] = l(v, 41, (w(f(G, 21), 127)))
														t = t - 1
													else
														Z[M[t]](_[t], S(Z[A[t]], 1, Z[A[t]].n))
													end
												else
													t = if Q[t] < Z[A[t]] then t else F[t]
												end
											else
												if r >= 68 then
													if r ~= 69 then
														Z[A[t]] = Z[F[t]] >= M[t]
													else
														t = if Z[F[t]] < Q[t] then t else A[t]
													end
												else
													if r ~= 67 then
														if m then
															for J in V, m, nil do
																local R = m[J]
																if R then
																	R[4] = R
																	R[5] = Z[J]
																	R[6] = 5
																	m[J] = nil
																end
															end
														end
														if b then
															for J, R in V, b, nil do
																local I = R[5]
																if b then
																	R = b[J]
																	if R then
																		local BD = u(I)
																		N(Z, J, J + I - 1, 1, BD)
																		R[4] = BD
																		R[6] = 1
																		b[J] = nil
																	end
																end
															end
														end
														return Z[M[t]], S(Z[F[t]], 1, Z[F[t]].n)
													else
														q = M[t]
														Z[q], Z[q + 1] = _[t], P[t]
													end
												end
											end
										end
									else
										if r >= 77 then
											if r >= 80 then
												if r >= 82 then
													if r == 83 then
														if m then
															local J = M[t]
															local R = m[J]
															if R then
																R[4] = R
																R[5] = Z[J]
																R[6] = 5
																m[J] = nil
															end
															R = A[t]
															J = m[R]
															if J then
																J[4] = J
																J[5] = Z[R]
																J[6] = 5
																m[R] = nil
															end
														end
													else
														t = Z[A[t]]
													end
												else
													if r == 81 then
														t = if A[t] <= Z[M[t]] then t else F[t]
													else
														Z[F[t]] = p[P[t]][Z[M[t]]]
													end
												end
											else
												if r >= 78 then
													if r == 79 then
														t = if Z[M[t]] ~= F[t] then A[t] else t
													else
														q = F[t]
														Z[q], Z[q + 1] = Z[M[t]], P[t]
													end
												else
													q = O[M[t]]
													q[4][q[6]][Z[A[t]]] = _[t]
												end
											end
										else
											if r < 73 then
												if r >= 71 then
													if r ~= 72 then
														Z[A[t]] = _[t]
													else
														local J
														local R, I, BD = F[t], Q[t], P[t]
														local tD = BD[0]
														if tD then
															local QD = #tD / 3
															if QD > 0 then
																J = {}
																local rD, DD = m, b
																for PD = 1, QD, 1 do
																	local QD = (PD - 1) * 3
																	local iD, sD = tD[QD + 3], tD[QD + 2]
																	if iD == 3 then
																		rD = rD or {}
																		local AD = rD[sD]
																		if AD then
																		else
																			AD = { [6] = sD, [4] = Z }
																			rD[sD] = AD
																		end
																		J[PD] = AD
																	else
																		if iD == 0 then
																			J[PD] = Z[sD]
																		else
																			if iD == 2 then
																				J[PD] = O[sD]
																			else
																				if iD == 1 then
																					DD = DD or {}
																					local iD = DD[sD]
																					if iD then
																					else
																						iD = {
																							[4] = Z,
																							[5] = tD[QD + 1],
																							[6] = sD,
																						}
																						DD[sD] = iD
																					end
																					J[PD] = iD
																				else
																				end
																			end
																		end
																	end
																end
																m, b = rD, DD
															else
															end
														else
														end
														tD = BD[-2]
														BD[tD] = J
														local J = I(S(BD, 1, BD[-1]))
														BD[tD] = nil
														Z[R] = J
													end
												else
													local J, R, I = A[t], F[t], B[6]
													local BD = l(I[J], 231503553)
													I[J] = BD
													J, I = B[5], BD + 1
													BD = K(J, I)
													local tD, QD
													if BD < 128 then
														tD, QD = BD, I + 1
													else
														local rD = K(J, I + 1)
														if rD < 128 then
															tD, QD = BD - 128 + rD * 128, I + 2
														else
															local DD = K(J, I + 2)
															if DD < 128 then
																tD, QD = BD - 128 + (rD - 128) * 16384 + DD * 128, I + 3
															else
																local PD = K(J, I + 3)
																tD, QD =
																	(BD - 128) * 2097152
																		+ (rD - 128) * 128
																		+ (DD - 128)
																		+ PD % 128 * 16384
																		+ (PD - PD % 128) * 2097152,
																	I + 4
															end
														end
													end
													BD, I = R * 16843009, QD + tD
													local rD = I - tD % 4
													for tD = QD, rD - 1, 4 do
														g(J, tD, (l(h(J, tD), BD)))
													end
													for BD = rD, I - 1, 1 do
														x(J, BD, (l(K(J, BD), R)))
													end
													A[t] = 232
													F[t] = 210
													M[t] = 193
													E[t] = 24
												end
											else
												if r < 75 then
													if r ~= 74 then
														Z[F[t]] = W(A[t], Z[M[t]])
													else
														Z[F[t]] = Z
													end
												elseif r ~= 76 then
													Z[M[t]] = TD(Z[F[t]])
												else
													Z[M[t]][P[t]] = _[t]
												end
											end
										end
									end
								end
							end
						else
							if r < 168 then
								if r >= 140 then
									if r >= 154 then
										if r < 161 then
											if r >= 157 then
												if r >= 159 then
													if r ~= 160 then
														q, X, n = A[t], M[t], F[t]
														G, e = Z[q], q + X
														v = Z[e]
														N(Z, q + 1, e - 1, n + 1, G)
														N(v, 1, v.n, n + X, G)
													else
														q = O[F[t]]
														Z[M[t]] = q[4][q[6]]
													end
												else
													if r == 158 then
														local J, R, I = A[t], Q[t], _[t]
														local BD, tD = w(R, 4294967295), w(I, 4294967295)
														local I, QD, rD, DD =
															w(BD, 65535), f(BD, 16), w(tD, 65535), f(tD, 16)
														R = w(I * rD + k(w(I * DD + QD * rD, 65535), 16), 4294967295)
														I = nil
														repeat
															tD = R % 4294967296
															if tD ~= tD then
																I = 0
																break
															end
															I = tD - tD % 1
														until true
														Z[J] = I
													else
														Z[F[t]] = y(Z[M[t]]())
													end
												end
											else
												if r >= 155 then
													if r ~= 156 then
														Z[A[t]] = Z[M[t]][Z[F[t]]]
													else
														Z[F[t]] = Z[M[t]] .. P[t]
													end
												else
													if m then
														for J in V, m, nil do
															local R = m[J]
															if R then
																R[4] = R
																R[5] = Z[J]
																R[6] = 5
																m[J] = nil
															end
														end
													end
													if b then
														for J, R in V, b, nil do
															local I = R[5]
															if b then
																R = b[J]
																if R then
																	local BD, tD = J + I, u(I)
																	N(Z, J, BD - 1, 1, tD)
																	R[4] = tD
																	R[6] = 1
																	b[J] = nil
																end
															end
														end
													end
													return _[t], P[t]
												end
											end
										else
											if r < 164 then
												if r >= 162 then
													if r == 163 then
														Z[F[t]] = Z[A[t]] - M[t]
													else
														local J, R, I = M[t], Z[F[t]], P[t]
														local BD, tD = w(R, 4294967295), w(I, 4294967295)
														local I, QD, rD, DD =
															w(BD, 65535), f(BD, 16), w(tD, 65535), f(tD, 16)
														tD = w(I * rD + k(w(I * DD + QD * rD, 65535), 16), 4294967295)
														BD = nil
														repeat
															R = tD % 4294967296
															if R ~= R then
																BD = 0
																break
															end
															BD = R - R % 1
														until true
														Z[J] = BD
													end
												else
													Z[F[t]][A[t]] = M[t]
												end
											else
												if r < 166 then
													if r ~= 165 then
														Z[F[t]] = Z[M[t]] * Z[A[t]]
													else
														Z[A[t]] = l(Z[M[t]], _[t])
													end
												else
													if r ~= 167 then
														p[_[t]][P[t]] = Q[t]
													else
														c = Z[A[t]]
													end
												end
											end
										end
									else
										if r >= 147 then
											if r >= 150 then
												if r >= 152 then
													if r == 153 then
														Z[M[t]](Z[F[t]])
													else
														s = H
														H, q, X =
															{ [9] = U, [5] = C, [8] = j, [7] = s, [6] = a },
															F[t],
															FD(_D)
														X(T, Z[q], Z[q + 1], Z[q + 2])
														C = M[t]
														t, a = A[t], X
													end
												else
													if r ~= 151 then
														q = O[F[t]]
														q[4][q[6]][Z[M[t]]] = A[t]
													else
														q = A[t]
														Z[q], Z[q + 1] = Z[F[t]], M[t]
													end
												end
											else
												if r >= 148 then
													if r ~= 149 then
														if m then
															for J in V, m, nil do
																local R = m[J]
																if R then
																	R[4] = R
																	R[5] = Z[J]
																	R[6] = 5
																	m[J] = nil
																end
															end
														end
														if b then
															for J, R in V, b, nil do
																local I = R[5]
																if b then
																	R = b[J]
																	if R then
																		local _D, BD = J + I - 1, u(I)
																		N(Z, J, _D, 1, BD)
																		R[4] = BD
																		R[6] = 1
																		b[J] = nil
																	end
																end
															end
														end
														return Z[F[t]](Z[A[t]], Z[M[t]])
													else
														q = F[t]
														n = q + A[t]
														if m then
															for J in V, m, nil do
																local R = m[J]
																if R then
																	R[4] = R
																	R[5] = Z[J]
																	R[6] = 5
																	m[J] = nil
																end
															end
														end
														if b then
															for J, R in V, b, nil do
																local I = R[5]
																if b then
																	R = b[J]
																	if R then
																		local _D, BD = J + I - 1, u(I)
																		N(Z, J, _D, 1, BD)
																		R[4] = BD
																		R[6] = 1
																		b[J] = nil
																	end
																end
															end
														end
														return Z[q](S(Z, q + 1, n))
													end
												else
													q, X, n = F[t], A[t], M[t]
													G = Z[q]
													N(Z, q + 1, q + X, n + 1, G)
												end
											end
										else
											if r >= 143 then
												if r >= 145 then
													if r == 146 then
														t = if Z[M[t]] <= Z[A[t]] then t else F[t]
													else
														Z[M[t]] = l(Z[A[t]], Z[F[t]])
													end
												else
													if r ~= 144 then
														Z[F[t]] = w(M[t], Z[A[t]])
													else
														q = F[t] - 1
														local J, R = a()
														if J then
															for I = 1, C, 1 do
																Z[q + I] = R[I]
															end
															t = M[t]
														else
															t = A[t]
														end
														X, n = J, R
													end
												end
											else
												if r >= 141 then
													if r ~= 142 then
														Z[A[t]] = Z[M[t]] == F[t]
													else
														Z[M[t]] = Z[A[t]] - _[t]
													end
												else
													s = H
													H, q = { [9] = U, [5] = C, [8] = j, [7] = s, [6] = a }, M[t]
													j, U = Z[q + 2] + 0, Z[q + 1] + 0
													a = Z[q] - j
													t = A[t]
												end
											end
										end
									end
								else
									if r < 126 then
										if r >= 119 then
											if r < 122 then
												if r >= 120 then
													if r == 121 then
														q = F[t]
														Z[q], Z[q + 1] = A[t], Q[t]
													else
														Z[F[t]] = Z[M[t]] + A[t]
													end
												else
													q = O[M[t]]
													Z[A[t]] = q[4][q[6]][_[t]]
												end
											else
												if r < 124 then
													if r == 123 then
														Z[M[t]](S(Z[F[t]], 1, Z[F[t]].n))
													else
														Z[F[t]] = Q[t] .. Z[A[t]]
													end
												else
													if r ~= 125 then
														Z[M[t]] = Z[F[t]] + P[t]
													else
														q = O[F[t]]
														q[4][q[6]][Q[t]] = Z[A[t]]
													end
												end
											end
										else
											if r >= 115 then
												if r < 117 then
													if r ~= 116 then
														Z[A[t]][M[t]] = Z[F[t]]
													else
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I, _D = s + R - 1, u(R)
																		N(Z, s, I, 1, _D)
																		J[4] = _D
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[A[t]], Q[t]
													end
												elseif r ~= 118 then
													Z[A[t]] = Z[F[t]][Q[t]]
												else
													Z[F[t]] = T
												end
											elseif r < 113 then
												Z[F[t]](Z[M[t]], S(Z[A[t]], 1, Z[A[t]].n))
											elseif r ~= 114 then
												Z[F[t]] = Z[M[t]](Z[A[t]])
											else
												Z[A[t]][Z[M[t]]] = F[t]
											end
										end
									else
										if r < 133 then
											if r < 129 then
												if r >= 127 then
													if r == 128 then
														O[F[t]][P[t]] = Q[t]
													else
														Z[A[t]] = Z[M[t]] * _[t]
													end
												else
													X, q = F[t], A[t] + 1
													for s = 1, M[t], 1 do
														X = w(l(X, (k(X, 13))), 536870911)
														X = l(X, (f(X, 13)))
														X = w(l(X, (k(X, 14))), 536870911)
														A[q] = l(A[q], (w(f(X, 0), 127)))
														F[q] = l(F[q], (w(f(X, 7), 127)))
														M[q] = l(M[q], (w(f(X, 14), 127)))
														E[q] = l(E[q], (w(f(X, 21), 127)))
														q = q + 1
													end
													E[t] = 24
												end
											else
												if r >= 131 then
													if r ~= 132 then
														Z[A[t]] = Z[F[t]]
													else
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I = u(R)
																		N(Z, s, s + R - 1, 1, I)
																		J[4] = I
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return _[t], Z[M[t]]
													end
												elseif r == 130 then
													Z[M[t]] = {}
												else
													Z[F[t]] = Z[A[t]] < M[t]
												end
											end
										else
											if r >= 136 then
												if r >= 138 then
													if r ~= 139 then
														T[_[t]] = P[t]
													else
														Z[A[t]](Q[t])
													end
												else
													if r ~= 137 then
														q, X, n = M[t], F[t], A[t]
														G, e = q + n - 1, q + X
														v = Z[e]
														Y = v.n
														o = X + Y - 1
														v.n = o
														N(v, 1, Y, X, v)
														N(Z, q + 1, e - 1, 1, v)
														L = y(Z[q](S(v, 1, v.n)))
														N(L, 1, n, q, Z)
													else
														Z[F[t]] = w(Z[A[t]], Q[t])
													end
												end
											else
												if r < 134 then
													Z[F[t]] = M[t] ^ Z[A[t]]
												else
													if r ~= 135 then
														t = if Z[F[t]] < Z[M[t]] then t else A[t]
													else
														Z[M[t]] = not (Z[F[t]] <= P[t])
													end
												end
											end
										end
									end
								end
							else
								if r >= 196 then
									if r < 210 then
										if r >= 203 then
											if r < 206 then
												if r < 204 then
													q = O[M[t]]
													q[4][q[6]][_[t]] = P[t]
												else
													if r == 205 then
														Z[A[t]] = Z[F[t]] >= Z[M[t]]
													else
														X, q =
															(l(F[t], (w(l(z, (w(f(z, 29), 7))), 536870911)))), A[t] + 1
														for s = 1, M[t], 1 do
															X = w(l(X, (k(X, 13))), 536870911)
															X = l(X, (f(X, 13)))
															X = w(l(X, (k(X, 14))), 536870911)
															A[q] = l(A[q], (w(f(X, 0), 127)))
															F[q] = l(F[q], (w(f(X, 7), 127)))
															M[q] = l(M[q], (w(f(X, 14), 127)))
															E[q] = l(E[q], (w(f(X, 21), 127)))
															q = q + 1
														end
														E[t] = 24
													end
												end
											else
												if r < 208 then
													if r ~= 207 then
														local s, J, R =
															A[t], l(F[t], (w(l(c, (w(f(c, 29), 7))), 536870911))), B[6]
														local I = l(R[s], 231503553)
														R[s] = I
														s, R = B[5], I + 1
														I = K(s, R)
														local _D, BD
														if I < 128 then
															_D, BD = I, R + 1
														else
															local tD = K(s, R + 1)
															if tD < 128 then
																_D, BD = I - 128 + tD * 128, R + 2
															else
																local QD = K(s, R + 2)
																if QD < 128 then
																	_D, BD =
																		I - 128 + (tD - 128) * 16384 + QD * 128, R + 3
																else
																	local rD = K(s, R + 3)
																	_D, BD =
																		(I - 128) * 2097152
																			+ (tD - 128) * 128
																			+ (QD - 128)
																			+ rD % 128 * 16384
																			+ (rD - rD % 128) * 2097152,
																		R + 4
																end
															end
														end
														R, I = J * 16843009, BD + _D
														local tD = I - _D % 4
														for _D = BD, tD - 1, 4 do
															g(s, _D, (l(h(s, _D), R)))
														end
														for R = tD, I - 1, 1 do
															x(s, R, (l(K(s, R), J)))
														end
														A[t] = 137
														F[t] = 232
														M[t] = 125
														E[t] = 24
													else
														Z[A[t]] = #Z[M[t]]
													end
												elseif r == 209 then
													Z[A[t]] = -Z[F[t]]
												else
													Z[A[t]] = Z[M[t]] == _[t]
												end
											end
										else
											if r >= 199 then
												if r < 201 then
													if r == 200 then
														Z[A[t]] = O[M[t]]
													else
														Z[A[t]] = Z[M[t]] .. Z[F[t]]
													end
												elseif r == 202 then
													O[F[t]][Z[A[t]]] = Z[M[t]]
												else
													Z[A[t]][Z[F[t]]] = Z[M[t]]
												end
											else
												if r >= 197 then
													if r == 198 then
														p[Q[t]][Z[A[t]]] = Z[F[t]]
													else
														Z[A[t]] = w(Z[F[t]], M[t])
													end
												else
													q = F[t]
													X, n, G, e = Z[q], Z[q + 1], Z[q + 2], Z[q + 3]
													Z[q] = X(n, G, e)
												end
											end
										end
									else
										if r >= 217 then
											if r >= 221 then
												if r >= 223 then
													if r == 224 then
														local s, J, R = M[t], F[t], Z[A[t]]
														local I, _D = w(J, 4294967295), w(R, 4294967295)
														local J, BD, tD, QD =
															w(I, 65535), f(I, 16), w(_D, 65535), f(_D, 16)
														I = w(J * tD + k(w(J * QD + BD * tD, 65535), 16), 4294967295)
														R = nil
														repeat
															BD = I % 4294967296
															if BD ~= BD then
																R = 0
																break
															end
															R = BD - BD % 1
														until true
														Z[s] = R
													else
														local s, J, R = A[t], Z[F[t]]
														repeat
															local I = J % 4294967296
															if I ~= I then
																R = 0
																break
															end
															R = I - I % 1
														until true
														Z[s] = R
													end
												elseif r ~= 222 then
													Z[M[t]] = y(Z[A[t]](_[t]))
												else
													Z[M[t]] = Z[F[t]] > A[t]
												end
											else
												if r >= 219 then
													if r == 220 then
														Z[M[t]] = F[t]
													else
														Z[M[t]] = Z[A[t]] // Z[F[t]]
													end
												else
													if r == 218 then
														local s, J, R = M[t], Z[F[t]], A[t]
														local I, _D = w(J, 4294967295), w(R, 4294967295)
														local J, R, BD, tD =
															w(I, 65535), f(I, 16), w(_D, 65535), f(_D, 16)
														_D = w(J * BD + k(w(J * tD + R * BD, 65535), 16), 4294967295)
														tD = nil
														repeat
															BD = _D % 4294967296
															if BD ~= BD then
																tD = 0
																break
															end
															tD = BD - BD % 1
														until true
														Z[s] = tD
													else
														t = if Z[F[t]] <= M[t] then t else A[t]
													end
												end
											end
										else
											if r >= 213 then
												if r >= 215 then
													if r == 216 then
														Z[A[t]](Z[M[t]], _[t])
													else
														q = A[t]
														Z[q], Z[q + 1] = _[t], M[t]
													end
												else
													if r ~= 214 then
														Z[A[t]] = Z[F[t]] % M[t]
													else
														Z[A[t]] = Z[F[t]] % Q[t]
													end
												end
											else
												if r >= 211 then
													if r ~= 212 then
														Z[A[t]] = l(M[t], Z[F[t]])
													else
														Z[A[t]] = T[M[t]]
													end
												else
													Z[F[t]] = W(Z[M[t]], Z[A[t]])
												end
											end
										end
									end
								else
									if r >= 182 then
										if r >= 189 then
											if r < 192 then
												if r >= 190 then
													if r == 191 then
														Z[F[t]] = Z[A[t]][M[t]]
													else
														q = O[M[t]]
														Z[F[t]] = q[4][q[6]][Z[A[t]]]
													end
												else
													if m then
														for s in V, m, nil do
															local J = m[s]
															if J then
																J[4] = J
																J[5] = Z[s]
																J[6] = 5
																m[s] = nil
															end
														end
													end
													if b then
														for s, J in V, b, nil do
															local R = J[5]
															if b then
																J = b[s]
																if J then
																	local I = u(R)
																	N(Z, s, s + R - 1, 1, I)
																	J[4] = I
																	J[6] = 1
																	b[s] = nil
																end
															end
														end
													end
													return Z[F[t]]
												end
											else
												if r < 194 then
													if r ~= 193 then
														Z[F[t]] = z
													else
														Z[M[t]] = A[t] * Z[F[t]]
													end
												else
													if r == 195 then
														t = M[t]
													else
														local s, J, R = F[t], Z[A[t]], Z[M[t]]
														local I, _D = w(J, 4294967295), w(R, 4294967295)
														local R, BD, tD, QD =
															w(I, 65535), f(I, 16), w(_D, 65535), f(_D, 16)
														J = w(R * tD + k(w(R * QD + BD * tD, 65535), 16), 4294967295)
														R = nil
														repeat
															tD = J % 4294967296
															if tD ~= tD then
																R = 0
																break
															end
															R = tD - tD % 1
														until true
														Z[s] = R
													end
												end
											end
										else
											if r >= 185 then
												if r < 187 then
													if r ~= 186 then
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I, _D = s + R - 1, u(R)
																		N(Z, s, I, 1, _D)
																		J[4] = _D
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return
													else
														Z[M[t]] = p[P[t]]
													end
												elseif r ~= 188 then
													Z[F[t]] = Z[A[t]] / Z[M[t]]
												else
													Z[M[t]] = c
												end
											else
												if r >= 183 then
													if r ~= 184 then
														O[F[t]][Q[t]] = Z[A[t]]
													else
														Z[A[t]] = Z[M[t]] - Z[F[t]]
													end
												else
													X, q = (l(F[t], (w(l(c, (w(f(c, 29), 7))), 536870911)))), A[t] + 1
													for s = 1, M[t], 1 do
														X = w(l(X, (k(X, 13))), 536870911)
														X = l(X, (f(X, 13)))
														X = w(l(X, (k(X, 14))), 536870911)
														A[q] = l(A[q], (w(f(X, 0), 127)))
														F[q] = l(F[q], (w(f(X, 7), 127)))
														M[q] = l(M[q], (w(f(X, 14), 127)))
														E[q] = l(E[q], (w(f(X, 21), 127)))
														q = q + 1
													end
													E[t] = 24
												end
											end
										end
									else
										if r < 175 then
											if r >= 171 then
												if r >= 173 then
													if r == 174 then
														q = A[t]
														X, n, G = Z[q], Z[q + 1], Z[q + 2]
														Z[q] = X(n, G)
													else
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I = u(R)
																		N(Z, s, s + R - 1, 1, I)
																		J[4] = I
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[A[t]](Z[F[t]], Q[t])
													end
												else
													if r ~= 172 then
														Z[F[t]] = Z[M[t]](S(Z[A[t]], 1, Z[A[t]].n))
													else
														Z[F[t]] = w(Z[M[t]], Z[A[t]])
													end
												end
											else
												if r >= 169 then
													if r == 170 then
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I, _D = s + R, u(R)
																		N(Z, s, I - 1, 1, _D)
																		J[4] = _D
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return P[t]
													else
														Z[F[t]] = f(Z[A[t]], M[t])
													end
												else
													q = A[t]
													Z[q], Z[q + 1] = Z[M[t]], Z[F[t]]
												end
											end
										else
											if r >= 178 then
												if r >= 180 then
													if r ~= 181 then
														Z[A[t]] = Z[M[t]] + Z[F[t]]
													else
														t = if Z[F[t]] then A[t] else M[t]
													end
												else
													if r ~= 179 then
														Z[M[t]][_[t]] = A[t]
													else
														if m then
															for s in V, m, nil do
																local J = m[s]
																if J then
																	J[4] = J
																	J[5] = Z[s]
																	J[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, J in V, b, nil do
																local R = J[5]
																if b then
																	J = b[s]
																	if J then
																		local I = u(R)
																		N(Z, s, s + R - 1, 1, I)
																		J[4] = I
																		J[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[M[t]](S(Z[A[t]], 1, Z[A[t]].n))
													end
												end
											else
												if r < 176 then
													q = A[t]
													Z[q], Z[q + 1] = _[t], Z[M[t]]
												else
													if r ~= 177 then
														Z[F[t]] = Z[A[t]](Q[t])
													else
														Z[M[t]] = O[A[t]][Z[F[t]]]
													end
												end
											end
										end
									end
								end
							end
						end
						t = t + 1
					end
				else
				end
				if d == 24 then
					while true do
						local Q = M[t]
						if Q >= 101 then
							local r
							if Q >= 151 then
								if Q >= 176 then
									if Q < 189 then
										if Q >= 182 then
											if Q < 185 then
												if Q >= 183 then
													if Q ~= 184 then
														Z[E[t]] = Z[F[t]] == A[t]
													else
														q, X, n = F[t], E[t], A[t]
														G = Z[q]
														N(Z, q + 1, q + X, n + 1, G)
													end
												else
													Z[F[t]] = not (Z[E[t]] < Z[A[t]])
												end
											else
												if Q < 187 then
													if Q == 186 then
														if m then
															for s in V, m, nil do
																local d = m[s]
																if d then
																	d[4] = d
																	d[5] = Z[s]
																	d[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, d in V, b, nil do
																local J = d[5]
																if b then
																	d = b[s]
																	if d then
																		local R, I = s + J - 1, u(J)
																		N(Z, s, R, 1, I)
																		d[4] = I
																		d[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[F[t]](Z[A[t]])
													else
														if m then
															for s in V, m, nil do
																local d = m[s]
																if d then
																	d[4] = d
																	d[5] = Z[s]
																	d[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, d in V, b, nil do
																local J = d[5]
																if b then
																	d = b[s]
																	if d then
																		local R, I = s + J - 1, u(J)
																		N(Z, s, R, 1, I)
																		d[4] = I
																		d[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return
													end
												else
													if Q ~= 188 then
														q = O[E[t]]
														Z[A[t]] = q[4][q[6]]
													else
														local s
														local d, J, R = F[t], D[t], P[t]
														local I = R[0]
														if I then
															local _D = #I / 3
															if _D > 0 then
																s = {}
																local BD, tD = m, b
																for QD = 1, _D, 1 do
																	local _D = (QD - 1) * 3
																	local rD, DD = I[_D + 3], I[_D + 2]
																	if rD == 3 then
																		BD = BD or {}
																		local PD = BD[DD]
																		if PD then
																		else
																			PD = { [6] = DD, [4] = Z }
																			BD[DD] = PD
																		end
																		s[QD] = PD
																	else
																		if rD == 0 then
																			s[QD] = Z[DD]
																		else
																			if rD == 2 then
																				s[QD] = O[DD]
																			else
																				if rD == 1 then
																					tD = tD or {}
																					local rD = tD[DD]
																					if rD then
																					else
																						rD =
																							{ [4] = Z, [5] = I[_D + 1], [6] = DD }
																						tD[DD] = rD
																					end
																					s[QD] = rD
																				else
																				end
																			end
																		end
																	end
																end
																m, b = BD, tD
															else
															end
														else
														end
														I = R[-2]
														R[I] = s
														local s = J(S(R, 1, R[-1]))
														R[I] = nil
														Z[d] = s
													end
												end
											end
										else
											if Q >= 179 then
												if Q >= 180 then
													if Q == 181 then
														if m then
															for s in V, m, nil do
																local d = m[s]
																if d then
																	d[4] = d
																	d[5] = Z[s]
																	d[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, d in V, b, nil do
																local J = d[5]
																if b then
																	d = b[s]
																	if d then
																		local R = u(J)
																		N(Z, s, s + J - 1, 1, R)
																		d[4] = R
																		d[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return D[t]
													else
														Z[E[t]] = Z[F[t]] <= A[t]
													end
												else
													if m then
														for s in V, m, nil do
															local d = m[s]
															if d then
																d[4] = d
																d[5] = Z[s]
																d[6] = 5
																m[s] = nil
															end
														end
													end
													if b then
														for s, d in V, b, nil do
															local J = d[5]
															if b then
																d = b[s]
																if d then
																	local R = u(J)
																	N(Z, s, s + J - 1, 1, R)
																	d[4] = R
																	d[6] = 1
																	b[s] = nil
																end
															end
														end
													end
													return Z[F[t]](D[t], S(Z[A[t]], 1, Z[A[t]].n))
												end
											elseif Q < 177 then
												Z[E[t]] = Z[A[t]] * F[t]
											elseif Q == 178 then
												Z[A[t]] = W(Z[F[t]], Z[E[t]])
											else
												Z[A[t]] = D[t] .. Z[F[t]]
											end
										end
									else
										if Q >= 195 then
											if Q >= 198 then
												if Q < 200 then
													if Q ~= 199 then
														Z[F[t]] = w(Z[A[t]], D[t])
													else
														Z[A[t]] = D[t] .. _[t]
													end
												elseif Q == 201 then
													Z[F[t]] = T
												else
													Z[E[t]] = Z[F[t]]()
												end
											else
												if Q < 196 then
													z = Z[F[t]]
												else
													if Q ~= 197 then
														q = A[t]
														Z[q], Z[q + 1] = Z[F[t]], Z[E[t]]
													else
														if m then
															for s in V, m, nil do
																local d = m[s]
																if d then
																	d[4] = d
																	d[5] = Z[s]
																	d[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, d in V, b, nil do
																local J = d[5]
																if b then
																	d = b[s]
																	if d then
																		local R = u(J)
																		N(Z, s, s + J - 1, 1, R)
																		d[4] = R
																		d[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[F[t]](Z[A[t]], Z[E[t]])
													end
												end
											end
										else
											if Q >= 192 then
												if Q >= 193 then
													if Q ~= 194 then
														Z[F[t]] = Z[E[t]] // A[t]
													else
														local s, d, J =
															E[t], l(A[t], (w(l(z, (w(f(z, 29), 7))), 536870911))), B[6]
														local R = l(J[s], 231503553)
														J[s] = R
														J, s = B[5], R + 1
														R = K(J, s)
														local I, _D
														if R < 128 then
															I, _D = R, s + 1
														else
															local BD = K(J, s + 1)
															if BD < 128 then
																I, _D = R - 128 + BD * 128, s + 2
															else
																local tD = K(J, s + 2)
																if tD < 128 then
																	I, _D =
																		R - 128 + (BD - 128) * 16384 + tD * 128, s + 3
																else
																	local QD = K(J, s + 3)
																	I, _D =
																		(R - 128) * 2097152
																			+ (BD - 128) * 128
																			+ (tD - 128)
																			+ QD % 128 * 16384
																			+ (QD - QD % 128) * 2097152,
																		s + 4
																end
															end
														end
														s, R = d * 16843009, _D + I
														local BD = R - I % 4
														for I = _D, BD - 1, 4 do
															g(J, I, (l(h(J, I), s)))
														end
														for s = BD, R - 1, 1 do
															x(J, s, (l(K(J, s), d)))
														end
														E[t] = 149
														A[t] = 93
														F[t] = 93
														M[t] = 145
													end
												else
													Z[A[t]] = Z[F[t]] / Z[E[t]]
												end
											else
												if Q < 190 then
													if m then
														local s = A[t]
														local d = m[s]
														if d then
															d[4] = d
															d[5] = Z[s]
															d[6] = 5
															m[s] = nil
														end
													end
												else
													if Q ~= 191 then
														Z[F[t]] = Z[A[t]] % Z[E[t]]
													else
														t = Z[A[t]]
													end
												end
											end
										end
									end
								else
									if Q >= 163 then
										if Q < 169 then
											if Q < 166 then
												if Q < 164 then
													t = if Z[E[t]] ~= A[t] then F[t] else t
												else
													if Q == 165 then
														Z[A[t]][Z[E[t]]] = _[t]
													else
														r = H
														H, q, X =
															{ [9] = U, [5] = C, [8] = j, [7] = r, [6] = a },
															A[t],
															FD(MD)
														X(T, Z[q], Z[q + 1], Z[q + 2])
														C = F[t]
														t, a = E[t], X
													end
												end
											else
												if Q >= 167 then
													if Q ~= 168 then
														O[A[t]][Z[F[t]]] = Z[E[t]]
													elseif m then
														local s = A[t]
														local d = m[s]
														if d then
															d[4] = d
															d[5] = Z[s]
															d[6] = 5
															m[s] = nil
														end
														d = E[t]
														s = m[d]
														if s then
															s[4] = s
															s[5] = Z[d]
															s[6] = 5
															m[d] = nil
														end
													end
												else
													Z[A[t]] = Z[F[t]](Z[E[t]])
												end
											end
										else
											if Q < 172 then
												if Q >= 170 then
													if Q == 171 then
														if m then
															for s in V, m, nil do
																local d = m[s]
																if d then
																	d[4] = d
																	d[5] = Z[s]
																	d[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, d in V, b, nil do
																local J = d[5]
																if b then
																	d = b[s]
																	if d then
																		local R = u(J)
																		N(Z, s, s + J - 1, 1, R)
																		d[4] = R
																		d[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[F[t]](Z[A[t]], S(Z[E[t]], 1, Z[E[t]].n))
													else
														Z[A[t]] = y(Z[E[t]](Z[F[t]]))
													end
												else
													Z[A[t]] = Z[E[t]] == Z[F[t]]
												end
											else
												if Q >= 174 then
													if Q ~= 175 then
														Z[E[t]][A[t]] = Z[F[t]]
													else
														X, q =
															(l(A[t], (w(l(c, (w(f(c, 29), 7))), 536870911)))), E[t] + 1
														for s = 1, F[t], 1 do
															X = w(l(X, (k(X, 13))), 536870911)
															X = l(X, (f(X, 13)))
															X = w(l(X, (k(X, 14))), 536870911)
															E[q] = l(E[q], (w(f(X, 0), 127)))
															A[q] = l(A[q], (w(f(X, 7), 127)))
															F[q] = l(F[q], (w(f(X, 14), 127)))
															M[q] = l(M[q], (w(f(X, 21), 127)))
															q = q + 1
														end
														M[t] = 145
													end
												else
													if Q ~= 173 then
														if m then
															for s in V, m, nil do
																local d = m[s]
																if d then
																	d[4] = d
																	d[5] = Z[s]
																	d[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, d in V, b, nil do
																local J = d[5]
																if b then
																	d = b[s]
																	if d then
																		local R, I = s + J, u(J)
																		N(Z, s, R - 1, 1, I)
																		d[4] = I
																		d[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[F[t]], S(Z[A[t]], 1, Z[A[t]].n)
													else
														t = if Z[E[t]] then A[t] else F[t]
													end
												end
											end
										end
									else
										if Q < 157 then
											if Q >= 154 then
												if Q >= 155 then
													if Q == 156 then
														Z[A[t]]()
													else
														if m then
															for s in V, m, nil do
																local d = m[s]
																if d then
																	d[4] = d
																	d[5] = Z[s]
																	d[6] = 5
																	m[s] = nil
																end
															end
														end
														if b then
															for s, d in V, b, nil do
																local J = d[5]
																if b then
																	d = b[s]
																	if d then
																		local R = u(J)
																		N(Z, s, s + J - 1, 1, R)
																		d[4] = R
																		d[6] = 1
																		b[s] = nil
																	end
																end
															end
														end
														return Z[E[t]](S(Z[A[t]], 1, Z[A[t]].n))
													end
												else
													q = E[t]
													Z[q], Z[q + 1] = _[t], A[t]
												end
											else
												if Q < 152 then
													q, X = F[t], Z[E[t]]
													Z[q + 1] = X
													Z[q] = X[P[t]]
												else
													if Q ~= 153 then
														t = if Z[E[t]] <= A[t] then t else F[t]
													else
														local s, d, J = E[t], _[t], P[t]
														local R, I = w(d, 4294967295), w(J, 4294967295)
														local d, FD, MD, _D =
															w(R, 65535), f(R, 16), w(I, 65535), f(I, 16)
														J = w(d * MD + k(w(d * _D + FD * MD, 65535), 16), 4294967295)
														R = nil
														repeat
															d = J % 4294967296
															if d ~= d then
																R = 0
																break
															end
															R = d - d % 1
														until true
														Z[s] = R
													end
												end
											end
										else
											if Q >= 160 then
												if Q >= 161 then
													if Q == 162 then
														q = O[F[t]]
														q[4][q[6]] = D[t]
													else
														Z[F[t]] = A[t] * Z[E[t]]
													end
												else
													X, q = A[t], F[t] + 1
													for s = 1, E[t], 1 do
														X = w(l(X, (k(X, 13))), 536870911)
														X = l(X, (f(X, 13)))
														X = w(l(X, (k(X, 14))), 536870911)
														E[q] = l(E[q], (w(f(X, 0), 127)))
														A[q] = l(A[q], (w(f(X, 7), 127)))
														F[q] = l(F[q], (w(f(X, 14), 127)))
														M[q] = l(M[q], (w(f(X, 21), 127)))
														q = q + 1
													end
													M[t] = 145
												end
											else
												if Q < 158 then
													Z[F[t]] = Z[E[t]](S(Z[A[t]], 1, Z[A[t]].n))
												elseif Q ~= 159 then
													Z[F[t]] = Z[A[t]] * D[t]
												else
													if m then
														for s in V, m, nil do
															local d = m[s]
															if d then
																d[4] = d
																d[5] = Z[s]
																d[6] = 5
																m[s] = nil
															end
														end
													end
													if b then
														for s, d in V, b, nil do
															local J = d[5]
															if b then
																d = b[s]
																if d then
																	local R = u(J)
																	N(Z, s, s + J - 1, 1, R)
																	d[4] = R
																	d[6] = 1
																	b[s] = nil
																end
															end
														end
													end
													return _[t], D[t]
												end
											end
										end
									end
								end
							else
								if Q >= 126 then
									if Q < 138 then
										if Q < 132 then
											if Q >= 129 then
												if Q < 130 then
													t = if Z[F[t]] < Z[E[t]] then t else A[t]
												else
													if Q == 131 then
														p[_[t]] = P[t]
													else
														Z[E[t]] = not Z[F[t]]
													end
												end
											else
												if Q < 127 then
													if m then
														for s in V, m, nil do
															local d = m[s]
															if d then
																d[4] = d
																d[5] = Z[s]
																d[6] = 5
																m[s] = nil
															end
														end
													end
													if b then
														for s, d in V, b, nil do
															local J = d[5]
															if b then
																d = b[s]
																if d then
																	local R = u(J)
																	N(Z, s, s + J - 1, 1, R)
																	d[4] = R
																	d[6] = 1
																	b[s] = nil
																end
															end
														end
													end
													return Z[A[t]](D[t])
												elseif Q ~= 128 then
													Z[E[t]] = Z[F[t]] <= P[t]
												else
													if m then
														for s in V, m, nil do
															local d = m[s]
															if d then
																d[4] = d
																d[5] = Z[s]
																d[6] = 5
																m[s] = nil
															end
														end
													end
													if b then
														for s, d in V, b, nil do
															local J = d[5]
															if b then
																d = b[s]
																if d then
																	local R, I = s + J - 1, u(J)
																	N(Z, s, R, 1, I)
																	d[4] = I
																	d[6] = 1
																	b[s] = nil
																end
															end
														end
													end
													return Z[E[t]], P[t]
												end
											end
										else
											if Q < 135 then
												if Q < 133 then
													q = A[t]
													Z[q], Z[q + 1] = E[t], Z[F[t]]
												else
													if Q ~= 134 then
														Z[E[t]] = l(Z[F[t]], Z[A[t]])
													else
														Z[A[t]](Z[E[t]])
													end
												end
											else
												if Q >= 136 then
													if Q ~= 137 then
														O[A[t]][D[t]] = F[t]
													else
														local s, d, J = E[t], F[t], B[6]
														local R = l(J[s], 231503553)
														J[s] = R
														s, J = B[5], R + 1
														R = K(s, J)
														local I, FD
														if R < 128 then
															I, FD = R, J + 1
														else
															local MD = K(s, J + 1)
															if MD < 128 then
																I, FD = R - 128 + MD * 128, J + 2
															else
																local _D = K(s, J + 2)
																if _D < 128 then
																	I, FD =
																		R - 128 + (MD - 128) * 16384 + _D * 128, J + 3
																else
																	local BD = K(s, J + 3)
																	I, FD =
																		(R - 128) * 2097152
																			+ (MD - 128) * 128
																			+ (_D - 128)
																			+ BD % 128 * 16384
																			+ (BD - BD % 128) * 2097152,
																		J + 4
																end
															end
														end
														J, R = d * 16843009, FD + I
														local MD = R - I % 4
														for I = FD, MD - 1, 4 do
															g(s, I, (l(h(s, I), J)))
														end
														for J = MD, R - 1, 1 do
															x(s, J, (l(K(s, J), d)))
														end
														E[t] = 136
														F[t] = 120
														A[t] = 164
														M[t] = 145
													end
												else
													Z[E[t]] = Z[F[t]] - A[t]
												end
											end
										end
									else
										if Q < 144 then
											if Q >= 141 then
												if Q < 142 then
													r = H
													H, q = { [9] = U, [5] = C, [8] = j, [7] = r, [6] = a }, A[t]
													j, U = Z[q + 2] + 0, Z[q + 1] + 0
													a = Z[q] - j
													t = E[t]
												else
													if Q == 143 then
														Z[F[t]] = Z[E[t]][A[t]]
													else
														Z[E[t]] = p[P[t]][Z[F[t]]]
													end
												end
											else
												if Q >= 139 then
													if Q ~= 140 then
														p[P[t]] = Z[E[t]]
													else
														Z[F[t]](P[t], Z[E[t]])
													end
												else
													local r, s, d = A[t], Z[F[t]], E[t]
													local J, R = w(s, 4294967295), w(d, 4294967295)
													local d, I, FD, MD = w(J, 65535), f(J, 16), w(R, 65535), f(R, 16)
													s = w(d * FD + k(w(d * MD + I * FD, 65535), 16), 4294967295)
													FD = nil
													repeat
														J = s % 4294967296
														if J ~= J then
															FD = 0
															break
														end
														FD = J - J % 1
													until true
													Z[r] = FD
												end
											end
										else
											if Q >= 147 then
												if Q >= 149 then
													if Q == 150 then
														T[D[t]] = Z[F[t]]
													else
														Z[F[t]] = W(Z[A[t]], E[t])
													end
												elseif Q ~= 148 then
													local r, s, d = E[t], Z[A[t]]
													repeat
														local J = s % 4294967296
														if J ~= J then
															d = 0
															break
														end
														d = J - J % 1
													until true
													Z[r] = d
												else
													Z[A[t]] = Z[F[t]] / D[t]
												end
											else
												if Q < 145 then
													t = if Z[E[t]] ~= _[t] then A[t] else t
												else
													if not (Q ~= 146) then
														Z[F[t]] = not (Z[A[t]] <= E[t])
													end
												end
											end
										end
									end
								else
									if Q < 113 then
										if Q >= 107 then
											if Q >= 110 then
												if Q >= 111 then
													if Q ~= 112 then
														q = Z[A[t]]
														Z[E[t]] = y(S(q, F[t], q.n))
													else
														Z[F[t]](D[t], P[t])
													end
												else
													q = O[F[t]]
													q[4][q[6]] = Z[E[t]]
												end
											else
												if Q >= 108 then
													if Q ~= 109 then
														Z[E[t]] = A[t] + Z[F[t]]
													else
														Z[A[t]] = Z[F[t]] <= Z[E[t]]
													end
												else
													if m then
														for r in V, m, nil do
															local s = m[r]
															if s then
																s[4] = s
																s[5] = Z[r]
																s[6] = 5
																m[r] = nil
															end
														end
													end
													if b then
														for r, s in V, b, nil do
															local d = s[5]
															if b then
																s = b[r]
																if s then
																	local J, R = r + d - 1, u(d)
																	N(Z, r, J, 1, R)
																	s[4] = R
																	s[6] = 1
																	b[r] = nil
																end
															end
														end
													end
													return D[t], Z[A[t]]
												end
											end
										else
											if Q < 104 then
												if Q >= 102 then
													if Q == 103 then
														Z[A[t]] = Z[E[t]] + Z[F[t]]
													else
														Z[E[t]] = Z[F[t]] % A[t]
													end
												else
													q = F[t]
													local r, s, d = a()
													if r then
														Z[q] = s
														Z[q + 1] = d
														t = A[t]
													else
														t = E[t]
													end
													X, n, G = r, s, d
												end
											else
												if Q < 105 then
													Z[E[t]] = Z[F[t]] .. P[t]
												elseif Q ~= 106 then
													Z[F[t]][P[t]] = E[t]
												else
													Z[F[t]] = w(Z[E[t]], Z[A[t]])
												end
											end
										end
									else
										if Q >= 119 then
											if Q < 122 then
												if Q < 120 then
													p[_[t]][D[t]] = P[t]
												elseif Q == 121 then
													Z[A[t]] = T[E[t]]
												else
													Z[E[t]][P[t]] = Z[F[t]]
												end
											else
												if Q < 124 then
													if Q ~= 123 then
														Z[F[t]] = Z[A[t]] > Z[E[t]]
													else
														a, U, j = H[6], H[9], H[8]
														C, H = H[5], H[7]
													end
												else
													if Q ~= 125 then
														if m then
															for r in V, m, nil do
																local s = m[r]
																if s then
																	s[4] = s
																	s[5] = Z[r]
																	s[6] = 5
																	m[r] = nil
																end
															end
														end
														if b then
															for r, s in V, b, nil do
																local H = s[5]
																if b then
																	s = b[r]
																	if s then
																		local C = u(H)
																		N(Z, r, r + H - 1, 1, C)
																		s[4] = C
																		s[6] = 1
																		b[r] = nil
																	end
																end
															end
														end
														return Z[E[t]], Z[F[t]], Z[A[t]]
													else
														Z[F[t]] = l(Z[E[t]], P[t])
													end
												end
											end
										else
											if Q >= 116 then
												if Q < 117 then
													Z[E[t]] = #Z[A[t]]
												elseif Q ~= 118 then
													Z[F[t]](P[t], S(Z[E[t]], 1, Z[E[t]].n))
												else
													Z[F[t]] = not (D[t] <= Z[A[t]])
												end
											else
												if Q >= 114 then
													if Q ~= 115 then
														q = O[F[t]]
														q[4][q[6]][P[t]] = D[t]
													else
														Z[E[t]] = Z[F[t]] >= Z[A[t]]
													end
												else
													t = F[t]
												end
											end
										end
									end
								end
							end
						else
							if Q >= 50 then
								if Q < 75 then
									if Q >= 62 then
										if Q >= 68 then
											if Q < 71 then
												if Q < 69 then
													Z[F[t]] = not (A[t] < Z[E[t]])
												elseif Q == 70 then
													Z[E[t]][P[t]] = _[t]
												else
													Z[E[t]] = Z[F[t]] / A[t]
												end
											else
												if Q >= 73 then
													if Q == 74 then
														Z[A[t]] = TD(Z[F[t]])
													else
														Z[E[t]] = Z[F[t]] // Z[A[t]]
													end
												else
													if Q ~= 72 then
														if m then
															for r in V, m, nil do
																local s = m[r]
																if s then
																	s[4] = s
																	s[5] = Z[r]
																	s[6] = 5
																	m[r] = nil
																end
															end
														end
														if b then
															for r, s in V, b, nil do
																local H = s[5]
																if b then
																	s = b[r]
																	if s then
																		local C, d = r + H, u(H)
																		N(Z, r, C - 1, 1, d)
																		s[4] = d
																		s[6] = 1
																		b[r] = nil
																	end
																end
															end
														end
														return Z[F[t]]()
													else
														q, X, n = A[t], E[t], F[t]
														G, e = q + n - 1, q + X
														v = Z[e]
														Y = v.n
														o = X + Y - 1
														v.n = o
														N(v, 1, Y, X, v)
														N(Z, q + 1, e - 1, 1, v)
														L = y(Z[q](S(v, 1, v.n)))
														N(L, 1, n, q, Z)
													end
												end
											end
										else
											if Q < 65 then
												if Q >= 63 then
													if Q == 64 then
														T[E[t]] = Z[F[t]]
													else
														t = if Z[F[t]] then E[t] else A[t]
													end
												else
													q = A[t]
													Z[q], Z[q + 1] = E[t], _[t]
												end
											else
												if Q >= 66 then
													if Q == 67 then
														Z[F[t]] = Z[A[t]] == D[t]
													else
														Z[A[t]](Z[F[t]], S(Z[E[t]], 1, Z[E[t]].n))
													end
												else
													Z[A[t]] = p[_[t]][D[t]]
												end
											end
										end
									else
										if Q >= 56 then
											if Q < 59 then
												if Q >= 57 then
													if Q == 58 then
														q, X, n, G =
															E[t],
															F[t],
															l(c, w(f(c, 14), 262143), (w(f(c, 28), 15))),
															A[t]
														e = X < 2097152 and 7 or 14
														v, Y = w(X, k(1, e) - 1), f(X, e)
														A[t] = l(G, 37, (w(f(n, 7), 127)))
														F[t] = l(v, 86, (w(f(n, 14), 127)))
														M[t] = l(Y, 114, (w(f(n, 21), 127)))
														E[t] = l(q, 10, (w(n, 127)))
														t -= 1
													else
														q = A[t]
														n = q + F[t]
														if m then
															for r in V, m, nil do
																local s = m[r]
																if s then
																	s[4] = s
																	s[5] = Z[r]
																	s[6] = 5
																	m[r] = nil
																end
															end
														end
														if b then
															for r, s in V, b, nil do
																local H = s[5]
																if b then
																	s = b[r]
																	if s then
																		local L = u(H)
																		N(Z, r, r + H - 1, 1, L)
																		s[4] = L
																		s[6] = 1
																		b[r] = nil
																	end
																end
															end
														end
														return Z[q](S(Z, q + 1, n))
													end
												else
													if m then
														for r in V, m, nil do
															local s = m[r]
															if s then
																s[4] = s
																s[5] = Z[r]
																s[6] = 5
																m[r] = nil
															end
														end
													end
													if b then
														for r, s in V, b, nil do
															local H = s[5]
															if b then
																s = b[r]
																if s then
																	local L = u(H)
																	N(Z, r, r + H - 1, 1, L)
																	s[4] = L
																	s[6] = 1
																	b[r] = nil
																end
															end
														end
													end
													return Z[A[t]](Z[E[t]], _[t])
												end
											else
												if Q >= 60 then
													if Q == 61 then
														Z[A[t]] = Z
													else
														Z[E[t]] = Z[A[t]] + F[t]
													end
												else
													Z[E[t]] = l(Z[A[t]], F[t])
												end
											end
										else
											if Q < 53 then
												if Q >= 51 then
													if Q == 52 then
														Z[A[t]] = p[_[t]]
													else
														Z[A[t]] = Z[F[t]] + D[t]
													end
												else
													Z[A[t]] = y(Z[E[t]]())
												end
											else
												if Q >= 54 then
													if Q ~= 55 then
														c = Z[E[t]]
													else
														Z[A[t]] = Z[F[t]]
													end
												else
													q = E[t]
													Z[q], Z[q + 1] = _[t], P[t]
												end
											end
										end
									end
								else
									if Q >= 88 then
										if Q < 94 then
											if Q >= 91 then
												if Q >= 92 then
													if Q == 93 then
														q, X, n, G =
															l(c, w(f(c, 14), 262143), (w(f(c, 28), 15))),
															A[t],
															E[t],
															F[t]
														e = X < 16384 and 7 or (X < 2097152 and 14 or 21)
														v, Y = f(X, e), w(X, k(1, e) - 1)
														E[t] = l(n, 122, (w(q, 127)))
														F[t] = l(G, 68, (w(f(q, 14), 127)))
														M[t] = l(v, 28, (w(f(q, 21), 127)))
														A[t] = l(Y, 13, (w(f(q, 7), 127)))
														t -= 1
													else
														if m then
															for r in V, m, nil do
																local s = m[r]
																if s then
																	s[4] = s
																	s[5] = Z[r]
																	s[6] = 5
																	m[r] = nil
																end
															end
														end
														if b then
															for r, s in V, b, nil do
																local H = s[5]
																if b then
																	s = b[r]
																	if s then
																		local L = u(H)
																		N(Z, r, r + H - 1, 1, L)
																		s[4] = L
																		s[6] = 1
																		b[r] = nil
																	end
																end
															end
														end
														return D[t], S(Z[F[t]], 1, Z[F[t]].n)
													end
												else
													t = if Z[F[t]] < E[t] then t else A[t]
												end
											else
												if Q >= 89 then
													if Q == 90 then
														t = if Z[E[t]] ~= Z[A[t]] then F[t] else t
													else
														q = O[A[t]]
														q[4][q[6]][D[t]] = F[t]
													end
												else
													if m then
														for r in V, m, nil do
															local s = m[r]
															if s then
																s[4] = s
																s[5] = Z[r]
																s[6] = 5
																m[r] = nil
															end
														end
													end
													if b then
														for r, s in V, b, nil do
															local H = s[5]
															if b then
																s = b[r]
																if s then
																	local L = u(H)
																	N(Z, r, r + H - 1, 1, L)
																	s[4] = L
																	s[6] = 1
																	b[r] = nil
																end
															end
														end
													end
													return Z[A[t]]
												end
											end
										else
											if Q < 97 then
												if Q >= 95 then
													t = if Q == 96
														then if Z[E[t]] < P[t] then t else F[t]
														else if E[t] <= Z[F[t]] then t else A[t]
												else
													if m then
														for r in V, m, nil do
															local s = m[r]
															if s then
																s[4] = s
																s[5] = Z[r]
																s[6] = 5
																m[r] = nil
															end
														end
													end
													if b then
														for r, s in V, b, nil do
															local H = s[5]
															if b then
																s = b[r]
																if s then
																	local L, o = r + H, u(H)
																	N(Z, r, L - 1, 1, o)
																	s[4] = o
																	s[6] = 1
																	b[r] = nil
																end
															end
														end
													end
													return S(Z[F[t]], 1, Z[F[t]].n)
												end
											else
												if Q >= 99 then
													if Q ~= 100 then
														q = A[t]
														X, n, G, e = Z[q], Z[q + 1], Z[q + 2], Z[q + 3]
														Z[q] = X(n, G, e)
													else
														Z[F[t]] = Z[A[t]][Z[E[t]]]
													end
												else
													if Q == 98 then
														Z[A[t]](Z[F[t]], D[t])
													else
														O[F[t]][D[t]] = P[t]
													end
												end
											end
										end
									else
										if Q >= 81 then
											if Q >= 84 then
												if Q < 86 then
													if Q == 85 then
														a += j
														q = if j <= 0 then a >= U else a <= U
														if q then
															Z[F[t]] = a
															t = E[t]
														else
															t = A[t]
														end
													else
														Z[E[t]] = O[F[t]]
													end
												else
													if Q ~= 87 then
														Z[A[t]] = E[t]
													else
														Z[E[t]] = Z[F[t]] * Z[A[t]]
													end
												end
											else
												if Q >= 82 then
													if Q == 83 then
														Z[A[t]] = Z[F[t]] < D[t]
													else
														local r, s, j = A[t], Z[E[t]], Z[F[t]]
														local H, L = w(s, 4294967295), w(j, 4294967295)
														local s, U, o, C = w(H, 65535), f(H, 16), w(L, 65535), f(L, 16)
														j = w(s * o + k(w(s * C + U * o, 65535), 16), 4294967295)
														o = nil
														repeat
															C = j % 4294967296
															if C ~= C then
																o = 0
																break
															end
															o = C - C % 1
														until true
														Z[r] = o
													end
												else
													t = Z[F[t]]
												end
											end
										else
											if Q < 78 then
												if Q < 76 then
													t = if F[t] < Z[A[t]] then t else E[t]
												else
													if Q ~= 77 then
														q, X, n = F[t], E[t], A[t]
														G, e, v = q + n - 1, q + X, y(Z[q](S(Z, q + 1, q + X)))
														N(v, 1, n, q, Z)
													else
														Z[E[t]] = T[P[t]]
													end
												end
											else
												if Q >= 79 then
													if Q == 80 then
														Z[A[t]] = Z[E[t]] ~= _[t]
													else
														Z[E[t]] = not (Z[F[t]] < P[t])
													end
												else
													Z[E[t]] = Z[F[t]] ~= A[t]
												end
											end
										end
									end
								end
							else
								if Q >= 25 then
									if Q < 37 then
										if Q >= 31 then
											if Q >= 34 then
												if Q >= 35 then
													if Q ~= 36 then
														t = if D[t] < Z[F[t]] then t else A[t]
													else
														q = A[t]
														local T, r = a()
														if T then
															Z[q] = r
															t = E[t]
														else
															t = F[t]
														end
														X, n = T, r
													end
												else
													if m then
														for T in V, m, nil do
															local r = m[T]
															if r then
																r[4] = r
																r[5] = Z[T]
																r[6] = 5
																m[T] = nil
															end
														end
													end
													if b then
														for T, r in V, b, nil do
															local s = r[5]
															if b then
																r = b[T]
																if r then
																	local j, m = T + s, u(s)
																	N(Z, T, j - 1, 1, m)
																	r[4] = m
																	r[6] = 1
																	b[T] = nil
																end
															end
														end
													end
													return Z[A[t]], Z[E[t]]
												end
											else
												if Q >= 32 then
													if Q == 33 then
														Z[A[t]] = not (Z[F[t]] <= D[t])
													else
														p[D[t]][P[t]] = Z[F[t]]
													end
												else
													t = if Z[E[t]] <= Z[F[t]] then t else A[t]
												end
											end
										else
											if Q >= 28 then
												if Q < 29 then
													Z[A[t]] = f(Z[E[t]], F[t])
												elseif Q == 30 then
													Z[A[t]] = w(Z[E[t]], F[t])
												else
													local T, r, s =
														E[t], l(A[t], (w(l(c, (w(f(c, 29), 7))), 536870911))), B[6]
													local j = l(s[T], 231503553)
													s[T] = j
													T, s = B[5], j + 1
													j = K(T, s)
													local B, m
													if j < 128 then
														B, m = j, s + 1
													else
														local H = K(T, s + 1)
														if H < 128 then
															B, m = j - 128 + H * 128, s + 2
														else
															local a = K(T, s + 2)
															if a < 128 then
																B, m = j - 128 + (H - 128) * 16384 + a * 128, s + 3
															else
																local L = K(T, s + 3)
																B, m =
																	(j - 128) * 2097152
																		+ (H - 128) * 128
																		+ (a - 128)
																		+ L % 128 * 16384
																		+ (L - L % 128) * 2097152,
																	s + 4
															end
														end
													end
													j, s = r * 16843009, m + B
													local H = s - B % 4
													for B = m, H - 1, 4 do
														g(T, B, (l(h(T, B), j)))
													end
													for B = H, s - 1, 1 do
														x(T, B, (l(K(T, B), r)))
													end
													E[t] = 79
													A[t] = 57
													F[t] = 137
													M[t] = 145
												end
											else
												if Q >= 26 then
													if Q ~= 27 then
														Z[F[t]] = Z[E[t]] - P[t]
													else
														q = E[t]
														Z[q], Z[q + 1] = A[t], F[t]
													end
												else
													Z[E[t]][Z[A[t]]] = Z[F[t]]
												end
											end
										end
									else
										if Q < 43 then
											if Q < 40 then
												if Q >= 38 then
													if Q == 39 then
														Z[F[t]](S(Z[A[t]], 1, Z[A[t]].n))
													else
														Z[E[t]] = k(Z[A[t]], F[t])
													end
												else
													q = F[t]
													Z[q], Z[q + 1] = Z[A[t]], D[t]
												end
											else
												if Q < 41 then
													Z[F[t]] = Z[E[t]] ~= Z[A[t]]
												elseif Q ~= 42 then
													Z[A[t]](Z[F[t]], Z[E[t]])
												else
													Z[F[t]] = Z[E[t]] > P[t]
												end
											end
										else
											if Q < 46 then
												if Q >= 44 then
													if Q == 45 then
														q = E[t]
														X, n, G = Z[q], Z[q + 1], Z[q + 2]
														Z[q] = X(n, G)
													else
														Z[F[t]][E[t]] = P[t]
													end
												else
													Z[F[t]] = c
												end
											else
												if Q < 48 then
													if Q ~= 47 then
														Z[E[t]] = Z[A[t]] .. Z[F[t]]
													else
														Z[A[t]] = z
													end
												else
													if Q ~= 49 then
														t = if P[t] <= Z[E[t]] then t else F[t]
													else
														X, q =
															(l(A[t], (w(l(z, (w(f(z, 29), 7))), 536870911)))), E[t] + 1
														for T = 1, F[t], 1 do
															X = w(l(X, (k(X, 13))), 536870911)
															X = l(X, (f(X, 13)))
															X = w(l(X, (k(X, 14))), 536870911)
															E[q] = l(E[q], (w(f(X, 0), 127)))
															A[q] = l(A[q], (w(f(X, 7), 127)))
															F[q] = l(F[q], (w(f(X, 14), 127)))
															M[q] = l(M[q], (w(f(X, 21), 127)))
															q = q + 1
														end
														M[t] = 145
													end
												end
											end
										end
									end
								else
									if Q < 12 then
										if Q < 6 then
											if Q < 3 then
												if Q < 1 then
													Z[A[t]] = F[t] - Z[E[t]]
												else
													if Q ~= 2 then
														Z[E[t]] = _[t]
													else
														q, X, n = A[t], F[t], E[t]
														G = q + X
														Z[q] = y(Z[q](S(Z, q + 1, G)))
													end
												end
											else
												if Q >= 4 then
													if Q == 5 then
														Z[E[t]] = {}
													else
														q = O[E[t]]
														Z[F[t]] = q[4][q[6]][P[t]]
													end
												else
													Z[F[t]] = y(Z[A[t]](D[t]))
												end
											end
										else
											if Q < 9 then
												if Q < 7 then
													Z[E[t]] = Z[F[t]] < Z[A[t]]
												elseif Q ~= 8 then
													Z[E[t]] = -Z[A[t]]
												else
													Z[F[t]] = O[A[t]][Z[E[t]]]
												end
											else
												if Q < 10 then
													Z[A[t]] = Z[E[t]] < F[t]
												else
													if Q ~= 11 then
														t = if Z[F[t]] <= D[t] then t else A[t]
													else
														Z[F[t]](D[t])
													end
												end
											end
										end
									else
										if Q < 18 then
											if Q < 15 then
												if Q < 13 then
													q = F[t]
													Z[q], Z[q + 1] = P[t], Z[E[t]]
												else
													if Q ~= 14 then
														Z[A[t]] = Z[F[t]](D[t])
													else
														p[D[t]][Z[F[t]]] = Z[A[t]]
													end
												end
											else
												if Q < 16 then
													Z[E[t]] = W(Z[A[t]], _[t])
												elseif Q ~= 17 then
													Z[A[t]] = Z[E[t]][_[t]]
												else
													Z[A[t]] = O[E[t]][_[t]]
												end
											end
										else
											if Q < 21 then
												if Q >= 19 then
													if Q ~= 20 then
														O[F[t]][P[t]] = Z[E[t]]
													else
														q, X, n = F[t], E[t], A[t]
														G = q + X
														e = Z[G]
														v = e.n
														Y = X + v - 1
														e.n = Y
														N(e, 1, v, X, e)
														N(Z, q + 1, G - 1, 1, e)
														Z[q] = y(Z[q](S(e, 1, e.n)))
													end
												else
													local T, M, B = A[t], _[t], Z[E[t]]
													local _, r = w(M, 4294967295), w(B, 4294967295)
													local B, D, P, s = w(_, 65535), f(_, 16), w(r, 65535), f(r, 16)
													M = w(B * P + k(w(B * s + D * P, 65535), 16), 4294967295)
													r = nil
													repeat
														D = M % 4294967296
														if D ~= D then
															r = 0
															break
														end
														r = D - D % 1
													until true
													Z[T] = r
												end
											else
												if Q >= 23 then
													if Q ~= 24 then
														Z[E[t]] = Z[F[t]] >= A[t]
													else
														Z[F[t]] = Z[E[t]] > A[t]
													end
												else
													if Q == 22 then
														Z[E[t]] = Z[F[t]] - Z[A[t]]
													else
														q = O[E[t]]
														Z[F[t]] = q[4][q[6]][Z[A[t]]]
													end
												end
											end
										end
									end
								end
							end
						end
						t = t + 1
					end
				end
			end
		end
	end,
	TD = getfenv(),
	n = function(T, F, M, _, B, t, Q, r)
		if Q <= 157 then
			local D = T[64](r, M)
			return 128 > D and 56 or 65, B, F, _, D
		elseif Q <= 158 then
			local Q = _ - 665
			local r, D, P = T[109](Q), T[109](Q), 1 + 0
			local T = 1 - P
			return 122, { nil, P, Q + 0, T, B }, F, r, D
		else
			return 19, B, M + 1, _, t
		end
	end,
	qJ = function(T, F, M, _, B, t, Q, r, D, P)
		if _ <= 0 then
			return 59, P, B - 128 + Q * 128, 2, r, F, M
		elseif _ <= 1 then
			local _, s, A, E = P[1], t(D), T[66], Q + B
			local t = T[64](M, E)
			return 128 > t and 137 or 129, _, s, A, E, t, M
		else
			return 114, P, B, Q, r, F, 1 + M
		end
	end,
	[114] = buffer.writef64,
	[11574] = function(T, T, T, T, T)
		return function(T, T)
			local F = T[1]
			return function()
				if Settings["Auto Finish Train Quest"] then
					if Settings["Stack Train With Trial Race"] then
						if CheckGoTrain() then
							return
						end
					end
				end
				local T = game.Lighting.ClockTime
				if
					(CheckMoon() == "Full Moon" and not (T > 5 and T < 12) or CheckMoon() == "Next Night")
					and Settings["Hop Server [Trial Or Pull Lever]"]
				then
					if getgenv().TurnOffHOPSVPullAndTrial then
						getgenv().TurnOffHOPSVPullAndTrial:SetStage(false)
					end
					task.wait(3)
				elseif Settings["Hop Server [Trial Or Pull Lever]"] then
					HopServer()
					return
				end
				T = GetTempleOfTime()
				if not T then
					if not (VerifyNearbyTrial()) then
						toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
						return
					end
				end
				if
					T and T.FFABorder:FindFirstChild("Forcefield") and T.FFABorder.Forcefield.Transparency == 1
					or VerifyNearbyTrial()
				then
					if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
						if VerifyNearbyTrial() then
							if not getgenv().VerifyTrial then
								getgenv().VerifyTrial = true
							end
						end
						repeat
							wait()
						until VerifyNearbyTrial()
							or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
						local M = game.Players.LocalPlayer.Data.Race.Value
						if M == "Human" then
							while true do
								task.wait()
								local _ = TrialHuman()
								if _ then
									while true do
										task.wait()
										sizepart(_)
										if Settings["Select Weapon"] == "Blox Fruit" then
											toTarget(
												CFrame.new(_.HumanoidRootPart.Position)
													* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
											)
										else
											toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
										end
										ClickM1(_)
										UsedualFlock()
										local B = IsMobAlive(_)
										if
											(
												if B
													then not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
													else not B
											)
											or (
													game.Players.LocalPlayer.Character.HumanoidRootPart.Position
													- game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position
												).Magnitude
												> 1000
										then
											break
										end
									end
								end
								_ = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
								if
									if _
										then (
											game.Players.LocalPlayer.Character.HumanoidRootPart.Position
											- game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position
										).Magnitude > 1000
										else not _
								then
									break
								end
							end
						elseif M == "Skypiea" then
							while true do
								task.wait()
								if game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"] then
									if
										(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService(
											"Workspace"
										)._WorldOrigin.Locations["Trial of the King"].CFrame.Position).Magnitude
										<= 1000
									then
										toTarget(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.CFrame)
										task.wait(3)
									end
								end
								local _ =
									game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
								local B = if _
									then workspace.Map:FindFirstChild("Temple of Time")
										and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0
									else not _
								_ = B
									or F:DistanceFromCharacter(
											game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.Position
										)
										> 1000
								if _ then
									break
								end
							end
						elseif M == "Fishman" then
							local _ = if game:GetService("Workspace")._WorldOrigin.Locations
									:FindFirstChild("Trial of Water")
								then game:GetService("Workspace")._WorldOrigin.Locations
									:FindFirstChild("Trial of Water")
								else nil
							if _ and (_.Position - F.Character.HumanoidRootPart.Position).Magnitude < 1500 then
								local _ = GetSeaBeastTrial()
								while true do
									task.wait()
									if _ then
										local B = _:FindFirstChild("HumanoidRootPart")
										getgenv().AimPos = CFrame.new(B.Position.X, 40, B.Position.Z)
										TeleportSeabeast2(_)
										if F:DistanceFromCharacter(B.Position) < 400 then
											AutoAllSkill()
										end
									end
									local B = (if _ then not _.Parent else not _)
										or _.Health.Value == 0
										or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
										or workspace.Map:FindFirstChild("Temple of Time")
											and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0
									local _ = B
										or F:DistanceFromCharacter(
												game:GetService("Workspace")._WorldOrigin.Locations
													:FindFirstChild("Trial of Water").Position
											)
											> 1000
									if _ then
										break
									end
								end
							end
						elseif M == "Mink" then
							while true do
								task.wait()
								if
									(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService(
										"Workspace"
									)._WorldOrigin.Locations["Trial of Speed"].Position).Magnitude <= 1000
								then
									toTarget(game:GetService("Workspace").StartPoint.CFrame * CFrame.new(0, 2, 0))
								end
								local _ =
									game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
								local B = if _
									then F:DistanceFromCharacter(
										game:GetService("Workspace")._WorldOrigin.Locations
											:FindFirstChild("Trial of Speed").Position
									) > 1000
									else not _
								if B then
									break
								end
							end
						elseif M == "Ghoul" then
							while true do
								task.wait()
								local _ = TrialGhoul()
								if _ then
									while true do
										task.wait()
										sizepart(_)
										if Settings["Select Weapon"] == "Blox Fruit" then
											toTarget(
												CFrame.new(_.HumanoidRootPart.Position)
													* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
											)
										else
											toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
										end
										UsedualFlock()
										ClickM1(_)
										local B = IsMobAlive(_)
										local t = (
											if B
												then not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
												else not B
										)
											or F:DistanceFromCharacter(
													game:GetService("Workspace")._WorldOrigin.Locations
														:FindFirstChild("Trial of Carnage").Position
												)
												> 1000
										if t then
											break
										end
									end
								end
								_ = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
								local B = if _
									then F:DistanceFromCharacter(
										game:GetService("Workspace")._WorldOrigin.Locations
											:FindFirstChild("Trial of Carnage").Position
									) > 1000
									else not _
								if B then
									break
								end
							end
						elseif M == "Cyborg" then
							repeat
								task.wait()
								toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
							until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
						end
					else
						if not T then
							return
						end
						local M = T[F.Data.Race.Value .. "Corridor"].Door.Door.RightDoor.Union
						if F:DistanceFromCharacter(M.Position) > 8 then
							toTarget(M.CFrame)
						end
						if Settings["Multi Trial"] then
							if CheckMultiTeleDoor() then
								if F:DistanceFromCharacter(M.Position) <= 8 then
									game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
									task.wait()
									return
								end
							end
						end
						if Settings["Auto Turn On V3 Near Door"] then
							if CheckMultiPlayerNearDoor() then
								game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
								task.wait()
							end
						end
					end
				elseif getgenv().VerifyTrial then
					if not Settings["Multi Trial"] then
						if not Settings["Auto Reset Character"] then
							Settings["Auto Trial"] = false
							ToggleAutoTrial:SetStage(false)
						end
					end
					getgenv().VerifyTrial = false
				end
			end
		end
	end,
	ND = function(T, F, M, _, B, t, Q, r, D, P)
		if r <= 152 then
			return _ > 187 and 34 or 80, Q, P, F, t
		elseif r <= 153 then
			local _ = T[64](M, F + 3)
			local M, r, s, A = 2097152 * (t - 128), (B - 128) * 128, D - 128, _ % 128 * 16384
			local B = (_ - _ % 128) * 2097152 + (s + (A + M + r))
			return 33, Q, P, F + 4, B
		else
			local M = P + 1
			local _ = T[64](F, M)
			return 128 <= _ and 175 or 63, M, _, F, t
		end
	end,
	[16264] = function(T, T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			local t = T[5]
			return function()
				if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Check") == 2 then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Plz Turn Off", ShowTime = 5 })
					wait(5)
					return
				end
				if game.PlaceId ~= getgenv().CheckPlaceId2 then
					game:GetService("ReplicatedStorage").Remotes.CommF_
						:InvokeServer(unpack({ [1] = "TravelDressrosa" }))
					return
				end
				if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Check") then
					game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Buy")
					return
				end
				if if M[4][M[6]] then not M[4][M[6]] else not DetectItemPlr("Core Brain") then
					repeat
						wait(1)
						fireclickdetector(
							game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector
						)
					until DetectkeyCyborg("{color1_Green}Please supply a {item1} to continue.{color1_/}")
						or DetectkeyCyborg("{color1_Green}Supply a {item1} to continue.{color1_/}")
						or DetectkeyCyborg("{color1_Red}Microchip not found.{color1_/}")
					if DetectkeyCyborg("{color1_Red}Microchip not found.{color1_/}") then
						_[4][_[6]] = false
					elseif DetectkeyCyborg("{color1_Green}Please supply a {item1} to continue.{color1_/}") then
						_[4][_[6]] = true
					elseif DetectkeyCyborg("{color1_Green}Supply a {item1} to continue.{color1_/}") then
						_[4][_[6]] = true
					end
					M[4][M[6]] = true
				end
				if Settings["Auto Get Fully Cyborg"] and not CheckNameBoss("Order") and not _[4][_[6]] then
					if DetectItemPlr("Fist of Darkness") then
						wait(1)
						repeat
							wait()
							fireclickdetector(
								game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector
							)
						until not DetectItemPlr("Fist of Darkness")
						wait(0.5)
						ToggleAutoGetFullyCyborg:SetStage(false)
						_[4][_[6]] = true
					else
						if B[4][B[6]] >= 20 then
							if Settings["Auto Get Cyborg Hop Collect Chest"] then
								if not getgenv().DelayHop then
									task.delay(5, function()
										getgenv().DelayHop = true
										spawn(function()
											HopLessAll()
										end)
										spawn(function()
											HopServer()
										end)
										getgenv().DelayHop = false
									end)
								end
								return
							end
						end
						local T = GetNearestChest()
						if T then
							B[4][B[6]] += 1
							local F
							repeat
								task.wait()
								if
									(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - T.Position).Magnitude
									<= 5
								then
									if F then
										if tick() - F >= 5 then
											Instance.new("IntValue", T).Name = "Ignored"
											wait(0.5)
										end
									else
										F = tick()
									end
									local F, M = game, game
									F:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, M)
									wait()
									F, M = game, game
									F:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, M)
									TweenManager.CancelCurrent()
								else
								end
								toTarget(T.CFrame, true)
							until (if T then not T.Parent else not T)
								or not Settings["Auto Get Cyborg"]
								or T:GetAttribute("IsDisabled")
								or T:FindFirstChild("Ignored")
								or not T:FindFirstChild("TouchInterest")
						else
							local T = PathFindChest()
							if T then
								toTarget(T.Part.CFrame)
								if
									(T.Part.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
									or GetNearestChest()
								then
									Instance.new("IntValue", T).Name = "Ignored"
								end
							else
								print("delete")
								for T, T in
									pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren())
								do
									if T:FindFirstChild("Ignored") then
										T:FindFirstChild("Ignored"):Destroy()
									end
								end
							end
						end
					end
					return
				end
				if _[4][_[6]] then
					if DetectItemPlr("Core Brain") then
						fireclickdetector(
							game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector
						)
						return
					end
					local T = CheckNameBoss("Order")
					if T then
						while true do
							task.wait()
							sizepart(T)
							UsedualFlock()
							ClickM1(T)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(T.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							end
							local F = IsMobAlive(T)
							if if F then not Settings["Auto Get Cyborg"] else not F then
								break
							end
						end
					else
						local T = DetectItemPlr("Microchip")
						if if T then not T else game.Players.LocalPlayer.Data.Fragments.Value >= 1000 then
							BuyChipLaw()
							wait(2)
						elseif DetectItemPlr("Microchip") then
							fireclickdetector(
								game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector
							)
						end
					end
				end
			end
		end
	end,
	k = function(T, T, F, M, _, B, t, Q)
		if F <= 82 then
			if F <= 81 then
				return 116, T, t + 1, _
			else
				B[Q] = _ - _ % 1
				return 9, T, t, _
			end
		elseif F <= 83 then
			local B = _ - 128 + 128 * M
			return 3, T, t + 2, B
		elseif F <= 84 then
			return 90, T, 1 + t, _
		else
			return 68, 1 + T, t, _
		end
	end,
	[21] = coroutine.wrap,
	[8039] = function(T, T, T, T, T)
		return function(T, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			local t = T[5]
			return function()
				if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
					local T = F:GetAttribute("CurrentLocation")
					if if T then F:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not T then
						local Q = DetectNpc("Fossil Expert")
						if Q then
							toTarget(Q.HumanoidRootPart.CFrame)
							return
						end
					end
					if DetectLava() then
						local Q, r, D = next, workspace.Map.PrehistoricIsland:GetDescendants()
						for P, P in Q, r, D do
							if P.Name == "TouchInterest" then
								if P.Parent.Name ~= "TrialTeleport" then
									P:Destroy()
								end
							end
						end
					end
					if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
						DeleteLava()
					end
					T = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
					if
						if T
							then not T
							else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
					then
						if
							workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")
							and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt")
						then
							toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
							if
								F:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position)
								< 8
							then
								fireproximityprompt(
									workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt,
									1
								)
								wait(3)
							end
							return
						elseif not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")) then
							if not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")) then
								local T = DetectNpc("Fossil Expert")
								if T then
									toTarget(T.HumanoidRootPart.CFrame)
									return
								end
							end
						end
					else
						if M[4][M[6]] then
							local T = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
							while true do
								task.wait()
								toTarget(T.CFrame)
								local Q = F:DistanceFromCharacter(T.Position) <= 200 or DetectGolem()
								if Q or DetectRockVolcano() then
									break
								end
							end
							M[4][M[6]] = false
							return
						end
						local T = DetectGolem()
						if T then
							while true do
								task.wait()
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(0, 20, 7))
								if
									Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]"
								then
									if F:DistanceFromCharacter(T.HumanoidRootPart.Position) < 50 then
										KillRaidEnemy()
									end
								else
									equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
									getgenv().ClickM1Volcano(T)
								end
								if not getgenv().KillMobRaid then
									if Settings["Kill Aura Only Raid And Volcano"] then
										getgenv().KillMobRaid = true
										local Q = Settings["Time Delay Kill"] or 5
										T.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
										delay(Q, function()
											getgenv().KillMobRaid = false
										end)
									end
								end
								local Q = IsMobAlive(T)
								if if Q then not Settings["Auto Event Prehistoric Island"] else not Q then
									break
								end
							end
						end
						T = DetectRockVolcano()
						if T then
							if Settings["Fix Volcano Safe"] then
								local Q = DetectPositionVolcano()
								local r, r = CheckPosnearRock(Q, F.Character.HumanoidRootPart)
								local D = CheckPosnearRock(Q, T.WorldPivot)
								if F:DistanceFromCharacter(D) >= 400 then
									_[4][_[6]] = r + 1
									if r >= 7 then
										_[4][_[6]] = 1
									end
									local r = Q[_[4][_[6]]]
									toTarget(CFrame.new(r))
								else
									local _ = B[math.floor(T.WorldPivot.Position.Y)]
									repeat
										task.wait()
										if F:DistanceFromCharacter((T.WorldPivot * _).Position) > 8 then
											toTarget(T.WorldPivot * _)
										end
										if F:DistanceFromCharacter(T.WorldPivot.Position) < 100 then
											AutoUseSkillFixLava()
										end
										getgenv().AimPos = T.WorldPivot
										local _ = workspace.CurrentCamera
										t.Hit = T.WorldPivot
										t.Target = T
									until (if T then not T.Parent else not T)
										or not Settings["Auto Event Prehistoric Island"]
										or not RockGlowing(T)
										or DetectGolem()
									if not (DetectGolem()) then
										M[4][M[6]] = true
									end
									wait(1)
								end
							else
								local _ = B[math.floor(T.WorldPivot.Position.Y)]
								repeat
									task.wait()
									if F:DistanceFromCharacter((T.WorldPivot * _).Position) > 8 then
										toTarget(T.WorldPivot * _)
									end
									if F:DistanceFromCharacter(T.WorldPivot.Position) < 100 then
										AutoUseSkillFixLava()
									end
									getgenv().AimPos = T.WorldPivot
									local F = workspace.CurrentCamera
									t.Hit = T.WorldPivot
									t.Target = T
								until (if T then not T.Parent else not T)
									or not Settings["Auto Event Prehistoric Island"]
									or not RockGlowing(T)
									or DetectGolem()
								if not (DetectGolem()) then
									M[4][M[6]] = true
								end
							end
						end
					end
				end
			end
		end
	end,
	[2] = function(T, T, T, T, T)
		return function(T)
			local F = T[1]
			return function()
				local T = F.Character
				local M, _ = T and (T:FindFirstChild("RaceEnergy")), T and (T:FindFirstChild("RaceTransformed"))
				if M then
					if M.Value < 1 then
						return
					elseif _ then
						if _.Value then
							return
						end
					else
						return
					end
				else
					return
				end
				_ = F.Backpack:FindFirstChild("Awakening") or T:FindFirstChild("Awakening")
				if _ then
					_.RemoteFunction:InvokeServer(true)
				end
			end
		end
	end,
	[65] = function(T, T, T, T, T, T)
		return function(T, F, F)
			local F = T[1]
			return function()
				local T, M, _ = next, game:GetService("CollectionService"):GetTagged("_ChestTagged")
				local B, t, Q = 1 / 0
				for r, D in T, M, _ do
					if D:GetAttribute("IsDisabled") then
					else
						if D:FindFirstChild("Ignored") then
						else
							r = F:DistanceFromCharacter(D.Position)
							if r < B then
								local T = i
								B, t, Q = r, T, D
							else
							end
						end
					end
				end
				return Q
			end
		end
	end,
	[69] = setfenv,
	[103] = function(T, T, T)
		return function(T)
			return function(T, F, M)
				local _ = {}
				for B, B in pairs(T:GetChildren()) do
					if B:IsA("BasePart") then
						if (B.Position - F).Magnitude <= M then
							table.insert(_, B)
						end
					end
				end
				return _
			end
		end
	end,
	[6469] = function(T, T, T, T)
		return function(T)
			return function()
				local T = {}
				v28 = workspace:WaitForChild("Map"):WaitForChild("DracoTrial")
				local F = {
					"Relic1",
					"Relic2",
					"Relic3",
					"EndRelic1",
					"EndRelic2",
					"EndRelic3",
					"Door1",
					"Door2",
					"Door3",
					"Brazier1",
					"Brazier2",
					"Brazier3",
					"Center",
					"EndPlatform",
					"TeleportOut",
				}
				for M, M in pairs(F) do
					T[M] = v28:FindFirstChild(M, true)
				end
				local M, _, B = next, workspace._WorldOrigin:GetChildren()
				for t, t in M, _, B do
					if t:IsA("Model") then
						if t.Name == "Relic" then
							F = t:FindFirstChildWhichIsA("MeshPart")
							if F.Color == Color3.fromRGB(132, 203, 0) then
								T.RelicModel1 = t
							end
							if F.Color == Color3.fromRGB(232, 106, 110) then
								T.RelicModel2 = t
							end
							if F.Color == Color3.fromRGB(191, 153, 0) then
								T.RelicModel3 = t
							end
						end
					end
				end
				return T
			end
		end
	end,
	[76] = table.clear,
	[108] = buffer.writebits,
	LJ = function(T, F, M, _, B, t, Q, r, D)
		if F <= 135 then
			local P = T[64](t, 3 + M)
			local s, A, E, v = (D - 128) * 2097152, 128 * (B - 128), Q - 128, P % 128 * 16384
			local B = 2097152 * (P - P % 128) + (s + A) + E + v
			return 208, 4 + M, B, r, _
		elseif F <= 136 then
			local F = T[64](t, M + 2)
			return 128 > F and 110 or 29, M, D, r, F
		else
			return 177, M, D, r + 1, _
		end
	end,
	PJ = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v, j)
		if s <= 132 then
			local m = T[64](t, 1 + M)
			return m >= 128 and 65 or 180, j, m, E
		elseif s <= 133 then
			local s, m, q = P[1], P[3], P[5]
			local n, H = s + m, m <= 0
			s, m = n >= q, n <= q
			q = H and s or not H and m
			P[1] = n
			if q then
				return 102, j, D, n
			else
				return 159, j, D, E
			end
		else
			t(E, _, (Q(B, j, r)))
			local _ = 1
			T[22](T.pD, _, (T[8]((D + A * B) % 256, T[64](M, v + _), j)))
			return 198, T[99](T.pD, F), D, E
		end
	end,
	eJ = function(T, F, M, _, B, t, Q, r, D, P)
		if r <= 16 then
			local r = T[64](t, 3 + M)
			local M, t, s, A, E =
				(_ - 128) * 2097152, (F - 128) * 128, D - 128, 16384 * (r % 128), (r - r % 128) * 2097152
			return 15, B, A + (M + s + E + t), F
		else
			local M = T[64](P, 3 + B)
			local T, t, r, P = (F - 128) * 2097152, (D - 128) * 128, Q - 128, 16384 * (M % 128)
			local F = (M - M % 128) * 2097152 + (P + t) + (r + T)
			return 7, B + 4, _, F
		end
	end,
	V = function(T, ...)
		return (...)()
	end,
	[37] = coroutine.yield,
	[10615] = function(T, T, T, T)
		return function(T)
			local F = T[1]
			local M = T[2]
			return function()
				local T = 1
				while true do
					if T <= 0 then
						return
					else
						F[4][F[6]] = F[4][F[6]] - F[4][F[6]] % 2 + 1
						M[4][M[6]] = (219217 * M[4][M[6]] + 258319679) % 268435456
						M[4][M[6]], T = (867185 * M[4][M[6]] + 242261941) % 268435456, 0
					end
				end
			end
		end
	end,
	[64] = buffer.readu8,
	[2163] = function(T, T, T, T)
		return function(T)
			return function()
				local T, F, M, _ = {}, next, game.Workspace.Characters:GetChildren()
				for B, B in F, M, _ do
					if B:IsA("Model") then
						if B.Name ~= game.Players.LocalPlayer.Name then
							if B:FindFirstChild("HumanoidRootPart") then
								if B:FindFirstChild("Humanoid") then
									if B.Humanoid.Health > 0 then
										if
											(B.HumanoidRootPart.Position - Vector3.new(
												28718.068359375,
												14887.5625,
												-60.5482177734375
											)).Magnitude <= 400
										then
											table.insert(T, B.Name)
										end
									end
								end
							end
						end
					end
				end
				return T
			end
		end
	end,
	m = function(T)
		return true, 23, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
	end,
	[30] = function(T, T, T, T)
		return function()
			return function(T)
				for F, F in pairs(T) do
					if not F.name then
						continue
					end
					local T = Options[F.name]
					if T and F then
						local M, _ = pcall(function()
							if F.value ~= nil then
								if T.type ~= "slider_dropdown" then
									if T.type ~= "priority_dropdown" then
										if T.FunctionCreate and T.FunctionCreate.SetValue then
											if T.type == "box" then
												T.FunctionCreate.SetValue(tostring(F.value))
											elseif T.type == "dropdown" then
												T.FunctionCreate.SetValue(F.value)
											elseif T.type == "slider" then
												T.FunctionCreate.SetValue(F.value)
											else
												T.FunctionCreate:SetValue(F.value)
											end
										elseif T.FunctionCreate then
											if T.FunctionCreate.SetStage then
												T.FunctionCreate.SetStage(F.value)
											end
										end
									end
								end
							end
							if T.type == "priority_dropdown" then
								if F.selected then
									if T.FunctionCreate then
										if T.FunctionCreate.SetValue then
											T.FunctionCreate.SetValue(F.selected)
										end
									end
								end
							end
							if T.type == "slider_dropdown" and F.values then
								for B, t in pairs(F.values) do
									if T.FunctionCreate then
										if T.FunctionCreate.SetSubValue then
											T.FunctionCreate:SetSubValue(B, t)
										end
									end
								end
							end
						end)
						if not M then
							warn("[Banana Cat Hub] Web config '" .. tostring(F.name) .. "' failed: " .. tostring(_))
						end
					end
				end
			end
		end
	end,
	hD = function(T, F)
		local M = { [1] = F }
		local F, _ = T:lJ(M)
		if F == 1 then
			return _
		end
	end,
	fJ = function(T, F, M, _, B, t, Q, r, D, P, s)
		if P <= 112 then
			local A, E, v = D[3], D[1], D[2]
			local j, m = A + E, E <= 0
			E, A = j >= v, j <= v
			v = m and E or not m and A
			D[3] = j
			if v then
				return 57, _, r, F, Q, B, j
			else
				return 14, _, r, F, Q, B, t
			end
		elseif P <= 113 then
			local D = T[64](M, r + 3)
			local M, P, A, E = (_ - 128) * 2097152, (s - 128) * 128, F - 128, D % 128 * 16384
			return 116, (D - D % 128) * 2097152 + (A + (M + (P + E))), 4 + r, F, Q, B, t
		else
			local M, Q, D = T[53](3, F), T[85](F, 2), 9947
			if 1 == M then
				return 200, _, r, M, Q, B, t
			else
				return 156, _, r, M, Q, D, t
			end
		end
	end,
	i = function(T, F, M, _, B, t, Q, r, D, P, s)
		if Q <= 112 then
			if Q <= 111 then
				local A = _ - 128
				return 19, (F - 128) * 16384 + 128 * D + A, M + 3, M, s, P
			else
				return r >= 128 and 118 or 128, _, F, M, s, P
			end
		elseif Q <= 113 then
			local D = _ - 128
			return 19, F * 128 + D, M + 2, M, s, P
		elseif Q <= 114 then
			local Q, D = s - 128, 16384 * (P - 128)
			local A = B * 128 + (D + Q)
			return 90, _, F, M + 3, A, P
		else
			local Q = T[64](t, F + 3)
			local T, t, D, A, E = 2097152 * (P - 128), (B - 128) * 128, r - 128, 16384 * (Q % 128), Q % 128
			local B = (Q - E) * 2097152
			Q = D + T + (A + (B + t))
			return 68, _, F + 4, M, s, Q
		end
	end,
	[85] = bit32.rshift,
	[25] = Color3.new,
	[13940] = function(T, T, T)
		return function(T, F)
			local F = T[1]
			return function(T)
				local M = game.PlaceId == getgenv().CheckPlaceId2
					and game:GetService("Workspace").Map.CircleIsland.RaidSummon2.Button:FindFirstChild("Main")
				M = if game.PlaceId == getgenv().CheckPlaceId
					then game:GetService("Workspace").Map:FindFirstChild("Boat Castle")
						and game:GetService("Workspace").Map["Boat Castle"].RaidSummon2.Button:FindFirstChild("Main")
					else M
				if not F.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
					if CheckInRaid() then
					elseif M then
					else
						if DetectItemPlr("Special Microchip") then
							toTarget(CFrame.new(-5500, 314, -2855), false, true)
						else
							toTarget(CFrame.new(-5500, 314, -2855))
						end
						return
					end
				end
				if Settings["Account Pick Slot Raid"] then
					if not F.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
						if not (CheckInRaid()) then
							if not (NearSlotRaid(M.Parent.Parent)) then
								local _ = Random.new():NextNumber(0, 2)
								task.wait(_)
								toTarget(DetectSlotRaid(M.Parent.Parent).Hitbox.CFrame * CFrame.new(0, -2, 0))
							end
						end
					end
				end
				if DetectItemPlr("Special Microchip") then
					if getgenv().waitgoraid then
						wait(5)
						getgenv().waitgoraid = false
					end
					getgenv().buychip = false
					if DetectMultiStartRaid(M.Parent.Parent) then
						if Settings["Account Buy Chip"] then
							fireclickdetector(M.ClickDetector)
						end
					end
					if getgenv().Tween then
						getgenv().Tween:Pause()
						getgenv().Tween:Cancel()
					end
					return
				end
				if F.PlayerGui.Main.TopHUDList.RaidTimer.Visible and CheckInRaid() then
					getgenv().waitgoraid = true
					getgenv().buychip = true
					local M = DetectMobRaid()
					if M then
						repeat
							task.wait()
							UsedualFlock()
							ClickM1(M)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(M.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(M.HumanoidRootPart.Position) * CFrame.new(10, 20, 0))
							end
						until not IsMobAlive(M)
					else
						local M = GetLastRaidIsland()
						if M then
							if M.Name == "Island 2" and Settings["Select Raid"] == "Phoenix" then
								toTarget(M.CFrame * CFrame.new(300, 60, 0))
							else
								toTarget(M.CFrame * CFrame.new(0, 60, 0))
							end
						end
					end
					return
				end
				if Settings["Account Buy Chip"] then
					if getgenv().buychip then
						if F.Data.Level.Value >= 1100 then
							if not F.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
								if not (DetectItemPlr("Special Microchip")) then
									if not (CheckInRaid()) then
										if not (CheckFruitplr()) then
											if TakeFruitInventory(true) then
												if Settings["Get Fruit In Inventory Low Beli"] then
													game:GetService("ReplicatedStorage").Remotes.CommF_
														:InvokeServer("LoadFruit", TakeFruitInventory(true))
												end
											end
										end
										game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
										game.ReplicatedStorage.Remotes.CommF_:InvokeServer(
											"RaidsNpc",
											"Select",
											T or "Flame"
										)
										wait(1)
									end
								end
							end
						end
					end
				end
			end
		end
	end,
	H = function(T, F, M, _, B, t, Q)
		if t <= 40 then
			local t = T[64](Q, 1 + _)
			return t < 128 and 11 or 7, t, B
		else
			local T, _, t = F[3], F[2], F[5]
			local Q, r = T + _, _ <= 0
			_, T = Q >= t, Q <= t
			t = r and _ or not r and T
			F[3] = Q
			if t then
				return 157, M, Q
			else
				return 8, M, B
			end
		end
	end,
	[79] = bit32.lrotate,
	[7753] = function(T, T, T)
		return function(T)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			local t = T[5]
			local Q = T[6]
			local r = T[7]
			local D = T[8]
			return function()
				if not Settings["Auto Turn On V4"] then
					F:SetStage(true)
				end
				if not Settings["Auto Choose Gears"] then
					if getgenv().ToggleAutoChooseGears then
						getgenv().ToggleAutoChooseGears:SetStage(true)
					end
				end
				if CheckAcientOneDracoStatus() == "Ready For Trial" then
					if getgenv().WaitingjoinTrial then
						wait(5)
						getgenv().WaitingjoinTrial = false
					end
					if
						M:DistanceFromCharacter(workspace._WorldOrigin.Locations["Trial of Flames"].Position) <= 3000
					then
						if workspace.Map.DracoTrial.TrialDoor.DoorTouch:FindFirstChild("TouchInterest") then
							getgenv().DoneTrialDraco = true
							toTarget(workspace.Map.DracoTrial.TrialDoor.DoorTouch.CFrame)
							wait(2)
							return
						end
						if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
							local T = CheckModelTrialDraco()
							local F, P = GetRelicChuaDat(T)
							local s, A = GetRelicChuanbiDat(T)
							if s then
								local s = T["EndRelic" .. A:split("RelicModel")[2]]
								local A = s:FindFirstChildWhichIsA("ProximityPrompt", true)
								if M:DistanceFromCharacter(s.WorldPivot.Position) > 8 then
									toTarget(s.WorldPivot)
								else
									wait(2)
									fireproximityprompt(A)
									wait(2)
								end
							elseif F then
								local F = T["Relic" .. P:split("RelicModel")[2]]
								local T = F:FindFirstChildWhichIsA("ProximityPrompt", true)
								if M:DistanceFromCharacter(F.WorldPivot.Position) > 8 then
									toTarget(F.WorldPivot)
								else
									wait(2)
									fireproximityprompt(T)
									wait(2)
								end
							end
						else
							game.ReplicatedStorage.Remotes.DracoTrial:InvokeServer()
							wait(3)
						end
					else
						if getgenv().DoneTrialDraco then
							wait(5)
							getgenv().DoneTrialDraco = false
							return
						end
						if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
							if getgenv().turnoffnoclipBoatt then
								getgenv().turnoffnoclipBoatt = false
								local T = checkboat()
								if T then
									TurnOffNoclipBoat(T)
								end
							end
							if getgenv().RespawnVolcano then
								if Settings["Webhook Find Prehistoric Island"] then
									getgenv().RespawnVolcano = false
									WebhookFindVolcano()
								end
							end
							if getgenv().TweenBoat then
								getgenv().TweenBoat:Pause()
								getgenv().TweenBoat:Cancel()
							end
							local T = M:GetAttribute("CurrentLocation")
							if if T then M:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not T then
								local F = DetectNpc("Fossil Expert")
								if F then
									toTarget(F.HumanoidRootPart.CFrame)
									return
								end
							end
							if workspace.Map.PrehistoricIsland:FindFirstChild("TrialRock", true).Transparency == 1 then
								getgenv().WaitingjoinTrial = true
								toTarget(workspace.Map.PrehistoricIsland.TrialTeleport.CFrame)
								return
							end
							if DetectLava() then
								local F, P, s = next, workspace.Map.PrehistoricIsland:GetDescendants()
								for A, A in F, P, s do
									if A.Name == "TouchInterest" then
										if A.Parent.Name ~= "TrialTeleport" then
											A:Destroy()
										end
									end
								end
							end
							if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
								DeleteLava()
							end
							T =
								game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
							if
								if T
									then not T
									else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
							then
								if
									workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")
									and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild(
										"ProximityPrompt"
									)
								then
									toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
									if
										M:DistanceFromCharacter(
											workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position
										) < 8
									then
										fireproximityprompt(
											workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt,
											1
										)
										wait(3)
									end
									return
								elseif
									not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt"))
								then
									if
										not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn"))
									then
										local T = DetectNpc("Fossil Expert")
										if T then
											toTarget(T.HumanoidRootPart.CFrame)
											return
										end
									end
								end
							else
								if t[4][t[6]] then
									local T = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
									while true do
										task.wait()
										toTarget(T.CFrame)
										local F = M:DistanceFromCharacter(T.Position) <= 200 or DetectGolem()
										if F or DetectRockVolcano() then
											break
										end
									end
									t[4][t[6]] = false
									return
								end
								local T = DetectGolem()
								if T then
									while true do
										task.wait()
										toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(0, 20, 7))
										if
											Settings["Select Method Kill Golem"]
											== "Instant Kill [ Risk and can bug no die mob ]"
										then
											if M:DistanceFromCharacter(T.HumanoidRootPart.Position) < 50 then
												KillRaidEnemy()
											end
										else
											equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
											getgenv().ClickM1Volcano(T)
										end
										if not getgenv().KillMobRaid then
											if Settings["Kill Aura Only Raid And Volcano"] then
												getgenv().KillMobRaid = true
												local F = Settings["Time Delay Kill"] or 5
												T.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
												delay(F, function()
													getgenv().KillMobRaid = false
												end)
											end
										end
										local F = IsMobAlive(T)
										local P, s = (if F then not Settings["Fully Trial Draco"] else not F)
											or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
										if P then
											s = P
										else
											F =
												game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
											s = if F
												then not F
												else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
										end
										if s then
											break
										end
									end
								end
								T = DetectRockVolcano()
								if T then
									if Settings["Fix Volcano Safe"] then
										local F = DetectPositionVolcano()
										local P, P = CheckPosnearRock(F, M.Character.HumanoidRootPart)
										local s = CheckPosnearRock(F, T.WorldPivot)
										if M:DistanceFromCharacter(s) >= 400 then
											Q[4][Q[6]] = P + 1
											if P >= 7 then
												Q[4][Q[6]] = 1
											end
											local P = F[Q[4][Q[6]]]
											toTarget(CFrame.new(P))
										else
											local F = r[math.floor(T.WorldPivot.Position.Y)]
											while true do
												task.wait()
												if M:DistanceFromCharacter((T.WorldPivot * F).Position) > 8 then
													toTarget(T.WorldPivot * F)
												end
												if M:DistanceFromCharacter(T.WorldPivot.Position) < 100 then
													AutoUseSkillFixLava()
												end
												getgenv().AimPos = T.WorldPivot
												local F = workspace.CurrentCamera
												B.Hit = T.WorldPivot
												B.Target = T
												local F, Q = (if T then not T.Parent else not T)
													or not Settings["Fully Trial Draco"]
													or not RockGlowing(T)
													or DetectGolem()
													or not game:GetService("Workspace").Map
														:FindFirstChild("PrehistoricIsland")
												if F then
													Q = F
												else
													local F =
														game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
													Q = if F
														then not F
														else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
												end
												if Q then
													break
												end
											end
											if not (DetectGolem()) then
												t[4][t[6]] = true
											end
											wait(1)
										end
									else
										local F = r[math.floor(T.WorldPivot.Position.Y)]
										while true do
											task.wait()
											if M:DistanceFromCharacter((T.WorldPivot * F).Position) > 8 then
												toTarget(T.WorldPivot * F)
											end
											if M:DistanceFromCharacter(T.WorldPivot.Position) < 100 then
												AutoUseSkillFixLava()
											end
											getgenv().AimPos = T.WorldPivot
											local F = workspace.CurrentCamera
											B.Hit = T.WorldPivot
											B.Target = T
											local F, Q = (if T then not T.Parent else not T)
												or not Settings["Fully Trial Draco"]
												or not RockGlowing(T)
												or DetectGolem()
												or not game:GetService("Workspace").Map
													:FindFirstChild("PrehistoricIsland")
											if F then
												Q = F
											else
												local T =
													game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
												Q = if T
													then not T
													else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
											end
											if Q then
												break
											end
										end
										if not (DetectGolem()) then
											t[4][t[6]] = true
										end
									end
								end
							end
						else
							getgenv().RespawnVolcano = true
							getgenv().turnoffnoclipBoatt = true
							local T = CheckItemInventory("Volcanic Magnet")
							if if T then not T else not Settings["Ignore Craft Volcanic Magnet Draco"] then
								if getgenv().dacoMagnet then
									local T = tick()
									repeat
										wait()
									until tick() - T >= 5
										or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
									getgenv().dacoMagnet = false
									return
								end
								if CheckCountItem("Scrap Metal", 10) then
									if not (CheckCountItem("Blaze Ember", 15)) then
										local T = workspace.NPCs:FindFirstChild("Dragon Hunter")
											or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter")
											or NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance
										if getgenv().QuestHunterDragon then
											local F = DetectEmberTemplate()
											if F then
												Instance.new("IntValue", F).Name = "Ignored"
												repeat
													wait()
													toTarget(F.Part.CFrame)
												until if F then not F.Parent else not F
												return
											end
											if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
												local t = DetectMob("Hydra Enforcer")
												if t then
													while true do
														task.wait()
														sizepart(t)
														BringMob(t)
														UsedualFlock()
														ClickM1(t)
														if Settings["Select Weapon"] == "Blox Fruit" then
															toTarget(
																CFrame.new(t.HumanoidRootPart.Position)
																	* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
															)
														else
															toTarget(
																CFrame.new(t.HumanoidRootPart.Position)
																	* CFrame.new(7, 20, 0)
															)
														end
														local Q = IsMobAlive(t)
														if
															(if Q then not Settings["Fully Trial Draco"] else not Q)
															or F
														then
															break
														end
													end
												else
													local t = DetectPartSpawnMob("Hydra Enforcer", true)
													if t then
														Instance.new("IntValue", t).Name = "Ignored"
														while true do
															wait()
															toTarget(t.CFrame * CFrame.new(0, 60, 0))
															local Q, r = t.Position, M.Character.HumanoidRootPart
															if
																(Q - r.Position).Magnitude <= 100
																or DetectMob("Hydra Enforcer")
																or not Settings["Fully Trial Draco"]
																or F
															then
																break
															end
														end
														wait(1)
													else
														DeleteIgnoredMobSpawn()
													end
												end
											elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
												local t = DetectMob("Venomous Assailant")
												if t then
													while true do
														task.wait()
														sizepart(t)
														BringMob(t)
														UsedualFlock()
														ClickM1(t)
														if Settings["Select Weapon"] == "Blox Fruit" then
															toTarget(
																CFrame.new(t.HumanoidRootPart.Position)
																	* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
															)
														else
															toTarget(
																CFrame.new(t.HumanoidRootPart.Position)
																	* CFrame.new(7, 20, 0)
															)
														end
														local Q = IsMobAlive(t)
														if
															(if Q then not Settings["Fully Trial Draco"] else not Q)
															or F
														then
															break
														end
													end
												else
													local t = DetectPartSpawnMob("Venomous Assailant", true)
													if t then
														Instance.new("IntValue", t).Name = "Ignored"
														while true do
															wait()
															toTarget(t.CFrame * CFrame.new(0, 60, 0))
															local Q, r = t.Position, M.Character.HumanoidRootPart
															if
																(Q - r.Position).Magnitude <= 100
																or DetectMob("Venomous Assailant")
																or not Settings["Fully Trial Draco"]
																or F
															then
																break
															end
														end
														wait(1)
													else
														DeleteIgnoredMobSpawn()
													end
												end
											elseif string.find(getgenv().QuestHunterDragon, "trees") then
												local t, Q = workspace.CurrentCamera, DetectTree()
												if Q then
													Instance.new("IntValue", Q).Name = "Ignored"
													local r = tick()
													repeat
														wait()
														local P = Q.WorldPivot.Position
														if M:DistanceFromCharacter(P) < 50 then
															AutoAllSkill()
														end
														if Q:FindFirstChild("Meshes/plant1_Icosphere", true) then
															toTarget(Q.WorldPivot)
															getgenv().AimPos = Q.WorldPivot
															B.Hit = CFrame.new(t.CFrame.Position, P)
															B.Target = Q
														else
															local P, s =
																(Q.WorldPivot * CFrame.new(5, -20, 0)).Position,
																(Q.WorldPivot * CFrame.new(0, -20, 0)).Position
															toTarget(CFrame.new(P))
															getgenv().AimPos = CFrame.new(s)
															B.Hit = CFrame.new(t.CFrame.Position, s)
															B.Target = Q
														end
													until (if Q then not Q.Parent else not Q)
														or not Settings["Fully Trial Draco"]
														or F
														or Q:GetAttribute("AlreadyDestroyedClient")
														or tick() - r >= 15
												end
											end
										elseif M:DistanceFromCharacter(T.HumanoidRootPart.Position) > 8 then
											toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
										else
											local T = game:GetService("ReplicatedStorage")
												:WaitForChild("Modules")
												:WaitForChild("Net")
												:WaitForChild("RF/DragonHunter")
												:InvokeServer(unpack({ [1] = { Context = "Check" } }))
											if if T then T and not T.Text else not T then
												getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage")
													:WaitForChild("Modules")
													:WaitForChild("Net")
													:WaitForChild("RF/DragonHunter")
													:InvokeServer(unpack({ [1] = { Context = "RequestQuest" } })).Text
											else
												getgenv().QuestHunterDragon = T.Text
											end
										end
										return
									end
								else
									local T = { "Jungle Pirate", "Musketeer Pirate" }
									local F = DetectMob(T)
									if F then
										while true do
											task.wait()
											sizepart(F)
											BringMob(F)
											UsedualFlock()
											ClickM1(F)
											if Settings["Select Weapon"] == "Blox Fruit" then
												toTarget(
													CFrame.new(F.HumanoidRootPart.Position)
														* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
												)
											else
												toTarget(CFrame.new(F.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
											end
											local B = IsMobAlive(F)
											if if B then not Settings["Fully Trial Draco"] else not B then
												break
											end
										end
									elseif typeof(T) == "table" then
										if #_[4][_[6]] >= #T then
											_[4][_[6]] = {}
											return
										end
										local F = DetectPartSpawnMob(DetectNameTablePart(T))
										if F then
											table.insert(_[4][_[6]], DetectNameTablePart(T))
											while true do
												wait()
												toTarget(F.CFrame * CFrame.new(0, 60, 0))
												local B, t = F.Position, M.Character.HumanoidRootPart
												if
													(B - t.Position).Magnitude <= 100
													or DetectMob(T)
													or not Settings["Fully Trial Draco"]
												then
													break
												end
											end
											wait(1)
										end
									end
									return
								end
								if CheckCountItem("Scrap Metal", 10) then
									if CheckCountItem("Blaze Ember", 15) then
										game:GetService("ReplicatedStorage").Modules.Net
											:FindFirstChild("RF/Craft")
											:InvokeServer(
												unpack({ [1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {} })
											)
										wait(2)
									end
								end
							else
								getgenv().dacoMagnet = true
								local T = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
								if
									(
										if T
											then not T
											else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
									)
									and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
								then
									local T = checkboat()
									local F = not T or T and M:DistanceFromCharacter(T.VehicleSeat.Position) >= 4000
									if F then
										local F = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
										if (F.Position - M.Character.HumanoidRootPart.Position).Magnitude > 8 then
											if
												(F.Position - M.Character.HumanoidRootPart.Position).Magnitude > 1000
											then
												local B = M:GetAttribute("CurrentLocation")
												if
													if B
														then M:GetAttribute("CurrentLocation") ~= "Tiki Outpost"
														else not B
												then
													if
														game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value
															== "Tiki"
														or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value
															== "Tiki2"
													then
														M.Character.Humanoid.Health = 0
														return
													end
												end
											end
											toTarget(F)
										else
											game:GetService("ReplicatedStorage").Remotes.CommF_
												:InvokeServer("BuyBoat", "PirateBrigade")
											wait(3)
										end
									elseif M.Character.Humanoid.Sit then
										task.spawn(function()
											NoclipBoat(T)
										end)
										local F = CFrame.new(-118834.515625, T.WorldPivot.Y, -78.9505844116211)
											* CFrame.new(0, 0, 99999999)
										manageTween(T.VehicleSeat, F, 150, "TweenBoat")
									else
										if getgenv().TweenBoat then
											getgenv().TweenBoat:Pause()
											getgenv().TweenBoat:Cancel()
										end
										toTarget(T.VehicleSeat.CFrame)
									end
								end
							end
						end
					end
				elseif string.find(CheckAcientOneDracoStatus(), "Can Buy Gear") then
					BuyGearDracoV4()
				else
					local T = DetectMob(D)
					if T then
						while true do
							task.wait()
							sizepart(T)
							BringMob(T)
							UsedualFlock()
							ClickM1(T)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(T.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							end
							local F = IsMobAlive(T)
							if if F then not Settings["Fully Trial Draco"] else not F then
								break
							end
						end
					elseif typeof(D) == "table" then
						if #_[4][_[6]] >= #D then
							_[4][_[6]] = {}
							return
						end
						local T = DetectPartSpawnMob(DetectNameTablePart(D))
						if T then
							table.insert(_[4][_[6]], DetectNameTablePart(D))
							while true do
								wait()
								toTarget(T.CFrame * CFrame.new(0, 60, 0))
								local F, _ = T.Position, M.Character.HumanoidRootPart
								if
									(F - _.Position).Magnitude <= 100
									or DetectMob(D)
									or not Settings["Fully Trial Draco"]
								then
									break
								end
							end
							wait(1)
						end
					else
						local T = DetectPartSpawnMob(D, true)
						if T then
							Instance.new("IntValue", T).Name = "Ignored"
							while true do
								wait()
								toTarget(T.CFrame * CFrame.new(0, 60, 0))
								local F, _ = T.Position, M.Character.HumanoidRootPart
								if
									(F - _.Position).Magnitude <= 100
									or DetectMob(D)
									or not Settings["Fully Trial Draco"]
								then
									break
								end
							end
							wait(1)
						else
							DeleteIgnoredMobSpawn()
						end
					end
				end
			end
		end
	end,
	h = function(T, F, M, _, B, t, Q, r, D, P)
		if M <= 106 then
			local M = _ - 128
			local s = (B - 128) * 16384 + (D * 128 + M)
			return 68, 3 + r, F, s
		else
			local M = T[64](t, 3 + r)
			local T, B, t, D, s = 2097152 * (F - 128), 128 * (Q - 128), P - 128, M % 128 * 16384, M % 128
			local F = 2097152 * (M - s)
			M = D + (B + t) + (F + T)
			return 64, 4 + r, M, _
		end
	end,
	[12] = function(T, T, T)
		return function(T, T, T)
			return function(T, F, M)
				local _ = not M
				if _ and HoldingChalice() then
					task.wait(1)
					return
				end
				local function B()
					HopToRandomServer(nil, M)
				end
				local M = T or (Settings["Time Hop Server"] or 5)
				require(game:GetService("ReplicatedStorage").Notification)
					.new(
						"<Color=Red>Banana Cat Hub : "
							.. (getgenv().__BF_UiVietnamese and "Ch\225\187\157 " or "Wait ")
							.. M
							.. (getgenv().__BF_UiVietnamese and " gi\195\162y [\196\144\225\187\149i m\195\161y ch\225\187\167]" or "s [Hop Server]")
							.. "<Color=/>"
					)
					:Display()
				while wait(M) do
					if F and (F()) then
						return
					elseif _ then
						if HoldingChalice() then
							return
						end
					elseif _ then
						return
					end
					require(game:GetService("ReplicatedStorage").Notification)
						.new(
							"<Color=Red>Banana Cat Hub : "
								.. (getgenv().__BF_UiVietnamese and "\196\144\225\187\149i m\195\161y ch\225\187\167" or "Hop Server")
								.. "<Color=/>"
						)
						:Display()
					B()
				end
			end
		end
	end,
	[125] = buffer.writei16,
	[9990] = function(T, T, T, T, T)
		return function(T, T, F, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			return function()
				if CheckItemInventory("Volcanic Magnet") then
					if Settings["Auto Crafting Volcanic Magnet"] then
						SaveSettings("Auto Crafting Volcanic Magnet", false)
						B[4][B[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Done Craft Volcanic Magnet", ShowTime = 5 })
						ToggleAutoCraftingVolcanicMagnet:SetStage(false)
					end
				else
					if CheckCountItem("Scrap Metal", 10) then
						if not (CheckCountItem("Blaze Ember", 15)) then
							local T = workspace.NPCs:FindFirstChild("Dragon Hunter")
								or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter")
								or NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance
							if getgenv().QuestHunterDragon then
								local B = DetectEmberTemplate()
								if B then
									Instance.new("IntValue", B).Name = "Ignored"
									repeat
										wait()
										toTarget(B.Part.CFrame)
									until if B then not B.Parent else not B
									return
								end
								if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
									local t = DetectMob("Hydra Enforcer")
									if t then
										while true do
											task.wait()
											sizepart(t)
											BringMob(t)
											UsedualFlock()
											ClickM1(t)
											if Settings["Select Weapon"] == "Blox Fruit" then
												toTarget(
													CFrame.new(t.HumanoidRootPart.Position)
														* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
												)
											else
												toTarget(CFrame.new(t.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
											end
											local Q = IsMobAlive(t)
											if
												(if Q then not Settings["Auto Crafting Volcanic Magnet"] else not Q)
												or B
											then
												break
											end
										end
									else
										local t = DetectPartSpawnMob("Hydra Enforcer", true)
										if t then
											Instance.new("IntValue", t).Name = "Ignored"
											while true do
												wait()
												toTarget(t.CFrame * CFrame.new(0, 60, 0))
												local Q, r = t.Position, M.Character.HumanoidRootPart
												if
													(Q - r.Position).Magnitude <= 100
													or DetectMob("Hydra Enforcer")
													or not Settings["Auto Quest Dragon Hunter"]
													or B
												then
													break
												end
											end
											wait(1)
										else
											DeleteIgnoredMobSpawn()
										end
									end
								elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
									local t = DetectMob("Venomous Assailant")
									if t then
										while true do
											task.wait()
											sizepart(t)
											BringMob(t)
											UsedualFlock()
											ClickM1(t)
											if Settings["Select Weapon"] == "Blox Fruit" then
												toTarget(
													CFrame.new(t.HumanoidRootPart.Position)
														* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
												)
											else
												toTarget(CFrame.new(t.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
											end
											local Q = IsMobAlive(t)
											if
												(if Q then not Settings["Auto Crafting Volcanic Magnet"] else not Q)
												or B
											then
												break
											end
										end
									else
										local t = DetectPartSpawnMob("Venomous Assailant", true)
										if t then
											Instance.new("IntValue", t).Name = "Ignored"
											while true do
												wait()
												toTarget(t.CFrame * CFrame.new(0, 60, 0))
												local Q, r = t.Position, M.Character.HumanoidRootPart
												if
													(Q - r.Position).Magnitude <= 100
													or DetectMob("Venomous Assailant")
													or not Settings["Auto Crafting Volcanic Magnet"]
													or B
												then
													break
												end
											end
											wait(1)
										else
											DeleteIgnoredMobSpawn()
										end
									end
								elseif string.find(getgenv().QuestHunterDragon, "trees") then
									local t, Q = DetectTree(), workspace.CurrentCamera
									if t then
										Instance.new("IntValue", t).Name = "Ignored"
										local r = tick()
										repeat
											wait()
											local D = t.WorldPivot.Position
											if M:DistanceFromCharacter(D) < 50 then
												AutoAllSkill()
											end
											if t:FindFirstChild("Meshes/plant1_Icosphere", true) then
												toTarget(t.WorldPivot)
												getgenv().AimPos = t.WorldPivot
												_.Hit = CFrame.new(Q.CFrame.Position, D)
												_.Target = t
											else
												local D, P =
													(t.WorldPivot * CFrame.new(5, -20, 0)).Position,
													(t.WorldPivot * CFrame.new(0, -20, 0)).Position
												toTarget(CFrame.new(D))
												getgenv().AimPos = CFrame.new(P)
												_.Hit = CFrame.new(Q.CFrame.Position, P)
												_.Target = t
											end
										until (if t then not t.Parent else not t)
											or not Settings["Auto Crafting Volcanic Magnet"]
											or B
											or t:GetAttribute("AlreadyDestroyedClient")
											or tick() - r >= 15
									end
								end
							elseif M:DistanceFromCharacter(T.HumanoidRootPart.Position) > 8 then
								toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
							else
								local T = game:GetService("ReplicatedStorage")
									:WaitForChild("Modules")
									:WaitForChild("Net")
									:WaitForChild("RF/DragonHunter")
									:InvokeServer(unpack({ [1] = { Context = "Check" } }))
								if if T then T and not T.Text else not T then
									getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage")
										:WaitForChild("Modules")
										:WaitForChild("Net")
										:WaitForChild("RF/DragonHunter")
										:InvokeServer(unpack({ [1] = { Context = "RequestQuest" } })).Text
								else
									getgenv().QuestHunterDragon = T.Text
								end
							end
							return
						end
					else
						local T = { "Jungle Pirate" }
						local _ = DetectMob(T)
						if _ then
							while true do
								task.wait()
								sizepart(_)
								BringMob(_)
								UsedualFlock()
								ClickM1(_)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(_.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								local B = IsMobAlive(_)
								if if B then not Settings["Auto Crafting Volcanic Magnet"] else not B then
									break
								end
							end
						elseif typeof(T) == "table" then
							if #F[4][F[6]] >= #T then
								F[4][F[6]] = {}
								return
							end
							local _ = DetectPartSpawnMob(DetectNameTablePart(T))
							if _ then
								table.insert(F[4][F[6]], DetectNameTablePart(T))
								while true do
									wait()
									toTarget(_.CFrame * CFrame.new(0, 60, 0))
									local F, B = _.Position, M.Character.HumanoidRootPart
									if
										(F - B.Position).Magnitude <= 100
										or DetectMob(T)
										or not Settings["Auto Crafting Volcanic Magnet"]
									then
										break
									end
								end
								wait(1)
							end
						end
						return
					end
					if CheckCountItem("Scrap Metal", 10) then
						if CheckCountItem("Blaze Ember", 15) then
							game:GetService("ReplicatedStorage").Modules.Net
								:FindFirstChild("RF/Craft")
								:InvokeServer(unpack({ [1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {} }))
							wait(2)
						end
					end
				end
			end
		end
	end,
	dD = function(T, F, M, _, B, t, Q, r, D, P)
		if F <= 32 then
			local F = T[64](Q, D + 3)
			local Q, s, A, E, v = (B - 128) * 2097152, 128 * (M - 128), P - 128, F % 128 * 16384, F % 128
			local M = 2097152 * (F - v)
			v = s + A + (Q + (E + M))
			return 4, _, 4 + D, r, v
		else
			local F = r - 61167
			local M = T[109](F)
			t[6] = M
			local T = 1 + 0
			local t = 1 - T
			return 8, { _, T, nil, F + 0, t }, D, M, B
		end
	end,
	W = function(T, F, M, _, B, t, Q, r)
		if F <= 42 then
			local D = T[64](Q, B)
			return 128 <= D and 100 or 13, t, B, D
		elseif F <= 43 then
			local F = T[64](Q, 3 + B)
			local T, Q, D, P, s = (r - 128) * 2097152, (M - 128) * 128, _ - 128, 16384 * (F % 128), F % 128
			local M = (F - s) * 2097152
			s = P + T + M + (Q + D)
			return 69, t, B + 4, s
		else
			return 93, t[1], B, r
		end
	end,
	rD = function(T, F, M, _, B)
		if B <= 23 then
			if B <= 22 then
				local t = T[64](F, 1 + _)
				if 128 <= t then
					return 11, F, _, t
				else
					return 3, t, _, M
				end
			else
				return 28, F, _ + 1, M
			end
		elseif B <= 24 then
			local t = T[64](F, 1 + _)
			return 128 > t and 12 or 15, F, _, t
		elseif B <= 25 then
			return 4, F, 1 + _, M
		else
			return 33, F, _ + 1, M
		end
	end,
	HD = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if P <= 210 then
			if P <= 209 then
				local E, v, j = (106 + s) % 256, T[67](r), r - r % 4
				local T, m = j - 1, 4 + 0
				return 202, { _, 0 - m, nil, m, T + 0 }, D, r, E, 106, 121, 103, v, 1785358954, j
			else
				local T, E, v = _[5], _[3], _[4]
				local j, m = T + E, E <= 0
				T, E = j >= v, j <= v
				v = m and T or not m and E
				_[5] = j
				if v then
					return 64, _, D, j, s, M, B, F, A, Q, t
				else
					return 60, _, D, r, s, M, B, F, A, Q, t
				end
			end
		elseif P <= 211 then
			return 17, _, D + 1, r, s, M, B, F, A, Q, t
		else
			return 18, _[1], D, r, s, M, B, F, A, Q, t
		end
	end,
	[119] = function(T, T, T)
		return function(T, T, T)
			local F = T[1]
			local M = T[2]
			return function()
				if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
					if string.find(GetQuestText(), "Defeat 50 Swan Pirate", 1, true) then
						local T, _ = "Swan Pirate", DetectMob("Swan Pirate")
						if _ then
							repeat
								task.wait()
								sizepart(_)
								BringMob(_)
								UsedualFlock()
								ClickM1(_)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(_.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
							until not IsMobAlive(_)
						elseif typeof(T) == "table" then
							if #F[4][F[6]] >= 11 then
								F[4][F[6]] = {}
								return
							end
							local _ = DetectPartSpawnMob(DetectNameTablePart(T))
							if _ then
								table.insert(F[4][F[6]], DetectNameTablePart(T))
								while true do
									wait()
									toTarget(_.CFrame * CFrame.new(0, 60, 0))
									local F, B = _.Position, M.Character.HumanoidRootPart
									if (F - B.Position).Magnitude <= 100 or DetectMob(T) then
										break
									end
								end
								wait(1)
							end
						else
							local F = DetectPartSpawnMob(T, true)
							if F then
								Instance.new("IntValue", F).Name = "Ignored"
								while true do
									wait()
									toTarget(F.CFrame * CFrame.new(0, 60, 0))
									local _, B = F.Position, M.Character.HumanoidRootPart
									if (_ - B.Position).Magnitude <= 100 or DetectMob(T) then
										break
									end
								end
								wait(1)
							else
								DeleteIgnoredMobSpawn()
							end
						end
					elseif
						(
							M.Character.HumanoidRootPart.Position - CFrame.new(-456.28952, 73.0200958, 299.895966).Position
						).Magnitude > 8
					then
						toTarget(CFrame.new(-456.28952, 73.0200958, 299.895966))
					else
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "StartQuest", [2] = "BartiloQuest", [3] = 1 }))
					end
				elseif
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
					== 1
				then
					local T = CheckNameBoss("Jeremy")
					if T then
						repeat
							task.wait()
							sizepart(T)
							UsedualFlock()
							ClickM1(T)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(T.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							end
						until not IsMobAlive(T)
					end
				elseif
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
					== 2
				then
					repeat
						task.wait()
						if
							(M.Character.HumanoidRootPart.Position - Vector3.new(-1835.65, 10.4325, 1679.75)).Magnitude
							> 100
						then
							toTarget(CFrame.new(-1835.65, 10.4325, 1679.75))
						else
							M.Character.HumanoidRootPart.CFrame =
								game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()].CFrame
							task.wait()
							firetouchinterest(
								game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()],
								game.Players.LocalPlayer.Character.HumanoidRootPart,
								0
							)
							firetouchinterest(
								game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()],
								game.Players.LocalPlayer.Character.HumanoidRootPart,
								1
							)
						end
					until game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer("BartiloQuestProgress", "Bartilo") == 3
				end
			end
		end
	end,
	[95] = function(T, T, T, T)
		return function(T, T, T, T, F, F)
			local F = T[1]
			return function(T)
				getgenv().noclip = T
				local M = F.Character
				if not M then
					return
				end
				local F, _ = M:FindFirstChild("HumanoidRootPart"), M:FindFirstChildOfClass("Humanoid")
				if not T then
					for T, T in ipairs(M:GetDescendants()) do
						if T:IsA("BasePart") then
							T.CanCollide = true
						end
					end
					if _ then
						_.PlatformStand = false
					end
					if F then
						if F:FindFirstChild("FloatForce") then
							if not (ToggleNoclip()) then
								F.FloatForce:Destroy()
							end
						end
					end
				end
			end
		end
	end,
	[97] = string.pack,
	[7071] = function(T, F, F)
		return function(F, F, M)
			local M = F[1]
			local _ = F[2]
			local B = F[3]
			return function(F)
				if not Settings["Bring Mob"] then
					return
				end
				if F then
					if M[4][M[6]] ~= F then
						M[4][M[6]] = F
						_[4][_[6]] = F.HumanoidRootPart.CFrame
						DeleteIgnoredMob()
					end
				end
				if DaBringMob then
					delay(0.1, function()
						getgenv().DaBringMob = false
					end)
					return
				end
				local M = {}
				if not (F:FindFirstChild("Ignored")) then
					table.insert(M, F)
				end
				local t, Q = pairs, T[83](game:GetService("Workspace").Enemies:GetChildren())
				for r, D in t(T:cD(Q)) do
					if D ~= F then
						if D.Name == F.Name then
							if not (D:FindFirstChild("Ignored")) then
								if IsMobAlive(D) then
									if isnetworkowner2(D.HumanoidRootPart) then
										r = (D.HumanoidRootPart.Position - _[4][_[6]].Position).Magnitude
										if r <= 200 then
											if #M < 1 then
												table.insert(M, D)
											end
										end
									end
								end
							end
						end
					end
				end
				if
					_[4][_[6]]
					and (B.Character.HumanoidRootPart.Position - F.HumanoidRootPart.Position).Magnitude <= 50
					and isnetworkowner2(B.Character.HumanoidRootPart)
				then
					t = pairs
					for T, T in t(M) do
						sizepart(T)
						T.HumanoidRootPart.CFrame = _[4][_[6]] * CFrame.new(0, math.random(0, 2), math.random(0, 2))
						task.spawn(function()
							local F = T.Humanoid.Health
							task.wait(3.5)
							if T.Humanoid.Health == F then
								if not (T:FindFirstChild("Ignored")) then
									T.HumanoidRootPart.CFrame = T.WorldPivot
									Instance.new("IntValue", T).Name = "Ignored"
									task.wait(0.3)
								end
							end
						end)
						getgenv().DaBringMob = true
					end
				end
			end
		end
	end,
	[61] = function(T, T, T)
		return function(T, F)
			local F = T[1]
			return function(T, M)
				local _ = getgenv().questpoint[T]
				if _ then
				else
					CFrameQuest()
					task.wait(1.5)
					_ = getgenv().questpoint[T]
					if not _ then
						return
					end
				end
				local B, t =
					F.Character and F.Character:FindFirstChild("HumanoidRootPart"),
					F.Character and F.Character:FindFirstChildOfClass("Humanoid")
				if B then
					if not t then
						return
					end
				else
					return
				end
				if (_.Position - B.Position).Magnitude <= 8 then
					if t.Health > 0 then
						CommF:InvokeServer("StartQuest", T, M)
						task.wait(0.5)
					end
				else
					toTarget(_ * CFrame.new(0, 4, 2), true)
				end
			end
		end
	end,
	[42] = buffer.writeu32,
	ID = function(T, F, M, _, B, t, Q, r, D, P)
		if M <= 194 then
			if M <= 192 then
				return 1, 91, 1 + Q, F, B, P, _, r
			elseif M <= 193 then
				local s
				B[P], s = T[72](t, F), 4 + F
				return 1, 61, Q, s, B, P, _, r
			else
				local t = T[64](_, F)
				return 1, 128 > t and 138 or 121, Q, F, B, t, _, r
			end
		elseif M <= 196 then
			if M <= 195 then
				local t = B - 128 + P * 128
				return 1, 194, Q, 2 + F, t, P, _, r
			else
				local t, s = T.iD[B], 4
				local A, E, v = T[42], T.pD, T[72](_, F + s)
				A(E, s, (T[8](P, T.YD[t], v)))
				v = T.iD[t]
				return 1, 198, Q, F, T[58](T.pD, Q), P, _, r
			end
		elseif M <= 197 then
			local T = r - 128
			local M = 128 * D + T
			return 1, 114, Q, F, B, P, 2 + _, M
		else
			return 2
		end
	end,
	[3816] = function(T, T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			return function()
				local T = F.Character
				local F = T and (T:FindFirstChild("HumanoidRootPart"))
				if not F then
					return nil
				end
				T = GetHightFloor()
				if not T then
					return nil
				end
				local M = workspace.Map.Dungeon:FindFirstChild(tostring(T))
				if not M then
					return nil
				end
				local _, B = 1 / 0
				for t, Q in ipairs(workspace.Enemies:GetChildren()) do
					if IsMobAlive(Q) then
						if Q.Name == "PropHitboxPlaceholder" then
							t = Q:FindFirstChild("HumanoidRootPart")
							Q:FindFirstChildOfClass("Humanoid")
							if IsPointInsideModel(M, t.Position) then
								T = (t.Position - F.Position).Magnitude
								if T < _ then
									_, B = T, Q
								else
								end
							else
							end
						else
						end
					else
					end
				end
				return B
			end
		end
	end,
	[0] = function(T, T, T)
		return function(T, T, T)
			return function(T)
				game.CoreGui.RobloxGui.Enabled = T
			end
		end
	end,
	s = function(T, F, M, _, B, t, Q, r, D)
		if r <= 133 then
			if r <= 132 then
				local P = T[64](F, M + 2)
				return P < 128 and 26 or 107, t, B, P, _, Q
			else
				return 42, t[5], B, D, _, Q
			end
		elseif r <= 134 then
			local M = T[64](F, 2 + B)
			return M < 128 and 114 or 140, t, B, D, _, M
		elseif r <= 135 then
			return 158, t, B + 1, D, _, Q
		else
			local M = T[64](F, 1 + B)
			return M < 128 and 59 or 134, t, B, D, M, Q
		end
	end,
	R = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if B <= 1 then
			if B <= 0 then
				local E = T[64](_, 1 + s)
				return 128 <= E and 153 or 108, Q, D, s, E, P, F, A
			else
				local E = T[64](_, s + 1)
				return 128 <= E and 52 or 98, Q, D, s, M, P, F, E
			end
		elseif B <= 2 then
			local E = T[64](_, s + 2)
			return 128 <= E and 49 or 141, Q, D, s, M, P, E, A
		elseif B <= 3 then
			local B = T[64](_, s)
			return 128 > B and 130 or 40, Q, D, s, M, B, F, A
		else
			r[-2] = s
			r[-1] = {}
			T[124](r, M)
			return 28, T[t](T, r, nil), Q, D, M, P, F, A
		end
	end,
	[83] = table.pack,
	[5526] = function(T, T, T, T, T)
		return function(T, T, T, F)
			local F = T[1]
			local M = T[2]
			return function()
				if Settings["Auto Destroy IDK"] then
					if getgenv().DesIdk then
						getgenv().DesIdk2 = true
						return
					end
				end
				if Settings["Auto Destroy IDK"] then
					if getgenv().DesIdk2 then
						toTarget(getgenv().OldBoat.VehicleSeat.CFrame)
						if F.Character.Humanoid.Sit then
							getgenv().DesIdk2 = false
						end
						return
					end
				end
				local T = checkboatFind()
				if game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
					if getgenv().TweenBoat then
						getgenv().TweenBoat:Pause()
						getgenv().TweenBoat:Cancel()
					end
					if getgenv().TweenBoatBack then
						getgenv().TweenBoatBack:Pause()
						getgenv().TweenBoatBack:Cancel()
					end
					M[4][M[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Frozen Dimension Spawned", ShowTime = 5 })
					if getgenv().RespawnLeviathan then
						if Settings["Webhook Find Leviathan"] then
							getgenv().RespawnLeviathan = false
							WebhookFindLeviathan()
						end
					end
					wait(5)
				else
					getgenv().RespawnLeviathan = true
					if SeaFighting() then
						return
					end
					local M = checkboat()
					if if M then not M else Settings["Auto Buy Boat Beast Hunter"] then
						local _ = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
						if (_.Position - F.Character.HumanoidRootPart.Position).Magnitude > 8 then
							if (_.Position - F.Character.HumanoidRootPart.Position).Magnitude > 1000 then
								if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
									F.Character.Humanoid.Health = 0
									return
								end
							end
							toTarget(_)
						else
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "Beast Hunter")
							wait(3)
						end
					elseif T then
						getgenv().noclip = false
						local _, B = T.VehicleSeat.Position.Y, 150
						local t = CFrame.new(-118834.515625, _, -78.9505844116211) * CFrame.new(0, 0, 99999999)
						CFrame.new(-32975.9921875, _, 25963.7109375)
						local Q, r =
							if Settings["Will Back When over 10km"]
								then if DistanceFindLeviathan() >= 12000
									then true
									else if DistanceFindLeviathan() <= 4800 then false else false
								else false,
							T.VehicleSeat:FindFirstChild("BodyVelocity")
						local D = r and r.MaxForce
						if r then
							r.MaxForce = Vector3.new(0.0, 0.0, 0.0)
							r.Velocity = Vector3.new(0.0, 0.0, 0.0)
						end
						local P = false
						while true do
							task.wait(0.5)
							NoclipBoat(T)
							if
								F.Character:FindFirstChild("HumanoidRootPart") and F.Character:FindFirstChild(
									"Humanoid"
								)
							then
								local s, A, E = next, F.Character:GetDescendants()
								for v, v in s, A, E do
									if v:IsA("MeshPart") then
										if v.CanCollide then
											v.CanCollide = false
										end
									elseif v:IsA("Part") then
										if v.CanCollide then
											v.CanCollide = false
										end
									end
								end
							end
							_ = T.VehicleSeat.Position.Y
							local s
							if (if P then not P else DetectSeaEventDodge(true)) and _ < 500 then
								t = CFrame.new(-118834.515625, _ + 200, -78.9505844116211) * CFrame.new(0, 0, 99999999)
								P, s = true, CFrame.new(-32975.9921875, _ + 200, 25963.7109375)
							else
								if P and not DetectSeaEventDodge(true) then
									t = CFrame.new(-118834.515625, _, -78.9505844116211) * CFrame.new(0, 0, 99999999)
									P, s = false, CFrame.new(-32975.9921875, _, 25963.7109375)
								else
									t = CFrame.new(-118834.515625, _, -78.9505844116211) * CFrame.new(0, 0, 99999999)
									s = CFrame.new(-32975.9921875, _, 25963.7109375)
								end
							end
							if Settings["Will Back When over 10km"] then
								Q = if DistanceFindLeviathan() >= 10000
									then true
									else if DistanceFindLeviathan() <= 4800 then false else Q
								if Q then
									manageTween(T.VehicleSeat, s, B, "TweenBoatBack")
								end
							else
							end
							if Q then
								if not Settings["Will Back When over 10km"] then
									manageTween(T.VehicleSeat, t, B, "TweenBoat")
								end
							else
								manageTween(T.VehicleSeat, t, B, "TweenBoat")
							end
							local _ = Settings["Auto Find Leviathan"]
							local B = (if _ then SeaFighting() else not _)
								or not F.Character.Humanoid.Sit
								or game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension")
								or Settings["Auto Destroy IDK"] and getgenv().DesIdk
							if B then
								break
							end
						end
						if r then
							if D then
								r.MaxForce = D
							end
						end
						getgenv().OldBoat = T
						if getgenv().TweenBoat then
							getgenv().TweenBoat:Pause()
							getgenv().TweenBoat:Cancel()
						end
						if getgenv().TweenBoatBack then
							getgenv().TweenBoatBack:Pause()
							getgenv().TweenBoatBack:Cancel()
						end
					elseif M then
						if Settings["Auto Buy Boat Beast Hunter"] then
							if not F.Character.Humanoid.Sit then
								toTarget(M.VehicleSeat.CFrame)
							end
						end
					end
				end
			end
		end
	end,
	VJ = function(T, F, M, _, B, t, Q)
		if F <= 18 then
			local F = T[64](t, 1 + Q)
			return 128 > F and 21 or 29, B, M, F
		else
			local T = M - 128
			local F = _ * 128 + T
			return 20, B + 2, F, _
		end
	end,
	y = function(T, F, M, _, B, t, Q, r)
		if M <= 116 then
			local D = T[64](F, _)
			return 128 <= D and 149 or 34, Q, _, D
		elseif M <= 117 then
			return 161, Q[5], _, B
		else
			local M = T[64](F, _ + 3)
			local T, F, D, P, s = 2097152 * (B - 128), 128 * (t - 128), r - 128, M % 128 * 16384, M % 128
			local B = 2097152 * (M - s)
			s = F + D + B + (T + P)
			return 3, Q, 4 + _, s
		end
	end,
	_ = function(T, F, M, _, B, t, Q, r, D)
		if F <= 124 then
			local P = T[64](Q, D + 2)
			return P >= 128 and 29 or 147, D, B, P, _
		elseif F <= 125 then
			local F = T[64](Q, D)
			return 128 <= F and 86 or 135, D, B, r, F
		else
			local F, P, s, A = T[64](Q, 3 + D), (B - 128) * 2097152, (t - 128) * 128, M - 128
			local T = 16384 * (F % 128) + ((F - F % 128) * 2097152 + s) + (A + P)
			return 116, D + 4, T, r, _
		end
	end,
	[9118] = function(T, T, T, T)
		return function()
			return function()
				local T = workspace.Map:FindFirstChild("Waterfall")
					and game.Workspace.Map.Waterfall:FindFirstChild("IslandModel")
					and workspace.Map.Waterfall.IslandModel:FindFirstChild("Hitbox", true)
				if T then
					return T
				end
				local T, F, M = next, getnilinstances()
				for _, _ in T, F, M do
					if _.Name == "Hitbox" then
						if
							(_.Position - Vector3.new(5713.53759765625, 38.38311767578125, 255.2017059326172)).Magnitude
							== 0
						then
							return _
						end
					end
				end
			end
		end
	end,
	[9837] = function(T, T, T)
		return function(T, F)
			local F = T[1]
			return function()
				local T = F.Character
				local F = T and (T:FindFirstChild("HumanoidRootPart"))
				if not F then
					return nil
				end
				T = GetHightFloor()
				if not T then
					return nil
				end
				local M = workspace.Map.Dungeon:FindFirstChild(tostring(T))
				if not M then
					return nil
				end
				local _, B = 1 / 0
				for t, Q in ipairs(workspace.Enemies:GetChildren()) do
					if IsMobAlive(Q) then
						if Q.Name ~= "Blank Buddy" then
							T = Q:FindFirstChild("HumanoidRootPart")
							Q:FindFirstChildOfClass("Humanoid")
							if IsPointInsideModel(M, T.Position) then
								t = (T.Position - F.Position).Magnitude
								if t < _ then
									_, B = t, Q
								else
								end
							else
							end
						else
						end
					else
					end
				end
				return B
			end
		end
	end,
	UD = function(T, F, M, _)
		local B = T[37]
		B()
		for T, t in F, M, _ do
			B(true, T, t)
		end
	end,
	[14529] = function(T, T, T)
		return function(T, T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			local t = T[5]
			return function()
				local T = 1
				while true do
					if T <= 0 then
						return
					else
						F[4][F[6]] = true
						local F = M[4][M[6]][nil]
						_[4][_[6]](12331730, 4)
						B[4][B[6]] = 431056870
						t[4][t[6]]()
						T = 0
					end
				end
			end
		end
	end,
	[6487] = function(T, T, T, T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				if
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
					== "[You already own this item.]"
				then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "[You already own this item.]", ShowTime = 5 })
					task.wait(5)
					return
				end
				if M.Data.Fragments.Value < 5000 then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Frag >= 5k", ShowTime = 5 })
					wait(5)
					return
				end
				if CheckCountItem("Dark Fragment", 1) then
					if CheckCountItem("Ectoplasm", 250) then
						if CheckCountItem("Bones", 500) then
							WarnOnce(
								"SoulGuitarReady",
								"Soul Guitar: du nguyen lieu, dang giai do (can Full Moon de bat dau)."
							)
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy")
							if game.PlaceId == getgenv().CheckPlaceId then
								GuitarPuzzleProgress()
							else
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
							end
							return
						end
					end
				end
				if CheckCountItem("Dark Fragment", 1) then
					local T, F, B = DetectRequestSoulGuitar()
					WarnOnce("SoulGuitarFarm", "Soul Guitar: dang farm nguyen lieu (" .. tostring(T[1]) .. ").")
					if game.PlaceId == F then
						local F = DetectMob(T)
						if F then
							while true do
								task.wait()
								sizepart(F)
								BringMob(F)
								UsedualFlock()
								ClickM1(F)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(F.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(F.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								local t = IsMobAlive(F)
								if if t then not Settings["Auto Soul Guitar"] else not t then
									break
								end
							end
						elseif typeof(T) == "table" then
							if #_[4][_[6]] >= #T then
								_[4][_[6]] = {}
								return
							end
							local F = DetectPartSpawnMob(DetectNameTablePart(T))
							if F then
								table.insert(_[4][_[6]], DetectNameTablePart(T))
								while true do
									wait()
									toTarget(F.CFrame * CFrame.new(0, 60, 0))
									local _, t = F.Position, M.Character.HumanoidRootPart
									if
										(_ - t.Position).Magnitude <= 100
										or DetectMob(T)
										or not Settings["Auto Soul Guitar"]
									then
										break
									end
								end
								wait(1)
							end
						else
							local F = DetectPartSpawnMob(T, true)
							if F then
								Instance.new("IntValue", F).Name = "Ignored"
								while true do
									wait()
									toTarget(F.CFrame * CFrame.new(0, 60, 0))
									local _, t = F.Position, M.Character.HumanoidRootPart
									if
										(_ - t.Position).Magnitude <= 100
										or DetectMob(T)
										or not Settings["Auto Soul Guitar"]
									then
										break
									end
								end
								wait(1)
							else
								DeleteIgnoredMobSpawn()
							end
						end
					else
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(B)
					end
				else
					WarnOnce("SoulGuitarDark", "Soul Guitar: thieu Dark Fragment, can lam Darkbeard o Sea 2.")
					if game.PlaceId == getgenv().CheckPlaceId2 then
						if CheckNameBoss("Darkbeard") then
							local T = CheckNameBoss("Darkbeard")
							if T then
								while true do
									task.wait()
									sizepart(T)
									if Settings["Select Weapon"] == "Blox Fruit" then
										toTarget(
											CFrame.new(T.HumanoidRootPart.Position)
												* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
										)
									else
										toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									end
									UsedualFlock()
									ClickM1(T)
									local F = IsMobAlive(T)
									if if F then not Settings["Auto Soul Guitar"] else not F then
										break
									end
								end
							end
						elseif
							M.Character:FindFirstChild("Fist of Darkness")
							or M.Backpack:FindFirstChild("Fist of Darkness")
						then
							if
								(
									game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.Position
									- M.Character.HumanoidRootPart.Position
								).Magnitude <= 5
							then
								equiptool("Fist of Darkness")
								firetouchinterest(
									game.Players.LocalPlayer.Character["Fist of Darkness"].Handle,
									game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection,
									0
								)
								firetouchinterest(
									game.Players.LocalPlayer.Character["Fist of Darkness"].Handle,
									game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection,
									1
								)
								firetouchinterest(
									M.Character.HumanoidRootPart,
									game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection,
									0
								)
								firetouchinterest(
									M.Character.HumanoidRootPart,
									game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection,
									1
								)
							else
								toTarget(game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.CFrame)
							end
						else
							local T = GetNearestChest()
							if T then
								local F
								while true do
									task.wait()
									if
										(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - T.Position).Magnitude
										<= 5
									then
										if F then
											if tick() - F >= 5 then
												Instance.new("IntValue", T).Name = "Ignored"
												wait(0.5)
											end
										else
											F = tick()
										end
										local F, _ = game, game
										F:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, _)
										wait()
										F, _ = game, game
										F:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, _)
										TweenManager.CancelCurrent()
									else
									end
									toTarget(T.CFrame, true)
									local F = (if T then not T.Parent else not T)
										or not Settings["Auto Soul Guitar"]
										or M.Character:FindFirstChild("Fist of Darkness")
										or M.Backpack:FindFirstChild("Fist of Darkness")
									if
										F
										or T:GetAttribute("IsDisabled")
										or T:FindFirstChild("Ignored")
										or not T:FindFirstChild("TouchInterest")
									then
										break
									end
								end
							else
								local T = PathFindChest()
								if T then
									toTarget(T.Part.CFrame)
									if
										(T.Part.Position - M.Character.HumanoidRootPart.Position).Magnitude <= 100
										or GetNearestChest()
									then
										Instance.new("IntValue", T).Name = "Ignored"
									end
								else
									print("delete")
									for T, T in
										pairs(
											game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()
										)
									do
										if T:FindFirstChild("Ignored") then
											T:FindFirstChild("Ignored"):Destroy()
										end
									end
								end
							end
						end
					else
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
					end
				end
			end
		end
	end,
	[60] = coroutine.isyieldable,
	[15411] = function(T, T, T, T)
		return function(T)
			return function()
				local T, F, M = next, game:GetService("Workspace").Enemies:GetChildren()
				for _, _ in T, F, M do
					if _.Name ~= "Spirit Tree" then
						if _:GetAttribute("Level") then
							if _:GetAttribute("FruitType") then
								return _
							end
						end
					end
				end
				M, T, F = next, game:GetService("ReplicatedStorage"):GetChildren()
				for _, _ in M, T, F do
					if _.Name ~= "Spirit Tree" then
						if _:GetAttribute("Level") then
							if _:GetAttribute("FruitType") then
								return _
							end
						end
					end
				end
			end
		end
	end,
	yJ = function(T, F, M, _, B, t, Q, r, D)
		if D <= 92 then
			local P = T[64](t, 2 + M)
			return 128 <= P and 53 or 96, _, F, P
		elseif D <= 93 then
			local D
			B[Q], D = T[72](t, M), M + 4
			return 61, _, D, r
		else
			local T, M, t = _ - 128, 16384 * (F - 128), B * 128
			return 59, t + (M + T), 3, r
		end
	end,
	JJ = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if M <= 9 then
			if M <= 8 then
				local E = T[64](B, 2 + F)
				return 128 <= E and 17 or 26, r, F, A, E
			else
				local E = (_ + r * D) % 256
				T[22](B, A, (T[8](F, E, (T[64](P, A + t)))))
				return 10, E, F, A, Q
			end
		elseif M <= 10 then
			local T, M, _ = s[1], s[3], s[4]
			local B, t = T + M, M <= 0
			T, M = B >= _, B <= _
			_ = t and T or not t and M
			s[1] = B
			if _ then
				return 9, r, F, B, Q
			else
				return 0, r, F, A, Q
			end
		else
			return 7, r, F + 1, A, Q
		end
	end,
	rJ = function(T, F, M, _, B, t, Q, r, D)
		if M <= 56 then
			return 33, _, D, t, 1 + B
		elseif M <= 57 then
			local M, P = T[42], T[72](B, _ + r)
			M(F, r, (T[8](Q, T.YD[t], P)))
			return 112, _, D, T.iD[t], B
		else
			local F = 1 + D
			local M = T[64](B, F)
			return 128 > M and 111 or 128, F, M, t, B
		end
	end,
	qD = function(T, F, M, _, B, t, Q, r)
		if r <= 183 then
			if r <= 182 then
				local D, P, P = T[64](t, _), 1 + _, T[67](B)
				T[24](P, 0, D)
				return 198, P, F
			else
				return 84 < F and 185 or 187, M, F
			end
		elseif r <= 184 then
			local T, _, B = Q[2], Q[3], Q[4]
			local t, r = T + _, _ <= 0
			T, _ = t >= B, t <= B
			B = r and T or not r and _
			Q[2] = t
			if B then
				return 181, M, t
			else
				return 145, M, F
			end
		else
			return F ~= 124 and 71 or 38, M, F
		end
	end,
	[102] = buffer.readu16,
	U = function(T, F, M, _, B, t, Q, r, D, P, s)
		if M <= 97 then
			if M <= 96 then
				local A = F - 665
				local E, v, j = T[109](A), T[109](A), 1 + 0
				local m = 1 - j
				return 6, { A + 0, m, j, nil, r }, D, E, B, v, t, s
			else
				return 64, r, 1 + D, F, B, P, t, s
			end
		elseif M <= 98 then
			local A = s - 128
			local E = 128 * _ + A
			return 146, r, D, F, 2 + B, P, t, E
		elseif M <= 99 then
			return 88, r, D, F, 1, P, t, s
		else
			local M = T[64](Q, B + 1)
			return M < 128 and 156 or 16, r, D, F, B, P, M, s
		end
	end,
	QD = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v)
		if s <= 206 then
			local j, m, q = Q[5], Q[3], Q[4]
			local n, H = j + m, m <= 0
			j, m = n >= q, n <= q
			q = H and j or not H and m
			Q[5] = n
			if q then
				return 88, Q, E, D, M, v, t, _, r, F, B, n
			else
				return 212, Q, E, D, M, v, t, _, r, F, B, A
			end
		elseif s <= 207 then
			local s = T[64](M, 2 + E)
			if 128 > s then
				return 140, Q, E, D, s, v, t, _, r, F, B, A
			else
				return 78, Q, E, D, M, v, s, _, r, F, B, A
			end
		else
			local F, _, B, t = T[63], (247 + E) % 256, T[67](P), P - P % 4
			local T, r = t - 1, 4 + 0
			local D = 0 - r
			return 206, { Q, nil, r, T + 0, D }, _, 247, M, F, 121, 103, B, 4160223223, t, A
		end
	end,
	NJ = function(T, T, F, M, _, B, t)
		if B <= 13 then
			if B <= 12 then
				return 20, M + 3, _, t
			else
				local Q, r = t - 128, (F - 128) * 16384
				local F = 128 * T + (Q + r)
				return 25, M, 3 + _, F
			end
		elseif B <= 14 then
			return 25, M, 1 + _, t
		else
			return 25, M, 4 + _, t
		end
	end,
	[6739] = function(T, T, T, T, T, T)
		return function(T, T)
			return function()
				if CheckCountItem("Azure Ember", tonumber(Settings["Values Azure Ember"])) then
					if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
						game:GetService("ReplicatedStorage").Modules.Net
							:FindFirstChild("RF/KitsuneStatuePray")
							:InvokeServer()
						wait(5)
					end
				end
			end
		end
	end,
	[87] = function(T, T, T, T)
		return function(T, T, T)
			return function(T)
				local F, M, _ =
					next, game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", false)
				for B, B in F, M, _ do
					if B.Name == T then
						return B
					end
				end
			end
		end
	end,
	[75] = rawget,
	[56] = buffer.writeu16,
	[10050] = function(T, T, T)
		return function(T)
			local F = T[1]
			local M = T[2]
			return function()
				if not StackFarmOther then
					return
				end
				local T = false
				for _, B in next, SeaEventSelect(), nil do
					if B and _ ~= "Only Farm Ship Brigade" then
						T = true
						break
					end
				end
				if not T then
					WarnOnce("NoSeaEvent", "Chua chon su kien nao o Sea Event > Select Sea Events.")
					return
				end
				local T = DetectSeaEvents()
				if T then
					F()
					if T.Name == "Terrorshark" then
						getgenv().PathTerrorshark = T
					end
					getgenv().PathSpinBoat = T
					getgenv().SeaFightTarget = T
					repeat
						task.wait()
						local F, _ = T:FindFirstChild("HumanoidRootPart"), T:FindFirstChildWhichIsA("Humanoid")
						local B
						if Settings["Use Click M1 Fruit For Sea Event"] then
							if Settings["Use Dragonstorm For Sea Event"] then
							else
								if NameWeapon("Blox Fruit") == "Kitsune-Kitsune" then
									if F then
										if _ then
											if _.Health > 0 then
												local t = F.CFrame.LookVector * Vector3.new(1, 0, 1)
												B = CFrame.new(
													F.Position
														+ Vector3.new(0, 17.39, 0)
														+ (t.Magnitude > 0.01 and t.Unit or Vector3.new(0, 0, -1))
															* 4.66
												)
											else
											end
										else
										end
									else
									end
								else
								end
							end
						else
						end
						F = T:FindFirstChild("Engine")
							and T:FindFirstChild("Health")
							and not Settings["Use Dragonstorm For Sea Event"]
							and not Settings["Use Click M1 Skull Guitar For Sea Event"]
							and not Settings["Auto Change Dragonstorm When Kill Boat"]
						TeleportSeaEvents(T, B, F)
						if T:FindFirstChildWhichIsA("Humanoid") then
							if Settings["Use Dragonstorm For Sea Event"] then
								if Settings["Auto Change Dragonstorm With Skull Guitar"] then
									_ = NameWeapon("Gun")
									if if _ then NameWeapon("Gun") ~= "Dragonstorm" else not _ then
										game:GetService("ReplicatedStorage").Remotes.CommF_
											:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
									end
								end
								equiptool(NameWeapon("Gun"))
								SpamGunDragonStorm(T.HumanoidRootPart)
								if M:DistanceFromCharacter(T.HumanoidRootPart.Position) < 400 then
									UseSkillGun()
								end
							elseif Settings["Use Click M1 Fruit For Sea Event"] then
								equiptool(NameWeapon("Blox Fruit"))
								local _ = NameWeapon("Blox Fruit")
								if M.Character:FindFirstChild(_) then
									if M.Character[_]:FindFirstChild("LeftClickRemote") then
										getgenv().UseFruitM1(T, nil, B)
									end
								end
							else
								UsedualFlock()
								ClickM1(T, true)
							end
						else
							local _ = T:FindFirstChild("HumanoidRootPart") or T:FindFirstChild("Engine")
							if _ then
								if T.Name == "SeaBeast1" then
									getgenv().PathSeaBeast = T
									getgenv().AimPos = CFrame.new(_.Position.X, 40, _.Position.Z)
								else
									getgenv().AimPos = F
											and CFrame.new(_.Position.X, math.max(_.Position.Y + 10, 8), _.Position.Z)
										or CFrame.new(
											M.Character.HumanoidRootPart.Position.X,
											-58,
											M.Character.HumanoidRootPart.Position.Z
										)
								end
								if Settings["Use Dragonstorm For Sea Event"] then
									if Settings["Auto Change Dragonstorm With Skull Guitar"] then
										local F = NameWeapon("Gun")
										if if F then NameWeapon("Gun") ~= "Dragonstorm" else not F then
											game:GetService("ReplicatedStorage").Remotes.CommF_
												:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
										end
									end
									equiptool(NameWeapon("Gun"))
									SpamGunDragonStorm(_)
									if M:DistanceFromCharacter(_.Position) < 400 then
										UseSkillGun()
									end
								elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
									if Settings["Auto Change Dragonstorm With Skull Guitar"] then
										local F = NameWeapon("Gun")
										if if F then NameWeapon("Gun") ~= "Skull Guitar" else not F then
											game:GetService("ReplicatedStorage").Remotes.CommF_
												:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Skull Guitar" }))
										end
									end
									equiptool(NameWeapon("Gun"))
									SpamGunSkullGuitar(_)
									if M:DistanceFromCharacter(_.Position) < 400 then
										UseSkillGun()
									end
								elseif
									Settings["Auto Change Dragonstorm When Kill Boat"]
									and T:FindFirstChild("Health")
									and T.Health.Value > 0
									and T:FindFirstChild("Engine")
								then
									local F = NameWeapon("Gun")
									if if F then NameWeapon("Gun") ~= "Dragonstorm" else not F then
										game:GetService("ReplicatedStorage").Remotes.CommF_
											:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
									end
									equiptool(NameWeapon("Gun"))
									SpamGunDragonStorm(_)
									if M:DistanceFromCharacter(_.Position) < 400 then
										UseSkillGun()
									end
								elseif
									Settings["Use Click M1 Fruit For Sea Event"]
									and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune"
									and T.Name == "SeaBeast1"
								then
									equiptool(NameWeapon("Blox Fruit"))
									local F = NameWeapon("Blox Fruit")
									if M.Character:FindFirstChild(F) then
										if M.Character[F]:FindFirstChild("LeftClickRemote") then
											getgenv().UseFruitM1(T)
										end
									end
								elseif
									Settings["Use Click M1 Fruit For Sea Event"]
									and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune"
								then
									if M:DistanceFromCharacter(_.Position) < 400 then
										AutoAllSkill()
									end
								elseif M:DistanceFromCharacter(_.Position) < 400 then
									AutoUseSkillSeabeast()
								end
							end
						end
					until (if T then not T.Parent else not T)
						or not SeaEventOn()
						or SeaTargetGone(T)
						or T:FindFirstChildWhichIsA("Humanoid") and T.Humanoid.Health <= 0
						or not StackFarmOther
					getgenv().SeaFightTarget = nil
				else
					getgenv().SeaFightTarget = nil
					getgenv().PathSeaBeast = false
					getgenv().PathTerrorshark = false
					getgenv().PathSpinBoat = false
					BuyBoatAndTeleBoat()
				end
			end
		end
	end,
	kJ = function(T, F, M, _, B, t, Q, r, D)
		if D then
			if r <= 66 then
				local D, P, s = 1 + B, (M + 246) % 256, 0
				T[42](T.pD, 0, (T[8](T[72](F, 0 + D), 4143380214, T.YD[P])))
				D = T.iD[P]
				return 198, t, B, T[7](T.pD, t), F
			elseif r <= 67 then
				local D = B + 1
				local P = T[64](F, D)
				return P < 128 and 171 or 46, D, P, M, F
			else
				return 52, t, B - 4294967296, M, F
			end
		elseif r <= 69 then
			local D = T[64](F, 1 + t)
			return 128 > D and 85 or 204, t, B, D, F
		elseif r <= 70 then
			local r, D = T[64](Q, B), B + 1
			if 167 < r then
				return 199, t, r, M, D
			else
				return 193, t, D, M, F
			end
		else
			local T = _[M]
			if T then
				return 198, t, B, T, F
			else
				return 155, t, B, M, F
			end
		end
	end,
	[14097] = function(T, T, T, T)
		return function(T)
			local F = T[1]
			return function()
				if not (getHighestPoint()) then
					local T = DetectNpc("Advanced Fruit Dealer")
					if T then
						toTarget(T.HumanoidRootPart.CFrame)
						return
					end
				end
				local T = getBlueGear()
				if T then
				else
					task.wait(0.3)
					T = getBlueGear()
				end
				if T and T.Transparency ~= 1 then
					if game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility") then
						game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility"):Destroy()
					end
					toTarget(T.CFrame)
				elseif T and T.Transparency == 1 then
					if
						getHighestPoint()
						and (
								getHighestPoint().CFrame * CFrame.new(0, 211.88, 0).Position
								- F.Character.HumanoidRootPart.Position
							).Magnitude
							> 10
					then
						toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
					else
						game.Players.LocalPlayer.CameraMode = "LockFirstPerson"
						game.Players.LocalPlayer.CameraMode = "Classic"
						local T = tick()
						repeat
							wait()
							game:GetService("Workspace").CurrentCamera.CFrame = CFrame.new(
								game:GetService("Workspace").CurrentCamera.CFrame.Position,
								game:GetService("Lighting"):GetMoonDirection()
									+ game:GetService("Workspace").CurrentCamera.CFrame.Position
							)
						until tick() - T >= 3
						game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
						task.wait(0.5)
						if not (CheckAbility()) then
							if not (game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility")) then
								T = game:GetService("ReplicatedStorage").FX.Agility:Clone()
								T.Parent = game.Players.LocalPlayer.Character.HumanoidRootPart
								T.Enabled = false
							end
						end
						task.wait(1.5)
					end
				end
			end
		end
	end,
	[22] = buffer.writeu8,
	[10239] = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v, v, v)
		local v, j, m, q, n, H, a, L, b, U, e, G, o, C, X, Y, Z =
			T[109],
			T[104],
			T[8],
			T[28],
			T[53],
			T[85],
			T[83],
			T[46],
			T.TD,
			T[64],
			T[42],
			T[72],
			T[22],
			T[91],
			T[21],
			T.UD,
			T[100]
		return function(z, c, d)
			local d, J, R, O, u, S, y, N, f, V, w, l, k, I, K, g, h = v, j, m, q, n, H, a, L, b, U, e, G, o, C, X, Y, Z
			return function(...)
				local v, j, m, q, n
				local H = d(t)
				local t, a, L, b, U, e, G, o, C, X, Y, Z, x
				if s == 99 then
					Z, x = r, c
					while true do
						local p = A[Z]
						if p < 25 then
							if p >= 12 then
								if p >= 18 then
									if p >= 21 then
										if p >= 23 then
											if p ~= 24 then
												a, j = { ... }, F[Z]
												J(a, 1, M[Z], j, H)
											else
												H[M[Z]] = z[F[Z]]
											end
										else
											if p == 22 then
												Y, a = { [8] = G, [7] = Y, [9] = q, [5] = n, [6] = b }, M[Z]
												G, q = H[a + 2] + 0, H[a + 1] + 0
												b, Z = H[a] - G, E[Z]
											else
												return
											end
										end
									else
										if p < 19 then
											H[F[Z]] = H[M[Z]]()
										elseif p ~= 20 then
											H[M[Z]] = R(H[E[Z]], H[F[Z]])
										else
											H[M[Z]] = H[E[Z]]
										end
									end
								else
									if p >= 15 then
										if p >= 16 then
											if p == 17 then
												H[M[Z]] = H[E[Z]][F[Z]]
											else
												Z = if H[E[Z]] then F[Z] else M[Z]
											end
										else
											H[E[Z]](Q[Z])
										end
									else
										if p < 13 then
											H[M[Z]] = R(D[Z], _[Z])
										else
											if p == 14 then
												Z = E[Z]
											else
												a = F[Z]
												H[a], H[a + 1] = M[Z], E[Z]
											end
										end
									end
								end
							else
								if p >= 6 then
									if p < 9 then
										if p < 7 then
											H[M[Z]] = F[Z]
										else
											if p == 8 then
												H[E[Z]] = H[F[Z]] >= M[Z]
											else
												Z = if F[Z] <= H[E[Z]] then Z else M[Z]
											end
										end
									else
										if p < 10 then
											H[F[Z]] = x
										else
											if p == 11 then
												Z = if H[F[Z]] ~= E[Z] then M[Z] else Z
											else
												a = E[Z]
												H[a], H[a + 1] = _[Z], Q[Z]
											end
										end
									end
								else
									if p >= 3 then
										if p < 4 then
											H[F[Z]] = H[M[Z]][H[E[Z]]]
										else
											if p ~= 5 then
												H[E[Z]] = R(H[M[Z]], _[Z])
											else
												j, a = E[Z], M[Z] + 1
												for W = 1, F[Z], 1 do
													j = u(R(j, (O(j, 13))), 536870911)
													j = R(j, (S(j, 13)))
													j = u(R(j, (O(j, 14))), 536870911)
													E[a] = R(E[a], (u(S(j, 0), 127)))
													F[a] = R(F[a], (u(S(j, 7), 127)))
													M[a] = R(M[a], (u(S(j, 14), 127)))
													A[a] = R(A[a], (u(S(j, 21), 127)))
													a = a + 1
												end
												A[Z] = 43
											end
										end
									else
										if p < 1 then
											H[F[Z]] = H[E[Z]](H[M[Z]])
										else
											if p == 2 then
												a = F[Z]
												j, o, v = H[a], H[a + 1], H[a + 2]
												H[a] = j(o, v)
											else
												H[M[Z]] = H[F[Z]] ~= E[Z]
											end
										end
									end
								end
							end
						else
							if p >= 38 then
								if p >= 44 then
									if p < 47 then
										if p < 45 then
											H[E[Z]] = H[M[Z]] + H[F[Z]]
										else
											if p ~= 46 then
												Z = if H[E[Z]] then M[Z] else F[Z]
											else
												x = H[F[Z]]
											end
										end
									else
										if p < 49 then
											if p == 48 then
												a, j, o = E[Z], M[Z], F[Z]
												v, U, t = a + o - 1, a + j, y(H[a](N(H, a + 1, a + j)))
												J(t, 1, o, a, H)
											else
												H[M[Z]] = f[D[Z]][_[Z]]
											end
										else
											if p == 50 then
												a, j, o, v =
													F[Z], R(x, u(S(x, 14), 262143), (u(S(x, 28), 15))), M[Z], E[Z]
												U = v < 16384 and 7 or (v < 2097152 and 14 or 21)
												t, X = u(v, O(1, U) - 1), S(v, U)
												M[Z] = R(o, 38, (u(S(j, 14), 127)))
												F[Z] = R(a, 1, (u(S(j, 7), 127)))
												E[Z] = R(t, 89, (u(j, 127)))
												A[Z] = R(X, 62, (u(S(j, 21), 127)))
												Z = Z - 1
											else
												H[F[Z]] = D[Z] .. H[M[Z]]
											end
										end
									end
								else
									if p < 41 then
										if p >= 39 then
											if p == 40 then
												H[F[Z]](H[E[Z]])
											else
												H[M[Z]][D[Z]] = _[Z]
											end
										else
											b += G
											a = if G <= 0 then b >= q else b <= q
											if a then
												H[F[Z]] = b
												Z = E[Z]
											else
												Z = M[Z]
											end
										end
									else
										if p < 42 then
											H[F[Z]] = Q[Z]
										else
											if p == 43 then
											else
												a, j = E[Z], H[M[Z]]
												H[a + 1] = j
												H[a] = j[_[Z]]
											end
										end
									end
								end
							else
								if p >= 31 then
									if p >= 34 then
										if p >= 36 then
											if p ~= 37 then
												H[E[Z]] = H[M[Z]] == F[Z]
											else
												local W, TD, FD =
													E[Z], R(F[Z], (u(R(x, (u(S(x, 29), 7))), 536870911))), B[6]
												local MD = R(FD[W], 231503553)
												FD[W] = MD
												W, FD = B[5], MD + 1
												MD = V(W, FD)
												local _D, BD
												if MD < 128 then
													_D, BD = MD, FD + 1
												else
													local tD = V(W, FD + 1)
													if tD < 128 then
														_D, BD = MD - 128 + tD * 128, FD + 2
													else
														local QD = V(W, FD + 2)
														if QD < 128 then
															_D, BD = MD - 128 + (tD - 128) * 16384 + QD * 128, FD + 3
														else
															local rD = V(W, FD + 3)
															_D, BD =
																(MD - 128) * 2097152
																	+ (tD - 128) * 128
																	+ (QD - 128)
																	+ rD % 128 * 16384
																	+ (rD - rD % 128) * 2097152,
																FD + 4
														end
													end
												end
												MD, FD = TD * 16843009, BD + _D
												local tD = FD - _D % 4
												for _D = BD, tD - 1, 4 do
													w(W, _D, (R(l(W, _D), MD)))
												end
												for MD = tD, FD - 1, 1 do
													k(W, MD, (R(V(W, MD), TD)))
												end
												E[Z] = 90
												F[Z] = 100
												M[Z] = 23
												A[Z] = 43
											end
										elseif p == 35 then
											local W, TD, FD = E[Z], M[Z], B[6]
											local MD = R(FD[W], 231503553)
											FD[W] = MD
											FD, W = B[5], MD + 1
											MD = V(FD, W)
											local _D, BD
											if MD < 128 then
												_D, BD = MD, W + 1
											else
												local tD = V(FD, W + 1)
												if tD < 128 then
													_D, BD = MD - 128 + tD * 128, W + 2
												else
													local QD = V(FD, W + 2)
													if QD < 128 then
														_D, BD = MD - 128 + (tD - 128) * 16384 + QD * 128, W + 3
													else
														local rD = V(FD, W + 3)
														_D, BD =
															(MD - 128) * 2097152
																+ (tD - 128) * 128
																+ (QD - 128)
																+ rD % 128 * 16384
																+ (rD - rD % 128) * 2097152,
															W + 4
													end
												end
											end
											W, MD = TD * 16843009, BD + _D
											local tD = MD - _D % 4
											for _D = BD, tD - 1, 4 do
												w(FD, _D, (R(l(FD, _D), W)))
											end
											for W = tD, MD - 1, 1 do
												k(FD, W, (R(V(FD, W), TD)))
											end
											E[Z] = 81
											M[Z] = 139
											F[Z] = 135
											A[Z] = 43
										else
											return H[E[Z]]
										end
									else
										if p < 32 then
											Z = if H[M[Z]] ~= _[Z] then E[Z] else Z
										else
											if p ~= 33 then
												H[M[Z]][D[Z]] = H[F[Z]]
											else
												H[M[Z]] = R(H[E[Z]], F[Z])
											end
										end
									end
								else
									if p < 28 then
										if p >= 26 then
											if p ~= 27 then
												j, a = (R(F[Z], (u(R(x, (u(S(x, 29), 7))), 536870911)))), E[Z] + 1
												for D = 1, M[Z], 1 do
													j = u(R(j, (O(j, 13))), 536870911)
													j = R(j, (S(j, 13)))
													j = u(R(j, (O(j, 14))), 536870911)
													E[a] = R(E[a], (u(S(j, 0), 127)))
													F[a] = R(F[a], (u(S(j, 7), 127)))
													M[a] = R(M[a], (u(S(j, 14), 127)))
													A[a] = R(A[a], (u(S(j, 21), 127)))
													a = a + 1
												end
												A[Z] = 43
											else
												H[E[Z]] = H[F[Z]] ~= H[M[Z]]
											end
										else
											H[M[Z]] = H[E[Z]] == _[Z]
										end
									else
										if p < 29 then
											H[M[Z]] = H[E[Z]][_[Z]]
										elseif p == 30 then
											H[E[Z]] = f[_[Z]]
										else
											H[M[Z]] = H[F[Z]] + E[Z]
										end
									end
								end
							end
						end
						Z = Z + 1
					end
				else
					x, Z = c, r
				end
				if s == 106 then
					while true do
						local r = E[Z]
						if r >= 31 then
							if r < 46 then
								if r >= 38 then
									if r < 42 then
										if r >= 40 then
											if r ~= 41 then
												local D, s, c = F[Z], M[Z], B[6]
												local p = R(c[D], 231503553)
												c[D] = p
												c, D = B[5], p + 1
												p = V(c, D)
												local W, TD
												if p < 128 then
													W, TD = p, D + 1
												else
													local FD = V(c, D + 1)
													if FD < 128 then
														W, TD = p - 128 + FD * 128, D + 2
													else
														local MD = V(c, D + 2)
														if MD < 128 then
															W, TD = p - 128 + (FD - 128) * 16384 + MD * 128, D + 3
														else
															local _D = V(c, D + 3)
															W, TD =
																(p - 128) * 2097152
																	+ (FD - 128) * 128
																	+ (MD - 128)
																	+ _D % 128 * 16384
																	+ (_D - _D % 128) * 2097152,
																D + 4
														end
													end
												end
												p, D = s * 16843009, TD + W
												local FD = D - W % 4
												for W = TD, FD - 1, 4 do
													w(c, W, (R(l(c, W), p)))
												end
												for p = FD, D - 1, 1 do
													k(c, p, (R(V(c, p), s)))
												end
												F[Z] = 167
												M[Z] = 209
												A[Z] = 142
												E[Z] = 28
											else
												H[A[Z]] = {}
											end
										else
											if r ~= 39 then
												if m then
													for D in I, m, nil do
														local s = m[D]
														if s then
															s[4] = s
															s[5] = H[D]
															s[6] = 5
															m[D] = nil
														end
													end
												end
												if e then
													for D, s in I, e, nil do
														local c = s[5]
														if e then
															s = e[D]
															if s then
																local p, W = D + c, d(c)
																J(H, D, p - 1, 1, W)
																s[4] = W
																s[6] = 1
																e[D] = nil
															end
														end
													end
												end
												return H[F[Z]]
											else
												Z = if H[A[Z]] ~= F[Z] then M[Z] else Z
											end
										end
									else
										if r < 44 then
											if r == 43 then
												a = z[A[Z]]
												H[M[Z]] = a[4][a[6]][H[F[Z]]]
											else
												Z = if H[M[Z]] ~= H[F[Z]] then A[Z] else Z
											end
										else
											if r ~= 45 then
												Z = if H[A[Z]] < H[F[Z]] then Z else M[Z]
											else
												j, a = (R(A[Z], (u(R(x, (u(S(x, 29), 7))), 536870911)))), F[Z] + 1
												for D = 1, M[Z], 1 do
													j = u(R(j, (O(j, 13))), 536870911)
													j = R(j, (S(j, 13)))
													j = u(R(j, (O(j, 14))), 536870911)
													F[a] = R(F[a], (u(S(j, 0), 127)))
													A[a] = R(A[a], (u(S(j, 7), 127)))
													M[a] = R(M[a], (u(S(j, 14), 127)))
													E[a] = R(E[a], (u(S(j, 21), 127)))
													a = a + 1
												end
												E[Z] = 28
											end
										end
									end
								else
									if r < 34 then
										if r >= 32 then
											if r == 33 then
												H[M[Z]](H[F[Z]], H[A[Z]])
											else
												H[A[Z]][_[Z]] = H[M[Z]]
											end
										else
											Z = A[Z]
										end
									else
										if r >= 36 then
											if r == 37 then
												Y, a, j = { [8] = G, [7] = Y, [9] = q, [5] = n, [6] = b }, M[Z], K(g)
												j(T, H[a], H[a + 1], H[a + 2])
												n = A[Z]
												Z, b = F[Z], j
											else
												H[A[Z]]()
											end
										else
											if r == 35 then
												H[M[Z]] = H[A[Z]]()
											else
												a = z[A[Z]]
												H[M[Z]] = a[4][a[6]]
											end
										end
									end
								end
							else
								if r < 54 then
									if r < 50 then
										if r >= 48 then
											if r ~= 49 then
												H[F[Z]] = H[M[Z]] + A[Z]
											else
												a, j, o = M[Z], F[Z], A[Z]
												v, U = a + o - 1, a + j
												t = H[U]
												X = t.n
												C = j + X - 1
												t.n = C
												J(t, 1, X, j, t)
												J(H, a + 1, U - 1, 1, t)
												L = y(H[a](N(t, 1, t.n)))
												J(L, 1, o, a, H)
											end
										else
											if r == 47 then
												a, j, o = M[Z], A[Z], F[Z]
												v = H[a]
												J(H, a + 1, a + j, o + 1, v)
											else
												H[M[Z]] = H[A[Z]]
											end
										end
									else
										if r < 52 then
											if r == 51 then
												H[F[Z]] = P[Z] .. H[M[Z]]
											else
												f[Q[Z]] = H[F[Z]]
											end
										elseif r == 53 then
											H[A[Z]] = f[_[Z]]
										else
											if m then
												for T in I, m, nil do
													local D = m[T]
													if D then
														D[4] = D
														D[5] = H[T]
														D[6] = 5
														m[T] = nil
													end
												end
											end
											if e then
												for T, D in I, e, nil do
													local s = D[5]
													if e then
														D = e[T]
														if D then
															local L, C = T + s, d(s)
															J(H, T, L - 1, 1, C)
															D[4] = C
															D[6] = 1
															e[T] = nil
														end
													end
												end
											end
											return H[F[Z]](H[A[Z]], N(H[M[Z]], 1, H[M[Z]].n))
										end
									end
								else
									if r < 58 then
										if r < 56 then
											if r == 55 then
												a = F[Z]
												H[a], H[a + 1] = H[M[Z]], H[A[Z]]
											else
												if m then
													for T in I, m, nil do
														local D = m[T]
														if D then
															D[4] = D
															D[5] = H[T]
															D[6] = 5
															m[T] = nil
														end
													end
												end
												if e then
													for T, D in I, e, nil do
														local s = D[5]
														if e then
															D = e[T]
															if D then
																local L = d(s)
																J(H, T, T + s - 1, 1, L)
																D[4] = L
																D[6] = 1
																e[T] = nil
															end
														end
													end
												end
												return H[M[Z]](H[A[Z]], _[Z])
											end
										else
											if r == 57 then
												H[F[Z]](H[A[Z]])
											else
												if m then
													for T in I, m, nil do
														local D = m[T]
														if D then
															D[4] = D
															D[5] = H[T]
															D[6] = 5
															m[T] = nil
														end
													end
												end
												if e then
													for T, D in I, e, nil do
														local s = D[5]
														if e then
															D = e[T]
															if D then
																local L = d(s)
																J(H, T, T + s - 1, 1, L)
																D[4] = L
																D[6] = 1
																e[T] = nil
															end
														end
													end
												end
												return _[Z]
											end
										end
									else
										if r < 60 then
											if r == 59 then
												if m then
													for T in I, m, nil do
														local D = m[T]
														if D then
															D[4] = D
															D[5] = H[T]
															D[6] = 5
															m[T] = nil
														end
													end
												end
												if e then
													for T, D in I, e, nil do
														local s = D[5]
														if e then
															D = e[T]
															if D then
																local L, C = T + s, d(s)
																J(H, T, L - 1, 1, C)
																D[4] = C
																D[6] = 1
																e[T] = nil
															end
														end
													end
												end
												return H[A[Z]], H[F[Z]]
											else
												H[M[Z]] = H[F[Z]](P[Z])
											end
										else
											if r == 61 then
												H[F[Z]] = H[M[Z]][P[Z]]
											else
												Z = if F[Z] < H[M[Z]] then Z else A[Z]
											end
										end
									end
								end
							end
						else
							if r >= 15 then
								if r >= 23 then
									if r < 27 then
										if r < 25 then
											if r == 24 then
												a, j = F[Z], H[A[Z]]
												H[a + 1] = j
												H[a] = j[Q[Z]]
											else
												local T, D, s =
													F[Z], R(A[Z], (u(R(x, (u(S(x, 29), 7))), 536870911))), B[6]
												local L = R(s[T], 231503553)
												s[T] = L
												s, T = B[5], L + 1
												L = V(s, T)
												local B, C
												if L < 128 then
													B, C = L, T + 1
												else
													local c = V(s, T + 1)
													if c < 128 then
														B, C = L - 128 + c * 128, T + 2
													else
														local K = V(s, T + 2)
														if K < 128 then
															B, C = L - 128 + (c - 128) * 16384 + K * 128, T + 3
														else
															local g = V(s, T + 3)
															B, C =
																(L - 128) * 2097152
																	+ (c - 128) * 128
																	+ (K - 128)
																	+ g % 128 * 16384
																	+ (g - g % 128) * 2097152,
																T + 4
														end
													end
												end
												L, T = D * 16843009, C + B
												local c = T - B % 4
												for B = C, c - 1, 4 do
													w(s, B, (R(l(s, B), L)))
												end
												for B = c, T - 1, 1 do
													k(s, B, (R(V(s, B), D)))
												end
												F[Z] = 181
												A[Z] = 80
												M[Z] = 119
												E[Z] = 28
											end
										else
											if r == 26 then
												a, j, o = M[Z], F[Z], A[Z]
												v, U, t = a + o - 1, a + j, y(H[a](N(H, a + 1, a + j)))
												J(t, 1, o, a, H)
											else
												b, q, G, n = Y[6], Y[9], Y[8], Y[5]
												Y = Y[7]
											end
										end
									else
										if r >= 29 then
											if r ~= 30 then
												j, a = F[Z], M[Z] + 1
												for T = 1, A[Z], 1 do
													j = u(R(j, (O(j, 13))), 536870911)
													j = R(j, (S(j, 13)))
													j = u(R(j, (O(j, 14))), 536870911)
													F[a] = R(F[a], (u(S(j, 0), 127)))
													A[a] = R(A[a], (u(S(j, 7), 127)))
													M[a] = R(M[a], (u(S(j, 14), 127)))
													E[a] = R(E[a], (u(S(j, 21), 127)))
													a = a + 1
												end
												E[Z] = 28
											else
												H[A[Z]][H[F[Z]]] = H[M[Z]]
											end
										else
											if r ~= 28 then
												a, j, o = A[Z], F[Z], M[Z]
												v, U = H[a], a + j
												t = H[U]
												J(H, a + 1, U - 1, o + 1, v)
												J(t, 1, t.n, o + j, v)
											else
											end
										end
									end
								else
									if r >= 19 then
										if r >= 21 then
											if r == 22 then
												H[A[Z]] = H[M[Z]] - F[Z]
											else
												H[F[Z]] = Q[Z]
											end
										else
											if r ~= 20 then
												local T
												local B, D, s = F[Z], P[Z], Q[Z]
												local Q = s[0]
												if Q then
													local q = #Q / 3
													if q > 0 then
														T = {}
														local n, L = m, e
														for G = 1, q, 1 do
															local q = (G - 1) * 3
															local C, Y = Q[q + 3], Q[q + 2]
															if C == 3 then
																n = n or {}
																local c = n[Y]
																if c then
																else
																	c = { [6] = Y, [4] = H }
																	n[Y] = c
																end
																T[G] = c
															else
																if C == 0 then
																	T[G] = H[Y]
																else
																	if C == 2 then
																		T[G] = z[Y]
																	else
																		if C == 1 then
																			L = L or {}
																			local C = L[Y]
																			if C then
																			else
																				C = { [4] = H, [5] = Q[q + 1], [6] = Y }
																				L[Y] = C
																			end
																			T[G] = C
																		else
																		end
																	end
																end
															end
														end
														m, e = n, L
													else
													end
												else
												end
												Q = s[-2]
												s[Q] = T
												local T = D(N(s, 1, s[-1]))
												s[Q] = nil
												H[B] = T
											else
												H[M[Z]] = f[_[Z]][P[Z]]
											end
										end
									else
										if r < 17 then
											if r ~= 16 then
												a = A[Z]
												local T, B, Q = b()
												if T then
													H[a] = B
													H[a + 1] = Q
													Z = M[Z]
												else
													Z = F[Z]
												end
												j, o, v = T, B, Q
											else
												x = H[A[Z]]
											end
										else
											if r == 18 then
												H[F[Z]] = H[A[Z]](H[M[Z]])
											else
												H[F[Z]](H[M[Z]], N(H[A[Z]], 1, H[A[Z]].n))
											end
										end
									end
								end
							else
								if r >= 7 then
									if r < 11 then
										if r < 9 then
											if r ~= 8 then
												a, j, o = A[Z], { ... }, M[Z]
												J(j, 1, a - 1, o, H)
												H[o + a - 1] = y(h(a, ...))
											else
												Z = if H[M[Z]] ~= _[Z] then A[Z] else Z
											end
										else
											if r ~= 10 then
												H[A[Z]] = #H[F[Z]]
											else
												H[F[Z]] = z[M[Z]][P[Z]]
											end
										end
									else
										if r < 13 then
											if r == 12 then
												a, j, o, v =
													F[Z], A[Z], R(x, u(S(x, 14), 262143), (u(S(x, 28), 15))), M[Z]
												U = j < 16384 and 7 or (j < 2097152 and 14 or 21)
												t, X = u(j, O(1, U) - 1), S(j, U)
												M[Z] = R(v, 45, (u(S(o, 14), 127)))
												A[Z] = R(t, 99, (u(S(o, 7), 127)))
												E[Z] = R(X, 28, (u(S(o, 21), 127)))
												F[Z] = R(a, 86, (u(o, 127)))
												Z = Z - 1
											else
												a, j = { ... }, A[Z]
												J(a, 1, F[Z], j, H)
											end
										else
											if r ~= 14 then
												H[F[Z]] = A[Z]
											else
												if m then
													for T in I, m, nil do
														local B = m[T]
														if B then
															B[4] = B
															B[5] = H[T]
															B[6] = 5
															m[T] = nil
														end
													end
												end
												if e then
													for T, B in I, e, nil do
														local t = B[5]
														if e then
															B = e[T]
															if B then
																local Q = d(t)
																J(H, T, T + t - 1, 1, Q)
																B[4] = Q
																B[6] = 1
																e[T] = nil
															end
														end
													end
												end
												return
											end
										end
									end
								else
									if r >= 3 then
										if r >= 5 then
											if r ~= 6 then
												Z = if H[F[Z]] then A[Z] else M[Z]
											else
												a = M[Z]
												H[a], H[a + 1] = _[Z], P[Z]
											end
										else
											if r == 4 then
												H[M[Z]] = H[A[Z]] .. _[Z]
											else
												a = z[A[Z]]
												a[4][a[6]] = H[M[Z]]
											end
										end
									else
										if r >= 1 then
											if r == 2 then
												H[M[Z]][P[Z]] = _[Z]
											else
												H[A[Z]] = z[F[Z]]
											end
										else
											H[A[Z]] = y(H[F[Z]](H[M[Z]]))
										end
									end
								end
							end
						end
						Z = Z + 1
					end
				end
			end
		end
	end,
	w = function(T, F, M, _, B, t, Q, r)
		if B <= 75 then
			local D = T[64](Q, 2 + t)
			return D < 128 and 87 or 150, _, t, F, r, D
		elseif B <= 76 then
			local B, r = T[72](Q, t), t + 4
			local D, P, s, A = T[72](Q, r), r + 4, F - F % 1, 1 + 0
			return 109, { nil, s - A, _, A, B + 0 }, B, D, P, M
		else
			local B = T[64](Q, t + 1)
			return 128 > B and 104 or 143, _, t, F, B, M
		end
	end,
	[1284] = function(T, F, F, F, F)
		return function(F, F)
			local M = F[1]
			local _ = F[2]
			local B = F[3]
			return function()
				local F, t, Q, r, D, P, s, A, E, v, j, m, q, n, H = 6
				while true do
					local a, L
					if F <= 5 then
						if F <= 2 then
							if F <= 0 then
								local b = T[53](P, 255)
								local U = T[53](r + v[b], 255)
								v[b], v[U] = v[U], v[b]
								local e
								P, F, r, e = T[28](v[T[53](v[b] + v[U], 255)], 8), 4, U, T[53](b + 1, 255)
								n = e
							elseif F <= 1 then
								local b, U = E - 1, 1 + 0
								local e = { U, m - U, t, b + 0, nil }
								F, t = 10, e
							else
								local b = t[3]
								F, t = 8, b
							end
						elseif F <= 3 then
							local b = t[4]
							F, t = 1, b
						elseif F <= 4 then
							local b = T[53](r + v[n], 255)
							v[n], v[b] = v[b], v[n]
							local U
							r, F, U = T[28](v[T[53](v[n] + v[b], 255)], 16), 7, T[53](n + 1, 255)
							n, H = U, b + v[U]
						else
							local b, U = 0, T[53](D + 1, 255)
							local e = T[53](P + v[U], 255)
							v[U], v[e] = v[e], v[U]
							F, Q, r, D, P = 0, b, e, T[28](v[T[53](v[U] + v[e], 255)], 0), U + 1
						end
					elseif F <= 8 then
						if F <= 6 then
							local b, U = M[4][M[6]], _[4][_[6]]
							local M, _, e, G = T[84](b) - U
							_, a, L, e, G = B[4][B[6]], 0, 0, T[67](M), M - M % 4
							local B, o = G - 1, 4 + 0
							local C, X = 0 - o
							X, F = { C, B + 0, nil, t, o }, 11
							t, D, P, s, A, E, v, j, m = X, 0, 0, b, U, M, _, e, G
						elseif F <= 7 then
							local M = T[53](H, 255)
							v[n], v[M] = v[M], v[n]
							local _ = T[16](Q, D, P, r, (T[28](v[T[53](v[n] + v[M], 255)], 24)))
							T[42](j, q, (T[8](T[72](s, A + q), _)))
							F, Q, r, D, P = 11, n, M, n, M
						else
							return j
						end
					elseif F <= 9 then
						a = T[53](D + 1, 255)
						L = T[53](P + v[a], 255)
						v[a], v[L] = v[L], v[a]
						local M = v[T[53](v[a] + v[L], 255)]
						T[22](j, Q, (T[8](T[64](s, A + Q), M)))
						F, D, P = 10, a, L
					elseif F <= 10 then
						local T, M, _ = t[2], t[1], t[4]
						local B, r = T + M, M <= 0
						T, M = B >= _, B <= _
						_ = r and T or not r and M
						t[2] = B
						if _ then
							F, Q = 9, B
						else
							F = 2
						end
					else
						local T, M, _ = t[1], t[5], t[2]
						local B, Q = T + M, M <= 0
						T, M = B >= _, B <= _
						_ = Q and T or not Q and M
						t[1] = B
						if _ then
							F, q = 5, B
						else
							F = 3
						end
					end
				end
			end
		end
	end,
	VD = function(T, F, M, _, B, t, Q, r, D, P, s)
		if P <= 159 then
			local A, E, v = r[2], t(B), M + Q
			local t = T[64](D, v)
			return t < 128 and 72 or 167, A, E, Q, v, t
		elseif P <= 160 then
			local t = T[64](B, D)
			return t < 128 and 120 or 132, r, M, t, F, s
		else
			local T, B = Q - 1, 1 + 0
			return 158, { r, _ - B, B, T + 0, nil }, M, Q, F, s
		end
	end,
	p = function(T, T, F, M, _, B, t)
		if F <= 122 then
			local F, Q, r = T[4], T[2], T[3]
			local D, P = F + Q, Q <= 0
			F, Q = D >= r, D <= r
			r = P and F or not P and Q
			T[4] = D
			if r then
				return 20, B, t, D
			else
				return 117, B, t, _
			end
		else
			local T = t - 128
			local F = 128 * M + T
			return 158, 2 + B, F, _
		end
	end,
	I = function(T, F, M, _, B, t, Q, r)
		if r <= 20 then
			local r = T[64](M, F)
			return 128 > r and 46 or 1, Q, _, r
		else
			local r, D, P, s = T[64](M, 3 + F), 2097152 * (Q - 128), 128 * (_ - 128), t - 128
			return 19, 16384 * (r % 128) + (r - r % 128) * 2097152 + (s + (P + D)), 4 + F, B
		end
	end,
	[14278] = function(T, T, T)
		return function()
			return function(T)
				local F, M, _ = next, workspace.Map["Simulation Hub"].Pads:GetChildren()
				for B, B in F, M, _ do
					if T and B:GetAttribute("Initiator") == game.Players.LocalPlayer.UserId then
						return B
					elseif B:GetAttribute("NumPlayersOnPad") == 0 then
						return B
					end
				end
			end
		end
	end,
	[78] = string.gsub,
	XJ = function(T, F, M, _, B, t, Q, r, D, P, s)
		if P <= 96 then
			if P <= 95 then
				local A = 1 + 0
				return 35, { _, A, nil, 1 - A, F + 0 }, 0, B, t
			else
				local F = t - 128
				local A = 16384 * (r - 128) + (F + 128 * Q)
				return 114, _, M, 3 + B, A
			end
		elseif P <= 97 then
			local F, Q, r, r, P = D + 1, (M + 138) % 256, 0, T[42], T.pD
			local D = T[72](B, 0 + F)
			r(P, 0, (T[8](T.YD[Q], D, 2324335242)))
			D = T.iD[Q]
			return 198, _, T[9](T.pD, s), B, t
		else
			return 30, _[3], M, B, t
		end
	end,
	[1] = buffer.writef32,
	MD = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if D <= 189 then
			local E = T[64](Q, 3 + M)
			local v, j, m, q = 2097152 * (B - 128), (A - 128) * 128, F - 128, 16384 * (E % 128)
			local F = v + 2097152 * (E - E % 128) + (j + q + m)
			return 139, 4 + M, F, Q, r, t
		elseif D <= 190 then
			T[42](P, s, (T[8](_, T[72](Q, M + s), T.YD[r])))
			return 106, M, B, Q, T.iD[r], t
		else
			local F = T[64](Q, 2 + A)
			if F >= 128 then
				return 101, M, B, Q, r, F
			else
				return 32, M, B, F, r, t
			end
		end
	end,
	[5276] = function(T, T, T, T, T)
		return function(T, T, T, F)
			local F = T[1]
			return function(T)
				local M = F and F.Character
				if not M then
					return
				end
				for F, F in ipairs(M:GetDescendants()) do
					if F:IsA("BasePart") then
						F.CanCollide = not T
					end
				end
			end
		end
	end,
	[2979] = Vector3.new,
	RD = function(T, F, M, _, B, t, Q, r)
		if t <= 179 then
			return 35, M[3], Q, _
		elseif t <= 180 then
			local t = Q - 128
			return 116, M, F * 128 + t, _ + 2
		else
			_[F] = T[8](F * B, r)
			return 184, M, Q, _
		end
	end,
	QJ = function(T, F, M, _, B, t, Q)
		if M <= 26 then
			local r, D, P, s = _ + 1, (22 + t) % 256, 370546198, 0
			local A, E, v = T[42], T.pD, T[72](B, r + s)
			A(E, s, (T[8](T.YD[D], v, P)))
			return 41, r, P, T.iD[D], 4
		elseif M <= 27 then
			return F < 244 and 123 or 154, Q, _, t, F
		else
			return 139, 1 + Q, _, t, F
		end
	end,
	[43] = coroutine.close,
	wJ = function(T, F, M, _, B, t, Q)
		if Q <= 59 then
			local r, D = T[109](F), 1 + 0
			return 61, { t, D, nil, 1 - D, F + 0 }, F, r, M
		elseif Q <= 60 then
			local Q, r = t[1], T[64](B, M)
			return 128 <= r and 48 or 144, Q, r, _, M
		else
			local T, B, Q = t[4], t[2], t[5]
			local r, D = T + B, B <= 0
			T, B = r >= Q, r <= Q
			Q = D and T or not D and B
			t[4] = r
			if Q then
				return 70, t, F, _, r
			else
				return 188, t, F, _, M
			end
		end
	end,
	[12789] = function(T, T, T)
		return function(T, F, F)
			return function()
				local F = GetEspFruit()
				if not F then
					return
				end
				local M = GetFruitName(F)
				local _ = F:FindFirstChild("Handle")
				if not _ then
					return
				end
				local B = Instance.new("IntValue")
				B.Name = "Ignored"
				B.Parent = _
				local t = ({
					["Leopard Fruit"] = Color3.fromRGB(255, 170, 0),
					["Dragon (East) Fruit"] = Color3.fromRGB(255, 0, 0),
					["Dragon (West) Fruit"] = Color3.fromRGB(255, 80, 80),
					["Kitsune Fruit"] = Color3.fromRGB(200, 100, 255),
					["Spirit Fruit"] = Color3.fromRGB(120, 200, 255),
					["Venom Fruit"] = Color3.fromRGB(180, 60, 200),
					["Dough Fruit"] = Color3.fromRGB(255, 220, 180),
					["Light Fruit"] = Color3.fromRGB(255, 255, 150),
				})[M] or Color3.fromRGB(255, 255, 255)
				if
					not (
						pcall(CreateEspLabel, _, t, function(t)
							local Q = " [" .. math.round(T[1]:DistanceFromCharacter(t)) .. "m]"
							return M .. Q
						end, function()
							return F.Parent and _.Parent and Settings["ESP Fruit"]
						end, function()
							if B.Parent then
								B:Destroy()
							end
						end, true)
					)
				then
					B:Destroy()
				end
			end
		end
	end,
	[7151] = function(T, T, T)
		return function(T)
			return function()
				for T, T in pairs(game:GetService("Players"):GetChildren()) do
					if T.Name == Settings["Select Player PVP"] then
						return T
					end
				end
			end
		end
	end,
	YD = {},
	dJ = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if M <= 63 then
			if M <= 62 then
				local E = D - 128 + r * 128
				return 33, Q, F, t + 2, B, E
			else
				return 208, Q + 1, F, t, B, D
			end
		elseif M <= 64 then
			local M = (B * F + s) % 256
			T[22](P, _, (T[8](A, M, (T[64](t, Q + _)))))
			return 210, Q, M, t, B, D
		else
			local M = T[64](P, 2 + t)
			return 128 <= M and 113 or 8, Q, F, t, M, D
		end
	end,
	F = function(T, F, M, _, B, t, Q, r)
		if B <= 22 then
			local D = T[64](t, Q + 1)
			return 128 <= D and 132 or 62, D, r
		elseif B <= 23 then
			return 112, F, (T[64](t, 2 + M))
		else
			return 128 <= _ and 0 or 129, F, r
		end
	end,
	[116] = typeof,
	[13609] = function(T, F, F)
		return function(F, F, M)
			local M = F[1]
			return function()
				local F, _, B = {}, pairs, T[83](game:GetService("Players"):GetChildren())
				for t, t in _(T:cD(B)) do
					if t.Name ~= M.Name then
						F[t.Name] = false
					end
				end
				return F
			end
		end
	end,
	hJ = function(T, F, M, _, B, t, Q, r, D)
		if t <= 82 then
			return F > 171 and 173 or 148, B, Q, F
		elseif t <= 83 then
			local t = T[64](M, B + 3)
			local T, M, P, s, A = (Q - 128) * 2097152, (_ - 128) * 128, D - 128, t % 128 * 16384, t % 128
			local _ = 2097152 * (t - A)
			A = P + s + (_ + (M + T))
			return 182, B + 4, A, F
		else
			local T, M, _ = r[5], r[1], r[4]
			local t, D = T + M, M <= 0
			T, M = t >= _, t <= _
			_ = D and T or not D and M
			r[5] = t
			if _ then
				return 109, B, Q, t
			else
				return 98, B, Q, F
			end
		end
	end,
	[8] = bit32.bxor,
	j = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v)
		if _ <= 148 then
			if _ <= 147 then
				local j, m, q = t - 128, (s - 128) * 16384, r * 128
				local r = m + j + q
				return 119, v, A + 3, B, r, D
			else
				P[B] = F
				return 109, v, A, B, t, D
			end
		elseif _ <= 149 then
			local F = T[64](Q, A + 1)
			return F < 128 and 83 or 23, v, A, F, t, D
		elseif _ <= 150 then
			local F = T[64](Q, A + 3)
			local _, r, P, s, j = 2097152 * (D - 128), (M - 128) * 128, E - 128, F % 128 * 16384, F % 128
			local M = (F - j) * 2097152
			F = r + (s + (P + _ + M))
			return 45, v, A + 4, B, t, F
		else
			return 24, T[64](Q, A), A, B, t, D
		end
	end,
	CJ = function(T, F, M, _, B, t, Q)
		if _ <= 72 then
			local r = M + 1
			return 95, t, B
		elseif _ <= 73 then
			return 198, t[1], B
		else
			local M = T[64](F, 2 + Q)
			return 128 <= M and 127 or 24, t, M
		end
	end,
	[15248] = function(T, T, T, T, T)
		return function(T, T, T, T, F, F)
			local F = T[1]
			return function(T)
				if F(T, "Restore") then
					print(
						"khoi phuc va cham :",
						T:GetFullName(),
						"Auto Sea Event:",
						tostring(Settings["Auto Sea Event"]),
						"TweenBoat:",
						getgenv().TweenBoat and tostring(getgenv().TweenBoat.PlaybackState) or "nil"
					)
				end
				for F, F in ipairs(T:GetDescendants()) do
					if F:IsA("BasePart") then
						if not F.CanCollide then
							F.CanCollide = true
						end
					elseif F:IsA("Part") then
						if not F.CanCollide then
							F.CanCollide = true
						end
					elseif F:IsA("MeshPart") then
						if not F.CanCollide then
							F.CanCollide = true
						end
					end
				end
			end
		end
	end,
	[106] = function(T, T, T, T)
		return function(T, T, F)
			local F = T[1]
			return function()
				if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0 then
					if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1 then
						if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Zou") == 0 then
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
						end
					end
				end
				if game.PlaceId == getgenv().CheckPlaceId2 and F.Data.Level.Value >= 1500 then
					if
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer("BartiloQuestProgress", "Bartilo") == 3
					then
						if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") ~= 0 then
							if #getbackpack() >= 1 then
								toTarget(CFrame.new(-339.79840087891, 331.86065673828, 643.83178710938))
								if
									(
										Vector3.new(-339.79840087891, 331.86065673828, 643.83178710938)
										- F.Character.HumanoidRootPart.Position
									).Magnitude <= 5
								then
									if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") ~= 1 then
										local T, M, _ = next, getbackpack()
										for B, B in T, M, _ do
											F.Character.Humanoid:EquipTool(
												game.Players.LocalPlayer.Backpack:FindFirstChild(B)
											)
										end
										game:GetService("ReplicatedStorage").Remotes.CommF_
											:InvokeServer("TalkTrevor", "1")
										game:GetService("ReplicatedStorage").Remotes.CommF_
											:InvokeServer("TalkTrevor", "2")
										game:GetService("ReplicatedStorage").Remotes.CommF_
											:InvokeServer("TalkTrevor", "3")
									end
								end
							elseif not (CheckFruitplr()) then
								if TakeFruitInventory() then
									game:GetService("ReplicatedStorage").Remotes.CommF_
										:InvokeServer("LoadFruit", TakeFruitInventory())
								end
							end
						elseif
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0
							and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1
							and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Zou") == 0
						then
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
						elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") then
							if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 0 then
								if
									(
										F.Character.HumanoidRootPart.Position
										- game:GetService("Workspace").Map.IndraIsland.Part.Position
									).Magnitude > 1000
								then
									toTarget(cframethangdaubuoiredhead)
									if
										(cframethangdaubuoiredhead.p - F.Character.HumanoidRootPart.Position).Magnitude
										<= 5
									then
										game:GetService("ReplicatedStorage").Remotes.CommF_
											:InvokeServer("ZQuestProgress", "Begin")
									end
								else
									local T, M, _ = next, workspace.Enemies:GetChildren()
									for B, B in T, M, _ do
										if
											B.Name == "rip_indra"
											and B:FindFirstChild("HumanoidRootPart")
											and B:FindFirstChild("Humanoid")
											and B.Humanoid.Health > 0
										then
											if
												(B.HumanoidRootPart.Position - F.Character.HumanoidRootPart.Position).Magnitude
												> 300
											then
												toTarget(B.HumanoidRootPart.CFrame)
											else
												repeat
													task.wait()
													sizepart(B)
													if Settings["Select Weapon"] == "Blox Fruit" then
														toTarget(
															CFrame.new(B.HumanoidRootPart.Position)
																* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
														)
													else
														toTarget(
															CFrame.new(B.HumanoidRootPart.Position)
																* CFrame.new(7, 20, 0)
														)
													end
													ClickM1(B)
													UsedualFlock()
												until not workspace.Enemies:FindFirstChild("rip_indra")
											end
										end
									end
								end
							end
						elseif CheckNameBoss("Don Swan") then
							local T = CheckNameBoss("Don Swan")
							repeat
								task.wait()
								sizepart(T)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(T.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								UsedualFlock()
								ClickM1(T)
							until (if T then not T.Parent else not T) or T.Humanoid.Health == 0
						end
					else
						AutoQuestBarito()
					end
				end
			end
		end
	end,
	[54] = error,
	[14] = coroutine.resume,
	tD = function(T, F, M, _, B, t, Q, r)
		if t <= 165 then
			return 194, r + 1, B, M, Q
		elseif t <= 166 then
			local t = T[64](B, F + 2)
			return 128 > t and 43 or 87, r, B, M, t
		else
			local F = T[64](B, _ + 1)
			if F < 128 then
				return 149, r, F, M, Q
			else
				return 191, r, B, F, Q
			end
		end
	end,
	[36] = Rect.new,
	[5] = function(T, T, T, T)
		return function(T, F)
			local F = T[1]
			return function()
				local T, M, _ = pairs, F.Backpack
				for B, B in T(M:GetChildren()) do
					_ = if string.find(B.Name, "Chest") then B else _
				end
				M, T = pairs, F.Character
				for F, F in M(T:GetChildren()) do
					_ = if string.find(F.Name, "Chest") then F else _
				end
				return _
			end
		end
	end,
	t = {},
	[58] = buffer.readf64,
	XD = function(T, F, M, _)
		local B, t, Q = 0, _, M
		while true do
			if B <= 0 then
				M = t[-2][Q]
				_ = T:yD(F[2][M], F[1], M, t[-1])
				t[Q] = _
				B, t = 1, _
			else
				return 1, t
			end
		end
		return 0
	end,
	[81] = type,
	L = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v, j, m, q, n, H, a)
		if D <= 161 then
			local D = {}
			Q[-2] = s
			a[-2] = n
			r[-2] = A
			F[-2] = m
			Q[-1] = D
			a[-1] = D
			r[-1] = D
			F[-1] = D
			T[124](Q, E)
			T[124](a, E)
			T[124](r, E)
			T[124](F, E)
			return 28, T[H](T, n, s, a, q, t, Q, v, r, F, P, m, A, _), M, n
		else
			local F = T[64](B, 3 + E)
			local T, M, _, B = 2097152 * (n - 128), (j - 128) * 128, H - 128, F % 128 * 16384
			local t = (F - F % 128) * 2097152 + M + B + (_ + T)
			return 91, q, 4 + E, t
		end
	end,
	pD = buffer.create(16),
	[82] = string.byte,
	d = function(T, F, M, _, B, t, Q)
		if t <= 78 then
			local r, D = T[72](B, Q), 4 + Q
			local P = r / 2
			if r % 2 ~= 0 then
				return 76, D, P, F, _
			else
				return 82, D, M, P, _
			end
		elseif t <= 79 then
			return 45, 1 + Q, M, F, _
		else
			local _ = T[64](B, Q)
			return 128 <= _ and 71 or 54, Q, M, F, _
		end
	end,
	AD = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v)
		if M <= 142 then
			if M <= 141 then
				local j, m = 0, r[5]
				local q, n = T[64](m, Q), 1 + Q
				if q > 124 then
					return 82, r, Q, A, j, m, q
				else
					return 51, j, Q, A, v, m, q
				end
			else
				s(P, D, (t(F, Q, E)))
				local t = 1
				T[22](T.pD, t, (T[8]((B + F * A) % 256, T[64](_, t + r), Q)))
				return 198, r, Q, T[102](T.pD, v), v, _, B
			end
		elseif M <= 143 then
			return 14 ~= B and 119 or 66, r, Q, A, v, _, B
		else
			return 59, r, 1, A, v, _, B
		end
	end,
	[33] = function(T, T, T, T, T)
		return function(T)
			return function(T)
				local F = Realm.safeGetCurrentSeaAsync()
				local M, _ =
					if F == "Sea1"
						then { 2753915549, 85211729168715 }
						else if F == "Sea2"
							then { 4442272183, 79091703265657 }
							else if F == "Sea3" then { 7449423635, 100117331123089 } else {},
					{ done = false }
				for F, F in ipairs(M) do
					task.spawn(function()
						if not _.done then
							tryTeleport(F, T, _)
						end
					end)
				end
			end
		end
	end,
	[10] = string.unpack,
	[107] = coroutine.running,
	gD = function(T, F, M, _, B, t, Q, r, D, ...)
		if _ <= 10 then
			if _ <= 9 then
				local P = T[64](Q, 1 + t)
				return P < 128 and 2 or 36, r, Q, D, t, B, P
			else
				local P = r[5]
				T.J = ...
				local s, A, E = T.J, T[31], {}
				local v, j = T[64](s, A), A + 1
				E[4] = 0 ~= v
				v = T[64](s, j)
				return v >= 128 and 24 or 26, P, s, E, j, v, M
			end
		elseif _ <= 11 then
			local _ = T[64](Q, 2 + t)
			if 128 <= _ then
				return 0, r, Q, D, t, B, _
			else
				return 27, r, _, D, t, B, M
			end
		else
			local T = B - 128
			local _ = 128 * F + T
			return 33, r, Q, D, 2 + t, _, M
		end
	end,
	tJ = function(T, F, M, _, B, t, Q, r, D, P, s)
		if t <= 25 then
			if t <= 24 then
				local A = T[64](s, r + 1)
				return A < 128 and 27 or 8, B, P, r, D, A, s, F, _
			else
				local A, E, v, j = (P + r) % 256, T[67](M), 16843009 * r, M - M % 4
				local T, M = j - 1, 4 + 0
				local m = 0 - M
				return 22, { T + 0, nil, M, B, m }, A, r, 121, 103, E, v, j
			end
		elseif t <= 26 then
			local T = D - 128
			local M = (Q - 128) * 16384 + 128 * F + T
			return 7, B, P, 3 + r, M, Q, s, F, _
		else
			local T = D - 128 + Q * 128
			return 7, B, P, 2 + r, T, Q, s, F, _
		end
	end,
	[16188] = function(T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			return function()
				local T = CheckItemInventory("Valkyrie Helm")
				if if T then not CheckItemInventory("Mirror Fractal") else not T then
					F[4][F[6]].CreateNoti({
						Title = "Banana Cat Hub",
						Desc = "Not Valkyrie Helm or not Mirror Fractal",
						ShowTime = 5,
					})
					wait(5)
					return
				end
				if
					game:GetService("ReplicatedStorage")
						:WaitForChild("Remotes")
						:WaitForChild("CommF_")
						:InvokeServer("CheckTempleDoor")
				then
					T = GetTempleOfTime()
					if not T then
						toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
						return
					end
					if T.Lever.Lever.CFrame.Z > _.Z + B or T.Lever.Lever.CFrame.Z < _.Z - B then
						if (M.Character.HumanoidRootPart.Position - T.Lever.Part.Position).Magnitude > 10 then
							toTarget(T.Lever.Part.CFrame)
						else
							fireproximityprompt(T.Lever.Prompt.ProximityPrompt, 1)
						end
					else
						F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Done Pull Lever", ShowTime = 5 })
						wait(5)
					end
				else
					local T = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")
					if T == 1 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Begin")
						return
					elseif T == 2 then
						toTarget(CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375))
						if
							(
								CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375).Position
								- M.Character.HumanoidRootPart.Position
							).Magnitude < 8
						then
							game:GetService("ReplicatedStorage").Remotes.CommF_
								:InvokeServer("RaceV4Progress", "Teleport")
						end
						return
					elseif T == 3 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Continue")
						return
					end
					if
						game:GetService("Workspace").Map:FindFirstChild("MysticIsland")
						and CheckClockTime() == "Night"
					then
						CollectBlueGear()
					elseif
						game:GetService("Workspace").Map:FindFirstChild("MysticIsland")
						and CheckClockTime() ~= "Night"
					then
						if not (getHighestPoint()) then
							T = DetectNpc("Advanced Fruit Dealer")
							if T then
								toTarget(T.HumanoidRootPart.CFrame)
								return
							end
						end
						if getHighestPoint() then
							if
								(
									getHighestPoint().CFrame * CFrame.new(0, 211.88, 0).Position
									- M.Character.HumanoidRootPart.Position
								).Magnitude > 10
							then
								toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
							end
						end
					elseif not (game:GetService("Workspace").Map:FindFirstChild("MysticIsland")) then
						if Settings["Hop Server [Trial Or Pull Lever]"] then
							SpecialHop("Mirage")
						end
					end
				end
			end
		end
	end,
	[15992] = function(T, T, T)
		return function(T)
			local F = T[1]
			local M = T[2]
			return function()
				local T = 1
				while true do
					if T <= 0 then
						return
					else
						F[4][F[6]](M[4][M[6]])
						T = 0
					end
				end
			end
		end
	end,
	[109] = table.create,
	FD = function(T, F, M, _, B, t, Q, r, D)
		if B <= 199 then
			return F == 195 and 93 or 160, Q, F, M
		elseif B <= 200 then
			local B = T[64](D, r)
			return 128 > B and 56 or 16, Q, F, B
		else
			local T, B = F - 128, 16384 * (_ - 128)
			local F = T + (t * 128 + B)
			return 208, 3 + Q, F, M
		end
	end,
	[5592] = function(T, T, T, T, T)
		return function(T, T, T, T, F, F, F)
			local F = T[1]
			local M = T[2]
			return function()
				if CommF:InvokeServer("GuitarPuzzleProgress", "Check") then
					if require(game.ReplicatedStorage.DialogueController).Active then
						game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
						game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
					end
					if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Swamp then
						if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Gravestones then
							if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Ghost then
								if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Trophies then
									if not CommF:InvokeServer("GuitarPuzzleProgress", "Check").Pipes then
										for T, _ in pairs(Pipes) do
											local B =
												game.workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model[T]
											if B.BrickColor.Name ~= _ then
												repeat
													task.wait()
													fireclickdetector(B.ClickDetector)
												until B.BrickColor.Name == _
											end
										end
									end
								else
									if
										F:DistanceFromCharacter(
											Vector3.new(-9530.0126953125, 6.104853630065918, 6054.83349609375)
										) > 50
									then
										toTarget(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375))
									end
									local T = game.workspace.Map["Haunted Castle"].Tablet
									for _, B in pairs(BlankTablets) do
										_ = T[B]
										if _.Line.Position.X ~= -9707.86328125 then
											repeat
												task.wait()
												fireclickdetector(_.ClickDetector)
											until _.Line.Position.X == -9707.86328125
										end
									end
									for _, B in pairs(Trophy) do
										local t = tostring(
											game.workspace.Map["Haunted Castle"].Trophies.Quest[B].Handle.CFrame
										):split(", ")[4]
										B = if t == "1" then "90" else if t == "-1" then "90" else "180"
										if not (string.find(tostring(T[_].Line.Rotation.Z), B)) then
											while true do
												task.wait()
												fireclickdetector(T[_].ClickDetector)
												local t, Q, r = string.find, tostring, T[_]
												if t(Q(r.Line.Rotation.Z), B) then
													break
												end
											end
											print(_, B)
										end
									end
								end
							else
								if
									F:DistanceFromCharacter(
										Vector3.new(-9755.6591796875, 271.0661315917969, 6290.61474609375)
									) > 50
								then
									toTarget(CFrame.new(-9755.6591796875, 271.0661315917969, 6290.61474609375))
								end
								CommF:InvokeServer("GuitarPuzzleProgress", "Ghost")
								task.wait(3)
							end
						elseif
							F:DistanceFromCharacter(Vector3.new(-8761.4765625, 142.10487365722656, 6086.07861328125))
							> 50
						then
							toTarget(CFrame.new(-8761.4765625, 142.10487365722656, 6086.07861328125))
						else
							local T = {
								game.workspace.Map["Haunted Castle"].Placard1.Right.ClickDetector,
								game.workspace.Map["Haunted Castle"].Placard2.Right.ClickDetector,
								game.workspace.Map["Haunted Castle"].Placard3.Left.ClickDetector,
								game.workspace.Map["Haunted Castle"].Placard4.Right.ClickDetector,
								game.workspace.Map["Haunted Castle"].Placard5.Left.ClickDetector,
								game.workspace.Map["Haunted Castle"].Placard6.Left.ClickDetector,
								game.workspace.Map["Haunted Castle"].Placard7.Left.ClickDetector,
							}
							for _, _ in pairs(T) do
								fireclickdetector(_)
							end
						end
					else
						if
							(
								CFrame.new(-10171.7607421875, 138.62667846679688, 6008.0654296875).Position
								- F.Character.HumanoidRootPart.Position
							).Magnitude > 100
						then
							toTarget(CFrame.new(-10171.7607421875, 158.62667846679688, 6008.0654296875))
						elseif CountZombie() == 6 then
							repeat
								task.wait()
								local T = DetectHighHealthMob("Living Zombie")
								repeat
									task.wait()
									T = DetectHighHealthMob("Living Zombie")
									sizepart(T)
									UsedualFlock()
									ClickM1(T)
									if Settings["Select Weapon"] == "Blox Fruit" then
										toTarget(
											CFrame.new(T.HumanoidRootPart.Position)
												* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
										)
									else
										toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									end
								until not IsMobAlive(T)
							until CountZombie() == 0
						end
						return
					end
				else
					local T = game.Lighting.Sky.MoonTextureId == "http://www.roblox.com/asset/?id=9709149431"
						and (game.Lighting.ClockTime > 16 or game.Lighting.ClockTime < 5)
					if T then
						if
							F:DistanceFromCharacter(Vector3.new(-8654.314453125, 140.9499053955078, 6167.5283203125))
							> 50
						then
							toTarget(CFrame.new(-8654.314453125, 140.9499053955078, 6167.5283203125))
						end
						CommF:InvokeServer("gravestoneEvent", 2)
						CommF:InvokeServer("gravestoneEvent", 2, true)
						task.wait(1)
					else
						M[4][M[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Hop Full Moon", ShowTime = 5 })
						SpecialHop("FullMoon")
					end
				end
			end
		end
	end,
	lJ = function(T, F)
		local M, _, B, t = 0, F[1]
		while true do
			if M <= 1 then
				if M <= 0 then
					M, _, B = F[1][4] and 3 or 4, F[1], F[2]
				else
					F[2] = F[1][6]
					local Q = {
						__index = function(r, D)
							local P, s = T:XD(F, D, r)
							if P == 1 then
								return s
							end
						end,
					}
					F[1][7] = Q
					M, _, B, t = 2, F[1], F[2], Q
				end
			elseif M <= 2 then
				return 1, t
			elseif M <= 3 then
				return 1, (T[17](F[1]))
			else
				local T = F[1][7]
				if T then
					M, _, B, t = 2, F[1], F[2], T
				else
					M, _, B = 1, F[1], F[2]
				end
			end
		end
		F[2] = B
		F[1] = _
		return 0
	end,
	[5334] = function(T, T, T, T)
		return function(T, T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				local T = 1
				while true do
					if T <= 0 then
						return
					else
						F[4][F[6]] = true
						M[4][M[6]] = M[4][M[6]] - M[4][M[6]] % 2 + 1
						_[4][_[6]] = (290779 * _[4][_[6]] + 193877821) % 268435456
						_[4][_[6]], T = (465651 * _[4][_[6]] + 176547451) % 268435456, 0
					end
				end
			end
		end
	end,
	[5169] = function(T, T, T, T, T)
		return function(T)
			return function()
				if #workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() > 0 then
					for T, T in workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() do
						if T.Name == "DragonEgg" then
							if T:FindFirstChild("Molten") then
								if T.Molten:FindFirstChild("ProximityPrompt") then
									return T
								end
							end
						end
					end
				end
			end
		end
	end,
	[111] = function(T, T, T, T, T)
		return function(T)
			return function(T, F)
				for M, M in pairs(T:GetChildren()) do
					if string.match(M.Name, F) then
						return M
					end
				end
				return nil
			end
		end
	end,
	YJ = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if _ <= 85 then
			local E = r - 128 + 128 * t
			return 139, D, 2 + F, E, t
		elseif _ <= 86 then
			local _, E = D[1], P(Q)
			M[t] = E
			return 198, _, F, r, E
		else
			local M = T[64](s, 3 + F)
			local T, _, Q, P, s = 2097152 * (r - 128), (B - 128) * 128, A - 128, 16384 * (M % 128), M % 128
			local B = 2097152 * (M - s)
			s = _ + (T + (P + Q) + B)
			return 209, D, 4 + F, s, t
		end
	end,
	UJ = function(T, F, M, _, B, t, Q, r, D)
		if t <= 77 then
			local t = T[64](F, 1 + Q)
			return 128 > t and 197 or 92, r, M, t
		else
			local F = T[64](Q, 3 + r)
			local T, t, Q, P, s = 2097152 * (M - 128), (B - 128) * 128, _ - 128, 16384 * (F % 128), F % 128
			local M = (F - s) * 2097152
			s = t + (P + T + M + Q)
			return 177, 4 + r, s, D
		end
	end,
	[11] = function(T, T, T, T, T)
		return function(T, T, T)
			return function(T, F)
				local M, _, B, t, Q, r, D =
					require(game:GetService("ReplicatedStorage").Modules.CombatUtil),
					getgenv().getBladeHits,
					T.Character,
					{ T.Character.HumanoidRootPart },
					1 / 0
				for P, s in _(B, t, F, true) do
					P = M:GetRigOfHitPart(s)
					if P then
						if M:IsVulnerable(P) then
							local F = (T.Character.HumanoidRootPart.Position - s.Position).Magnitude
							if F < Q then
								Q, r, D = F, P, s
							else
							end
						else
						end
					else
					end
				end
				if r then
					if D then
						return { r, D }
					end
				end
				return nil
			end
		end
	end,
	KJ = function(T, F, M, _, B, t, Q, r, D, P)
		if P <= 23 then
			if P <= 22 then
				local s, A = D - 128, 16384 * (F - 128)
				local E = 128 * r + A + s
				return 182, 3 + B, E
			else
				local r = 1 + D
				local s = T[64](M, r)
				return s >= 128 and 39 or 21, r, s
			end
		elseif P <= 24 then
			local M, r = D - 128, (Q - 128) * 16384
			local Q = _ * 128 + (r + M)
			return 17, 3 + B, Q
		else
			local M = T[64](t, 3)
			local T, _, t, Q, r = 2097152 * (B - 128), (D - 128) * 128, F - 128, 16384 * (M % 128), M - M % 128
			local F, M = 2097152 * r + t, _ + (Q + T)
			return 59, F + M, 4
		end
	end,
	[73] = buffer.readstring,
	[12906] = function(T, F, F, F, F)
		return function(F, M)
			local M = F[1]
			local _ = F[2]
			return function(F, B, t)
				local Q, r = 23
				local D, P, s, A, E, v, j, m, q, n, H, a = F, B, t
				while true do
					F = nil
					if Q <= 14 then
						if Q <= 6 then
							if Q <= 2 then
								if Q <= 0 then
									B, t = v - 1, 1 + 0
									local L = H - t
									local b = { r, B + 0, nil, t, L }
									Q, r = 26, b
								elseif Q <= 1 then
									local B = T[64](q, s + 2)
									Q, n = 19, B
								else
									Q, v, E = 20, v - 128 + (j - 128) * 16384 + m * 128, E + 3
								end
							elseif Q <= 4 then
								if Q <= 3 then
									local B = T[64](q, s + 1)
									Q, m = B < 128 and 22 or 1, B
								else
									local B, t = T[64](q, s), s + 1
									T[24](A, E + v, B, j)
									Q = 27
								end
							elseif Q <= 5 then
								local B = T[64](q, s + 3)
								Q, j, s =
									4,
									(j - 128) * 2097152
										+ (m - 128) * 128
										+ (n - 128)
										+ B % 128 * 16384
										+ (B - B % 128) * 2097152,
									s + 4
							else
								F = (j * P + m) % 256
								T[22](q, v, (T[8](T[64](A, E + v), s, F)))
								Q, P = 26, F
							end
						elseif Q <= 10 then
							if Q <= 8 then
								if Q <= 7 then
									Q, v, s = 30, v - 128 + j * 128, s + 2
								else
									Q, s = 30, s + 1
								end
							elseif Q <= 9 then
								local B, t, L = T[42], T[72](A, E + a), M[4][M[6]][P]
								B(q, a, (T[8](t, L, n)))
								F = _[4][_[6]][P]
								Q, P = 28, F
							else
								local M = T[64](A, E + 1)
								Q, j = M < 128 and 29 or 18, M
							end
						elseif Q <= 12 then
							if Q <= 11 then
								Q, j, s = 4, j - 128 + (m - 128) * 16384 + n * 128, s + 3
							else
								Q, E = 20, E + 1
							end
						elseif Q <= 13 then
							local M = T[64](q, s + 3)
							Q, v, s =
								30,
								(v - 128) * 2097152
									+ (j - 128) * 128
									+ (m - 128)
									+ M % 128 * 16384
									+ (M - M % 128) * 2097152,
								s + 4
						else
							local M = r[1]
							D[7] = T[17](D)
							local _, B, t = T:CD(D, q)
							local L = T[64](q, t)
							Q, r, D, P, s, v = L < 128 and 8 or 15, M, _, B, t, L
						end
					elseif Q <= 22 then
						if Q <= 18 then
							if Q <= 16 then
								if Q <= 15 then
									local M = T[64](q, s + 1)
									Q, j = M < 128 and 7 or 25, M
								else
									local M = r[5]
									Q, r = 0, M
								end
							elseif Q <= 17 then
								Q, s = 4, s + 1
							else
								local M = T[64](A, E + 2)
								Q, m = M < 128 and 2 or 21, M
							end
						elseif Q <= 20 then
							if Q <= 19 then
								Q = n < 128 and 11 or 5
							else
								local M, _ = 237, 245
								F = (s + P) % 256
								local B, t, L = T[67](v), s * 16843009, v - v % 4
								local b, U = L - 1, 4 + 0
								local e = 0 - U
								local G = { b + 0, U, e, nil, r }
								Q, r, P, j, m, q, n, H = 28, G, F, M, _, B, t, L
							end
						elseif Q <= 21 then
							local F = T[64](A, E + 3)
							Q, v, E =
								20,
								(v - 128) * 2097152
									+ (j - 128) * 128
									+ (m - 128)
									+ F % 128 * 16384
									+ (F - F % 128) * 2097152,
								E + 4
						else
							Q, j, s = 4, j - 128 + m * 128, s + 2
						end
					elseif Q <= 26 then
						if Q <= 24 then
							if Q <= 23 then
								local F, M = D[6][P], D[5]
								local _ = F + 1
								F = T[64](M, _)
								Q, A, E, v = F < 128 and 12 or 10, M, _, F
							else
								Q, v, s = 30, v - 128 + (j - 128) * 16384 + m * 128, s + 3
							end
						elseif Q <= 25 then
							local F = T[64](q, s + 2)
							Q, m = F < 128 and 24 or 13, F
						else
							local F, M, _ = r[5], r[4], r[2]
							local B, t = F + M, M <= 0
							M, F = B >= _, B <= _
							_ = t and M or not t and F
							r[5] = B
							if _ then
								Q, v = 6, B
							else
								Q = 14
							end
						end
					elseif Q <= 28 then
						if Q <= 27 then
							return D, P
						else
							local F, M, _ = r[3], r[2], r[1]
							local B, t = F + M, M <= 0
							M, F = B >= _, B <= _
							_ = t and M or not t and F
							r[3] = B
							if _ then
								Q, a = 9, B
							else
								Q = 16
							end
						end
					elseif Q <= 29 then
						Q, v, E = 20, v - 128 + j * 128, E + 2
					else
						local F = T[64](q, s)
						Q, j = F < 128 and 17 or 3, F
					end
				end
			end
		end
	end,
	q = function(T, F, M, _, B, t, Q)
		if t <= 6 then
			if t <= 5 then
				return 18, _, 1 + Q, B, M
			else
				local r, D, P = _[2], _[3], _[1]
				local s, A = r + D, D <= 0
				r, D = s >= P, s <= P
				P = A and r or not A and D
				_[2] = s
				if P then
					return 12, _, Q, s, M
				else
					return 17, _, Q, B, M
				end
			end
		elseif t <= 7 then
			local r = T[64](F, 2 + Q)
			return r < 128 and 63 or 160, _, Q, B, r
		elseif t <= 8 then
			return 125, _[4], Q, B, M
		else
			return 15, _, Q, 1 + B, M
		end
	end,
	[13403] = function(T, T, T)
		return function()
			return function()
				local T, F = tonumber(Settings["Value Speed Boat"]) or 200, checkSpeedboat()
				if F then
					F.VehicleSeat.MaxSpeed = T
				end
			end
		end
	end,
	[13236] = function(T, T, T)
		return function(T, F, F)
			local F = T[1]
			return function()
				if tick() - (getgenv().__BF_SwordRarityAt or 0) > 60 then
					getgenv().__BF_SwordRarityAt = tick()
					local T, M = pcall(function()
						return CommF:InvokeServer("getInventoryWeapons")
					end)
					if T and type(M) == "table" then
						getgenv().__BF_SwordRarity = getgenv().__BF_SwordRarity or {}
						for T, T in ipairs(M) do
							getgenv().__BF_SwordRarity[T.Name] = T.Rarity or 0
						end
					end
				end
				local T, M, _ = next, F()
				local F, B
				for t, Q in T, M, _ do
					t = (getgenv().__BF_SwordRarity or {})[Q.Name] or 0
					if Q.Type == "Sword" then
						if Q.Mastery < 600 then
							if F then
								if t > B then
									local T = Q.Name
									F, B = T, t
								else
								end
							else
								local T = Q.Name
								F, B = T, t
							end
						else
						end
					else
					end
				end
				return F
			end
		end
	end,
	[6142] = function(T, T, T, T)
		return function(T, T, T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			return function()
				if game.Players.LocalPlayer.Data.Race.Value ~= "Draco" then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Change Race Draco plz", ShowTime = 5 })
					wait(5)
					return
				elseif DetectItemPlr("Primordial Reign") then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Done V3 Draco", ShowTime = 5 })
					wait(5)
					return
				end
				local T, F =
					workspace.NPCs:FindFirstChild("Dragon Wizard") or game:GetService("ReplicatedStorage").NPCs
						:FindFirstChild("Dragon Wizard") or NPCManager.getNPCsByName("Dragon Wizard")[1]._modelState._instance,
					getgenv().QuestDraco
				local t = if F
					then getgenv().QuestDraco and not table.find(M, getgenv().QuestDraco.AvailableVQuest)
					else not F
				if t then
					if _:DistanceFromCharacter(T.HumanoidRootPart.Position) > 8 then
						toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
					else
						getgenv().QuestDraco =
							game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
								:InvokeServer({ NPC = "Dragon Wizard", Command = "Speak" })
						wait(1)
						if
							getgenv().QuestDraco and getgenv().QuestDraco.AvailableVQuest == "V2"
							or getgenv().QuestDraco.AvailableVQuest == "V3"
						then
							game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
								:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Begin" })
							getgenv().QuestDraco =
								game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
									:InvokeServer({ NPC = "Dragon Wizard", Command = "Speak" })
						end
					end
				elseif getgenv().QuestDraco.AvailableVQuest == "V2TurnInReady" then
					game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
						:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete" })
					getgenv().QuestDraco = nil
				elseif getgenv().QuestDraco.AvailableVQuest == "V3TurnInReady" then
					game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
						:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete" })
					getgenv().QuestDraco = nil
				elseif getgenv().QuestDraco.AvailableVQuest == "V2InProgress" then
					if CheckCountItem("Fire Flower", 5) then
						if _:DistanceFromCharacter(T.HumanoidRootPart.Position) > 8 then
							toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
						else
							game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
								:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete" })
							getgenv().QuestDraco = nil
						end
					else
						F = DetectFireFlower()
						if F then
							toTarget(F.PrimaryPart.CFrame)
							if _:DistanceFromCharacter(F.PrimaryPart.Position) < 8 then
								fireproximityprompt(F.ProximityPrompt, 1)
							end
						else
							local F = DetectMob("Forest Pirate")
							if F then
								while true do
									task.wait()
									sizepart(F)
									BringMob(F)
									UsedualFlock()
									ClickM1(F)
									if Settings["Select Weapon"] == "Blox Fruit" then
										toTarget(
											CFrame.new(F.HumanoidRootPart.Position)
												* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
										)
									else
										toTarget(CFrame.new(F.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									end
									local M = IsMobAlive(F)
									if if M then not Settings["Auto Upgrade Race V2-V3 Draco"] else not M then
										break
									end
								end
							else
								local F = DetectPartSpawnMob("Forest Pirate", true)
								if F then
									Instance.new("IntValue", F).Name = "Ignored"
									while true do
										wait()
										toTarget(F.CFrame * CFrame.new(0, 60, 0))
										local M, t = F.Position, _.Character.HumanoidRootPart
										if
											(M - t.Position).Magnitude <= 100
											or DetectMob("Forest Pirate")
											or not Settings["Auto Upgrade Race V2-V3 Draco"]
											or wait(1)
										then
											break
										end
									end
								else
									DeleteIgnoredMobSpawn()
								end
							end
						end
					end
				elseif getgenv().QuestDraco.AvailableVQuest == "V3InProgress" then
					SaveSettings("V3InProgress", true)
					if getgenv().KilledTerroshark then
						if _:DistanceFromCharacter(T.HumanoidRootPart.Position) > 8 then
							toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
						else
							game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
								:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete" })
							getgenv().QuestDraco = nil
							getgenv().KilledTerroshark = false
						end
					else
						local T, F = CheckNameBoss("Terrorshark"), checkboat()
						if T then
							while true do
								task.wait()
								TeleportSeaEvents(T)
								local M = T:FindFirstChild("HumanoidRootPart")
								getgenv().AimPos = CFrame.new(M.Position.X, 40, M.Position.Z)
								UsedualFlock()
								ClickM1(T, true)
								M = IsMobAlive(T)
								if if M then not Settings["Auto Upgrade Race V2-V3 Draco"] else not M then
									break
								end
							end
							getgenv().KilledTerroshark = true
						elseif F then
							local T = DecectPartRoughSea()
							if T then
								wait(1)
								B[4][B[6]] = if B[4][B[6]] == 0 then 7000 else 0
								Instance.new("IntValue", T).Name = "Ignored"
								wait(0.5)
							end
							getgenv().RoughSea = B[4][B[6]]
							T = CFrame.new(-32975.9921875, F.WorldPivot.Y, 25963.7109375)
								* CFrame.new(0, F.WorldPivot.Y, 0 + RoughSea)
							if _.Character.Humanoid.Sit then
								manageTween(F.VehicleSeat, T, 150, "TweenBoat")
							else
								toTarget(F.VehicleSeat.CFrame)
							end
						else
							local T = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
							if (T.Position - _.Character.HumanoidRootPart.Position).Magnitude > 8 then
								toTarget(T)
							else
								game:GetService("ReplicatedStorage").Remotes.CommF_
									:InvokeServer("BuyBoat", "PirateBrigade")
							end
						end
					end
				end
			end
		end
	end,
	[113] = vector.create,
	[15672] = function(T, T, T, T, T)
		return function(T, T)
			return function()
				local T, F, M, _ =
					Settings["Select Owner Boat Find Leviathan"], next, game:GetService("Workspace").Boats:GetChildren()
				local B
				for t, t in F, M, _ do
					B = if t:IsA("Model")
						then if t:FindFirstChild("Owner")
							then if tostring(t.Owner.Value) == T then if t.Humanoid.Value > 0 then t else B else B
							else B
						else B
				end
				if B then
					T, _, F = next, B:GetChildren()
					for M, M in T, _, F do
						if M.Name == "Cannon" then
							if not (M.Seat:FindFirstChild("SeatWeld")) then
								return M
							end
						end
					end
				end
				return false
			end
		end
	end,
	BJ = function(T, F, M, _, B, t, Q, r, D, P)
		if B <= 5 then
			if B <= 4 then
				local s = T[64](F, D + 1)
				return 1, 128 > s and 19 or 3, Q, s
			else
				return 2
			end
		elseif B <= 6 then
			local B, s = M - 1, 1 + 0
			return 1, 10, { t - s, Q, s, B + 0, nil }, P
		else
			local B, t = T[64](F, D), 1 + D
			T[24](r, _ + M, B, P)
			return 1, 5, Q, P
		end
	end,
	z = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if _ <= 26 then
			if _ <= 25 then
				local E = B - 128
				local v = 128 * M + E
				return 2, 45, s, r + 2, A, v
			else
				local M = r - 128
				local E = 16384 * (D - 128) + (M + Q * 128)
				return 2, 64, 3 + s, E, A, B
			end
		elseif _ <= 27 then
			local M = T[64](P, r + 1)
			return 2, 128 <= M and 138 or 113, M, r, A, B
		elseif _ <= 28 then
			return 1
		else
			local M = T[64](P, 3 + r)
			local T, _, Q, D = 2097152 * (A - 128), 128 * (t - 128), F - 128, M % 128 * 16384
			local F = _ + (2097152 * (M - M % 128) + Q) + T + D
			return 2, 119, s, 4 + r, F, B
		end
	end,
	[5039] = function(T, T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function(T)
				local B = checkboat()
				if Settings["Auto Sea Event With Friend"] then
					if Settings["Auto Sea Event"] then
						toTarget(
							game:GetService("Players")[Settings["Select Friend"]].Character.HumanoidRootPart.CFrame
						)
						return
					end
				end
				if SeaEventOn() then
				elseif T then
				else
					return
				end
				local t = not B or B and F:DistanceFromCharacter(B.VehicleSeat.Position) >= 4000
				if t then
					local t = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
					t = if game.PlaceId == getgenv().CheckPlaceId
						then CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
						else t
					if (t.Position - F.Character.HumanoidRootPart.Position).Magnitude > 8 then
						if (t.Position - F.Character.HumanoidRootPart.Position).Magnitude > 1000 then
							if game.PlaceId == getgenv().CheckPlaceId then
								if Settings["Reset Character Buy Boat"] then
									local Q = F:GetAttribute("CurrentLocation")
									if if Q then F:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not Q then
										if
											game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value
												== "Tiki"
											or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value
												== "Tiki2"
										then
											F.Character.Humanoid.Health = 0
											return
										end
									end
								end
							end
						end
						toTarget(t)
					else
						local t = Settings["Select Boat"]
						if not t then
							WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
							return
						end
						t = if t == "Brigade" then "Pirate" .. t else if t == "GrandBrigade" then "Pirate" .. t else t
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", t)
						task.wait(3)
					end
				else
					task.spawn(function()
						NoclipBoat(B)
					end)
					if Settings["Auto Repair Ur Ship"] then
						if AutoRepairShip(B) then
							return
						end
					end
					if Settings["Tween Until Have Sea Event"] then
						local t = CFrame.new(-118834.515625, B.WorldPivot.Y, 999920.0494155884)
						if F.Character.Humanoid.Sit then
							M(B, t, 150)
						else
							toTarget(B.VehicleSeat.CFrame)
						end
					else
						local t, Q =
							CFrame.new(654.3875732421875, B.WorldPivot.Y, 6321.95947265625), DecectPartRoughSea()
						if Q then
							task.wait(1)
							_[4][_[6]] = if _[4][_[6]] == 0 then 7000 else 0
							Instance.new("IntValue", Q).Name = "Ignored"
							task.wait(0.5)
						end
						getgenv().RoughSea = Settings["Teleport Boat Other CFrame if Rough Sea"] and _[4][_[6]] or 0
						t = if game.PlaceId == getgenv().CheckPlaceId
							then SelectedZoneCFrame() * CFrame.new(0, B.WorldPivot.Y, 0 + RoughSea)
							else t
						if (B.VehicleSeat.Position - t.Position).Magnitude > 200 then
							Q = CFrame.new(t.Position.X, B.WorldPivot.Y, t.Position.Z)
							if F.Character.Humanoid.Sit then
								M(B, Q, 150)
							else
								toTarget(B.VehicleSeat.CFrame)
							end
						elseif T then
						else
							if not F.Character.Humanoid.Sit then
								toTarget(B.VehicleSeat.CFrame)
							end
							local T = CFrame.new(t.Position.X, B.WorldPivot.Y, t.Position.Z)
							if F.Character.Humanoid.Sit then
								M(B, T, 150)
							end
						end
					end
				end
			end
		end
	end,
	[3994] = function(T, T, T, T, T, T)
		return function(T, T)
			return function()
				for T, T in game.workspace:GetChildren() do
					if T.Name == "DinoBone" then
						return T
					end
				end
			end
		end
	end,
	lD = function(T, F, M, _, B, t, Q, r, D)
		if r <= 174 then
			if r <= 172 then
				return 198, _[4], D, F, F, t
			elseif r <= 173 then
				return Q <= 200 and 152 or 105, _, D, F, B, t
			else
				return 135 < Q and 67 or 170, _, D, F, B, t
			end
		elseif r <= 176 then
			if r <= 175 then
				local P = T[64](M, D + 1)
				return 128 > P and 79 or 151, _, D, F, B, P
			else
				local T = F - 128
				local M = 128 * Q + T
				return 91, _, 2 + D, M, B, t
			end
		elseif r <= 177 then
			return 198, _, D, F, F(D, t, B), t
		else
			return 58 < Q and 97 or 5, _, D, F, B, t
		end
	end,
	[5328] = function(T, T, T, T)
		return function(T)
			return function()
				local F = DetectPlayerESP()
				if F then
					local M = Instance.new("IntValue", F)
					M.Name = "Ignored"
					if
						not (
							pcall(CreateEspLabel, F.HumanoidRootPart, Color3.fromRGB(255, 255, 255), function(_)
								local B, t =
									F.Name,
									" (" .. math.round(T[1]:DistanceFromCharacter(_)) .. ")\10" .. math.round(
										F.Humanoid.Health
									) .. " / " .. math.round(F.Humanoid.MaxHealth)
								return B .. t
							end, function()
								return F.Parent and Settings["ESP Player"]
							end, function()
								if M.Parent then
									M:Destroy()
								end
							end)
						)
					then
						M:Destroy()
					end
				end
			end
		end
	end,
	K = function(T, F, M, _, B, t, Q, r, D, P, s)
		if s <= 31 then
			if s <= 30 then
				local A = t - 128
				local E = M * 128 + A
				return 18, _, B + 2, E
			else
				local A = T[64](P, B + 3)
				local E, v, j, m = (_ - 128) * 2097152, (D - 128) * 128, F - 128, A % 128 * 16384
				return 96, (A - A % 128) * 2097152 + E + (m + (j + v)), B + 4, t
			end
		elseif s <= 32 then
			M[r] = Q
			return 41, _, B, t
		elseif s <= 33 then
			local F = T[64](P, 1)
			return 128 > F and 154 or 95, _, F, t
		else
			return 3, _, B + 1, t
		end
	end,
	[10563] = function(T, F, F, F)
		return function(F, M, M)
			local M = F[1]
			return function()
				local F, _, B = {}, pairs, T[83](game:GetService("Players"):GetChildren())
				for t, t in _(T:cD(B)) do
					if t.Name ~= M.Name then
						if not (table.find(F, t.Name)) then
							table.insert(F, t.Name)
						end
					end
				end
				return F
			end
		end
	end,
	[4031] = function(T, T, T, T)
		return function(T, T)
			return function()
				local T, F, M, _ =
					{ [1] = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull.Position },
					next,
					workspace.Map.PrehistoricIsland:GetDescendants()
				for B, B in F, M, _ do
					if B:IsA("MeshPart") then
						if B.MeshId == "rbxassetid://87519803677536" then
							if math.floor(B.Position.Y) == 293 then
								T[2] = B.Position
							end
						end
					end
					if B:IsA("MeshPart") then
						if B.MeshId == "rbxassetid://9664674474" then
							if math.floor(B.Position.Y) == 234 then
								T[3] = B.Position
							end
						end
					end
					if B:IsA("MeshPart") then
						if B.MeshId == "rbxassetid://14130842310" then
							if math.floor(B.Position.Y) == 266 then
								T[4] = B.Position
							end
						end
					end
					if B:IsA("MeshPart") then
						if B.MeshId == "rbxassetid://15672470777" then
							if math.floor(B.Position.Y) == 86 then
								T[5] = B.Position
							end
						end
					end
					if B:IsA("MeshPart") then
						if B.MeshId == "rbxassetid://5159878936" then
							if math.floor(B.Position.Y) == 261 then
								T[6] = B.Position
							end
						end
					end
					if B:IsA("MeshPart") then
						if B.MeshId == "rbxassetid://138849514693209" then
							if math.floor(B.Position.Y) == 242 then
								T[7] = B.Position
							end
						end
					end
					if B:IsA("MeshPart") then
						if B.MeshId == "rbxassetid://87519803677536" then
							if math.floor(B.Position.Y) == 279 then
								T[8] = B.Position
							end
						end
					end
				end
				return T
			end
		end
	end,
	O = function(T, T, F)
		return T(2291322300, 924317250, nil, F)
	end,
	[13990] = Vector2.new,
	[9851] = function(T, T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			return function()
				if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter", "Progress") < 30 then
					local T = DetectEliteHunter()
					if string.find(GetQuestText(), T.Name, 1, true) then
						while true do
							task.wait()
							sizepart(T)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(T.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							end
							UsedualFlock()
							ClickM1(T)
							local M = IsMobAlive(T)
							if if M then not Settings["Auto Yama"] else not M then
								break
							end
						end
					else
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
					end
				else
					local T = game.Workspace.Map:FindFirstChild("Waterfall")
					if if T then not game.Workspace.Map.Waterfall:FindFirstChild("SealedKatana") else not T then
						toTarget((CFrame.new(5251.900390625, 17.18115234375, 453.6025390625)))
						return
					end
					if
						(
							game.Workspace.Map.Waterfall.SealedKatana.WorldPivot.Position
							- F.Character.HumanoidRootPart.Position
						).Magnitude > 50
					then
						toTarget(game.Workspace.Map.Waterfall.SealedKatana.WorldPivot)
					elseif game.Workspace.Enemies:FindFirstChild("Ghost") then
						T = DetectMob("Ghost")
						if T then
							while true do
								task.wait()
								sizepart(T)
								BringMob(T)
								UsedualFlock()
								ClickM1(T)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(T.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								local F = IsMobAlive(T)
								if if F then not Settings["Auto Yama"] else not F then
									break
								end
							end
						end
					else
						fireclickdetector(workspace.Map.Waterfall.SealedKatana.Hitbox.ClickDetector)
					end
				end
			end
		end
	end,
	[16001] = function(T, T, T, T, T)
		return function(T, F, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				if workspace.Map:FindFirstChild("FrozenHeart") then
					if workspace.Map.FrozenHeart.Inside:GetAttribute("Harpooned") then
						_[4][_[6]].CreateNoti({
							Title = "Banana Cat Hub",
							Desc = "Successfully Fire Shoot Heart Leviathan",
							ShowTime = 5,
						})
						wait(5)
					else
						local T = checkboatBeastHunter()
						NoclipBoat(T)
						local _, B =
							game:service("TweenService"),
							CFrame.new(
								workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.X,
								T.WorldPivot.Y,
								workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.Z
							) * CFrame.new(0, 0, 300) * CFrame.Angles(0, 6.283185307179586, 0)
						if (B.Position - T.VehicleSeat.Position).Magnitude > 5 then
							if
								F.Character.Humanoid.SeatPart
								and F.Character.Humanoid.SeatPart.Name == "VehicleSeat"
							then
								local t = TweenInfo.new(
									(B.Position - T.VehicleSeat.Position).Magnitude / 150,
									Enum.EasingStyle.Quad
								)
								local Q = _:Create(T.VehicleSeat, t, { CFrame = B })
								Q:Play()
								Q.Completed:wait()
								wait(1)
								M(T, workspace.Map:FindFirstChild("FrozenHeart").Inside.Position)
							else
								toTarget(T.VehicleSeat.CFrame)
							end
						elseif
							F.Character.Humanoid.SeatPart and F.Character.Humanoid.SeatPart.Parent.Name == "Harpoon"
						then
							local F = {
								[1] = "FireHarpoon",
								[2] = 0.7853981633974483,
								[3] = 4.4342573293783646E-4,
								[4] = T.Harpoon,
								[5] = workspace:GetServerTimeNow(),
							}
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(F))
						else
							toTarget(T.Harpoon.Seat.CFrame)
						end
					end
				end
			end
		end
	end,
	[10737] = function(T, T, T, T, T)
		return function(T, T, F, F, F)
			return function(F)
				getgenv().PathAnimationSeabit = F.Humanoid.AnimationPlayed:Connect(function(F)
					if table.find(T[1], tostring(F.Animation.AnimationId)) then
						getgenv().PosDodgeskill = 0
						if tostring(F.Animation.AnimationId) == "rbxassetid://8708222556" then
							task.wait(0.7)
						else
							task.wait(1.9)
						end
						local T = tick()
						getgenv().PosDodgeskill = 600
						while true do
							task.wait()
							local M = F.IsPlaying
							if if M then tick() - T >= 10 else not M then
								break
							end
						end
						getgenv().PosDodgeskill = 0
					end
				end)
			end
		end
	end,
	JD = function(T, F, M, _, B, t, Q, r)
		if r <= 149 then
			if r <= 148 then
				return F <= 165 and 174 or 37, t, Q, F
			else
				local D = Q - 128
				local P, s = 128 * B + D, 2 + M
				return 95, t, P, F
			end
		elseif r <= 150 then
			return 118, t[1], Q, F
		else
			local F = T[64](B, _ + 2)
			return 128 > F and 201 or 135, t, Q, F
		end
	end,
	[93] = assert,
	oJ = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v)
		if s <= 3 then
			local j, m, q, n = T[63], (247 + _) % 256, T[67](F), F - F % 4
			local H, a = n - 1, 4 + 0
			local L = 0 - a
			return 112, { a, H + 0, L, B, nil }, F, m, 247, j, 121, 103, q, 4160223223, n, E
		elseif s <= 4 then
			return 2147483648 > F and 52 or 68, B, F, _, Q, P, A, r, v, t, D, E
		else
			local t, Q, r = 1 + F, 121, 103
			local F, D = 0, (r + (_ + 46) % 256 * Q) % 256
			return 134, B, t, 46, Q, r, F, D, T[22], T.pD, T[64](M, t + F), T[8]
		end
	end,
	BD = function(T, F, M, _, B, t, Q, r)
		if Q <= 145 then
			local D = M[5]
			F[r] = t
			return 7, D, r, B
		elseif Q <= 146 then
			local Q = T[64](t, 2 + _)
			return Q < 128 and 22 or 83, M, r, Q
		else
			local _, Q, Q = F + 1, 0, (103 + 121 * ((72 + r) % 256)) % 256
			T[22](T.pD, 0, (T[8](Q, T[64](t, _ + 0), 72)))
			return 198, M, -T[64](T.pD, B), B
		end
	end,
	CD = function(T, F, M)
		local _, B, t, Q, r, D, P, s, A, E, v, j, m, q, n, H, a, L, b, U, e, G, o = T:l()
		local C, X, Y, Z, z, c, d, J, R, O, u, S, y, N, f, V, w, l, k, I, K, g, h, x =
			B, t, M, F, Q, r, D, P, s, A, E, v, j, m, q, n, H, a, L, b, U, e, G, o
		while _ do
			if C <= 80 then
				if C <= 39 then
					if C <= 19 then
						if C <= 9 then
							if C <= 4 then
								C, Z, z, d, J, S, g, h = T:R(g, J, Y, C, c, Z, R, z, S, d, h)
							else
								C, X, d, R, N = T:q(Y, N, X, R, C, d)
							end
						elseif C <= 14 then
							C, z, c, d, O, S = T:o(C, O, c, S, J, y, z, d, Y)
						else
							C, X, c, u, w = T:M(c, X, V, Y, C, w, z, f, d, u, y)
						end
					elseif C <= 29 then
						if C <= 24 then
							if C <= 21 then
								C, Z, z, g = T:I(d, Y, z, g, c, Z, C)
							else
								C, R, y = T:F(R, d, c, C, Y, z, y)
							end
						else
							H, P, D, L, m, B = T:z(f, w, C, V, N, O, d, R, Y, z, y)
							if H == 2 then
								C, z, d, y, V = P, D, L, m, B
							elseif H == 1 then
								return Z, z, d
							end
						end
					elseif C <= 34 then
						C, c, d, V = T:K(R, w, c, d, V, I, k, J, Y, C)
					else
						C, X, z, c, d, R, O, u, y, w = T:Q(z, y, S, Y, X, d, c, R, w, C, u, N, O, l)
					end
				elseif C <= 59 then
					if C <= 49 then
						if C <= 44 then
							if C <= 41 then
								C, y, k = T:H(X, y, d, k, C, Y)
							else
								C, X, d, f = T:W(C, V, w, d, X, Y, f)
							end
						elseif C <= 46 then
							C, d, w = T:x(C, Y, d, w)
						else
							C, d, y, k, I = T:v(k, I, g, K, C, y, z, Y, d)
						end
					elseif C <= 54 then
						if C <= 51 then
							C, X, f = T:c(f, C, X)
						else
							C, d, w, x = T:g(C, d, l, k, x, Y, w)
						end
					else
						C, z, c, d, O, u, w = T:S(Y, c, O, C, z, d, w, u)
					end
				elseif C <= 69 then
					if C <= 64 then
						C, X, z, d, R, S, k = T:b(y, S, z, d, R, Y, C, N, X, k)
					else
						C, O, S, V, K = T:D(V, K, Y, u, d, S, C, O, z, X)
					end
				elseif C <= 74 then
					C, X, z, c, d, N, w, l = T:r(Y, w, N, k, C, c, d, z, l, X)
				elseif C <= 77 then
					C, X, d, R, u, l = T:w(R, l, X, C, d, Y, u)
				else
					C, d, R, u, y = T:d(u, R, y, Y, C, d)
				end
			elseif C <= 121 then
				if C <= 100 then
					if C <= 90 then
						if C <= 85 then
							C, z, d, u = T:k(z, C, S, u, O, d, R)
						else
							C, Z, z, d, J, R, V, I = T:C(l, O, V, w, Y, Z, c, C, d, I, R, z, J)
						end
					elseif C <= 95 then
						C, c, d, J, R, V = T:T(J, d, Y, R, C, z, V, c)
					else
						C, X, z, c, d, J, V, g = T:U(c, C, h, d, V, Y, X, z, J, g)
					end
				elseif C <= 110 then
					if C <= 105 then
						t = C <= 102
						F, e, Q, v, q, U, E = T:Z(V, g, C, d, t, Z, R, x, u, h, l, w, Y)
						C, Z, d, R, V, l, g = F, e, Q, v, q, U, E
					elseif C <= 107 then
						C, z, d, u = T:h(d, C, u, S, Y, R, z, y, O)
					else
						C, c, d, S, V = T:Y(c, S, d, V, J, w, X, l, C)
					end
				elseif C <= 115 then
					C, Z, z, d, O, u = T:i(z, d, Z, S, Y, C, y, c, u, O)
				elseif C <= 118 then
					C, X, d, u = T:y(Y, C, d, u, S, X, y)
				else
					C, X, d, R, y, N, g = T:X(d, S, Y, X, C, y, g, N, x, R, u, h)
				end
			elseif C <= 141 then
				if C <= 131 then
					if C <= 126 then
						if C <= 123 then
							C, d, k, K = T:p(X, C, I, K, d, k)
						else
							C, d, R, f, k = T:_(C, S, k, R, u, Y, f, d)
						end
					else
						C, c, d, u, f = T:G(d, J, c, w, f, y, C, u, S, V)
					end
				elseif C <= 136 then
					C, X, d, O, u, S = T:s(Y, z, u, d, X, S, C, O)
				else
					j = C <= 138
					n, A, s, M, G, o = T:f(d, S, K, O, I, c, g, k, u, Y, C, j)
					C, c, d, O, k, I = n, A, s, M, G, o
				end
			elseif C <= 151 then
				if C <= 146 then
					C, d, S, l, K = T:u(S, d, Y, k, l, C, K, g)
				else
					C, c, d, S, y, V = T:j(R, w, C, S, y, Y, f, V, O, N, d, l, c)
				end
			elseif C <= 156 then
				C, X, c, d, R, f, w = T:a(R, f, d, c, u, C, V, w, Y, X)
			elseif C <= 159 then
				C, X, z, k, I = T:n(z, d, k, X, I, C, Y)
			elseif C <= 160 then
				C, d, S = T:P(S, d, N, Y, y)
			else
				C, Z, z, c = T:L(l, f, O, Y, S, I, N, C, u, k, y, z, V, d, w, Z, c, R, J)
			end
		end
	end,
	[104] = table.move,
	[62] = function(T, T, T, T, T)
		return function(T)
			return function()
				local T, F, M = next, workspace.ActiveFishingSpots:GetChildren()
				local _, B = 1 / 0
				for t, Q in T, F, M do
					if Q.Name == "GoldenVortex" then
						t = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Q.Position).Magnitude
						if t < _ then
							_, B = t, Q
						else
						end
					else
					end
				end
				return B
			end
		end
	end,
	l = function(T)
		return true,
			72,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil
	end,
	ZD = function(T, F, M, _)
		local B = T[37]
		B()
		for T, t, Q, r, D, P, s, A, E, v in F, M, _ do
			B(true, { T, t, Q, r, D, P, s, A, E, v })
		end
	end,
	[7262] = function(T, F, F)
		return function(F, F, F, F, M)
			local M = F[1]
			return function()
				local F, _, B = {}, pairs, T[83](game.Workspace.Enemies:GetChildren())
				for t, t in _(T:cD(B)) do
					if table.find(M, t.Name) then
						table.insert(F, t.Name)
					end
				end
				_, B = pairs, T[83](game.ReplicatedStorage:GetChildren())
				for t, t in _(T:cD(B)) do
					if table.find(M, t.Name) then
						table.insert(F, t.Name)
					end
				end
				_, B = workspace._WorldOrigin:FindFirstChild("EnemySpawns"), pairs
				local T = _ and _:GetChildren() or {}
				for _, t in B(T) do
					_ = t.Name:match("^(.-) %[Lv%. %d+%] %[Boss%]$")
					if _ then
						if table.find(M, _) then
							if not (table.find(F, _)) then
								table.insert(F, _)
							end
						end
					end
				end
				return F
			end
		end
	end,
	[6021] = function(T, F, M, _, B, t, Q, Q, r, D, P, s, A, E)
		local E, v, j, m, q, n, H, a, L, b, U, e, G, o, C, X =
			T[109],
			T[104],
			T[83],
			T[46],
			T.TD,
			T[85],
			T[53],
			T[8],
			T[28],
			T[21],
			T.UD,
			T[64],
			T[42],
			T[72],
			T[22],
			T[91]
		return function(Y, Z, z, z, z)
			local z, c, d, J, R, O, u, S, y, N, f, V, w, l, k, I = E, v, j, m, q, n, H, a, L, b, U, e, G, o, C, X
			return function(...)
				local E, v, j, m, q, n, H, a, L, b, U, e, G, o, C, X
				local K = z(t)
				local t, g
				if P == 127 then
					t, g = Q, Z
					while true do
						local h = M[t]
						if h < 33 then
							if h < 16 then
								if h >= 8 then
									if h >= 12 then
										if h >= 14 then
											if h ~= 15 then
												L = s[t]
												K[L], K[L + 1] = K[A[t]], K[F[t]]
											else
												K[F[t]], K[A[t]] = K[s[t]]()
											end
										else
											if h == 13 then
												L, X, q = F[t], A[t], s[t]
												m, U = L + q - 1, L + X
												G = K[U]
												C = G.n
												b = X + C - 1
												G.n = b
												c(G, 1, C, X, G)
												c(K, L + 1, U - 1, 1, G)
												j = d(K[L](J(G, 1, G.n)))
												c(j, 1, q, L, K)
											else
												K[s[t]] = R[r[t]]
											end
										end
									else
										if h >= 10 then
											if h ~= 11 then
												L, X, q, m =
													S(g, u(O(g, 14), 262143), (u(O(g, 28), 15))), A[t], s[t], F[t]
												U = q < 2097152 and 7 or 14
												G, C = O(q, U), u(q, y(1, U) - 1)
												F[t] = S(m, 52, (u(O(L, 7), 127)))
												M[t] = S(G, 84, (u(O(L, 21), 127)))
												s[t] = S(C, 39, (u(L, 127)))
												A[t] = S(X, 94, (u(O(L, 14), 127)))
												t = t - 1
											else
												L = s[t]
												K[L], K[L + 1] = _[t], r[t]
											end
										else
											if h ~= 9 then
												X, L = (S(F[t], (u(S(g, (u(O(g, 29), 7))), 536870911)))), s[t] + 1
												for x = 1, A[t], 1 do
													X = u(S(X, (y(X, 13))), 536870911)
													X = S(X, (O(X, 13)))
													X = u(S(X, (y(X, 14))), 536870911)
													s[L] = S(s[L], (u(O(X, 0), 127)))
													F[L] = S(F[L], (u(O(X, 7), 127)))
													A[L] = S(A[L], (u(O(X, 14), 127)))
													M[L] = S(M[L], (u(O(X, 21), 127)))
													L = L + 1
												end
												M[t] = 60
											else
												L = Y[A[t]]
												L[4][L[6]] = K[F[t]]
											end
										end
									end
								else
									if h < 4 then
										if h >= 2 then
											if h == 3 then
												t = if K[s[t]] < A[t] then t else F[t]
											else
												L, X, q = s[t], F[t], A[t]
												m = K[L]
												c(K, L + 1, L + X, q + 1, m)
											end
										else
											if h ~= 1 then
												L = A[t]
												local x, p, W = H()
												if x then
													K[L] = p
													K[L + 1] = W
													t = s[t]
												else
													t = F[t]
												end
												X, q, m = x, p, W
											else
												K[s[t]](K[F[t]], K[A[t]])
											end
										end
									else
										if h >= 6 then
											if h == 7 then
												n, L, X = { [5] = e, [9] = E, [7] = n, [8] = v, [6] = H }, A[t], N(f)
												X(T, K[L], K[L + 1], K[L + 2])
												e = F[t]
												t, H = s[t], X
											else
												K[s[t]] = g
											end
										else
											if h == 5 then
												K[A[t]] = K[s[t]]()
											else
												local x, p, W =
													s[t], S(F[t], (u(S(g, (u(O(g, 29), 7))), 536870911))), B[6]
												local TD = S(W[x], 231503553)
												W[x] = TD
												x, W = B[5], TD + 1
												TD = V(x, W)
												local FD, MD
												if TD < 128 then
													FD, MD = TD, W + 1
												else
													local _D = V(x, W + 1)
													if _D < 128 then
														FD, MD = TD - 128 + _D * 128, W + 2
													else
														local BD = V(x, W + 2)
														if BD < 128 then
															FD, MD = TD - 128 + (_D - 128) * 16384 + BD * 128, W + 3
														else
															local tD = V(x, W + 3)
															FD, MD =
																(TD - 128) * 2097152
																	+ (_D - 128) * 128
																	+ (BD - 128)
																	+ tD % 128 * 16384
																	+ (tD - tD % 128) * 2097152,
																W + 4
														end
													end
												end
												W, TD = p * 16843009, MD + FD
												local _D = TD - FD % 4
												for FD = MD, _D - 1, 4 do
													w(x, FD, (S(l(x, FD), W)))
												end
												for W = _D, TD - 1, 1 do
													k(x, W, (S(V(x, W), p)))
												end
												s[t] = 1
												F[t] = 129
												A[t] = 69
												M[t] = 60
											end
										end
									end
								end
							else
								if h < 24 then
									if h < 20 then
										if h < 18 then
											if h == 17 then
												if a then
													for x in I, a, nil do
														local p = a[x]
														if p then
															p[4] = p
															p[5] = K[x]
															p[6] = 5
															a[x] = nil
														end
													end
												end
												if o then
													for x, p in I, o, nil do
														local W = p[5]
														if o then
															p = o[x]
															if p then
																local TD, FD = x + W, z(W)
																c(K, x, TD - 1, 1, FD)
																p[4] = FD
																p[6] = 1
																o[x] = nil
															end
														end
													end
												end
												return K[A[t]]()
											else
												g = K[F[t]]
											end
										else
											if h ~= 19 then
												if a then
													for x in I, a, nil do
														local p = a[x]
														if p then
															p[4] = p
															p[5] = K[x]
															p[6] = 5
															a[x] = nil
														end
													end
												end
												if o then
													for x, p in I, o, nil do
														local W = p[5]
														if o then
															p = o[x]
															if p then
																local TD, FD = x + W, z(W)
																c(K, x, TD - 1, 1, FD)
																p[4] = FD
																p[6] = 1
																o[x] = nil
															end
														end
													end
												end
												return K[A[t]](K[s[t]])
											else
												K[s[t]] = R[r[t]][_[t]]
											end
										end
									else
										if h < 22 then
											if h ~= 21 then
												K[F[t]] = K[s[t]] == r[t]
											else
												L = s[t]
												X, q, m = K[L], K[L + 1], K[L + 2]
												K[L] = X(q, m)
											end
										else
											if h ~= 23 then
												K[F[t]] = K[A[t]](D[t])
											else
												K[s[t]] = K[A[t]][_[t]]
											end
										end
									end
								else
									if h < 28 then
										if h >= 26 then
											if h == 27 then
												K[s[t]] = r[t]
											else
												K[A[t]] = K[F[t]] * D[t]
											end
										else
											if h == 25 then
												local x
												local p, W, TD = F[t], D[t], r[t]
												local FD = TD[0]
												if FD then
													local MD = #FD / 3
													if MD > 0 then
														x = {}
														local _D, BD = a, o
														for tD = 1, MD, 1 do
															local MD = (tD - 1) * 3
															local QD, rD = FD[MD + 3], FD[MD + 2]
															if QD == 3 then
																_D = _D or {}
																local DD = _D[rD]
																if DD then
																else
																	DD = { [6] = rD, [4] = K }
																	_D[rD] = DD
																end
																x[tD] = DD
															else
																if QD == 0 then
																	x[tD] = K[rD]
																else
																	if QD == 2 then
																		x[tD] = Y[rD]
																	else
																		if QD == 1 then
																			BD = BD or {}
																			local QD = BD[rD]
																			if QD then
																			else
																				QD =
																					{ [4] = K, [5] = FD[MD + 1], [6] = rD }
																				BD[rD] = QD
																			end
																			x[tD] = QD
																		else
																		end
																	end
																end
															end
														end
														a, o = _D, BD
													else
													end
												else
												end
												FD = TD[-2]
												TD[FD] = x
												local x = W(J(TD, 1, TD[-1]))
												TD[FD] = nil
												K[p] = x
											else
												t = if K[F[t]] ~= K[s[t]] then A[t] else t
											end
										end
									else
										if h < 30 then
											if h == 29 then
												if a then
													for x in I, a, nil do
														local p = a[x]
														if p then
															p[4] = p
															p[5] = K[x]
															p[6] = 5
															a[x] = nil
														end
													end
												end
												if o then
													for x, p in I, o, nil do
														local W = p[5]
														if o then
															p = o[x]
															if p then
																local TD = z(W)
																c(K, x, x + W - 1, 1, TD)
																p[4] = TD
																p[6] = 1
																o[x] = nil
															end
														end
													end
												end
												return
											else
												K[F[t]] = K[A[t]](K[s[t]])
											end
										else
											if h < 31 then
												t = if K[F[t]] <= K[s[t]] then t else A[t]
											else
												if h == 32 then
													if a then
														for x in I, a, nil do
															local p = a[x]
															if p then
																p[4] = p
																p[5] = K[x]
																p[6] = 5
																a[x] = nil
															end
														end
													end
													if o then
														for x, p in I, o, nil do
															local W = p[5]
															if o then
																p = o[x]
																if p then
																	local TD = z(W)
																	c(K, x, x + W - 1, 1, TD)
																	p[4] = TD
																	p[6] = 1
																	o[x] = nil
																end
															end
														end
													end
													return r[t]
												else
													K[F[t]] = K[A[t]] + s[t]
												end
											end
										end
									end
								end
							end
						else
							if h < 50 then
								if h < 41 then
									if h >= 37 then
										if h >= 39 then
											if h == 40 then
												K[F[t]] = #K[A[t]]
											else
												K[A[t]][D[t]] = _[t]
											end
										elseif h ~= 38 then
											R[_[t]] = K[A[t]]
										else
											K[F[t]] = R[r[t]][K[s[t]]]
										end
									else
										if h < 35 then
											if h == 34 then
												X, L = F[t], s[t] + 1
												for x = 1, A[t], 1 do
													X = u(S(X, (y(X, 13))), 536870911)
													X = S(X, (O(X, 13)))
													X = u(S(X, (y(X, 14))), 536870911)
													s[L] = S(s[L], (u(O(X, 0), 127)))
													F[L] = S(F[L], (u(O(X, 7), 127)))
													A[L] = S(A[L], (u(O(X, 14), 127)))
													M[L] = S(M[L], (u(O(X, 21), 127)))
													L = L + 1
												end
												M[t] = 60
											else
												t = if F[t] < K[A[t]] then t else s[t]
											end
										else
											if h == 36 then
												K[F[t]] = K[A[t]]
											else
												K[A[t]] = K[F[t]] - K[s[t]]
											end
										end
									end
								else
									if h < 45 then
										if h >= 43 then
											if h ~= 44 then
												K[s[t]] = K[A[t]] ~= K[F[t]]
											else
												K[F[t]] = K[s[t]] < K[A[t]]
											end
										else
											if h == 42 then
												t = if K[F[t]] then A[t] else s[t]
											else
												L, X, q = F[t], A[t], s[t]
												m, U, G = L + q - 1, L + X, d(K[L](J(K, L + 1, L + X)))
												c(G, 1, q, L, K)
											end
										end
									else
										if h < 47 then
											if h == 46 then
												K[A[t]](D[t])
											else
												K[F[t]] = not K[A[t]]
											end
										else
											if h >= 48 then
												if h == 49 then
													L, X, q, m =
														A[t], F[t], s[t], S(g, u(O(g, 14), 262143), (u(O(g, 28), 15)))
													U = X < 16384 and 7 or (X < 2097152 and 14 or 21)
													G, C = u(X, y(1, U) - 1), O(X, U)
													F[t] = S(G, 20, (u(O(m, 7), 127)))
													s[t] = S(q, 9, (u(m, 127)))
													A[t] = S(L, 110, (u(O(m, 14), 127)))
													M[t] = S(C, 59, (u(O(m, 21), 127)))
													t = t - 1
												else
													K[A[t]] = d(K[s[t]](K[F[t]]))
												end
											else
												t = if K[A[t]] ~= _[t] then s[t] else t
											end
										end
									end
								end
							else
								if h >= 58 then
									if h < 62 then
										if h < 60 then
											if h == 59 then
												K[A[t]] = K[F[t]] == K[s[t]]
											else
												L = Y[s[t]]
												K[A[t]] = L[4][L[6]]
											end
										else
											if not (h ~= 61) then
												K[A[t]] = {}
											end
										end
									else
										if h < 64 then
											if h ~= 63 then
												L, X = { ... }, A[t]
												c(L, 1, F[t], X, K)
											else
												K[F[t]](K[s[t]], r[t])
											end
										else
											if h >= 65 then
												if h == 66 then
													K[s[t]] = K[A[t]][K[F[t]]]
												else
													K[s[t]] = Y[A[t]][_[t]]
												end
											else
												t = F[t]
											end
										end
									end
								else
									if h < 54 then
										if h >= 52 then
											if h == 53 then
												K[F[t]] = s[t]
											else
												K[s[t]] = Y[A[t]]
											end
										else
											if h == 51 then
												L = A[t]
												K[L], K[L + 1] = D[t], F[t]
											else
												K[F[t]] = K[s[t]] ~= A[t]
											end
										end
									else
										if h >= 56 then
											if h == 57 then
												L = s[t]
												K[L], K[L + 1] = A[t], F[t]
											else
												t = if K[s[t]] then A[t] else F[t]
											end
										else
											if h == 55 then
												H, E, v = n[6], n[9], n[8]
												e, n = n[5], n[7]
											else
												L, X = A[t], K[s[t]]
												K[L + 1] = X
												K[L] = X[_[t]]
											end
										end
									end
								end
							end
						end
						t = t + 1
					end
				else
					g, t = Z, Q
				end
				if P == 195 then
					while true do
						local Q = M[t]
						if Q >= 35 then
							if Q >= 52 then
								if Q < 61 then
									if Q >= 56 then
										if Q >= 58 then
											if Q < 59 then
												K[s[t]] = _[t]
											elseif Q ~= 60 then
												K[A[t]] = K[F[t]] ~= K[s[t]]
											else
												K[F[t]] = K[A[t]] > s[t]
											end
										elseif Q ~= 57 then
											K[F[t]] = #K[s[t]]
										else
											K[A[t]](K[F[t]], D[t])
										end
									else
										if Q >= 54 then
											if Q ~= 55 then
												K[A[t]] = K[s[t]] + F[t]
											else
												L, X = { ... }, A[t]
												c(L, 1, F[t], X, K)
											end
										else
											if Q == 53 then
												K[A[t]] = R[D[t]]
											else
												local P, Z, h =
													F[t], S(A[t], (u(S(g, (u(O(g, 29), 7))), 536870911))), B[6]
												local x = S(h[P], 231503553)
												h[P] = x
												h, P = B[5], x + 1
												x = V(h, P)
												local p, W
												if x < 128 then
													p, W = x, P + 1
												else
													local TD = V(h, P + 1)
													if TD < 128 then
														p, W = x - 128 + TD * 128, P + 2
													else
														local FD = V(h, P + 2)
														if FD < 128 then
															p, W = x - 128 + (TD - 128) * 16384 + FD * 128, P + 3
														else
															local MD = V(h, P + 3)
															p, W =
																(x - 128) * 2097152
																	+ (TD - 128) * 128
																	+ (FD - 128)
																	+ MD % 128 * 16384
																	+ (MD - MD % 128) * 2097152,
																P + 4
														end
													end
												end
												P, x = Z * 16843009, W + p
												local TD = x - p % 4
												for p = W, TD - 1, 4 do
													w(h, p, (S(l(h, p), P)))
												end
												for P = TD, x - 1, 1 do
													k(h, P, (S(V(h, P), Z)))
												end
												F[t] = 71
												A[t] = 176
												s[t] = 7
												M[t] = 11
											end
										end
									end
								else
									if Q >= 65 then
										if Q < 67 then
											if Q == 66 then
												K[F[t]] = K[A[t]]()
											else
												L = F[t]
												K[L], K[L + 1] = K[s[t]], K[A[t]]
											end
										else
											if Q < 68 then
												L, X, q, m =
													F[t], S(g, u(O(g, 14), 262143), (u(O(g, 28), 15))), A[t], s[t]
												U = L < 16384 and 7 or (L < 2097152 and 14 or 21)
												G, C = u(L, y(1, U) - 1), O(L, U)
												F[t] = S(G, 53, (u(X, 127)))
												M[t] = S(C, 22, (u(O(X, 21), 127)))
												A[t] = S(q, 101, (u(O(X, 7), 127)))
												s[t] = S(m, 44, (u(O(X, 14), 127)))
												t = t - 1
											else
												if Q ~= 69 then
													local P
													local Z, h, x = s[t], _[t], r[t]
													local p = x[0]
													if p then
														local W = #p / 3
														if W > 0 then
															P = {}
															local TD, FD = a, o
															for MD = 1, W, 1 do
																local W = (MD - 1) * 3
																local _D, BD = p[W + 3], p[W + 2]
																if _D == 3 then
																	TD = TD or {}
																	local tD = TD[BD]
																	if tD then
																	else
																		tD = { [6] = BD, [4] = K }
																		TD[BD] = tD
																	end
																	P[MD] = tD
																else
																	if _D == 0 then
																		P[MD] = K[BD]
																	else
																		if _D == 2 then
																			P[MD] = Y[BD]
																		else
																			if _D == 1 then
																				FD = FD or {}
																				local _D = FD[BD]
																				if _D then
																				else
																					_D =
																						{ [4] = K, [5] = p[W + 1], [6] = BD }
																					FD[BD] = _D
																				end
																				P[MD] = _D
																			else
																			end
																		end
																	end
																end
															end
															a, o = TD, FD
														else
														end
													else
													end
													p = x[-2]
													x[p] = P
													local P = h(J(x, 1, x[-1]))
													x[p] = nil
													K[Z] = P
												else
													K[F[t]][D[t]] = K[A[t]]
												end
											end
										end
									else
										if Q >= 63 then
											if Q == 64 then
												K[F[t]] = g
											else
												K[F[t]] = s[t]
											end
										else
											if Q == 62 then
												L, X, q = F[t], s[t], A[t]
												m, U = L + q - 1, L + X
												G = K[U]
												C = G.n
												b = X + C - 1
												G.n = b
												c(G, 1, C, X, G)
												c(K, L + 1, U - 1, 1, G)
												j = d(K[L](J(G, 1, G.n)))
												c(j, 1, q, L, K)
											else
												K[s[t]](K[A[t]], J(K[F[t]], 1, K[F[t]].n))
											end
										end
									end
								end
							else
								if Q < 43 then
									if Q < 39 then
										if Q >= 37 then
											if Q == 38 then
												L, X = s[t], K[F[t]]
												K[L + 1] = X
												K[L] = X[r[t]]
											else
												K[F[t]] = K[A[t]](K[s[t]])
											end
										elseif Q ~= 36 then
											if a then
												for P in I, a, nil do
													local j = a[P]
													if j then
														j[4] = j
														j[5] = K[P]
														j[6] = 5
														a[P] = nil
													end
												end
											end
											if o then
												for P, j in I, o, nil do
													local b = j[5]
													if o then
														j = o[P]
														if j then
															local Z, h = P + b - 1, z(b)
															c(K, P, Z, 1, h)
															j[4] = h
															j[6] = 1
															o[P] = nil
														end
													end
												end
											end
											return
										else
											if a then
												for P in I, a, nil do
													local j = a[P]
													if j then
														j[4] = j
														j[5] = K[P]
														j[6] = 5
														a[P] = nil
													end
												end
											end
											if o then
												for P, j in I, o, nil do
													local b = j[5]
													if o then
														j = o[P]
														if j then
															local Z, h = P + b - 1, z(b)
															c(K, P, Z, 1, h)
															j[4] = h
															j[6] = 1
															o[P] = nil
														end
													end
												end
											end
											return r[t]
										end
									else
										if Q >= 41 then
											if Q ~= 42 then
												K[A[t]] = K[F[t]]
											else
												K[s[t]](J(K[F[t]], 1, K[F[t]].n))
											end
										else
											if Q ~= 40 then
												K[A[t]] = not K[s[t]]
											else
												L = s[t]
												local P, j, b = H()
												if P then
													K[L] = j
													K[L + 1] = b
													t = F[t]
												else
													t = A[t]
												end
												X, q, m = P, j, b
											end
										end
									end
								else
									if Q < 47 then
										if Q >= 45 then
											if Q == 46 then
												K[F[t]] = d(K[s[t]]())
											else
												L = s[t]
												X, q, m = K[L], K[L + 1], K[L + 2]
												K[L] = X(q, m)
											end
										else
											if Q ~= 44 then
												t = if K[A[t]] ~= s[t] then F[t] else t
											else
												K[s[t]] = K[A[t]][K[F[t]]]
											end
										end
									else
										if Q >= 49 then
											if Q < 50 then
												t = if K[s[t]] then F[t] else A[t]
											else
												if Q == 51 then
													K[A[t]] = d(K[F[t]](D[t]))
												else
													K[F[t]] = K[A[t]] - K[s[t]]
												end
											end
										else
											if Q == 48 then
												K[s[t]] = _[t] .. K[A[t]]
											else
												X, L = (S(A[t], (u(S(g, (u(O(g, 29), 7))), 536870911)))), F[t] + 1
												for P = 1, s[t], 1 do
													X = u(S(X, (y(X, 13))), 536870911)
													X = S(X, (O(X, 13)))
													X = u(S(X, (y(X, 14))), 536870911)
													F[L] = S(F[L], (u(O(X, 0), 127)))
													A[L] = S(A[L], (u(O(X, 7), 127)))
													s[L] = S(s[L], (u(O(X, 14), 127)))
													M[L] = S(M[L], (u(O(X, 21), 127)))
													L = L + 1
												end
												M[t] = 11
											end
										end
									end
								end
							end
						else
							if Q < 17 then
								if Q < 8 then
									if Q >= 4 then
										if Q >= 6 then
											if Q ~= 7 then
												K[A[t]] = {}
											else
												K[A[t]] = K[F[t]] == D[t]
											end
										elseif Q == 5 then
											K[F[t]](D[t])
										else
											R[_[t]] = r[t]
										end
									else
										if Q >= 2 then
											if Q == 3 then
												local P, j, b = s[t], F[t], B[6]
												local Z = S(b[P], 231503553)
												b[P] = Z
												P, b = B[5], Z + 1
												Z = V(P, b)
												local B, h
												if Z < 128 then
													B, h = Z, b + 1
												else
													local x = V(P, b + 1)
													if x < 128 then
														B, h = Z - 128 + x * 128, b + 2
													else
														local p = V(P, b + 2)
														if p < 128 then
															B, h = Z - 128 + (x - 128) * 16384 + p * 128, b + 3
														else
															local W = V(P, b + 3)
															B, h =
																(Z - 128) * 2097152
																	+ (x - 128) * 128
																	+ (p - 128)
																	+ W % 128 * 16384
																	+ (W - W % 128) * 2097152,
																b + 4
														end
													end
												end
												b, Z = j * 16843009, h + B
												local x = Z - B % 4
												for B = h, x - 1, 4 do
													w(P, B, (S(l(P, B), b)))
												end
												for B = x, Z - 1, 1 do
													k(P, B, (S(V(P, B), j)))
												end
												s[t] = 164
												F[t] = 251
												A[t] = 229
												M[t] = 11
											else
												K[s[t]] = Y[F[t]]
											end
										else
											if Q == 1 then
												t = if K[F[t]] then s[t] else A[t]
											else
												if a then
													local B = A[t]
													local P = a[B]
													if P then
														P[4] = P
														P[5] = K[B]
														P[6] = 5
														a[B] = nil
													end
												end
											end
										end
									end
								else
									if Q < 12 then
										if Q < 10 then
											if Q ~= 9 then
												X, L = A[t], F[t] + 1
												for B = 1, s[t], 1 do
													X = u(S(X, (y(X, 13))), 536870911)
													X = S(X, (O(X, 13)))
													X = u(S(X, (y(X, 14))), 536870911)
													F[L] = S(F[L], (u(O(X, 0), 127)))
													A[L] = S(A[L], (u(O(X, 7), 127)))
													s[L] = S(s[L], (u(O(X, 14), 127)))
													M[L] = S(M[L], (u(O(X, 21), 127)))
													L = L + 1
												end
												M[t] = 11
											else
												K[A[t]] = K[s[t]] .. K[F[t]]
											end
										else
											if Q == 11 then
											else
												L, X, q, m =
													s[t], A[t], F[t], S(g, u(O(g, 14), 262143), (u(O(g, 28), 15)))
												U = X < 2097152 and 7 or 14
												G, C = u(X, y(1, U) - 1), O(X, U)
												M[t] = S(C, 65, (u(O(m, 21), 127)))
												A[t] = S(G, 57, (u(O(m, 7), 127)))
												s[t] = S(L, 76, (u(O(m, 14), 127)))
												F[t] = S(q, 19, (u(m, 127)))
												t = t - 1
											end
										end
									else
										if Q >= 14 then
											if Q >= 15 then
												if Q ~= 16 then
													g = K[A[t]]
												else
													if a then
														local M = F[t]
														local B = a[M]
														if B then
															B[4] = B
															B[5] = K[M]
															B[6] = 5
															a[M] = nil
														end
														M = s[t]
														B = a[M]
														if B then
															B[4] = B
															B[5] = K[M]
															B[6] = 5
															a[M] = nil
														end
													end
												end
											else
												K[A[t]] = K[F[t]][D[t]]
											end
										else
											if Q ~= 13 then
												K[A[t]] = R[_[t]][D[t]]
											else
												K[F[t]] = K[A[t]](D[t])
											end
										end
									end
								end
							else
								if Q < 26 then
									if Q < 21 then
										if Q >= 19 then
											if Q ~= 20 then
												K[A[t]] = d(K[F[t]](K[s[t]]))
											else
												n, L, X = { [5] = e, [9] = E, [7] = n, [8] = v, [6] = H }, s[t], N(f)
												X(T, K[L], K[L + 1], K[L + 2])
												e = F[t]
												t, H = A[t], X
											end
										else
											if Q == 18 then
												if a then
													for T in I, a, nil do
														local M = a[T]
														if M then
															M[4] = M
															M[5] = K[T]
															M[6] = 5
															a[T] = nil
														end
													end
												end
												if o then
													for T, M in I, o, nil do
														local B = M[5]
														if o then
															M = o[T]
															if M then
																local P, E = T + B - 1, z(B)
																c(K, T, P, 1, E)
																M[4] = E
																M[6] = 1
																o[T] = nil
															end
														end
													end
												end
												return K[A[t]]
											else
												L, X, q = A[t], s[t], F[t]
												m, U, G = L + q - 1, L + X, d(K[L](J(K, L + 1, L + X)))
												c(G, 1, q, L, K)
											end
										end
									else
										if Q >= 23 then
											if Q < 24 then
												K[F[t]] = K[A[t]] ~= s[t]
											else
												if Q == 25 then
													L = F[t]
													X, q, m, U = K[L], K[L + 1], K[L + 2], K[L + 3]
													K[L] = X(q, m, U)
												else
													L = Y[s[t]]
													K[F[t]] = L[4][L[6]]
												end
											end
										else
											if Q == 22 then
												L = Y[s[t]]
												L[4][L[6]] = K[F[t]]
											else
												K[F[t]] = Y[s[t]][r[t]]
											end
										end
									end
								else
									if Q >= 30 then
										if Q < 32 then
											if Q == 31 then
												L = A[t]
												K[L], K[L + 1] = D[t], _[t]
											else
												K[A[t]](K[s[t]], K[F[t]])
											end
										else
											if Q >= 33 then
												if Q == 34 then
													K[s[t]](K[A[t]])
												else
													t = if K[s[t]] ~= K[A[t]] then F[t] else t
												end
											else
												t = s[t]
											end
										end
									else
										if Q >= 28 then
											if Q ~= 29 then
												t = if K[A[t]] ~= _[t] then s[t] else t
											else
												K[F[t]][r[t]] = D[t]
											end
										else
											if Q == 27 then
												t = if s[t] <= K[F[t]] then t else A[t]
											else
												L, X, q = A[t], s[t], F[t]
												m = K[L]
												c(K, L + 1, L + X, q + 1, m)
											end
										end
									end
								end
							end
						end
						t = t + 1
					end
				end
			end
		end
	end,
	SJ = function(T, F, M, _, B, t, Q)
		if Q <= 46 then
			local r = T[64](_, 1 + t)
			return 128 > r and 115 or 166, t, F, r
		elseif Q <= 47 then
			local Q = 1 + F
			local F = T[64](_, Q)
			return 128 <= F and 162 or 211, Q, F, M
		else
			local F = T[64](B, 1)
			return 128 <= F and 122 or 0, t, F, M
		end
	end,
	DD = function(T, F, M, _, B, t, Q)
		if F <= 20 then
			local F, r, D = T[64](B, 3 + t), 2097152 * (_ - 128), 128 * (M - 128)
			local T = Q - 128 + (r + (D + (F % 128 * 16384 + 2097152 * (F - F % 128))))
			return 28, 4 + t, T
		else
			local T = _ - 128
			local F = 16384 * (M - 128) + 128 * Q + T
			return 28, t + 3, F
		end
	end,
	[29] = pairs,
	iJ = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v, j, m)
		if E <= 89 then
			if E <= 88 then
				T[42](B, j, (T[8](D, T[72](r, j + s), T.YD[Q])))
				return 206, P, s, _, T.iD[Q], m, M, v, t, B, D, A, j, F
			else
				local q = m - 128
				local n, H = (M - 128) * 16384 + (r * 128 + q), 3 + _
				return 108, P, s, _, Q, n, M, v, t, B, D, A, j, F
			end
		elseif E <= 90 then
			local r = _ - 128
			local E = 128 * m + r
			return 3, P, 2 + s, E, Q, m, M, v, t, B, D, A, j, F
		else
			local F, M, B, t = T[63], (Q + 247) % 256, T[67](_), _ - _ % 4
			local T, r = t - 1, 4 + 0
			return 106, { nil, r, 0 - r, T + 0, P }, s, _, Q, m, M, 247, F, 121, 103, B, 4160223223, t
		end
	end,
	[10086] = function(T, T, T)
		return function(T, T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			local t = T[5]
			return function()
				local T = CheckRace()
				if T == " V3" then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Done V3", ShowTime = 5 })
					wait(5)
					return
				end
				if game.PlaceId ~= getgenv().CheckPlaceId2 then
					game:GetService("ReplicatedStorage").Remotes.CommF_
						:InvokeServer(unpack({ [1] = "TravelDressrosa" }))
					return
				end
				if T == " V1" then
					if M.Data.Beli.Value < 500000 then
						F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Beli >= 500k", ShowTime = 5 })
						wait(5)
						return
					end
					if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "2")
					elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
						if DetectItemPlr("Flower 1") then
							if DetectItemPlr("Flower 2") then
								if not (DetectItemPlr("Flower 3")) then
									local Q = DetectMob("Swan Pirate")
									if Q then
										while true do
											task.wait()
											sizepart(Q)
											BringMob(Q)
											UsedualFlock()
											ClickM1(Q)
											if Settings["Select Weapon"] == "Blox Fruit" then
												toTarget(
													CFrame.new(Q.HumanoidRootPart.Position)
														* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
												)
											else
												toTarget(CFrame.new(Q.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
											end
											local r = IsMobAlive(Q)
											if if r then not Settings["Auto Upgrade Race V2-V3"] else not r then
												break
											end
										end
									else
										local Q = "Swan Pirate"
										if typeof(Q) == "table" then
											if #_[4][_[6]] >= 11 then
												_[4][_[6]] = {}
												return
											end
											local r = DetectPartSpawnMob(DetectNameTablePart(Q))
											if r then
												table.insert(_[4][_[6]], DetectNameTablePart(Q))
												while true do
													wait()
													toTarget(r.CFrame * CFrame.new(0, 60, 0))
													local _, D = r.Position, M.Character.HumanoidRootPart
													if
														(_ - D.Position).Magnitude <= 100
														or DetectMob(Q)
														or not Settings["Auto Upgrade Race V2-V3"]
													then
														break
													end
												end
												wait(1)
											end
										else
											local _ = DetectPartSpawnMob(Q, true)
											if _ then
												Instance.new("IntValue", _).Name = "Ignored"
												while true do
													wait()
													toTarget(_.CFrame * CFrame.new(0, 60, 0))
													local r, D = _.Position, M.Character.HumanoidRootPart
													if
														(r - D.Position).Magnitude <= 100
														or DetectMob(Q)
														or not Settings["Auto Upgrade Race V2-V3"]
													then
														break
													end
												end
												wait(1)
											else
												DeleteIgnoredMobSpawn()
											end
										end
									end
								end
							else
								TweenToFlower(game:GetService("Workspace").Flower2)
							end
						else
							TweenToFlower(game:GetService("Workspace").Flower1)
						end
					elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
						if
							(
								CFrame.new(-2777.6001, 72.9661407, -3571.42285).Position
								- M.Character.HumanoidRootPart.Position
							).Magnitude < 8
						then
							toTarget(CFrame.new(-2777.6001, 72.9661407, -3571.42285))
						else
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Alchemist", "3")
						end
					else
						AutoQuestBarito()
					end
				else
					local _ = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
					if _ == 0 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
						return
					elseif _ == 2 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
						return
					elseif _ == -1 then
						F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Beli >= 2m", ShowTime = 5 })
						wait(5)
						return
					end
					_ = game:GetService("Players").LocalPlayer.Data.Race.Value .. T
					if _ == "Human V2" then
						local T = table.find(BlBossHuman, "Jeremy")
						local Q, r = if T then not T else CheckNameBoss("Jeremy")
						if Q then
							r = Q
						else
							T = table.find(BlBossHuman, "Orbitus")
							r = if T then not T else CheckNameBoss("Orbitus")
						end
						Q = nil
						if r then
							Q = r
						else
							T = table.find(BlBossHuman, "Diamond")
							Q = if T then not T else CheckNameBoss("Diamond")
						end
						if Q then
							r = CheckNameBoss(Q.Name)
							if r then
								repeat
									task.wait()
									sizepart(r)
									UsedualFlock()
									ClickM1(r)
									if Settings["Select Weapon"] == "Blox Fruit" then
										toTarget(
											CFrame.new(r.HumanoidRootPart.Position)
												* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
										)
									else
										toTarget(CFrame.new(r.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									end
								until not IsMobAlive(r)
								if not (table.find(BlBossHuman, Q.Name)) then
									table.insert(BlBossHuman, Q.Name)
								end
							end
						else
							F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Waiting Boss Spawn", ShowTime = 5 })
							wait(5)
						end
					elseif _ == "Mink V2" then
						AutoMinkV2()
					elseif _ == "Cyborg V2" then
						if not (CheckFruitplr()) then
							if TakeFruitInventory(true) then
								game:GetService("ReplicatedStorage").Remotes.CommF_
									:InvokeServer("LoadFruit", TakeFruitInventory(true))
							end
						end
					elseif _ == "Fishman V2" then
						AutoFishV2()
					elseif _ == "Skypiea V2" then
						local T = DetectPlayerAngel()
						if T then
							table.insert(B, T.Name)
							local F = tick()
							repeat
								wait()
								spawn(function()
									if
										game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible
									then
										game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
									end
								end)
								spawn(function()
									getgenv().AimPos = CFrame.new(
										T.Character.HumanoidRootPart.CFrame.p,
										T.Character.HumanoidRootPart.Position
											+ T.Character.HumanoidRootPart.Velocity / 1.2
									)
									if M:DistanceFromCharacter(T.Character.HumanoidRootPart.Position) < 50 then
										M.Character.HumanoidRootPart.CFrame = T.Character.HumanoidRootPart.CFrame
											* CFrame.new(0, 0, 3)
									else
										toTarget(T.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
									end
								end)
								spawn(function()
									if M:DistanceFromCharacter(T.Character.HumanoidRootPart.Position) < 50 then
										AutoAllSkill(true)
									end
								end)
							until tick() - F >= 70
								or not T.Character
								or not T.Character.Parent
								or T.Character.Humanoid.Health == 0
								or CheckSafezone(T.Character)
								or CheckPlayercantAttack(T.Character)
								or not Settings["Auto Upgrade Race V2-V3"]
						else
							HopServer()
							wait(5)
						end
					elseif _ == "Ghoul V2" then
						local T = DetectPlayerGhoul()
						if T then
							table.insert(t, T.Name)
							local F = tick()
							repeat
								wait()
								spawn(function()
									if
										game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible
									then
										game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
									end
								end)
								spawn(function()
									getgenv().AimPos = CFrame.new(
										T.Character.HumanoidRootPart.CFrame.p,
										T.Character.HumanoidRootPart.Position
											+ T.Character.HumanoidRootPart.Velocity / 1.2
									)
									if M:DistanceFromCharacter(T.Character.HumanoidRootPart.Position) < 50 then
										M.Character.HumanoidRootPart.CFrame = T.Character.HumanoidRootPart.CFrame
											* CFrame.new(0, 0, 3)
									else
										toTarget(T.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
									end
								end)
								spawn(function()
									if M:DistanceFromCharacter(T.Character.HumanoidRootPart.Position) < 50 then
										AutoAllSkill(true)
									end
								end)
							until tick() - F >= 70
								or not T.Character
								or not T.Character.Parent
								or T.Character.Humanoid.Health == 0
								or CheckSafezone(T.Character)
								or CheckPlayercantAttack(T.Character)
								or not Settings["Auto Upgrade Race V2-V3"]
						else
							HopServer()
							wait(5)
						end
					end
				end
			end
		end
	end,
	Q = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v, j)
		if s <= 36 then
			if s <= 35 then
				local m = M - 128 + E * 128
				return 119, t, F, r, 2 + Q, D, v, A, m, P
			else
				local E = A - 128
				local m = 128 * _ + E
				return 68, t, F + 2, r, Q, D, v, m, M, P
			end
		elseif s <= 37 then
			local _, E, m = T[72](B, Q), Q + 4, 1 + 0
			return 15, { t, nil, 1 - m, _ + 0, m }, F, r, E, 1, {}, A, M, P
		elseif s <= 38 then
			local T = P - 128 + j * 128
			return 74, t, F, r, Q + 2, D, v, A, M, T
		else
			local T = r - 128
			local _ = 16384 * (Q - 128) + (T + D * 128)
			return 91, t, F + 3, _, Q, D, v, A, M, P
		end
	end,
	[4645] = function(T, T, T, T)
		return function(T)
			return function()
				local T = if Settings["Kill All Boss"]
					then CheckNameBoss(TableBoss())
					else CheckNameBoss(Settings["Select Boss"])
				if T then
					while true do
						wait()
						sizepart(T)
						if Settings["Select Weapon"] == "Blox Fruit" then
							toTarget(
								CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0)
							)
						else
							toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
						end
						ClickM1(T)
						UsedualFlock()
						local F = IsMobAlive(T)
						if if F then not Settings["Kill Boss"] else not F then
							break
						end
					end
				elseif Settings["Hop Server Find Boss"] then
					if not (BossSpawn(Settings["Kill All Boss"] and TableBoss() or Settings["Select Boss"])) then
						HopServer()
						wait(5)
					end
				end
			end
		end
	end,
	[86] = function(T, T, T, T, T)
		return function(T, T)
			local F = T[1]
			local M = T[2]
			return function(T)
				if typeof(T) == "table" then
					if #F[4][F[6]] >= #T then
						F[4][F[6]] = {}
						return
					end
					local F = DetectPartSpawnMob(DetectNameTablePart(T))
					if F then
						toTarget(F.CFrame * CFrame.new(0, 60, 0))
						wait(0.5)
					end
				else
					wait(0.5)
					local F = DetectPartSpawnMob(T, true)
					if F then
						if (F.Position - M.Character.HumanoidRootPart.Position).Magnitude <= 100 or DetectMob(T) then
							Instance.new("IntValue", F).Name = "Ignored"
						end
						toTarget(F.CFrame * CFrame.new(0, 60, 0))
					else
						DeleteIgnoredMobSpawn()
					end
				end
			end
		end
	end,
	[91] = next,
	[5998] = function(T, T, T)
		return function(T, T, F, F)
			return function()
				local F = DetectIsland()
				if F then
					local M = Instance.new("IntValue", F)
					M.Name = "Ignored"
					if
						not (
							pcall(
								CreateEspLabel,
								F:GetAttribute("CFrame").Position,
								Color3.fromRGB(255, 255, 255),
								function(_)
									local B, t = F.Name, " (" .. math.round(T[1]:DistanceFromCharacter(_)) .. ")"
									return B .. t
								end,
								function()
									return F.Parent and Settings["ESP Island"]
								end,
								function()
									if M.Parent then
										M:Destroy()
									end
								end
							)
						)
					then
						M:Destroy()
					end
				end
			end
		end
	end,
	[6455] = function(T, T, T, T)
		return function(T, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				local T = ipairs
				for B, t in T(F) do
					while _G.autoDrive and task.wait() do
						local T = checkboatFind()
						if not T then
							return
						end
						B = M(T, t)
						if (T.PrimaryPart.Position - t).Magnitude < 10 then
							T.PrimaryPart.ThrottleFloat = 0
							T.PrimaryPart.Throttle = 0
							break
						end
						spawn(function()
							T.VehicleSeat.MaxSpeed = Settings["Speed Boat Auto Drive"] or 300
							NoclipBoat(T)
						end)
						if math.abs(B) > 5 then
							_(T, t)
							T.PrimaryPart.ThrottleFloat = 0
							T.PrimaryPart.Throttle = 0
						else
							T.PrimaryPart.ThrottleFloat = 1
							T.PrimaryPart.Throttle = 1
						end
					end
				end
			end
		end
	end,
	[126] = getfenv,
	pJ = function(T, F, M, _, B, t, Q, r)
		if F <= 99 then
			local D, P, P = 1 + M, 0, (103 + (187 + B) % 256 * 121) % 256
			T[22](T.pD, 0, (T[8](P, T[64](Q, 0 + D), 187)))
			return 198, T[64](T.pD, r), r, Q, t
		elseif F <= 100 then
			local F = T[64](Q, 2 + M)
			if F < 128 then
				return 89, B, r, F, t
			else
				return 44, B, r, Q, F
			end
		else
			local F, M, D, P = T[64](Q, 3 + B), (r - 128) * 2097152, (_ - 128) * 128, t - 128
			local T, _ = 16384 * (F % 128) + 2097152 * (F - F % 128) + P + (M + D), 4 + B
			return 95, B, T, Q, t
		end
	end,
	[5952] = function(T, F, F, F)
		return function(F, M)
			local M = F[1]
			local _ = F[2]
			return function(F)
				if DaBringMob then
					delay(0.15, function()
						getgenv().DaBringMob = false
					end)
					return
				end
				if
					M[4][M[6]]
					and (_.Character.HumanoidRootPart.Position - F.HumanoidRootPart.Position).Magnitude <= 50
				then
					local _, B = pairs, T[83](game:GetService("Workspace").Enemies:GetChildren())
					for t, Q in _(T:cD(B)) do
						if Q ~= F then
							if not (Q:FindFirstChild("Ignored")) then
								if IsMobAlive(Q) then
									if isnetworkowner2(Q.HumanoidRootPart) then
										t = (Q.HumanoidRootPart.Position - M[4][M[6]].Position).Magnitude
										if t <= 350 then
											sizepart(Q)
											Q.HumanoidRootPart.CFrame = M[4][M[6]]
												* CFrame.new(0, math.random(0, 2), math.random(0, 2))
											getgenv().DaBringMob = true
										end
									end
								end
							end
						end
					end
				end
			end
		end
	end,
	[3574] = function(T, T, T, T, T, T)
		return function(T, T)
			return function(T)
				local F = T:FindFirstChild("HumanoidRootPart")
				return F ~= nil and F.Position.Y < -10000
			end
		end
	end,
	xD = function(T, F, M, _, B, t, Q, r)
		if _ <= 1 then
			if _ <= 0 then
				local D = T[64](B, 3 + F)
				local P, s, A, E = 2097152 * (M - 128), (r - 128) * 128, t - 128, D % 128 * 16384
				local v = (D - D % 128) * 2097152 + (P + A + (E + s))
				return 1, 4 + F, v, r
			else
				T[31] = B
				return 16, T:_D(Q, F, 254)(2811996003, 2577272236, nil, T.t), F, r
			end
		elseif _ <= 2 then
			local T = r - 128 + 128 * t
			return 28, B, 2 + F, T
		else
			local T = M - 128
			local M = 128 * B + T
			return 1, F + 2, M, r
		end
	end,
	[66] = string.rep,
	P = function(T, F, M, _, B, t)
		local Q = T[64](B, M + 3)
		local T, r, D, P, s = (F - 128) * 2097152, 128 * (t - 128), _ - 128, Q % 128 * 16384, Q % 128
		B = (Q - s) * 2097152
		s = T + D + (B + r) + P
		return 80, M + 4, s
	end,
	[5959] = function(T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				if game.PlaceId ~= getgenv().CheckPlaceId2 then
					game:GetService("ReplicatedStorage").Remotes.CommF_
						:InvokeServer(unpack({ [1] = "TravelDressrosa" }))
					return
				end
				if
					game:GetService("Players").LocalPlayer.Data.Race.Value == "Ghoul"
					or game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "BuyCheck", 4, true) == 2
					or game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Change", 4, true) == 1
				then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Plz Turn Off", ShowTime = 5 })
					wait(5)
					return
				end
				if not (CheckCountItem("Ectoplasm", 100)) then
					local T = { "Ship Deckhand", "Ship Steward", "Ship Officer", "Ship Engineer" }
					local B = DetectMob(T)
					if B then
						while true do
							task.wait()
							sizepart(B)
							BringMob(B)
							UsedualFlock()
							ClickM1(B)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(B.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							end
							local t = IsMobAlive(B)
							if if t then not Settings["Auto Get Ghoul"] else not t then
								break
							end
						end
					elseif typeof(T) == "table" then
						if #M[4][M[6]] >= #T then
							M[4][M[6]] = {}
							return
						end
						local B = DetectPartSpawnMob(DetectNameTablePart(T))
						if B then
							table.insert(M[4][M[6]], DetectNameTablePart(T))
							while true do
								wait()
								toTarget(B.CFrame * CFrame.new(0, 60, 0))
								local M, t = B.Position, _.Character.HumanoidRootPart
								if
									(M - t.Position).Magnitude <= 100
									or DetectMob(T)
									or not Settings["Auto Get Ghoul"]
								then
									break
								end
							end
							wait(1)
						end
					else
						local M = DetectPartSpawnMob(T, true)
						if M then
							Instance.new("IntValue", M).Name = "Ignored"
							while true do
								wait()
								toTarget(M.CFrame * CFrame.new(0, 60, 0))
								local B, t = M.Position, _.Character.HumanoidRootPart
								if
									(B - t.Position).Magnitude <= 100
									or DetectMob(T)
									or not Settings["Auto Get Ghoul"]
								then
									break
								end
							end
							wait(1)
						else
							DeleteIgnoredMobSpawn()
						end
					end
					return
				end
				if DetectItemPlr("Hellfire Torch") then
					if
						(CFrame.new(
							918.615234,
							122.202454,
							33454.3789,
							-0.999998808,
							0,
							0.00172644004,
							0,
							1,
							0,
							-0.00172644004,
							0,
							-0.999998808
						).Position - _.Character.HumanoidRootPart.Position).Magnitude <= 8
					then
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "Ectoplasm", [2] = "BuyCheck", [3] = 4 }))
						v352 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 4)
					else
						toTarget(
							CFrame.new(
								918.615234,
								122.202454,
								33454.3789,
								-0.999998808,
								0,
								0.00172644004,
								0,
								1,
								0,
								-0.00172644004,
								0,
								-0.999998808
							)
						)
					end
				else
					local T = CheckNameBoss("Cursed Captain")
					if T then
						while true do
							task.wait()
							sizepart(T)
							UsedualFlock()
							ClickM1(T)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(T.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							end
							local M = IsMobAlive(T)
							if if M then not Settings["Auto Get Ghoul"] else not M then
								break
							end
						end
						wait(5)
					else
						if Settings["Hop Server Get Ghoul"] then
							SpecialHop("Cursed Captain")
						end
						F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Wating Boss Spawn", ShowTime = 5 })
						wait(5)
					end
				end
			end
		end
	end,
	[9949] = function(T, T, T, T)
		return function(T, T, F, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			local t = T[5]
			return function()
				local T, Q =
					QuestDojoTrainer(),
					CFrame.new(5868.453125, 1207.7784423828125, 870.819580078125) * CFrame.new(0, 4, -2)
				if getgenv().QuestTrainer then
					if getgenv().QuestTrainer.BeltName == "White" and getgenv().QuestTrainer.CountKillMob < 20 then
						SaveSettings("QuestDojo", true)
						local r = _()
						local _ = GetNameDoubleQuest() or typeof(r) == "Instance" and r.Text or ""
						if r then
							local r = DetectMob(_)
							if r then
								while true do
									task.wait()
									sizepart(r)
									BringMob(r)
									UsedualFlock()
									ClickM1(r)
									if
										game:GetService("Players").LocalPlayer.PlayerGui.TransformationHUD.ImageLabel.Visible
										and (
											Settings["Auto Finish Train Quest"]
											or Settings["Auto Finish Train Draco Quest"]
										)
									then
										toTarget(CFrame.new(r.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									elseif Settings["Select Weapon"] == "Blox Fruit" then
										toTarget(
											CFrame.new(r.HumanoidRootPart.Position)
												* CFrame.new(-7, getgenv().YPosFruit, 0)
										)
									else
										toTarget(CFrame.new(r.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									end
									local D = IsMobAlive(r)
									if if D then not Settings["Auto Quest Dojo Trainer"] else not D then
										break
									end
								end
								if getgenv().QuestTrainer then
									if getgenv().QuestTrainer.CountKillMob then
										getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
									end
								end
							else
								local r = DetectPartSpawnMob(_, true)
								if r then
									Instance.new("IntValue", r).Name = "Ignored"
									while true do
										task.wait()
										toTarget(r.CFrame * CFrame.new(0, 60, 0))
										local D, P = r.Position, F.Character.HumanoidRootPart
										if
											(D - P.Position).Magnitude <= 100
											or DetectMob(_)
											or not Settings["Auto Quest Dojo Trainer"]
										then
											break
										end
									end
									wait(1)
								else
									DeleteIgnoredMobSpawn()
								end
							end
						else
							TakeQuestLevel()
						end
					elseif getgenv().QuestTrainer.BeltName == "White" and getgenv().QuestTrainer.CountKillMob >= 20 then
						SaveSettings("QuestDojo", false)
						getgenv().QuestTrainer = nil
					elseif getgenv().QuestTrainer.BeltName == "Yellow" and getgenv().QuestTrainer.CountKillMob < 5 then
						SaveSettings("QuestDojo", true)
						local _, r = DetectQuestSeaDragon(), checkboat()
						if _ then
							repeat
								task.wait()
								TeleportSeaEvents(_)
								local D = _:FindFirstChild("HumanoidRootPart") or _:FindFirstChild("Engine")
								getgenv().AimPos = CFrame.new(D.Position.X, 40, D.Position.Z)
								if _:FindFirstChildWhichIsA("Humanoid") then
									UsedualFlock()
									ClickM1(_, true)
								elseif F:DistanceFromCharacter(D.Position) < 400 then
									AutoAllSkill()
								end
							until (if _ then not _.Parent else not _)
								or _:FindFirstChildWhichIsA("Humanoid") and _.Humanoid.Health <= 0
								or _:FindFirstChild("Health") and _.Health.Value <= 0
								or not Settings["Auto Quest Dojo Trainer"]
							if getgenv().QuestTrainer then
								if getgenv().QuestTrainer.CountKillMob then
									getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
								end
							end
						elseif not r then
							local _ = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
							if (_.Position - F.Character.HumanoidRootPart.Position).Magnitude > 8 then
								toTarget(_)
							else
								game:GetService("ReplicatedStorage").Remotes.CommF_
									:InvokeServer("BuyBoat", "PirateBrigade")
							end
						else
							task.spawn(function()
								NoclipBoat(r)
							end)
							local _ = DecectPartRoughSea()
							if _ then
								wait(1)
								B[4][B[6]] = if B[4][B[6]] == 0 then 7000 else 0
								Instance.new("IntValue", _).Name = "Ignored"
								wait(0.5)
							end
							getgenv().RoughSea = B[4][B[6]]
							_ = CFrame.new(-32975.9921875, r.WorldPivot.Y, 25963.7109375)
								* CFrame.new(0, r.WorldPivot.Y, 0 + RoughSea)
							if F.Character.Humanoid.Sit then
								manageTween(r.VehicleSeat, _, 150, "TweenBoat")
							else
								toTarget(r.VehicleSeat.CFrame)
							end
						end
					elseif getgenv().QuestTrainer.BeltName == "Yellow" and getgenv().QuestTrainer.CountKillMob >= 5 then
						SaveSettings("QuestDojo", false)
						getgenv().QuestTrainer = nil
					elseif getgenv().QuestTrainer.BeltName == "Purple" and getgenv().QuestTrainer.CountKillMob < 3 then
						SaveSettings("QuestDojo", true)
						local _ = DetectEliteHunter()
						if _ then
							StackFarm = false
							if os.time() - (EliteQuestAt or 0) > 180 then
								EliteQuestAt = os.time()
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
							end
							while true do
								task.wait()
								sizepart(_)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(_.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								ClickM1(_)
								UsedualFlock()
								local r = IsMobAlive(_)
								if if r then not Settings["Auto Quest Dojo Trainer"] else not r then
									break
								end
							end
							if getgenv().QuestTrainer then
								if getgenv().QuestTrainer.CountKillMob then
									getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
								end
							end
							return
						end
					elseif getgenv().QuestTrainer.BeltName == "Purple" and getgenv().QuestTrainer.CountKillMob >= 3 then
						SaveSettings("QuestDojo", false)
						getgenv().QuestTrainer = nil
					elseif
						getgenv().QuestTrainer.BeltName == "Green" and getgenv().QuestTrainer.CountKillMob == 300
					then
						SaveSettings("QuestDojo", true)
						if
							game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible
							and tonumber(
									game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.TextLabel.Text
								)
								== 6
						then
							local _ = tick()
							while true do
								wait()
								local r, D = tick() - _, getgenv
								if
									r >= D().QuestTrainer.Progress
									or not game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible
									or not Settings["Auto Quest Dojo Trainer"]
								then
									break
								end
							end
							getgenv().QuestTrainer = nil
							SaveSettings("QuestDojo", false)
						else
							local _ = checkboat()
							if not _ then
								local r = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
								if (r.Position - F.Character.HumanoidRootPart.Position).Magnitude > 8 then
									toTarget(r)
								else
									game:GetService("ReplicatedStorage").Remotes.CommF_
										:InvokeServer("BuyBoat", "PirateBrigade")
								end
							else
								task.spawn(function()
									NoclipBoat(_)
								end)
								local r = DecectPartRoughSea()
								if r then
									wait(1)
									B[4][B[6]] = if B[4][B[6]] == 0 then 7000 else 0
									Instance.new("IntValue", r).Name = "Ignored"
									wait(0.5)
								end
								getgenv().RoughSea = B[4][B[6]]
								r = CFrame.new(-32975.9921875, _.WorldPivot.Y, 25963.7109375)
									* CFrame.new(0, _.WorldPivot.Y, 0 + RoughSea)
								if F.Character.Humanoid.Sit then
									manageTween(_.VehicleSeat, r, 150, "TweenBoat")
								else
									toTarget(_.VehicleSeat.CFrame)
								end
							end
						end
					elseif getgenv().QuestTrainer.BeltName == "Red" and getgenv().QuestTrainer.CountKillMob == 0 then
						SaveSettings("QuestDojo", true)
						local _ = workspace:FindFirstChild("SeaBeasts")
						local r
						for D, D in ipairs(_ and _:GetChildren() or {}) do
							if D.Name == "SeaBeast1" then
								if IsMobAlive(D) then
									r = D
									break
								end
							end
						end
						local D, P = CheckNameBoss("Terrorshark"), checkboat()
						_ = not D
						local s = if D
							then _
							else r and F:DistanceFromCharacter(r.HumanoidRootPart.Position) < 2000 and r
								or DetectSeaEvents(true)
						if D then
							t.AvoidThreat = nil
							t.AvoidTarget = nil
						elseif s and P and t.AvoidThreat ~= s then
							local r = s:FindFirstChild("HumanoidRootPart") or s:FindFirstChild("Engine")
							if r then
								local A = Vector3.new(
									P.VehicleSeat.Position.X - r.Position.X,
									0,
									P.VehicleSeat.Position.Z - r.Position.Z
								)
								t.AvoidTarget = CFrame.new(
									P.VehicleSeat.Position + (A.Magnitude > 1 and A.Unit or Vector3.new(1, 0, 0)) * 2500
								)
								t.AvoidThreat = s
							end
						elseif t.AvoidThreat then
							local r = t.AvoidThreat.Parent
							local A = if r
								then t.AvoidThreat:FindFirstChild("Health") and t.AvoidThreat.Health.Value <= 0
								else not r
							if A then
								t.AvoidThreat = nil
								t.AvoidTarget = nil
							elseif t.AvoidThreat:FindFirstChildWhichIsA("Humanoid") then
								if t.AvoidThreat:FindFirstChildWhichIsA("Humanoid").Health <= 0 then
									t.AvoidThreat = nil
									t.AvoidTarget = nil
								end
							end
						end
						if D then
							repeat
								task.wait()
								TeleportSeaEvents(D)
								s = D:FindFirstChild("HumanoidRootPart")
								getgenv().AimPos = CFrame.new(s.Position.X, 40, s.Position.Z)
								if D:FindFirstChildWhichIsA("Humanoid") then
									UsedualFlock()
									ClickM1(D, true)
								elseif F:DistanceFromCharacter(s.Position) < 400 then
									AutoAllSkill()
								end
							until (if D then not D.Parent else _)
								or D.Humanoid.Health <= 0
								or not Settings["Auto Quest Dojo Trainer"]
							getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
						elseif P then
							local _ = t.AvoidTarget
							local r = if _ then not _ else DecectPartRoughSea()
							if r then
								wait(1)
								B[4][B[6]] = if B[4][B[6]] == 0 then 7000 else 0
								Instance.new("IntValue", r).Name = "Ignored"
								wait(0.5)
							end
							getgenv().RoughSea = B[4][B[6]]
							_ = t.AvoidTarget
								or CFrame.new(-32975.9921875, P.WorldPivot.Y, 25963.7109375)
									* CFrame.new(0, P.WorldPivot.Y, 0 + RoughSea)
							if F.Character.Humanoid.Sit then
								manageTween(P.VehicleSeat, _, 150, "TweenBoat")
							else
								toTarget(P.VehicleSeat.CFrame)
							end
						else
							local _ = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
							if (_.Position - F.Character.HumanoidRootPart.Position).Magnitude > 8 then
								toTarget(_)
							else
								game:GetService("ReplicatedStorage").Remotes.CommF_
									:InvokeServer("BuyBoat", "PirateBrigade")
							end
						end
					elseif getgenv().QuestTrainer.BeltName == "Red" then
						if getgenv().QuestTrainer.CountKillMob > 0 then
							SaveSettings("QuestDojo", false)
							getgenv().QuestTrainer = nil
						end
					end
				elseif F:DistanceFromCharacter(Q.Position) > 8 then
					toTarget(Q)
				elseif T then
					if T.Quest.Progress >= T.Quest.Goal then
						game:GetService("ReplicatedStorage")
							:WaitForChild("Modules")
							:WaitForChild("Net")
							:WaitForChild("RF/InteractDragonQuest")
							:InvokeServer(unpack({ [1] = { NPC = "Dojo Trainer", Command = "ClaimQuest" } }))
						wait(1)
						return
					end
					if T.Quest.BeltName == "White" then
						getgenv().QuestTrainer = { BeltName = "White", CountKillMob = 0 }
					elseif T.Quest.BeltName == "Yellow" then
						getgenv().QuestTrainer = { BeltName = "Yellow", CountKillMob = 0 }
					elseif T.Quest.BeltName == "Green" then
						local F, _ = getgenv(), { BeltName = "Green", CountKillMob = 300 }
						_.Progress, F.QuestTrainer = T.Quest.Progress, _
					elseif T.Quest.BeltName == "Purple" then
						getgenv().QuestTrainer = { BeltName = "Purple", CountKillMob = 0 }
					elseif T.Quest.BeltName == "Red" then
						getgenv().QuestTrainer = { BeltName = "Red", CountKillMob = 0 }
					else
						M[4][M[6]].CreateNoti({
							Title = "Banana Cat Hub",
							Desc = "That's enough training for today... Come back tomorrow and we can continue.\10 or dont support Belt Currently",
							ShowTime = 5,
						})
						wait(5)
						return
					end
				end
			end
		end
	end,
	[3348] = function(T, T, T, T, T)
		return function(T, F)
			local F = T[1]
			return function()
				local T = GetNearestChest()
				if T then
					local M
					repeat
						task.wait()
						if
							(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - T.Position).Magnitude <= 5
						then
							if M then
								if tick() - M >= 5 then
									Instance.new("IntValue", T).Name = "Ignored"
									wait(0.5)
								end
							else
								M = tick()
							end
							local M, _ = game, game
							M:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, _)
							wait()
							_, M = game, game
							_:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, M)
							TweenManager.CancelCurrent()
						else
						end
						toTarget(T.CFrame, true)
					until (if T then not T.Parent else not T)
						or not Settings["Auto Upgrade Race V2-V3"]
						or T:GetAttribute("IsDisabled")
						or T:FindFirstChild("Ignored")
						or not T:FindFirstChild("TouchInterest")
				else
					local T = PathFindChest()
					if T then
						toTarget(T.Part.CFrame)
						if
							(T.Part.Position - F.Character.HumanoidRootPart.Position).Magnitude <= 100
							or GetNearestChest()
						then
							Instance.new("IntValue", T).Name = "Ignored"
						end
					else
						for T, T in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
							if T:FindFirstChild("Ignored") then
								T:FindFirstChild("Ignored"):Destroy()
							end
						end
					end
				end
			end
		end
	end,
	[3] = function(T, T, T, T, T)
		return function(T, F, F)
			local F = T[1]
			return function(T)
				local M = F(T)
				if not M then
					return nil
				end
				local F = M:FindFirstChild("Mesh")
				if F then
					if F.Scale.X / 2 >= (M.Position - T).Magnitude then
						return M
					else
						return nil
					end
				end
				return M
			end
		end
	end,
	[71] = string.match,
	[10457] = function(T, T, T, T, T)
		return function(T, T)
			return function()
				if not (game.Workspace.Map:FindFirstChild("FishmanTrial")) then
					return
				end
				local T = if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water")
					then game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water")
					else nil
				if T then
					local F, M, _ = next, game:GetService("Workspace").SeaBeasts:GetChildren()
					for B, B in F, M, _ do
						if string.find(B.Name, "SeaBeast") then
							if B:FindFirstChild("HumanoidRootPart") then
								if (B.HumanoidRootPart.Position - T.Position).Magnitude <= 1500 then
									if B.Health.Value > 0 then
										return B
									end
								end
							end
						end
					end
				end
			end
		end
	end,
	[1419] = function(T, T, T)
		return function(T)
			return function()
				local F, M = DetectBerryESP()
				if F then
					local _ = Instance.new("IntValue", F.Parent)
					_.Name = "Ignored"
					if
						not (
							pcall(
								CreateEspLabel,
								F.Parent.WorldPivot.Position,
								Color3.fromRGB(255, 255, 255),
								function(B)
									local t = " (" .. math.round(T[1]:DistanceFromCharacter(B)) .. ")"
									return M .. t
								end,
								function()
									return F.Parent and Settings["ESP Berry"] and DetectBerryCFrame(F:GetAttributes())
								end,
								function()
									if _.Parent then
										_:Destroy()
									end
								end
							)
						)
					then
						_:Destroy()
					end
				end
			end
		end
	end,
	[13] = bit32.bnot,
	[94] = tonumber,
	eD = function(T, F, M, _, B, t, Q, r, D, P)
		if P <= 156 then
			if P <= 155 then
				local s = _ + 1
				local A = T[64](D, s)
				return 128 <= A and 203 or 192, s, A, B
			else
				_[1 + r] = B
				_[r + 3] = F
				_[r + 2] = t
				return 84, M, _, B
			end
		elseif P <= 157 then
			return r > 81 and 183 or 178, M, _, B
		else
			local T, F, t = Q[2], Q[3], Q[4]
			local r, D = T + F, F <= 0
			F, T = r >= t, r <= t
			t = D and F or not D and T
			Q[2] = r
			if t then
				return 76, M, _, r
			else
				return 1, M, _, B
			end
		end
	end,
	MJ = function(T, F, M, _, B, t, Q, r, D)
		if _ <= 6 then
			local P = T[64](t, B + 1)
			return 128 > P and 195 or 9, B, M, P, t
		elseif _ <= 7 then
			local T, _, P = D[5], D[1], D[3]
			local s, A = T + _, _ <= 0
			T, _ = s >= P, s <= P
			P = A and T or not A and _
			D[5] = s
			if P then
				return 81, B, s, Q, t
			else
				return 172, B, M, Q, t
			end
		else
			local T, _, D = B - 128, 16384 * (F - 128), 128 * r
			return 116, _ + T + D, M, Q, 3 + t
		end
	end,
	[8329] = function(T, F, M, _, B, t, Q, Q, r, D, P, s, A, E, E)
		local E, v, j, m, q, n, H, a, L, b, U, e, G =
			T[109], T[85], T[53], T[8], T[28], T[104], T[64], T[42], T[72], T[22], T[16], T[83], T[46]
		return function(o, C, C, X, Y)
			local Y, Z, z, c, d, J, R, O, u, S, y, N, f = E, v, j, m, q, n, H, a, L, b, U, e, G
			return function(...)
				local E, v, j, m, q, n, H
				local a = Y(t)
				local t, L
				if P == 148 then
					t, L = Q, P
					while true do
						local b = A[t]
						if b >= 6 then
							if b < 9 then
								if b < 7 then
									E, q, H, v = c(o, z(Z(o, 14), 262143), (z(Z(o, 28), 15))), F[t], s[t], M[t]
									m = v < 16384 and 7 or (v < 2097152 and 14 or 21)
									j, n = Z(v, m), z(v, d(1, m) - 1)
									M[t] = c(n, 37, (z(E, 127)))
									A[t] = c(j, 102, (z(Z(E, 21), 127)))
									s[t] = c(H, 95, (z(Z(E, 14), 127)))
									F[t] = c(q, 62, (z(Z(E, 7), 127)))
									t = t - 1
								else
									if b ~= 8 then
										q, E = (c(F[t], (z(c(o, (z(Z(o, 29), 7))), 536870911)))), M[t] + 1
										for U = 1, s[t], 1 do
											q = z(c(q, (d(q, 13))), 536870911)
											q = c(q, (Z(q, 13)))
											q = z(c(q, (d(q, 14))), 536870911)
											M[E] = c(M[E], (z(Z(q, 0), 127)))
											F[E] = c(F[E], (z(Z(q, 7), 127)))
											s[E] = c(s[E], (z(Z(q, 14), 127)))
											A[E] = c(A[E], (z(Z(q, 21), 127)))
											E = E + 1
										end
										A[t] = 4
									else
										a[M[t]] = c(s[t], (z(t, 127)))
									end
								end
							else
								if b >= 11 then
									if b == 12 then
										a[537], a[538] = a[42], a[34]
										a[11] = a[A[t + 1]]
										a[540], a[541] = a[M[t]], a[7]
										a[542], a[543] = a[5], a[127]
										E = s[t]
										a[E], a[E + 1] = a[8], a[126]
										a[F[t]] = a[27]
										t = t + 1
									else
										E = c(s[t], (z(c(L, 31, t), 127)))
										a[E], a[E + 1] = a[c(F[t], (z(c(L, A[t]), 127)))], a[M[t]]
									end
								else
									if b ~= 10 then
										q, E = M[t], s[t] + 1
										for U = 1, F[t], 1 do
											q = z(c(q, (d(q, 13))), 536870911)
											q = c(q, (Z(q, 13)))
											q = z(c(q, (d(q, 14))), 536870911)
											M[E] = c(M[E], (z(Z(q, 0), 127)))
											F[E] = c(F[E], (z(Z(q, 7), 127)))
											s[E] = c(s[E], (z(Z(q, 14), 127)))
											A[E] = c(A[E], (z(Z(q, 21), 127)))
											E = E + 1
										end
										A[t] = 4
									else
										t = a[c(s[t], (z(L, 127)))]
									end
								end
							end
						else
							if b >= 3 then
								if b < 4 then
									q, E = (c(F[t], (z(c(C, (z(Z(C, 29), 7))), 536870911)))), M[t] + 1
									for U = 1, s[t], 1 do
										q = z(c(q, (d(q, 13))), 536870911)
										q = c(q, (Z(q, 13)))
										q = z(c(q, (d(q, 14))), 536870911)
										M[E] = c(M[E], (z(Z(q, 0), 127)))
										F[E] = c(F[E], (z(Z(q, 7), 127)))
										s[E] = c(s[E], (z(Z(q, 14), 127)))
										A[E] = c(A[E], (z(Z(q, 21), 127)))
										E = E + 1
									end
									A[t] = 4
								else
									t = if b ~= 5 then t else c(s[t], (z(L, 127)))
								end
							else
								local U = t
								if b >= 1 then
									if b ~= 2 then
										E, q = { ... }, c(s[U], (z(c(A[U], 62), 127)))
										J(E, 1, M[U], q, a)
									else
										a[M[U]] = F[U]
									end
								else
									L = c(s[U], (z(c(79, A[U]), 127)))
									t = F[U] + 1
									break
								end
								t = U
							end
						end
						t = t + 1
					end
				else
					t, L = Q, P
				end
				if L == 156 then
					while true do
						local Q = M[t]
						if Q < 7 then
							if Q >= 3 then
								if Q < 5 then
									local P = t
									if Q == 4 then
										L = c(F[P], (z(c(M[P], 20), 127)))
										t = s[P] + 1
										break
									end
									t = P
								else
									if Q ~= 6 then
										q, E = (c(s[t], (z(c(C, (z(Z(C, 29), 7))), 536870911)))), A[t] + 1
										for P = 1, F[t], 1 do
											q = z(c(q, (d(q, 13))), 536870911)
											q = c(q, (Z(q, 13)))
											q = z(c(q, (d(q, 14))), 536870911)
											A[E] = c(A[E], (z(Z(q, 0), 127)))
											s[E] = c(s[E], (z(Z(q, 7), 127)))
											F[E] = c(F[E], (z(Z(q, 14), 127)))
											M[E] = c(M[E], (z(Z(q, 21), 127)))
											E = E + 1
										end
										M[t] = 3
									else
										t = if a[c(s[t], (z(c(14, L, M[t]), 127)))] <= c(
													F[t],
													(z(c(M[t], L, 65), 127))
												)
											then t
											else c(A[t], (z(c(92, M[t], L), 127)))
									end
								end
							else
								if Q >= 1 then
									if Q == 2 then
										E = c(F[t], (z(c(L, 54, M[t]), 127)))
										a[E], a[E + 1] = a[A[t]], a[c(s[t], (z(c(t, 89), 127)))]
									else
										local P, b, U = A[t], c(s[t], (z(c(o, (z(Z(o, 29), 7))), 536870911))), B[6]
										local e = c(U[P], 231503553)
										U[P] = e
										P, U = B[5], e + 1
										e = R(P, U)
										local G, V
										if e < 128 then
											G, V = e, U + 1
										else
											local w = R(P, U + 1)
											if w < 128 then
												G, V = e - 128 + w * 128, U + 2
											else
												local l = R(P, U + 2)
												if l < 128 then
													G, V = e - 128 + (w - 128) * 16384 + l * 128, U + 3
												else
													local k = R(P, U + 3)
													G, V =
														(e - 128) * 2097152
															+ (w - 128) * 128
															+ (l - 128)
															+ k % 128 * 16384
															+ (k - k % 128) * 2097152,
														U + 4
												end
											end
										end
										U, e = b * 16843009, V + G
										local w = e - G % 4
										for G = V, w - 1, 4 do
											O(P, G, (c(u(P, G), U)))
										end
										for U = w, e - 1, 1 do
											S(P, U, (c(R(P, U), b)))
										end
										A[t] = 226
										s[t] = 150
										F[t] = 110
										M[t] = 3
									end
								else
									t = c(F[t], (z(L, 127)))
								end
							end
						else
							if Q >= 10 then
								if Q >= 12 then
									if Q == 13 then
										E, q, H, v = s[t], A[t], c(o, z(Z(o, 14), 262143), (z(Z(o, 28), 15))), F[t]
										m = E < 16384 and 7 or (E < 2097152 and 14 or 21)
										j, n = z(E, d(1, m) - 1), Z(E, m)
										M[t] = c(n, 70, (z(Z(H, 21), 127)))
										A[t] = c(q, 91, (z(H, 127)))
										s[t] = c(j, 81, (z(Z(H, 7), 127)))
										F[t] = c(v, 77, (z(Z(H, 14), 127)))
										t = t - 1
									else
										q, E = A[t], s[t] + 1
										for P = 1, F[t], 1 do
											q = z(c(q, (d(q, 13))), 536870911)
											q = c(q, (Z(q, 13)))
											q = z(c(q, (d(q, 14))), 536870911)
											A[E] = c(A[E], (z(Z(q, 0), 127)))
											s[E] = c(s[E], (z(Z(q, 7), 127)))
											F[E] = c(F[E], (z(Z(q, 14), 127)))
											M[E] = c(M[E], (z(Z(q, 21), 127)))
											E = E + 1
										end
										M[t] = 3
									end
								else
									if Q == 11 then
										t = a[c(F[t], (z(c(L, M[t]), 127)))]
									else
										q, E = (c(s[t], (z(c(X, (z(Z(X, 29), 7))), 536870911)))), A[t] + 1
										for P = 1, F[t], 1 do
											q = z(c(q, (d(q, 13))), 536870911)
											q = c(q, (Z(q, 13)))
											q = z(c(q, (d(q, 14))), 536870911)
											A[E] = c(A[E], (z(Z(q, 0), 127)))
											s[E] = c(s[E], (z(Z(q, 7), 127)))
											F[E] = c(F[E], (z(Z(q, 14), 127)))
											M[E] = c(M[E], (z(Z(q, 21), 127)))
											E = E + 1
										end
										M[t] = 3
									end
								end
							else
								if Q < 8 then
									a[s[t]] = a[c(A[t], (z(c(L, t), 127)))]
								else
									if Q ~= 9 then
										a[F[t]] = A[t]
									else
										q, E = (c(s[t], (z(c(o, (z(Z(o, 29), 7))), 536870911)))), A[t] + 1
										for Q = 1, F[t], 1 do
											q = z(c(q, (d(q, 13))), 536870911)
											q = c(q, (Z(q, 13)))
											q = z(c(q, (d(q, 14))), 536870911)
											A[E] = c(A[E], (z(Z(q, 0), 127)))
											s[E] = c(s[E], (z(Z(q, 7), 127)))
											F[E] = c(F[E], (z(Z(q, 14), 127)))
											M[E] = c(M[E], (z(Z(q, 21), 127)))
											E = E + 1
										end
										M[t] = 3
									end
								end
							end
						end
						t = t + 1
					end
				else
				end
				if L == 223 then
					while true do
						local Q = F[t]
						if Q >= 3 then
							if Q >= 4 then
								if Q ~= 5 then
									t = c(A[t], 119)
								else
									a[A[t]] = s[t]
								end
							else
								t = a[c(s[t], (z(L, 127)))]
							end
						else
							if Q < 1 then
								L = c(M[t], (z(c(F[t], 98), 127)))
								t = c(A[t], (z(c(125, F[t]), 127))) + 1
								break
							elseif Q == 2 then
								t = if a[c(M[t], (z(c(L, F[t], 107), 127)))] <= c(s[t], (z(L, 127))) then t else A[t]
							else
								E, q, H, v = c(o, z(Z(o, 14), 262143), (z(Z(o, 28), 15))), M[t], A[t], s[t]
								m = H < 16384 and 7 or (H < 2097152 and 14 or 21)
								j, n = z(H, d(1, m) - 1), Z(H, m)
								F[t] = c(n, 6, (z(Z(E, 21), 127)))
								M[t] = c(q, 19, (z(Z(E, 14), 127)))
								s[t] = c(v, 102, (z(Z(E, 7), 127)))
								A[t] = c(j, 19, (z(E, 127)))
								t = t - 1
							end
						end
						t = t + 1
					end
				else
				end
				local Q, P
				if L == 89 then
					Q, P = C, X
					local b = o
					while true do
						local U = M[t]
						if U < 52 then
							if U >= 26 then
								if U >= 39 then
									if U < 45 then
										if U < 42 then
											if U >= 40 then
												if U ~= 41 then
													q, E = (c(F[t], (z(c(Q, (z(Z(Q, 29), 7))), 536870911)))), A[t] + 1
													for e = 1, s[t], 1 do
														q = z(c(q, (d(q, 13))), 536870911)
														q = c(q, (Z(q, 13)))
														q = z(c(q, (d(q, 14))), 536870911)
														A[E] = c(A[E], (z(Z(q, 0), 127)))
														F[E] = c(F[E], (z(Z(q, 7), 127)))
														s[E] = c(s[E], (z(Z(q, 14), 127)))
														M[E] = c(M[E], (z(Z(q, 21), 127)))
														E = E + 1
													end
													M[t] = 95
												else
													t = a[c(s[t], (z(c(M[t], L), 127)))]
												end
											else
												a[2] = a[3][3]
												a[4] = a[3][1]
												a[5] = a[3][2]
												a[M[t + 1]] = a[2] + a[4]
												a[s[t]] = a[F[t]] <= s[t + 1]
												a[A[t + 1]] = not a[A[t]]
												t = t + 1
											end
										else
											if U < 43 then
												a[c(s[t], (z(t, 127)))] = y(a[c(F[t], (z(c(L, M[t], t), 127)))], r[t])
											else
												if U == 44 then
													a[c(F[t], (z(c(t, M[t]), 127)))] = not a[c(s[t], 116)]
												else
													a[2] = a[M[t + 1]] - a[554]
													a[M[t + 2]] = a[2] / 2
													a[2] = a[s[t]] - a[535]
													a[A[t]] = a[s[t + 1]] / 2
													a[2] = a[A[t + 2] + a[555]]
													a[F[t + 1]] = a[15] .. a[A[t + 1]]
													a[19] = a[19] + D[t + 2]
													t += 2
												end
											end
										end
									else
										if U < 48 then
											if U < 46 then
												t = if a[c(F[t], (z(c(M[t], 3, L), 127)))]
													then A[t]
													else c(s[t], (z(c(M[t], 19, L), 127)))
											else
												if U ~= 47 then
													a[2] = a[13] - a[M[t + 1]]
													a[13] = a[2] / 2
													a[2] = a[553] - a[535]
													a[s[t]] = a[A[t + 1]] / A[t]
													a[554] = a[F[t + 1]] % 2
													a[2] = a[F[t]] + D[t + 1]
													local e, G = a[2]
													repeat
														local o = e % 4294967296
														if o ~= o then
															G = 0
															break
														end
														G = o - o % 1
													until true
													a[19] = G
													t += 1
												else
													a[F[t]] = #a[c(s[t], (z(c(M[t], L), 127)))]
												end
											end
										else
											if U >= 50 then
												if U == 51 then
													E, q, H, v =
														F[t], A[t], s[t], c(P, z(Z(P, 14), 262143), (z(Z(P, 28), 15)))
													m = E < 2097152 and 7 or 14
													j, n = Z(E, m), z(E, d(1, m) - 1)
													A[t] = c(q, 63, (z(v, 127)))
													F[t] = c(n, 60, (z(Z(v, 7), 127)))
													M[t] = c(j, 36, (z(Z(v, 21), 127)))
													s[t] = c(H, 56, (z(Z(v, 14), 127)))
													t = t - 1
												else
													a[c(s[t], 71)][A[t]] = F[t]
												end
											else
												if U ~= 49 then
													a[2] = a[3][M[t + 1]]
													a[4] = a[3][4]
													a[5] = a[A[t]][5]
													a[2] = a[2] + a[4]
													a[4] = a[4] <= F[t]
													a[6] = not a[A[t + 1]]
													a[7] = a[s[t + 1]] >= a[s[t]]
													t = t + 1
												else
													a[M[t + 1]] = y(a[559], a[19])
													b = a[s[t]]
													a[16][a[13]] = 6
													a[A[t]] = b
													a[2] = a[F[t]] + a[2]
													local e, G = a[2]
													repeat
														local o = e % 4294967296
														if o ~= o then
															G = 0
															break
														end
														G = o - o % 1
													until true
													a[19] = G
													a[5] = a[19]
													a[5] = a[s[t + 1]] == 288112159
													t = t + 1
												end
											end
										end
									end
								else
									if U >= 32 then
										if U >= 35 then
											if U < 37 then
												if U ~= 36 then
													Q = a[c(s[t], 40)]
												else
													P = a[c(s[t], (z(c(L, M[t]), 127)))]
												end
											else
												if U == 38 then
													a[c(A[t], (z(L, 127)))] = a[F[t]] == s[t]
												else
													a[c(A[t], (z(t, 127)))] = T[s[t]]
												end
											end
										else
											if U >= 33 then
												if U == 34 then
													a[c(s[t], (z(L, 127)))] = F[t]
												else
													a[2] = a[M[t + 1]] - a[554]
													a[A[t + 1]] = a[A[t]] / F[t + 1]
													a[2] = a[s[t]] - a[535]
													a[553] = a[2] / 2
													a[554] = a[F[t]] % 2
													a[s[t + 1]] = a[553] % 2
													t += 1
												end
											else
												E = 4
												local T, e = _[t], Y(5)
												a[8] = T + D[t + 1]
												a[5] = M[t + 1] - a[8]
												a[6] = _[t + 1] + r[t + 1]
												a[4] = e
												a[9] = a[A[t]]
												a[7] = a[3]
												H, v = s[t], a[E]
												J(a, 5, 9, H + 1, v)
												t, q = t + 1, 5
											end
										end
									else
										if U >= 29 then
											if U < 30 then
												t = c(s[t], 24)
											else
												if U == 31 then
													a[c(s[t], (z(c(34, L), 127)))] = z(a[F[t]], a[A[t]])
												else
													a[c(F[t], (z(c(L, M[t]), 127)))] = a[s[t]]
														+ c(A[t], (z(c(t, M[t], 14), 127)))
												end
											end
										else
											if U >= 27 then
												if U ~= 28 then
													q, E = A[t], F[t] + 1
													for T = 1, s[t], 1 do
														q = z(c(q, (d(q, 13))), 536870911)
														q = c(q, (Z(q, 13)))
														q = z(c(q, (d(q, 14))), 536870911)
														A[E] = c(A[E], (z(Z(q, 0), 127)))
														F[E] = c(F[E], (z(Z(q, 7), 127)))
														s[E] = c(s[E], (z(Z(q, 14), 127)))
														M[E] = c(M[E], (z(Z(q, 21), 127)))
														E = E + 1
													end
													M[t] = 95
												else
													a[c(A[t], (z(c(65, M[t]), 127)))] = a[s[t]] + _[t]
												end
											else
												a[c(s[t], (z(c(M[t], 26), 127)))] =
													c(a[F[t]], (c(A[t], (z(c(t, 13), 127)))))
											end
										end
									end
								end
							else
								if U >= 13 then
									if U >= 19 then
										if U < 22 then
											if U >= 20 then
												if U ~= 21 then
													a[c(s[t], (z(c(M[t], L, 119), 127)))] = a[c(
														F[t],
														(z(c(59, M[t], t), 127))
													)] < A[t]
												else
													b = a[c(F[t], (z(c(88, M[t], L), 127)))]
												end
											else
												t = a[c(s[t], (z(c(L, M[t], 23), 127)))]
											end
										else
											if U < 24 then
												if U == 23 then
													a[F[t]] = a[c(A[t], (z(L, 127)))] % a[s[t]]
												else
													E = s[t]
													a[E], a[E + 1] = a[F[t]], a[c(A[t], (z(M[t], 127)))]
												end
											else
												if U == 25 then
													E = F[t]
													a[E], a[E + 1] = c(A[t], (z(t, 127))), D[t]
												else
													local T, e, G = s[t], A[t], B[6]
													local o = c(G[T], 231503553)
													G[T] = o
													G, T = B[5], o + 1
													o = R(G, T)
													local B, y
													if o < 128 then
														B, y = o, T + 1
													else
														local V = R(G, T + 1)
														if V < 128 then
															B, y = o - 128 + V * 128, T + 2
														else
															local w = R(G, T + 2)
															if w < 128 then
																B, y = o - 128 + (V - 128) * 16384 + w * 128, T + 3
															else
																local l = R(G, T + 3)
																B, y =
																	(o - 128) * 2097152
																		+ (V - 128) * 128
																		+ (w - 128)
																		+ l % 128 * 16384
																		+ (l - l % 128) * 2097152,
																	T + 4
															end
														end
													end
													T, o = e * 16843009, y + B
													local V = o - B % 4
													for B = y, V - 1, 4 do
														O(G, B, (c(u(G, B), T)))
													end
													for T = V, o - 1, 1 do
														S(G, T, (c(R(G, T), e)))
													end
													s[t] = 178
													A[t] = 182
													F[t] = 36
													M[t] = 95
												end
											end
										end
									else
										if U < 16 then
											if U < 14 then
												a[A[t]] = a[F[t]] ~= c(s[t], 88)
											else
												if U == 15 then
													a[16][67] = M[t + 1]
													a[s[t]][68] = 13
													a[16][53] = s[t + 1]
													a[16][F[t]] = A[t]
													a[F[t + 1]] = P
													a[2] = a[2] // a[19]
													P = a[2]
													t = t + 1
												else
													a[16] = a[M[t + 2]][M[t + 1]]
													a[s[t + 1]] = b
													a[5] = a[F[t]] // a[A[t]]
													b = a[5]
													a[4] = a[13][A[t + 2]]
													a[4] = a[4] % 64
													a[2] = s[t] * a[A[t + 1]]
													a[4] = Q
													t = t + 2
												end
											end
										else
											if U >= 17 then
												if U ~= 18 then
													a[535] = {}
													a[11] = a[19] + 247326330
													a[14] = 27
													a[554], a[555] = 365703525, _[t + 1]
													E = M[t + 1]
													a[E], a[E + 1] = D[t + 1], D[t]
													a[538] = _[t]
													t = t + 1
												else
													a[c(A[t], (z(c(L, 69, M[t]), 127)))] = c(
														a[c(s[t], (z(c(L, M[t]), 127)))],
														a[c(F[t], (z(c(L, t), 127)))]
													)
												end
											else
												a[c(s[t], 63)] = a[c(A[t], (z(c(M[t], 4), 127)))] + a[F[t]]
											end
										end
									end
								else
									if U >= 6 then
										if U >= 9 then
											if U < 11 then
												if U ~= 10 then
													a[F[t] + a[c(A[t], (z(c(t, M[t], L), 127)))]] = a[s[t]]
												else
													E = c(s[t], (z(c(t, L, 16), 127)))
													a[E], a[E + 1] = r[t], _[t]
												end
											else
												if U ~= 12 then
													a[c(A[t], (z(t, 127)))] = a[s[t]] * a[F[t]]
												else
													local T, B, e = c(F[t], (z(M[t], 127))), a[s[t]]
													repeat
														local G = B % 4294967296
														if G ~= G then
															e = 0
															break
														end
														e = G - G % 1
													until true
													a[T] = e
												end
											end
										else
											if U < 7 then
												t = if a[c(s[t], (z(c(L, M[t], 38), 127)))]
														~= a[c(A[t], (z(c(3, L, M[t]), 127)))]
													then c(F[t], (z(c(M[t], L), 127)))
													else t
											else
												if U == 8 then
													E = F[t]
													a[E], a[E + 1] =
														c(A[t], (z(c(18, M[t], t), 127))),
														c(s[t], (z(c(M[t], 61, t), 127)))
												else
													a[c(F[t], 89)][a[A[t]]] = a[s[t]]
												end
											end
										end
									else
										if U < 3 then
											if U >= 1 then
												local T = t
												if U ~= 2 then
													a[F[T]] = a[s[T]] <= a[c(A[T], (z(c(M[T], 53, T), 127)))]
												else
													L = c(F[T], (z(M[T], 127)))
													t = c(A[T], 83) + 1
													break
												end
												t = T
											else
												a[M[t + 1]] = a[F[t + 1]][3]
												a[2] = b
												a[2] = a[2] - D[t]
												local T, B, e = s[t + 1], a[2]
												repeat
													local G = B % 4294967296
													if G ~= G then
														e = 0
														break
													end
													e = G - G % 1
												until true
												a[T] = e
												b = a[2]
												a[14] = A[t + 1]
												t = t + 1
											end
										else
											if U < 4 then
												a[c(A[t], (z(c(82, t), 127)))] = a[s[t]] - _[t]
											elseif U == 5 then
												a[2] = a[13] - a[554]
												a[13] = a[2] / 2
												a[2] = a[553] - a[535]
												a[F[t]] = a[2] / A[t]
												a[554] = a[s[t]] % 2
												a[535] = a[553] % 2
											else
												a[A[t]] = a[F[t]](a[c(s[t], (z(c(124, t), 127)))])
											end
										end
									end
								end
							end
						else
							if U >= 78 then
								if U >= 91 then
									if U >= 98 then
										if U < 101 then
											if U < 99 then
												a[c(s[t], (z(c(M[t], L, t), 127)))] = a[F[t]]
													* c(A[t], (z(c(5, M[t]), 127)))
											else
												if U == 100 then
													a[c(s[t], (z(M[t], 127)))] = a[c(A[t], (z(t, 127)))]
												else
													a[2] = a[M[t + 1]][1]
													a[F[t]] = a[A[t + 1]][5]
													a[A[t]] = a[3][3]
													a[2] = a[2] + a[4]
													a[4] = a[4] <= F[t + 1]
													a[s[t]] = not a[4]
													a[7] = a[2] >= a[5]
													a[5] = a[2] <= a[5]
													t += 1
												end
											end
										else
											if U >= 103 then
												if U ~= 104 then
													a[s[t]] = a[c(A[t], (z(c(L, t), 127)))] == a[F[t]]
												else
													q = 2
													H, a[278 + a[M[t + 1]]] = 1, a[2]
													a[278 + a[17]] = a[M[t + 2]]
													a[4], a[5] = a[A[t + 1]], a[18]
													a[6] = a[13]
													E = A[t]
													v, m, j = E + H - 1, E + q, N(a[E](f(a, E + 1, E + q)))
													J(j, 1, H, E, a)
													a[A[t + 2]] = a[s[t] + a[16]]
													a[5] = a[s[t + 2] + a[F[t + 1]]]
													a[F[t]] = a[F[t + 2]] + a[5]
													t = t + 2
												end
											else
												if U == 102 then
													a[c(A[t], (z(c(100, M[t]), 127)))] =
														a[c(F[t], (z(M[t], 127)))][c(s[t], (z(c(127, M[t]), 127)))]
												else
													a[c(A[t], (z(c(M[t], 49), 127)))] = Y(s[t])
												end
											end
										end
									else
										if U < 94 then
											if U >= 92 then
												if U == 93 then
													E, q, H =
														s[t], c(A[t], (z(M[t], 127))), c(F[t], (z(c(M[t], 63, t), 127)))
													v = E + q
													a[E] = N(a[E](f(a, E + 1, v)))
												else
													return a[c(A[t], (z(t, 127)))], a[F[t]]
												end
											else
												q, E = (c(F[t], (z(c(P, (z(Z(P, 29), 7))), 536870911)))), A[t] + 1
												for T = 1, s[t], 1 do
													q = z(c(q, (d(q, 13))), 536870911)
													q = c(q, (Z(q, 13)))
													q = z(c(q, (d(q, 14))), 536870911)
													A[E] = c(A[E], (z(Z(q, 0), 127)))
													F[E] = c(F[E], (z(Z(q, 7), 127)))
													s[E] = c(s[E], (z(Z(q, 14), 127)))
													M[E] = c(M[E], (z(Z(q, 21), 127)))
													E = E + 1
												end
												M[t] = 95
											end
										else
											if U >= 96 then
												if U == 97 then
													q, E = (c(F[t], (z(c(b, (z(Z(b, 29), 7))), 536870911)))), A[t] + 1
													for T = 1, s[t], 1 do
														q = z(c(q, (d(q, 13))), 536870911)
														q = c(q, (Z(q, 13)))
														q = z(c(q, (d(q, 14))), 536870911)
														A[E] = c(A[E], (z(Z(q, 0), 127)))
														F[E] = c(F[E], (z(Z(q, 7), 127)))
														s[E] = c(s[E], (z(Z(q, 14), 127)))
														M[E] = c(M[E], (z(Z(q, 21), 127)))
														E = E + 1
													end
													M[t] = 95
												else
													b = a[5]
													local T = Y(5)
													a[M[t + 1]] = r[t] + _[t + 1]
													a[5] = 0 - a[8]
													a[6] = r[t + 1] + _[t]
													a[4] = T
													a[s[t]] = a[0]
													t = t + 1
												end
											else
												if U ~= 95 then
													for T = c(A[t], (z(c(111, M[t]), 127))), s[t], 1 do
														a[T] = nil
													end
												end
											end
										end
									end
								else
									if U >= 84 then
										if U >= 87 then
											if U < 89 then
												if U == 88 then
													a[c(F[t], (z(c(M[t], t), 127)))] = c(a[c(s[t], (z(t, 127)))], r[t])
												else
													E, q, H =
														c(F[t], (z(c(40, t, L), 127))), A[t], c(s[t], (z(c(t, L), 127)))
													v = a[E]
													J(a, E + 1, E + q, H + 1, v)
												end
											else
												if U == 90 then
													a[F[t]] = a[c(s[t], (z(M[t], 127)))] % A[t]
												else
													a[c(s[t], (z(c(13, M[t]), 127)))] = {}
												end
											end
										else
											if U >= 85 then
												if U == 86 then
													E = 4
													a[8] = a[3]
													v = a[E]
													J(a, 5, 9, 1, v)
													a[14] = A[t]
													a[13] = _[t]
													a[536] = 1
													a[3] = a[4]
													q, H = 5, 0
												else
													a[c(A[t], (z(c(37, L), 127)))] = F[t] + a[s[t]]
												end
											else
												a[c(F[t], (z(L, 127)))] = a[A[t]] // a[c(s[t], 68)]
											end
										end
									else
										if U >= 81 then
											if U >= 82 then
												if U == 83 then
													a[c(A[t], (z(c(M[t], L, t), 127)))] = b
												else
													a[c(A[t], (z(c(L, 106, M[t]), 127)))] = Q
												end
											else
												a[2] = a[3][1]
												a[4] = a[3][4]
												a[5] = a[3][M[t + 1]]
												a[2] = a[2] + a[A[t]]
												a[F[t]] = a[F[t + 1]] <= 0
												a[6] = not a[4]
												a[7] = a[s[t + 1]] >= a[5]
												a[5] = a[2] <= a[5]
												t += 1
											end
										else
											if U >= 79 then
												if U == 80 then
													E, q, H = c(F[t], (z(c(t, 36), 127))), A[t], s[t]
													v, m, j = E + H - 1, E + q, N(a[E](f(a, E + 1, E + q)))
													J(j, 1, H, E, a)
												else
													a[F[t]] = a[s[t]] // c(A[t], (z(M[t], 127)))
												end
											else
												E, q, H, v =
													F[t], c(P, z(Z(P, 14), 262143), (z(Z(P, 28), 15))), s[t], A[t]
												m = H < 16384 and 7 or (H < 2097152 and 14 or 21)
												j, n = Z(H, m), z(H, d(1, m) - 1)
												M[t] = c(j, 33, (z(Z(q, 21), 127)))
												F[t] = c(E, 106, (z(Z(q, 7), 127)))
												A[t] = c(v, 42, (z(q, 127)))
												s[t] = c(n, 66, (z(Z(q, 14), 127)))
												t = t - 1
											end
										end
									end
								end
							else
								if U >= 65 then
									if U < 71 then
										if U >= 68 then
											if U < 69 then
												a[6] = a[0]
												a[8] = a[3]
												E, q = M[t + 1], s[t]
												v = a[E]
												J(a, E + 1, E + q, 1, v)
												a[s[t + 1]] = 5
												a[17] = _[t]
												a[553] = _[t + 1]
												t, H = t + 1, 0
											else
												if U ~= 70 then
													a[c(F[t], (z(c(M[t], t, 19), 127)))] = a[c(
														s[t],
														(z(c(t, L, 121), 127))
													)] <= c(A[t], (z(M[t], 127)))
												else
													a[c(A[t], (z(c(t, M[t], 119), 127)))] = a[c(
														F[t],
														(z(c(M[t], t), 127))
													)] / a[s[t]]
												end
											end
										else
											if U < 66 then
												a[c(A[t], (z(c(t, 97, L), 127)))] = a[c(F[t], (z(c(79, t), 127)))]
													>= a[c(s[t], (z(M[t], 127)))]
											else
												if U == 67 then
													a[F[t]] = s[t]
												else
													t = if a[c(A[t], (z(c(L, 108), 127)))]
														then c(s[t], (z(c(53, L, M[t]), 127)))
														else F[t]
												end
											end
										end
									else
										if U < 74 then
											if U >= 72 then
												if U ~= 73 then
													a[c(F[t], (z(c(33, t), 127)))] = a[A[t]]
														>= c(s[t], (z(c(M[t], L, 95), 127)))
												else
													a[c(F[t], (z(c(t, 122, L), 127)))] = a[s[t] + a[A[t]]]
												end
											else
												a[c(A[t], (z(c(30, L, t), 127)))] = P
											end
										else
											if U >= 76 then
												if U == 77 then
													a[c(F[t], 49)] = z(a[c(A[t], (z(c(L, M[t]), 127)))], s[t])
												else
													a[c(A[t], (z(L, 127)))] = _[t]
												end
											else
												if U ~= 75 then
													t = if a[F[t]] <= c(s[t], (z(c(59, L), 127))) then t else A[t]
												else
													a[2] = a[M[t + 1]] - a[F[t + 1]]
													a[16] = a[s[t]] / 65536
													a[2] = a[17] + a[537]
													a[2] = a[2] % a[12]
													a[A[t]] = a[F[t]] % a[A[t + 1]]
													a[s[t + 1]] = a[2] - a[4]
													t += 1
												end
											end
										end
									end
								else
									if U < 58 then
										if U >= 55 then
											if U < 56 then
												a[c(F[t], (z(c(t, L, 3), 127)))] =
													a[c(s[t], (z(c(t, L), 127)))][a[c(A[t], (z(c(M[t], t), 127)))]]
											else
												if U ~= 57 then
													a[9] = a[0]
													a[7] = a[3]
													v = a[4]
													J(a, 5, 9, 1, v)
													a[M[t + 1]] = s[t]
													E = F[t + 1]
													a[E], a[E + 1] = A[t], s[t + 1]
													a[A[t + 1]] = _[t]
													t, q, H = t + 1, 5, 0
												else
													a[c(s[t], (z(c(68, M[t]), 127)))] = _[t] + r[t]
												end
											end
										else
											if U >= 53 then
												if U ~= 54 then
													t = if a[c(s[t], (z(c(1, M[t]), 127)))] ~= A[t] then F[t] else t
												else
													a[c(A[t], (z(c(L, M[t], t), 127)))] = a[s[t]] .. a[F[t]]
												end
											else
												a[c(A[t], (z(c(M[t], 36, L), 127)))] = a[F[t]] / s[t]
											end
										end
									else
										if U < 61 then
											if U >= 59 then
												if U ~= 60 then
													a[2] = a[M[t + 1]] - a[554]
													a[13] = a[F[t + 1]] / 2
													a[F[t]] = a[A[t + 1]] - a[535]
													a[553] = a[s[t]] / 2
													a[554] = a[13] % 2
													a[535] = a[553] % 2
													t += 1
												else
													a[c(A[t], 39)] = a[s[t]] - a[c(F[t], (z(M[t], 127)))]
												end
											else
												a[c(s[t], (z(c(L, t, 36), 127)))] = a[c(A[t], (z(t, 127)))]
													- c(F[t], (z(c(t, M[t], 51), 127)))
											end
										else
											if U >= 63 then
												if U == 64 then
													a[2] = a[3][1]
													a[M[t + 1]] = a[3][M[t + 2]]
													a[5] = a[3][A[t]]
													a[2] = a[2] + a[F[t]]
													a[s[t + 2]] = a[s[t + 1]] <= F[t + 1]
													a[6] = not a[A[t + 2]]
													a[7] = a[2] >= a[5]
													a[5] = a[2] <= a[5]
													t += 2
												else
													a[2] = a[554] * a[13]
													a[2] = a[M[t + 1]] + a[555]
													a[13] = a[F[t]] % D[t + 1]
													a[A[t]] = a[13] % A[t + 1]
													a[4] = a[13] - a[4]
													a[4] = a[F[t + 1]] / 268435456
													t += 1
												end
											else
												if U ~= 62 then
													a[c(A[t], (z(M[t], 127)))] = F[t] - a[s[t]]
												else
													a[c(A[t], (z(c(t, 68, L), 127)))][c(F[t], (z(c(L, M[t], 12), 127)))] =
														a[c(s[t], (z(c(t, 39, L), 127)))]
												end
											end
										end
									end
								end
							end
						end
						t = t + 1
					end
				else
					Q, P = C, X
				end
				if L == 250 then
					while true do
						local T = s[t]
						if T < 6 then
							if T >= 3 then
								if T >= 4 then
									if T == 5 then
										t = a[c(M[t], (z(c(L, 105, s[t]), 127)))]
									else
										q, E = (c(M[t], (z(c(Q, (z(Z(Q, 29), 7))), 536870911)))), F[t] + 1
										for _ = 1, A[t], 1 do
											q = z(c(q, (d(q, 13))), 536870911)
											q = c(q, (Z(q, 13)))
											q = z(c(q, (d(q, 14))), 536870911)
											F[E] = c(F[E], (z(Z(q, 0), 127)))
											M[E] = c(M[E], (z(Z(q, 7), 127)))
											A[E] = c(A[E], (z(Z(q, 14), 127)))
											s[E] = c(s[E], (z(Z(q, 21), 127)))
											E = E + 1
										end
										s[t] = 12
									end
								else
									E, q, H, v = M[t], F[t], c(Q, z(Z(Q, 14), 262143), (z(Z(Q, 28), 15))), A[t]
									m = v < 16384 and 7 or (v < 2097152 and 14 or 21)
									j, n = z(v, d(1, m) - 1), Z(v, m)
									s[t] = c(n, 88, (z(Z(H, 21), 127)))
									M[t] = c(E, 16, (z(Z(H, 7), 127)))
									F[t] = c(q, 15, (z(H, 127)))
									A[t] = c(j, 9, (z(Z(H, 14), 127)))
									t = t - 1
								end
							else
								if T < 1 then
									a[M[t]] = z(a[c(F[t], (z(c(t, L), 127)))], a[A[t]])
								elseif T == 2 then
									a[c(F[t], (z(s[t], 127)))] = P
								else
									a[M[t]] = A[t]
								end
							end
						else
							if T >= 9 then
								if T >= 11 then
									Q = if T ~= 12 then a[c(M[t], (z(c(2, t), 127)))] else Q
								else
									if T == 10 then
										t = c(A[t], (z(s[t], 127)))
									else
										a[c(M[t], (z(s[t], 127)))] = Q
									end
								end
							else
								if T < 7 then
									a[c(F[t], (z(L, 127)))] = a[M[t]] + c(A[t], (z(t, 127)))
								else
									if T == 8 then
										q, E = M[t], A[t] + 1
										for T = 1, F[t], 1 do
											q = z(c(q, (d(q, 13))), 536870911)
											q = c(q, (Z(q, 13)))
											q = z(c(q, (d(q, 14))), 536870911)
											F[E] = c(F[E], (z(Z(q, 0), 127)))
											M[E] = c(M[E], (z(Z(q, 7), 127)))
											A[E] = c(A[E], (z(Z(q, 14), 127)))
											s[E] = c(s[E], (z(Z(q, 21), 127)))
											E = E + 1
										end
										s[t] = 12
									else
										return a[M[t]], a[c(A[t], (z(c(s[t], t), 127)))]
									end
								end
							end
						end
						t = t + 1
					end
				else
				end
				if L == 40 then
					while true do
						Q = M[t]
						return a[c(A[t], (z(L, 127)))]
					end
				end
			end
		end
	end,
	[68] = table.insert,
	[23] = buffer.copy,
	[84] = buffer.len,
	[118] = UDim.new,
	oD = function(T, F, M, _, B, t, Q, r)
		if t <= 186 then
			local D, P, s, A = 1 + B, (r + 50) % 256, 842150450, 0
			local E, v, j = T[42], T.pD, T[72](Q, A + D)
			E(v, A, (T[8](T.YD[P], j, s)))
			return 196, M, D, P, s
		elseif t <= 187 then
			local T = _[r]
			if T then
				return 198, M, B, T, _
			else
				return 47, M, B, r, _
			end
		else
			local T = M[1]
			r[-1] = F
			return 198, T, B, r, _
		end
	end,
	[9166] = function(T, T, T, T, T)
		return function(T)
			return function()
				local T, F, M = next, game.Workspace.Characters:GetChildren()
				local _ = 0
				for B, t in T, F, M do
					B = GetOtherPlayerRaces()[t.Name]
					_ = if B
						then if DetectNameAbility(t.HumanoidRootPart)
							then if (
									t.HumanoidRootPart.Position
									- game:GetService("Workspace").Map["Temple of Time"][B .. "Corridor"].Door.Door.RightDoor.Union.Position
								).Magnitude < 100
								then _ + 1
								else _
							else _
						else _
				end
				if _ >= 2 then
					return true
				end
			end
		end
	end,
	[120] = function(T, T, T, T, T)
		return function(T, T)
			return function()
				if not (workspace._WorldOrigin:FindFirstChild("Present")) then
					return
				end
				for T, T in pairs(workspace._WorldOrigin:GetChildren()) do
					if T.Name == "Present" then
						if T:FindFirstChild("Highlight") then
							if T:FindFirstChild("Box") then
								if T.Box:FindFirstChild("ProximityPrompt") then
									return T
								end
							end
						end
					end
				end
			end
		end
	end,
	[3162] = function(T, T, T, T)
		return function(T)
			local F = T[1]
			return function()
				local T, M, _, B, t, Q, r = Settings["Select Card Priority"] or {}, {}, {}, pairs, F.PlayerGui, 1 / 0
				for F, D in B(t:GetChildren()) do
					if D.Name ~= "ScreenGui" then
						continue
					end
					local B, t, P =
						D:FindFirstChild("DisplayName", true),
						D:FindFirstChild("BuffDescription", true),
						D:FindFirstChildWhichIsA("TextButton", true)
					if B then
						if t then
							if P then
								if B:IsA("TextLabel") then
									F, D = stripFont, B.Text
									local B = DisplayNameToKey[F(D)]
									if B then
										if IsSkillCooldown(B) then
											table.insert(_, P)
											continue
										end
										local F, t = Q, r
										for D, s in ipairs(T) do
											if DisplayNameToKey[s] == B then
												if D < F then
													F, t = D, P
												else
												end
												break
											end
										end
										table.insert(M, P)
										Q, r = F, t
									else
									end
								else
								end
							else
							end
						else
						end
					else
					end
				end
				if r then
					print("AUTO PICK (PRIORITY INDEX):", Q)
					PressCardButton(r)
					return true
				end
				if #M > 0 then
					T = M[math.random(1, #M)]
					print("AUTO PICK (RANDOM)")
					PressCardButton(T)
					return true
				end
				if #_ > 0 then
					print("AUTO PICK (ONLY COOLDOWN CARDS)")
					PressCardButton(_[math.random(1, #_)])
					return true
				end
				return false
			end
		end
	end,
	[9] = buffer.readi32,
	[13464] = function(T, T, T, T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			return function()
				local T = DetectNpc("Dragon Hunter")
				if getgenv().QuestHunterDragon then
					local _ = DetectEmberTemplate()
					if _ then
						Instance.new("IntValue", _).Name = "Ignored"
						repeat
							wait()
							toTarget(_.Part.CFrame)
						until if _ then not _.Parent else not _
						return
					end
					if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
						local B = DetectMob("Hydra Enforcer")
						if B then
							while true do
								task.wait()
								sizepart(B)
								BringMob(B)
								UsedualFlock()
								ClickM1(B)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(B.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								local t = IsMobAlive(B)
								if (if t then not Settings["Auto Quest Dragon Hunter"] else not t) or _ then
									break
								end
							end
						else
							local B = DetectPartSpawnMob("Hydra Enforcer", true)
							if B then
								Instance.new("IntValue", B).Name = "Ignored"
								while true do
									wait()
									toTarget(B.CFrame * CFrame.new(0, 60, 0))
									local t, Q = B.Position, F.Character.HumanoidRootPart
									if
										(t - Q.Position).Magnitude <= 100
										or DetectMob("Hydra Enforcer")
										or not Settings["Auto Quest Dragon Hunter"]
										or _
									then
										break
									end
								end
								wait(1)
							else
								DeleteIgnoredMobSpawn()
							end
						end
					elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
						local B = DetectMob("Venomous Assailant")
						if B then
							while true do
								task.wait()
								sizepart(B)
								BringMob(B)
								UsedualFlock()
								ClickM1(B)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(B.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								local t = IsMobAlive(B)
								if (if t then not Settings["Auto Quest Dragon Hunter"] else not t) or _ then
									break
								end
							end
						else
							local B = DetectPartSpawnMob("Venomous Assailant", true)
							if B then
								Instance.new("IntValue", B).Name = "Ignored"
								while true do
									wait()
									toTarget(B.CFrame * CFrame.new(0, 60, 0))
									local t, Q = B.Position, F.Character.HumanoidRootPart
									if
										(t - Q.Position).Magnitude <= 100
										or DetectMob("Venomous Assailant")
										or not Settings["Auto Quest Dragon Hunter"]
										or _
									then
										break
									end
								end
								wait(1)
							else
								DeleteIgnoredMobSpawn()
							end
						end
					elseif string.find(getgenv().QuestHunterDragon, "trees") then
						local B, t = workspace.CurrentCamera, DetectTree()
						if t then
							Instance.new("IntValue", t).Name = "Ignored"
							local Q = tick()
							repeat
								task.wait()
								local r = t.WorldPivot.Position
								if F:DistanceFromCharacter(r) < 50 then
									AutoAllSkill()
								end
								if t:FindFirstChild("Meshes/plant1_Icosphere", true) then
									toTarget(t.WorldPivot)
									getgenv().AimPos = t.WorldPivot
									M.Hit = CFrame.new(B.CFrame.Position, r)
									M.Target = t
								else
									local r, D =
										(t.WorldPivot * CFrame.new(5, -20, 0)).Position,
										(t.WorldPivot * CFrame.new(0, -20, 0)).Position
									toTarget(CFrame.new(r))
									getgenv().AimPos = CFrame.new(D)
									M.Hit = CFrame.new(B.CFrame.Position, D)
									M.Target = t
								end
							until (if t then not t.Parent else not t)
								or not Settings["Auto Quest Dragon Hunter"]
								or _
								or t:GetAttribute("AlreadyDestroyedClient")
								or tick() - Q >= 15
						end
					end
				elseif F:DistanceFromCharacter(T.HumanoidRootPart.Position) > 8 then
					toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4))
				else
					local T = game:GetService("ReplicatedStorage")
						:WaitForChild("Modules")
						:WaitForChild("Net")
						:WaitForChild("RF/DragonHunter")
						:InvokeServer(unpack({ [1] = { Context = "Check" } }))
					if if T then T and not T.Text else not T then
						getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage")
							:WaitForChild("Modules")
							:WaitForChild("Net")
							:WaitForChild("RF/DragonHunter")
							:InvokeServer(unpack({ [1] = { Context = "RequestQuest" } })).Text
					else
						getgenv().QuestHunterDragon = T.Text
					end
				end
			end
		end
	end,
	[20] = buffer.writestring,
	[13538] = function(T, T, T)
		return function(T)
			return function()
				if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage") then
					if
						(
							game.Players.LocalPlayer.Character.HumanoidRootPart.Position
							- game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position
						).Magnitude <= 1000
					then
						for T, T in pairs(game.Workspace.Enemies:GetChildren()) do
							if IsMobAlive(T) then
								if
									(
										T.HumanoidRootPart.Position
										- game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position
									).Magnitude <= 1000
								then
									return T
								end
							end
						end
					end
				end
			end
		end
	end,
	[105] = function(T, T, T)
		return function(T)
			local F = T[1]
			local M = T[2]
			return function(T)
				local _ = F.Character:FindFirstChild("Portal-Portal") or F.Backpack:FindFirstChild("Portal-Portal")
				if not _ then
					return nil
				end
				if _.Parent ~= F.Character then
					F.Character:FindFirstChildOfClass("Humanoid"):EquipTool(_)
				end
				_ = F.PlayerGui.Main:FindFirstChild("Gateway")
				if not _ then
					return nil
				end
				for F = 1, 3, 1 do
					if _.Visible then
						break
					end
					local F, B = Enum.KeyCode, game
					M:SendKeyEvent(true, F.C, false, B)
					task.wait(0.06)
					B, F = Enum.KeyCode, game
					M:SendKeyEvent(false, B.C, false, F)
					F = tick() + 1.2
					repeat
						task.wait(0.1)
					until _.Visible or tick() > F
				end
				if not _.Visible then
					return nil
				end
				local F = _:FindFirstChild("MainContent")
				local M = F and (F:FindFirstChild("ScrollingFrame"))
				for B, B in ipairs(T) do
					F = M and M:FindFirstChild(tostring(B))
					if F and (F:IsA("GuiButton")) then
						for T, T in pairs(getconnections(F.MouseButton1Click)) do
							pcall(function()
								T.Function()
							end)
						end
						return B
					end
				end
				for T, T in pairs(getconnections(_.Header.Exit.MouseButton1Click)) do
					pcall(function()
						T.Function()
					end)
				end
				return nil
			end
		end
	end,
	[4748] = function(T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			return function()
				local T = CheckItemInventory("Tushita")
				if if T then not CheckItemInventory("Yama") else not T then
					WarnOnce("AutoCDKItems", "Auto CDK: can ca Tushita va Yama truoc.")
					wait(5)
					return
				end
				if CheckItemInventory("Tushita") and CheckItemInventory("Yama") then
					T = CheckMasterSword("Yama", 350)
					if if T then not CheckMasterSword("Tushita", 350) else not T then
						WarnOnce("AutoCDKMastery", "Auto CDK: nang mastery ca Yama va Tushita len 350.")
						wait(5)
						return
					end
					if not (F.Character:FindFirstChild("Tushita")) then
						if not (F.Backpack:FindFirstChild("Tushita")) then
							if not (F.Character:FindFirstChild("Yama")) then
								if not (F.Backpack:FindFirstChild("Yama")) then
									WarnOnce("AutoCDKLoadSword", "Auto CDK: dang load Tushita de bat dau trial.")
									game:GetService("ReplicatedStorage").Remotes.CommF_
										:InvokeServer("LoadItem", "Tushita")
									return
								end
							end
						end
					end
					getgenv().Good =
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Good
					getgenv().Evil =
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Evil
					local T = if getgenv().Good == 4 and getgenv().Evil == 3
						then "Pedestal2"
						else if getgenv().Good == 3 then if getgenv().Evil == 4 then "Pedestal1" else nil else nil
					if T then
						WarnOnce("AutoCDKPedestal", "Auto CDK: dang dat thanh kiem vao " .. T .. ".")
						if
							(
								game:GetService("Workspace").Map.Turtle.Cursed[T].Position
								- F.Character.HumanoidRootPart.Position
							).Magnitude < 10
						then
							fireproximityprompt(game:GetService("Workspace").Map.Turtle.Cursed[T].ProximityPrompt)
						else
							toTarget(game:GetService("Workspace").Map.Turtle.Cursed[T].CFrame)
						end
					end
					if require(game.ReplicatedStorage.DialogueController).Active then
						game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
						game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
					end
					if getgenv().Good == 4 and getgenv().Evil == 4 then
						local T, _, B, t =
							game:GetService("Workspace").Map.Turtle.Cursed, next, game.Workspace.Enemies:GetChildren()
						local Q
						for r, r in _, B, t do
							if r.Name == "Cursed Skeleton Boss" then
								if IsMobAlive(r) then
									Q = r
									break
								end
							end
						end
						if Q then
							WarnOnce("AutoCDKFinalBoss", "Auto CDK: dang danh Cursed Skeleton Boss.")
							while true do
								task.wait()
								sizepart(Q)
								equiptool(NameWeapon("Sword"))
								ClickM1(Q)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(
										CFrame.new(Q.HumanoidRootPart.Position)
											* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
									)
								else
									toTarget(CFrame.new(Q.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
								end
								B = IsMobAlive(Q)
								if if B then not Settings["Auto CDK"] else not B then
									break
								end
							end
							return
						end
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer("CDKQuest", "StartTrial", "Evil")
						if T.PlacedGem.Transparency == 0 then
							CDKGemSeenAt = CDKGemSeenAt or os.clock()
						else
							CDKGemSeenAt = nil
						end
						t = CDKGemSeenAt
						if if t then os.clock() - CDKGemSeenAt < 1 else not t then
							WarnOnce(
								"AutoCDKFinalPedestal",
								"Auto CDK: ca hai trial xong; dang den Pedestal3 de dat gem."
							)
							if (T.Pedestal3.Position - F.Character.HumanoidRootPart.Position).Magnitude > 10 then
								toTarget(T.Pedestal3.CFrame)
							elseif not CDKGemSeenAt then
								if os.clock() - (CDKPromptAt or 0) > 2 then
									CDKPromptAt = os.clock()
									WarnOnce("AutoCDKPlaceGem", "Auto CDK: dang kich hoat Pedestal3 de dat gem.")
									fireproximityprompt(T.Pedestal3.ProximityPrompt)
								end
							end
							return
						end
						WarnOnce(
							"AutoCDKFinalBossWait",
							"Auto CDK: gem da dat; dang cho Cursed Skeleton Boss xuat hien."
						)
						toTarget(T.BossSpawn.CFrame)
						if os.clock() - (CDKEntranceAt or 0) > 2 then
							CDKEntranceAt = os.clock()
							M.TouchPortalPart(F.Character.HumanoidRootPart, T.EntranceTouch)
						end
						return
					end
					if getgenv().Good ~= 4 and getgenv().Good ~= -2 then
						if getgenv().Good == -3 then
							WarnOnce("AutoCDKGood3", "Auto CDK: Good Trial 3/5 - Boat Quest.")
						elseif getgenv().Good == -4 then
							WarnOnce("AutoCDKGood4", "Auto CDK: Good Trial 4/5 - Pirate Raid Castle.")
						elseif getgenv().Good == -5 then
							WarnOnce("AutoCDKGood5", "Auto CDK: Good Trial 5/5 - Heavenly Dimension.")
						else
							WarnOnce("AutoCDKGoodProgress", "Auto CDK: dang bat dau Good Trial.")
						end
						if CDKSwapSword("Tushita") then
							return
						end
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer("CDKQuest", "StartTrial", "Good")
						if getgenv().Good == -3 then
							QuestGood3()
						elseif getgenv().Good == -4 then
							QuestGood4()
						elseif getgenv().Good == -5 then
							Questgood5()
						end
					else
						if getgenv().Evil == -3 then
							WarnOnce("AutoCDKEvil3", "Auto CDK: Evil Trial 3/5 - Marine Commodore.")
						elseif getgenv().Evil == -4 then
							WarnOnce("AutoCDKEvil4", "Auto CDK: Evil Trial 4/5 - Haze.")
						elseif getgenv().Evil == -5 then
							WarnOnce("AutoCDKEvil5", "Auto CDK: Evil Trial 5/5 - Hell Dimension.")
						else
							WarnOnce("AutoCDKEvilProgress", "Auto CDK: dang bat dau Evil Trial.")
						end
						if getgenv().Evil ~= 3 then
							if getgenv().Evil ~= 4 then
								if CDKSwapSword("Yama") then
									return
								end
							end
						end
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer("CDKQuest", "StartTrial", "Evil")
						if getgenv().Evil == -3 then
							QuestEvil3()
						elseif getgenv().Evil == -4 then
							QuestEvil4()
						elseif getgenv().Evil == -5 then
							spawn(function()
								game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
							end)
							QuestEvil5()
						end
					end
				end
			end
		end
	end,
	u = function(T, F, M, _, B, t, Q, r, D)
		if Q <= 143 then
			if Q <= 142 then
				return 74, 1 + M, F, t, r
			else
				local P = T[64](_, M + 2)
				return 128 > P and 121 or 126, M, P, t, r
			end
		elseif Q <= 144 then
			local P = T[64](_, M + 1)
			return P < 128 and 38 or 61, M, F, P, r
		elseif Q <= 145 then
			local Q = T[64](_, M + 2)
			return 128 > Q and 137 or 47, M, F, t, Q
		else
			B[r] = D
			return 122, M, F, t, r
		end
	end,
	[96] = string.gmatch,
	vJ = function(T, F, M, _, B, t, Q)
		if F <= 37 then
			return B <= 166 and 205 or 124, t
		else
			local F, B, r = 1 + Q, (t + 198) % 256, 0
			T[42](T.pD, 0, (T[8](3334915782, T[72](_, F + 0), T.YD[B])))
			F = T.iD[B]
			return 198, (T[72](T.pD, M))
		end
	end,
	cJ = function(T, F, M, _, B, t, Q, r)
		if M <= 39 then
			local D = T[64](F, 1 + r)
			return D >= 128 and 163 or 90, r, Q, t, D
		elseif M <= 40 then
			return B > 21 and 126 or 186, r, Q, t, _
		else
			local M, D, P = T[42], T.pD, T[72](F, B + r)
			M(D, B, (T[8](T.YD[t], P, Q)))
			D, M = T.iD[t], T.pD
			local F, B = T[72](M, _), T[72](M, 4)
			if B == 0 then
				return 198, r, Q, F, _
			else
				return 4, F, B, t, _
			end
		end
	end,
	[72] = buffer.readu32,
	B = { 49885, 2209698615, 1215317236, 125903654, 2540552210, 2598107011, 4071542640, 1699484485, 3952636379 },
	[49] = function(T, T, T, T, T)
		return function(T, T)
			local F = T[1]
			return function(T, M)
				local _ = F.Character
					and F.Character:FindFirstChild("HumanoidRootPart")
					and T
					and T:FindFirstChild("HumanoidRootPart")
					and T.Humanoid.Health > 0
					and (F.Character.HumanoidRootPart.Position - T.HumanoidRootPart.Position).Magnitude < (M or 70)
				if _ then
					if getgenv().SmartMob ~= T then
						getgenv().SmartMob = T
						getgenv().SmartHealth = T.Humanoid.Health
						getgenv().SmartTime = tick()
						M = NameWeapon("Blox Fruit", true)
						if
							M
							and (
								string.find(M.Name, "Kitsune")
								or string.find(M.Name, "Leopard")
								or string.find(M.Name, "Mammoth")
								or string.find(M.Name, "Dough")
							)
						then
							getgenv().YPosFruit = 7
						else
							getgenv().YPosFruit = 20
						end
					elseif T.Humanoid.Health < getgenv().SmartHealth then
						getgenv().SmartHealth = T.Humanoid.Health
						getgenv().SmartTime = tick()
					elseif tick() - getgenv().SmartTime > 1.5 then
						getgenv().YPosFruit = math.max(0, (getgenv().YPosFruit or 20) - 5)
						getgenv().SmartTime = tick()
					end
				end
				return _
			end
		end
	end,
	OJ = function(T, F, M, _, B, t, Q, r, D, P, s, A)
		if D <= 21 then
			if D <= 20 then
				local E = T[64](A, r)
				return E >= 128 and 24 or 11, s, B, _, E, t
			else
				local r = _ - 128
				local A = P * 128 + r
				return 25, s, 2 + B, A, P, t
			end
		elseif D <= 22 then
			local r, D, A = M[5], M[3], M[1]
			local E, v = r + D, D <= 0
			r, D = E >= A, E <= A
			A = v and r or not v and D
			M[5] = E
			if A then
				return 28, s, B, _, P, E
			else
				return 30, s, B, _, P, t
			end
		else
			local M, _ = Q[6][F], Q[5]
			local F = 1 + M
			M = T[64](_, F)
			return 128 <= M and 18 or 14, _, F, M, P, t
		end
	end,
	b = function(T, F, M, _, B, t, Q, r, D, P, s)
		if r <= 61 then
			if r <= 60 then
				local A = T[64](Q, 1 + _)
				return A < 128 and 57 or 89, P, _, A, t, M, s
			else
				local A = T[64](Q, 2 + B)
				return A < 128 and 70 or 53, P, _, B, t, M, A
			end
		elseif r <= 62 then
			local Q = B - 128 + 128 * t
			return 64, P, _ + 2, Q, t, M, s
		elseif r <= 63 then
			local Q, r = M - 128, 16384 * (F - 128)
			local F = D * 128 + (r + Q)
			return 80, P, _, B + 3, t, F, s
		else
			local F, t, Q = T[109](B), T[109](B), 1 + 0
			return 67, { 1 - Q, Q, nil, B + 0, P }, _, F, t, M, s
		end
	end,
	bJ = function(T, F, M, _, B, t, Q)
		if t <= 50 then
			if t <= 49 then
				return 15 < Q and 40 or 143, M, B, _
			else
				local r = 1 + B
				local D, P, P = T[64](F, r), 1 + r, B + 2
				r = T[64](F, P)
				return 128 > r and 165 or 6, D, P, r
			end
		elseif t <= 51 then
			return 34 < Q and 157 or 49, M, B, _
		else
			return 198, M, B, M + 4294967296 * B
		end
	end,
	[80] = function(T, F, F, F, F)
		return function(F)
			local M = F[1]
			local _ = F[2]
			local B = F[3]
			return function(F)
				if not Settings["Bring Mob"] then
					return
				end
				if F then
					if M[4][M[6]] ~= F then
						M[4][M[6]] = F
						_[4][_[6]] = DetectPartMobBring(F.Name, F, true).CFrame
						if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
							if B.Character:FindFirstChild("RaceTransformed") then
								if B.Character.RaceTransformed.Value then
									_[4][_[6]] = getcenter(F.Name)
								end
							end
						end
						DeleteIgnoredMob()
					end
				end
				if DaBringMob then
					delay(0.1, function()
						getgenv().DaBringMob = false
					end)
					return
				end
				local M = {}
				if not (F:FindFirstChild("Ignored")) then
					table.insert(M, F)
				end
				local t = Settings["Bring Mob Count"] or 2
				local Q, r = if t > 2 then 350 else 200
				if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
					if B.Character:FindFirstChild("RaceTransformed") then
						if B.Character.RaceTransformed.Value then
							local D, P = 300, 6
							Q, r = D, P
						else
							r = t
						end
					else
						r = t
					end
				else
					r = t
				end
				local t, D = pairs, T[83](workspace.Enemies:GetChildren())
				for P, s in t(T:cD(D)) do
					if s ~= F then
						if s.Name == F.Name then
							if not (s:FindFirstChild("Ignored")) then
								if IsMobAlive(s) then
									if isnetworkowner2(s.HumanoidRootPart) then
										P = (s.HumanoidRootPart.Position - _[4][_[6]].Position).Magnitude
										if P <= Q then
											if #M < r then
												table.insert(M, s)
											end
										end
									end
								end
							end
						end
					end
				end
				if
					_[4][_[6]]
					and (B.Character.HumanoidRootPart.Position - F.HumanoidRootPart.Position).Magnitude <= 50
					and isnetworkowner2(B.Character.HumanoidRootPart)
				then
					if #M >= 2 then
						D = pairs
						for T, T in D(M) do
							sizepart(T)
							if isnetworkowner2(T.HumanoidRootPart) then
								HoldMob(
									T,
									_[4][_[6]] * CFrame.new((math.random() - 0.5) * 0.1, 0, (math.random() - 0.5) * 0.1)
								)
								task.spawn(function()
									local M = T.Humanoid.Health
									task.wait(2.2)
									if T.Humanoid.Health == M then
										if not (T:FindFirstChild("Ignored")) then
											ReleaseMob(T)
											T.HumanoidRootPart.CFrame = T.WorldPivot
											Instance.new("IntValue", T).Name = "Ignored"
											task.wait(0.3)
										end
									end
								end)
							else
								ReleaseMob(T)
								T.HumanoidRootPart.CFrame = T.WorldPivot
								Instance.new("IntValue", T).Name = "Ignored"
								task.wait(0.3)
							end
							getgenv().DaBringMob = true
						end
					end
					FreezeMob(F, 1000000)
				end
			end
		end
	end,
	[7975] = function(T, T, T, T)
		return function()
			return function(T)
				if not T then
					return false
				end
				if T:find("Cooldown") then
					if T:find("ZCooldown") then
						return true
					elseif T:find("XCooldown") then
						return true
					elseif T:find("CCooldown") then
						return true
					elseif T:find("VCooldown") then
						return true
					end
				end
				return false
			end
		end
	end,
	[3939] = function(T, T, T, T)
		return function(T, T, F, F)
			local F = T[1]
			return function()
				if not (RaceIgnoreShip()) then
					RaceShipHome = nil
				end
				local T = RaceIgnoreShip() and DetectRaceShip()
				if T then
					if RaceAvoidShip(T) then
						return
					end
				elseif RaceShipHome then
					if RaceAvoidShip(T) then
						return
					end
				end
				T = DetectRaceThreat()
				if T then
					RaceFightThreat(T)
					return
				end
				local M, _ = DetectSeabeast(), checkboat()
				if M then
					repeat
						task.wait()
						TeleportSeaEvents(M)
						T = M:FindFirstChild("HumanoidRootPart")
						getgenv().AimPos = CFrame.new(T.Position.X, 40, T.Position.Z)
						if F:DistanceFromCharacter(T.Position) < 400 then
							AutoAllSkill()
						end
					until (if M then not M.Parent else not M)
						or SeaTargetGone(M)
						or not Settings["Auto Upgrade Race V2-V3"]
						or DetectRaceThreat()
						or RaceIgnoreShip() and DetectRaceShip()
				elseif _ then
					local T = CFrame.new(753.0653686523438, _.WorldPivot.Y, 6994.5146484375)
					if (_.VehicleSeat.Position - T.Position).Magnitude > 50 then
						_.VehicleSeat.CFrame = T
					elseif not F.Character.Humanoid.Sit then
						toTarget(_.VehicleSeat.CFrame)
					end
				else
					local T = CFrame.new(-11.94833755493164, 10.293913841247559, 2957.010498046875)
					if (T.Position - F.Character.HumanoidRootPart.Position).Magnitude > 8 then
						toTarget(T)
					else
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
					end
				end
			end
		end
	end,
	[123] = function(T, T, T, T)
		return function()
			return function(T)
				require(game:GetService("ReplicatedStorage").Notification)
					.new(
						"<Color=Red>Banana Hub : "
							.. (getgenv().__BF_UiVietnamese and "\196\144\225\187\149i m\195\161y ch\225\187\167" or "Hop Server")
							.. "<Color=/>"
					)
					:Display()
				local F, M, _ = game.PlaceId, {}, ""
				local B = os.date("!*t").hour
				local t = pcall(function()
					M = game:GetService("HttpService"):JSONDecode(readfile("Banana Cat Hub/NotSameServers.json"))
				end)
				if not t then
					table.insert(M, B)
					writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(M))
				end
				function HopServerLess()
					local t, Q =
						if _ == ""
							then game.HttpService:JSONDecode(
								game:HttpGet(
									"https://games.roblox.com/v1/games/"
										.. F
										.. "/servers/Public?sortOrder=Asc&limit=100"
								)
							)
							else game.HttpService:JSONDecode(
								game:HttpGet(
									"https://games.roblox.com/v1/games/"
										.. F
										.. "/servers/Public?sortOrder=Asc&limit=100&cursor="
										.. _
								)
							),
						""
					if t.nextPageCursor then
						if t.nextPageCursor ~= "null" then
							if t.nextPageCursor ~= nil then
								_ = t.nextPageCursor
							end
						end
					end
					local F, _ = pairs, t.data
					local t = 0
					for r, D in F(_) do
						r = true
						Q = tostring(D.id)
						if tonumber(D.maxPlayers) > tonumber(D.playing) then
							if tonumber(D.playing) <= 3 then
								local F, _, D = M, t, r
								for r, r in pairs(F) do
									if _ ~= 0 then
										D = if Q == tostring(r) then false else D
									else
										if tonumber(B) ~= tonumber(r) then
											pcall(function()
												delfile("Banana Cat Hub/NotSameServers.json")
												M = {}
												table.insert(M, B)
											end)
										end
									end
									_ = _ + 1
								end
								if D == true then
									table.insert(M, Q)
									wait()
									pcall(function()
										writefile(
											"Banana Cat Hub/NotSameServers.json",
											game:GetService("HttpService"):JSONEncode(M)
										)
										wait()
										if not T then
											if HoldingChalice() then
												return
											end
										end
										game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", Q)
										getgenv().limit_type("clearAll")
									end)
									wait(4)
								end
								t = _
							else
							end
						else
						end
					end
				end
				while wait() do
					if not T and HoldingChalice() then
						return
					end
					HopServerLess()
				end
			end
		end
	end,
	X = function(T, F, M, _, B, t, Q, r, D, P, s, A, E)
		if t <= 119 then
			local v = Q - 665
			local j, m, q = T[109](v), T[109](v), 1 + 0
			local n = 1 - q
			return 51, { v + 0, n, q, nil, B }, F, s, j, m, r
		elseif t <= 120 then
			local t = T[64](_, 3 + F)
			local T, _, v, j, m = (r - 128) * 2097152, (E - 128) * 128, P - 128, 16384 * (t % 128), t % 128
			local P = (t - m) * 2097152
			m = v + j + T + (_ + P)
			return 146, B, 4 + F, s, Q, D, m
		else
			local T, _, t = s - 128, (A - 128) * 16384, M * 128
			local M = _ + T + t
			return 116, B, F + 3, M, Q, D, r
		end
	end,
	kD = function(T, F, M, _, B, t, Q, r, D)
		if M <= 34 then
			local P = T[64](F, 3 + r)
			local s, A, E, v = (B - 128) * 2097152, 128 * (D - 128), t - 128, 16384 * (P % 128)
			local D = A + (P - P % 128) * 2097152 + E + (v + s)
			return 33, 4 + r, D, t, Q
		elseif M <= 35 then
			local M, D = t - 128, 16384 * (Q - 128)
			local P = 128 * _ + (M + D)
			return 4, r + 3, B, P, Q
		else
			local M = T[64](F, 2 + r)
			return M >= 128 and 20 or 21, r, B, t, M
		end
	end,
	[14265] = function(T, T, T, T)
		return function(T, F, F)
			local F = T[1]
			return function()
				local T, M =
					F:GetNearestNPC(game.Players.LocalPlayer.Character.HumanoidRootPart.Position, 2600)[1], math.floor
				local _ = (F:GetDistance(T) - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude
					/ 10
				return (M(_))
			end
		end
	end,
	r = function(T, F, M, _, B, t, Q, r, D, P, s)
		if t <= 71 then
			if t <= 70 then
				local A, E = M - 128, (P - 128) * 16384
				local v = 128 * B + E + A
				return 74, s, D, Q, r + 3, _, v, P
			else
				local B = T[64](F, 1 + r)
				return 128 <= B and 124 or 35, s, D, Q, r, B, M, P
			end
		elseif t <= 72 then
			local B = T[64](F, 0)
			return 128 <= B and 33 or 99, s, nil, B, r, _, M, P
		elseif t <= 73 then
			return Q ~= 2 and 28 or 102, s, D, Q, r, _, M, P
		else
			local F = M - 665
			local M, B, t = T[109](F), T[109](F), 1 + 0
			return 41, { nil, t, 1 - t, s, F + 0 }, D, Q, r, _, M, B
		end
	end,
	[4667] = function(T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			return function()
				if not StackFarmOther then
					return
				end
				local T = {}
				for _, B in next, Settings["Select Mob"], nil do
					B = _:gsub(" %pLv. %d+%p", "")
					table.insert(T, B)
				end
				local _ = DetectMob(T)
				if _ then
					while true do
						task.wait()
						sizepart(_)
						BringMob(_)
						UsedualFlock()
						ClickM1(_)
						if Settings["Select Weapon"] == "Blox Fruit" then
							toTarget(
								CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0)
							)
						else
							toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
						end
						local B = IsMobAlive(_)
						if (if B then not Settings["Kill Mob"] else not B) or not StackFarmOther then
							break
						end
					end
				elseif typeof(T) == "table" then
					if #F[4][F[6]] >= #T then
						F[4][F[6]] = {}
						return
					end
					local _ = DetectPartSpawnMob(DetectNameTablePart(T))
					if _ then
						table.insert(F[4][F[6]], DetectNameTablePart(T))
						while true do
							wait()
							toTarget(_.CFrame * CFrame.new(0, 60, 0))
							local F, B = _.Position, M.Character.HumanoidRootPart
							if (F - B.Position).Magnitude <= 100 or DetectMob(T) or not Settings["Kill Mob"] then
								break
							end
						end
						wait(1)
					end
				else
					local F = DetectPartSpawnMob(T, true)
					if F then
						Instance.new("IntValue", F).Name = "Ignored"
						while true do
							wait()
							toTarget(F.CFrame * CFrame.new(0, 60, 0))
							local _, B = F.Position, M.Character.HumanoidRootPart
							if (_ - B.Position).Magnitude <= 100 or DetectMob(T) or not Settings["Kill Mob"] then
								break
							end
						end
						wait(1)
					else
						DeleteIgnoredMobSpawn()
					end
				end
			end
		end
	end,
	iD = {},
	[4047] = function(T, T, T, T, T)
		return function(T, T)
			return function()
				if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Strength") then
					StrengthPart = game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"]
					if
						(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - StrengthPart.Position).Magnitude
						<= 1000
					then
						for T, T in pairs(game.Workspace.Enemies:GetChildren()) do
							if IsMobAlive(T) then
								if (T.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
									return T
								end
							end
						end
					end
				end
			end
		end
	end,
	[15] = coroutine.status,
	[10745] = function(T, T, T, T, T)
		return function(T, T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				local T, B, t, Q = {}, {}, F() or {}, ipairs
				for F, r in Q(t) do
					if type(r) == "table" then
						F = M(r.Name or "")
						local M = if F ~= "" then if F:find("-", 1, true) then F:split("-")[1] else F else F
						if r.Type == "Blox Fruit" then
							local t = tonumber(getgenv().tablefruitausea3[F])
							if t then
								if t >= _.FruitMinValue then
									table.insert(T, { Name = M, Value = t })
								end
							end
						else
							local t = GetWeaponRarity(F)
							if t >= _.ItemMinRarity then
								table.insert(B, { Name = M, Rarity = t })
							end
						end
					end
				end
				table.sort(T, function(F, M)
					return (F.Value or 0) > (M.Value or 0)
				end)
				table.sort(B, function(F, M)
					return (F.Rarity or 0) > (M.Rarity or 0)
				end)
				return T, B
			end
		end
	end,
	SD = function(T, F, M, _, B, t, Q)
		if M <= 14 then
			if M <= 13 then
				local r = T[64](Q, F)
				return 2, r >= 128 and 19 or 25, B, r
			else
				local r = (_ + F * Q) % 256
				local D = (r * Q + _) % 256
				local P = (_ + D * Q) % 256
				local s, A, E, v = (_ + P * Q) % 256, T.YD, 256 * D, P * 65536
				A[F] = 16777216 * s + (E + (v + r))
				T.iD[F] = s
				return 2, 18, B, t
			end
		elseif M <= 15 then
			local _ = T[64](Q, F + 2)
			return 2, 128 <= _ and 34 or 30, B, _
		elseif M <= 16 then
			return 1
		else
			return 2, 29, B[1], t
		end
	end,
	[16] = bit32.bor,
	C = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v)
		if D <= 87 then
			if D <= 86 then
				local j = T[64](t, 1 + P)
				return j < 128 and 123 or 145, Q, E, P, v, A, _, j
			else
				local j, m, q = _ - 128, (B - 128) * 16384, 128 * F
				local F = m + j + q
				return 45, Q, E, 3 + P, v, A, F, s
			end
		elseif D <= 88 then
			local F
			local B = Q[7]
			if 0 ~= r then
				return 73, F, E, P, B, A, _, s
			else
				return 151, Q, B, P, v, A, _, s
			end
		elseif D <= 89 then
			local F = T[64](t, E + 2)
			return 128 <= F and 162 or 39, Q, E, P, v, F, _, s
		else
			r[A] = M
			return 6, Q, E, P, v, A, _, s
		end
	end,
	[7978] = function(T, T, T, T, T)
		return function(T, T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			return function()
				local T = ipairs
				for B, t in T(F) do
					while _G.autoDrive and task.wait(0.1) do
						local T = checkboatFind()
						if not T then
							return
						end
						B = M(T, t)
						if (T.PrimaryPart.Position - t).Magnitude < 10 then
							T.PrimaryPart.ThrottleFloat = 0
							T.PrimaryPart.Throttle = 0
							break
						end
						spawn(function()
							T.VehicleSeat.MaxSpeed = Settings["Speed Boat Auto Drive"] or 300
							NoclipBoat(T)
						end)
						if math.abs(B) > 5 then
							_(T, t)
							T.PrimaryPart.ThrottleFloat = 0
							T.PrimaryPart.Throttle = 0
						else
							T.PrimaryPart.ThrottleFloat = 1
							T.PrimaryPart.Throttle = 1
						end
					end
				end
			end
		end
	end,
	[4] = function(T, T, T, T)
		return function(T)
			return function(T, F)
				local M = {}
				for _, _ in ipairs(F) do
					M[_] = { Title = _, KeyName = _, Min = 0, Max = 5, Default = Settings["Skill " .. _ .. " " .. T]
						or 0.5, Precise = true }
				end
				HoldSkillsSection.CreateDropdown({ Title = "Set Delay " .. T, List = M, Slider = true }, function(F, F)
					if F then
						if F.KeyName then
							SaveSettings("Skill " .. F.KeyName .. " " .. T, F.Default)
						end
					end
				end)
			end
		end
	end,
	[55] = buffer.writei32,
	o = function(T, F, M, _, B, t, Q, r, D, P)
		if F <= 11 then
			if F <= 10 then
				return 91, 1 + r, _, D, M, B
			else
				local s = B - 128 + 128 * Q
				return 80, r, _, 2 + D, M, s
			end
		elseif F <= 12 then
			local Q = T[64](P, D)
			return 128 <= Q and 136 or 84, r, _, D, Q, B
		elseif F <= 13 then
			return 69, r, _, D + 1, M, B
		else
			local F, Q = T[64](P, 3), 2097152 * (_ - 128)
			local T, _, P, s = 128 * (D - 128), t - 128, F % 128 * 16384, 2097152 * (F - F % 128)
			return 88, r, Q + (T + P + (_ + s)), 4, M, B
		end
	end,
	[127] = string.char,
	GD = function(T, ...)
		local F, M, _, B, t, Q, r, D, P, s, A = T:WD()
		local E, v, j, m, q, n, H, a, L, b, U = M, _, T[83](...), B, t, Q, r, D, P, s, A
		while F do
			if E <= 17 then
				if E <= 8 then
					if E <= 3 then
						E, m, n, a = T:xD(n, H, E, m, L, q, a)
					else
						E, v, m, q, n, a, L, U = T:vD(a, n, H, q, E, U, L, v, m, b)
					end
				elseif E <= 12 then
					_ = T[83](T:gD(a, L, E, H, n, m, v, q, T:cD(j)))
					s, Q, A, P, M, r, B = T:cD(_)
					E, v, m, q, n, H, L = s, Q, A, P, M, r, B
				else
					local F, M, _, B = T:SD(n, E, q, v, L, m)
					if F == 2 then
						E, v, L = M, _, B
					elseif F == 1 then
						return m
					end
				end
			elseif E <= 26 then
				if E <= 21 then
					if E <= 19 then
						E, n, b = T:bD(E, b, n, m, v)
					else
						E, n, a = T:DD(E, L, a, m, n, b)
					end
				else
					E, m, n, a = T:rD(m, a, n, E)
				end
			elseif E <= 31 then
				E, m, n, H, a = T:wD(a, m, H, n, E, L, q)
			elseif E <= 33 then
				E, v, n, H, L = T:dD(E, b, v, L, q, m, H, n, U)
			else
				E, n, H, L, b = T:kD(m, E, U, H, L, b, n, a)
			end
		end
	end,
	[9722] = function(T, T, T, T)
		return function(T, T)
			return function()
				if not (game.workspace.Map:FindFirstChild("MysticIsland")) then
					return nil
				end
				for T, T in pairs(game:GetService("Workspace").Map.MysticIsland:GetDescendants()) do
					if T:IsA("MeshPart") then
						if T.MeshId == "rbxassetid://6745037796" then
							return T
						end
					end
				end
			end
		end
	end,
	[63] = buffer.tostring,
	S = function(T, F, M, _, B, t, Q, r, D)
		if B <= 56 then
			if B <= 55 then
				local P = T[64](F, t)
				return P >= 128 and 66 or 85, t, M, Q, _, P, r
			else
				return 32, t, M, 1 + Q, _, D, r
			end
		elseif B <= 57 then
			local P = M - 128 + 128 * Q
			return 91, t + 2, P, Q, _, D, r
		elseif B <= 58 then
			local B = T[64](F, Q + 1)
			return B < 128 and 25 or 75, t, M, Q, _, D, B
		else
			local T = _ - 128 + D * 128
			return 90, t, M, 2 + Q, T, D, r
		end
	end,
	nJ = function(T, F, M, _, B, t, Q, r, D, P, s, A, E, v)
		if t <= 129 then
			if t <= 128 then
				local j = T[64](A, 1 + r)
				return 128 <= j and 146 or 20, B, _, j, E, A, M, s, D, Q, P, v
			else
				local r = T[64](A, F + 1)
				if r >= 128 then
					return 207, B, _, F, E, A, r, s, D, Q, P, v
				else
					return 19, B, _, F, E, r, M, s, D, Q, P, v
				end
			end
		elseif t <= 130 then
			local t, r, j, m = _ + 1, (164 + F) % 256, 2762253476, 0
			local q, n, H = T[42], T.pD, T[72](A, m + t)
			q(n, m, (T[8](T.YD[r], j, H)))
			n = T.iD[r]
			m = 4
			return 31, B, t, j, n, A, m, T[42], T.pD, T[72](A, t + m), T.YD[n], T[8]
		else
			local t, r = T[109](_ * 3), 1 + 0
			local T = 1 - r
			return 84, { r, nil, B, _ + 0, T }, t, F, E, A, M, s, D, Q, P, v
		end
	end,
	[31] = 0,
	[11658] = function(T, T, T)
		return function(T)
			local F = T[1]
			local M = T[2]
			return function()
				if not StackFarmOther then
					return
				end
				local T = Settings["Value Collect Chest to Hop"] or 20
				if CheckNameBoss("Darkbeard") then
					if Settings["Attack Darkbeard"] then
						F[4][F[6]] = T
						return
					end
				end
				if DetectItemPlr("Fist of Darkness") then
					if Settings["Summon Darkbeard"] then
						F[4][F[6]] = T
						return
					end
				end
				if DetectItemPlr("Fist of Darkness") then
					if Settings["Tween Safe if have Items"] then
						return
					end
				elseif DetectItemPlr("God's Chalice") then
					if Settings["Tween Safe if have Items"] then
						return
					end
				end
				if not (SummonPending()) then
					if F[4][F[6]] then
						if F[4][F[6]] >= T then
							if Settings["Auto Chest Hop"] then
								HopServer(nil, SummonPending)
								return
							end
						end
					end
				end
				T = GetNearestChest()
				if T then
					F[4][F[6]] += 1
					local F
					repeat
						task.wait()
						if
							(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - T.Position).Magnitude <= 5
						then
							if F then
								if tick() - F >= 5 then
									Instance.new("IntValue", T).Name = "Ignored"
									wait(0.1)
								end
							else
								F = tick()
							end
							if not Settings["Use Method Teleport"] then
								local F, _ = game, game
								F:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, _)
								wait()
								_, F = game, game
								_:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, F)
							end
							TweenManager.CancelCurrent()
						else
						end
						if Settings["Use Method Teleport"] then
							M.Character.HumanoidRootPart.CFrame = T.CFrame
							TweenManager.CancelCurrent()
						else
							toTarget(T.CFrame, true)
						end
					until (if T then not T.Parent else not T)
						or not Settings["Auto Chest"]
						or T:GetAttribute("IsDisabled")
						or T:FindFirstChild("Ignored")
						or not T:FindFirstChild("TouchInterest")
						or not StackFarmOther
				else
					local T = PathFindChest()
					if T then
						toTarget(T.Part.CFrame)
						if
							(T.Part.Position - M.Character.HumanoidRootPart.Position).Magnitude <= 100
							or GetNearestChest()
						then
							Instance.new("IntValue", T).Name = "Ignored"
						end
					else
						for T, T in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
							if T:FindFirstChild("Ignored") then
								T:FindFirstChild("Ignored"):Destroy()
							end
						end
					end
				end
			end
		end
	end,
	[10395] = function(T, T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			return function()
				local T = 0
				while true do
					if T <= 0 then
						F[4][F[6]](M[4][M[6]])
						T = 1
					else
						return
					end
				end
			end
		end
	end,
	a = function(T, F, M, _, B, t, Q, r, D, P, s)
		if Q <= 153 then
			if Q <= 152 then
				return 9, s[3], B, t, _, M, D
			else
				local t = T[64](P, _ + 2)
				return t >= 128 and 31 or 94, s, B, _, t, M, D
			end
		elseif Q <= 154 then
			local t = B - 128
			return 88, s, 128 * _ + t, 2, F, M, D
		elseif Q <= 155 then
			local t = T[64](P, 1 + _)
			return 128 <= t and 101 or 30, s, B, _, F, M, t
		else
			local T = M - 128
			local M = r * 128 + T
			return 69, s, B, 2 + _, F, M, D
		end
	end,
	[13924] = function(T, T, T, T)
		return function(T, T)
			return function(T)
				if
					(Vector3.new(0, T:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude
					<= 175
				then
					toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 200, 50))
				else
					toTarget(CFrame.new(T.HumanoidRootPart.Position.X, 140, T.HumanoidRootPart.Position.Z))
				end
			end
		end
	end,
	cD = function(T, F)
		return T[46](F, 1, F.n)
	end,
	jJ = function(T, F, M, _, B, t, Q, r, D, P)
		if M then
			if F <= 119 then
				local M, s, A, E = 1 + B, (84 + Q) % 256, 1414812756, 0
				T[42](T.pD, E, (T[8](T[72](D, M + E), T.YD[s], A)))
				return 36, r, M, A, T.iD[s], D, 4
			elseif F <= 120 then
				return 116, r, B, Q, _, 1 + D, t
			else
				local M = T[64](D, B + 1)
				if 128 <= M then
					return 100, r, B, Q, _, D, M
				else
					return 107, r, B, Q, _, M, t
				end
			end
		elseif F <= 122 then
			local M = T[64](P, 2)
			return M < 128 and 94 or 25, r, B, M, _, D, t
		elseif F <= 123 then
			local F = B + 1
			local M = T[64](D, F)
			return 128 > M and 28 or 69, F, M, Q, _, D, t
		else
			return 171 ~= t and 50 or 26, r, B, Q, _, D, t
		end
	end,
	[1683] = function(T, T, T, T, T)
		return function(T)
			local F = T[1]
			local M = T[2]
			return function()
				local T = 1
				while true do
					if T <= 1 then
						if T <= 0 then
							return
						else
							F[4][F[6]] = (607617 * F[4][F[6]] + 156748369) % 268435456
							F[4][F[6]] = (1014411 * F[4][F[6]] + 92760455) % 268435456
							F[4][F[6]], T = (736389 * F[4][F[6]] + 108388415) % 268435456, 3
						end
					elseif T <= 2 then
						F[4][F[6]] = (467949 * F[4][F[6]] + 259199373) % 268435456
						M[4][M[6]] = (1 * M[4][M[6]] + 208310440) % 268435456
						F[4][F[6]], T = (108077 * F[4][F[6]] + 197365783) % 268435456, 0
					else
						F[4][F[6]] = (37211 * F[4][F[6]] + 259546615) % 268435456
						F[4][F[6]] = (395877 * F[4][F[6]] + 40005451) % 268435456
						F[4][F[6]], T = (891133 * F[4][F[6]] + 186572001) % 268435456, 2
					end
				end
			end
		end
	end,
	[92] = function(T, T, T)
		return function(T, F)
			return function(F, M)
				spawn(function()
					local _ = T[1].Character
					M = M or NameWeapon("Gun")
					local B = _ and M and _:FindFirstChild(M)
					local t = typeof(F) == "CFrame" and { CFrame = F, Position = F.Position }
						or typeof(F) == "Instance" and (F:IsA("BasePart") and F or F:FindFirstChild("HumanoidRootPart") or F:FindFirstChild(
							"Hitbox"
						) or F:IsA("Model") and F.PrimaryPart)
						or type(F) == "table" and (F.HumanoidRootPart or F.CFrame and F.Position and F)
					if not B or not t then
						return
					elseif require(T[2].CombatUtil):IsGunReloading(B) then
						return
					end
					local F = getupvalues(require(T[3].Controllers.CombatController).Attack)[9]
					if type(F) ~= "function" then
						return
					end
					if M == "Dragonstorm" then
						local Q, r = T[4](F)
						T[3].Remotes.Validator2:FireServer(Q, r)
						T[2].Net:FindFirstChild("RE/ShootGunEvent"):FireServer(t.Position, { t })
						task.wait(B.Cooldown.Value)
						return
					end
					local T
					for Q, Q in ipairs(getupvalues(F)) do
						if type(Q) == "table" then
							if type(rawget(Q, "getTargetInfo")) == "function" then
								T = Q
								break
							end
						end
					end
					if not T then
						return
					end
					local Q, r = T.getTargetInfo, game:GetService("UserInputService")
					T.getTargetInfo = function()
						return { Part = t }
					end
					local t = {}
					t.UserInputType = r.TouchEnabled and not r.MouseEnabled and Enum.UserInputType.Touch
						or Enum.UserInputType.MouseButton1
					t.Position = Vector3.new(0.0, 0.0, 0.0)
					if M == "Skull Guitar" or M == "Cannon" then
						if type(getthreadidentity) ~= "function" then
							T.getTargetInfo = Q
							return
						elseif type(setthreadidentity) ~= "function" then
							T.getTargetInfo = Q
							return
						end
						r, _ = pcall(getthreadidentity)
						if r then
							if _ == nil then
								T.getTargetInfo = Q
								return
							end
						else
							T.getTargetInfo = Q
							return
						end
						pcall(function()
							setthreadidentity(2)
							F(B, t)
						end)
						pcall(setthreadidentity, _)
					else
						ShootGunGeneric(F, B, t)
					end
					T.getTargetInfo = Q
				end)
			end
		end
	end,
	[39] = string.format,
	WD = function(T)
		return true, 5, nil, nil, nil, nil, nil, nil, nil, nil, nil
	end,
	[89] = bit32.countrz,
	[11890] = function(T, T, T)
		return function(T)
			return function()
				if getgenv().buychip then
					if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
						if CheckInRaid() then
							return true
						end
					end
				else
					return true
				end
			end
		end
	end,
	G = function(T, T, F, M, _, B, t, Q, r, D, P)
		if Q <= 128 then
			if Q <= 127 then
				local s, A = B - 128, 16384 * (P - 128)
				local P = s + (_ * 128 + A)
				return 69, M, T + 3, r, P
			else
				local _, P = r - 128, 16384 * (D - 128)
				local D = 128 * t + (_ + P)
				return 3, M, T + 3, D, B
			end
		elseif Q <= 129 then
			return 96, M, 1 + T, r, B
		elseif Q <= 130 then
			return 80, M, T + 1, r, B
		else
			local _, t = M - 128, (T - 128) * 16384
			return 88, _ + (128 * F + t), 3, r, B
		end
	end,
	[14812] = function(T, T, T, T, T)
		return function(T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			local t = T[5]
			local Q = T[6]
			return function()
				if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
					if getgenv().turnoffnoclipBoatt then
						getgenv().turnoffnoclipBoatt = false
						local T = checkboat()
						if T then
							TurnOffNoclipBoat(T)
						end
					end
					if getgenv().RespawnVolcano then
						if Settings["Webhook Find Prehistoric Island"] then
							getgenv().RespawnVolcano = false
							WebhookFindVolcano()
						end
					end
					if getgenv().TweenBoat then
						getgenv().TweenBoat:Pause()
						getgenv().TweenBoat:Cancel()
					end
					local T = M:GetAttribute("CurrentLocation")
					if if T then M:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not T then
						local r = DetectNpc("Fossil Expert")
						if r then
							toTarget(r.HumanoidRootPart.CFrame)
							return
						end
					end
					T = DetectDragonEggs()
					if T then
						toTarget(T.Molten.CFrame)
						if M:DistanceFromCharacter(T.Molten.Position) < 8 then
							fireproximityprompt(T.Molten.ProximityPrompt)
						end
						return
					end
					if not Settings["Ignore Collect Bone"] then
						T = DetectBone()
						if T then
							if
								not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
							then
								if
									not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
								then
									toTarget(T.CFrame)
									return
								end
							end
						end
					end
					if
						M:GetAttribute("CurrentLocation") == "Prehistoric Island"
						and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
						and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
						and getgenv().CanReset
					then
						T = tick()
						repeat
							wait()
						until tick() - T >= 10
							or not Settings["Fully Event Prehistoric Island"]
							or DetectBone() and not Settings["Ignore Collect Bone"]
							or DetectDragonEggs()
						local r, D = Settings["Fully Event Prehistoric Island"] and not DetectDragonEggs()
						if r then
							local P = DetectBone()
							D = (if P then not P else not Settings["Ignore Collect Bone"])
								or Settings["Ignore Collect Bone"]
						else
							D = r
						end
						if D then
							M.Character.Humanoid.Health = 0
							getgenv().CanReset = false
						end
					end
					if DetectLava() then
						local r, D, P = next, workspace.Map.PrehistoricIsland:GetDescendants()
						for s, s in r, D, P do
							if s.Name == "TouchInterest" then
								if s.Parent.Name ~= "TrialTeleport" then
									s:Destroy()
								end
							end
						end
					end
					if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
						DeleteLava()
					end
					T = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
					if
						if T
							then not T
							else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
					then
						if
							workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")
							and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt")
						then
							toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
							if
								M:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position)
								< 8
							then
								fireproximityprompt(
									workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt,
									1
								)
								wait(3)
							end
							return
						elseif not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")) then
							if not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")) then
								local T = DetectNpc("Fossil Expert")
								if T then
									toTarget(T.HumanoidRootPart.CFrame)
									return
								end
							end
						end
					else
						getgenv().CanReset = true
						if B[4][B[6]] then
							local T = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
							while true do
								task.wait()
								toTarget(T.CFrame)
								local r = M:DistanceFromCharacter(T.Position) <= 200 or DetectGolem()
								if r or DetectRockVolcano() then
									break
								end
							end
							B[4][B[6]] = false
							return
						end
						local T = DetectGolem()
						if T then
							while true do
								task.wait()
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(0, 20, 7))
								if
									Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]"
								then
									if M:DistanceFromCharacter(T.HumanoidRootPart.Position) < 50 then
										KillRaidEnemy()
									end
								else
									equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
									getgenv().ClickM1Volcano(T)
								end
								if not getgenv().KillMobRaid then
									if Settings["Kill Aura Only Raid And Volcano"] then
										getgenv().KillMobRaid = true
										local r = Settings["Time Delay Kill"] or 5
										T.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
										delay(r, function()
											getgenv().KillMobRaid = false
										end)
									end
								end
								local r = IsMobAlive(T)
								if if r then not Settings["Fully Event Prehistoric Island"] else not r then
									break
								end
							end
						end
						T = DetectRockVolcano()
						if T then
							if Settings["Fix Volcano Safe"] then
								local r = DetectPositionVolcano()
								local D, D = CheckPosnearRock(r, M.Character.HumanoidRootPart)
								local P = CheckPosnearRock(r, T.WorldPivot)
								if M:DistanceFromCharacter(P) >= 400 then
									t[4][t[6]] = D + 1
									if D >= 7 then
										t[4][t[6]] = 1
									end
									local D = r[t[4][t[6]]]
									toTarget(CFrame.new(D))
								else
									local t = Q[math.floor(T.WorldPivot.Position.Y)]
									repeat
										task.wait()
										if M:DistanceFromCharacter((T.WorldPivot * t).Position) > 8 then
											toTarget(T.WorldPivot * t)
										end
										if M:DistanceFromCharacter(T.WorldPivot.Position) < 100 then
											AutoUseSkillFixLava()
										end
										getgenv().AimPos = T.WorldPivot
										local t = workspace.CurrentCamera
										_.Hit = T.WorldPivot
										_.Target = T
									until (if T then not T.Parent else not T)
										or not Settings["Fully Event Prehistoric Island"]
										or not RockGlowing(T)
										or DetectGolem()
									if not (DetectGolem()) then
										B[4][B[6]] = true
									end
									wait(1)
								end
							else
								local t = Q[math.floor(T.WorldPivot.Position.Y)]
								repeat
									task.wait()
									if M:DistanceFromCharacter((T.WorldPivot * t).Position) > 8 then
										toTarget(T.WorldPivot * t)
									end
									if M:DistanceFromCharacter(T.WorldPivot.Position) < 100 then
										AutoUseSkillFixLava()
									end
									getgenv().AimPos = T.WorldPivot
									local t = workspace.CurrentCamera
									_.Hit = T.WorldPivot
									_.Target = T
								until (if T then not T.Parent else not T)
									or not Settings["Fully Event Prehistoric Island"]
									or not RockGlowing(T)
									or DetectGolem()
								if not (DetectGolem()) then
									B[4][B[6]] = true
								end
							end
						end
					end
				else
					getgenv().RespawnVolcano = true
					getgenv().turnoffnoclipBoatt = true
					local T = CheckItemInventory("Volcanic Magnet")
					if if T then not T else not Settings["Ignore Craft Volcanic Magnet"] then
						if getgenv().dacoMagnet then
							local T = tick()
							repeat
								wait()
							until tick() - T >= 5 or game:GetService("Workspace").Map
								:FindFirstChild("PrehistoricIsland")
							getgenv().dacoMagnet = false
							return
						end
						if CheckCountItem("Scrap Metal", 10) then
							if not (CheckCountItem("Blaze Ember", 15)) then
								local T = workspace.NPCs:FindFirstChild("Dragon Hunter")
									or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter")
									or NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance
								if getgenv().QuestHunterDragon then
									local B = DetectEmberTemplate()
									if B then
										Instance.new("IntValue", B).Name = "Ignored"
										repeat
											wait()
											toTarget(B.Part.CFrame)
										until if B then not B.Parent else not B
										return
									end
									if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
										local t = DetectMob("Hydra Enforcer")
										if t then
											while true do
												task.wait()
												sizepart(t)
												BringMob(t)
												UsedualFlock()
												ClickM1(t)
												if Settings["Select Weapon"] == "Blox Fruit" then
													toTarget(
														CFrame.new(t.HumanoidRootPart.Position)
															* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
													)
												else
													toTarget(
														CFrame.new(t.HumanoidRootPart.Position) * CFrame.new(7, 20, 0)
													)
												end
												local Q = IsMobAlive(t)
												if
													(
														if Q
															then not Settings["Fully Event Prehistoric Island"]
															else not Q
													) or B
												then
													break
												end
											end
										else
											local t = DetectPartSpawnMob("Hydra Enforcer", true)
											if t then
												Instance.new("IntValue", t).Name = "Ignored"
												while true do
													wait()
													toTarget(t.CFrame * CFrame.new(0, 60, 0))
													local Q, r = t.Position, M.Character.HumanoidRootPart
													if
														(Q - r.Position).Magnitude <= 100
														or DetectMob("Hydra Enforcer")
														or not Settings["Fully Event Prehistoric Island"]
														or B
													then
														break
													end
												end
												wait(1)
											else
												DeleteIgnoredMobSpawn()
											end
										end
									elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
										local t = DetectMob("Venomous Assailant")
										if t then
											while true do
												task.wait()
												sizepart(t)
												BringMob(t)
												UsedualFlock()
												ClickM1(t)
												toTarget(CFrame.new(t.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
												local Q = IsMobAlive(t)
												if
													(
														if Q
															then not Settings["Fully Event Prehistoric Island"]
															else not Q
													) or B
												then
													break
												end
											end
										else
											local t = DetectPartSpawnMob("Venomous Assailant", true)
											if t then
												Instance.new("IntValue", t).Name = "Ignored"
												while true do
													wait()
													toTarget(t.CFrame * CFrame.new(0, 60, 0))
													local Q, r = t.Position, M.Character.HumanoidRootPart
													if
														(Q - r.Position).Magnitude <= 100
														or DetectMob("Venomous Assailant")
														or not Settings["Fully Event Prehistoric Island"]
														or B
													then
														break
													end
												end
												wait(1)
											else
												DeleteIgnoredMobSpawn()
											end
										end
									elseif string.find(getgenv().QuestHunterDragon, "trees") then
										local t, Q = workspace.CurrentCamera, DetectTree()
										if Q then
											Instance.new("IntValue", Q).Name = "Ignored"
											local r = tick()
											repeat
												wait()
												local D = Q.WorldPivot.Position
												if M:DistanceFromCharacter(D) < 50 then
													AutoAllSkill()
												end
												if Q:FindFirstChild("Meshes/plant1_Icosphere", true) then
													toTarget(Q.WorldPivot)
													getgenv().AimPos = Q.WorldPivot
													_.Hit = CFrame.new(t.CFrame.Position, D)
													_.Target = Q
												else
													local D, P =
														(Q.WorldPivot * CFrame.new(5, -20, 0)).Position,
														(Q.WorldPivot * CFrame.new(0, -20, 0)).Position
													toTarget(CFrame.new(D))
													getgenv().AimPos = CFrame.new(P)
													_.Hit = CFrame.new(t.CFrame.Position, P)
													_.Target = Q
												end
											until (if Q then not Q.Parent else not Q)
												or not Settings["Fully Event Prehistoric Island"]
												or B
												or Q:GetAttribute("AlreadyDestroyedClient")
												or tick() - r >= 15
										end
									end
								elseif M:DistanceFromCharacter(T.HumanoidRootPart.Position) > 8 then
									toTarget(T.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
								else
									local T = game:GetService("ReplicatedStorage")
										:WaitForChild("Modules")
										:WaitForChild("Net")
										:WaitForChild("RF/DragonHunter")
										:InvokeServer(unpack({ [1] = { Context = "Check" } }))
									if if T then T and not T.Text else not T then
										getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage")
											:WaitForChild("Modules")
											:WaitForChild("Net")
											:WaitForChild("RF/DragonHunter")
											:InvokeServer(unpack({ [1] = { Context = "RequestQuest" } })).Text
									else
										getgenv().QuestHunterDragon = T.Text
									end
								end
								return
							end
						else
							local T = { "Jungle Pirate", "Musketeer Pirate" }
							local _ = DetectMob(T)
							if _ then
								while true do
									task.wait()
									sizepart(_)
									BringMob(_)
									UsedualFlock()
									ClickM1(_)
									toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
									local B = IsMobAlive(_)
									if if B then not Settings["Fully Event Prehistoric Island"] else not B then
										break
									end
								end
							elseif typeof(T) == "table" then
								if #F[4][F[6]] >= #T then
									F[4][F[6]] = {}
									return
								end
								local _ = DetectPartSpawnMob(DetectNameTablePart(T))
								if _ then
									table.insert(F[4][F[6]], DetectNameTablePart(T))
									while true do
										wait()
										toTarget(_.CFrame * CFrame.new(0, 60, 0))
										local F, B = _.Position, M.Character.HumanoidRootPart
										if
											(F - B.Position).Magnitude <= 100
											or DetectMob(T)
											or not Settings["Fully Event Prehistoric Island"]
										then
											break
										end
									end
									wait(1)
								end
							end
							return
						end
						if CheckCountItem("Scrap Metal", 10) then
							if CheckCountItem("Blaze Ember", 15) then
								game:GetService("ReplicatedStorage").Modules.Net
									:FindFirstChild("RF/Craft")
									:InvokeServer(unpack({ [1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {} }))
								wait(2)
							end
						end
					else
						getgenv().dacoMagnet = true
						local T = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
						if
							(
								if T
									then not T
									else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
							)
							and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
						then
							local T = checkboat()
							local F = not T or T and M:DistanceFromCharacter(T.VehicleSeat.Position) >= 4000
							if F then
								local F = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
								if (F.Position - M.Character.HumanoidRootPart.Position).Magnitude > 8 then
									if (F.Position - M.Character.HumanoidRootPart.Position).Magnitude > 1000 then
										local _ = M:GetAttribute("CurrentLocation")
										if if _ then M:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not _ then
											if
												game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value
													== "Tiki"
												or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value
													== "Tiki2"
											then
												M.Character.Humanoid.Health = 0
												return
											end
										end
									end
									toTarget(F)
								else
									game:GetService("ReplicatedStorage").Remotes.CommF_
										:InvokeServer("BuyBoat", "PirateBrigade")
									wait(3)
								end
							elseif M.Character.Humanoid.Sit then
								task.spawn(function()
									NoclipBoat(T)
								end)
								local F = CFrame.new(-118834.515625, T.WorldPivot.Y, -78.9505844116211)
									* CFrame.new(0, 0, 99999999)
								manageTween(T.VehicleSeat, F, 150, "TweenBoat")
							else
								if getgenv().TweenBoat then
									getgenv().TweenBoat:Pause()
									getgenv().TweenBoat:Cancel()
								end
								toTarget(T.VehicleSeat.CFrame)
							end
						end
					end
				end
			end
		end
	end,
	c = function(T, T, F, M)
		if F <= 50 then
			return 4, M[5], T
		else
			local F, _, B = M[2], M[3], M[1]
			local t, Q = F + _, _ <= 0
			_, F = t >= B, t <= B
			B = Q and _ or not Q and F
			M[2] = t
			if B then
				return 92, M, t
			else
				return 133, M, T
			end
		end
	end,
	[38] = buffer.writei8,
	[35] = buffer.readi8,
	[19] = function(T, T, T, T, T, T)
		return function(T, T, T, F, F)
			local F = T[1]
			local M = T[2]
			local _ = T[4]
			return function(B)
				local t = B ~= nil
				local Q = B or F(M.Data.Level.Value)
				if t then
					SetLevelFarmStep(
						"take quest",
						tostring(Q.QuestName)
							.. "#"
							.. tostring(Q.Id)
							.. " npc="
							.. tostring(typeof(Q.Pos) == "CFrame" and Q.Pos.Position or Q.Pos)
					)
				end
				local function F()
					local B = t and select(1, T[3]()) or (if t then not t else GetQuestText() ~= "")
					return B
				end
				if not Q or not Q.Pos then
					return
				elseif F() then
					return
				end
				local T, B, t =
					typeof(Q.Pos) == "CFrame" and Q.Pos.Position or Q.Pos,
					M.Character and M.Character:FindFirstChild("HumanoidRootPart"),
					M.Character and M.Character:FindFirstChild("Humanoid")
				if B then
					if not t then
						return
					end
				else
					return
				end
				if (T - B.Position).Magnitude <= 8 and t.Health > 0 then
					_.EnsureFloatForce(B)
					_.QuestClaimCount = _.QuestClaimCount + 1
					pcall(function()
						task.wait(2)
						if F() then
							return
						elseif t.Health <= 0 then
							return
						end
						for M = 1, 2, 1 do
							pcall(function()
								CommF:InvokeServer("StartQuest", tostring(Q.QuestName), Q.Id)
							end)
							task.wait(1)
							if F() then
								return
							elseif t.Health <= 0 then
								return
							end
						end
					end)
					_.QuestClaimCount = _.QuestClaimCount - 1
				else
					toTarget(CFrame.new(T) * CFrame.new(0, 4, 2), true)
				end
			end
		end
	end,
	[15645] = function(T, T, T, T, T)
		return function(T, F, F)
			local F = T[1]
			local M = T[2]
			return function()
				if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan") == 1 then
					F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Done Get Rainbow Haki", ShowTime = 5 })
					wait(5)
					return
				end
				local T = workspace.NPCs:FindFirstChild("Horned Man")
					or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Horned Man")
					or NPCManager.getNPCsByName("Horned Man")[1]._modelState._instance
				if DetectQuestRainBowHaki() then
					if M:DistanceFromCharacter(T.HumanoidRootPart.Position) > 8 then
						toTarget(T.HumanoidRootPart.CFrame)
					else
						wait(2)
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
					end
				else
					local T = CheckNameBoss(DetectQuestRainBowHaki(true))
					if T then
						while true do
							task.wait()
							sizepart(T)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(
									CFrame.new(T.HumanoidRootPart.Position)
										* CFrame.new(-7, getgenv().YPosFruit or 20, 0)
								)
							else
								toTarget(CFrame.new(T.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
							end
							ClickM1(T)
							UsedualFlock()
							local M = IsMobAlive(T)
							if if M then not Settings["Auto Get Rainbow Haki"] else not M then
								break
							end
						end
					else
						F[4][F[6]].CreateNoti({ Title = "Banana Cat Hub", Desc = "Waiting Boss Spawn", ShowTime = 5 })
						wait(5)
					end
				end
			end
		end
	end,
	[7] = buffer.readf32,
	[101] = function(T, T, T, T)
		return function(T, T, F, F)
			return function(F, M)
				pcall(function()
					local _, B = request, {}
					B.Url, B.Method =
						string.format(
							"%s/schema/delete?authId=%s&userId=%s",
							T[1],
							T[2]:UrlEncode(F),
							T[2]:UrlEncode(M)
						),
						"DELETE"
					_(B)
				end)
				wait(0.5)
				return UploadSchemaToWeb(F, M)
			end
		end
	end,
	[5138] = function(T, T, T, T, T)
		return function(T, T)
			return function(T, F)
				local M, _ = 1 / 0
				local B = 0
				for t, Q in next, T, nil do
					local T = Vector3.new(Q.X, 0, Q.Z)
					local r = (Vector3.new(F.Position.X, 0, F.Position.Z) - T).Magnitude
					if M > r then
						M, _, B = r, Q, t
					else
					end
				end
				return _, B
			end
		end
	end,
	sJ = function(T, F, M, _, B, t, Q, r)
		if _ <= 109 then
			local D, P = 3 * (F - 1), T[64](Q, M)
			return P >= 128 and 77 or 2, t, B, D, P
		elseif _ <= 110 then
			local T, M = B - 128, (F - 128) * 16384
			local _ = r * 128 + T + M
			return 91, t + 3, _, F, r
		else
			return 182, 1 + t, B, F, r
		end
	end,
	[28] = bit32.lshift,
	[50] = function(T, T, T, T, T)
		return function(T, T, F)
			local F = T[1]
			return function()
				if
					Settings["Start Farm"]
					or Settings["Auto Present Event"]
					or Settings["Auto Celestial Soldier"]
					or Settings["Auto Rip Commander"]
					or Settings["Auto Event Halloween"]
					or Settings["Auto Farm Pumpkins"]
					or Settings["Auto Farm Jack o' Lantern & Pumpkin Snowman"]
					or Settings["Auto Halloween Bosses"]
					or Settings["Auto Summon Great Pumpkin"]
					or Settings["Auto Collect Candy Spill"]
					or Settings["Auto Attack Dungeon"]
					or Settings["Auto Fishing"]
					or Settings["Auto Secret Quest"]
					or Settings["Auto Secret Quest Side"]
					or Settings["Auto Secret Quest Boss"]
					or Settings["Teleport To Fruit"]
					or Settings["Auto Factory"]
					or Settings["Auto Pirate Raid"]
					or Settings["Auto Elite Hunter"]
					or Settings["Auto Touch Pad Haki"]
					or Settings["Auto Summon Rip Indra"]
					or Settings["Attack Rip Indra"]
					or Settings["Attack Soul Reaper"]
					or Settings["Attack Dough King"]
					or Settings["Attack Darkbeard"]
					or Settings["Auto Raid"]
					or SeaEventOn()
					or Settings["Auto Shipwright"]
					or Settings["Teleport Acient Clock"]
					or Settings["Auto Upgrade Race V2-V3"]
					or Settings["Auto Trial"]
					or Settings["Auto Get Ghoul"]
					or Settings["Auto Get Cyborg"]
					or Settings["Auto Pull Lever"]
					or F["Teleport Mirage"]
					or F["Teleport To Island"]
					or F["Teleport To Npc"]
					or F["Teleport Prehistoric Island"]
					or F["Sanguine Art"]
					or F["God Human"]
					or F["Dragon Talon"]
					or F["Electric Claw"]
					or F["Sharkman Karate"]
					or F["Death Step"]
					or F.SuperHuman
					or F.DragonClaw
					or F.Electro
					or F["Fishman Karate"]
					or F["Black Leg"]
					or Settings["Teleport To Kitsune Island"]
					or Settings["Auto Spawn Kitsune Island"]
					or Settings["Auto Collect Soul Ember"]
					or Settings["Auto Summon Soul Ember"]
					or Settings["Auto Attack Leviathan"]
					or Settings["Auto Soul Guitar"]
					or Settings["Auto CDK"]
					or Settings["Auto Yama"]
					or Settings["Auto Tushita"]
					or Settings["Auto Upgrade Sword Inventory"]
					or Settings["Teleport Player"]
					or Settings["Auto Chest"]
					or Settings["Farm Observation"]
					or Settings["Auto Upgrade Gun Inventory"]
					or Settings["Kill Boss"]
					or Settings["Kill Mob"]
					or Settings["Auto UP Observation V2"]
					or Settings["Auto New World"]
					or Settings["Auto Third World"]
					or Settings["Tween Safe if have Items"]
					or Settings["Teleport Frozen Dimension"]
					or Settings["Auto Yoru Mini"]
					or Settings["Auto Quest Dojo Trainer"]
					or Settings["Auto Sharkman Master"]
					or Settings["Auto Quest Dragon Hunter"]
					or Settings["Auto Crafting Volcanic Magnet"]
					or Settings["Auto Find Prehistoric Island"]
					or Settings["Auto Find Mirage"]
					or Settings["Auto Event Prehistoric Island"]
					or Settings["Auto Collect Bone"]
					or Settings["Auto Collect Berry"]
					or Settings["Auto Upgrade Race V2-V3 Draco"]
					or Settings["Auto Trial Draco"]
					or Settings["Auto Get Rainbow Haki"]
					or Settings["Follow Player Select"]
				then
					return true
				elseif Settings["Auto Tween To Prehistoric Island"] then
					return true
				elseif Settings["Auto Kill Golem"] then
					return true
				elseif Settings["Auto Fix Volcano"] then
					return true
				elseif Settings["Multi Find Leviathan"] then
					return true
				elseif Settings["Fully Event Prehistoric Island"] then
					return true
				elseif Settings["Auto Multi Raid"] then
					return true
				elseif Settings["Auto Fire Shoot Heart Leviathan"] then
					return true
				elseif Settings["Auto Buy Chip and Attack Law"] then
					return true
				elseif Settings["Fully Trial Draco"] then
					return true
				elseif Settings["Auto Finish Train Quest"] then
					return true
				elseif Settings["Auto Destroy IDK"] then
					return true
				elseif Settings["Auto Finish Train Draco Quest"] then
					return true
				elseif Settings["Auto TTK"] then
					return true
				elseif Settings["Auto Attack All Mob and Boss"] then
					return true
				elseif Settings["Auto Collect Egg"] then
					return true
				elseif Settings["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] then
					return true
				end
			end
		end
	end,
	[8523] = function(T, T, T, T)
		return function(T, T, F)
			local F = T[1]
			local M = T[2]
			local _ = T[3]
			local B = T[4]
			local t = T[5]
			return function(Q, r, D, D)
				if not Q or not Q:IsA("BasePart") then
					return
				elseif typeof(r) ~= "CFrame" then
					return
				end
				local P, P = BoatTweenSpeed()
				local s = D or "TweenBoat"
				if not F[Q] then
					if (Q.Position - r.Position).Magnitude <= M then
						return
					end
				end
				local D = F[Q]
				if D then
					if D.TweenKey == s then
						if D.PlaybackState == Enum.PlaybackState.Playing then
							D.Target = r
							D.Speed = P
							D.SpeedCap = math.min(D.SpeedCap or P, P)
							getgenv()[s] = D
							return D
						end
					end
				end
				if D then
					D:Cancel()
				end
				local D = getgenv()[s]
				if D then
					pcall(function()
						D:Cancel()
					end)
				end
				local D = {}
				D.PlaybackState = Enum.PlaybackState.Playing
				D.Speed = P
				D.SpeedCap = P
				D.Target = r
				D.TweenKey = s
				local r, P, A = false, false, false
				local E = Q.CFrame
				local function v(j)
					if A then
						return
					end
					A = true
					D.PlaybackState = j
					_[4][_[6]] = math.max(_[4][_[6]] - 1, 0)
					if F[Q] == D then
						F[Q] = nil
					end
					if getgenv()[s] == D then
						getgenv()[s] = nil
					end
					if _[4][_[6]] == 0 then
						if not (type(ToggleNoclip) == "function" and ToggleNoclip() == true) then
							B(false)
							getgenv().noclip = false
						end
					end
				end
				D.Play = function(j)
					if A then
						return
					end
					P = false
					j.PlaybackState = Enum.PlaybackState.Playing
				end
				D.Pause = function(j)
					if A then
						return
					end
					P = true
					j.PlaybackState = Enum.PlaybackState.Paused
				end
				D.Cancel = function(j)
					if A then
						return
					end
					r = true
					v(Enum.PlaybackState.Cancelled)
				end
				D.Destroy = function(j)
					j:Cancel()
				end
				F[Q] = D
				getgenv()[s] = D
				_[4][_[6]] += 1
				B(true)
				getgenv().noclip = true
				local F = t(Q)
				local _
				task.spawn(function()
					while true do
						local B = if r then not r else not A
						if not (B and Q.Parent) then
							break
						end
						B = RunService.Heartbeat:Wait()
						if not P then
							if F then
								if F.Parent then
									local t, r = pcall(NoclipBoat, F)
									if not t then
										if T[6](F, "Error") then
											print(
												"bug when try to call NoclipBoat:",
												F:GetFullName(),
												"ghe:",
												Q:GetFullName(),
												tostring(r)
											)
										end
									end
								end
							end
							local F = T[7].Character and T[7].Character:FindFirstChildOfClass("Humanoid")
							if if F then F.SeatPart ~= Q else not F then
								_ = _ or tick()
								if tick() - _ > 0.35 then
									print(
										"tween false , mat seat ",
										"ghe muc tieu:",
										Q:GetFullName(),
										"ghe hien tai:",
										F and F.SeatPart and F.SeatPart:GetFullName() or "nil",
										"thoi gian mat ghe:",
										tick() - _,
										"trang thai:",
										tostring(D.PlaybackState)
									)
									WarnOnce("BoatNotSeated", "Lost seat , stop tween ")
									v(Enum.PlaybackState.Cancelled)
									break
								end
							else
								_ = nil
							end
							F = nil
							F, D.Speed = BoatTweenSpeed()
							local _, t = os.clock(), D.Speed
							if F then
								if _ < T[8][4][T[8][6]] then
									D.SpeedCap = 150
								else
									if T[8][4][T[8][6]] > 0 then
										T[8][4][T[8][6]] = 0
									end
									D.SpeedCap = math.min(D.Speed, (D.SpeedCap or D.Speed) + 36 * math.min(B, 0.07))
								end
								t = math.min(D.Speed, D.SpeedCap)
							else
								if _ < T[8][4][T[8][6]] then
									t = math.max(D.Speed * T[9], T[10])
								else
									D.SpeedCap = 150
									if T[8][4][T[8][6]] > 0 then
										T[8][4][T[8][6]] = 0
									end
								end
							end
							local r = Q.CFrame
							local P, s = r.Position, D.Target
							local j, m, q = CFrame.new(s.X, P.Y, s.Z) * (s - s.Position), CFrame.new(P.X, P.Y, P.Z), E
							E = m * (q - E.Position)
							m, q = Vector3.new(E.X, 0, E.Z), Vector3.new(j.X, 0, j.Z)
							local n, H, a = (q - m).Magnitude, t * B, (Vector3.new(P.X, 0, P.Z) - m).Magnitude
							if a > math.max(25, H * 4) then
								T[8][4][T[8][6]] = _ + T[11]
								t = F and 150 or math.max(D.Speed * T[9], T[10])
								if F then
									D.SpeedCap = 150
								end
								E = CFrame.new(P.X, P.Y, P.Z) * (r - P)
								H = t * B
								n = (q - Vector3.new(E.X, 0, E.Z)).Magnitude
							else
							end
							if n <= H or n <= M then
								E = CFrame.new(j.X, P.Y, j.Z) * (j - j.Position)
								Q.CFrame = E
								Q.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
								Q.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
								v(Enum.PlaybackState.Completed)
								break
							end
							s = E
							E = s:Lerp(j, H / n)
							r, m = CFrame.new(E.X, P.Y, E.Z), E
							E = r * (m - E.Position)
							Q.CFrame = E
							Q.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
							Q.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
						end
					end
					if not A then
						v(Enum.PlaybackState.Cancelled)
					end
				end)
				return D
			end
		end
	end,
	[24] = buffer.fill,
}, {}):GD(...)
