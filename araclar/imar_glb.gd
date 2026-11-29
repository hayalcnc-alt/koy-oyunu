extends SceneTree
# web modelImar'ı glb olarak üretir: imar_konut / imar_carsi / imar_sanayi
const RENK := {"imar_konut": "#e8c43a", "imar_carsi": "#3a8ee8", "imar_sanayi": "#9a5ac8"}
var _mt := {}
func mt(h: String) -> StandardMaterial3D:
	if not _mt.has(h): var m := StandardMaterial3D.new(); m.albedo_color = Color.html(h); m.roughness = 0.85; m.resource_name = "K_" + h.trim_prefix("#"); _mt[h] = m
	return _mt[h]
func kutu(kok: Node3D, w: float, h: float, d: float, renk: String, x: float, y: float, z: float):
	var b := BoxMesh.new(); b.size = Vector3(w, h, d); b.material = mt(renk)
	var mi := MeshInstance3D.new(); mi.mesh = b; mi.position = Vector3(x, y, z); kok.add_child(mi); mi.owner = kok
func _init():
	for tip in RENK:
		var kok := Node3D.new(); kok.name = tip; var r: String = RENK[tip]
		kutu(kok, 1.9, 0.02, 1.9, "#b8ad94", 0, 0.01, 0)
		for q in [[0, -0.93, 1.9, 0.05], [0, 0.93, 1.9, 0.05], [-0.93, 0, 0.05, 1.9], [0.93, 0, 0.05, 1.9]]: kutu(kok, q[2], 0.025, q[3], r, q[0], 0.022, q[1])
		for x in [-0.93, 0.93]:
			for z in [-0.93, 0.93]: kutu(kok, 0.04, 0.22, 0.04, "#f2efe6", x, 0.11, z); kutu(kok, 0.05, 0.05, 0.05, r, x, 0.22, z)
		kutu(kok, 0.03, 0.4, 0.03, "#5a5a5a", 0.55, 0.2, 0.75); kutu(kok, 0.42, 0.24, 0.025, r, 0.55, 0.42, 0.75); kutu(kok, 0.36, 0.18, 0.026, "#f6f3ea", 0.55, 0.42, 0.76)
		var ix := 0.55; var iy := 0.42; var iz := 0.776; var k := "#3a3a3a"
		if tip == "imar_konut":
			kutu(kok, 0.12, 0.08, 0.006, k, ix, iy - 0.03, iz); kutu(kok, 0.15, 0.025, 0.006, r, ix, iy + 0.025, iz); kutu(kok, 0.1, 0.02, 0.006, r, ix, iy + 0.05, iz); kutu(kok, 0.03, 0.04, 0.007, "#f6f3ea", ix, iy - 0.05, iz)
		elif tip == "imar_carsi":
			for j in 4: kutu(kok, 0.04, 0.05, 0.006, r if j % 2 else "#d84a3a", ix - 0.06 + j * 0.04, iy + 0.03, iz)
			kutu(kok, 0.16, 0.07, 0.006, k, ix, iy - 0.035, iz)
		else:
			kutu(kok, 0.16, 0.07, 0.006, k, ix, iy - 0.035, iz)
			for j in 2: kutu(kok, 0.025, 0.08, 0.006, k, ix + 0.03 + j * 0.045, iy + 0.04, iz)
			kutu(kok, 0.05, 0.03, 0.006, k, ix - 0.05, iy + 0.01, iz)
		var doc := GLTFDocument.new(); var st := GLTFState.new()
		doc.append_from_scene(kok, st); var e := doc.write_to_filesystem(st, "res://modeller/%s.glb" % tip); print(tip, " ", e)
	quit()
