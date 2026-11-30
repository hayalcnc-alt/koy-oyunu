extends Node3D
# Köyden İndim Şehire — Godot deneme sürümü: köy zemini, kamera, binalar, inekler.

const MALZEME := {"AhsapKoyu": "#5a3d27", "AhsapAcik": "#a67c53", "Tas": "#a7a298", "KabaTas": "#858077", "Siva": "#ece3d0", "Cam": "#26343a", "Cicek": "#a8434f", "Demir": "#4a4f55", "Kiremit": "KIREMIT", "Toprak": "#6e5034", "Ates": "#ff7a1a", "Su": "#2f5f70", "KumasYesil": "#4f6b3f", "Cim": "#6f8f3e", "KayaTas": "#bdb7ac", "Kumas": "#d9c9a8", "KumasKirmizi": "#a83a2e", "KumasMavi": "#3e5f8a", "KumasSari": "#d9a83a", "Elma": "#c4302b", "Sebze": "#6a9a2c", "Cuval": "#c4a160", "Bugday": "#c9a24a", "Yaprak": "#2f5a24", "Marul": "#6a9a2c", "Kursun": "#8d99a3", "Altin": "#d4a933", "Asfalt": "#2e2e30", "Lastik": "#161616", "Beton": "#6e6e6a", "Ic": "#2e2b28", "Bakir": "#b0652a", "Mdf": "#c9a06a", "Beyaz": "#e8e6e0", "Sac": "#7d848b", "Servi": "#1f3a1f", "Patika": "#7a6a50", "Mermer": "#d8d6cf", "Panel": "#1c2c5a", "SeraCam": "#b9d6dc"}
const CATI := ["#9c4b35", "#8a4232", "#a8603f", "#5d646c", "#6e4b33"]
const OLCEK := {"fenisleri": 1.86, "kooperatif": 1.86, "hayiryeri": 2.9, "liman": 5.9, "meydan": 2.9, "karacadir": 1.0, "yukyeri": 1.82, "cadir": 1.5, "apartman": 0.92, "lokma": 0.42, "site": 1.86, "rezidans": 1.86, "hastane": 2.9, "universite": 2.9, "stadyum": 2.9, "esnafodasi": 1.86, "bayi": 1.86, "muhasebe": 0.92, "dayibasi": 0.92, "besi": 1.86, "karakol": 1.86, "itfaiye": 1.86, "fabrika": 1.86, "otogar": 1.86, "lise": 1.86, "saglik": 1.86, "belediye": 1.86, "gunes": 1, "ruzgar": 0.7, "maden": 0.9, "kuyumcu": 0.86, "sera": 0.9, "hamam": 1.86, "sifa": 0.86, "han": 1.86, "tarla": 0.96, "keresteci": 0.86, "kovan": 0.84, "elma": 0.66, "armut": 0.66, "atcilik": 1.86, "degirmen": 0.84, "firin": 0.84, "mandira": 0.84, "dokuma": 0.84, "kumes": 1.9, "ahir": 1.9, "agil": 1.9, "kahvehane": 1.86, "bakkal": 0.86, "berber": 0.86, "okul": 1.86, "park": 1.86, "hal": 2.9, "lojman": 0.96, "mezarlik": 1.86, "mezar": 0.33, "elektrikci": 0.86, "bobinaj": 0.86, "torna": 0.86, "cnc": 1.86, "benzinlik": 1.86, "cami": 1.86, "muhtar": 1.86, "ambar": 1.82, "bahce": 1.0, "ev": 1.0, "demirci": 1.0, "kuyu": 0.9, "oduncu": 1.0, "ocak": 1.0, "pazar": 2.0}
const TIPMAP := {"ece3d0": "siva", "e2d4b6": "siva", "4b3222": "ahsap", "8a6241": "ahsap", "a67c53": "ahsap", "5a3d27": "ahsap", "5b3a22": "ahsap", "7a4a2c": "ahsap", "5e3d26": "ahsap", "a7a298": "tas", "858077": "tas", "bdb7ac": "tas", "9c4b35": "kiremit", "8a4232": "kiremit", "a8603f": "kiremit", "5d646c": "kiremit", "6e4b33": "kiremit", "56606b": "kiremit", "8a4a33": "kiremit", "c49b45": "saman", "d9bc6a": "saman", "c4a160": "saman", "6e5034": "toprak", "9b8a72": "toprak", "6f8f3e": "cim", "4a4f55": "metal", "7d848b": "metal", "26343a": "cam", "2f5f70": "su", "ff7a1a": "ates", "e6e0d2": "kumas", "8c3b32": "kumas", "3e5a7a": "kumas", "b08a3a": "kumas", "4f6b3f": "kumas", "6b4a6e": "kumas", "d9534f": "kumas", "f0b429": "kumas", "8a6a48": "toprak", "7a5a3a": "toprak", "5c4128": "toprak", "6a4a30": "toprak", "4a3524": "toprak"}
const TRI := {"siva": ["siva", 1.4, 0.95, 1.35], "tas": ["tas", 2.4, 0.92, 1.35], "kaya": ["kaya", 1.8, 0.9, 1.35], "ahsap": ["ahsap", 2.2, 0.82, 1.35], "kiremit": ["kiremit", 3.0, 0.78, 1.5], "saman": ["saman", 2.6, 0.95, 1.35], "toprak": ["toprak", 1.2, 0.98, 0.72], "cim": ["cim", 0.22, 0.96, 1.35], "kum": ["kum", 0.6, 0.97, 1.35], "yaprak": ["yaprak", 2.4, 0.85, 1.25], "metal": ["metal", 2.0, 0.42, 1.1], "kumas": ["kumas", 4.0, 0.95, 1.15], "cam": ["", 1.0, 0.12, 1.35], "su": ["", 1.0, 0.1, 1.35], "duz": ["", 1.0, 0.8, 1.35], "kabuk": ["kabuk", 3.5, 0.92, 1.35]}
const BOY := {"ev": 1, "gunes": 1, "ruzgar": 1, "maden": 1, "kuyumcu": 1, "sera": 1, "hamam": 2, "sifa": 1, "han": 2, "kahvehane": 2, "bakkal": 1, "berber": 1, "okul": 2, "benzinlik": 2, "bahce": 1, "tarla": 1, "ambar": 2, "oduncu": 1, "ocak": 1, "kumes": 2, "degirmen": 1, "demirci": 1, "esnafodasi": 2, "kooperatif": 2, "bayi": 2, "muhasebe": 1, "dayibasi": 1, "besi": 2, "ahir": 2, "kuyu": 1, "firin": 1, "pazar": 2, "mandira": 1, "agil": 2, "kovan": 1, "elma": 1, "armut": 1, "dokuma": 1, "balikci": 1, "iskele": 1, "asfalt": 1, "yol": 1, "kopru": 1, "cit": 1, "muhtar": 2, "meydan": 3, "park": 2, "cami": 2, "mezarlik2": 2, "mezarlik": 2, "atcilik": 2, "keresteci": 1, "elektrikci": 1, "bobinaj": 1, "torna": 1, "cnc": 2, "hal": 3, "hayiryeri": 3, "liman": 3, "cadir": 1, "apartman": 1, "hastane": 3, "universite": 3, "stadyum": 3, "site": 2, "rezidans": 2, "teras": 1, "lojman": 1, "lamba": 1, "lise": 2, "saglik": 2, "otogar": 2, "fabrika": 2, "karakol": 2, "itfaiye": 2, "imar_konut": 2, "imar_carsi": 2, "imar_sanayi": 2, "fenisleri": 2, "belediye": 2, "kale": 3}
const KARO := 1.0
const HAYVAN_TUR := {"ahir": ["hayvan_inek", 2, 1.1, 0.18], "agil": ["hayvan_koyun", 2, 0.296, 0.18], "kumes": ["hayvan_tavuk", 3, 0.203, 0.35]}
const DIS_MODEL := ["hayvan_koyun", "hayvan_tavuk", "hayvan_inek"]
var hayvanlar := []
const WN := 126
const YARI := 63.0
const N := 24
# [model, x, z, boy (karo), dönüş (0-3)]
const BINALAR := [
	["ev", 9, 10, 1, 0], ["ev", 11, 10, 1, 0], ["ev", 13, 10, 1, 0], ["ev", 9, 13, 1, 2],
	["muhtar", 11, 13, 2, 2], ["ambar", 14, 13, 2, 2], ["ahir", 6, 6, 2, 0], ["kumes", 9, 6, 1, 0],
	["agil", 11, 6, 2, 0], ["mandira", 14, 6, 1, 0], ["firin", 15, 10, 1, 0], ["degirmen", 17, 6, 1, 0],
	["kuyu", 12, 12, 1, 0], ["tarla", 5, 14, 2, 0], ["tarla", 5, 17, 2, 0], ["tarla", 8, 17, 2, 0],
]
const AGACLAR := [[3, 4, "elma"], [4, 9, "armut"], [18, 13, "elma"], [19, 9, "armut"], [16, 17, "elma"], [2, 12, "elma"], [20, 4, "armut"]]

var kamera: Camera3D
var hedef := Vector3(12, 0, 11)
var mesafe := 17.0
var aci_y := deg_to_rad(45.0)
var dokunuslar := {}
var inekler := []
var kare := 0
var gunes: DirectionalLight3D
var ortam_e: Environment
var saat_arg := -1.0
var dokun_arg := Vector2(-1, -1)
var insa_arg := ""
var onay_arg := false
var dugme_arg := false
var sec_arg := -1
const GUN_SN := 2880.0
const SAAT_SN := 120.0
const GUNDUZ_PAY := 0.93  # gece (20:00–06:00) 48 dakikalık günün %7si ≈ 3,4 dk (oyuncular gece uzun dedi; önce %20 ≈ 9,6 dk)
var ekran_yolu := ""
var mesafe_arg := 0.0
var kayit_adi := "ornek"
var hedef_arg := Vector3.ZERO

func _ready():
	for a_ in OS.get_cmdline_user_args():
		if a_.begins_with("--hizli="): _hizli = float(a_.substr(8))
	call_deferred("kalite_yukle")
	for a_ in OS.get_cmdline_user_args():
		if a_.begins_with("--binektest="): _bt_ad = a_.substr(12); _bt_on = true
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--ekran="): ekran_yolu = a.substr(8)
		if a.begins_with("--dokun="): var q = a.substr(8).split(","); dokun_arg = Vector2(float(q[0]), float(q[1]))
		if a.begins_with("--insa="): insa_arg = a.substr(7)
		if a.begins_with("--onay"): onay_arg = true
		if a.begins_with("--dugme"): dugme_arg = true
		if a.begins_with("--sec="): sec_arg = int(a.substr(6))
		if a.begins_with("--saat="): saat_arg = float(a.substr(7))
		if a.begins_with("--kayit="): kayit_adi = a.substr(8)
		if a.begins_with("--mesafe="): mesafe_arg = float(a.substr(9))
		if a.begins_with("--aci="): aci_y = float(a.substr(6))
		if a.begins_with("--hedef="): var p = a.substr(8).split(","); hedef_arg = Vector3(float(p[0]), 0, float(p[1]))
	cevre_kur()
	if hedef_arg != Vector3.ZERO: hedef = hedef_arg
	if kayit_adi != "": web_kaydi_ciz(kayit_adi)
	else:
		zemin_kur()
		for b in BINALAR: bina_koy(b[0], b[1], b[2], b[3], b[4])
		for t in AGACLAR: model_koy(t[2], Vector3(t[0] + 0.5, 0, t[1] + 0.5), float(OLCEK.get(t[2], 1.0)), randf() * TAU)
		inek_koy(3)
		doga_kur()
	emoji_yazi_kur()
	kamera = Camera3D.new(); kamera.fov = 35; add_child(kamera)
	arayuz_kur()
	if ekran_yolu == "": kayit_yukle()
	if mesafe_arg > 0: mesafe = mesafe_arg
	if hedef_arg != Vector3.ZERO: hedef = hedef_arg
	kamera_guncelle()

func cevre_kur():
	# web oyunundaki ışık: ACES ton eşleme, sıcak güneş, gök/toprak yarım küre ışığı
	var g := DirectionalLight3D.new(); gunes = g; g.rotation_degrees = Vector3(-50, 35, 0); g.light_energy = 0.8; g.light_color = Color.html("#ffe6c4")
	g.shadow_enabled = true; g.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS; g.directional_shadow_max_distance = 30; g.shadow_blur = 1.5; g.shadow_opacity = 0.78; add_child(g)
	var ortam := WorldEnvironment.new(); var e := Environment.new()
	e.background_mode = Environment.BG_COLOR; e.background_color = Color.html("#d3e1e6")
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR; e.ambient_light_color = Color.html("#a9ad9f"); e.ambient_light_energy = 0.24
	e.tonemap_mode = Environment.TONE_MAPPER_LINEAR; e.tonemap_exposure = 1.0
	e.adjustment_enabled = true; e.adjustment_saturation = 1.3; e.adjustment_contrast = 1.08
	e.fog_enabled = true; e.fog_light_color = Color.html("#d3e1e6"); e.fog_density = 0.003
	ortam.environment = e; add_child(ortam); ortam_e = e

func web_kaydi_ciz(ad: String):
	var _yt := Time.get_ticks_msec(); var _yo := ""
	# web oyununun kaydını aç: arazi karoları + binalar aynı yerlerinde
	var yol_ := "res://kayitlar/%s.json" % ad
	if ad == "ornek" and FileAccess.file_exists("user://koy.json"): yol_ = "user://koy.json"
	var v = JSON.parse_string(FileAccess.get_file_as_string(yol_))
	if not v is Dictionary: push_error("kayıt okunamadı"); return
	kayit_v = v
	for a_ in OS.get_cmdline_user_args():
		if a_.begins_with("--tiptest="):  # test: ilk eski türdeki binayı bellekte yeni tür/seviyeye çevir (kayda yazılmaz), kamerayı ona çevir
			var pr := a_.substr(10).split(",")
			for b in v["b"]:
				if b["tip"] == pr[0] and b.get("insa") == null:
					b["tip"] = pr[1]; b["lv"] = int(pr[2]) if pr.size() > 2 else 1
					if pr.size() > 3 and pr[3] == "gocebe": b["gocebe"] = true
					hedef_arg = Vector3(int(b["x"]) + 0.5 - YARI, 0, int(b["z"]) + 0.5 - YARI); print("TIPTEST ", b["x"], ",", b["z"]); break
	_dunya_yukselt(v)
	# web'de sis kapalı (SIS_KAPALI): bütün ada açık, keşfedilecek kapalı bölge yok
	var ac_ := []; ac_.resize(SN_ * SN_); ac_.fill(1); v["ac"] = ac_; v["kasif"] = null
	if v.get("nufus") is Array: v["nufus"] = v["nufus"].filter(func(k): return k is Dictionary and k.has("id") and k.has("dogum") and k.has("cins") and k.has("ad"))
	if v.get("zaman") != null:  # kapalıyken geçen süre inşaata sayılır
		var gec: float = max(0.0, (simdi_ms() - float(v["zaman"])) / 1000.0); _yokken = gec
		for b in v["b"]:
			if b.get("insa") is Dictionary: b["insa"]["t"] = float(b["insa"]["t"]) + gec
	for b in v["b"]:
		if b["tip"] in ["cit", "lamba"]: continue  # web dolu[]: çit ve lamba yer kaplamaz
		var bx: int = BOY.get(b["tip"], 1)
		for dz in bx:
			for dx in bx: karo_bina[(int(b["z"]) + dz) * WN + int(b["x"]) + dx] = b
	var t: Array = v["t"]
	arazi_t = t
	yol_serit_ham = {}
	for b in v["b"]:
		if b["tip"] in ["yol", "asfalt", "kopru"]: yol_serit_ham[int(b["z"]) * WN + int(b["x"])] = true
	if _perf_yuk: _yo += "%s %d  " % ["kayit", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	irmak_egri_kur(v); var bant := irmak_bant(t); irmak_bant_k = bant
	# kara karoları tek ağda; deniz düz su; dere (4) suyla; derenin çevresi oyulmuş yatak (irmak_yatak)
	if _perf_yuk: _yo += "%s %d  " % ["dere_bant", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	# karo başına iki üçgen; diziler doğrudan kurulur (SurfaceTool ile köşe köşe eklemek yüklemeyi yavaşlatıyordu, ağ aynı)
	var kv := PackedVector3Array(); var kn := PackedVector3Array(); var kc := PackedColorArray()
	for z in WN:
		for x in WN:
			var k := int(t[z * WN + x])
			if k == 0 or k == 4 or bant.has(z * WN + x): continue
			var x0 := x - YARI; var z0 := z - YARI
			kv.append_array([Vector3(x0, 0, z0), Vector3(x0 + 1, 0, z0), Vector3(x0, 0, z0 + 1), Vector3(x0 + 1, 0, z0), Vector3(x0 + 1, 0, z0 + 1), Vector3(x0, 0, z0 + 1)])
	kn.resize(kv.size()); kn.fill(Vector3.UP); kc.resize(kv.size()); kc.fill(Color.WHITE)
	var ka := []; ka.resize(Mesh.ARRAY_MAX); ka[Mesh.ARRAY_VERTEX] = kv; ka[Mesh.ARRAY_NORMAL] = kn; ka[Mesh.ARRAY_COLOR] = kc
	var kam := ArrayMesh.new(); kam.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, ka)
	var kara := MeshInstance3D.new(); kara.mesh = kam; add_child(kara)
	if _perf_yuk: _yo += "karo %d  " % (Time.get_ticks_msec() - _yt)
	var mt := StandardMaterial3D.new(); mt.roughness = 1.0
	mt.albedo_texture = load("res://doku/cim.png"); mt.uv1_triplanar = true; mt.uv1_world_triplanar = true; mt.uv1_scale = Vector3.ONE * 0.22
	var cc := Color.html("#7b9443"); mt.albedo_color = Color(cc.r * 0.84, cc.g * 0.86, cc.b * 0.55); kara.material_override = mt
	cim_mt = mt; cim_renk = mt.albedo_color
	mt.vertex_color_use_as_albedo = true  # yatak ağı kenardan dibe toprak rengine döner (düz zeminde renk beyaz = değişmez)
	if not bant.is_empty():
		var _ty := Time.get_ticks_msec(); var _ymm := irmak_yatak(t, bant); if _perf_yuk: _yo += "yatak %d (bant %d)  " % [Time.get_ticks_msec() - _ty, bant.size()]
		var ym := MeshInstance3D.new(); ym.mesh = _ymm; ym.set_surface_override_material(0, mt); add_child(ym)
	# deniz: kara maskesini bulanıklaştır (kıyıya uzaklık), web'deki su shader'ı
	if _perf_yuk: _yo += "%s %d  " % ["kara", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	var img := Image.create(WN, WN, false, Image.FORMAT_RF)
	var km := PackedFloat32Array(); km.resize(WN * WN)
	for i in WN * WN: km[i] = 1.0 if int(t[i]) > 0 else 0.0  # dere kara sayılır: köpük çıkmasın
	# 3 geçiş 3x3 ortalama (dışarısı 0 sayılır, hep 9'a bölünür) — ayrılabilir: önce yatay, sonra dikey üçlü toplam; aynı sonuç, dizi ayırmadan
	var yt2 := PackedFloat32Array(); yt2.resize(WN * WN)
	for gec in 3:
		for z in WN:
			var o := z * WN
			for x in WN:
				var tp: float = km[o + x]
				if x > 0: tp += km[o + x - 1]
				if x < WN - 1: tp += km[o + x + 1]
				yt2[o + x] = tp
		for z in WN:
			var o := z * WN
			for x in WN:
				var tp: float = yt2[o + x]
				if z > 0: tp += yt2[o - WN + x]
				if z < WN - 1: tp += yt2[o + WN + x]
				km[o + x] = tp / 9.0
	img = Image.create_from_data(WN, WN, false, Image.FORMAT_RF, km.to_byte_array())
	var su := MeshInstance3D.new(); var pm := PlaneMesh.new(); pm.size = Vector2(420, 420); pm.subdivide_width = 170; pm.subdivide_depth = 170; su.mesh = pm; su.position.y = -0.24
	var sm := ShaderMaterial.new(); sm.shader = load("res://su.gdshader"); sm.set_shader_parameter("kara", ImageTexture.create_from_image(img)); su.material_override = sm; add_child(su)
	# kıyı: denize bakan karolar kum, kara kenarlarında toprak yan duvar
	if _perf_yuk: _yo += "%s %d  " % ["su", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	var kum_st := SurfaceTool.new(); kum_st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var yan_st := SurfaceTool.new(); yan_st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var yanb := kutu_m(1.0, 0.6, 1.0)
	for z in WN:
		for x in WN:
			var k := int(t[z * WN + x]); if k == 0 or k == 4: continue
			var bnt := bant.has(z * WN + x)
			var kiyi := false; var kiyid := false
			for d in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
				var xx: int = x + d[0]; var zz: int = z + d[1]
				var kt := 0 if (xx < 0 or zz < 0 or xx >= WN or zz >= WN) else int(t[zz * WN + xx])
				if kt == 0: kiyid = true
				if kt == 0 and not bnt: kiyi = true
			var cx := x + 0.5 - YARI; var cz := z + 0.5 - YARI
			if kiyi: parca(yan_st, yanb, Transform3D(Basis(), Vector3(cx, -0.302, cz)), Color.html("#7a5c3e"))
			if kiyid and not bnt:
				for p in [Vector3(-0.5, 0.004, -0.5), Vector3(0.5, 0.004, -0.5), Vector3(-0.5, 0.004, 0.5), Vector3(0.5, 0.004, -0.5), Vector3(0.5, 0.004, 0.5), Vector3(-0.5, 0.004, 0.5)]:
					kum_st.set_normal(Vector3.UP); kum_st.add_vertex(Vector3(cx, 0, cz) + p)
	# dere: dere karolarında akan su (web: -0.13, denize komşuysa -0.2)
	var d_st := SurfaceTool.new(); d_st.begin(Mesh.PRIMITIVE_TRIANGLES); var dere_var := false
	var yon_m := irmak_yon(v)
	call_deferred("selale_yap", v)
	for z in WN:
		for x in WN:
			if int(t[z * WN + x]) != 4: continue
			dere_var = true
			var dy := -0.13  # web irmakMeshYap: su yüzeyi yatağın içinde, kıyı eğimiyle kesişir
			var cx := x + 0.5 - YARI; var cz := z + 0.5 - YARI
			var ay: Vector2 = yon_m.get(z * WN + x, Vector2.ZERO); var ac := Color(ay.x * 0.5 + 0.5, ay.y * 0.5 + 0.5, 0)  # akış yönü renkte
			for p in [Vector3(-0.51, 0, -0.51), Vector3(0.51, 0, -0.51), Vector3(-0.51, 0, 0.51), Vector3(0.51, 0, -0.51), Vector3(0.51, 0, 0.51), Vector3(-0.51, 0, 0.51)]:
				d_st.set_normal(Vector3.UP); d_st.set_color(ac); d_st.add_vertex(Vector3(cx, dy, cz) + p)
	if dere_var:
		var dm := MeshInstance3D.new(); dm.mesh = d_st.commit(); add_child(dm)
		var dmt := ShaderMaterial.new(); dmt.shader = load("res://dere.gdshader"); dm.material_override = dmt
	var kum := MeshInstance3D.new(); kum.mesh = kum_st.commit(); add_child(kum)
	var kmt := StandardMaterial3D.new(); kmt.roughness = 1.0; kmt.albedo_texture = load("res://doku/kum.png"); kmt.uv1_triplanar = true; kmt.uv1_world_triplanar = true; kmt.uv1_scale = Vector3.ONE * 0.6; kmt.albedo_color = Color.html("#cdb588"); kum.material_override = kmt
	var yan := MeshInstance3D.new(); yan.mesh = yan_st.commit(); add_child(yan)
	var ymt := StandardMaterial3D.new(); ymt.roughness = 1.0; ymt.vertex_color_use_as_albedo = true; ymt.albedo_texture = load("res://doku/toprak.png"); ymt.uv1_triplanar = true; ymt.uv1_world_triplanar = true; ymt.uv1_scale = Vector3.ONE * 1.2; yan.material_override = ymt
	if _perf_yuk: _yo += "%s %d  " % ["kum_yan_dere", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	var yol := StandardMaterial3D.new(); yol.roughness = 1.0; yol.albedo_texture = load("res://doku/toprak.png"); yol.uv1_triplanar = true; yol.uv1_world_triplanar = true; yol.uv1_scale = Vector3.ONE * 1.2
	var tc := Color.html("#9b8a72"); yol.albedo_color = Color(tc.r * 1.2, tc.g * 1.1, tc.b)
	var yst := SurfaceTool.new(); yst.begin(Mesh.PRIMITIVE_TRIANGLES)
	var ilk_ev = null
	var serit := {}
	var kasaba: bool = v.get("kasaba", false) == true
	donem_kip = "s" if v.get("sehir", false) == true else ("k" if kasaba else "")
	for b in v["b"]:
		var tip: String = b["tip"]
		if b.get("insa") != null and tip in ["yol", "asfalt", "kopru", "cit", "lamba", "teras"]: continue
		if tip in ["yol", "asfalt", "kopru", "cit"]:
			serit[int(b["z"]) * WN + int(b["x"])] = b
			continue
		if tip == "cami": pass  # camiye dokunma: olduğu gibi çiz
		var model := tip
		if tip == "ev" and kasaba: model = "evsehir" if v.get("sehir", false) == true else "evkasaba"
		if tip == "mezarlik2": model = "mezarlik"
		if tip == "bahce" and int(b.get("lv", 1)) >= 3: model = "bahce3"  # web model(): bahçe seviye 3 ayrı model
		if tip == "cadir": model = "karacadir"  # web: çadır binası karaçadır modeli
		if tip == "ambar" and b.get("gocebe", false) == true: model = "yukyeri"  # web: göçebe ambarı = çadır altında yük
		if tip in ["lamba", "teras"]:
			var bx: int = BOY.get(tip, 1)
			var _t4 := Time.get_ticks_usec()
			proc_bina(tip, Vector3(b["x"] + bx / 2.0 - YARI, 0, b["z"] + bx / 2.0 - YARI), int(b.get("rot", 0)))
			if _perf_yuk: _yk["proc"] = int(_yk.get("proc", 0)) + Time.get_ticks_usec() - _t4
			continue
		if not model_var(model): continue
		var boy: int = BOY.get(tip, 1)
		var _t0 := Time.get_ticks_usec()
		bina_koy_dunya(model, Vector3(b["x"] + boy / 2.0 - YARI, 0, b["z"] + boy / 2.0 - YARI), int(b.get("rot", 0)), int(b["id"]))
		var _t1 := Time.get_ticks_usec()
		bina_gorunum(b)
		if _perf_yuk: _yk["koy"] = int(_yk.get("koy", 0)) + _t1 - _t0; _yk["gor"] = int(_yk.get("gor", 0)) + Time.get_ticks_usec() - _t1
		if b.get("insa") != null and int(b["insa"].get("hedef", 1)) == 1: continue
		var _t2 := Time.get_ticks_usec()
		if tip == "tarla": ekin_yenile(b)
		if _perf_yuk: _yk["ekin"] = int(_yk.get("ekin", 0)) + Time.get_ticks_usec() - _t2
		var _t3 := Time.get_ticks_usec()
		if tip in HAYVAN_TUR: hayvan_koy(tip, Vector3(b["x"] + boy / 2.0 - YARI, 0, b["z"] + boy / 2.0 - YARI), HAYVAN_TUR[tip][1] + int(b.get("lv", 1)) - 1, int(b["id"]))
		if _perf_yuk: _yk["hayvan"] = int(_yk.get("hayvan", 0)) + Time.get_ticks_usec() - _t3
		if tip == "ev" and ilk_ev == null: ilk_ev = Vector3(b["x"] - YARI, 0, b["z"] - YARI)
	yol_serit = serit; yol_kasaba = kasaba
	if _perf_yuk: _yo += "%s %d  " % ["binalar", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	yol_ciz(serit, t, kasaba)
	if _perf_yuk: _yo += "%s %d  " % ["yollar", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	hale_kur()
	if _perf_yuk: _yo += "%s %d  " % ["hale", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	koylu_koy(serit, 0)
	call_deferred("hazirla_hepsi"); call_deferred("kutuk_ciz"); call_deferred("isaret_ciz"); call_deferred("hasar_ciz"); call_deferred("mezar_ciz"); call_deferred("oto_topla"); call_deferred("cubuk_guncelle")
	if _perf_yuk: _yo += "%s %d  " % ["koylu", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	tarlaci_yenile()
	if _perf_yuk: _yo += "%s %d  " % ["tarlaci", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	dag_kur(t)
	if _perf_yuk: _yo += "%s %d  " % ["dag", Time.get_ticks_msec() - _yt]; _yt = Time.get_ticks_msec()
	web_orman(t)
	if ilk_ev != null and hedef_arg == Vector3.ZERO: hedef = ilk_ev
	if _perf_yuk: _yo += "orman %d" % (Time.get_ticks_msec() - _yt); print("YUKLEME ", _yo, " ", _yk, " duz_onbellek ", _duz.size())

const M32 := 0xFFFFFFFF

func hash32(n: int) -> float:
	# web oyunundaki hash() ile birebir aynı (çatı rengi vb. aynı çıksın)
	n = n & M32
	n = ((n ^ 61) ^ (n >> 16)) & M32
	n = (n + (n << 3)) & M32
	n = (n ^ (n >> 4)) & M32
	n = (n * 0x27d4eb2d) & M32
	n = (n ^ (n >> 15)) & M32
	return n / 4294967295.0
func rnd(i: int, k: int) -> float: return hash32(i * 131 + k * 7919 + 17)

const EKIN_DIZ := {"karpuz": 2, "kabak": 2, "lahana": 2, "sogan": 4, "sarimsak": 4, "cilek": 3}
var _ekin := {}
var _ekin_mat: StandardMaterial3D
func parca(st: SurfaceTool, pm: PrimitiveMesh, tr: Transform3D, renk: Color):
	var a := pm.get_mesh_arrays()
	var v: PackedVector3Array = a[Mesh.ARRAY_VERTEX]; var nn: PackedVector3Array = a[Mesh.ARRAY_NORMAL]; var ix: PackedInt32Array = a[Mesh.ARRAY_INDEX]
	for i in ix:
		st.set_color(renk); st.set_normal((tr.basis * nn[i]).normalized()); st.add_vertex(tr * v[i])
func kutu_m(sx, sy, sz) -> BoxMesh: var b := BoxMesh.new(); b.size = Vector3(sx, sy, sz); return b
func sil_m(r1, r2, h, n := 6) -> CylinderMesh: var c := CylinderMesh.new(); c.top_radius = r1; c.bottom_radius = r2; c.height = h; c.radial_segments = n; c.rings = 1; return c
func ekin_mesh(tip: String, as_: int) -> Mesh:
	# web oyunundaki ekinModel ile aynı yerleşim: 4x4 bitki
	var k := tip + str(as_)
	if _ekin.has(k): return _ekin[k]
	var st := SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var s: float = [0.25, 0.55, 1.0][as_]
	for r in 4:
		for c in 4:
			var x := -0.3 + c * 0.2 + (r % 2) * 0.05; var z := -0.3 + r * 0.2; var j := (r * 4 + c) * 0.37
			if tip == "bugday":
				for q in 3:
					var ox := sin(j + q) * 0.035; var oz := cos(j * 2 + q) * 0.035; var h := 0.32 * s * (0.85 + 0.15 * sin(j + q * 2))
					var bz := Basis.from_euler(Vector3(sin(j + q) * 0.12, j, 0))
					parca(st, kutu_m(0.012, h, 0.012), Transform3D(bz, Vector3(x + ox, 0.07 + h / 2, z + oz)), Color.html("#7c9a3a") if as_ < 2 else Color.html("#c49b45"))
					if as_ == 2: parca(st, kutu_m(0.022, 0.07, 0.022), Transform3D(bz, Vector3(x + ox, 0.07 + h + 0.03, z + oz)), Color.html("#d9bc6a"))
			elif tip == "misir":
				var h := 0.5 * s
				parca(st, sil_m(0.012, 0.016, h, 5), Transform3D(Basis(), Vector3(x, 0.07 + h / 2, z)), Color.html("#5f8a2e"))
				for q in 2:
					parca(st, kutu_m(0.16 * s, 0.01, 0.035), Transform3D(Basis.from_euler(Vector3(0, j + q * 2, -0.5 if q else 0.5)), Vector3(x + (0.05 if q else -0.05) * s, 0.07 + h * (0.45 + q * 0.2), z)), Color.html("#6e9a34"))
				if as_ == 2:
					parca(st, sil_m(0.018, 0.022, 0.1, 6), Transform3D(Basis.from_euler(Vector3(0, 0, 0.25)), Vector3(x + 0.025, 0.07 + h * 0.6, z)), Color.html("#e2b83a"))
					parca(st, sil_m(0.0, 0.012, 0.07, 4), Transform3D(Basis(), Vector3(x, 0.07 + h + 0.03, z)), Color.html("#c9a35a"))
			elif tip == "havuc":
				for q in 3:
					parca(st, kutu_m(0.02, 0.14 * s, 0.01), Transform3D(Basis.from_euler(Vector3(0.25, q * 1.1, 0)), Vector3(x + sin(q * 2) * 0.02, 0.07 + 0.07 * s, z + cos(q * 2) * 0.02)), Color.html("#4f8a2a"))
				if as_ == 2: parca(st, sil_m(0.0, 0.03, 0.05, 6), Transform3D(Basis.from_euler(Vector3(PI, 0, 0)), Vector3(x, 0.075, z)), Color.html("#e0701e"))
			else:
				if (r + c) % 2: continue
				var sm := SphereMesh.new(); sm.radius = 0.07 * s + 0.02; sm.height = sm.radius * 2; sm.radial_segments = 8; sm.rings = 4
				parca(st, sm, Transform3D(Basis().scaled(Vector3(1.2, 0.8, 1.2)), Vector3(x, 0.07 + 0.07 * s, z)), Color.html("#3f7a2a"))
	var me := st.commit()
	if _ekin_mat == null:
		_ekin_mat = StandardMaterial3D.new(); _ekin_mat.vertex_color_use_as_albedo = true; _ekin_mat.roughness = 0.9
	me.surface_set_material(0, _ekin_mat)
	_ekin[k] = me
	return me

func ekin_koy(e: Dictionary, merkez: Vector3, kap: Node3D = null):
	var simdi := Time.get_unix_time_from_system() * 1000.0
	var f: float = (simdi - float(e["bas"])) / max(1.0, float(e["bit"]) - float(e["bas"]))
	var as_ := 2 if f >= 1 else (1 if f >= 0.45 else 0)
	var tip: String = e["tip"]
	if FileAccess.file_exists("res://modeller/ekin_%s.glb" % tip):
		var n: int = EKIN_DIZ.get(tip, 3); var ara := 0.84 / n; var sc: float = [0.45, 0.78, 1.0][as_]
		var ad := "ekin_%s" % tip if as_ == 2 else "ekin_%s_y" % tip
		for r in n:
			for c in n:
				var j := r * 7 + c * 3 + tip.length()
				var p := Vector3(-0.42 + ara * (c + 0.5) + sin(j) * ara * 0.08, 0.07, -0.42 + ara * (r + 0.5) + cos(j) * ara * 0.08)
				var mk := model_koy(ad, merkez + p, sc, j * 1.37)
				if kap and mk: mk.reparent(kap)
		return
	var mi := MeshInstance3D.new(); mi.mesh = ekin_mesh(tip, as_); mi.position = merkez; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF  # alçak ekinin gölgesi görünmez, çizim çağrısı kazanılır
	if kap: kap.add_child(mi)
	else: add_child(mi)

func hayvan_koy(tip: String, merkez: Vector3, n: int, bid := 0):
	# web'deki gibi: ağıl/ahır/kümes içinde dolaşan hayvanlar (merkeze göre ±0.55, -0.1..0.9)
	var H: Array = HAYVAN_TUR[tip]
	for i in n:
		var yer := Vector3(randf_range(-0.55, 0.55), 0.04, randf_range(-0.1, 0.9))
		var d := model_koy(H[0], merkez + yer, float(H[2]), randf() * TAU)
		if d: hayvanlar.append({"d": d, "m": merkez, "h": yer, "bekle": randf() * 3, "hiz": float(H[3]), "bid": bid, "j": i})

var kosH := PackedFloat32Array()
func dag_kur(t: Array):
	# web yukseklikKur + dagMeshYap: dağ karolarında kenardan uzaklığa göre yükseklik
	var H := PackedFloat32Array(); H.resize(WN * WN); var q := []
	for i in WN * WN: H[i] = 1e9 if int(t[i]) == 5 else 0.0
	for i in WN * WN:
		if int(t[i]) != 5: continue
		var x := i % WN; var z := i / WN
		for d in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
			var xx: int = x + d[0]; var zz: int = z + d[1]
			var kt := int(t[zz * WN + xx]) if (xx >= 0 and zz >= 0 and xx < WN and zz < WN) else -1
			if kt != 5: H[i] = 1; q.append(i); break
	var h := 0
	while h < q.size():
		var i: int = q[h]; h += 1; var x := i % WN; var z := i / WN
		for d in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
			var xx: int = x + d[0]; var zz: int = z + d[1]
			if xx < 0 or zz < 0 or xx >= WN or zz >= WN: continue
			var j := zz * WN + xx
			if H[j] > H[i] + 1: H[j] = H[i] + 1; q.append(j)
	for i in WN * WN:
		if int(t[i]) == 5: H[i] = min(7.5, pow(H[i], 1.15) * 0.95) * (0.8 + rnd(i, 501) * 0.4) + 0.3
	kosH.resize((WN + 1) * (WN + 1))
	for cz in WN + 1:
		for cx in WN + 1:
			var top := 0.0; var n := 0; var hepsi := true
			for d in [[-1, -1], [0, -1], [-1, 0], [0, 0]]:
				var x: int = cx + d[0]; var z: int = cz + d[1]
				if x < 0 or z < 0 or x >= WN or z >= WN: hepsi = false; continue
				var i := z * WN + x
				if int(t[i]) != 5: hepsi = false
				else: top += H[i]; n += 1
			kosH[cz * (WN + 1) + cx] = top / n if (hepsi and n > 0) else 0.0
	# ağ: her dağ karosu iki üçgen; renk eğim ve yüksekliğe göre (çim → kaya → kar)
	var st := SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var var_ := false
	var KH := func(cx, cz): return kosH[clamp(cz, 0, WN) * (WN + 1) + clamp(cx, 0, WN)]
	for i in WN * WN:
		if int(t[i]) != 5: continue
		var_ = true
		var x := i % WN; var z := i / WN
		for c in [[x, z], [x + 1, z], [x, z + 1], [x + 1, z], [x + 1, z + 1], [x, z + 1]]:
			var cx: int = c[0]; var cz: int = c[1]
			var hh: float = KH.call(cx, cz)
			var nrm := Vector3(-(KH.call(cx + 1, cz) - KH.call(cx - 1, cz)) * 0.5, 1.0, -(KH.call(cx, cz + 1) - KH.call(cx, cz - 1)) * 0.5).normalized()
			var dik := 1.0 - nrm.y; var r := rnd(cz * (WN + 1) + cx, 77)
			var col := Color.html("#55692e")
			col = col.lerp(Color.html("#5e5a52") if r < 0.5 else Color.html("#6b665d"), smoothstep(0.22, 0.5, dik + hh * 0.09))
			if hh > 6.4 + r * 0.6: col = col.lerp(Color.html("#eef1f2"), smoothstep(0.0, 0.25, 0.6 - dik))
			if hh < 0.35: col = col.lerp(Color.html("#7b9443"), 0.7)
			st.set_color(col); st.set_normal(nrm); st.add_vertex(Vector3(cx - YARI, hh, cz - YARI))
	if not var_: return
	var mi := MeshInstance3D.new(); mi.mesh = st.commit(); add_child(mi)
	var mt := StandardMaterial3D.new(); mt.vertex_color_use_as_albedo = true; mt.roughness = 0.96
	mt.albedo_texture = load("res://doku/kaya.png"); mt.uv1_triplanar = true; mt.uv1_world_triplanar = true; mt.uv1_scale = Vector3.ONE * 0.9
	mi.material_override = mt

# --- kıvrımlı dere (web irmakEgriKur/irmakMesafe/irmakBant/irmakYatakYap): dere karolarından yumuşak eğri, çevresi oyulmuş yatak
var irmak_seg: Array = []
var irmak_kova := {}
var irmak_golet = null
const IRMAK_IC := 0.46
const IRMAK_DIS := 0.84
func irmak_egri_kur(v: Dictionary):
	irmak_seg = []; irmak_kova = {}; irmak_golet = null; _ir_a.resize(0)
	var ir = v.get("irmak")
	if not ir is Dictionary or not ir.get("yol") is Array or ir["yol"].size() < 2: return
	var l: Array = ir["yol"]
	var p := []
	for i in l: p.append(Vector2(int(i) % WN + 0.5 - YARI, int(i) / WN + 0.5 - YARI))
	var s1: Vector2 = p[-1]; var s0: Vector2 = p[-2]; p.append(s1 + (s1 - s0) * 1.5)  # denize doğru uzat
	for k in 3:  # Chaikin yumuşatma
		var q := [p[0]]
		for j in p.size() - 1:
			var A: Vector2 = p[j]; var B: Vector2 = p[j + 1]; q.append(A * 0.75 + B * 0.25); q.append(A * 0.25 + B * 0.75)
		q.append(p[-1]); p = q
	for j in p.size() - 1:
		var A: Vector2 = p[j]; var B: Vector2 = p[j + 1]; irmak_seg.append([A, B])
		var x0 := int(floor(min(A.x, B.x) + YARI)) - 2; var x1 := int(floor(max(A.x, B.x) + YARI)) + 2
		var z0 := int(floor(min(A.y, B.y) + YARI)) - 2; var z1 := int(floor(max(A.y, B.y) + YARI)) + 2
		for z in range(z0, z1 + 1):
			for x in range(x0, x1 + 1):
				if x < 0 or z < 0 or x >= WN or z >= WN: continue
				var kk := z * WN + x
				if not irmak_kova.has(kk): irmak_kova[kk] = []
				irmak_kova[kk].append(j)
	var g: Array = ir.get("golet", []) if ir.get("golet") is Array else []
	if not g.is_empty():
		var c := Vector2.ZERO
		for i in g + [l[0]]: c += Vector2(int(i) % WN + 0.5 - YARI, int(i) / WN + 0.5 - YARI)
		c /= g.size() + 1; irmak_golet = {"c": c, "r": 0.75 + sqrt(g.size()) * 0.32}
func selale_yap(v: Dictionary):
	# web selaleYap: derenin başında dağdan dökülen akan su şeridi, dibinde köpük
	var ir = v.get("irmak")
	if not ir is Dictionary or not ir.get("selale") is Dictionary: return
	var s: Dictionary = ir["selale"]; if int(s.get("dag", -1)) < 0: return
	var A := karo_poz(int(s["i"])); var B := karo_poz(int(s["dag"])); var yon := (B - A).normalized(); var yan := Vector3(-yon.z, 0, yon.x)
	var son := 2
	for k in range(2, 7):
		var q := A + yon * k; var xi := int(floor(q.x + YARI)); var zi := int(floor(q.z + YARI))
		if xi < 0 or zi < 0 or xi >= WN or zi >= WN or int(arazi_t[zi * WN + xi]) != 5: break
		son = k
	var st := SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES); const ADIM := 18; var pts := []
	for k in ADIM + 1:
		var f := float(k) / ADIM; var q := A + yon * (0.15 + f * son)
		var y: float = max(-0.12, yerY(q.x, q.z) + 0.08); var w := 0.34 + 0.16 * (1.0 - f)
		pts.append([Vector3(q.x, y, q.z) - yan * w, Vector3(q.x, y, q.z) + yan * w, f * 3.0])
	for k in ADIM:
		var a0: Array = pts[k]; var a1: Array = pts[k + 1]
		for e in [[a0[0], 0, a0[2]], [a0[1], 1, a0[2]], [a1[0], 0, a1[2]], [a0[1], 1, a0[2]], [a1[1], 1, a1[2]], [a1[0], 0, a1[2]]]:
			st.set_uv(Vector2(e[1], e[2])); st.add_vertex(e[0])
	var img := Image.create(64, 256, false, Image.FORMAT_RGBA8); img.fill(Color(205 / 255.0, 228 / 255.0, 232 / 255.0, 0.8))
	var rng := RandomNumberGenerator.new(); rng.seed = 7
	for i in 90:
		var x := rng.randi() % 64; var y0 := rng.randi() % 256; var h := 20 + rng.randi() % 60
		for yy in h:
			var al: float = 1.0 - abs(float(yy) / h - 0.5) * 2.0
			for xx in range(x, min(64, x + 2)):
				var py := (y0 + yy) % 256; var c := img.get_pixel(xx, py); img.set_pixel(xx, py, c.lerp(Color(1, 1, 1, 1), al * 0.9))
	var sm := ShaderMaterial.new(); sm.shader = load("res://selale.gdshader"); sm.set_shader_parameter("doku", ImageTexture.create_from_image(img))
	var mi := MeshInstance3D.new(); mi.mesh = st.commit(); mi.material_override = sm; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(mi)
	var kp := CPUParticles3D.new(); add_child(kp); kp.position = A + yon * 0.2 + Vector3(0, -0.05, 0)
	var q2 := QuadMesh.new(); q2.size = Vector2.ONE * 0.12; var pm := StandardMaterial3D.new(); pm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; pm.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES; pm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; pm.vertex_color_use_as_albedo = true
	var gt := GradientTexture2D.new(); gt.fill = GradientTexture2D.FILL_RADIAL; gt.fill_from = Vector2(0.5, 0.5); gt.fill_to = Vector2(1, 0.5); var gg := Gradient.new(); gg.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0)]); gt.gradient = gg; pm.albedo_texture = gt; q2.material = pm; kp.mesh = q2
	kp.amount = 16; kp.lifetime = 0.9; kp.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX; kp.emission_box_extents = Vector3(0.25, 0, 0.25); kp.direction = Vector3.UP; kp.spread = 40; kp.initial_velocity_min = 0.5; kp.initial_velocity_max = 0.9; kp.gravity = Vector3(0, -1.2, 0)
	var g2 := Gradient.new(); g2.colors = PackedColorArray([Color(0.96, 0.98, 0.99, 0.9), Color(0.96, 0.98, 0.99, 0)]); kp.color_ramp = g2
func irmak_yon(v: Dictionary) -> Dictionary:
	# web irmakYon: her dere karesinin akış yönü (bir sonrakine doğru)
	var y := {}; var ir = v.get("irmak")
	if not ir is Dictionary or not ir.get("yol") is Array: return y
	var l: Array = ir["yol"]
	for k in l.size():
		var A := int(l[k]); var B := int(l[min(l.size() - 1, k + 1)]); var P := int(l[max(0, k - 1)])
		var d := Vector2(B % WN - A % WN, B / WN - A / WN)
		if k == l.size() - 1: d = Vector2(A % WN - P % WN, A / WN - P / WN)
		y[A] = d.normalized() if d.length() > 0 else Vector2.ZERO
	for i in (ir.get("golet", []) if ir.get("golet") is Array else []): y[int(i)] = y.get(int(l[0]), Vector2.ZERO)
	return y
func irmak_mesafe(wx: float, wz: float) -> float:
	var en := 9.0
	var k = irmak_kova.get(int(floor(wz + YARI)) * WN + int(floor(wx + YARI)))
	if k != null:
		var P := Vector2(wx, wz)
		if _ir_a.size() != irmak_seg.size(): _ir_hazirla()
		var en2 := en * en
		for j in k:
			var A: Vector2 = _ir_a[j]; var D: Vector2 = _ir_d[j]; var AP := P - A
			var tt: float = clamp(AP.dot(D) * _ir_il[j], 0.0, 1.0)
			var q := AP - D * tt; var d2 := q.length_squared()
			if d2 < en2: en2 = d2
		en = sqrt(en2)
	if irmak_golet != null: en = min(en, max(0.0, (Vector2(wx, wz) - irmak_golet["c"]).length() - irmak_golet["r"] + 0.45))
	return en
# dere parçaları düz dizilerde (iç içe dizi okumadan; aynı hesap, daha hızlı)
var _ir_a := PackedVector2Array(); var _ir_d := PackedVector2Array(); var _ir_il := PackedFloat32Array()
func _ir_hazirla():
	_ir_a.resize(irmak_seg.size()); _ir_d.resize(irmak_seg.size()); _ir_il.resize(irmak_seg.size())
	for j in irmak_seg.size():
		var A: Vector2 = irmak_seg[j][0]; var D: Vector2 = irmak_seg[j][1] - A
		_ir_a[j] = A; _ir_d[j] = D; _ir_il[j] = 1.0 / max(1e-6, D.length_squared())
func irmak_profil(d: float) -> float:
	if d >= IRMAK_DIS: return 0.0
	if d <= IRMAK_IC: return -0.22
	var f := (d - IRMAK_IC) / (IRMAK_DIS - IRMAK_IC); return -0.22 * (1.0 - f * f * (3.0 - 2.0 * f))
func irmak_bant(t: Array) -> Dictionary:
	var b := {}
	if irmak_seg.is_empty(): return b
	for i in WN * WN:
		if int(t[i]) != 4: continue
		var x := i % WN; var z := i / WN
		for dz in [-1, 0, 1]:
			for dx in [-1, 0, 1]:
				var xx: int = x + dx; var zz: int = z + dz
				if xx < 0 or zz < 0 or xx >= WN or zz >= WN: continue
				var j := zz * WN + xx; var tj := int(t[j])
				if tj == 4 or (tj in [1, 2, 3] and not karo_bina.has(j) and not yol_serit_ham.has(j)): b[j] = true
	return b
var yol_serit_ham := {}
var irmak_bant_k := {}
func yatak_y(wx: float, wz: float) -> float:
	var i := int(floor(wz + YARI)) * WN + int(floor(wx + YARI))
	return irmak_profil(irmak_mesafe(wx, wz)) if irmak_bant_k.has(i) else 0.0
func irmak_yatak(t: Array, bant: Dictionary) -> ArrayMesh:
	const SUB := 4; var W := WN * SUB + 1; var vmap := {}
	var st := SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var taban := Color("#7b9443"); var c1 := Color("#6e5a40"); var c2 := Color("#5a4a36")
	var verts := PackedVector3Array(); var cols := PackedColorArray()
	var vert := func(gx: int, gz: int) -> int:
		var key := gz * W + gx
		if vmap.has(key): return vmap[key]
		var wx := float(gx) / SUB - YARI; var wz := float(gz) / SUB - YARI
		# köşeye değen dört karodan biri bant dışı karaysa köşe zeminde sabit kalır (dizi oluşturmadan, aynı kural)
		var sabit := false
		var xa: int = (gx - 1) / SUB if gx % SUB == 0 else gx / SUB; var xb: int = gx / SUB
		var za: int = (gz - 1) / SUB if gz % SUB == 0 else gz / SUB; var zb: int = gz / SUB
		if gx == 0: xa = -1
		if gz == 0: za = -1
		for zz in [za, zb]:
			if sabit: break
			if zz < 0 or zz >= WN: continue
			for xx in [xa, xb]:
				if xx < 0 or xx >= WN: continue
				var ti: int = zz * WN + xx
				if not bant.has(ti) and int(t[ti]) > 0: sabit = true; break
		var h := 0.0 if sabit else irmak_profil(irmak_mesafe(wx, wz))
		if not sabit and h > -0.2 and h < 0: h += sin(wx * 7.1) * cos(wz * 6.3) * 0.008
		var f: float = min(1.0, -h / 0.22)
		var c := taban.lerp(c1, smoothstep(0.05, 0.45, f)).lerp(c2, smoothstep(0.6, 1.0, f))
		var j := verts.size(); verts.append(Vector3(wx, h, wz)); cols.append(Color(min(1.0, c.r / taban.r), min(1.0, c.g / taban.g), min(1.0, c.b / taban.b)))
		vmap[key] = j; return j
	var ind := PackedInt32Array(); var yan := []
	for i in bant:
		var x: int = i % WN; var z: int = i / WN
		for sz in SUB:
			for sx in SUB:
				var gx := x * SUB + sx; var gz := z * SUB + sz
				# önbellekteki köşe doğrudan okunur, yalnız yeni köşede hesap yapılır (sonuç aynı)
				var k0 := gz * W + gx; var k1 := k0 + 1; var k2 := k0 + W; var k3 := k2 + 1
				var A: int = vmap[k0] if vmap.has(k0) else vert.call(gx, gz); var B: int = vmap[k1] if vmap.has(k1) else vert.call(gx + 1, gz)
				var C: int = vmap[k2] if vmap.has(k2) else vert.call(gx, gz + 1); var D: int = vmap[k3] if vmap.has(k3) else vert.call(gx + 1, gz + 1)
				ind.append_array([A, B, C, B, D, C])
		# denize bakan kenarlara toprak etek
		for d in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
			var xx: int = x + d[0]; var zz: int = z + d[1]
			var tt := 0 if (xx < 0 or zz < 0 or xx >= WN or zz >= WN) else int(t[zz * WN + xx])
			if tt != 0: continue
			for s2 in SUB:
				var g1: Array; var g2: Array
				if d[0] == 1: g1 = [(x + 1) * SUB, z * SUB + s2]; g2 = [(x + 1) * SUB, z * SUB + s2 + 1]
				elif d[0] == -1: g1 = [x * SUB, z * SUB + s2 + 1]; g2 = [x * SUB, z * SUB + s2]
				elif d[1] == 1: g1 = [x * SUB + s2 + 1, (z + 1) * SUB]; g2 = [x * SUB + s2, (z + 1) * SUB]
				else: g1 = [x * SUB + s2, z * SUB]; g2 = [x * SUB + s2 + 1, z * SUB]
				yan.append([verts[vert.call(g1[0], g1[1])], verts[vert.call(g2[0], g2[1])]])
	# düz yüz gölgesi: her üçgen kendi köşeleri ve normaliyle (SurfaceTool yerine diziler — aynı ağ, daha hızlı)
	var tv := PackedVector3Array(); var tn := PackedVector3Array(); var tc := PackedColorArray()
	var nu := ind.size(); tv.resize(nu); tn.resize(nu); tc.resize(nu)
	for k in range(0, nu, 3):
		var a := verts[ind[k]]; var b := verts[ind[k + 1]]; var c := verts[ind[k + 2]]
		var n := (b - a).cross(c - a).normalized()
		if n.y < 0: n = -n
		tv[k] = a; tv[k + 1] = b; tv[k + 2] = c; tn[k] = n; tn[k + 1] = n; tn[k + 2] = n
		tc[k] = cols[ind[k]]; tc[k + 1] = cols[ind[k + 1]]; tc[k + 2] = cols[ind[k + 2]]
	var m := ArrayMesh.new()
	if nu > 0:
		var arr := []; arr.resize(Mesh.ARRAY_MAX); arr[Mesh.ARRAY_VERTEX] = tv; arr[Mesh.ARRAY_NORMAL] = tn; arr[Mesh.ARRAY_COLOR] = tc
		m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	if not yan.is_empty():
		var ys := SurfaceTool.new(); ys.begin(Mesh.PRIMITIVE_TRIANGLES)
		var yc := Color("#7a5c3e")
		for e in yan:
			var p1: Vector3 = e[0]; var p2: Vector3 = e[1]; var a1 := Vector3(p1.x, -0.6, p1.z); var a2 := Vector3(p2.x, -0.6, p2.z)
			var n := (p2 - p1).cross(a1 - p1).normalized()
			for v3 in [p1, p2, a1, p2, a2, a1]: ys.set_normal(n); ys.set_color(yc); ys.add_vertex(v3)
		ys.commit(m)
		var ymt := StandardMaterial3D.new(); ymt.roughness = 1.0; ymt.vertex_color_use_as_albedo = true; ymt.albedo_texture = load("res://doku/toprak.png"); ymt.uv1_triplanar = true; ymt.uv1_world_triplanar = true; ymt.uv1_scale = Vector3.ONE * 1.2
		m.surface_set_material(1, ymt)
	return m
func yerY(wx: float, wz: float) -> float:
	if kosH.is_empty(): return 0.0
	var fx := wx + YARI; var fz := wz + YARI
	if fx < 0 or fz < 0 or fx >= WN or fz >= WN: return 0.0
	var x := int(floor(fx)); var z := int(floor(fz)); var u := fx - x; var v := fz - z
	var K := func(a, b): return kosH[(z + b) * (WN + 1) + x + a]
	return (K.call(0, 0) * (1 - u) + K.call(1, 0) * u) * (1 - v) + (K.call(0, 1) * (1 - u) + K.call(1, 1) * u) * v

# --- web Parca benzeri: renge göre gruplanmış parçalar, malzeme web'deki gibi renkten (doku dahil)
var _pc := {}
func pc_ekle(pm: PrimitiveMesh, renk: String, pos: Vector3, rot := Vector3.ZERO, olc := Vector3.ONE):
	pc_tr(pm, renk, Transform3D(Basis.from_euler(rot).scaled(olc), pos))
# yol/lamba/teras parçaları renge göre tek ağda; parça köşeleri (açılmış üçgenler) şekil başına bir kez hesaplanıp
# dönüşüm motorda toplu uygulanır — SurfaceTool'a köşe köşe eklemekle aynı ağ, çok daha hızlı
var _pm_dizi := {}
func _pm_anahtar(pm: PrimitiveMesh) -> String:
	if pm is BoxMesh: return "b%s" % (pm as BoxMesh).size
	if pm is CylinderMesh: var c := pm as CylinderMesh; return "c%s,%s,%s,%d,%d" % [c.top_radius, c.bottom_radius, c.height, c.radial_segments, c.rings]
	if pm is SphereMesh: var q := pm as SphereMesh; return "s%s,%s,%d,%d" % [q.radius, q.height, q.radial_segments, q.rings]
	return ""
func _pm_ac(pm: PrimitiveMesh) -> Array:
	var k := _pm_anahtar(pm)
	if k != "" and _pm_dizi.has(k): return _pm_dizi[k]
	var a := pm.get_mesh_arrays()
	var v: PackedVector3Array = a[Mesh.ARRAY_VERTEX]; var nn: PackedVector3Array = a[Mesh.ARRAY_NORMAL]; var ix: PackedInt32Array = a[Mesh.ARRAY_INDEX]
	var fv := PackedVector3Array(); var fn := PackedVector3Array(); fv.resize(ix.size()); fn.resize(ix.size())
	for j in ix.size(): fv[j] = v[ix[j]]; fn[j] = nn[ix[j]]
	var r := [fv, fn]
	if k != "": _pm_dizi[k] = r
	return r
func pc_tr(pm: PrimitiveMesh, renk: String, tr: Transform3D):
	var hx := renk.trim_prefix("#").to_lower()
	if not _pc.has(hx): _pc[hx] = [PackedVector3Array(), PackedVector3Array()]
	var d := _pm_ac(pm)
	var nv: PackedVector3Array = tr * (d[0] as PackedVector3Array)
	var nb: PackedVector3Array = Transform3D(tr.basis, Vector3.ZERO) * (d[1] as PackedVector3Array)
	var b := tr.basis
	if not (is_equal_approx(b.x.length(), 1.0) and is_equal_approx(b.y.length(), 1.0) and is_equal_approx(b.z.length(), 1.0)):
		for j in nb.size(): nb[j] = nb[j].normalized()
	_pc[hx][0].append_array(nv); _pc[hx][1].append_array(nb)
func pc_bitir() -> Node3D:
	var kok := Node3D.new()
	for hx in _pc:
		var pv: PackedVector3Array = _pc[hx][0]
		if pv.is_empty(): continue
		var pcl := PackedColorArray(); pcl.resize(pv.size()); pcl.fill(Color.WHITE)
		var arr := []; arr.resize(Mesh.ARRAY_MAX); arr[Mesh.ARRAY_VERTEX] = pv; arr[Mesh.ARRAY_NORMAL] = _pc[hx][1]; arr[Mesh.ARRAY_COLOR] = pcl
		var am := ArrayMesh.new(); am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
		var mi := MeshInstance3D.new(); mi.mesh = am
		if not _malz.has(hx): _malz[hx] = malz_yap(hx)
		mi.material_override = _malz[hx]; kok.add_child(mi)
	_pc = {}
	return kok
func kure_m(r: float) -> SphereMesh: var m := SphereMesh.new(); m.radius = r; m.height = r * 2; m.radial_segments = 6; m.rings = 3; return m

func proc_bina(tip: String, m: Vector3, rot: int):
	# GLB'si olmayan web binaları (modelProsedur): yerel parçaları döndürüp dünyaya ekle
	var bz := Basis(Vector3.UP, rot * PI / 2)
	var E := func(pm, renk, p, r := Vector3.ZERO, o := Vector3.ONE):
		var tr := Transform3D(bz * Basis.from_euler(r).scaled(o), m + bz * p)
		pc_tr(pm, renk, tr)
	if tip == "lamba":
		var o := 0.42
		E.call(sil_m(0.05, 0.06, 0.04, 8), "#858077", Vector3(o, 0.02, o)); E.call(sil_m(0.016, 0.02, 0.7, 8), "#2b2b2e", Vector3(o, 0.37, o))
		E.call(kutu_m(0.12, 0.02, 0.02), "#2b2b2e", Vector3(o - 0.05, 0.72, o)); E.call(sil_m(0.0, 0.06, 0.05, 4), "#2b2b2e", Vector3(o - 0.1, 0.735, o))
		E.call(kutu_m(0.055, 0.07, 0.055), "#ffd98a", Vector3(0.32, 0.675, 0.42))
		lamba_yer.append(m + bz * Vector3(0.32, 0.02, 0.42))
	elif tip == "teras":
		E.call(kutu_m(0.8, 0.06, 0.74), "#858077", Vector3(0, 0.03, 0)); E.call(kutu_m(0.66, 0.36, 0.6), "#a7a298", Vector3(0, 0.24, -0.02))
		E.call(kutu_m(0.7, 0.04, 0.64), "#858077", Vector3(0, 0.44, -0.02)); E.call(kutu_m(0.64, 0.3, 0.58), "#ece3d0", Vector3(0, 0.61, -0.02))
		E.call(kutu_m(0.7, 0.04, 0.64), "#bdb7ac", Vector3(0, 0.78, -0.02))
		for q in [[0, 0.29, 0.7, 0.03], [0, -0.33, 0.7, 0.03], [-0.34, -0.02, 0.03, 0.64], [0.34, -0.02, 0.03, 0.64]]: E.call(kutu_m(q[2], 0.09, q[3]), "#e2d4b6", Vector3(q[0], 0.845, q[1]))
		E.call(kutu_m(0.22, 0.2, 0.18), "#8a6241", Vector3(-0.16, 0.9, -0.18))
		var pr := PrismMesh.new(); pr.size = Vector3(0.28, 0.08, 0.24); E.call(pr, "#9c4b35", Vector3(-0.16, 1.04 + 0.04, -0.18))
		for k in 3: E.call(kutu_m(0.035, 0.035, 0.01), "#2a1d14", Vector3(-0.23 + k * 0.07, 0.93, -0.088))
		E.call(kutu_m(0.24, 0.015, 0.05), "#a67c53", Vector3(-0.16, 0.86, -0.07)); E.call(kutu_m(0.14, 0.24, 0.02), "#5b3a22", Vector3(0.1, 0.18, 0.285))
		E.call(kutu_m(0.12, 0.12, 0.02), "#26343a", Vector3(-0.18, 0.27, 0.285))
		for x in [-0.16, 0.16]: E.call(kutu_m(0.12, 0.14, 0.02), "#26343a", Vector3(x, 0.62, 0.275))
		for k in 6: E.call(kutu_m(0.1, 0.03, 0.08), "#bdb7ac", Vector3(0.38, 0.08 + k * 0.12, -0.25 + k * 0.08))

var yol_serit := {}
var yol_kasaba := false
var yol_kok: Node3D = null
func yol_yenile():
	# yol ağı, lambalar ve teraslar aynı birleşik ağda: hepsini yeniden kur
	if yol_kok: yol_kok.queue_free(); yol_kok = null
	lamba_yer.clear()
	for b in kayit_v.get("b", []):
		if b["tip"] in ["lamba", "teras"] and b.get("insa") == null: proc_bina(b["tip"], bina_merkez(b), int(b.get("rot", 0)))
	yol_ciz(yol_serit, arazi_t, yol_kasaba)
	if lamba_hale: lamba_hale.queue_free(); lamba_hale = null
	hale_kur()
func cit_kaldir(c: Dictionary, b: Dictionary):
	kayit_v["b"].erase(c); yol_serit.erase(int(c["z"]) * WN + int(c["x"])); env_ekle("odun", 1); yol_yenile(); kayit_yaz_koy(); bildir("Çit kaldırıldı"); bina_goster(b)
func ek_bul(x: int, z: int, tip: String):
	for b in kayit_v.get("b", []):
		if b["tip"] == tip and int(b["x"]) == x and int(b["z"]) == z: return b
	return null
func yol_ciz(serit: Dictionary, t: Array, kasaba: bool):
	# web yolCiz: toprak yol (tekerlek izleri, çukur, çakıl), ahşap köprü
	var yon := [[1, 0], [-1, 0], [0, 1], [0, -1]]
	var var_ := func(x, z, tipler): var b = serit.get(z * WN + x); return b != null and b["tip"] in tipler
	for i in serit:
		var b: Dictionary = serit[i]; var x: int = i % WN; var z: int = i / WN
		var c := Vector3(x + 0.5 - YARI, 0, z + 0.5 - YARI); var r := rnd(int(b["id"]), 9); var id := int(b["id"])
		if b["tip"] == "yol":
			var renk := "#8a6a48" if r < 0.5 else "#7a5a3a"
			pc_ekle(kutu_m(0.64, 0.02, 0.64), renk, c + Vector3(0, 0.01, 0))
			for d in yon:
				var a: int = d[0]; var dd: int = d[1]
				if var_.call(x + a, z + dd, ["yol", "kopru", "asfalt"]):
					pc_ekle(kutu_m(0.5 if a else 0.64, 0.02, 0.64 if a else 0.5), renk, c + Vector3(a * 0.25, 0.01, dd * 0.25))
					for sg in [-0.14, 0.14]:
						pc_ekle(kutu_m(0.5 if a else 0.035, 0.022, 0.035 if a else 0.5), "#5c4128", c + Vector3(a * 0.25 + (0.0 if a else sg), 0.012, dd * 0.25 + (sg if a else 0.0)))
			if r < 0.16: pc_ekle(sil_m(0.16, 0.18, 0.012, 12), "#4a3524", c + Vector3((rnd(id, 10) - 0.5) * 0.2, 0.024, (rnd(id, 11) - 0.5) * 0.2), Vector3.ZERO, Vector3(1.2, 1, 0.8))
			for q in 3: pc_ekle(kure_m(0.018), "#9b8a72", c + Vector3((rnd(id, 20 + q) - 0.5) * 0.5, 0.02, (rnd(id, 30 + q) - 0.5) * 0.5))
		elif b["tip"] == "asfalt":
			pc_ekle(kutu_m(1.0, 0.03, 1.0), "#3d3d3f" if r < 0.5 else "#424245", c + Vector3(0, 0.015, 0))
			var bag := 0
			for d in yon:
				var a: int = d[0]; var dd: int = d[1]
				if var_.call(x + a, z + dd, ["yol", "kopru", "asfalt"]):
					bag += 1; pc_ekle(kutu_m(0.28 if a else 0.045, 0.006, 0.045 if a else 0.28), "#f2f0e6", c + Vector3(a * 0.3, 0.033, dd * 0.3))
				else:
					pc_ekle(kutu_m(0.07 if a else 1.0, 0.06, 1.0 if a else 0.07), "#b9b6ae", c + Vector3(a * 0.465, 0.03, dd * 0.465))
			if bag == 4 and kasaba:
				pc_ekle(sil_m(0.4, 0.4, 0.004, 24), "#f2f0e6", c + Vector3(0, 0.031, 0)); pc_ekle(sil_m(0.37, 0.37, 0.006, 24), "#3f3f41", c + Vector3(0, 0.032, 0))
				pc_ekle(sil_m(0.22, 0.23, 0.05, 20), "#d8d4cc", c + Vector3(0, 0.05, 0)); pc_ekle(sil_m(0.2, 0.2, 0.012, 20), "#4f8a3c", c + Vector3(0, 0.078, 0))
				for k in 6:
					var aa := k / 6.0 * TAU; pc_ekle(kure_m(0.03), "#e05a6a" if k % 2 else "#f0c419", c + Vector3(cos(aa) * 0.13, 0.09, sin(aa) * 0.13))
				pc_ekle(sil_m(0.008, 0.01, 0.45, 6), "#cfcfcf", c + Vector3(0, 0.3, 0)); pc_ekle(kutu_m(0.012, 0.09, 0.14), "#d62828", c + Vector3(0, 0.47, 0.07))
			elif bag != 2: pc_ekle(kutu_m(0.07, 0.006, 0.07), "#f2f0e6", c + Vector3(0, 0.033, 0))
		elif b["tip"] == "cit":
			for d in yon:
				var a: int = d[0]; var dd: int = d[1]
				if var_.call(x + a, z + dd, ["cit"]): continue
				var e := c + Vector3(a * 0.48, 0, dd * 0.48)
				for y in [0.1, 0.2]: pc_ekle(kutu_m(0.025 if a else 1.0, 0.03, 1.0 if a else 0.025), "#8a6241", e + Vector3(0, y, 0))
				for s2 in [-0.48, 0.0, 0.48]: pc_ekle(kutu_m(0.04, 0.26, 0.04), "#5a3d27", e + Vector3(0.0 if a else s2, 0.13, s2 if a else 0.0))
		elif b["tip"] == "kopru" and kasaba:
			var T := func(xx, zz): return int(t[zz * WN + xx]) if (xx >= 0 and zz >= 0 and xx < WN and zz < WN) else -1
			var xe: bool = not (T.call(x + 1, z) == 4 and T.call(x - 1, z) == 4) and (T.call(x + 1, z) != 4 or T.call(x - 1, z) != 4)
			var L := 1.04; var W := 0.8
			pc_ekle(kutu_m(L if xe else W, 0.08, W if xe else L), "#b4b0a8", c + Vector3(0, 0.06, 0)); pc_ekle(kutu_m(L if xe else W - 0.1, 0.012, W - 0.1 if xe else L), "#3d3d3f", c + Vector3(0, 0.105, 0))
			pc_ekle(kutu_m(L * 0.3 if xe else 0.03, 0.004, 0.03 if xe else L * 0.3), "#f2f0e6", c + Vector3(0, 0.112, 0))
			for sg in [-1, 1]:
				pc_ekle(kutu_m(L if xe else 0.05, 0.1, 0.05 if xe else L), "#c8c4bc", c + Vector3(0.0 if xe else sg * W / 2, 0.16, sg * W / 2 if xe else 0.0))
				pc_ekle(kutu_m(L if xe else 0.055, 0.015, 0.055 if xe else L), "#9a968e", c + Vector3(0.0 if xe else sg * W / 2, 0.215, sg * W / 2 if xe else 0.0))
			pc_ekle(kutu_m(0.12 if xe else W * 0.7, 0.4, W * 0.7 if xe else 0.12), "#a8a49c", c + Vector3(0, -0.18, 0))
		elif b["tip"] == "kopru" and not kasaba:
			var T := func(xx, zz): return int(t[zz * WN + xx]) if (xx >= 0 and zz >= 0 and xx < WN and zz < WN) else -1
			var xe: bool = not (T.call(x + 1, z) == 4 and T.call(x - 1, z) == 4) and (T.call(x + 1, z) != 4 or T.call(x - 1, z) != 4)
			var L := 1.1; var W := 0.62
			for k in 9:
				var o := -L / 2 + (k + 0.5) * L / 9
				pc_ekle(kutu_m(L / 9 - 0.012 if xe else W, 0.04, W if xe else L / 9 - 0.012), "#8b6b45" if k % 2 else "#7a5c3a", c + Vector3(o if xe else 0.0, 0.05 + sin((o / L + 0.5) * PI) * 0.06, 0.0 if xe else o))
			for sg in [-1, 1]:
				for o in [-0.5, 0.0, 0.5]:
					pc_ekle(kutu_m(0.04, 0.3, 0.04), "#5a3d27", c + Vector3(o if xe else sg * W / 2, 0.15 + (0.0 if o else 0.06), sg * W / 2 if xe else o))
				pc_ekle(kutu_m(L if xe else 0.035, 0.035, 0.035 if xe else L), "#8a6241", c + Vector3(0.0 if xe else sg * W / 2, 0.29, sg * W / 2 if xe else 0.0))
				for o in [-0.45, 0.45]:
					pc_ekle(sil_m(0.035, 0.04, 0.4, 6), "#5a3d27", c + Vector3(o if xe else sg * W / 2, -0.15, sg * W / 2 if xe else o))
	yol_kok = pc_bitir(); add_child(yol_kok)

# --- köylüler: web insanYap gibi parçalı (gövde/kol/bacak), yollarda yürür
var koyluler := []
var donem_kip := ""
var _yol_komsu := {}
func insan_yap(ad: String) -> Dictionary:
	var gr := Node3D.new(); var ust := Node3D.new(); ust.position.y = 0.112; gr.add_child(ust)
	var gv := sahne_yukle("insan_%s_govde" % ad); gv.position.y = -0.112; ust.add_child(gv)
	var uzuv := func(parca_ad, x, y, ana):
		var g := Node3D.new(); g.position = Vector3(x, y, 0); g.add_child(sahne_yukle("insan_%s_%s" % [ad, parca_ad])); ana.add_child(g); return g
	var bL = uzuv.call("bacak", -0.022, 0.112, gr); var bR = uzuv.call("bacak", 0.022, 0.112, gr)
	var kL = uzuv.call("kol", -0.056, 0.126, ust); var kR = uzuv.call("kol", 0.056, 0.126, ust)
	kL.rotation.z = -0.1; kR.rotation.z = 0.1
	# gölgeyi yalnız gövde düşürür: kol/bacak gölgesi küçücük ama her köylüde 4 çizim çağrısı daha ekliyordu (iki gölge bölmesiyle 8)
	for m in gr.find_children("*", "MeshInstance3D", true, false): m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for m in gv.find_children("*", "MeshInstance3D", true, false): m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	if gv is MeshInstance3D: (gv as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	return {"gr": gr, "bL": bL, "bR": bR, "kL": kL, "kR": kR, "ust": ust}

func koylu_koy(serit: Dictionary, n: int):
	var yollar := []
	for i in serit:
		if serit[i]["tip"] in ["yol", "kopru", "asfalt"]: yollar.append(i)
	if yollar.is_empty(): return
	for i in yollar:
		var x: int = i % WN; var z: int = i / WN; var l := []
		for d in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
			var j: int = (z + d[1]) * WN + x + d[0]
			if serit.has(j) and serit[j]["tip"] in ["yol", "kopru", "asfalt"]: l.append(j)
		_yol_komsu[i] = l
	# kameraya yakın yollardan başla
	yollar.sort_custom(func(a, b): return Vector2(a % WN - YARI, a / WN - YARI).distance_squared_to(Vector2(hedef.x, hedef.z)) < Vector2(b % WN - YARI, b / WN - YARI).distance_squared_to(Vector2(hedef.x, hedef.z)))
	_yollar = yollar
	for k in n: koylu_ekle()
var _yollar := []
func koylu_ekle():
	if _yollar.is_empty(): return
	var k := koyluler.size()
	var kadin := k % 2 == 1
	var ad := ("k" if kadin else "e") + str((k >> 1) % 4)
	if donem_kip != "" and randf() < (0.85 if donem_kip == "s" else 0.55): ad += donem_kip
	var ins := insan_yap(ad)
	var i: int = _yollar[min(_yollar.size() - 1, k * 3)]
	var p := Vector3(i % WN + 0.5 - YARI + randf_range(-0.2, 0.2), 0, i / WN + 0.5 - YARI + randf_range(-0.2, 0.2))
	add_child(ins.gr); ins.gr.position = p
	ins["karo"] = i; ins["hedef"] = p; ins["faz"] = randf() * TAU; ins["bekle"] = randf() * 2; ins["hiz"] = randf_range(0.22, 0.3)
	koyluler.append(ins)
# web koyluGuncelle: köylü sayısı iş gücü kadar (en çok 40); iş yeri slotları sırayla dağıtılır (k.is)
func koylu_ayarla():
	var istenen: int = min(40, int(sonuc.get("yer", 0)))
	while koyluler.size() < istenen and not _yollar.is_empty(): koylu_ekle()
	while koyluler.size() > istenen:
		var k: Dictionary = koyluler.pop_back(); oduncu_birak(k); k.gr.queue_free()
		for nn in [k.get("binekN"), k.get("arabaN"), k.get("direk"), (k["at"].gr if k.has("at") else null)]:
			if is_instance_valid(nn): nn.queue_free()
	var slotlar := []; var mesai := mesaide()
	var gerek := koyluler.size()  # en çok köylü sayısı kadar yer kullanılır; fazlasını toplamaya gerek yok (sıra aynı)
	for b in kayit_v.get("b", []):
		if slotlar.size() >= gerek: break
		var c := calisan(b)
		if c > 0 and (mesai or not b["tip"] in DUKKAN):
			for q in c: slotlar.append(b)
	# web isciSira: emekliler (yaşlılar) çalışmaz; boş vakitlerinde gezer, çöp toplar
	var emekli: int = min(koyluler.size(), emekli_say(int(sonuc.get("yer", 0))))
	var j := 0
	for i in koyluler.size():
		var k: Dictionary = koyluler[i]
		var yasli: bool = i >= koyluler.size() - emekli
		k["yasli"] = yasli
		var yeni = null
		if not yasli and not izinli(i):
			yeni = slotlar[j] if j < slotlar.size() else null
			j += 1
		var eski = k.get("isB")
		if (int(yeni["id"]) if yeni != null else 0) != (int(eski["id"]) if eski != null else 0):
			oduncu_birak(k); k["bekle"] = 0.0; k.erase("isD"); olta(k, false)
			if yeni == null: k.erase("isB")
			else: k["isB"] = yeni
func kapi_poz(b: Dictionary) -> Vector3:
	var s: float = BOY.get(b["tip"], 1); var a: float = int(b.get("rot", 0)) * PI / 2; var d := s / 2 + 0.15; var m := bina_merkez(b)
	return Vector3(m.x + sin(a) * d, 0, m.z + cos(a) * d)
# web: köylü uzak yola bineğiyle gider — bisiklet/motosiklet (esnaf), traktör (çiftçi)
var _binek_s := {}
var _bt_k = null
var _bt_ad := "bisiklet"
var _bt_on := false
func binek_node(k: Dictionary, ad: String) -> Node3D:
	if k.get("binekAd") == ad and is_instance_valid(k.get("binekN")): return k["binekN"]
	if is_instance_valid(k.get("binekN")): k["binekN"].queue_free()
	var n := Node3D.new(); add_child(n); var s := sahne_yukle(ad)
	if s: s.scale = Vector3.ONE * (0.62 if ad == "traktor" else 0.33); s.rotation.y = PI; n.add_child(s)
	n.visible = false; k["binekN"] = n; k["binekAd"] = ad; return n
func binek_in(k: Dictionary):
	if is_instance_valid(k.get("binekN")) and k["binekN"].visible:
		k["binekN"].visible = false; k.bL.rotation = Vector3.ZERO; k.bR.rotation = Vector3.ZERO; k.gr.position.y = 0; k.ust.rotation.x = 0
# web atYap: kutulardan at (gövde, boyun, baş, yele, kulak, eyer; 4 bacak ve kuyruk sallanır)
var _at_mat := {}
func _at_m(h: String) -> StandardMaterial3D:
	if not _at_mat.has(h): var m := StandardMaterial3D.new(); m.albedo_color = Color.html(h); m.roughness = 0.9; _at_mat[h] = m
	return _at_mat[h]
func _at_kutu(ata: Node3D, s: Vector3, renk: String, p: Vector3, rx := 0.0) -> MeshInstance3D:
	var mi := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = s; mi.mesh = bm; mi.material_override = _at_m(renk); mi.position = p; mi.rotation.x = rx; ata.add_child(mi); return mi
func at_yap() -> Dictionary:
	var renk := "#7a4a2a"; var yele := "#2a1a10"
	var gr := Node3D.new(); add_child(gr)
	_at_kutu(gr, Vector3(0.09, 0.09, 0.26), renk, Vector3(0, 0.17, 0))
	_at_kutu(gr, Vector3(0.05, 0.14, 0.06), renk, Vector3(0, 0.245, 0.13), 0.55)
	_at_kutu(gr, Vector3(0.045, 0.05, 0.11), renk, Vector3(0, 0.3, 0.19), 0.35)
	_at_kutu(gr, Vector3(0.012, 0.1, 0.03), yele, Vector3(0, 0.27, 0.1), 0.55)
	for x in [-0.015, 0.015]: _at_kutu(gr, Vector3(0.012, 0.025, 0.012), renk, Vector3(x, 0.335, 0.16))
	_at_kutu(gr, Vector3(0.1, 0.02, 0.1), "#5a2a1a", Vector3(0, 0.225, -0.01))
	var ayak := []
	for xz in [[-0.03, 0.1], [0.03, 0.1], [-0.03, -0.1], [0.03, -0.1]]:
		var ay := Node3D.new(); ay.position = Vector3(xz[0], 0.135, xz[1]); gr.add_child(ay)
		_at_kutu(ay, Vector3(0.022, 0.13, 0.022), renk, Vector3(0, -0.065, 0)); _at_kutu(ay, Vector3(0.024, 0.02, 0.026), "#1a1410", Vector3(0, -0.13, 0)); ayak.append(ay)
	var ku := Node3D.new(); ku.position = Vector3(0, 0.2, -0.13); ku.rotation.x = 0.4; gr.add_child(ku); _at_kutu(ku, Vector3(0.015, 0.1, 0.015), yele, Vector3(0, -0.05, 0))
	gr.scale = Vector3.ONE * 1.25; gr.visible = false
	return {"gr": gr, "ayak": ayak, "kuyruk": ku, "faz": randf() * 6}
func at_adim(at: Dictionary, dt: float, kosu: bool):
	at.faz += dt * (14.0 if kosu else 3.0)
	var of := [0.0, PI, PI * 0.5, PI * 1.5]
	for j in 4:
		var ay: Node3D = at.ayak[j]; ay.rotation.x = sin(at.faz + of[j]) * 0.6 if kosu else ay.rotation.x * 0.85
	at.kuyruk.rotation.y = sin(Time.get_ticks_msec() * 0.003 + at.faz) * 0.3
func at_in(k: Dictionary):
	if k.has("at") and k.at.gr.visible and not k.has("atPark"):
		k.at.gr.visible = false; k.bL.rotation = Vector3.ZERO; k.bR.rotation = Vector3.ZERO; k.gr.position.y = 0; k.ust.rotation.x = 0
		if is_instance_valid(k.get("arabaN")): k["arabaN"].visible = false
# web baglamaGeo: iki kazık ve üstte kiriş; atlı köylü inince atını yolun kenarına buraya bağlar
func direk_yap() -> Node3D:
	var n := Node3D.new(); add_child(n)
	for x in [-0.13, 0.13]: _at_kutu(n, Vector3(0.025, 0.2, 0.025), "#6b4a2e", Vector3(x, 0.1, 0))
	_at_kutu(n, Vector3(0.32, 0.022, 0.022), "#8a6440", Vector3(0, 0.18, 0)); _at_kutu(n, Vector3(0.008, 0.07, 0.008), "#c9b48a", Vector3(0.05, 0.14, 0))
	return n
var _dolu := {}
var _dolu_n := -1
func bina_icinde(p: Vector3) -> bool:
	var bl: Array = kayit_v.get("b", [])
	if bl.size() != _dolu_n:
		_dolu.clear(); _dolu_n = bl.size()
		for b in bl:
			if b["tip"] in ["yol", "asfalt", "tarla", "kopru", "cit", "lamba"]: continue
			var s := bina_boy(b["tip"])
			for dx in s:
				for dz in s: _dolu[Vector2i(int(b["x"]) + dx, int(b["z"]) + dz)] = true
	return _dolu.has(Vector2i(int(floor(p.x + YARI)), int(floor(p.z + YARI))))
func at_bagla(k: Dictionary):
	var at: Dictionary = k.at; var ry: float = at.gr.rotation.y
	# bina içine bağlamasın: geldiği yöne doğru boş bir kare arar
	var yan := Vector3(cos(ry), 0, -sin(ry)); var fw0 := Vector3(sin(ry), 0, cos(ry)); var o: Vector3 = at.gr.position
	var bul := false
	for r in [0.0, 0.3, 0.6, 0.9, 1.2, 1.6, 2.0]:
		for j in (1 if r == 0.0 else 8):
			var c: Vector3 = o + Vector3(cos(j * PI / 4 + PI), 0, sin(j * PI / 4 + PI)) * r
			if not bina_icinde(c) and not bina_icinde(c + yan * 0.22) and not bina_icinde(c + fw0 * 0.3) and not bina_icinde(c - fw0 * 0.4):
				at.gr.position = c; bul = true; break
		if bul: break
	var p: Vector3 = at.gr.position + Vector3(cos(ry), 0, -sin(ry)) * 0.22; p.y = 0
	at.gr.position = p; k["atPark"] = p
	if not is_instance_valid(k.get("direk")): k["direk"] = direk_yap()
	var fw := Vector3(sin(ry), 0, cos(ry)); var d: Node3D = k.direk
	d.position = p + fw * 0.2; d.rotation.y = ry + PI / 2; d.visible = true
	if is_instance_valid(k.get("arabaN")) and k["arabaN"].visible: k["arabaN"].position = p - fw * 0.29
	k.bL.rotation = Vector3.ZERO; k.bR.rotation = Vector3.ZERO; k.gr.position.y = 0; k.ust.rotation.x = 0
	k.gr.position = at.gr.position - Vector3(cos(ry), 0, -sin(ry)) * 0.22
	if _bt_on and _bt_k == k:
		var ic := ""
		for b in kayit_v["b"]:
			if b["tip"] in ["yol", "asfalt", "tarla", "kopru", "cit", "lamba"]: continue
			var s := bina_boy(b["tip"])
			if p.x > b["x"] - YARI and p.x < b["x"] - YARI + s and p.z > b["z"] - YARI and p.z < b["z"] - YARI + s: ic = b["tip"]
		print("PARK ", p, " icinde=", ic); hedef = p; kamera_guncelle()
func at_coz(k: Dictionary):
	k.erase("atPark")
	if is_instance_valid(k.get("direk")): k["direk"].visible = false
var _atcilik_var := false
func koylu_atla(k: Dictionary, x: Dictionary, f: Vector3, dt: float) -> bool:
	# web atlı köylü: atçılık varken uzak yola atla gider; ailenin at arabası varsa arabanın oturağında dizgin tutar
	if not x.get("at") or not _atcilik_var:
		if k.has("atPark"):
			at_coz(k); k.at.gr.visible = false
			if is_instance_valid(k.get("arabaN")): k["arabaN"].visible = false
		return false
	var gidiyor: bool = k.has("at") and k.at.gr.visible and not k.has("atPark")
	# hedefe varmadan (bina içine girmeden) iner, atını bağlayıp kalan yolu yürür
	if gidiyor and f.length() < 1.3:
		at_bagla(k); return false
	if not (f.length() > 2.5 or (gidiyor and f.length() > 0.03)): return false
	if not k.has("at"): k["at"] = at_yap()
	var at: Dictionary = k.at; var gr: Node3D = k.gr
	if k.has("atPark"):
		# bağlı atına yürüyerek gider, sonra çözüp biner; at uzakta kaldıysa (köylü başka yerden çıktıysa) yanına gelir
		var dd: Vector3 = k.atPark - gr.position; dd.y = 0
		if dd.length() > 0.12 and dd.length() < 4:
			gr.position += dd.normalized() * min(dd.length(), float(k.hiz) * 1.6 * dt); gr.rotation.y = atan2(dd.x, dd.z)
			k.faz += dt * 9.0; var sl := sin(k.faz) * 0.5; k.bL.rotation.x = sl; k.bR.rotation.x = -sl
			return true
		var yakin := dd.length() < 4
		at_coz(k)
		if not yakin: at.gr.visible = false
		else: gr.position = Vector3(at.gr.position.x, 0, at.gr.position.z)
	if not at.gr.visible: at.gr.position = Vector3(gr.position.x, 0, gr.position.z); at.gr.rotation.y = atan2(f.x, f.z)
	at.gr.visible = gr.visible
	var p: Vector3 = at.gr.position + f.normalized() * min(f.length(), float(k.hiz) * 2.3 * 1.6 * dt)
	at.gr.rotation.y = lerp_angle(at.gr.rotation.y, atan2(f.x, f.z), dt * 8); at.gr.position = p; at_adim(at, dt, true)
	var ry: float = at.gr.rotation.y; gr.rotation.y = ry; var fw := Vector3(sin(ry), 0, cos(ry))
	if x.get("araba"):
		if not is_instance_valid(k.get("arabaN")):
			var n := Node3D.new(); add_child(n); var s := sahne_yukle("araba")
			if s: s.scale = Vector3.ONE * 0.95; s.rotation.y = PI; n.add_child(s)
			k["arabaN"] = n
		var an: Node3D = k.arabaN; an.visible = gr.visible; an.position = p - fw * 0.29; an.rotation.y = ry
		gr.position = an.position + Vector3(0, 0.22 + abs(sin(at.faz * 0.5)) * 0.006, 0)
		k.bL.rotation = Vector3(-1.45, 0, 0.1); k.bR.rotation = Vector3(-1.45, 0, -0.1); k.kL.rotation.x = -1.0; k.kR.rotation.x = -1.0
	else:
		if is_instance_valid(k.get("arabaN")): k["arabaN"].visible = false
		gr.position = p + Vector3(0, 0.2 + abs(sin(at.faz)) * 0.012, 0)
		k.bL.rotation = Vector3(-1.2, 0, 0.35); k.bR.rotation = Vector3(-1.2, 0, -0.35); k.kL.rotation.x = -0.7; k.kR.rotation.x = -0.7
	k.ust.rotation.x = 0.05
	if _bt_on and _bt_ad == ("araba" if x.get("araba") else "at") and (_bt_k == null or _bt_k == k):
		if _bt_k == null: print("BINEK ", _bt_ad)
		_bt_k = k; hedef = p; kamera_guncelle()
	return true
func koylu_yuru(k: Dictionary, h: Vector3, dt: float) -> bool:
	var gr: Node3D = k.gr; var f: Vector3 = h - gr.position; f.y = 0
	if f.length() < 0.04:
		binek_in(k)
		if k.has("at") and k.at.gr.visible and not k.has("atPark"): at_bagla(k)
		return true
	var kp_ = kayit_v.get("kp"); var ki := koyluler.find(k)
	if kp_ is Array and ki >= 0 and ki < kp_.size() and kp_[ki] is Dictionary and not k.get("yasli", false):
		var x: Dictionary = kp_[ki]; var ad := ""
		if koylu_atla(k, x, f, dt): return false
		at_in(k)
		if x.get("traktor") and f.length() > 2.5: ad = "traktor"
		elif x.get("binek") != null and f.length() > 2.0: ad = "motosiklet" if x["binek"] == "motor" else "bisiklet"
		elif is_instance_valid(k.get("binekN")) and k["binekN"].visible and f.length() > 0.3: ad = k["binekAd"]
		if ad != "":
			var n := binek_node(k, ad); n.visible = gr.visible
			if _bt_on and (_bt_k == null or _bt_k == k) and ad == _bt_ad:
				if _bt_k == null: print("BINEK ", ad)
				_bt_k = k; hedef = gr.position; kamera_guncelle()
			var hiz: float = float(k.hiz) * (2.8 if ad == "traktor" else (3.2 if ad == "motosiklet" else 2.0)) * 1.6
			var p: Vector3 = Vector3(gr.position.x, 0, gr.position.z) + f.normalized() * min(f.length(), hiz * dt)
			n.rotation.y = lerp_angle(n.rotation.y, atan2(f.x, f.z), dt * 7); var ry := n.rotation.y
			n.position = p; gr.rotation.y = ry
			if ad == "traktor":
				gr.position = p - Vector3(sin(ry), 0, cos(ry)) * 0.16 + Vector3(0, 0.17, 0)
				k.bL.rotation = Vector3(-1.45, 0, 0.12); k.bR.rotation = Vector3(-1.45, 0, -0.12); k.kL.rotation.x = -1.1; k.kR.rotation.x = -1.1
			else:
				gr.position = p - Vector3(sin(ry), 0, cos(ry)) * 0.02 + Vector3(0, -0.035 if ad == "motosiklet" else -0.03, 0)
				if ad == "motosiklet": k.bL.rotation = Vector3(-1.0, 0, 0.25); k.bR.rotation = Vector3(-1.0, 0, -0.25)
				else:
					k.faz += dt * 9.0; var sp := sin(k.faz); k.bL.rotation = Vector3(-0.9 + sp * 0.45, 0, 0.05); k.bR.rotation = Vector3(-0.9 - sp * 0.45, 0, -0.05)
				k.kL.rotation.x = -1.0; k.kR.rotation.x = -1.0; k.ust.rotation.x = 0.15 if ad == "motosiklet" else 0.25
			return false
	binek_in(k); at_in(k)
	gr.position += f.normalized() * min(f.length(), float(k.hiz) * 1.6 * dt); gr.rotation.y = lerp_angle(gr.rotation.y, atan2(f.x, f.z), dt * 8)
	k.faz += dt * 9.0; var sl := sin(k.faz) * 0.5
	k.bL.rotation.x = sl; k.bR.rotation.x = -sl; k.kL.rotation.x = -sl * 0.8; k.kR.rotation.x = sl * 0.8; k.ust.rotation.x = 0
	return false
# web: işçi işyerinin yanına gider, 5-11 sn çalışır, evine uğrar, döner (balıkçı kıyıda olta tutar)
func is_adim(k: Dictionary, dt: float):
	var b: Dictionary = k.isB
	if k.get("isD", "") == "":
		var m := bina_merkez(b); var s: float = BOY.get(b["tip"], 1); var a := randf() * TAU; var r := s / 2 + 0.12
		var h := Vector3(m.x + cos(a) * r * (0.8 if s > 1 else 1.0), 0, m.z + sin(a) * r * (0.8 if s > 1 else 1.0))
		var bal: bool = b["tip"] in ["balikci", "iskele"]
		if bal:
			var yn: Array = [[0, 1], [1, 0], [0, -1], [-1, 0]][int(b.get("rot", 0)) % 4]; var uz := 1.25 if b["tip"] == "iskele" else 0.55
			h = Vector3(m.x + yn[0] * uz + randf_range(-0.07, 0.07), 0, m.z + yn[1] * uz + randf_range(-0.07, 0.07)); k["bakis"] = atan2(yn[0], yn[1])
		else: k.erase("bakis")
		k["isH"] = h; k["isD"] = "is"; k["bekle"] = randf_range(14, 24) if bal else randf_range(5, 11)
	if not koylu_yuru(k, k.isH, dt): return
	k.bekle -= dt
	if k.isD == "is":
		k.bL.rotation.x = 0.0; k.bR.rotation.x = 0.0
		if k.has("bakis"):
			k.gr.rotation.y = k.bakis; k.kR.rotation.x = -0.9 + sin(simdi_ms() / 1000.0 * 1.3 + k.faz) * 0.08; k.kL.rotation.x = -0.6; olta(k, true)
		else:
			k["is2"] = float(k.get("is2", 0)) + dt * 6; k.kR.rotation.x = -0.6 - max(0.0, sin(float(k.is2))) * 0.9; k.kL.rotation.x = k.kR.rotation.x * 0.7
		if k.bekle <= 0:
			var evler: Array = kayit_v["b"].filter(func(q): return ev_mi(q["tip"]) and q.get("insa") == null)
			k["isH"] = kapi_poz(evler[koyluler.find(k) % evler.size()]) if not evler.is_empty() else k.gr.position
			k["isD"] = "eve"; k["bekle"] = randf_range(2, 5); olta(k, false)
			if randf() < (0.9 if "--hayattest" in OS.get_cmdline_user_args() else 0.2) and hayat_sec(k): k["isD"] = ""
	elif k.bekle <= 0: k["isD"] = ""
	else:
		for u in [k.bL, k.bR, k.kL, k.kR]: u.rotation.x = lerp(u.rotation.x, 0.0, dt * 6)
# web'deki gibi tarlada çapa yapan köylüler: eğilir, çapayı kaldırıp vurur, ara ara yer değiştirir
var tarlacilar := []
# web tarlaIsciAdim: saniyede bir — gündüz (07:00–18:30), etkinlik yokken ve kamera 34'ten yakınken, kamera hedefine 18 kare içindeki ekilmemiş/büyüyen tarlalarda çalışanlar;
# en çok 10 tarla, yeni tarla 14 kare içinden en yakın önce; makineli (kademe>0) tarlada makine sürmüyorsa 2'den az kişi varsa kimse çıkmaz. Uzaklaşan/olgunlaşan tarladakiler kalkar.
var _ti_grup := {}   # tarla id -> {"kisi": [insan], "mak": makine ya da null, "L": kademe}
var _ti_sayac := 0
var _ti_mat := []
func tarlaci_yenile():
	if kayit_v.is_empty(): return
	var h := oyun_saati()
	var acik: bool = h >= 7.0 and h < 18.5 and _etk.is_empty() and mesafe < 34.0
	var yakin := {}
	if acik:
		var hm := Vector3(hedef.x, 0, hedef.z)
		for b in kayit_v["b"]:
			if b["tip"] != "tarla" or b.get("insa") != null: continue
			if b.get("ekin") is Dictionary and ekin_asama(b) >= 2: continue
			var d := bina_merkez(b).distance_squared_to(hm)
			if d < 324.0: yakin[int(b["id"])] = [b, d]
	var td: Dictionary = tarim_durum() if not yakin.is_empty() else {}
	var kad: Dictionary = td.get("kademe", {}); var koop: bool = td.get("koop", false)
	var iste := {}
	for id in yakin:
		var b: Dictionary = yakin[id][0]; var L := int(kad.get(id, 0)); var n: int = min(3, TARIM_KISI[L] + (1 if koop and L > 0 else 0))
		var sur: bool = not b.get("ekin") is Dictionary or ekin_asama(b) == 0
		if L > 0 and not sur and n < 2: continue
		iste[id] = [b, float(yakin[id][1]), L, n]
	for id in _ti_grup.keys():
		var g: Dictionary = _ti_grup[id]
		if not iste.has(id) or int(iste[id][2]) != int(g.L): _ti_sil(id)
	var yeni := []
	for id in iste:
		if not _ti_grup.has(id) and float(iste[id][1]) < 196.0: yeni.append(iste[id])
	yeni.sort_custom(func(a, c): return float(a[1]) < float(c[1]))
	for v in yeni:
		if _ti_grup.size() >= 10: break
		_ti_kur(v[0], int(v[2]), int(v[3]))
	cubuk_guncelle()
func _ti_sil(id: int):
	var g: Dictionary = _ti_grup[id]
	for ins in g.kisi:
		if is_instance_valid(ins.gr): ins.gr.queue_free()
		tarlacilar.erase(ins)
	if g.mak != null:
		if is_instance_valid(g.mak.kap): g.mak.kap.queue_free()
		makineler.erase(g.mak)
	_ti_grup.erase(id)
func _ti_kur(b: Dictionary, L: int, kisi: int):
	if _ti_mat.is_empty():
		var sap := StandardMaterial3D.new(); sap.albedo_color = Color.html("#7a5532"); var dmr := StandardMaterial3D.new(); dmr.albedo_color = Color.html("#8f9aa3"); dmr.metallic = 0.3; _ti_mat = [sap, dmr]
	var mrk := Vector3(int(b["x"]) + 0.5 - YARI, TOPRAK_Y, int(b["z"]) + 0.5 - YARI)
	var g := {"kisi": [], "mak": null, "L": L}
	if L > 0: makine_kur(b, L, mrk); g.mak = makineler[-1]
	for j in kisi:
		if L > 0 and j == 0: continue  # birinci kişi makineyi sürer
		var k := _ti_sayac; _ti_sayac += 1
		var kadin: bool = k % 2 == 1
		var ad: String = ("k" if kadin else "e") + str((k * 3 + 1) % 4)
		if donem_kip != "" and randf() < 0.3: ad += donem_kip
		var ins := insan_yap(ad)
		ins.kR.add_child(capa_yap(_ti_mat[0], _ti_mat[1]))
		add_child(ins.gr); ins["m"] = mrk
		ins.gr.position = mrk + Vector3(randf_range(-0.3, 0.3), 0, randf_range(-0.3, 0.3)); ins.gr.rotation.y = randf() * TAU
		ins["faz"] = randf() * TAU; ins["hiz"] = randf_range(2.6, 3.4); ins["sure"] = randf_range(4, 9); ins["hedef"] = ins.gr.position
		ins["b"] = b
		tarlacilar.append(ins); g.kisi.append(ins)
	_ti_grup[int(b["id"])] = g
func capa_yap(sap: Material, dmr: Material) -> Node3D:
	var capa := Node3D.new(); capa.position = Vector3(0, -0.11, 0.02); capa.rotation.x = 1.2
	var c1 := MeshInstance3D.new(); var m1 := BoxMesh.new(); m1.size = Vector3(0.012, 0.012, 0.16); c1.mesh = m1; c1.material_override = sap; c1.position.z = 0.05; capa.add_child(c1)
	var c2 := MeshInstance3D.new(); var m2 := BoxMesh.new(); m2.size = Vector3(0.05, 0.035, 0.008); c2.mesh = m2; c2.material_override = dmr; c2.position = Vector3(0, -0.015, 0.13); capa.add_child(c2)
	return capa
# --- web tarlaIsci makineli sürüm: karasaban/pulluk (köylü yürür, saban önünde) ya da traktör (arkasında pulluk) tarlayı üç sıra gidiş-dönüşle sürer, arkada sürülmüş toprak izi kalır
var makineler := []
var _iz_mat: StandardMaterial3D
const SURUM_SIRA := [-0.24, 0.0, 0.24]
const SURUM_Z := 0.26
const SURUM_R := 0.12
func surum_boy() -> float: return SURUM_SIRA.size() * 2 * SURUM_Z + (SURUM_SIRA.size() - 1) * PI * SURUM_R
func surum_nokta(s: float, ters: bool) -> Dictionary:
	if ters: s = surum_boy() - s
	var L := 2 * SURUM_Z; var D := PI * SURUM_R; var n := SURUM_SIRA.size()
	for i in n:
		var yon := -1.0 if i % 2 else 1.0
		if s <= L: return {"u": -yon * SURUM_Z + yon * s, "v": SURUM_SIRA[i], "sira": i, "ic": s / L, "donus": false}
		s -= L
		if i < n - 1:
			if s <= D:
				var aa := s / SURUM_R; var cv: float = (SURUM_SIRA[i] + SURUM_SIRA[i + 1]) / 2.0
				return {"u": yon * SURUM_Z + yon * sin(aa) * SURUM_R, "v": cv - cos(aa) * SURUM_R, "sira": i, "ic": 1.0, "donus": true}
			s -= D
	var son := n - 1; return {"u": (-1.0 if son % 2 else 1.0) * SURUM_Z, "v": SURUM_SIRA[son], "sira": son, "ic": 1.0, "donus": false}
func makine_kur(b: Dictionary, L: int, m: Vector3):
	if _iz_mat == null: _iz_mat = StandardMaterial3D.new(); _iz_mat.albedo_color = Color.html("#4a2c18"); _iz_mat.roughness = 1.0
	var o := {"b": b, "L": L, "m": m, "s": randf() * surum_boy() * 0.5, "ters": randf() < 0.5, "zEks": int(b.get("rot", 0)) % 2 == 0, "iz": [], "ry": null}
	var kap := Node3D.new(); add_child(kap); o["kap"] = kap
	for v in SURUM_SIRA:
		var z := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = Vector3(1, 0.012, 0.21); z.mesh = bm; z.material_override = _iz_mat; z.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if o.zEks: z.rotation.y = PI / 2; z.position = Vector3(m.x + v, TOPRAK_Y + 0.006, m.z)
		else: z.position = Vector3(m.x, TOPRAK_Y + 0.006, m.z + v)
		z.visible = false; kap.add_child(z); o.iz.append(z)
	var r := insan_yap("e" + str(randi() % 4)); o["r"] = r
	if L == 3:
		var tr := Node3D.new(); kap.add_child(tr); var s := sahne_yukle("traktor")
		if s: s.scale = Vector3.ONE * 0.62; s.rotation.y = PI; tr.add_child(s)
		tr.add_child(r.gr); r.gr.position = Vector3(0, 0.17, -0.16)
		r.bL.rotation = Vector3(-1.45, 0, 0.12); r.bR.rotation = Vector3(-1.45, 0, -0.12); r.kL.rotation.x = -1.1; r.kR.rotation.x = -1.1
		var pl := sahne_yukle("pulluk")
		if pl: pl.scale = Vector3.ONE * 0.5; pl.rotation.y = PI; pl.position = Vector3(0, 0, -0.5); tr.add_child(pl)
		o["tr"] = tr
	else:
		kap.add_child(r.gr)
		var sb := Node3D.new(); kap.add_child(sb); var s := sahne_yukle("pulluk" if L >= 2 else "karasaban")
		if s: s.scale = Vector3.ONE * 0.6; s.rotation.y = PI; sb.add_child(s)
		o["sb"] = sb
	makineler.append(o)
const TOPRAK_Y := 0.072
func makine_adim(dt: float):
	var t := Time.get_ticks_msec() * 0.001
	for o in makineler:
		var b: Dictionary = o.b; var kap: Node3D = o.kap
		var sur: bool = not b.get("ekin") is Dictionary or ekin_asama(b) == 0
		kap.visible = sur
		if not sur: continue
		var boy := surum_boy(); o.s += dt * (0.16 if o.L == 3 else 0.05)
		if o.s >= boy + 0.5:
			o.s = 0.0; o.ters = not o.ters
			for z in o.iz: z.visible = false
		var s: float = min(o.s, boy); var p := surum_nokta(s, o.ters); var q := surum_nokta(min(boy, s + 0.02), o.ters)
		var du: float = q.u - p.u; var dv: float = q.v - p.v
		var ry: float = atan2(dv, du) if o.zEks else atan2(du, dv)
		if o.ry == null: o.ry = ry
		if s < boy: o.ry = lerp_angle(float(o.ry), ry, min(1.0, dt * 6))
		var ryf: float = o.ry; var fx := sin(ryf); var fz := cos(ryf); var m: Vector3 = o.m
		var x: float = m.x + (p.v if o.zEks else p.u); var z: float = m.z + (p.u if o.zEks else p.v)
		var geri := 0.31 if o.L == 3 else -0.16
		for i in o.iz.size():
			var iz: MeshInstance3D = o.iz[i]; var yon := -1.0 if i % 2 else 1.0; var Z2 := 2 * SURUM_Z; var uz := 0.0; var mu := 0.0
			if s >= boy or (not o.ters and (i < p.sira or (i == p.sira and p.donus))) or (o.ters and i > p.sira): uz = Z2
			elif i == p.sira and not p.donus:
				uz = clamp(((1.0 - p.ic) if o.ters else p.ic) * Z2 - geri, 0.0, Z2)
				mu = (yon * SURUM_Z - yon * uz / 2) if o.ters else (-yon * SURUM_Z + yon * uz / 2)
			iz.visible = uz > 0.01; iz.scale.x = max(0.001, uz)
			if o.zEks: iz.position.z = m.z + mu
			else: iz.position.x = m.x + mu
		var r: Dictionary = o.r
		if o.has("tr"):
			var tr: Node3D = o.tr; tr.position = Vector3(x, TOPRAK_Y + abs(sin(t * 25)) * 0.003, z); tr.rotation.y = ryf
		else:
			r.gr.position = Vector3(x, TOPRAK_Y, z); r.gr.rotation.y = ryf; r.ust.rotation.x = 0.3; r.kL.rotation.x = -0.9; r.kR.rotation.x = -0.9
			var aa := sin(t * 5 + float(r.get("faz", 0))) * 0.5 if s < boy else 0.0
			r.bL.rotation.x = aa; r.bR.rotation.x = -aa
			var sb: Node3D = o.sb; sb.position = Vector3(x + fx * 0.16, TOPRAK_Y, z + fz * 0.16); sb.rotation.y = ryf
# --- web traktorParkAdim: traktörü olan köylünün traktörü, kullanmadığı zaman evinin önünde park halinde durur
var park_tr := {}
func traktor_park_adim():
	var kp_ = kayit_v.get("kp"); var kul := {}
	if kp_ is Array and _benzinlik_var:
		# aynı saniyede çocuk ayarlamanın topladığı ev listesi (aynı süzgeç ve sıra); yoksa yeniden süz
		var evler: Array = _cocuk_b["evler"] if _cocuk_b.get("evler") is Array and _cocuk_evler_k == _halk_k() else kayit_v["b"].filter(func(q): return ev_mi(q["tip"]) and q.get("insa") == null)
		var ev_say := {}
		for i in min(kp_.size(), koyluler.size()):
			if not kp_[i] is Dictionary or not kp_[i].get("traktor") or evler.is_empty(): continue
			var ev: Dictionary = evler[i % evler.size()]
			if not park_tr.has(i):
				var n := Node3D.new(); add_child(n); var s := sahne_yukle("traktor")
				if s: s.scale = Vector3.ONE * 0.62; s.rotation.y = PI; n.add_child(s)
				park_tr[i] = n
			kul[i] = true
			var no: int = int(ev_say.get(int(ev["id"]), 0)); ev_say[int(ev["id"])] = no + 1
			var aa: float = int(ev.get("rot", 0)) * PI / 2; var m := bina_merkez(ev); var yan := -0.34 if no % 2 else 0.34
			var t: Node3D = park_tr[i]; t.position = Vector3(m.x + sin(aa) * 0.8 + cos(aa) * yan, 0, m.z + cos(aa) * 0.8 - sin(aa) * yan); t.rotation.y = aa + PI / 2
	for i in park_tr.keys():
		if not kul.has(i): park_tr[i].queue_free(); park_tr.erase(i)
func traktor_park_gor():
	if _bt_on and _bt_ad == "trpark":
		for i_ in park_tr:
			if park_tr[i_].visible:
				hedef = park_tr[i_].position; kamera_guncelle()
				break
	for i in park_tr:
		var k = koyluler[i] if i < koyluler.size() else null
		park_tr[i].visible = (_bt_ad == "trpark") or not (k != null and k.get("binekAd") == "traktor" and is_instance_valid(k.get("binekN")) and k["binekN"].visible)
# --- web atCiftligiAdim: atçılık padokunda binilmeyen atlar gezinir
var ahir_atlari := []
var _atcilik_b = null
func at_ciftligi_adim(dt: float):
	var ciftlik = _atcilik_b
	var n := 0
	if ciftlik != null:
		var binen := 0; var sahip := 0
		for k in koyluler: if k.has("at") and k.at.gr.visible: binen += 1
		for x in (kayit_v.get("kp", []) if kayit_v.get("kp") is Array else []): if x is Dictionary and x.get("at"): sahip += 1
		n = max(1, sahip - binen + 2)
	while ahir_atlari.size() < n:
		var at := at_yap(); at.gr.visible = true; at["ilk"] = true; at["bekle"] = 0.0; at["hedef"] = Vector3.ZERO; ahir_atlari.append(at)
	while ahir_atlari.size() > n: ahir_atlari.pop_back().gr.queue_free()
	if ciftlik == null: return
	var m := bina_merkez(ciftlik); m.y = 0
	for at in ahir_atlari:
		var gr: Node3D = at.gr
		if at.ilk: at.ilk = false; gr.position = m + Vector3(randf() - 0.5, 0, randf() - 0.5); at.hedef = gr.position
		var d: Vector3 = at.hedef - gr.position; d.y = 0
		if d.length() > 0.03:
			gr.position += d.normalized() * min(d.length(), dt * 0.25); gr.rotation.y = lerp_angle(gr.rotation.y, atan2(d.x, d.z), dt * 5); at_adim(at, dt, true)
		else:
			at_adim(at, dt, false); at.bekle -= dt
			if at.bekle <= 0: at.bekle = randf_range(2, 7); at.hedef = m + Vector3(randf_range(-0.7, 0.7), 0, randf_range(-0.7, 0.7))
# --- web imam/imamAdim: İmam Eray Hoca — beyaz cübbe, sarık; namazda camiye girer, piknikte/ateşte cemaatle oturur, cenazede başta durur, gece lojmana çekilir, gündüz köyü dolaşıp köylülerle sohbet eder
var imam := {}
func imam_yap() -> Dictionary:
	var gr := Node3D.new(); add_child(gr); var ust := Node3D.new(); ust.position.y = 0.112; gr.add_child(ust)
	var p := func(ata: Node3D, pm: PrimitiveMesh, h: String, pos: Vector3, sc := Vector3.ONE):
		var mi := MeshInstance3D.new(); mi.mesh = pm; mi.material_override = _smt(h); mi.position = pos; mi.scale = sc; ata.add_child(mi)
	var cb := CylinderMesh.new(); cb.top_radius = 0.045; cb.bottom_radius = 0.062; cb.height = 0.15; cb.radial_segments = 10; p.call(ust, cb, "#f1ede4", Vector3(0, 0.17 - 0.112, 0))
	var bs := SphereMesh.new(); bs.radius = 0.036; bs.height = 0.072; p.call(ust, bs, "#e0b48c", Vector3(0, 0.278 - 0.112, 0))
	var sk := SphereMesh.new(); sk.radius = 0.028; sk.height = 0.056; p.call(ust, sk, "#3a2a20", Vector3(0, 0.258 - 0.112, 0.016), Vector3(1, 0.9, 0.7))  # sakal
	var s1 := CylinderMesh.new(); s1.top_radius = 0.04; s1.bottom_radius = 0.042; s1.height = 0.03; s1.radial_segments = 12; p.call(ust, s1, "#f7f5ef", Vector3(0, 0.305 - 0.112, 0))
	var s2 := CylinderMesh.new(); s2.top_radius = 0.028; s2.bottom_radius = 0.032; s2.height = 0.025; s2.radial_segments = 12; p.call(ust, s2, "#3e7a4e", Vector3(0, 0.322 - 0.112, 0))
	var uz := []
	for d in [["bL", -0.022, 0.112, gr], ["bR", 0.022, 0.112, gr], ["kL", -0.056, 0.126, ust], ["kR", 0.056, 0.126, ust]]:
		var g := Node3D.new(); g.position = Vector3(d[1], d[2], 0); (d[3] as Node3D).add_child(g)
		if str(d[0]).begins_with("b"):
			var bc := CylinderMesh.new(); bc.top_radius = 0.022; bc.bottom_radius = 0.03; bc.height = 0.11; bc.radial_segments = 8; p.call(g, bc, "#f1ede4", Vector3(0, -0.055, 0))
			var ay := BoxMesh.new(); ay.size = Vector3(0.03, 0.018, 0.045); p.call(g, ay, "#3a2618", Vector3(0, -0.108, 0.008))
		else:
			var kc := CylinderMesh.new(); kc.top_radius = 0.016; kc.bottom_radius = 0.015; kc.height = 0.1; kc.radial_segments = 6; p.call(g, kc, "#f1ede4", Vector3(0, -0.05, 0))
			var el := SphereMesh.new(); el.radius = 0.013; el.height = 0.026; p.call(g, el, "#e0b48c", Vector3(0, -0.105, 0))
		uz.append(g)
	uz[2].rotation.z = -0.1; uz[3].rotation.z = 0.1
	gr.scale = Vector3.ONE * 0.98
	var et := Label3D.new(); et.text = "İmam Eray"; et.font_size = 40; et.outline_size = 10; et.modulate = Color(1, 0.97, 0.88); et.outline_modulate = Color(0.25, 0.15, 0.05)
	et.billboard = BaseMaterial3D.BILLBOARD_ENABLED; et.no_depth_test = true; et.fixed_size = true; et.position.y = 0.42; et.pixel_size = 0.0003; gr.add_child(et)
	return {"gr": gr, "ust": ust, "bL": uz[0], "bR": uz[1], "kL": uz[2], "kR": uz[3], "hiz": 0.3, "faz": 0.0, "et": et, "bekle": 0.0, "hedef": Vector3.ZERO, "ilk": true, "sohbet": null}
func imam_adim(dt: float):
	if _cami_b == null:
		if not imam.is_empty(): imam.gr.visible = false
		return
	if imam.is_empty(): imam = imam_yap()
	var gr: Node3D = imam.gr; var m := bina_merkez(_cami_b); var ca: float = int(_cami_b.get("rot", 0)) * PI / 2
	var avlu := Vector3(m.x + cos(ca) * 0.1 + sin(ca) * 0.6, 0, m.z - sin(ca) * 0.1 + cos(ca) * 0.6)
	if imam.ilk: imam.ilk = false; gr.position = avlu; imam.hedef = avlu
	var git := func(v: Vector3, h := 0.3) -> bool:
		imam.hiz = h; return koylu_yuru(imam, v, dt)
	var tur: String = _etk.get("tur", ""); var gor := true
	var t := simdi_ms() / 1000.0
	gr.position.y = 0.0
	if tur == "namaz" or tur == "uyku":
		var kapi := kapi_poz(_cami_b) if tur == "namaz" or _lojman_b == null else kapi_poz(_lojman_b)
		if gr.visible and git.call(kapi, 0.4): gor = false
		elif not gr.visible: gor = false
	elif tur == "piknik" or tur == "ates":
		var mm: Vector3 = _etk["yer"]; var yer := Vector3(mm.x - (1.0 if tur == "ates" else 0.5), 0, mm.z)
		if tur == "piknik" and _hayir_b != null: var hm := hayir_minder(_hayir_b, 47); yer = hm[0]
		if git.call(yer, 0.4):
			gr.rotation.y = atan2(mm.x - yer.x, mm.z - yer.z); gr.position.y = -0.08; imam.bL.rotation.x = -1.4; imam.bR.rotation.x = -1.4
			imam.kR.rotation.x = -1.0 if sin(t * 1.7) > 0.5 else -0.3
	elif tur == "cenaze":
		var g := cenaze_gecen(); var as_ := cenaze_asama(g); var yer: Vector3; var bak = null
		if as_ == "namaz":
			var yon: float = int(_cami_b.get("rot", 0)) * PI / 2 if _cami_b != null else 0.0
			yer = (_etk["yer"] as Vector3) - Vector3(sin(yon), 0, cos(yon)) * 0.25; bak = yon + PI
		elif as_ == "yuru": yer = rota_nokta(cenaze_rota(), cenaze_yuru_s(g) + 0.4)[0]
		else: yer = cenaze_rota().kabir + Vector3(0, 0, -0.42); bak = 0.0
		if git.call(yer, 0.5):
			if bak != null: gr.rotation.y = bak
			imam.kL.rotation.x = -0.85 if as_ == "namaz" else -1.2; imam.kR.rotation.x = imam.kL.rotation.x
	else:
		# köyü dolaşır, köylülerle sohbet eder
		var s2 = imam.sohbet
		if s2 == null or not (s2["k"] as Dictionary).gr.visible:
			imam.sohbet = null; imam.bekle -= dt
			if imam.bekle <= 0:
				var aday: Array = koyluler.filter(func(k): return k.gr.visible and (k.gr.position - avlu).length() < 6)
				if not aday.is_empty() and randf() < 0.75: imam.sohbet = {"k": aday[randi() % aday.size()], "sure": randf_range(8, 16)}
				else: imam.bekle = randf_range(4, 8); imam.hedef = avlu + Vector3(randf_range(-2, 2), 0, randf_range(-2, 2))
			if imam.sohbet == null and git.call(imam.hedef, 0.25): imam.kL.rotation.x = 0; imam.kR.rotation.x = 0
		else:
			var kp: Vector3 = (s2["k"] as Dictionary).gr.position; var yon := gr.position - kp; yon.y = 0
			if yon.length_squared() < 0.0001: yon = Vector3(1, 0, 0)
			if git.call(kp + yon.normalized() * 0.28, 0.35):
				gr.rotation.y = atan2(kp.x - gr.position.x, kp.z - gr.position.z); imam.kR.rotation.x = -0.5 + sin(t * 3) * 0.35
				s2["sure"] = float(s2["sure"]) - dt
				if float(s2["sure"]) <= 0: imam.sohbet = null; imam.bekle = randf_range(3, 8)
	if gor and not gr.visible:
		gr.visible = true; gr.position = kapi_poz(_cami_b)
	elif not gor: gr.visible = false
	imam.et.visible = false
	imam_rozet(gr, gor and gr.visible)
	if tur != "piknik" and tur != "ates" and gr.position.y < 0: gr.position.y = 0; imam.bL.rotation.x = 0; imam.bR.rotation.x = 0
	if "--imamtest" in OS.get_cmdline_user_args(): hedef = gr.position; kamera_guncelle()
# --- web cocukAdim: nüfustaki çocuklar (en çok 12) — ders saatinde okulda, teneffüste okul önünde koşuşur; akşamüstü meydanda çınarın çevresinde koşar; diğer vakit parkta/evlerin önünde hoplayıp oynar; bayramda kapı kapı şeker toplar; gece evde
var cocuklar := []
var _cocuk_b := {}
func cocuk_kisiler() -> Array:
	var l: Array = kayit_v.get("nufus", []) if kayit_v.get("nufus") is Array else []
	var r := []
	for k in l:
		if not k is Dictionary: continue
		var y := yas(k)
		if y >= 3 and y < YETISKIN_YAS:
			r.append(k)
			if r.size() >= 12: break
	return r
func cocuk_ayarla():
	# 1 sn'de bir: çocuk listesi ve binalar
	var gece: bool = _etk.get("tur", "") in ["uyku", "ates"]
	_say_tazele(); var ck := cocuk_kisiler()
	# evler, parklar ve okul/lise/meydan tek geçişte (büyük köyde üç ayrı tarama ~5 ms tutuyordu); sıra aynı
	var evler := []; var parklar := []; var bul := {"okul": null, "lise": null, "meydan": null}
	for q in kayit_v["b"]:
		if q.get("insa") != null: continue
		var qt: String = q["tip"]
		if ev_mi(qt): evler.append(q)
		elif qt == "park": parklar.append(q)
		elif bul.has(qt) and bul[qt] == null: bul[qt] = q
	var istenen: int = 0 if gece or evler.is_empty() else ck.size()
	while cocuklar.size() > istenen: cocuklar.pop_back().gr.queue_free()
	for i in istenen:
		var kisi: Dictionary = ck[i]; var olcek: float = 0.5 + min(1.0, yas(kisi) / 17.0) * 0.38
		if i >= cocuklar.size() or not is_same(cocuklar[i].kisi, kisi):
			var ad: String = ("k" if kisi.get("cins") == "k" else "e") + str((i + 3) % 4)
			if donem_kip != "" and randf() < 0.5: ad += donem_kip
			var c := insan_yap(ad); add_child(c.gr)
			if kisi.get("cins") != "k":
				# web cocukYuz: erkek çocukların gövdesi çocuk yüzlü model
				var cg := sahne_yukle("insan_%sc_govde" % ad)
				if cg: cg.position.y = -0.112; var es := []; _uzuv_degis(c.ust, cg, es); es[0].queue_free()
			var ev: Dictionary = evler[i % evler.size()]; c.gr.position = kapi_poz(ev)
			c["kisi"] = kisi; c["hiz"] = 0.45; c["faz"] = randf() * TAU; c["bekle"] = 0.0; c["hedef"] = c.gr.position; c["cocuk"] = true
			if i < cocuklar.size(): cocuklar[i].gr.queue_free(); cocuklar[i] = c
			else: cocuklar.append(c)
		cocuklar[i].gr.scale = Vector3.ONE * olcek
	_cocuk_b = {"evler": evler, "park": parklar, "okul": bul["okul"], "lise": bul["lise"], "meydan": bul["meydan"]}
	_cocuk_evler_k = _halk_k()
func cocuk_adim(dt: float):
	if cocuklar.is_empty() or _cocuk_b.is_empty(): return
	var h := oyun_saati(); var tt := simdi_ms() / 1000.0
	var ilk = _cocuk_b["okul"]; var lise = _cocuk_b["lise"]
	var ders: bool = (ilk != null or lise != null) and h >= 8.5 and h < 14.0
	var teneffus: bool = ders and fmod(h * 60.0, 60.0) >= 50.0
	var evler: Array = _cocuk_b["evler"]; var parklar: Array = _cocuk_b["park"]; var mey = _cocuk_b["meydan"]
	for i in cocuklar.size():
		var k: Dictionary = cocuklar[i]; var gr: Node3D = k.gr; var y := yas(k.kisi)
		gr.position.y = 0.0
		if _etk.get("tur", "") == "bayram" and not evler.is_empty():
			gr.visible = true
			if koylu_yuru(k, k.hedef, dt):
				k.bekle -= dt; k.kR.rotation.x = -1.1
				if k.bekle <= 0: k["kapi"] = (int(k.get("kapi", i)) + 1) % evler.size(); k.hedef = kapi_poz(evler[k.kapi]); k.bekle = randf_range(2, 4)
			continue
		var okul = lise if (lise != null and y >= 14) else (ilk if ilk != null else lise)
		if ders and okul != null and y >= 6:
			var om := bina_merkez(okul); var aa: float = int(okul.get("rot", 0)) * PI / 2; var ca := cos(aa); var sa := sin(aa)
			if teneffus:
				if not gr.visible: gr.visible = true; gr.position = kapi_poz(okul); k.bekle = 0.0; k.hedef = gr.position
				if koylu_yuru(k, k.hedef, dt):
					k.bekle -= dt
					if k.bekle <= 0:
						var lx := randf_range(-0.75, 0.75); var lz := 0.15 + randf() * 0.65
						k.hedef = Vector3(om.x + ca * lx + sa * lz, 0, om.z - sa * lx + ca * lz); k.hiz = randf_range(0.35, 0.55); k.bekle = randf_range(0.3, 1.3)
					else: gr.position.y = abs(sin(tt * 9 + i)) * 0.03
			elif gr.visible:
				k.hiz = 0.45
				if koylu_yuru(k, kapi_poz(okul), dt): gr.visible = false
			continue
		if not gr.visible:
			gr.visible = true
			if okul != null: gr.position = kapi_poz(okul)
			k.hedef = gr.position
		if mey != null and h >= 16.5 and h < 20.5 and (parklar.is_empty() or i % 2 == 0):
			# çınarın çevresinde koşar
			var m := bina_merkez(mey); var r := 1.05
			if not k.get("kos", false):
				var a0 := i * 0.8; k.hiz = 0.4
				if koylu_yuru(k, m + Vector3(cos(a0), 0, sin(a0)) * r, dt): k["kos"] = true; k["kosA"] = a0
				continue
			k.kosA = float(k.kosA) + dt * 0.45 * (1.0 if i % 2 else -1.0)
			var p := m + Vector3(cos(k.kosA), 0, sin(k.kosA)) * r
			gr.rotation.y = atan2(p.x - gr.position.x, p.z - gr.position.z)
			var f := sin(tt * 11 + i); gr.position = Vector3(p.x, abs(f) * 0.01, p.z)
			k.bL.rotation.x = f * 0.7; k.bR.rotation.x = -f * 0.7; k.kL.rotation.x = -f * 0.6; k.kR.rotation.x = f * 0.6
			continue
		k["kos"] = false
		var park: Dictionary = parklar[i % parklar.size()] if not parklar.is_empty() else evler[i % evler.size()]
		var pm := bina_merkez(park)
		if koylu_yuru(k, k.hedef, dt):
			k.bekle -= dt; k.kR.rotation.x = 0; k.kL.rotation.x = 0
			if k.bekle <= 0:
				k.hiz = randf_range(0.3, 0.45)
				var sp := 2.6 if randf() < 0.7 else 6.0
				k.hedef = Vector3(pm.x + randf_range(-0.5, 0.5) * sp, 0, pm.z + randf_range(-0.5, 0.5) * sp)
				if bina_icinde(k.hedef) and not parklar.has(park): k.hedef = kapi_poz(park)
				k.bekle = randf_range(0.3, 1.8)
			else: gr.position.y = abs(sin(tt * 9 + i)) * 0.03  # hoplayıp zıplıyor
# --- web meydanSirasi/meydanAdim: akşamüstü (16:30–20:30) işi bitenlerin bir kısmı meydana gelir; çınarın çevresindeki taş halkada ve köşe banklarında oturur, bazıları ayakta sohbet eder
const MEYDAN_YER_N := 26
var _meydan_sira := {}
func meydan_yer(j: int) -> Dictionary:
	if j < 12: var aa := j / 12.0 * TAU; return {"x": cos(aa) * 0.38, "z": sin(aa) * 0.38, "otur": true, "bak": 1.0}
	if j < 20:
		var q := (j - 12) / 2; var s := -0.08 if (j - 12) % 2 == 0 else 0.08; var aa := PI / 4 + q * PI / 2
		return {"x": cos(aa) * 0.86 - sin(aa) * s, "z": sin(aa) * 0.86 + cos(aa) * s, "otur": true, "bak": -1.0}
	var aa := (j - 20) / 6.0 * TAU + 0.52; return {"x": cos(aa) * 0.62, "z": sin(aa) * 0.62, "otur": false, "bak": -1.0}
func meydan_sirasi():
	_meydan_sira = {}
	var mey = _cocuk_b.get("meydan"); var h := oyun_saati()
	if mey == null or h < 16.5 or h >= 20.5 or not _etk.is_empty(): return
	var g := gun_no(); var n := 0
	for i in koyluler.size():
		var k: Dictionary = koyluler[i]
		if k.get("insaB") != null or (k.get("isB") != null and h < 18.0) or _kahve_sira.has(i) or _hamam_sira.has(i): continue
		if (i * 7 + g) % 5 > 2: continue
		if n < MEYDAN_YER_N: _meydan_sira[i] = n; n += 1
func meydan_koylu(k: Dictionary, dt: float) -> bool:
	var ki := koyluler.find(k)
	if not _meydan_sira.has(ki):
		if k.get("meydanda", false):
			k.erase("meydanda"); k.gr.position.y = 0; k.bL.rotation.x = 0; k.bR.rotation.x = 0; k.kL.rotation.x = 0; k.kR.rotation.x = 0; k.bekle = 0.0
		return false
	if k.get("od") != null: oduncu_birak(k)
	var j: int = _meydan_sira[ki]; var y := meydan_yer(j); var m := bina_merkez(_cocuk_b["meydan"])
	var yer := Vector3(m.x + y.x, 0, m.z + y.z)
	var hz: float = k.hiz; k.hiz = min(hz, 0.3)
	var vardi := koylu_yuru(k, yer, dt); k.hiz = hz
	if not vardi: k.gr.position.y = 0; return true
	k["meydanda"] = true; k.gr.rotation.y = atan2(y.x * y.bak, y.z * y.bak)
	var f := simdi_ms() / 1000.0 * 0.8 + j * 1.7
	if y.otur: k.gr.position.y = -0.005; k.bL.rotation.x = -1.45; k.bR.rotation.x = -1.45; k.kR.rotation.x = -0.5 + max(0.0, sin(f)) * 0.5; k.kL.rotation.x = -0.5
	else: k.kR.rotation.x = -0.3 - max(0.0, sin(f * 2)) * 0.6; k.kL.rotation.x = -0.2
	return true
# --- web kahveSirasi/kahveAdim: kahvehanede erkekler (öğleden sonra yaşlılar, akşamüstü işi olmayanlar) masalara oturur; kimi çay yudumlar, kimi tavla/okey oynar
const KAHVE_MASA := [[-0.55, 0.2], [0.0, 0.2], [0.55, 0.2], [-0.3, 0.6], [0.3, 0.6]]
var _kahve_sira := {}
var _hamam_sira := {}
var _kahve_b = null
var _hamam_b = null
func hamam_gunu() -> bool: return gun_no() % 7 == 4 or "--hamamtest" in OS.get_cmdline_user_args()
func kahve_hamam_sirasi():
	_kahve_sira = {}; _hamam_sira = {}; _kahve_b = null; _hamam_b = null
	for q in kayit_v["b"]:
		if q.get("insa") != null: continue
		if q["tip"] == "kahvehane" and _kahve_b == null: _kahve_b = q
		elif q["tip"] == "hamam" and _hamam_b == null: _hamam_b = q
	if not _etk.is_empty(): return
	var h := oyun_saati()
	if _hamam_b != null and hamam_gunu() and h >= 16.0 and h < 18.0:
		for i in koyluler.size():
			var k: Dictionary = koyluler[i]
			if k.get("isB") == null and k.get("insaB") == null: _hamam_sira[i] = true
	if _kahve_b != null and h >= 10.0 and h < 19.8:
		var j := 0
		for i in koyluler.size():
			var k: Dictionary = koyluler[i]
			if i % 2 == 1 or k.get("insaB") != null or _hamam_sira.has(i) or j >= 10: continue
			var ip := izin_plan(i)
			if (h >= 14.0 and (k.get("yasli", false) or (h >= 17.0 and k.get("isB") == null)) and ip == "") or ip == "kahve": _kahve_sira[i] = j; j += 1
func kahve_hamam_koylu(k: Dictionary, dt: float) -> bool:
	var ki := koyluler.find(k)
	if _hamam_sira.has(ki):
		if k.get("od") != null: oduncu_birak(k)
		k["hamamda"] = true
		if k.gr.visible and koylu_yuru(k, kapi_poz(_hamam_b), dt): k.gr.visible = false; binek_in(k)
		return true
	if k.get("hamamda", false): k.erase("hamamda"); k.gr.visible = true; k.bekle = 0.0
	if not _kahve_sira.has(ki):
		if k.get("kahvede", false):
			k.erase("kahvede"); k.gr.position.y = 0; k.bL.rotation.x = 0; k.bR.rotation.x = 0; k.kL.rotation.x = 0; k.kR.rotation.x = 0; k.bekle = 0.0
		return false
	if k.get("od") != null: oduncu_birak(k)
	var j: int = _kahve_sira[ki]; var ms: Array = KAHVE_MASA[j >> 1]; var s := 1.0 if j % 2 else -1.0
	var aa: float = int(_kahve_b.get("rot", 0)) * PI / 2; var ca := cos(aa); var sa := sin(aa); var m := bina_merkez(_kahve_b)
	var lx: float = ms[0] + s * 0.14; var mz: float = ms[1]
	var yer := Vector3(m.x + ca * lx + sa * mz, 0, m.z - sa * lx + ca * mz); var masa := Vector3(m.x + ca * ms[0] + sa * mz, 0, m.z - sa * ms[0] + ca * mz)
	var hz: float = k.hiz; k.hiz = min(hz, 0.3)
	var vardi := koylu_yuru(k, yer, dt); k.hiz = hz
	if not vardi: k.gr.position.y = 0; return true
	k["kahvede"] = true; k.gr.rotation.y = atan2(masa.x - k.gr.position.x, masa.z - k.gr.position.z)
	k.gr.position.y = -0.005; k.bL.rotation.x = -1.45; k.bR.rotation.x = -1.45
	var f := simdi_ms() / 1000.0 * 0.7 + j * 1.3
	if j % 4 == 0: k.kR.rotation.x = -1.9 if sin(f) > 0.85 else -0.9; k.kL.rotation.x = -0.7  # çay yudumluyor
	else: k.kR.rotation.x = -0.9 + max(0.0, sin(f * 3)) * 0.35; k.kL.rotation.x = -0.8  # tavla/okey
	return true
# --- web evHayat/evHayatSec: evlerin bir kısmında kapı önünde dolaşan köpek, teraslı evlerde güvercinler; sahibi ara sıra köpeğini sever, terasa çıkıp güvercinlere yem atar. Kameraya yakın evlerde canlandırılır (en çok 16 ev)
const HAL_TEZ := [[-0.75, -0.6], [0.0, -0.6], [0.75, -0.6], [-0.75, 0.45], [0.75, 0.45]]
var ev_hayat := {}   # bina id -> {kopek, guv[]}
func kopek_yap() -> Dictionary:
	var g := Node3D.new(); add_child(g)
	var kut := func(ata: Node3D, s: Vector3, h: String, p: Vector3) -> void:
		var mi := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = s; mi.mesh = bm; mi.material_override = _smt(h); mi.position = p; ata.add_child(mi)
	kut.call(g, Vector3(0.06, 0.06, 0.14), "#8a5a32", Vector3(0, 0.075, 0)); kut.call(g, Vector3(0.055, 0.05, 0.06), "#8a5a32", Vector3(0, 0.115, 0.085))
	kut.call(g, Vector3(0.03, 0.025, 0.035), "#6a4226", Vector3(0, 0.105, 0.125)); kut.call(g, Vector3(0.012, 0.012, 0.01), "#1a1410", Vector3(0, 0.112, 0.143))
	for x in [-0.022, 0.022]: kut.call(g, Vector3(0.012, 0.03, 0.01), "#5a3820", Vector3(x, 0.145, 0.075))
	var ayak := []
	for xz in [[-0.022, 0.05], [0.022, 0.05], [-0.022, -0.05], [0.022, -0.05]]:
		var ay := Node3D.new(); ay.position = Vector3(xz[0], 0.05, xz[1]); g.add_child(ay); kut.call(ay, Vector3(0.016, 0.05, 0.016), "#7a4e2a", Vector3(0, -0.025, 0)); ayak.append(ay)
	var ku := Node3D.new(); ku.position = Vector3(0, 0.1, -0.07); ku.rotation.x = 0.6; g.add_child(ku); kut.call(ku, Vector3(0.01, 0.01, 0.06), "#8a5a32", Vector3(0, 0, -0.03))
	g.scale = Vector3.ONE * 1.15
	return {"gr": g, "ayak": ayak, "kuyruk": ku, "hedef": Vector3.ZERO, "bekle": 0.0, "faz": 0.0}
func guvercin_yap() -> Dictionary:
	var g := Node3D.new(); add_child(g)
	var p := func(ata: Node3D, pm: PrimitiveMesh, h: String, pos: Vector3, sc := Vector3.ONE) -> void:
		var mi := MeshInstance3D.new(); mi.mesh = pm; mi.material_override = _smt(h); mi.position = pos; mi.scale = sc; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; ata.add_child(mi)
	var gv := SphereMesh.new(); gv.radius = 0.022; gv.height = 0.044; gv.radial_segments = 6; gv.rings = 3; p.call(g, gv, "#e8e6e0", Vector3(0, 0.022, 0), Vector3(1, 0.8, 1.4))
	var bs := SphereMesh.new(); bs.radius = 0.013; bs.height = 0.026; bs.radial_segments = 6; bs.rings = 3; p.call(g, bs, "#9aa0a8", Vector3(0, 0.042, 0.026))
	var ga := BoxMesh.new(); ga.size = Vector3(0.008, 0.008, 0.012); p.call(g, ga, "#d9a33a", Vector3(0, 0.042, 0.04))
	var kn := []
	for sx in [-1.0, 1.0]:
		var k := Node3D.new(); k.position = Vector3(sx * 0.012, 0.03, 0); g.add_child(k)
		var kb := BoxMesh.new(); kb.size = Vector3(0.05, 0.004, 0.026); p.call(k, kb, "#d6d8dc", Vector3(sx * 0.025, 0, 0)); kn.append(k)
	return {"gr": g, "kL": kn[0], "kR": kn[1]}
var _ev_hayat_t := 0.0
func ev_hayat_adim(dt: float):
	var t := simdi_ms() / 1000.0; var gece: bool = _etk.get("tur", "") == "uyku"
	_ev_hayat_t -= dt
	if _ev_hayat_t <= 0:
		_ev_hayat_t = 1.0
		var evler: Array = kayit_v["b"].filter(func(q): return ev_mi(q["tip"]) and q.get("insa") == null and (int(q["id"]) % 2 == 0 or q["tip"] == "teras"))
		var kam := Vector3(hedef.x, 0, hedef.z)
		evler.sort_custom(func(x, y): return bina_merkez(x).distance_squared_to(kam) < bina_merkez(y).distance_squared_to(kam))
		var yakin := {}
		for b in evler.slice(0, 16):
			if bina_merkez(b).distance_to(kam) < 16: yakin[int(b["id"])] = b
		for id in ev_hayat.keys():
			if not yakin.has(id):
				var o: Dictionary = ev_hayat[id]
				if not o.kopek.is_empty(): o.kopek.gr.queue_free()
				for g in o.guv: g.gr.queue_free()
				ev_hayat.erase(id)
		for id in yakin:
			if ev_hayat.has(id): continue
			var b: Dictionary = yakin[id]; var o := {"b": b, "kopek": {}, "guv": []}
			if int(b["id"]) % 2 == 0:
				o.kopek = kopek_yap(); o.kopek.gr.position = kapi_poz(b); o.kopek.hedef = o.kopek.gr.position
			if b["tip"] == "teras":
				for k in 6: var g := guvercin_yap(); g["faz"] = k * 1.1; g["ucuyor"] = k < 3; o.guv.append(g)
			ev_hayat[id] = o
	var sevenler := {}; var besleyenler := {}
	for q in koyluler:
		var hy = q.get("hayat")
		if hy is Dictionary:
			if hy.get("tur") == "kopek" and hy.get("vardi", false): sevenler[int(hy.get("id", -1))] = q
			elif hy.get("tur") == "guv" and hy.get("terasta", false): besleyenler[int(hy.get("id", -1))] = q
	for id in ev_hayat:
		var o: Dictionary = ev_hayat[id]; var b: Dictionary = o.b; var kp := kapi_poz(b); var m := bina_merkez(b); var aa: float = int(b.get("rot", 0)) * PI / 2
		if not o.kopek.is_empty():
			var kk: Dictionary = o.kopek; var gr: Node3D = kk.gr; gr.visible = not gece
			var sev = sevenler.get(id)
			if sev != null:
				gr.rotation.y = atan2(sev.gr.position.x - gr.position.x, sev.gr.position.z - gr.position.z)
				for x in kk.ayak: x.rotation.x = 0
				kk.kuyruk.rotation.y = sin(t * 18) * 0.7
			else:
				var d: Vector3 = kk.hedef - gr.position; d.y = 0
				if d.length() > 0.03:
					gr.position += d.normalized() * min(d.length(), dt * 0.45); gr.rotation.y = atan2(d.x, d.z); kk.faz += dt * 16
					for j in 4: kk.ayak[j].rotation.x = sin(kk.faz + (PI if j % 2 else 0.0) + (PI if j > 1 else 0.0)) * 0.6
				else:
					kk.bekle -= dt
					for x in kk.ayak: x.rotation.x *= 0.8
					if kk.bekle <= 0: kk.bekle = randf_range(2, 6); kk.hedef = kp + Vector3(randf_range(-0.55, 0.55), 0, randf_range(-0.55, 0.55))
				kk.kuyruk.rotation.y = sin(t * 8) * 0.4
		if not o.guv.is_empty():
			var bes = besleyenler.get(id)
			for k in o.guv.size():
				var g: Dictionary = o.guv[k]; var gn: Node3D = g.gr; gn.visible = not gece
				if g.ucuyor and bes == null:
					var tt := t * 0.9 + float(g.faz); var r: float = 0.7 + (k % 2) * 0.25
					gn.position = Vector3(m.x + cos(tt) * r, 1.25 + sin(tt * 2) * 0.12, m.z + sin(tt) * r); gn.rotation = Vector3(0, -tt, 0.3)
					var f := sin(t * 22 + k) * 0.8; g.kL.rotation.z = f; g.kR.rotation.z = -f
				else:
					var lx: float = (0.05 + cos(k * 1.3) * 0.12) if bes != null else (-0.28 + k * 0.1); var lz: float = (0.05 + sin(k * 1.3) * 0.12) if bes != null else 0.27
					var wx: float = m.x + cos(aa) * lx + sin(aa) * lz; var wz: float = m.z - sin(aa) * lx + cos(aa) * lz
					gn.position = Vector3(wx, 0.8 if bes != null else 0.89, wz)
					gn.rotation = Vector3(0.5 if (bes != null and sin(t * 6 + k) > 0.3) else 0.0, atan2(bes.gr.position.x - wx, bes.gr.position.z - wz) if bes != null else aa + PI, 0)
					g.kL.rotation.z = 0; g.kR.rotation.z = 0
# boştaki köylü ara sıra: kendi evinin köpeğini sever, terasta güvercin besler ya da haldan sepetle alışveriş yapar
var _sepet_m: Mesh
var _hs_say := 0
func hayat_sec(k: Dictionary) -> bool:
	_hs_say += 1
	var ki := koyluler.find(k)
	if k.get("yasli", false) and randf() < 0.5: return false
	var evler: Array = kayit_v["b"].filter(func(q): return ev_mi(q["tip"]) and q.get("insa") == null)
	if randf() < 0.5 and not evler.is_empty():
		var ev: Dictionary = evler[ki % evler.size()]; var o = ev_hayat.get(int(ev["id"]))
		if o != null:
			var mesgul := false
			for q in koyluler: if q.get("hayat") is Dictionary and int(q.hayat.get("id", -1)) == int(ev["id"]) and q.hayat.get("tur") == "guv": mesgul = true
			if ev["tip"] == "teras" and not mesgul and randf() < 0.6: k["hayat"] = {"tur": "guv", "id": int(ev["id"]), "ev": ev, "bekle": randf_range(9, 14)}; return true
			if not (o.kopek as Dictionary).is_empty(): k["hayat"] = {"tur": "kopek", "id": int(ev["id"]), "ev": ev, "bekle": randf_range(6, 10)}; return true
		return false
	var hal = null
	for q in kayit_v["b"]:
		if q["tip"] == "hal" and q.get("insa") == null and bina_merkez(q).distance_to(k.gr.position) < 18: hal = q; break
	if hal == null: return false
	var m := bina_merkez(hal); var aa: float = int(hal.get("rot", 0)) * PI / 2; var tz: Array = HAL_TEZ[randi() % HAL_TEZ.size()]
	var lx: float = tz[0] + randf_range(-0.1, 0.1); var lz: float = tz[1] + 0.3
	k["hayat"] = {"tur": "sepet", "h": Vector3(m.x + cos(aa) * lx + sin(aa) * lz, 0, m.z - sin(aa) * lx + cos(aa) * lz), "bak": aa + PI, "bekle": randf_range(5, 10)}
	if "--sepettest" in OS.get_cmdline_user_args(): k.hayat.h = m + Vector3(randf_range(-1, 1), 0, 2.2); k.hayat.bekle = 999.0
	return true
func hayat_koylu(k: Dictionary, dt: float) -> bool:
	if not k.get("hayat") is Dictionary: return false
	var hy: Dictionary = k.hayat; var gr: Node3D = k.gr; var t := simdi_ms() / 1000.0
	var bitir := func():
		k.erase("hayat"); gr.position.y = 0; k.ust.rotation.x = 0; k.kL.rotation.x = 0; k.kR.rotation.x = 0
		if k.has("sepetN"): k.sepetN.visible = false
		insaat_birak(k)
	if hy.tur == "sepet":
		if not k.has("sepetN"):
			if _sepet_m == null:
				var st := SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
				var cm := CylinderMesh.new(); cm.top_radius = 0.035; cm.bottom_radius = 0.028; cm.height = 0.045; cm.radial_segments = 10
				parca(st, cm, Transform3D(Basis(), Vector3(0, -0.02, 0)), Color.html("#c49b45"))
				var s1 := SphereMesh.new(); s1.radius = 0.012; s1.height = 0.024; s1.radial_segments = 6; s1.rings = 3
				parca(st, s1, Transform3D(Basis(), Vector3(0.01, 0.005, 0)), Color.html("#c4302b")); parca(st, s1, Transform3D(Basis(), Vector3(-0.012, 0.005, 0.01)), Color.html("#6a9a2c"))
				_sepet_m = st.commit()
			var sn := MeshInstance3D.new(); sn.mesh = _sepet_m; var mt := StandardMaterial3D.new(); mt.vertex_color_use_as_albedo = true; mt.roughness = 0.9; sn.material_override = mt
			sn.position = Vector3(0, -0.13, 0.02); k.kL.add_child(sn); k["sepetN"] = sn
		k.sepetN.visible = true
		if not koylu_yuru(k, hy.h, dt): return true
		gr.rotation.y = hy.bak; k.kR.rotation.x = -0.7 + sin(t * 3 + k.faz) * 0.4; k.bL.rotation.x = 0; k.bR.rotation.x = 0
		if "--sepettest" in OS.get_cmdline_user_args():
			hedef = gr.position; kamera_guncelle()
			if _modal != null and is_instance_valid(_modal): _modal.queue_free(); _modal = null
	elif hy.tur == "kopek":
		var o = ev_hayat.get(int(hy.id))
		if o == null or (o.kopek as Dictionary).is_empty(): bitir.call(); return true
		var kp: Vector3 = o.kopek.gr.position
		if not hy.get("vardi", false):
			if koylu_yuru(k, kp + Vector3(0.16, 0, 0.08), dt): hy["vardi"] = true
			return true
		gr.rotation.y = atan2(kp.x - gr.position.x, kp.z - gr.position.z); k.ust.rotation.x = 0.7; k.kR.rotation.x = -0.8 + sin(t * 5) * 0.3; k.bL.rotation.x = 0; k.bR.rotation.x = 0
	else:
		var ev: Dictionary = hy.ev
		if not hy.get("terasta", false):
			if not koylu_yuru(k, kapi_poz(ev), dt): return true
			var m := bina_merkez(ev); var aa: float = int(ev.get("rot", 0)) * PI / 2
			gr.position = Vector3(m.x + sin(aa) * 0.05, 0.8, m.z + cos(aa) * 0.05); hy["terasta"] = true
		gr.position.y = 0.8; k.kR.rotation.x = -1.0 + max(0.0, sin(t * 4)) * 0.6; gr.rotation.y += dt * 0.4; k.bL.rotation.x = 0; k.bR.rotation.x = 0
	hy.bekle = float(hy.bekle) - dt
	if hy.bekle <= 0:
		if hy.tur == "guv": gr.position = kapi_poz(hy.ev)
		bitir.call()
	return true
# --- binaları 8x8 karelik parçalarda malzemeye göre tek ağda topla (her bina modeli 5-15 malzeme = o kadar çizim çağrısı).
# Bina düğümü (kok/s) seçim ve hesap için yerinde kalır, yalnız ağları gizlenir. İnşaattaki, iskeleli, ek parçalı binalar ve cami toplanmaz.
const TOPLU_DISI := ["cami", "mezarlik", "mezarlik2"]
var parca_idler := {}   # Vector2i -> {id: true}
var bina_parca := {}    # id -> Vector2i
var parca_kirli_l := {}
var parca_mi := {}      # Vector2i -> MeshInstance3D
var parca_duz := {}     # Vector2i -> MeshInstance3D (tarla/bahçe/park gibi düz binalar; uzakta da çizilir)
var _toplu_kapali := "--toplukapali" in OS.get_cmdline_user_args()
func parca_ekle(id: int, poz: Vector3):
	var k := Vector2i(int(floor(poz.x + YARI)) >> 3, int(floor(poz.z + YARI)) >> 3)
	bina_parca[id] = k
	if not parca_idler.has(k): parca_idler[k] = {}
	parca_idler[k][id] = true; parca_kirli_l[k] = true
func parca_cikar(id: int):
	var k = bina_parca.get(id)
	if k == null: return
	bina_parca.erase(id); parca_idler[k].erase(id); parca_kirli_l[k] = true
func parca_kirli(id: int):
	var k = bina_parca.get(id)
	if k != null: parca_kirli_l[k] = true
func parca_guncelle():
	if parca_kirli_l.is_empty() or _toplu_kapali: return
	# kameraya en yakın parçalar önce; karede en çok ~6 ms (yükleme takılmasın; bekleyen parçanın binaları tek tek çizilmeye devam eder)
	var hk := Vector2(hedef.x + YARI, hedef.z + YARI) / 8.0
	var l := parca_kirli_l.keys()
	l.sort_custom(func(x, y): return Vector2(x).distance_squared_to(hk) < Vector2(y).distance_squared_to(hk))
	var t0 := Time.get_ticks_msec(); var n := 0
	for k in l:
		parca_kirli_l.erase(k); parca_kur(k); n += 1
		if Time.get_ticks_msec() - t0 > 6: break
	if _perf and n > 0: print("PARCA ", n, " parca ", Time.get_ticks_msec() - t0, " ms, kalan ", parca_kirli_l.size())
func parca_kur(k: Vector2i):
	if parca_mi.has(k) and is_instance_valid(parca_mi[k]): parca_mi[k].queue_free()
	parca_mi.erase(k)
	if parca_duz.has(k) and is_instance_valid(parca_duz[k]): parca_duz[k].queue_free()
	parca_duz.erase(k)
	var gruplar := {}; var mats := {}; var gruplar_d := {}; var mats_d := {}; var kutular := []
	var tipler := _id_tip()
	for id in parca_idler.get(k, {}):
		var d = bina_dugum.get(id)
		if d == null or not is_instance_valid(d.kok): continue
		var tip_: String = tipler.get(int(id), "")
		var duz_: bool = tip_ in LOD_DUZ
		var s: Node3D = d.s
		var ek: int = d.kok.get_child_count() - (1 if d.kok.has_node("sus") else 0)
		var uygun: bool = not d.get("ad", "") in TOPLU_DISI and ek == 1 and abs(s.scale.y - float(d.o)) < 0.001
		var sus_m: Array = []
		var su = d.kok.get_node_or_null("sus")
		if su:
			# süslerin hareketsiz parçaları (çit, bayrak, tabela, direk) da toplanır; kepenk, çamaşır ve insanlar ayrı kalır
			for m in su.find_children("*", "MeshInstance3D", true, false):
				if m.has_meta("sabit"): sus_m.append(m)
		if not uygun:
			s.visible = true
			for m in sus_m: m.visible = true
			continue
		s.visible = false
		for m in sus_m: m.visible = false
		var g_: Dictionary = gruplar_d if duz_ else gruplar; var mt_: Dictionary = mats_d if duz_ else mats
		var kb := AABB(); var ilk := true; var renk_l := []
		for m in s.find_children("*", "MeshInstance3D", true, false) + sus_m:
			var mi: MeshInstance3D = m; var me: Mesh = mi.mesh
			if me == null: continue
			var tr: Transform3D = mi.global_transform
			var ab: AABB = tr * me.get_aabb()
			if ilk: kb = ab; ilk = false
			else: kb = kb.merge(ab)
			for i in me.get_surface_count():
				var mt: Material = mi.get_surface_override_material(i)
				if mt == null: mt = mi.material_override
				if mt == null: mt = me.surface_get_material(i)
				if mt is BaseMaterial3D: renk_l.append([(mt as BaseMaterial3D).albedo_color, ab.get_center().y, (me as ArrayMesh).surface_get_array_len(i) if me is ArrayMesh else 24])
				var gk := "%d_%d" % [mt.get_instance_id() if mt else 0, (me as ArrayMesh).surface_get_format(i) if me is ArrayMesh else -1]
				if not g_.has(gk):
					var st := SurfaceTool.new(); g_[gk] = st; mt_[gk] = mt
				(g_[gk] as SurfaceTool).append_from(me, i, tr)
		if not duz_ and not tip_ in LOD_GIZLE and not ilk: kutular.append(_lod_kutu(kb, renk_l))
	for ikisi in [[gruplar, mats, false], [gruplar_d, mats_d, true]]:
		var gr_: Dictionary = ikisi[0]
		if gr_.is_empty(): continue
		var am := ArrayMesh.new()
		for gk in gr_:
			var st: SurfaceTool = gr_[gk]; st.commit(am); am.surface_set_material(am.get_surface_count() - 1, ikisi[1][gk])
		var pm := MeshInstance3D.new(); pm.mesh = am; pm.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON; add_child(pm)
		if ikisi[2]: parca_duz[k] = pm
		else: parca_mi[k] = pm; pm.set_meta("lod_kutu", kutular); pm.set_meta("lod_merkez", am.get_aabb().get_center())
	_lod_t = 0.0
# ekinler de parça başına malzemeye göre birleştirilir (her tarla görseli birkaç malzeme); aşama değişince yalnız o parça yeniden kurulur
var ekin_p := {}        # Vector2i -> {id: true}
var ekin_p_kirli := {}
var ekin_p_mi := {}
var ekin_id_p := {}
func ekin_kirli(id: int, b):
	if b != null:
		var k := Vector2i(int(b["x"]) >> 3, int(b["z"]) >> 3)
		ekin_id_p[id] = k
		if not ekin_p.has(k): ekin_p[k] = {}
		ekin_p[k][id] = true
	var k2 = ekin_id_p.get(id)
	if k2 == null: return
	if b == null: ekin_p[k2].erase(id); ekin_id_p.erase(id)
	ekin_p_kirli[k2] = true
func ekin_parca_guncelle():
	if ekin_p_kirli.is_empty() or _toplu_kapali: return
	var t0 := Time.get_ticks_msec()
	for k in ekin_p_kirli.keys():
		ekin_p_kirli.erase(k); ekin_parca_kur(k)
		if Time.get_ticks_msec() - t0 > 4: break
func ekin_parca_kur(k: Vector2i):
	if ekin_p_mi.has(k) and is_instance_valid(ekin_p_mi[k]): ekin_p_mi[k].queue_free()
	ekin_p_mi.erase(k)
	var gruplar := {}; var mats := {}
	for id in ekin_p.get(k, {}):
		var kap = tarla_kap.get(id)
		if kap == null or not is_instance_valid(kap): continue
		for m in kap.find_children("*", "MeshInstance3D", true, false):
			var mi: MeshInstance3D = m; var me: Mesh = mi.mesh
			if me == null: continue
			mi.visible = false
			var tr: Transform3D = mi.global_transform if mi.is_inside_tree() else kap.transform * mi.transform
			for i in me.get_surface_count():
				var mt: Material = mi.get_surface_override_material(i)
				if mt == null: mt = mi.material_override
				if mt == null: mt = me.surface_get_material(i)
				var gk := "%d_%d" % [mt.get_instance_id() if mt else 0, me.surface_get_format(i)]
				if not gruplar.has(gk): gruplar[gk] = SurfaceTool.new(); mats[gk] = mt
				(gruplar[gk] as SurfaceTool).append_from(me, i, tr)
	if gruplar.is_empty(): return
	var am := ArrayMesh.new()
	for gk in gruplar:
		(gruplar[gk] as SurfaceTool).commit(am); am.surface_set_material(am.get_surface_count() - 1, mats[gk])
	var pm := MeshInstance3D.new(); pm.mesh = am; pm.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(pm); ekin_p_mi[k] = pm
# --- web leylekAdim: gündüz köyün (muhtarlık/ambar) üstünde beş leylek süzülür, ara ara kanat çırpar
var leylekler := []
var _leylek_t := 0.0
func leylek_yap() -> Dictionary:
	var g := Node3D.new(); add_child(g)
	var p := func(ata: Node3D, pm: PrimitiveMesh, h: String, pos: Vector3, rot := Vector3.ZERO, sc := Vector3.ONE) -> void:
		var mi := MeshInstance3D.new(); mi.mesh = pm; mi.material_override = _smt(h); mi.position = pos; mi.rotation = rot; mi.scale = sc; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; ata.add_child(mi)
	var gv := SphereMesh.new(); gv.radius = 0.05; gv.height = 0.1; gv.radial_segments = 8; gv.rings = 4; p.call(g, gv, "#f2f0ea", Vector3.ZERO, Vector3.ZERO, Vector3(0.7, 0.7, 1.6))
	var bo := CylinderMesh.new(); bo.top_radius = 0.012; bo.bottom_radius = 0.014; bo.height = 0.09; bo.radial_segments = 5; p.call(g, bo, "#f2f0ea", Vector3(0, 0.02, 0.09), Vector3(PI / 2.6, 0, 0))
	var bs := SphereMesh.new(); bs.radius = 0.02; bs.height = 0.04; bs.radial_segments = 6; bs.rings = 3; p.call(g, bs, "#f2f0ea", Vector3(0, 0.045, 0.13))
	var ga := CylinderMesh.new(); ga.top_radius = 0.0; ga.bottom_radius = 0.008; ga.height = 0.08; ga.radial_segments = 4; p.call(g, ga, "#d2462e", Vector3(0, 0.04, 0.19), Vector3(PI / 2, 0, 0))
	for x in [-0.012, 0.012]:
		var ba := CylinderMesh.new(); ba.top_radius = 0.004; ba.bottom_radius = 0.004; ba.height = 0.11; ba.radial_segments = 4; p.call(g, ba, "#d2462e", Vector3(x, -0.01, -0.12), Vector3(PI / 2, 0, 0))
	var ku := BoxMesh.new(); ku.size = Vector3(0.05, 0.01, 0.05); p.call(g, ku, "#1c1c1c", Vector3(0, 0.005, -0.08))
	var kn := []
	for sx in [-1.0, 1.0]:
		var k := Node3D.new(); k.position.x = sx * 0.03; g.add_child(k)
		var b1 := BoxMesh.new(); b1.size = Vector3(0.2, 0.008, 0.07); p.call(k, b1, "#f2f0ea", Vector3(sx * 0.1, 0, 0))
		var b2 := BoxMesh.new(); b2.size = Vector3(0.07, 0.009, 0.072); p.call(k, b2, "#1c1c1c", Vector3(sx * 0.21, 0, 0))
		kn.append(k)
	g.scale = Vector3.ONE * 0.75
	return {"g": g, "kL": kn[0], "kR": kn[1]}
func leylek_adim(dt: float):
	var gor: bool = gece_oran() < 0.35 and kayit_v.get("b", []).size() > 6
	if leylekler.is_empty():
		if not gor: return
		for k in 5:
			var l := leylek_yap(); l["faz"] = k * 1.257; l["r"] = 3.5 + (k % 3) * 1.1; l["h"] = 4.6 + (k % 2) * 0.6; l["hiz"] = 0.07 + k * 0.006; leylekler.append(l)
	_leylek_t += dt
	var m := ates_yeri() if _etk.is_empty() else Vector3(hedef.x, 0, hedef.z)
	if _leylek_m == Vector3.INF or Engine.get_process_frames() % 600 == 0: _leylek_m = m
	for l in leylekler:
		var g: Node3D = l.g; g.visible = gor
		if not gor: continue
		var aa: float = float(l.faz) + _leylek_t * float(l.hiz)
		g.position = Vector3(_leylek_m.x + cos(aa) * float(l.r), float(l.h) + sin(_leylek_t * 0.3 + float(l.faz)) * 0.25, _leylek_m.z + sin(aa) * float(l.r))
		g.rotation.y = -aa
		var c := sin(_leylek_t * 0.9 + float(l.faz)); var kanat := sin(_leylek_t * 7 + float(l.faz)) * 0.45 if c > 0.6 else 0.05
		l.kL.rotation.z = -kanat; l.kR.rotation.z = kanat
var _leylek_m := Vector3.INF
# --- web calgiciAdim: düğün ve uğurlamada davulcu ile zurnacı meydanda çalar
var calgicilar := []
func calgici_adim():
	var aktif: bool = _etk.get("tur", "") in ["dugun", "ugurlama"]
	if calgicilar.is_empty():
		if not aktif: return
		for k in 2:
			var t := insan_yap("e" + str(k * 2 + 1)); add_child(t.gr); t.gr.scale = Vector3.ONE * 0.95
			var al := sahne_yukle("zurna" if k else "davul")
			if al:
				if k: al.position = Vector3(0, -0.12, 0.02); al.rotation.x = -1.2
				else: al.position = Vector3(0.05, -0.05, 0.05)
				t.kR.add_child(al)
			calgicilar.append(t)
	var m: Vector3 = _etk.get("yer", Vector3.ZERO); var f0 := simdi_ms() / 1000.0
	for k in calgicilar.size():
		var t: Dictionary = calgicilar[k]; t.gr.visible = aktif
		if not aktif: continue
		t.gr.position = Vector3(m.x + (0.35 if k else -0.35), 0, m.z - 1.05); t.gr.rotation.y = 0.0
		var f := f0 * (5.0 if k else 8.0)
		if k: t.kR.rotation.x = -1.9 + sin(f) * 0.08; t.kL.rotation.x = -1.7 + sin(f) * 0.08; t.gr.position.y = abs(sin(f * 0.5)) * 0.01
		else: t.kR.rotation.x = -0.9; t.kL.rotation.x = -1.2 + max(0.0, sin(f)) * 0.9; t.gr.position.y = abs(sin(f * 0.5)) * 0.015
# --- web lokmaciAdim: cenazede Lokmacı Samet mezarlık kapısının yanında arabasını kurar, kazanı karıştırır; defin bitince tepsiyle hayır lokması dağıtır
var lokmaci := {}
func lokmaci_adim():
	var aktif: bool = _etk.get("tur", "") == "cenaze" and cenaze_gecen() >= 40
	if lokmaci.is_empty():
		if not aktif: return
		var g := Node3D.new(); add_child(g)
		var ar := sahne_yukle("lokma"); if ar: ar.scale = Vector3.ONE * float(OLCEK.get("lokma", 0.42)); g.add_child(ar)
		var t := insan_yap("samet"); g.add_child(t.gr); t.gr.position = Vector3(0, 0, -0.3); t.gr.scale = Vector3.ONE * 0.95
		var tp := sahne_yukle("tepsi"); if tp: tp.position = Vector3(0, -0.11, 0.03); tp.scale = Vector3.ONE * 0.6; t.kR.add_child(tp)
		lokmaci = {"g": g, "t": t}
	var g2: Node3D = lokmaci.g; g2.visible = aktif
	if not aktif: return
	var mez: Dictionary = _etk["mez"]; var aa: float = int(mez.get("rot", 0)) * PI / 2; var fv := Vector3(sin(aa), 0, cos(aa)); var sv := Vector3(cos(aa), 0, -sin(aa))
	g2.position = kapi_poz(mez) + fv * 0.3 + sv * 0.85; g2.rotation.y = aa
	var t2: Dictionary = lokmaci.t; var gc := cenaze_gecen()
	if gc >= 140: var f := fmod((gc - 140) / 1.4, 1.0); t2.kR.rotation.x = -1.3 if f < 0.5 else -0.4; t2.kL.rotation.x = -0.6 + sin(gc * 6) * 0.15
	else: t2.kR.rotation.x = -0.6 + sin(gc * 3) * 0.25; t2.kL.rotation.x = -0.5
# --- web agacDevir/devrilAdim: kesilen ağaç baltanın tersine doğru devrilir (0,9 sn), sonra toz kalkar ve kaybolur; kütük kalır
var devrilen := []
func agac_devir(i: int, yon: float):
	if Vector2((i % WN) + 0.5 - YARI - hedef.x, (i / WN) + 0.5 - YARI - hedef.z).length() > 25 and not "--devriltest" in OS.get_cmdline_user_args(): return  # uzaktaysa gösterme
	var x := i % WN; var z := i / WN; var px := x + 0.5 - YARI; var pz := z + 0.5 - YARI
	var n := 2 + int(floor(rnd(i, 5) * 1.99)); var l := []
	for k2 in n:
		var ox := (rnd(i, 10 + k2) - 0.5) * (0.55 if n > 1 else 0.2); var oz := (rnd(i, 20 + k2) - 0.5) * (0.55 if n > 1 else 0.2)
		var sc := (0.8 if n > 1 else 1.05) * (0.8 + rnd(i, 30 + k2) * 0.45)
		var bz := Basis.from_euler(Vector3((rnd(i, 45 + k2) - 0.5) * 0.08, rnd(i, 40 + k2) * TAU, (rnd(i, 46 + k2) - 0.5) * 0.08)).scaled(Vector3(sc, sc * (0.9 + rnd(i, 47 + k2) * 0.25), sc))
		var mi := MeshInstance3D.new(); mi.mesh = dogal_mesh("cam" if rnd(i, 50 + k2) < 0.5 else "mese"); add_child(mi)
		var tr := Transform3D(bz, Vector3(px + ox, yatak_y(px + ox, pz + oz), pz + oz)); mi.transform = tr
		l.append([mi, tr])
	devrilen.append({"l": l, "t": 0.0, "yon": yon, "p": Vector3(px, 0, pz)})
	if "--devriltest" in OS.get_cmdline_user_args(): print("DEVRIL ", i, " ", n); hedef = Vector3(px, 0, pz); kamera_guncelle()
func devril_adim(dt: float):
	for j in range(devrilen.size() - 1, -1, -1):
		var d: Dictionary = devrilen[j]; d.t += dt
		var f: float = min(1.0, d.t / 0.9); var aa := f * f * 1.45
		var eks := Vector3(cos(d.yon), 0, -sin(d.yon))
		for q in d.l:
			var mi: MeshInstance3D = q[0]; var tr: Transform3D = q[1]
			mi.transform = Transform3D(Basis(eks, aa) * tr.basis, tr.origin)
		if d.t > 1.25:
			for q in d.l: q[0].queue_free()
			toz_kaldir(d.p); devrilen.remove_at(j)
func toz_kaldir(p: Vector3):
	var pt := CPUParticles3D.new(); add_child(pt); pt.position = p + Vector3(0, 0.1, 0); pt.one_shot = true; pt.amount = 14; pt.lifetime = 0.9; pt.explosiveness = 0.9
	var q := QuadMesh.new(); q.size = Vector2(0.12, 0.12); var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mt.albedo_color = Color(0.56, 0.68, 0.35, 0.7); q.material = mt; pt.mesh = q
	pt.direction = Vector3.UP; pt.spread = 70; pt.initial_velocity_min = 0.3; pt.initial_velocity_max = 0.8; pt.gravity = Vector3(0, -0.4, 0); pt.emitting = true
	get_tree().create_timer(1.5).timeout.connect(pt.queue_free)
# --- web kahvehane ocakçısı: tepsiyle çay taşıyan çaycı tezgâhtan masalara gidip gelir
const OCAK_DUR := [[0.45, 0.06], [-0.55, 0.32], [0.0, 0.32], [0.55, 0.32], [-0.3, 0.72], [0.3, 0.72]]
var ocakci := {}
func ocakci_adim(dt: float):
	if _kahve_b == null or _etk.get("tur", "") == "uyku":
		if not ocakci.is_empty(): ocakci.t.gr.visible = false
		return
	if ocakci.is_empty() or not is_same(ocakci.b, _kahve_b):
		if not ocakci.is_empty(): ocakci.t.gr.queue_free()
		var t := insan_yap("e2"); add_child(t.gr); t.gr.scale = Vector3.ONE * 0.95
		var tp := sahne_yukle("tepsi"); if tp: tp.position = Vector3(0, -0.11, 0.03); t.kR.add_child(tp)
		ocakci = {"t": t, "b": _kahve_b, "faz": randf() * 10, "hedef": 0, "lp": Vector3(0.45, 0, 0.06)}
	var r: Dictionary = ocakci.t; r.gr.visible = true; ocakci.faz += dt
	var b: Dictionary = _kahve_b; var aa: float = int(b.get("rot", 0)) * PI / 2; var m := bina_merkez(b)
	var hd: Array = OCAK_DUR[ocakci.hedef]; var lp: Vector3 = ocakci.lp; var dv := Vector3(hd[0], 0, hd[1]) - lp; var L := dv.length()
	if L > 0.02:
		lp += dv.normalized() * min(L, dt * 0.35); ocakci.lp = lp; var f: float = ocakci.faz * 9
		r.bL.rotation.x = sin(f) * 0.5; r.bR.rotation.x = -sin(f) * 0.5
		r.gr.rotation.y = aa + atan2(dv.x, dv.z)
	else:
		r.bL.rotation.x = 0; r.bR.rotation.x = 0
		if ocakci.faz > 3: ocakci.faz = 0.0; ocakci.hedef = (1 + randi() % 5) if ocakci.hedef == 0 else 0
	r.gr.position = m + Vector3(cos(aa) * lp.x + sin(aa) * lp.z, 0.05, -sin(aa) * lp.x + cos(aa) * lp.z)
	r.kR.rotation.x = -1.3; r.kL.rotation.x = -0.2
	if "--ocaktest" in OS.get_cmdline_user_args():
		hedef = r.gr.position; kamera_guncelle()
		if Engine.get_process_frames() % 100 == 0: print("OCAK ", r.gr.position, " ", r.gr.visible, " m ", m)
# --- web binaCiz süsleri: resmi binalarda Türk bayrağı, halde tezgâh başında satıcılar, handa deve ve tüccarlar, büyüyen dükkânda tezgâhta çırak
var _bayrak_mt: StandardMaterial3D
var saticilar := []   # [insan, bina kök]
func bayrak_mt() -> StandardMaterial3D:
	if _bayrak_mt: return _bayrak_mt
	var im := Image.create(96, 64, false, Image.FORMAT_RGBA8); var kir := Color.html("#e30a17")
	var yildiz := PackedVector2Array()
	for k in 10: var r := 3.2 if k % 2 else 8.0; var aa := k * PI / 5 - PI / 2; yildiz.append(Vector2(58 + cos(aa) * r, 32 + sin(aa) * r))
	for y in 64:
		for x in 96:
			var p := Vector2(x + 0.5, y + 0.5); var c := kir
			if p.distance_to(Vector2(36, 32)) < 16 and p.distance_to(Vector2(40, 32)) >= 12.8: c = Color.WHITE
			if Geometry2D.is_point_in_polygon(p, yildiz): c = Color.WHITE
			im.set_pixel(x, y, c)
	_bayrak_mt = StandardMaterial3D.new(); _bayrak_mt.albedo_texture = ImageTexture.create_from_image(im); _bayrak_mt.cull_mode = BaseMaterial3D.CULL_DISABLED; _bayrak_mt.roughness = 0.8
	return _bayrak_mt
const BAYRAK_YER := {"okul": Vector3(-0.51, 1.12, 0.56), "karakol": Vector3(-0.51, 1.15, 0.52), "lise": Vector3(0.39, 1.15, 0.72), "belediye": Vector3(0.81, 1.15, 0.52), "muhtar": Vector3(0.7, 1.3, 0.18)}
const ATOLYE_TABELA := {"elektrikci": ["ELEKTRİKÇİ", "#e8b81a", "#1a1a1a"], "bobinaj": ["BOBİNAJCI TUNCAY", "#1f5fa8", "#ffffff"], "torna": ["TORNACI HAKAN", "#a8261f", "#ffffff"], "cnc": ["MODÜLER KESİM CNC", "#1d6b3a", "#ffffff"], "bakkal": ["BAKKAL", "#1f6a3a", "#ffffff"], "kuyumcu": ["KUYUMCU", "#2a2a2a", "#e8c65a"], "berber": ["BERBER", "#c4141c", "#ffffff"]}
var kepenkler := []
# yazılı tabela: renkli levha, çerçeve ve üstünde yazı (Label3D)
func tabela(yazi: String, w: float, h: float, zemin: String, renk: String, pos: Vector3) -> Node3D:
	var n := Node3D.new(); n.position = pos
	var lv := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = Vector3(w, h, 0.02); lv.mesh = bm; lv.material_override = _smt(zemin); n.add_child(lv)
	var l := Label3D.new(); l.text = yazi; l.modulate = Color.html(renk); l.outline_size = 0; l.font_size = 64; l.position = Vector3(0, 0, 0.012)
	l.pixel_size = min(w * 0.85 / max(1.0, yazi.length() * 38.0), h * 0.7 / 64.0); l.double_sided = false; n.add_child(l)
	return n
var _bah_map := {}
var _bah_n := -1
func ev_bahcesi(ev: Dictionary):
	var bl: Array = kayit_v.get("b", [])
	if bl.size() != _bah_n:
		_bah_n = bl.size(); _bah_map = {}
		for q in bl:
			if q["tip"] == "bahce" and q.get("ev") != null: _bah_map[int(q["ev"])] = q
	var bh = _bah_map.get(int(ev["id"]))
	if bh == null or abs(int(bh["x"]) - int(ev["x"])) + abs(int(bh["z"]) - int(ev["z"])) != 1: return null
	return bh
const CAMASIR := [["#d9483a", 0.1, 0.13], ["#f4f1e8", 0.12, 0.1], ["#3e6fa8", 0.08, 0.15], ["#e6c03a", 0.1, 0.11], ["#e88aa8", 0.14, 0.09], ["#8a6fb0", 0.09, 0.12], ["#4f9a5a", 0.1, 0.13]]
var camasirlar := []
# web camasirIpi + avluCit: bahçeli evde bahçe tarafında çamaşır ipi (rüzgârda sallanan çamaşırlar), diğer üç yanda avlu çiti, kapı önünde giriş
func ev_avlu_sus(ev: Dictionary, bh: Dictionary, kok: Node3D, sus: Node3D):
	var d := Node3D.new(); d.rotation.y = -kok.rotation.y; sus.add_child(d)  # dünya yönünde
	var gx: int = int(bh["x"]) - int(ev["x"]); var gz: int = int(bh["z"]) - int(ev["z"])
	if not kasaba_mi() and rnd(int(ev["id"]), 41) >= 0.35:
		var px := -gz; var pz := gx; var cx := gx * 0.53; var cz := gz * 0.53; var L := 0.34; var hh := 0.34
		for k in [-1, 1]:
			var m := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = Vector3(0.025, 0.36, 0.025); m.mesh = bm; m.material_override = _smt("#6b4a2c"); m.position = Vector3(cx + px * L * k, hh / 2, cz + pz * L * k); d.add_child(m)
		var ip := MeshInstance3D.new(); var ib := BoxMesh.new(); ib.size = Vector3(L * 2, 0.006, 0.006); ip.mesh = ib; ip.material_override = _smt("#6b4a2c"); ip.position = Vector3(cx, hh - 0.01, cz); ip.rotation.y = atan2(-pz, px); d.add_child(ip)
		var n := 3 + int(floor(rnd(int(ev["id"]), 42) * 3))
		for i in n:
			var c: Array = CAMASIR[(int(floor(rnd(int(ev["id"]), 50) * CAMASIR.size())) + i * 3) % CAMASIR.size()]
			var piv := Node3D.new(); var tt := -0.78 + (i + 0.5) * 1.56 / n
			piv.position = Vector3(cx + px * L * tt, hh - 0.015, cz + pz * L * tt); piv.rotation.y = atan2(-pz, px); d.add_child(piv)
			var g := MeshInstance3D.new(); var q := QuadMesh.new(); q.size = Vector2(c[1], c[2]); g.mesh = q; g.position.y = -float(c[2]) / 2
			var mt: StandardMaterial3D = _smt(c[0]); mt.cull_mode = BaseMaterial3D.CULL_DISABLED; g.material_override = mt; piv.add_child(g)
			piv.set_meta("faz", i * 1.3 + int(ev["id"])); piv.set_meta("hareket", true); camasirlar.append(piv)
	var yon4 := [[0, 1], [1, 0], [0, -1], [-1, 0]]; var kapi: Array = yon4[int(ev.get("rot", 0)) % 4]; var D := 0.487
	for y in yon4:
		if y[0] == gx and y[1] == gz: continue  # bahçe tarafı açık
		var ry := PI / 2 if y[0] != 0 else 0.0
		if y[0] == kapi[0] and y[1] == kapi[1]:
			for k in [-1, 1]:
				var m := sahne_yukle("citkisa"); if m == null: continue
				m.scale = Vector3.ONE * 0.35; m.rotation.y = ry; m.position = Vector3(y[0] * D + (k * 0.32 if y[1] != 0 else 0.0), 0, y[1] * D + (k * 0.32 if y[0] != 0 else 0.0)); d.add_child(m)
		else:
			var m := sahne_yukle("citparca"); if m == null: continue
			m.rotation.y = ry; m.position = Vector3(y[0] * D, 0, y[1] * D); d.add_child(m)
func sus_adim(dt: float):
	var ac := mesaide(); var t := simdi_ms() / 1000.0
	for j in range(kepenkler.size() - 1, -1, -1):
		var kp = kepenkler[j]
		if not is_instance_valid(kp): kepenkler.remove_at(j); continue
		var h: float = kp.get_meta("h"); var hh := 0.08 if ac else h
		kp.scale.y += (hh - kp.scale.y) * min(1.0, dt * 2); kp.position.y = float(kp.get_meta("y0")) + h - kp.scale.y / 2
	for j in range(camasirlar.size() - 1, -1, -1):
		var c = camasirlar[j]
		if not is_instance_valid(c): camasirlar.remove_at(j); continue
		c.rotation.x = sin(t * 1.7 + float(c.get_meta("faz"))) * 0.22
func bina_sus(b: Dictionary, kok: Node3D):
	if b.get("insa") != null or kok.has_node("sus"): return
	_bina_sus_kur(b, kok)
	var su = kok.get_node_or_null("sus")
	if su == null: return
	for m in su.find_children("*", "MeshInstance3D", true, false):
		var n: Node = m; var har := false
		while n != su and n != null:
			if n.has_meta("hareket"): har = true; break
			n = n.get_parent()
		if not har: m.set_meta("sabit", true)
	parca_kirli(int(b["id"]))
func _bina_sus_kur(b: Dictionary, kok: Node3D):
	var tip: String = b["tip"]
	var bah = ev_bahcesi(b) if tip == "ev" else null
	if not (BAYRAK_YER.has(tip) or tip in ["hal", "han", "okul", "muhtar"] or DUKKAN.has(tip) or ATOLYE_TABELA.has(tip) or bah != null): return
	var sus := Node3D.new(); sus.name = "sus"; kok.add_child(sus)
	if bah != null: ev_avlu_sus(b, bah, kok, sus)
	if DUKKAN.has(tip):
		# web kepenk: mesai dışında iner
		var cnc := tip == "cnc"; var kp := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = Vector3(0.92 if cnc else 0.52, 1, 0.03); kp.mesh = bm; kp.material_override = _smt("#8a9097")
		kp.set_meta("h", 0.55 if cnc else 0.37); kp.set_meta("y0", 0.055 if cnc else 0.05); kp.position = Vector3(-0.15 if cnc else 0.0, 0, 0.37 if cnc else 0.262)
		var hh: float = 0.08 if mesaide() else float(kp.get_meta("h")); kp.scale.y = hh; kp.position.y = float(kp.get_meta("y0")) + float(kp.get_meta("h")) - hh / 2; sus.add_child(kp); kepenkler.append(kp); kp.set_meta("hareket", true)
	if ATOLYE_TABELA.has(tip):
		var cnc2 := tip == "cnc"; var w := 1.2 if cnc2 else 0.7
		sus.add_child(tabela(ATOLYE_TABELA[tip][0], w, w * 112.0 / 512.0, ATOLYE_TABELA[tip][1], ATOLYE_TABELA[tip][2], Vector3(0, 0.77 if cnc2 else 0.47, 0.37 if cnc2 else 0.252)))
	if tip == "okul":
		var ky: String = str(kayit_v.get("ad", "Köy")) if kayit_v.get("ad") != null else "Köy"
		sus.add_child(tabela(ky + " İlkokulu", 0.6, 0.12, "#f4f1e8", "#b02a20", Vector3(0, 0.4, 0.93)))
	if tip == "muhtar":
		var ky2: String = str(kayit_v.get("ad", "Bizim")) if kayit_v.get("ad") != null else "Bizim"
		var tg := Node3D.new(); tg.position = Vector3(0.72, 0, 0.78); tg.rotation.y = 0.35; sus.add_child(tg)
		tg.add_child(tabela(ky2 + " Köyü", 0.62, 0.2, "#1d5c9a", "#ffffff", Vector3(0, 0.52, 0)))
		for x in [-0.26, 0.26]:
			var d := MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 0.013; cm.bottom_radius = 0.013; cm.height = 0.62; cm.radial_segments = 6; d.mesh = cm; d.material_override = _smt("#7d848b"); d.position = Vector3(x, 0.31, -0.02); tg.add_child(d)
	if BAYRAK_YER.has(tip):
		var bm := MeshInstance3D.new(); var q := QuadMesh.new(); q.size = Vector2(0.3, 0.2); bm.mesh = q; bm.material_override = bayrak_mt(); bm.position = BAYRAK_YER[tip]; sus.add_child(bm)
	if tip == "hal":
		for k in HAL_TEZ.size():
			var r := insan_yap(("k" if k % 2 else "e") + str((k * 3 + 1) % 4)); sus.add_child(r.gr); r.gr.position = Vector3(HAL_TEZ[k][0], 0, HAL_TEZ[k][1] - 0.25); r.gr.scale = Vector3.ONE * 0.95
			saticilar.append([r, kok]); r.gr.set_meta("hareket", true)
	if tip == "han":
		for dv in [[Vector3(-0.32, 0.05, 0.15), 0.6], [Vector3(0.35, 0.05, -0.05), -2.2]]:
			var d := sahne_yukle("deve"); if d: d.position = dv[0]; d.rotation.y = dv[1]; sus.add_child(d)
		for q in [[-0.12, 0.25, 2.6], [0.1, 0.28, -2.4], [0.3, 0.2, -1.2]]:
			var t := insan_yap("e" + str(saticilar.size() % 4)); sus.add_child(t.gr); t.gr.position = Vector3(q[0], 0.05, q[1]); t.gr.rotation.y = q[2]; t.gr.scale = Vector3.ONE * 0.95; saticilar.append([t, kok]); t.gr.set_meta("hareket", true)
	if DUKKAN.has(tip) and int(b.get("lv", 1)) >= 2 and not tip in ["demirci", "keresteci"]:
		var cnc := tip == "cnc"; var n: int = min(3 if cnc else 2, int(b.get("lv", 1)) - 1)
		for k in n:
			var t := insan_yap("e" + str((10 + k * 2) % 4)); sus.add_child(t.gr); t.gr.scale = Vector3.ONE * 0.8
			t.gr.position = Vector3(-0.35 + k * 0.3 if cnc else -0.12 + k * 0.24, 0.05, 0.15 if cnc else 0.13); t.gr.rotation.y = PI; saticilar.append([t, kok]); t.gr.set_meta("hareket", true)
func satici_adim():
	var t := simdi_ms() / 1000.0; var k := 0
	for j in range(saticilar.size() - 1, -1, -1):
		var e: Array = saticilar[j]
		if not is_instance_valid(e[1]): saticilar.remove_at(j); continue
	for e in saticilar:
		var r: Dictionary = e[0]; r.kR.rotation.x = -0.6 + sin(t * 2 + k * 1.7) * 0.5; r.ust.rotation.y = sin(t * 0.7 + k) * 0.3; k += 1
# --- web sandalAdim: her iskelenin önünde sandallı balıkçı daire çizerek kürek çeker, ara ara durup ağ atar
var sandallar := {}
func _sd_parca(ata: Node3D, pm: PrimitiveMesh, renk: String, p: Vector3) -> MeshInstance3D:
	var mi := MeshInstance3D.new(); mi.mesh = pm; mi.material_override = _at_m(renk); mi.position = p; ata.add_child(mi); return mi
func sandal_yap() -> Dictionary:
	var g := Node3D.new(); add_child(g)
	var b1 := BoxMesh.new(); b1.size = Vector3(0.26, 0.1, 0.7); _sd_parca(g, b1, "#6b4a2c", Vector3(0, 0.02, 0))
	var b2 := BoxMesh.new(); b2.size = Vector3(0.2, 0.02, 0.6); _sd_parca(g, b2, "#8b6b45", Vector3(0, 0.075, 0))
	var b3 := BoxMesh.new(); b3.size = Vector3(0.22, 0.02, 0.06); _sd_parca(g, b3, "#8b6b45", Vector3(0, 0.09, 0.05))
	var gv := CylinderMesh.new(); gv.top_radius = 0.045; gv.bottom_radius = 0.055; gv.height = 0.17; gv.radial_segments = 8; _sd_parca(g, gv, "#3d5a7a", Vector3(0, 0.17, 0.05))
	var bs := SphereMesh.new(); bs.radius = 0.042; bs.height = 0.084; bs.radial_segments = 8; bs.rings = 4; _sd_parca(g, bs, "#e0b48c", Vector3(0, 0.29, 0.05))
	var sp := CylinderMesh.new(); sp.top_radius = 0.05; sp.bottom_radius = 0.05; sp.height = 0.02; sp.radial_segments = 8; _sd_parca(g, sp, "#7a5530", Vector3(0, 0.33, 0.05))
	var kur := []
	for sx in [-1, 1]:
		var k := Node3D.new(); k.position = Vector3(sx * 0.1, 0.12, 0.05); g.add_child(k)
		var kk := Node3D.new(); kk.rotation.y = 1.9 * sx; k.add_child(kk)
		var s1 := BoxMesh.new(); s1.size = Vector3(0.012, 0.012, 0.4); _sd_parca(kk, s1, "#a67c53", Vector3(0, 0, 0.2))
		var s2 := BoxMesh.new(); s2.size = Vector3(0.05, 0.008, 0.1); _sd_parca(kk, s2, "#a67c53", Vector3(0, 0, 0.38))
		kur.append(k)
	return {"g": g, "kL": kur[0], "kR": kur[1], "faz": randf() * 6}
func sandal_adim(dt: float):
	var var_ := {}; var t := Time.get_ticks_msec() * 0.001
	for b in _iskeleler:
		var_[int(b["id"])] = true
		if not sandallar.has(int(b["id"])): sandallar[int(b["id"])] = sandal_yap()
		var o: Dictionary = sandallar[int(b["id"])]
		var yn: Array = [[0, 1], [1, 0], [0, -1], [-1, 0]][int(b.get("rot", 0)) % 4]; var m := bina_merkez(b)
		var c := Vector3(m.x + yn[0] * 3.6, 0, m.z + yn[1] * 3.6)
		o.faz += dt * 0.12
		var aa: float = o.faz; var dur_ := sin(aa * 3) > 0.6
		var g: Node3D = o.g
		g.position = Vector3(c.x + cos(aa) * 1.7, -0.2 + sin(t * 1.7 + aa) * 0.025, c.z + sin(aa) * 1.7)
		g.rotation = Vector3(0, -aa, sin(t * 1.3) * 0.04)
		var kur := 0.0 if dur_ else sin(t * 4)
		o.kL.rotation = Vector3(kur * 0.5, kur * 0.3, 0); o.kR.rotation = Vector3(kur * 0.5, -kur * 0.3, 0)
		if not dur_: o.faz += dt * 0.05
	for id in sandallar.keys():
		if not var_.has(id): sandallar[id].g.queue_free(); sandallar.erase(id)
var _iskeleler := []
# --- web bicerAdim: biçerdöveri olan köylü mesai saatinde olgun tarlayı kendisi biçer (üç gidiş-dönüş, 9 sn), ürün ambara
var bicerler := {}
var _benzinlik_var := false
func bicer_adim(dt: float):
	var kp_ = kayit_v.get("kp"); if not kp_ is Array: return
	var h := oyun_saati(); var mesai := h >= 7.5 and h <= 19.5
	var t := Time.get_ticks_msec() * 0.001
	for i in bicerler.keys():
		if i >= kp_.size() or not kp_[i] is Dictionary or not kp_[i].get("bicer") or not _benzinlik_var: bicerler[i].gr.queue_free(); bicerler.erase(i)
	if not _benzinlik_var: return
	for i in min(kp_.size(), koyluler.size()):
		var x = kp_[i]
		if not x is Dictionary or not x.get("bicer"): continue
		if not bicerler.has(i):
			var gr := Node3D.new(); add_child(gr); var s := sahne_yukle("bicerdover")
			if s: s.scale = Vector3.ONE * 0.55; s.rotation.y = PI; gr.add_child(s)
			gr.visible = false; bicerler[i] = {"gr": gr, "is": null}
		var c: Dictionary = bicerler[i]
		if c.is == null and mesai and not koyluler[i].get("yasli", false):
			for b in kayit_v["b"]:
				if b["tip"] != "tarla" or b.get("insa") != null or ekin_asama(b) != 2: continue
				var dolu := false
				for o in bicerler.values():
					if o.is != null and o.is.t == b: dolu = true
				if dolu: continue
				c.is = {"t": b, "f": 0.0, "m": bina_merkez(b)}; break
		var gr: Node3D = c.gr
		if c.is == null: gr.visible = false; continue
		var tb: Dictionary = c.is.t
		if not kayit_v["b"].has(tb) or ekin_asama(tb) != 2: c.is = null; gr.visible = false; continue
		gr.visible = true
		c.is.f += dt / 9.0; var f: float = c.is.f; var m: Vector3 = c.is.m
		var sira: int = min(2, int(f * 3)); var u := fmod(f * 3, 1.0); var yon := -1.0 if sira % 2 else 1.0
		var px: float = m.x + (sira - 1) * 0.3; var pz: float = m.z + yon * (u - 0.5) * 0.9
		gr.position = Vector3(px, abs(sin(t * 30)) * 0.003, pz); gr.rotation.y = 0.0 if yon > 0 else PI
		if f >= 1:
			var tip: String = tb["ekin"]["tip"]; env_ekle(tip, 3); xp_ekle(float(VERI["urun"].get(tip, {}).get("xp", 0)) * 3)
			tb["ekin"] = null; ekin_yenile(tb); ust_guncelle(); kayit_yaz_koy(); c.is = null; gr.visible = false
			if _bt_on and _bt_ad == "bicer": print("BICER bitti ", tip)
		elif _bt_on and _bt_ad == "bicer" and f < 0.5: hedef = gr.position; kamera_guncelle()
# web'deki gibi çalışanın başında iş çubuğu (ekinin büyümesi)
const CUBUK_W := 0.26
var _cubuk_m: Array = []
func cubuk_yap(ata: Node3D) -> MeshInstance3D:
	if _cubuk_m.is_empty():
		for r in [Color(0.99, 0.96, 0.88, 0.92), Color(0.93, 0.62, 0.16)]:
			var m := StandardMaterial3D.new(); m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED; m.billboard_keep_scale = true
			m.no_depth_test = true; m.albedo_color = r; m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; m.render_priority = 2 + _cubuk_m.size(); _cubuk_m.append(m)
	var arka := MeshInstance3D.new(); var q := QuadMesh.new(); q.size = Vector2(CUBUK_W + 0.02, 0.05); arka.mesh = q; arka.material_override = _cubuk_m[0]; arka.position.y = 0.44; arka.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; ata.add_child(arka)
	var dol := MeshInstance3D.new(); dol.material_override = _cubuk_m[1]; dol.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; arka.add_child(dol)
	return dol
func cubuk_guncelle():
	for k in tarlacilar:
		var hs := oyun_saati()
		k.gr.visible = not (k.b["tip"] == "tarla" and ekin_asama(k.b) == 2) and _etk.is_empty() and hs >= 7.0 and hs < 18.5
		# tarlanın ilerlemesi web gibi tarla baloncuğunda (balon_konum); köylünün üstünde ikinci çubuk yok
		if k.has("cubuk"): (k.cubuk as MeshInstance3D).get_parent().visible = false
func tarlaci_adim(dt: float):
	for k in tarlacilar:
		var gr: Node3D = k.gr
		var fark: Vector3 = k.hedef - gr.position
		if fark.length() > 0.03:
			# birkaç adım öteye yürü
			gr.position += fark.normalized() * min(fark.length(), 0.2 * dt); gr.rotation.y = lerp_angle(gr.rotation.y, atan2(fark.x, fark.z), dt * 6)
			k.faz += dt * 9.0; var sl := sin(k.faz) * 0.5
			k.bL.rotation.x = sl; k.bR.rotation.x = -sl; k.ust.rotation.x = lerp(k.ust.rotation.x, 0.0, dt * 5); k.kR.rotation.x = lerp(k.kR.rotation.x, 0.0, dt * 5); k.kL.rotation.x = -sl * 0.6
			continue
		k.sure -= dt
		if k.sure <= 0:
			k.sure = randf_range(5, 10); k.hedef = k.m + Vector3(randf_range(-0.32, 0.32), 0, randf_range(-0.32, 0.32)); continue
		# çapa: kalkar (yavaş), iner (hızlı)
		k.faz += dt * k.hiz
		var f := fmod(k.faz, TAU) / TAU
		var v := sin(f / 0.7 * PI * 0.5) if f < 0.7 else cos((f - 0.7) / 0.3 * PI * 0.5)
		k.ust.rotation.x = 0.35 + 0.15 * (1.0 - v)
		k.kR.rotation.x = -0.4 - 1.6 * v; k.kL.rotation.x = -0.3 - 1.3 * v
		k.bL.rotation.x = 0.15; k.bR.rotation.x = -0.1
# --- inşaatçılar: web insaatciAta/insaatAdim — en yakın köylüler şantiyeye gider, kazma/kürekle çalışır
var insa_isci := {}   # bina id -> şu an başında çalışan köylü sayısı
func insa_ihtiyac(b: Dictionary) -> int:
	if b["tip"] in ["tarla", "lamba"]: return 0
	if b["tip"] in ["yol", "asfalt", "kopru", "cit"]: return 1
	return min(3, 1 + bina_boy(b["tip"]))
var _alet := {}
func alet_yap(ad: String, boy: float) -> Node3D:
	var s := sahne_yukle(ad); if s == null: return null
	var a := aabb_bul(s); var h: float = max(0.001, a.size.y)
	s.scale = Vector3.ONE * (boy / h)
	var kap := Node3D.new(); kap.add_child(s); kap.position = Vector3(0, -0.1, 0.01); kap.rotation.x = PI / 2; kap.visible = false
	return kap
func insaatci_ata():
	var santiye: Array = kayit_v.get("b", []).filter(func(b): return b.get("insa") != null and insa_ihtiyac(b) > 0)
	var sinir: int = max(1, int(ceil(koyluler.size() * 0.6)))
	var say := {}; var atanan := 0
	for k in koyluler:
		var b = k.get("insaB")
		if b != null and santiye.has(b) and int(say.get(int(b["id"]), 0)) < insa_ihtiyac(b) and atanan < sinir:
			say[int(b["id"])] = int(say.get(int(b["id"]), 0)) + 1; atanan += 1
		elif b != null: insaat_birak(k)
	for b in santiye:
		var m := bina_merkez(b)
		for j in range(int(say.get(int(b["id"]), 0)), insa_ihtiyac(b)):
			if atanan >= sinir: break
			var en = null; var d := 1e9
			for k in koyluler:
				if k.get("insaB") != null: continue
				var dd: float = (k.gr.position - m).length_squared()
				if dd < d: d = dd; en = k
			if en == null: break
			en["insaB"] = b; en["insaJ"] = j; atanan += 1; say[int(b["id"])] = int(say.get(int(b["id"]), 0)) + 1
func insaat_birak(k: Dictionary):
	k.erase("insaB"); k["ust"].rotation.x = 0
	if k.has("alet"):
		for a in k.alet.values():
			if a: a.visible = false
	# en yakın yola dön
	var en := int(k.karo); var d := 1e9
	for i in _yol_komsu:
		var p := Vector3(i % WN + 0.5 - YARI, 0, i / WN + 0.5 - YARI); var dd: float = (p - k.gr.position).length_squared()
		if dd < d: d = dd; en = i
	k.karo = en; k.hedef = Vector3(en % WN + 0.5 - YARI, 0, en / WN + 0.5 - YARI); k.bekle = 0.0
func insaat_adim(k: Dictionary, dt: float) -> void:
	var b: Dictionary = k.insaB; var j: int = k.insaJ
	var kurekci: bool = koyluler.find(k) % 2 == 1
	if not k.has("alet"):
		k["alet"] = {"kazma": alet_yap("kazma", 0.16), "kurek": alet_yap("kurek", 0.17)}
		for a in k.alet.values():
			if a: k.kR.add_child(a)
	var m := bina_merkez(b); var s := bina_boy(b["tip"]); var a := j * 2.1 + int(b["id"]); var r := s / 2.0 + 0.16
	var hedef_ := Vector3(m.x + cos(a) * r, 0, m.z + sin(a) * r)
	var gr: Node3D = k.gr; var fark := hedef_ - gr.position; fark.y = 0
	for t in k.alet.values():
		if t: t.visible = false
	if fark.length() > 0.04:
		gr.position += fark.normalized() * min(fark.length(), 0.6 * dt)
		gr.rotation.y = lerp_angle(gr.rotation.y, atan2(fark.x, fark.z), dt * 8)
		k.faz += dt * 9.0; var sl := sin(k.faz) * 0.5
		k.bL.rotation.x = sl; k.bR.rotation.x = -sl; k.kL.rotation.x = -sl * 0.8; k.kR.rotation.x = sl * 0.8; k.ust.rotation.x = 0
		return
	var alet = k.alet["kurek" if kurekci else "kazma"]
	if alet: alet.visible = true
	insa_isci[int(b["id"])] = int(insa_isci.get(int(b["id"]), 0)) + 1
	gr.rotation.y = atan2(m.x - gr.position.x, m.z - gr.position.z)
	k["insaF"] = float(k.get("insaF", randf() * 6)) + dt * (3.2 if kurekci else 4.2)
	var f := sin(float(k.insaF))
	k.bL.rotation.x = 0.0; k.bR.rotation.x = 0.0
	if kurekci:
		k.ust.rotation.x = 0.35 + max(0.0, f) * 0.35; k.kR.rotation.x = -0.9 - max(0.0, -f) * 0.6; k.kL.rotation.x = -0.8 - max(0.0, -f) * 0.4
	else:
		k.ust.rotation.x = 0.1 + max(0.0, -f) * 0.3; k.kR.rotation.x = -2.7 + (f + 1) * 0.9; k.kL.rotation.x = k.kR.rotation.x * 0.8
func koylu_adim(dt: float):
	insa_isci.clear()
	sahne_adim(dt); gelen_adim(dt); yangin_adim(dt); cop_adim(dt); ozel_gorsel_adim(dt); cenaze_adim(dt); calgici_adim(); lokmaci_adim(); leylek_adim(dt); devril_adim(dt); ocakci_adim(dt); satici_adim(); sus_adim(dt); fen_adim(dt); nakliye_adim(dt); imar_adim(dt)
	_kamp_kul = false
	for k in koyluler:
		if etkinlik_koylu(k, dt): continue
		if sahne_koylu(k, dt): continue
		if k.get("insaB") != null:
			if k.get("od") != null: oduncu_birak(k)
			insaat_adim(k, dt); continue
		if izin_koylu(k, dt): continue
		if kahve_hamam_koylu(k, dt): continue
		if meydan_koylu(k, dt): continue
		var isb = k.get("isB")
		if hayat_koylu(k, dt): continue
		if isb != null and isb["tip"] == "oduncu": oduncu_adim(k, dt, isb); continue
		if k.get("od") != null: oduncu_adim(k, dt); continue
		if isb != null and isb["tip"] != "tarla": is_adim(k, dt); continue
		if cop_koylu(k, dt): continue
		var gr: Node3D = k.gr
		var fark: Vector3 = k.hedef - gr.position; fark.y = 0
		if k.bekle > 0:
			k.bekle -= dt
			for u in [k.bL, k.bR, k.kL, k.kR]: u.rotation.x = lerp(u.rotation.x, 0.0, dt * 6)
			continue
		if fark.length() < 0.04:
			var l: Array = _yol_komsu.get(k.karo, [])
			if randf() < (0.5 if "--hayattest" in OS.get_cmdline_user_args() else 0.05) and hayat_sec(k): continue
			if l.is_empty() or randf() < 0.08: k.bekle = randf_range(1, 4); continue
			var j: int = l[randi() % l.size()]; k.karo = j
			k.hedef = Vector3(j % WN + 0.5 - YARI + randf_range(-0.22, 0.22), 0, j / WN + 0.5 - YARI + randf_range(-0.22, 0.22))
			continue
		gr.position += fark.normalized() * min(fark.length(), k.hiz * dt)
		gr.rotation.y = lerp_angle(gr.rotation.y, atan2(fark.x, fark.z), dt * 8)
		k.faz += dt * 9.0
		var sl := sin(k.faz) * 0.5
		k.bL.rotation.x = sl; k.bR.rotation.x = -sl; k.kL.rotation.x = -sl * 0.8; k.kR.rotation.x = sl * 0.8
	if not _kamp_kul and kamp_g != null and kamp_g.visible: kamp_g.visible = false

var orman_kok: Node3D
func orman_yenile():
	if orman_kok: orman_kok.queue_free()
	web_orman(arazi_t)
# --- dört mevsim ve hava: web mevsim()/hava()/mevsimAdim — her mevsim 2 oyun günü; kış karlı, güz sararmış
const MEVSIM := [["İlkbahar", "bahar"], ["Yaz", "yaz"], ["Sonbahar", "guz"], ["Kış", "kis"]]
var cim_mt: StandardMaterial3D
var cim_renk := Color.WHITE
var yaprak_mt := {}
const YAPRAK_K := 0.5   # malzeme -> asıl renk
func mevsim() -> Dictionary:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--mevsim="):
			var j := int(a.substr(9)); var w2 := [0.0, 0.0, 0.0, 0.0]; w2[j] = 1.0
			return {"i": j, "ad": MEVSIM[j][0], "kis": w2[3], "guz": w2[2], "bahar": w2[0]}
	var t := (simdi_ms() / 1000.0 / GUN_SN_W) / 2.0; var i := int(floorf(t)) % 4; var f: float = t - floorf(t)
	var g: float = max(0.0, (f - 0.85) / 0.15); var w := [0.0, 0.0, 0.0, 0.0]; w[i] += 1.0 - g; w[(i + 1) % 4] += g
	return {"i": i, "ad": MEVSIM[i][0], "kis": w[3], "guz": w[2], "bahar": w[0]}
func gun_no() -> int: return int(floor(((simdi_ms() / 1000.0) + 9 * GUN_SN_W / 24.0) / GUN_SN_W))
func hava():
	var m := mevsim(); var saat_no := int(floor(simdi_ms() / 1000.0 / (GUN_SN_W / 24.0)))
	if int(m["i"]) == 1 and rnd(gun_no(), 31) < 0.5: return "kuraklik"
	if int(m["i"]) == 2 and rnd(saat_no, 11) < 0.2: return "firtina"
	return null
func kuyu_var() -> bool: return bina_var("kuyu")
var _yagis: MultiMeshInstance3D
var _yagis_poz := []
const KAR_N := 700
func mevsim_adim():
	var m := mevsim(); var kis: float = m["kis"]; var guz: float = m["guz"]
	if kayit_v.get("sonMevsim") != m["i"]:
		if kayit_v.get("sonMevsim") != null:
			bildir("%s geldi!%s" % [m["ad"], [" Karlar eridi, doğa yeşeriyor.", " Hasat zamanı.", " Yapraklar sararıyor.", " Kar yağıyor; açık tarlalar yavaş büyür, sera kur."][int(m["i"])]])
		kayit_v["sonMevsim"] = m["i"]
	var hv = hava()
	if hv != kayit_v.get("sonHava"):
		if hv == "kuraklik": bildir("☀️🔥 Kuraklık! Bugün yağmur yok, toprak susuz." + (" Neyse ki köyün kuyusu var." if kuyu_var() else " Kuyu kurmazsan tarlalar yavaş büyür."))
		kayit_v["sonHava"] = hv
	var gece := gece_oran()
	if cim_mt:
		var c := cim_renk.lerp(Color(0.62, 0.66, 0.88), kis).lerp(Color.html("#e0b070") * cim_renk * 1.6, guz * 0.6)  # kışın web gibi: zemin rengi 0.42-0.46 (doğrusal) ile kısılır, kar parlaması emission'dan
		if hv == "kuraklik": c = c.lerp(Color.html("#d8b060") * 0.7, 0.45)
		cim_mt.albedo_color = c
		cim_mt.emission_enabled = kis > 0.01; cim_mt.emission = Color.html("#dfe6ec"); cim_mt.emission_energy_multiplier = kis * 0.46 * (1.0 - gece * 0.85)
	for hx in _malz:
		if TIPMAP.get(hx, "") == "kiremit":
			var km: StandardMaterial3D = _malz[hx]
			if not km.has_meta("kar"): km.set_meta("kar", true)
			km.emission_enabled = kis > 0.01 or km.emission_enabled; km.emission = Color.html("#dfe6ec"); km.emission_energy_multiplier = kis * 0.35 * (1.0 - gece * 0.85)
			if not km.has_meta("asil"): km.set_meta("asil", km.albedo_color)
			km.albedo_color = (km.get_meta("asil") as Color).lerp(Color(0.9, 0.92, 0.95), kis * 0.85)  # çatılar karla örtülür
	for mt in yaprak_mt:
		var a: Color = yaprak_mt[mt]
		mt.metallic_specular = 0.15  # parlama koyu yaprağı griye çekmesin (web yaprakları mat)
		# web MAT_I.yaprak: kışın renk (0.4,0.42,0.44) ile karartılır, üstüne kar ışıması — soluk gri-beyaz ağaçlar
		# web'de yaprak rengi çarpandır (doğrusal uzayda): sonbaharda yeşil × turuncu = koyu zeytin-kahve; yazın da web ağaçları daha koyu
		var koyu := Color(a.r * YAPRAK_K, a.g * YAPRAK_K, a.b * YAPRAK_K * 0.5, a.a)
		var carp := Color.WHITE.lerp(Color.html("#ff9a3c").srgb_to_linear(), guz)
		var guzc := (koyu.srgb_to_linear() * carp).linear_to_srgb(); guzc.a = a.a
		mt.albedo_color = guzc.lerp(a * Color(0.4, 0.42, 0.44), kis)
		mt.emission_enabled = kis > 0.01; mt.emission = Color.html("#dfe6ec"); mt.emission_energy_multiplier = kis * 0.85 * (1.0 - gece * 0.6)
	get_tree().call_group("kar_alti", "set_visible", kis < 0.5)
	var saat_no := int(floor(simdi_ms() / 1000.0 / (GUN_SN_W / 24.0)))
	yagis_tur = "kar" if kis > 0.5 else ("yagmur" if (hv == "firtina" or ((float(m["bahar"]) > 0.5 or guz > 0.5) and rnd(saat_no, 7) < 0.3)) else "")
	firtina = hv == "firtina"
var yagis_tur := ""
var firtina := false
func gece_oran() -> float:
	var h := oyun_saati(); var f := (h - 5.0) / 15.5; var yuk := sin(PI * f)
	return 1.0 - (smoothstep(-0.18, 0.22, yuk) if (h > 2.5 and h < 22.5) else 0.0)
func yagis_adim(dt: float):
	if yagis_tur == "":
		if _yagis: _yagis.visible = false
		return
	if _yagis == null:
		var q := QuadMesh.new(); q.size = Vector2(0.035, 0.035)
		var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mt.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED; mt.billboard_keep_scale = true; mt.cull_mode = BaseMaterial3D.CULL_DISABLED
		q.material = mt
		var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = q; mm.instance_count = KAR_N
		_yagis = MultiMeshInstance3D.new(); _yagis.multimesh = mm; _yagis.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(_yagis)
		for k in KAR_N: _yagis_poz.append(Vector3(randf_range(-8, 8), randf() * 7, randf_range(-8, 8)))
	_yagis.visible = true
	var yag := yagis_tur == "yagmur"
	var mt2: StandardMaterial3D = (_yagis.multimesh.mesh as QuadMesh).material
	mt2.albedo_color = Color(0.72, 0.78, 0.85, 0.7 if firtina else 0.45) if yag else Color(1, 1, 1, 0.85)
	var sc := Vector3(0.5, 6, 1) if yag else Vector3.ONE; var hiz := (10.0 if firtina else 7.0) if yag else 0.6
	var tt := Time.get_ticks_msec() / 1000.0
	for k in KAR_N:
		var p: Vector3 = _yagis_poz[k]; p.y -= hiz * dt
		if not yag: p.x += sin(tt + k) * dt * 0.15
		elif firtina: p.x += dt * 4
		if p.y < 0: p = Vector3(randf_range(-8, 8), p.y + 7, randf_range(-8, 8))
		_yagis_poz[k] = p
		_yagis.multimesh.set_instance_transform(k, Transform3D(Basis().scaled(sc), Vector3(hedef.x + p.x, p.y, hedef.z + p.z)))
const TUTAM_RENK := [Color("#6f8f35"), Color("#7e9a3e"), Color("#8ea248"), Color("#668631")]
const CICEK_RENK := [Color("#f2efe6"), Color("#e6c74a"), Color("#b8485a"), Color("#8a6fb0")]
const CALI_RENK := [Color("#4a6a2c"), Color("#56782f")]
var _cim_mesh: Array = []
func cim_meshleri() -> Array:
	if not _cim_mesh.is_empty(): return _cim_mesh
	# web cimTutamGeo: dokuz ince yaprak
	var st := SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in 9:
		var a := i / 9.0 * TAU + i * 1.7; var r := 0.015 + (i % 3) * 0.018
		var x := cos(a) * r; var z := sin(a) * r; var h := 0.08 + ((i * 37) % 5) * 0.014; var w := 0.011
		var ta := a + PI / 2; var dx := cos(ta) * w; var dz := sin(ta) * w; var lx := cos(a) * 0.04; var lz := sin(a) * 0.04
		for v in [Vector3(x - dx, 0, z - dz), Vector3(x + dx, 0, z + dz), Vector3(x + lx, h, z + lz)]: st.set_normal(Vector3.UP); st.add_vertex(v)
	var tut := st.commit()
	var cic := SphereMesh.new(); cic.radius = 0.02; cic.height = 0.04; cic.radial_segments = 6; cic.rings = 3
	var cal := SphereMesh.new(); cal.radius = 0.13; cal.height = 0.22; cal.radial_segments = 8; cal.rings = 4
	for m in [tut, cic, cal]:
		var mt := StandardMaterial3D.new(); mt.vertex_color_use_as_albedo = true; mt.roughness = 0.95
		if m == tut: mt.cull_mode = BaseMaterial3D.CULL_DISABLED
		if m == cal: yaprak_mt[mt] = Color.WHITE  # çalılar mevsimle sararır/karlanır
		if m is ArrayMesh: m.surface_set_material(0, mt)
		else: m.set_material(mt)
	_cim_mesh = [tut, cic, cal]; return _cim_mesh
var cim_ekle: Array = []
func web_orman(t: Array):
	orman_kok = Node3D.new(); add_child(orman_kok); cim_ekle = []
	# web araziKur ile aynı: t=2 orman karosunda 2-3 ağaç (yarısı çam), t=3 kayalık
	var liste := {"cam": [], "mese": [], "kaya": []}
	for z in WN:
		for x in WN:
			var i := z * WN + x; var k := int(t[i])
			var px := x + 0.5 - YARI; var pz := z + 0.5 - YARI
			if k == 2:
				var n := 2 + int(floor(rnd(i, 5) * 1.99))
				for k2 in n:
					var ox := (rnd(i, 10 + k2) - 0.5) * (0.55 if n > 1 else 0.2); var oz := (rnd(i, 20 + k2) - 0.5) * (0.55 if n > 1 else 0.2)
					var sc := (0.8 if n > 1 else 1.05) * (0.8 + rnd(i, 30 + k2) * 0.45)
					var bz := Basis.from_euler(Vector3((rnd(i, 45 + k2) - 0.5) * 0.08, rnd(i, 40 + k2) * TAU, (rnd(i, 46 + k2) - 0.5) * 0.08)).scaled(Vector3(sc, sc * (0.9 + rnd(i, 47 + k2) * 0.25), sc))
					liste["cam" if rnd(i, 50 + k2) < 0.5 else "mese"].append(Transform3D(bz, Vector3(px + ox, yatak_y(px + ox, pz + oz), pz + oz)))
			elif k == 5:
				var h0 := yerY(px, pz)
				if h0 < 2.4 and rnd(i, 610) < 0.3:
					var sc := 0.75 + rnd(i, 611) * 0.4; var ox := (rnd(i, 612) - 0.5) * 0.5; var oz := (rnd(i, 613) - 0.5) * 0.5
					liste["cam"].append(Transform3D(Basis(Vector3.UP, rnd(i, 614) * TAU).scaled(Vector3.ONE * sc), Vector3(px + ox, yerY(px + ox, pz + oz) - 0.05, pz + oz)))
				elif rnd(i, 620) < 0.35:
					var sc := 0.9 + rnd(i, 621) * 1.1; var ox := (rnd(i, 622) - 0.5) * 0.6; var oz := (rnd(i, 623) - 0.5) * 0.6
					liste["kaya"].append(Transform3D(Basis.from_euler(Vector3(rnd(i, 624) * 0.6, rnd(i, 625) * 6, 0)).scaled(Vector3(sc, sc * 0.7, sc)), Vector3(px + ox, yerY(px + ox, pz + oz) + 0.02, pz + oz)))
			elif k == 1 and not karo_bina.has(i) and not yol_serit.has(i) and not irmak_bant_k.has(i):
				# web araziKur: çimende ot tutamları, ara sıra kır çiçeği ve koyu çalı
				for k2 in 3:
					if rnd(i, 100 + k2) < 0.2: continue
					var s := 0.8 + rnd(i, 110 + k2) * 0.7
					cim_ekle.append([Transform3D(Basis(Vector3.UP, rnd(i, 120 + k2) * TAU).scaled(Vector3.ONE * s), Vector3(px + (rnd(i, 130 + k2) - 0.5) * 0.9, 0, pz + (rnd(i, 140 + k2) - 0.5) * 0.9)), TUTAM_RENK[k2 % 4], 0])
				if rnd(i, 70) < 0.14:
					for k2 in 3: cim_ekle.append([Transform3D(Basis(), Vector3(px + (rnd(i, 80 + k2) - 0.5) * 0.8, 0.07, pz + (rnd(i, 90 + k2) - 0.5) * 0.8)), CICEK_RENK[int(floor(rnd(i, 95 + k2) * 4))], 1])
				if rnd(i, 71) < 0.1:
					var s := 0.8 + rnd(i, 72) * 0.6
					cim_ekle.append([Transform3D(Basis().scaled(Vector3(s, s * 0.85, s)), Vector3(px + (rnd(i, 73) - 0.5) * 0.6, 0.06, pz + (rnd(i, 74) - 0.5) * 0.6)), CALI_RENK[int(floor(rnd(i, 75) * 2))], 2])
			elif k == 3:
				var n := 1 + int(floor(rnd(i, 5) * 2.5))
				for k2 in n:
					var sc := (0.8 if n > 1 else 1.25) * (0.8 + rnd(i, 30 + k2) * 0.5)
					var bz := Basis.from_euler(Vector3(rnd(i, 41 + k2) * 0.5, rnd(i, 42 + k2) * 6, 0)).scaled(Vector3(sc, sc * 0.75, sc))
					liste["kaya"].append(Transform3D(bz, Vector3(px + (rnd(i, 10 + k2) - 0.5) * 0.5, 0.05 * sc, pz + (rnd(i, 20 + k2) - 0.5) * 0.5)))
	# telefon için: harita parçalara bölünür (görünmeyen parça çizilmez), uzaktakiler az üçgenli ağaçla
	const PARCA := 14; const YAKIN := 16.0
	for ad in liste:
		var l: Array = liste[ad]; if l.is_empty(): continue
		var hi: Mesh = dogal_mesh(ad); var lo: Mesh = az_ucgen(hi)
		# yaprak malzemeleri (yeşil baskın) mevsimle renk değiştirir
		for si in hi.get_surface_count():
			var sm = hi.surface_get_material(si)
			if sm is StandardMaterial3D:
				var c: Color = sm.albedo_color
				if c.g > c.r and c.g > c.b and not yaprak_mt.has(sm): yaprak_mt[sm] = c
		var gr := {}
		for tr in l:
			var k := Vector2i(int(floor((tr.origin.x + YARI) / PARCA)), int(floor((tr.origin.z + YARI) / PARCA)))
			if not gr.has(k): gr[k] = []
			gr[k].append(tr)
		for k in gr:
			var p: Array = gr[k]
			# not: Compatibility'de visibility_range parçaları yanlış gizliyordu (ağaçlar kayboldu); tek seviye
			for seviye in 1:
				var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = hi; mm.instance_count = p.size()
				for j in p.size(): mm.set_instance_transform(j, p[j])
				var mmi := MultiMeshInstance3D.new(); mmi.multimesh = mm
				orman_kok.add_child(mmi)
	var cm := cim_meshleri(); var cgr := {}
	for e in cim_ekle:
		var tr: Transform3D = e[0]; var key := Vector3i(int(floor((tr.origin.x + YARI) / PARCA)), int(floor((tr.origin.z + YARI) / PARCA)), int(e[2]))
		if not cgr.has(key): cgr[key] = []
		cgr[key].append(e)
	for key in cgr:
		var p: Array = cgr[key]
		var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.use_colors = true; mm.mesh = cm[key.z]; mm.instance_count = p.size()
		for j in p.size(): mm.set_instance_transform(j, p[j][0]); mm.set_instance_color(j, p[j][1])
		var mmi := MultiMeshInstance3D.new(); mmi.multimesh = mm; mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF if key.z != 2 else GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		if key.z != 2: mmi.add_to_group("kar_alti")  # ot ve çiçek kışın karın altında kalır
		orman_kok.add_child(mmi)
	cim_ekle = []

var bina_dugum := {}  # bina id -> {kok, s, olcek}
func bina_koy_dunya(ad: String, poz: Vector3, rot: int, id := 0):
	cati_sec = int(floor(rnd(id, 3) * CATI.size()))
	var s := sahne_yukle(ad); if s == null: return
	var kok := Node3D.new(); kok.add_child(s); add_child(kok)
	s.scale = Vector3.ONE * float(OLCEK.get(ad, 1.0))
	if id > 0: bina_dugum[id] = {"kok": kok, "s": s, "o": float(OLCEK.get(ad, 1.0)), "ad": ad}
	kok.position = poz; kok.rotation.y = rot * PI / 2
	if id > 0: parca_ekle(id, poz)
	for m in s.find_children("*", "MeshInstance3D", true, false): m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON

var _birlesik := {}
func birlestir(s: Node3D):
	# modeldeki parçaları malzemeye göre tek ağda topla: görünüm aynı, çizim çağrısı az
	var eski := s.find_children("*", "MeshInstance3D", true, false)
	if eski.size() < 2: return
	var gruplar := {}; var mats := {}
	for mi in eski:
		var me: Mesh = mi.mesh; if me == null: continue
		var tr: Transform3D = Transform3D.IDENTITY; var n: Node = mi
		while n != s and n != null:
			tr = (n as Node3D).transform * tr; n = n.get_parent()
		for i in me.get_surface_count():
			var mt: Material = mi.get_surface_override_material(i)
			if mt == null: mt = me.surface_get_material(i)
			var k := mt.get_instance_id() if mt else 0
			if not gruplar.has(k):
				var st := SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES); gruplar[k] = st; mats[k] = mt
			gruplar[k].append_from(me, i, tr)
	for mi in eski: mi.get_parent().remove_child(mi); mi.free()
	for k in gruplar:
		var yeni := MeshInstance3D.new(); yeni.mesh = gruplar[k].commit(); if mats[k]: yeni.material_override = mats[k]
		s.add_child(yeni)

func zemin_kur():
	# çim: hafif dalgalı renkli büyük düzlem + toprak yollar
	var m := MeshInstance3D.new(); var pm := PlaneMesh.new(); pm.size = Vector2(N * 3, N * 3); m.mesh = pm
	var mt := StandardMaterial3D.new(); mt.roughness = 1.0
	mt.albedo_texture = load("res://doku/cim.png"); mt.uv1_triplanar = true; mt.uv1_world_triplanar = true; mt.uv1_scale = Vector3.ONE * 0.22
	var cc := Color.html("#7b9443"); mt.albedo_color = Color(cc.r * 0.84, cc.g * 0.86, cc.b * 0.55)
	m.material_override = mt
	m.position = Vector3(N / 2.0, 0, N / 2.0); add_child(m)
	var yol := StandardMaterial3D.new(); yol.roughness = 1.0; yol.albedo_texture = load("res://doku/toprak.png"); yol.uv1_triplanar = true; yol.uv1_world_triplanar = true; yol.uv1_scale = Vector3.ONE * 1.2
	var tc := Color.html("#9b8a72"); yol.albedo_color = Color(tc.r * 1.2, tc.g * 1.1, tc.b * 1.0)
	for s in [[Vector3(12, 0.01, 12), Vector3(14, 0.02, 1)], [Vector3(12.5, 0.011, 9), Vector3(1, 0.02, 8)], [Vector3(10, 0.012, 9), Vector3(10, 0.02, 1)]]:
		var y := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = s[1]; y.mesh = bm; y.material_override = yol; y.position = s[0]; add_child(y)

var _onbellek := {}
func sahne_yukle(ad: String) -> Node3D:
	if not _onbellek.has(ad):
		var doc := GLTFDocument.new(); var st := GLTFState.new()
		if doc.append_from_file("res://modeller/%s.glb" % ad, st) != OK: return null
		_onbellek[ad] = [doc, st]
	var c = _onbellek[ad]
	if _dis_ornek.has(ad): return (_dis_ornek[ad] as Node3D).duplicate()
	var _a0 := Time.get_ticks_usec()
	var sh: Node3D = c[0].generate_scene(c[1])
	if _perf_yuk: _yk["gen"] = int(_yk.get("gen", 0)) + Time.get_ticks_usec() - _a0
	# kullanıcının gönderdiği modeller kendi malzemeleriyle, bozmadan
	if ad in DIS_MODEL:
		# birleştirilmiş ağ bir kez hazırlanır, sonraki hayvanlar onu paylaşır (yüklemede yüzlerce hayvan için tekrar birleştirmiyoruz; model aynı)
		birlestir(sh); _dis_ornek[ad] = sh.duplicate(); return sh
	var _a1 := Time.get_ticks_usec()
	if not ad in ["inek", "cam", "mese", "cali", "kaya"]: duz_golge(sh)
	var _a2 := Time.get_ticks_usec()
	renk_uygula(sh)
	if _perf_yuk: _yk["duz"] = int(_yk.get("duz", 0)) + _a2 - _a1; _yk["renk"] = int(_yk.get("renk", 0)) + Time.get_ticks_usec() - _a2
	return sh

var _malz := {}
var _dis_ornek := {}
var _doku := {}
func malz_yap(hx: String) -> StandardMaterial3D:
	# web oyunundaki gibi: renge göre doku türü (sıva, taş, ahşap, kiremit…), üç yönlü (triplanar) doku
	var t: String = TIPMAP.get(hx.to_lower(), "duz")
	var d: Array = TRI.get(t, ["", 1.0, 0.85, 1.35])
	var mt := StandardMaterial3D.new()
	var c := Color.html("#" + hx)
	mt.roughness = d[2]
	if d[0] != "":
		if not _doku.has(d[0]): _doku[d[0]] = load("res://doku/%s.png" % d[0])
		mt.albedo_texture = _doku[d[0]]
		mt.uv1_triplanar = true; mt.uv1_scale = Vector3.ONE * float(d[1])
		var pk: float = min(float(d[3]), 1.0); c = Color(c.r * pk, c.g * pk, c.b * pk)
	if t == "toprak": c = Color(c.r * 1.12, c.g * 0.78, c.b * 0.5)  # web'deki gibi kızılımsı toprak
	mt.albedo_color = c
	if t == "cam": mt.metallic = 0.3; mt.roughness = 0.12
	return mt
var cati_sec := 0
var _duz := {}
func duz_golge(n: Node):
	# web'deki gibi binalarda keskin (düz) yüz gölgelendirmesi
	for m in n.find_children("*", "MeshInstance3D", true, false):
		var me: Mesh = m.mesh
		if me == null: continue
		if _duz.has(me): m.mesh = _duz[me]; continue
		var _dm := Time.get_ticks_usec()
		var yeni := ArrayMesh.new()
		for i in me.get_surface_count():
			var st := SurfaceTool.new(); st.create_from(me, i); st.deindex(); st.generate_normals()
			st.set_material(me.surface_get_material(i)); st.commit(yeni)
		_duz[me] = yeni; m.mesh = yeni
		if _perf_yuk: _yk["duzyeni"] = int(_yk.get("duzyeni", 0)) + Time.get_ticks_usec() - _dm

func renk_uygula(n: Node):
	# Blender modellerinde renk, malzeme adında saklı: K_rrggbb
	for m in n.find_children("*", "MeshInstance3D", true, false):
		var me: Mesh = m.mesh
		if me == null: continue
		for i in me.get_surface_count():
			var eski: Material = me.surface_get_material(i)
			var ad: String = eski.resource_name if eski else ""
			var p := ad.find("K_")
			var hx := ""
			if p >= 0 and ad.length() >= p + 8: hx = ad.substr(p + 2, 6)
			else:
				var temiz := ad.split(".")[0]
				hx = MALZEME.get(temiz, "#b0a898")
				if hx == "KIREMIT": hx = CATI[cati_sec]
				hx = hx.trim_prefix("#")
			if not _malz.has(hx): _malz[hx] = malz_yap(hx)
			m.set_surface_override_material(i, _malz[hx])

func aabb_bul(n: Node) -> AABB:
	var a := AABB(); var ilk := true
	for m in n.find_children("*", "MeshInstance3D", true, false):
		var b: AABB = m.global_transform * m.get_aabb() if m.is_inside_tree() else m.transform * m.get_aabb()
		if ilk: a = b; ilk = false
		else: a = a.merge(b)
	return a

func model_koy(ad: String, poz: Vector3, olcek: float, don := 0.0) -> Node3D:
	var s := sahne_yukle(ad); if s == null: return null
	var kok := Node3D.new(); kok.add_child(s); add_child(kok)
	kok.position = poz; kok.rotation.y = don; kok.scale = Vector3.ONE * olcek
	for m in s.find_children("*", "MeshInstance3D", true, false): m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	return kok

func bina_koy(ad: String, x: int, z: int, boy: int, rot: int):
	cati_sec = (x * 7 + z * 3) % CATI.size()
	var s := sahne_yukle(ad); if s == null: return
	var kok := Node3D.new(); kok.add_child(s); add_child(kok)
	s.scale = Vector3.ONE * float(OLCEK.get(ad, 1.0))
	kok.position = Vector3(x + boy / 2.0, 0, z + boy / 2.0); kok.rotation.y = rot * PI / 2
	for m in s.find_children("*", "MeshInstance3D", true, false): m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON

func az_ucgen(me: Mesh) -> Mesh:
	# Godot'nun LOD üreticisiyle sadeleştirilmiş kopya (uzak ağaçlar için); olmazsa aynısı
	var im := ImporterMesh.new()
	for i in me.get_surface_count():
		var ar: Array = me.surface_get_arrays(i)
		if ar[Mesh.ARRAY_INDEX] == null: return me
		im.add_surface(Mesh.PRIMITIVE_TRIANGLES, ar, [], {}, me.surface_get_material(i))
	im.generate_lods(60, 25, [])
	var cik := ArrayMesh.new()
	for i in im.get_surface_count():
		var ar: Array = im.get_surface_arrays(i); var n := im.get_surface_lod_count(i)
		if n > 0: ar[Mesh.ARRAY_INDEX] = im.get_surface_lod_indices(i, min(n - 1, 1))
		cik.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, ar); cik.surface_set_material(i, im.get_surface_material(i))
	return cik
func dogal_mesh(ad: String) -> Mesh:
	# GLB'deki tek nesnenin ağını al, malzeme adındaki rengi yüzeylere işle (MultiMesh için)
	var sh := sahne_yukle(ad)
	var mi: MeshInstance3D = sh.find_children("*", "MeshInstance3D", true, false)[0]
	var me: ArrayMesh = mi.mesh.duplicate()
	for i in me.get_surface_count():
		var o: Material = mi.get_surface_override_material(i)
		if o: me.surface_set_material(i, o)
	sh.free()
	return me

func dolu_mu(x: float, z: float) -> bool:
	for b in BINALAR:
		if x > b[1] - 0.3 and x < b[1] + b[3] + 0.3 and z > b[2] - 0.3 and z < b[2] + b[3] + 0.3: return true
	if abs(z - 12.0) < 0.8 and x > 4.5 and x < 19.5: return true
	if abs(x - 12.5) < 0.8 and z > 4.5 and z < 13.5: return true
	if abs(z - 9.0) < 0.8 and x > 4.5 and x < 15.5: return true
	return false

func doga_kur():
	var rng := RandomNumberGenerator.new(); rng.seed = 42
	var turler := [["cam", 140, 0.6, 1.05], ["mese", 90, 0.55, 0.9], ["cali", 160, 0.6, 1.1], ["kaya", 70, 0.5, 1.2]]
	for t in turler:
		var konumlar := []
		var deneme := 0
		while konumlar.size() < t[1] and deneme < 5000:
			deneme += 1
			var x := rng.randf_range(-14, N + 14); var z := rng.randf_range(-14, N + 14)
			var ic := x > 2 and x < N - 2 and z > 2 and z < N - 2
			# köyün içinde seyrek, çevresinde sık orman
			if ic and (rng.randf() < 0.85 or dolu_mu(x, z)): continue
			konumlar.append(Vector3(x, 0, z))
		var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = dogal_mesh(t[0]); mm.instance_count = konumlar.size()
		for i in konumlar.size():
			var o: float = rng.randf_range(t[2], t[3])
			var tr := Transform3D(Basis(Vector3.UP, rng.randf() * TAU).scaled(Vector3(o, o * rng.randf_range(0.9, 1.15), o)), konumlar[i])
			mm.set_instance_transform(i, tr)
		var mmi := MultiMeshInstance3D.new(); mmi.multimesh = mm; mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON; add_child(mmi)

func inek_koy(n: int):
	for i in n:
		var k := model_koy("inek", Vector3(6.7 + randf() * 0.5, 0, 7.3 + randf() * 0.3), 1.0, randf() * TAU)
		if k: inekler.append({"d": k, "hedef": k.position, "bekle": randf() * 3})

var ust_etiket: Label
var bilgi_panel: PanelContainer
var bilgi_kaydir: ScrollContainer
var bilgi_baslik: Label
var bilgi_yazi: Label
var BINA_BILGI := {}
var karo_bina := {}   # karo indeksi -> bina sözlüğü (dokunma için)
var kayit_v := {}
var arazi_t: Array = []

func noktali(n: int) -> String:
	var s := str(n); var o := ""
	while s.length() > 3: o = "." + s.substr(s.length() - 3) + o; s = s.substr(0, s.length() - 3)
	return s + o

func bicim(v: float) -> String:
	# web bicim (üst çubuk kaynakları): 10.000 ve üstü "2754b", 1.000–9.999 "5.4b", altı düz
	if v >= 10000: return "%db" % int(round(v / 1000.0))
	if v >= 1000: return "%.1fb" % (v / 1000.0)
	return str(int(floor(v)))
func kisalt(n: float) -> String:
	if n >= 1e6: return "%.1fm" % (n / 1e6)
	if n >= 1e4: return str(int(n / 1000)) + "b"
	return str(int(n))

func kutu_stil(renk: Color, yaricap := 18) -> StyleBoxFlat:
	var st := StyleBoxFlat.new(); st.bg_color = renk; st.set_corner_radius_all(yaricap)
	st.content_margin_left = 18; st.content_margin_right = 18; st.content_margin_top = 10; st.content_margin_bottom = 10
	return st

func arayuz_kur():
	BINA_BILGI = JSON.parse_string(FileAccess.get_file_as_string("res://bina.json"))
	VERI = JSON.parse_string(FileAccess.get_file_as_string("res://urun.json"))
	var cl := CanvasLayer.new(); add_child(cl)
	_balon_kat = Control.new(); _balon_kat.set_anchors_preset(Control.PRESET_FULL_RECT); _balon_kat.mouse_filter = Control.MOUSE_FILTER_IGNORE; cl.add_child(_balon_kat)
	# üst panel: köy adı, nüfus, kaynaklar
	# web'deki gibi: seviye rozeti + ad/nüfus, altında ikonlu kaynak kutucukları, sağda saat
	var ustv := VBoxContainer.new(); ustv.position = Vector2(14, 14); ustv.add_theme_constant_override("separation", 8); cl.add_child(ustv)
	var r1 := HBoxContainer.new(); r1.add_theme_constant_override("separation", 8); ustv.add_child(r1)
	var rz := PanelContainer.new(); var rs := kutu_stil(Color(0.96, 0.77, 0.26), 30); rs.border_color = Color(0.35, 0.24, 0.05); rs.set_border_width_all(4); rs.content_margin_left = 14; rs.content_margin_right = 14; rs.content_margin_top = 4; rs.content_margin_bottom = 4
	rz.add_theme_stylebox_override("panel", rs); r1.add_child(rz)
	ust_lv = Label.new(); ust_lv.add_theme_font_size_override("font_size", 30); ust_lv.add_theme_color_override("font_color", Color(0.25, 0.16, 0.04)); rz.add_child(ust_lv)
	var p := PanelContainer.new(); p.add_theme_stylebox_override("panel", cip_stil()); r1.add_child(p)
	var pv := VBoxContainer.new(); pv.add_theme_constant_override("separation", 2); p.add_child(pv)
	ust_etiket = Label.new(); ust_etiket.add_theme_font_size_override("font_size", 27); ust_etiket.add_theme_color_override("font_color", Color(1, 0.96, 0.88)); pv.add_child(ust_etiket)
	# web'deki gibi adın altında seviye ilerleme çubuğu
	ust_xp = ProgressBar.new(); ust_xp.show_percentage = false; ust_xp.custom_minimum_size = Vector2(0, 8); ust_xp.max_value = 1.0
	var xb := StyleBoxFlat.new(); xb.bg_color = Color(0, 0, 0, 0.35); xb.set_corner_radius_all(4); ust_xp.add_theme_stylebox_override("background", xb)
	var xf := StyleBoxFlat.new(); xf.bg_color = Color(0.96, 0.77, 0.26); xf.set_corner_radius_all(4); ust_xp.add_theme_stylebox_override("fill", xf); pv.add_child(ust_xp)
	p.mouse_filter = Control.MOUSE_FILTER_STOP; p.gui_input.connect(func(o): if (o is InputEventMouseButton and o.pressed) or (o is InputEventScreenTouch and o.pressed): hedef_ac())
	var r2 := HBoxContainer.new(); r2.add_theme_constant_override("separation", 8); ustv.add_child(r2)
	ust_cip["altin"] = cip_yap(r1, "altin")
	for k in ["odun", "tas", "nufus"]: ust_cip[k] = cip_yap(r2, k)
	var r3 := HBoxContainer.new(); ustv.add_child(r3); ust_cip["ambar"] = cip_yap(r3, "ambar")
	var sp := PanelContainer.new(); sp.add_theme_stylebox_override("panel", cip_stil()); sp.set_anchors_preset(Control.PRESET_TOP_RIGHT); sp.offset_left = -190; sp.offset_right = -14; sp.grow_horizontal = Control.GROW_DIRECTION_BEGIN; sp.offset_top = 92; cl.add_child(sp)
	var sh := HBoxContainer.new(); sp.add_child(sh)
	ust_mevsim = TextureRect.new(); ust_mevsim.custom_minimum_size = Vector2(36, 36); ust_mevsim.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; ust_mevsim.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; sh.add_child(ust_mevsim)
	ust_ay = TextureRect.new(); ust_ay.custom_minimum_size = Vector2(32, 32); ust_ay.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; ust_ay.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; ust_ay.texture = load("res://ikon/urun/ay.png"); sh.add_child(ust_ay)
	ust_saat = Label.new(); ust_saat.add_theme_font_size_override("font_size", 27); ust_saat.add_theme_color_override("font_color", Color(1, 0.96, 0.88)); sh.add_child(ust_saat)
	# keyif çipi (web mutluCip): dokununca nedenleri gösterir
	ust_keyif = Button.new(); ust_keyif.expand_icon = false; ust_keyif.add_theme_constant_override("icon_max_width", 38); ust_keyif.add_theme_font_size_override("font_size", 25); ust_keyif.add_theme_color_override("font_color", Color(1, 0.96, 0.88))
	var ks := cip_stil(); ust_keyif.add_theme_stylebox_override("normal", ks); ust_keyif.add_theme_stylebox_override("hover", ks); ust_keyif.add_theme_stylebox_override("pressed", ks)
	ust_keyif.set_anchors_preset(Control.PRESET_TOP_RIGHT); ust_keyif.offset_left = -100; ust_keyif.offset_right = -14; ust_keyif.offset_top = 162; ust_keyif.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	ust_keyif.pressed.connect(goc_pencere); cl.add_child(ust_keyif)
	var ab := Button.new(); ab.icon = load("res://ikon/ayar.svg"); ab.expand_icon = true; ab.custom_minimum_size = Vector2(64, 64)
	ab.add_theme_stylebox_override("normal", ks); ab.add_theme_stylebox_override("hover", ks); ab.add_theme_stylebox_override("pressed", ks)
	ab.set_anchors_preset(Control.PRESET_TOP_RIGHT); ab.offset_left = -78; ab.offset_right = -14; ab.offset_top = 14; ab.offset_bottom = 78; ab.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	ab.pressed.connect(ayar_ac); cl.add_child(ab)
	# web'deki 🎯 düğmesi: aşama hedefleri
	var hb := Button.new(); hb.icon = load("res://ikon/hedef.svg"); hb.expand_icon = true; hb.custom_minimum_size = Vector2(64, 64)
	hb.add_theme_stylebox_override("normal", ks); hb.add_theme_stylebox_override("hover", ks); hb.add_theme_stylebox_override("pressed", ks)
	hb.set_anchors_preset(Control.PRESET_TOP_RIGHT); hb.offset_left = -78; hb.offset_right = -14; hb.offset_top = 232; hb.offset_bottom = 296; hb.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	hb.pressed.connect(ortala); cl.add_child(hb)
	# web #toplaBtn: hazır ürün varken görünen 🧺 "hepsini topla" düğmesi, kırmızı sayaç rozeti
	topla_btn = Button.new(); topla_btn.icon = load("res://ikon/urun/erzak.png"); topla_btn.expand_icon = true; topla_btn.custom_minimum_size = Vector2(70, 70)
	var tbs := StyleBoxFlat.new(); tbs.bg_color = Color(70 / 255.0, 48 / 255.0, 16 / 255.0, 0.92); tbs.border_color = Color.html("#d9a63a"); tbs.set_border_width_all(4); tbs.set_corner_radius_all(35)
	tbs.content_margin_left = 14; tbs.content_margin_right = 14; tbs.content_margin_top = 14; tbs.content_margin_bottom = 14; tbs.shadow_color = Color(0, 0, 0, 0.25); tbs.shadow_offset = Vector2(0, 6)
	for st in ["normal", "hover", "pressed", "focus"]: topla_btn.add_theme_stylebox_override(st, tbs)
	topla_btn.set_anchors_preset(Control.PRESET_TOP_RIGHT); topla_btn.offset_left = -86; topla_btn.offset_right = -16; topla_btn.offset_top = 312; topla_btn.offset_bottom = 382; topla_btn.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	topla_btn.visible = false; topla_btn.pressed.connect(func(): if hepsini_topla() == 0: bildir("Toplanacak hazır ürün yok"))
	var tsr := PanelContainer.new(); var tss := StyleBoxFlat.new(); tss.bg_color = Color.html("#e8443a"); tss.border_color = Color.WHITE; tss.set_border_width_all(4); tss.set_corner_radius_all(18); tss.content_margin_left = 8; tss.content_margin_right = 8
	tsr.add_theme_stylebox_override("panel", tss); tsr.position = Vector2(46, -8); tsr.custom_minimum_size = Vector2(36, 36); tsr.mouse_filter = Control.MOUSE_FILTER_IGNORE; topla_btn.add_child(tsr)
	topla_say = Label.new(); topla_say.add_theme_font_size_override("font_size", 22); topla_say.add_theme_color_override("font_color", Color.WHITE); topla_say.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; tsr.add_child(topla_say)
	cl.add_child(topla_btn)
	# web: seviye rozetine (#k_lv) dokununca aşama hedefleri
	for kk in [rz, p]:
		kk.mouse_filter = Control.MOUSE_FILTER_STOP
		kk.gui_input.connect(func(o): if o is InputEventMouseButton and o.pressed and o.button_index == MOUSE_BUTTON_LEFT and _modal == null: ses("tik"); hedef_ac())
	ust_guncelle()
	# alt menü: Siparişler, İNŞA, Ambar (şimdilik görsel)
	var alt := HBoxContainer.new(); alt.set_anchors_preset(Control.PRESET_BOTTOM_WIDE); alt.offset_top = -150; alt.offset_bottom = -30; alt.alignment = BoxContainer.ALIGNMENT_CENTER; alt.add_theme_constant_override("separation", 26); cl.add_child(alt)
	for d in [["Siparişler", "siparis"], ["İNŞA", "insa"], ["Ambar", "ambar"]]:
		# web'deki yuvarlak ahşap düğmeler: ikon üstte, yazı altta
		var buyuk: bool = d[0] == "İNŞA"; var cap := 150 if buyuk else 120
		var bt := Button.new(); bt.text = d[0]; bt.icon = load("res://ikon/%s.svg" % d[1]); bt.expand_icon = true
		bt.vertical_icon_alignment = VERTICAL_ALIGNMENT_TOP; bt.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		bt.custom_minimum_size = Vector2(cap, cap); bt.add_theme_constant_override("icon_max_width", 64 if buyuk else 52)
		bt.add_theme_font_size_override("font_size", 24 if buyuk else 21); bt.add_theme_color_override("font_color", Color(1, 0.95, 0.82)); bt.add_theme_color_override("font_pressed_color", Color(1, 0.95, 0.82)); bt.add_theme_color_override("font_hover_color", Color(1, 0.95, 0.82))
		var sb := kutu_stil(Color(0.62, 0.42, 0.22) if buyuk else Color(0.45, 0.31, 0.19), cap / 2); sb.border_color = Color(0.96, 0.8, 0.45) if buyuk else Color(0.85, 0.7, 0.48); sb.set_border_width_all(5)
		sb.content_margin_top = 18; sb.shadow_color = Color(0, 0, 0, 0.35); sb.shadow_size = 6; sb.shadow_offset = Vector2(0, 4)
		var sb2: StyleBoxFlat = sb.duplicate(); sb2.bg_color = sb.bg_color.darkened(0.15)
		bt.add_theme_stylebox_override("normal", sb); bt.add_theme_stylebox_override("hover", sb); bt.add_theme_stylebox_override("pressed", sb2); bt.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
		var kap := CenterContainer.new(); kap.custom_minimum_size = Vector2(150, 150); kap.add_child(bt); alt.add_child(kap)
		if d[0] == "İNŞA": bt.pressed.connect(insa_ac)
		if d[0] == "Ambar": bt.pressed.connect(ambar_ac)
		if d[0] == "Siparişler":
			bt.pressed.connect(siparis_ac)
			sip_rozet = Label.new(); sip_rozet.add_theme_font_size_override("font_size", 24); sip_rozet.add_theme_color_override("font_color", Color.WHITE)
			var rz2 := kutu_stil(Color(0.85, 0.2, 0.15), 20); rz2.content_margin_left = 10; rz2.content_margin_right = 10; rz2.content_margin_top = 0; rz2.content_margin_bottom = 0
			sip_rozet.add_theme_stylebox_override("normal", rz2); sip_rozet.position = Vector2(cap - 34, -4); sip_rozet.visible = false; bt.add_child(sip_rozet)
	_kok_cl = cl
	yer_panel = HBoxContainer.new(); yer_panel.set_anchors_preset(Control.PRESET_BOTTOM_WIDE); yer_panel.offset_top = -300; yer_panel.offset_bottom = -180; yer_panel.alignment = BoxContainer.ALIGNMENT_CENTER; yer_panel.add_theme_constant_override("separation", 20); yer_panel.visible = false; cl.add_child(yer_panel)
	for d in [["İptal", Color(0.85, 0.35, 0.3)], ["Döndür", Color(0.98, 0.93, 0.82)], ["Yerleştir", Color(0.35, 0.7, 0.35)]]:
		var bt := Button.new(); bt.text = d[0]; bt.custom_minimum_size = Vector2(190, 100); bt.add_theme_font_size_override("font_size", 32)
		var sb := kutu_stil(d[1], 40); bt.add_theme_stylebox_override("normal", sb); bt.add_theme_stylebox_override("hover", sb); bt.add_theme_stylebox_override("pressed", sb)
		bt.add_theme_color_override("font_color", Color(0.2, 0.14, 0.08)); yer_panel.add_child(bt)
		if d[0] == "İptal": bt.pressed.connect(yerlestir_iptal)
		elif d[0] == "Döndür": bt.pressed.connect(func(): hayalet_rot = (hayalet_rot + 1) % 4; hayalet_tasi(hayalet_karo))
		else: bt.pressed.connect(yerlestir_onay)
	# bina bilgi paneli (dokununca alttan açılır)
	bilgi_panel = PanelContainer.new(); bilgi_panel.set_anchors_preset(Control.PRESET_BOTTOM_WIDE); bilgi_panel.offset_top = -720; bilgi_panel.offset_bottom = 0; bilgi_panel.offset_left = 0; bilgi_panel.offset_right = 0; bilgi_panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	var bps := StyleBoxFlat.new(); bps.bg_color = Color.html("#efe0bc"); bps.corner_radius_top_left = 36; bps.corner_radius_top_right = 36; bps.border_width_top = 6; bps.border_color = Color.html("#b9862a")
	bps.content_margin_left = 26; bps.content_margin_right = 26; bps.content_margin_top = 24; bps.content_margin_bottom = 40; bps.shadow_color = Color(0, 0, 0, 0.35); bps.shadow_size = 20
	bilgi_panel.add_theme_stylebox_override("panel", bps); bilgi_panel.offset_bottom = 0; bilgi_panel.visible = false; cl.add_child(bilgi_panel)
	var vb := VBoxContainer.new(); vb.add_theme_constant_override("separation", 12); bilgi_panel.add_child(vb)
	var ust := HBoxContainer.new(); vb.add_child(ust)
	bilgi_baslik = Label.new(); bilgi_baslik.add_theme_font_size_override("font_size", 36); bilgi_baslik.add_theme_color_override("font_color", Color.html("#4a3218")); bilgi_baslik.size_flags_horizontal = Control.SIZE_EXPAND_FILL; ust.add_child(bilgi_baslik)
	var kapat := web_dugme("✕", "#d9c49a", "#4a3218", Vector2(66, 66)); kapat.add_theme_font_size_override("font_size", 30); kapat.pressed.connect(func(): bilgi_panel.visible = false); ust.add_child(kapat)
	# uzun içerik (muhtarlık, belediye…) kaydırılır; panel içerik kadar büyür, en çok ekranın %55'i
	bilgi_kaydir = ScrollContainer.new(); bilgi_kaydir.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED; vb.add_child(bilgi_kaydir)
	var ic := VBoxContainer.new(); ic.add_theme_constant_override("separation", 12); ic.size_flags_horizontal = Control.SIZE_EXPAND_FILL; bilgi_kaydir.add_child(ic)
	bilgi_yazi = Label.new(); bilgi_yazi.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; bilgi_yazi.add_theme_font_size_override("font_size", 24); bilgi_yazi.add_theme_color_override("font_color", Color(0.29, 0.2, 0.09, 0.85)); ic.add_child(bilgi_yazi)
	eylem_kutu = VBoxContainer.new(); eylem_kutu.add_theme_constant_override("separation", 8); ic.add_child(eylem_kutu)

# --- İNŞA: liste → yerleştirme önizlemesi → onay; kaynak düşülür, köy kaydedilir
var insa_panel: PanelContainer
var yer_panel: HBoxContainer
var secili_tip := ""
var hayalet: Node3D
var hayalet_karo := Vector2i.ZERO
var hayalet_rot := 0
var _kok_cl: CanvasLayer

func yeter(cost: Dictionary) -> bool:
	# web yeter(): altın/odun/taş hazineden, alet/kereste gibi mallar ambardan
	for k in cost:
		if sahip(k) < float(cost[k]): return false
	return true

func maliyet_yazi(cost: Dictionary) -> String:
	var ad := {"altin": "altın", "odun": "odun", "tas": "taş"}; var l := []
	for k in cost: l.append("%s %s" % [kisalt(float(cost[k])), ad.get(k, urun_ad(k).to_lower())])
	return ", ".join(l)

var aktif_kat := "koy"
func max_lv(b: Dictionary) -> int:
	if b["tip"] == "apartman" and kasaba_mi(): return 5
	return int(BINA_BILGI.get(b["tip"], {}).get("maxlv", 3))  # web maxLv: tanımsızsa 3
func kasaba_mi() -> bool: return kayit_v.get("kasaba", false) == true or nufus_say() >= KASABA_NUFUS
func ilce_mi() -> bool: return kayit_v.get("ilce", false) == true or (kasaba_mi() and nufus_say() >= ILCE_NUFUS)
func kat_binasi(kat: String, t: String) -> bool:
	for k in VERI.get("kategori", []):
		if k[0] == kat: return t in k[2]
	return false
func sayi(t: String) -> int:
	_say_tazele(); return int(_say_hep.get(t, 0))
func max_tarla() -> int: return min(30, 3 + klv() * 2)
func kart_engel(t: String) -> String:
	# web kartEngel: seviye, kasaba/ilçe, nüfus şartı, tek bina, tarla sınırı, bahçe sayısı, boş köylü
	var d: Dictionary = BINA_BILGI[t]
	if klv() < int(d.get("lv", 1)): return "Seviye %d gerekir" % int(d.get("lv", 1))
	if kat_binasi("kasaba", t) and not kasaba_mi(): return "Köy önce kasaba olmalı"
	var ns := int(VERI.get("nuf_sart", {}).get(t, d.get("nuf", 0)))
	if ns > nufus_say(): return "Nüfus %d olunca" % ns
	if kat_binasi("ilce", t) and not ilce_mi(): return "Kasaba önce ilçe olmalı"
	if d.get("tek", false) and sayi(t) > 0: return "Zaten var"
	if t == "tarla" and sayi("tarla") >= max_tarla(): return "Tarla sınırı %d" % max_tarla()
	if t == "bahce" and sayi("bahce") >= kayit_v["b"].filter(func(b): return ev_mi(b["tip"])).size(): return "Her ev için bir bahçe"
	if d.get("isci", false) and int(sonuc["isciKul"]) >= int(sonuc["yer"]): return "Boş köylü yok, ev kur"
	return ""
func insa_ac():
	# web #cekmece: alttan açılan koyu çekmece — "Ne inşa edelim?", kategori hapları, yatay kaydırılan resimli kartlar (resimler web'in kendi küçük resimleri: ikon/kart)
	hesapla()
	if insa_panel: insa_panel.queue_free()
	bilgi_panel.visible = false
	insa_panel = PanelContainer.new(); insa_panel.name = "insa"
	insa_panel.anchor_left = 0; insa_panel.anchor_right = 1; insa_panel.anchor_top = 1; insa_panel.anchor_bottom = 1
	insa_panel.offset_left = 0; insa_panel.offset_right = 0; insa_panel.offset_bottom = 0; insa_panel.offset_top = -510
	var ps := StyleBoxFlat.new(); ps.bg_color = Color(43 / 255.0, 29 / 255.0, 20 / 255.0, 0.92); ps.corner_radius_top_left = 36; ps.corner_radius_top_right = 36
	ps.border_width_top = 6; ps.border_color = Color.html("#b9862a"); ps.content_margin_top = 18; ps.content_margin_bottom = 20; ps.shadow_color = Color(0, 0, 0, 0.35); ps.shadow_size = 20
	insa_panel.add_theme_stylebox_override("panel", ps); _kok_cl.add_child(insa_panel)
	var vb := VBoxContainer.new(); vb.add_theme_constant_override("separation", 12); insa_panel.add_child(vb)
	var ust := HBoxContainer.new(); vb.add_child(ust)
	var bos := Control.new(); bos.custom_minimum_size = Vector2(26, 0); ust.add_child(bos)
	var bl := Label.new(); bl.text = "Ne inşa edelim?"; bl.add_theme_font_size_override("font_size", 34); bl.add_theme_color_override("font_color", Color.html("#e9b949")); bl.size_flags_horizontal = Control.SIZE_EXPAND_FILL; ust.add_child(bl)
	var kp := Button.new(); kp.text = "✕"; kp.custom_minimum_size = Vector2(66, 66); kp.add_theme_font_size_override("font_size", 30)
	var xs := StyleBoxFlat.new(); xs.bg_color = Color.html("#5a3d24"); xs.set_corner_radius_all(22)
	for d in ["normal", "hover", "pressed", "focus"]: kp.add_theme_stylebox_override(d, xs)
	kp.add_theme_color_override("font_color", Color.html("#fff3d6")); kp.pressed.connect(func(): insa_panel.queue_free(); insa_panel = null); ust.add_child(kp)
	var bos2 := Control.new(); bos2.custom_minimum_size = Vector2(26, 0); ust.add_child(bos2)
	var ksc := ScrollContainer.new(); ksc.custom_minimum_size = Vector2(0, 62); ksc.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED; ksc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_NEVER; vb.add_child(ksc)
	var kh := HBoxContainer.new(); kh.add_theme_constant_override("separation", 11); ksc.add_child(kh)
	var kb0 := Control.new(); kb0.custom_minimum_size = Vector2(15, 0); kh.add_child(kb0)
	for k in VERI.get("kategori", []):
		var on: bool = k[0] == aktif_kat
		var kb := Button.new(); kb.text = k[1]; kb.add_theme_font_size_override("font_size", 25)
		var st := StyleBoxFlat.new(); st.set_corner_radius_all(30); st.content_margin_left = 20; st.content_margin_right = 20; st.content_margin_top = 8; st.content_margin_bottom = 8; st.set_border_width_all(3)
		st.bg_color = Color.html("#e8ad48") if on else Color(1, 0.95, 0.84, 0.12); st.border_color = Color.html("#ffe2a0") if on else Color(0.95, 0.89, 0.74, 0.35)
		for d in ["normal", "hover", "pressed", "focus"]: kb.add_theme_stylebox_override(d, st)
		kb.add_theme_color_override("font_color", Color.html("#3b2414") if on else Color.html("#f3e2bd")); kb.add_theme_color_override("font_hover_color", Color.html("#3b2414") if on else Color.html("#f3e2bd"))
		var kat: String = k[0]; kb.pressed.connect(func(): aktif_kat = kat; insa_ac()); kh.add_child(kb)
	var sc := ScrollContainer.new(); sc.custom_minimum_size = Vector2(0, 330); sc.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED; sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_NEVER; vb.add_child(sc)
	var liste := HBoxContainer.new(); liste.add_theme_constant_override("separation", 18); sc.add_child(liste)
	var lb0 := Control.new(); lb0.custom_minimum_size = Vector2(8, 0); liste.add_child(lb0)
	var tipler: Array = []
	for k in VERI.get("kategori", []):
		if k[0] == aktif_kat: tipler = k[2]
	var not_: String = ""
	if aktif_kat == "kasaba" and not kasaba_mi(): not_ = "Kasaba olmak için nüfus %s olmalı." % noktali(KASABA_NUFUS)
	elif aktif_kat == "ilce" and not ilce_mi(): not_ = "İlçe olmak için nüfus %s olmalı." % noktali(ILCE_NUFUS)
	if not_ != "":
		var nl := Label.new(); nl.text = not_; nl.custom_minimum_size = Vector2(300, 0); nl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; nl.add_theme_font_size_override("font_size", 22); nl.add_theme_color_override("font_color", Color.html("#f3e2bd")); liste.add_child(nl)
	for tip in tipler:
		if not BINA_BILGI.has(tip): continue
		var bb: Dictionary = BINA_BILGI[tip]
		if bb.get("gizli", false) or tip == "cami": continue
		if tip == "kopru" and yol_kasaba: continue
		if not tip in YOL_TIP and not tip in ["cit", "lamba", "teras"] and not model_var(tip): continue
		liste.add_child(insa_kart(tip, bb))

func insa_kart(tip: String, bb: Dictionary) -> Control:
	var kilit := klv() < int(bb.get("lv", 1)); var engel := "" if kilit else kart_engel(tip); var yok := kilit or engel != "" or not yeter(bb.get("cost", {}))
	var kart := Button.new(); kart.custom_minimum_size = Vector2(207, 318)
	var st := StyleBoxFlat.new(); st.bg_color = Color.html("#ecdcb7"); st.set_border_width_all(4); st.border_color = Color.html("#8a6a3a"); st.set_corner_radius_all(18)
	st.shadow_color = Color.html("#8a5f1c"); st.shadow_size = 0; st.shadow_offset = Vector2(0, 7); st.expand_margin_bottom = 0
	var st2 := st.duplicate(); st2.bg_color = Color.html("#e2cfa4")
	for d in ["normal", "hover", "focus"]: kart.add_theme_stylebox_override(d, st)
	kart.add_theme_stylebox_override("pressed", st2)
	var golge := StyleBoxFlat.new(); golge.bg_color = Color.html("#8a5f1c"); golge.set_corner_radius_all(18)
	var vb := VBoxContainer.new(); vb.set_anchors_preset(Control.PRESET_FULL_RECT); vb.offset_left = 11; vb.offset_right = -11; vb.offset_top = 11; vb.offset_bottom = -11; vb.add_theme_constant_override("separation", 6); vb.mouse_filter = Control.MOUSE_FILTER_IGNORE; kart.add_child(vb)
	var kr := Panel.new(); kr.custom_minimum_size = Vector2(0, 159); kr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var ks := StyleBoxFlat.new(); ks.bg_color = Color.html("#d3dbc6"); ks.set_corner_radius_all(15); kr.add_theme_stylebox_override("panel", ks); vb.add_child(kr)
	if FileAccess.file_exists("res://ikon/kart/%s.png" % tip):
		var tr := TextureRect.new(); tr.texture = load("res://ikon/kart/%s.png" % tip); tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tr.set_anchors_preset(Control.PRESET_FULL_RECT); tr.mouse_filter = Control.MOUSE_FILTER_IGNORE; kr.add_child(tr)
		if yok: tr.modulate = Color(1, 1, 1, 0.55)
	if kilit:
		var kl := ColorRect.new(); kl.color = Color(40 / 255.0, 28 / 255.0, 18 / 255.0, 0.55); kl.set_anchors_preset(Control.PRESET_FULL_RECT); kl.mouse_filter = Control.MOUSE_FILTER_IGNORE; kr.add_child(kl)
		var kk := Label.new(); kk.text = "🔒"; kk.add_theme_font_size_override("font_size", 50); kk.set_anchors_preset(Control.PRESET_CENTER); kk.mouse_filter = Control.MOUSE_FILTER_IGNORE; kr.add_child(kk)
	var ad := Label.new(); ad.text = str(bb["ad"]); ad.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; ad.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; ad.custom_minimum_size = Vector2(0, 28)
	ad.add_theme_font_size_override("font_size", 22); ad.add_theme_color_override("font_color", Color.html("#4a3218")); ad.mouse_filter = Control.MOUSE_FILTER_IGNORE; vb.add_child(ad)
	var km := HFlowContainer.new(); km.alignment = FlowContainer.ALIGNMENT_CENTER; km.add_theme_constant_override("h_separation", 10); km.mouse_filter = Control.MOUSE_FILTER_IGNORE; vb.add_child(km)
	if kilit or engel != "":
		var e := Label.new(); e.text = ("Seviye %d" % int(bb.get("lv", 1))) if kilit else engel; e.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; e.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; e.custom_minimum_size = Vector2(180, 0)
		e.add_theme_font_size_override("font_size", 20); e.add_theme_color_override("font_color", Color.html("#4a3218") if kilit else Color.html("#a43a2a")); e.mouse_filter = Control.MOUSE_FILTER_IGNORE; km.add_child(e)
	else:
		var c: Dictionary = bb.get("cost", {})
		for r in c:
			var h := HBoxContainer.new(); h.add_theme_constant_override("separation", 3); h.mouse_filter = Control.MOUSE_FILTER_IGNORE
			if r in ["altin", "odun", "tas"]:
				var ik := TextureRect.new(); ik.texture = load("res://ikon/%s.svg" % r); ik.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; ik.custom_minimum_size = Vector2(24, 24); ik.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; ik.mouse_filter = Control.MOUSE_FILTER_IGNORE; h.add_child(ik)
			else: h.add_child(urun_ikon(r, 24))  # web maliyetHTML: ambardaki malzeme de ikon + sayı
			var l := Label.new(); l.text = kisalt(float(c[r])); l.add_theme_font_size_override("font_size", 21)
			l.add_theme_color_override("font_color", Color.html("#4a3218") if sahip(r) >= float(c[r]) else Color.html("#a43a2a")); l.mouse_filter = Control.MOUSE_FILTER_IGNORE; h.add_child(l); km.add_child(h)
		if tip == "tarla":
			var tl := Label.new(); tl.text = "%d/%d" % [sayi("tarla"), max_tarla()]; tl.add_theme_font_size_override("font_size", 19); tl.modulate = Color(1, 1, 1, 0.7); tl.add_theme_color_override("font_color", Color.html("#4a3218")); km.add_child(tl)
	var tp := tip
	kart.pressed.connect(func():
		var en := kart_engel(tp)
		if klv() < int(BINA_BILGI[tp].get("lv", 1)): en = "Seviye %d gerekir" % int(BINA_BILGI[tp].get("lv", 1))
		if en != "": bildir(str(BINA_BILGI[tp]["ad"]) + ": " + en); return
		yerlestir_basla(tp))
	return kart

func yerlestir_basla(tip: String):
	if insa_panel: insa_panel.queue_free(); insa_panel = null
	secili_tip = tip; hayalet_rot = 0
	if hayalet: hayalet.queue_free()
	hayalet = Node3D.new(); add_child(hayalet)
	if not tip in YOL_TIP and not tip in ["cit", "lamba"]: var s := sahne_yukle("ev" if tip == "teras" else tip); s.scale = Vector3.ONE * float(OLCEK.get(tip, 1.0)); hayalet.add_child(s)  # teraslı evin glb'si yok, yerleştirirken ev gösterilir
	var zemin := MeshInstance3D.new(); var bx: int = BOY.get(tip, 1); var pm := PlaneMesh.new(); pm.size = Vector2(bx, bx); zemin.mesh = pm; zemin.position.y = 0.03; zemin.name = "zemin"
	var zm := StandardMaterial3D.new(); zm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; zm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; zemin.material_override = zm; hayalet.add_child(zemin)
	var bxp: int = BOY.get(tip, 1); var pt = plan_oner(tip, int(floor(hedef.x + YARI)), int(floor(hedef.z + YARI)))
	if pt != null: hayalet_tasi(pt)  # muhtarın planındaki arsaya koy
	else: hayalet_tasi(Vector2i(int(floor(hedef.x + YARI)), int(floor(hedef.z + YARI))))
	yer_panel.visible = true

func yer_uygun(x: int, z: int, bx: int) -> bool:
	if secili_tip in ["cit", "lamba"]:
		if x < 0 or z < 0 or x >= WN or z >= WN or not karo_acik(z * WN + x): return false
		var db = karo_bina.get(z * WN + x)
		if secili_tip == "cit":
			return db != null and db["tip"] in ["tarla", "elma", "armut", "kovan"] and ek_bul(x, z, "cit") == null
		var t := int(arazi_t[z * WN + x])
		if t < 1 or t > 3: return false
		if db != null and not db["tip"] in ["yol", "asfalt"]: return false
		return ek_bul(x, z, "lamba") == null
	# web uygun(): çayır, orman (temizlenir +3 odun), kayalık (+2 taş); su ve dağ olmaz; dere/deniz/dağ kenarı şartları
	for dz in bx:
		for dx in bx:
			var xx := x + dx; var zz := z + dz
			if xx < 0 or zz < 0 or xx >= WN or zz >= WN: return false
			var i := zz * WN + xx
			if not karo_acik(i): return false
			if karo_bina.has(i): return false
			var t := int(arazi_t[i])
			if secili_tip == "kopru":
				if t != 4: return false
				continue
			if t == 0 or t == 4 or t == 5: return false
	var bb: Dictionary = BINA_BILGI.get(secili_tip, {})
	if bb.get("su", false) or bb.get("deniz", false):
		var var_ := false
		for dz in range(-1, bx + 1):
			for dx in range(-1, bx + 1):
				if (dx >= 0 and dx < bx and dz >= 0 and dz < bx) or (abs(dx - (bx - 1) / 2.0) > bx / 2.0 and abs(dz - (bx - 1) / 2.0) > bx / 2.0): continue
				var xx := x + dx; var zz := z + dz
				var tt := 0 if (xx < 0 or zz < 0 or xx >= WN or zz >= WN) else int(arazi_t[zz * WN + xx])
				if tt == 0 or (bb.get("su", false) and tt == 4): var_ = true
		if not var_: return false
	if bb.get("dag", false) and dag_yonu(x, z) < 0: return false
	if secili_tip == "bahce" and bahce_evi(x, z, int(tasi_b["id"]) if tasi_b != null else -1).is_empty(): return false
	return true
# --- ev bahçesi: web bahceEvi/bahceBagla — bahçe evin yanına (kapı önüne değil), her evin bir bahçesi
func bahce_evi(x: int, z: int, haric := -1) -> Dictionary:
	for r in 4:
		var dx: int = YON4[r][0]; var dz: int = YON4[r][1]
		var xx := x + dx; var zz := z + dz
		if xx < 0 or zz < 0 or xx >= WN or zz >= WN: continue
		var ev = karo_bina.get(zz * WN + xx)
		if ev == null or ev["tip"] != "ev" or (ev.get("insa") != null and int(ev["insa"].get("hedef", 1)) == 1): continue
		var kap: Array = YON4[((int(ev.get("rot", 0)) % 4) + 4) % 4]
		if int(kap[0]) == -dx and int(kap[1]) == -dz: continue  # evin kapı önüne olmaz
		var evid = ev["id"]
		if kayit_v["b"].any(func(q): return q["tip"] == "bahce" and q.get("ev") == evid and int(q["id"]) != haric): continue
		return {"ev": ev, "rot": r}
	return {}
func bahce_bagla():
	for b in kayit_v["b"]:
		if b["tip"] != "bahce": continue
		var bb_ = b
		var bagli: bool = kayit_v["b"].any(func(q): return q["id"] == bb_.get("ev") and abs(int(q["x"]) - int(bb_["x"])) + abs(int(q["z"]) - int(bb_["z"])) == 1)
		if not bagli:
			var e := bahce_evi(int(b["x"]), int(b["z"]), int(b["id"]))
			b["ev"] = e["ev"]["id"] if not e.is_empty() else null
			if not e.is_empty(): b["rot"] = e["rot"]
# evin avlusundaki küçük sebze tarhı (web tarhSay/tarhTopla): 4 dakikada bir, en çok 2
const TARH_SURE := 240.0
const TARH_MAX := 2
const TARH_URUN := ["domates", "biber", "salatalik", "sogan", "patlican"]
func tarh_say(ev: Dictionary) -> int:
	if not ev.get("tarh") is Dictionary: ev["tarh"] = {"son": simdi_ms()}
	return min(TARH_MAX, int(floor((simdi_ms() - float(ev["tarh"]["son"])) / (TARH_SURE * 1000.0))))
func tarh_topla(ev: Dictionary) -> int:
	var n := tarh_say(ev)
	if n <= 0: return 0
	var u: String = TARH_URUN[int(ev["id"]) % TARH_URUN.size()]; env_ekle(u, n)
	ev["tarh"]["son"] = simdi_ms(); xp_ekle(float(VERI["urun"].get(u, {}).get("xp", 0)) * n); etiket_uc(kapi_poz(ev) + Vector3(0, 0.5, 0), "+%d" % n, u, true); return n
const YON4 := [[0, 1], [1, 0], [0, -1], [-1, 0]]
func dag_yonu(x: int, z: int) -> int:
	for r in 4:
		var xx: int = x + YON4[r][0]; var zz: int = z + YON4[r][1]
		if xx >= 0 and zz >= 0 and xx < WN and zz < WN and int(arazi_t[zz * WN + xx]) == 5: return r
	return -1
func su_yonu(x: int, z: int, deniz: bool) -> int:
	for r in 4:
		var xx: int = x + YON4[r][0]; var zz: int = z + YON4[r][1]
		var tt := 0 if (xx < 0 or zz < 0 or xx >= WN or zz >= WN) else int(arazi_t[zz * WN + xx])
		if tt == 0 or (not deniz and tt == 4): return r
	return 0
func temizle_karolar(x: int, z: int, bx: int):
	# web: ağaç/kayalar temizlenir, odun/taş gelir, karo çayır olur
	var degisti := false
	for dz in bx:
		for dx in bx:
			var i := (z + dz) * WN + x + dx; var t := int(arazi_t[i])
			if t == 2: kayit_v["res"]["odun"] = float(kayit_v["res"]["odun"]) + 3
			if t == 3: kayit_v["res"]["tas"] = float(kayit_v["res"]["tas"]) + 2
			if t == 2 or t == 3: arazi_t[i] = 1; degisti = true
	if degisti: orman_yenile()

func hayalet_tasi(k: Vector2i):
	var bx: int = BOY.get(secili_tip, 1)
	hayalet_karo = k
	hayalet.position = Vector3(k.x + bx / 2.0 - YARI, 0, k.y + bx / 2.0 - YARI); hayalet.rotation.y = hayalet_rot * PI / 2
	var ok := yer_uygun(k.x, k.y, bx)
	(hayalet.get_node("zemin").material_override as StandardMaterial3D).albedo_color = Color(0.3, 0.9, 0.3, 0.45) if ok else Color(0.95, 0.25, 0.2, 0.45)

func yerlestir_onay():
	var bx: int = BOY.get(secili_tip, 1); var bb: Dictionary = BINA_BILGI[secili_tip]
	if tasi_b != null:
		if not yer_uygun(hayalet_karo.x, hayalet_karo.y, bx): return
		var b: Dictionary = tasi_b; tasi_b = null
		if b["tip"] == "cit": yol_serit.erase(int(b["z"]) * WN + int(b["x"])); yol_serit[hayalet_karo.y * WN + hayalet_karo.x] = b
		bina_kaldir_dunya(b); b["x"] = hayalet_karo.x; b["z"] = hayalet_karo.y; b["rot"] = hayalet_rot
		if b["tip"] in ["cit", "lamba"]: yol_yenile(); yerlestir_iptal(); kayit_yaz_koy(); return
		karo_isle(b, true); bina_ciz_tek(b); yerlestir_iptal(); hesapla(); kayit_yaz_koy(); bildir("%s taşındı" % bb["ad"]); return
	if not yer_uygun(hayalet_karo.x, hayalet_karo.y, bx): ses("hata"); return
	if not yeter(bb.get("cost", {})): eksik_goster(bb.get("cost", {}), str(bb["ad"]) + " için"); return
	ses("insa")
	var res: Dictionary = kayit_v["res"]
	for kk in bb.get("cost", {}): harca(kk, float(bb["cost"][kk]))
	var yid := 1
	for b in kayit_v["b"]: yid = max(yid, int(b["id"]) + 1)
	var bahce_bag := bahce_evi(hayalet_karo.x, hayalet_karo.y) if secili_tip == "bahce" else {}
	if not bahce_bag.is_empty(): hayalet_rot = int(bahce_bag["rot"])
	if not secili_tip in ["cit", "lamba"] and not secili_tip in YOL_TIP:
		temizle_karolar(hayalet_karo.x, hayalet_karo.y, bx)
		if bb.get("su", false) or bb.get("deniz", false): hayalet_rot = su_yonu(hayalet_karo.x, hayalet_karo.y, bb.get("deniz", false))
		elif bb.get("dag", false) and dag_yonu(hayalet_karo.x, hayalet_karo.y) >= 0: hayalet_rot = (dag_yonu(hayalet_karo.x, hayalet_karo.y) + 2) % 4
	var yeni := {"id": yid, "tip": secili_tip, "x": hayalet_karo.x, "z": hayalet_karo.y, "rot": hayalet_rot, "lv": 1, "insa": {"t": 0.0, "top": float(bb.get("sure", 5)), "hedef": 1}}
	if secili_tip in ["cit", "lamba"]:
		yeni["insa"] = null; kayit_v["b"].append(yeni)
		if secili_tip == "cit": yol_serit[hayalet_karo.y * WN + hayalet_karo.x] = yeni
		yol_yenile(); hayalet_tasi(hayalet_karo); ust_guncelle(); kayit_yaz_koy(); return
	if secili_tip in YOL_TIP:
		# yol hemen döşenir; yerleştirme açık kalır, sıradaki karoya dokunup devam edilir
		yeni["insa"] = null; kayit_v["b"].append(yeni)
		karo_bina[hayalet_karo.y * WN + hayalet_karo.x] = yeni; yol_serit[hayalet_karo.y * WN + hayalet_karo.x] = yeni
		yol_yenile(); hayalet_tasi(hayalet_karo); ust_guncelle(); kayit_yaz_koy(); return
	if not bahce_bag.is_empty(): yeni["ev"] = bahce_bag["ev"]["id"]
	kayit_v["b"].append(yeni)
	for dz in bx:
		for dx in bx: karo_bina[(hayalet_karo.y + dz) * WN + hayalet_karo.x + dx] = yeni
	var m := Vector3(hayalet_karo.x + bx / 2.0 - YARI, 0, hayalet_karo.y + bx / 2.0 - YARI)
	bina_koy_dunya(secili_tip, m, hayalet_rot, yid); bina_gorunum(yeni)
	yerlestir_iptal(); ust_guncelle(); kayit_yaz_koy()

const YOL_TIP := ["yol", "asfalt", "kopru"]
func yol_eylem(b: Dictionary, klv: int):
	var k: int = int(b["z"]) * WN + int(b["x"]); var bb := b
	if b["tip"] == "yol" and klv >= int(BINA_BILGI["asfalt"].get("lv", 12)) and kasaba_mi() and fen_bina() != null:
		if int(b["id"]) in asfalt_is(): etiket(eylem_kutu, "🚧 Bu yol fen işlerinin sırasında, ekip gelip dökecek.", 24)
		else:
			var mh := mahalle_yol(b); var cm := {}
			for r in BINA_BILGI["asfalt"]["cost"]: cm[r] = float(BINA_BILGI["asfalt"]["cost"][r]) * mh.size()
			eylem_dugme("🚧 Bu mahalleyi asfaltla (%d kare) ← %s" % [mh.size(), maliyet_yazi(cm)], func(): asfalt_is_ekle(mh))
			eylem_dugme("Sadece bu kare", func(): asfalt_is_ekle([bb]))
	elif b["tip"] == "yol" and klv >= int(BINA_BILGI["asfalt"].get("lv", 12)):
		var c: Dictionary = BINA_BILGI["asfalt"]["cost"]
		eylem_dugme("Asfalta çevir ← %s" % maliyet_yazi(c), func():
			if not yeter(c): eksik_goster(c, "Asfalt için"); return
			for r in c: kayit_v["res"][r] = float(kayit_v["res"][r]) - float(c[r])
			bb["tip"] = "asfalt"; _say_k = []; yol_yenile(); ust_guncelle(); kayit_yaz_koy(); bina_goster(bb))
	if b["tip"] != "kopru":
		eylem_dugme("Yolu kaldır", func():
			kayit_v["b"].erase(bb); karo_bina.erase(k); yol_serit.erase(k); yol_yenile(); kayit_yaz_koy(); bilgi_panel.visible = false)
func yerlestir_iptal():
	if hayalet: hayalet.queue_free(); hayalet = null
	if tasi_b != null: karo_isle(tasi_b, true); tasi_b = null
	secili_tip = ""; yer_panel.visible = false
# --- taşı / yık / döndür (web tasiBasla, pYik, pDon)
var tasi_b = null
func bina_merkez(b: Dictionary) -> Vector3:
	var bx: int = BOY.get(b["tip"], 1); return Vector3(int(b["x"]) + bx / 2.0 - YARI, 0, int(b["z"]) + bx / 2.0 - YARI)
func karo_isle(b: Dictionary, koy: bool):
	if b["tip"] in ["cit", "lamba"]: return
	var bx: int = BOY.get(b["tip"], 1)
	for dz in bx:
		for dx in bx:
			var i := (int(b["z"]) + dz) * WN + int(b["x"]) + dx
			if koy: karo_bina[i] = b
			elif karo_bina.get(i) == b: karo_bina.erase(i)
func bina_kaldir_dunya(b: Dictionary):
	var id := int(b["id"])
	var d = bina_dugum.get(id)
	if d != null: d.kok.queue_free(); bina_dugum.erase(id)
	parca_cikar(id)
	for h in hayvanlar.duplicate():
		if int(h.get("bid", 0)) == id: h.d.queue_free(); hayvanlar.erase(h)
	if tarla_kap.has(id): tarla_kap[id].queue_free(); tarla_kap.erase(id); tarla_as.erase(id); ekin_kirli(id, null)
	for k in tarlacilar.duplicate():
		if k.get("b") == b: k.gr.queue_free(); tarlacilar.erase(k)
	for o in makineler.duplicate():
		if o.b == b: o.kap.queue_free(); makineler.erase(o)
func bina_ciz_tek(b: Dictionary):
	var tip: String = b["tip"]; var m := bina_merkez(b)
	var model := tip
	if tip == "ev" and kasaba_mi(): model = "evsehir" if sehir_mi() else "evkasaba"
	if tip == "mezarlik2": model = "mezarlik"
	if tip == "bahce" and int(b.get("lv", 1)) >= 3: model = "bahce3"
	if tip == "cadir": model = "karacadir"
	if tip == "ambar" and b.get("gocebe", false) == true: model = "yukyeri"
	if not model_var(model): return
	bina_koy_dunya(model, m, int(b.get("rot", 0)), int(b["id"])); bina_gorunum(b)
	if b.get("insa") != null and int(b["insa"].get("hedef", 1)) == 1: return
	if tip == "tarla": tarla_as.erase(int(b["id"])); ekin_yenile(b)
	if tip in HAYVAN_TUR: hayvan_koy(tip, m, HAYVAN_TUR[tip][1] + int(b.get("lv", 1)) - 1, int(b["id"]))
func tasi_basla(b: Dictionary):
	bilgi_panel.visible = false
	yerlestir_basla(b["tip"]); tasi_b = b; hayalet_rot = int(b.get("rot", 0))
	karo_isle(b, false)  # kendi yeri boş sayılsın
	hayalet_tasi(Vector2i(int(b["x"]), int(b["z"])))
func yik_sor(b: Dictionary):
	for c in eylem_kutu.get_children(): c.queue_free()
	var kayip: bool = b.get("ekin") is Dictionary or (b.get("kuyruk") is Array and b["kuyruk"].size() > 0)
	etiket(eylem_kutu, "%s yıkılsın mı? Harcanan malzemenin yarısı geri gelir.%s" % [BINA_BILGI[b["tip"]]["ad"], " İçindeki ekin/üretim kaybolur." if kayip else ""], 26, Color(0.6, 0.15, 0.1))
	var bk := b
	eylem_dugme("Evet, yık", func(): bina_yik(bk))
	eylem_dugme("Vazgeç", func(): bina_goster(bk))
func bina_yik(b: Dictionary):
	ses("yik")
	var iade := {}
	var ekl := func(c: Dictionary):
		for r in c: iade[r] = int(iade.get(r, 0)) + int(floor(float(c[r]) / 2.0))
	ekl.call(BINA_BILGI[b["tip"]].get("cost", {}))
	var son := int(b["insa"]["hedef"]) if b.get("insa") != null else int(b.get("lv", 1))
	for l in range(2, son + 1): ekl.call(yuk_maliyet(b["tip"], l))
	for r in iade: harca(r, -float(iade[r]))
	karo_isle(b, false); bina_kaldir_dunya(b); kayit_v["b"].erase(b)
	if b["tip"] == "cit": yol_serit.erase(int(b["z"]) * WN + int(b["x"]))
	if b["tip"] in ["cit", "lamba"]: yol_yenile()
	if b["tip"] == "ev":
		for q in kayit_v["b"]:
			if q["tip"] == "bahce" and q.get("ev") == b["id"]: q["ev"] = null
		bahce_bagla()
	bilgi_panel.visible = false; hesapla(); ust_guncelle(); kayit_yaz_koy(); bildir("%s yıkıldı" % BINA_BILGI[b["tip"]]["ad"])
func bina_dondur(b: Dictionary):
	b["rot"] = (int(b.get("rot", 0)) + 1) % 4
	if b["tip"] == "lamba": yol_yenile()
	var d = bina_dugum.get(int(b["id"]))
	if d != null:
		d.kok.rotation.y = int(b["rot"]) * PI / 2; parca_kirli(int(b["id"]))
		var su = d.kok.get_node_or_null("sus")
		if su: d.kok.remove_child(su); su.queue_free()
		bina_sus(b, d.kok)
	kayit_yaz_koy()

func kayit_yaz_koy():
	if kayit_v.is_empty() or kayit_adi != "ornek": return
	var f := FileAccess.open("user://koy.json", FileAccess.WRITE)
	kayit_v["zaman"] = simdi_ms()
	if f: f.store_string(JSON.stringify(kayit_v))

# --- çiftlik: ekim/hasat, hayvan besle/topla, ambar
var VERI := {}
var tarla_kap := {}   # bina id -> Node3D (ekin görseli)
var tarla_as := {}    # bina id -> aşama
var _hizli := 1.0  # --hizli=K ile _ready'de kurulur
var _ileri := 0.0  # yalnız test (--hizli=K): oyun saatini K kat hızlı ilerletir
func simdi_ms() -> float: return (Time.get_unix_time_from_system() + _ileri) * 1000.0
func ekin_asama(b: Dictionary) -> int:
	var e = b.get("ekin")
	if not e is Dictionary: return -1
	var f: float = (simdi_ms() - float(e["bas"])) / max(1.0, float(e["bit"]) - float(e["bas"]))
	return 2 if f >= 1 else (1 if f >= 0.45 else 0)
func ekin_yenile(b: Dictionary):
	var id := int(b["id"]); var as_ := ekin_asama(b)
	if tarla_as.get(id, -9) == as_ and tarla_kap.has(id): return
	tarla_as[id] = as_
	if tarla_kap.has(id): tarla_kap[id].queue_free()
	var kap := Node3D.new(); add_child(kap); tarla_kap[id] = kap; ekin_kirli(id, b)
	if as_ >= 0:
		var boy: int = BOY.get("tarla", 1)
		var e: Dictionary = (b["ekin"] as Dictionary).duplicate(); e["bas"] = 0; e["bit"] = 1
		# aşamayı ekin_koy'a doğrudan geçirmek için zamanı ayarla
		var sim := simdi_ms(); e["bas"] = sim - (0.0 if as_ == 0 else (0.5 if as_ == 1 else 1.0)) * 1000.0; e["bit"] = e["bas"] + 1000.0
		ekin_koy(e, Vector3(b["x"] + boy / 2.0 - YARI, 0, b["z"] + boy / 2.0 - YARI), kap)
func env_ekle(k: String, n: int):
	var env: Dictionary = kayit_v.get("env", {}); kayit_v["env"] = env
	env[k] = int(env.get(k, 0)) + n
	if int(env[k]) <= 0: env.erase(k)
func urun_ad(k: String) -> String: return str(VERI.get("urun", {}).get(k, {}).get("ad", k))
var eylem_kutu: VBoxContainer
func eylem_dugme(yazi: String, f: Callable, acik := true):
	var bt := Button.new(); bt.text = yazi; bt.add_theme_font_size_override("font_size", 25); bt.clip_text = true; bt.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS; bt.custom_minimum_size = Vector2(0, 56); bt.disabled = not acik; bt.pressed.connect(f); eylem_kutu.add_child(bt); web_stil(bt)
# web düğme renkleri: Yık kırmızı, Taşı/Döndür koyu, seviye altın, otomatik/teslim yeşil, gerisi krem kart
func web_stil(bt: Button):
	var t := _yalin(bt.text); var bg := "#fffaf0"; var yz := "#4a3218"; var kenar := "#c9a868"
	if t.begins_with("Yık") or t.begins_with("Evet, yık"): bg = "#d9503e"; yz = "#ffffff"; kenar = ""
	elif t.contains("Taşı") or t.contains("Döndür") or t == "Vazgeç" or t in ["Ambarı aç", "Siparişleri aç"]: bg = "#6b5a48"; yz = "#fff3d6"; kenar = ""
	elif t.begins_with("⬆") or t.begins_with("Seviye") or t.ends_with(" topla") or t.contains("Asfalta") or t.contains("asfaltla"): bg = "#eab04a"; yz = "#3b2414"; kenar = ""
	elif t in ["Muhtar köyü düzenlesin", "İmar planı yap"] or t.begins_with("Otomatik") or t.begins_with("Kendi kendine") or t.begins_with("Topla") or t.begins_with("Hasat") or t.begins_with("Ek ") or t.contains("Besle"): bg = "#4fa83a"; yz = "#ffffff"; kenar = ""
	var st := StyleBoxFlat.new(); st.bg_color = Color.html(bg); st.set_corner_radius_all(20); st.content_margin_left = 14; st.content_margin_right = 14; st.content_margin_top = 10; st.content_margin_bottom = 10
	if kenar != "": st.border_color = Color.html(kenar); st.set_border_width_all(3)
	st.shadow_color = Color.html(bg).darkened(0.35) if kenar == "" else Color.html("#a8864c"); st.shadow_offset = Vector2(0, 5)
	var st2: StyleBoxFlat = st.duplicate(); st2.bg_color = Color.html(bg).darkened(0.1)
	var dis: StyleBoxFlat = st.duplicate(); dis.bg_color = Color(Color.html(bg), 0.55); dis.shadow_offset = Vector2.ZERO
	for d in ["normal", "hover", "focus"]: bt.add_theme_stylebox_override(d, st)
	bt.add_theme_stylebox_override("pressed", st2); bt.add_theme_stylebox_override("disabled", dis)
	for c in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]: bt.add_theme_color_override(c, Color.html(yz))
	bt.add_theme_color_override("font_disabled_color", Color(Color.html(yz), 0.75))
func ciftlik_eylem(b: Dictionary):
	for c in eylem_kutu.get_children(): c.queue_free()
	var klv := int(kayit_v.get("lv", 1) if kayit_v.get("lv") != null else 1)
	if b["tip"] in YOL_TIP: yol_eylem(b, klv); return
	isci_eylem(b)
	if b.get("insa") == null: topla_eylem(b); bina_bilgi(b)
	if b.get("hasar", false) == true and b.get("insa") == null:
		etiket(eylem_kutu, "Çatı akıyor: içinde yarı yarıya insan kalabiliyor.", 24, Color(0.6, 0.3, 0.05))
		eylem_dugme("🔨 İmeceye çağır · 12 odun", func(): imece_cagir(b))
	if yangin_bina() == b:
		etiket(eylem_kutu, "Bina yanıyor! Üretim durdu.", 26, Color(0.75, 0.15, 0.05))
		if itfaiye_var(): etiket(eylem_kutu, "İtfaiye yolda…", 24)
		else: eylem_dugme("Köylülerle söndür · 20 altın", func():
			if float(kayit_v["res"]["altin"]) < 20: bildir("20 altın lazım"); return
			kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) - 20; yangin_sondur("koylu"); ust_guncelle())
	if b["tip"] == "belediye" and b.get("insa") == null:
		etiket(eylem_kutu, "Kasa: %d altın · vergi geliri %d/dk · bakım %d/dk" % [int(float(kayit_v.get("kasa", 0) if kayit_v.get("kasa") != null else 0)), int(vergi_geliri() * float(vergi_kademe()["k"])), int(belediye_gider())], 24, Color(0.25, 0.17, 0.1))
		var vh := HBoxContainer.new(); vh.add_theme_constant_override("separation", 8); eylem_kutu.add_child(vh)
		for v in ["dusuk", "orta", "yuksek"]:
			var vb_ := Button.new(); vb_.text = "Vergi: " + VERGI[v]["ad"]; vb_.toggle_mode = true; vb_.button_pressed = (kayit_v.get("vergi", "orta") if kayit_v.get("vergi") != null else "orta") == v
			vb_.add_theme_font_size_override("font_size", 22); vb_.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			var vv: String = v; var bb3 := b; vb_.pressed.connect(func(): kayit_v["vergi"] = vv; kayit_yaz_koy(); bina_goster(bb3)); vh.add_child(vb_)
	var cit_v = ek_bul(int(b["x"]), int(b["z"]), "cit")
	if cit_v is Dictionary and b["tip"] != "cit":
		var cd: Dictionary = cit_v; var bb2 := b
		eylem_dugme("🪵 Çiti kaldır", func(): cit_kaldir(cd, bb2))
	var bt_: Dictionary = b
	var hb := HBoxContainer.new(); hb.add_theme_constant_override("separation", 10)
	var yik_yok: bool = (b["tip"] == "ev" and sayi("ev") <= 1) or b["tip"] in ["ambar", "cadir"]
	var bd: Dictionary = BINA_BILGI.get(b["tip"], {}); var donebilir: bool = not bd.get("su", false) and not bd.get("deniz", false) and not bd.get("dag", false) and b["tip"] != "bahce" and b.get("insa") == null
	for d in [["Yık", func(): yik_sor(bt_)], ["↔ Taşı", func(): tasi_basla(bt_)], ["↻", func(): bina_dondur(bt_)]]:
		if d[0] == "Yık" and yik_yok: continue
		if d[0] == "↻" and not donebilir: continue
		var bt := Button.new(); bt.text = d[0]; bt.add_theme_font_size_override("font_size", 25 if d[0] != "↻" else 30); bt.custom_minimum_size = Vector2(64 if d[0] == "↻" else 0, 76); bt.size_flags_horizontal = Control.SIZE_EXPAND_FILL if d[0] != "↻" else Control.SIZE_FILL; bt.pressed.connect(d[1]); hb.add_child(bt); web_stil(bt)
	var ml_ := max_lv(b)
	if b.get("insa") == null and int(b.get("lv", 1)) < ml_ and b["tip"] != "tarla":
		var c := yuk_maliyet(b["tip"], int(b.get("lv", 1)) + 1); var bb := b
		var yt := true
		for k in c: if sahip(k) < float(c[k]): yt = false
		hb.add_child(_seviye_dugme(int(b.get("lv", 1)) + 1, c, yt, func(): yukselt(bb)))
	eylem_kutu.add_child(hb); hb.set_meta("yik_satir", true)
	if b.get("insa") != null:
		var ins: Dictionary = b["insa"]
		var pb := ProgressBar.new(); pb.max_value = float(ins["top"]); pb.value = float(ins["t"]); pb.show_percentage = false; pb.custom_minimum_size = Vector2(0, 26); eylem_kutu.add_child(pb)
		eylem_dugme("%s… %s kaldı" % ["Yükseltiliyor" if int(ins["hedef"]) > 1 else "İnşa ediliyor", sure_yazi(int(ceil(float(ins["top"]) - float(ins["t"]))))], func(): pass, false)
		return
	if b["tip"] == "tarla":
		var as_ := ekin_asama(b)
		if as_ < 0:
			# web ekimAc: "Bu tarla" / "Boş tarlaların hepsi", seviyeye göre sıralı ekin listesi
			var bos: int = kayit_v["b"].filter(func(q): return q["tip"] == "tarla" and q.get("insa") == null and not q.get("ekin") is Dictionary).size()
			var hepsi: bool = kayit_v.get("ekimHepsi", false) == true and bos > 1
			if bos > 1:
				var hbe := HBoxContainer.new(); hbe.add_theme_constant_override("separation", 8); eylem_kutu.add_child(hbe)
				for d in [["Bu tarla", false], ["Boş tarlaların hepsi (%d)" % bos, true]]:
					var tb := Button.new(); tb.text = d[0]; tb.toggle_mode = true; tb.button_pressed = (d[1] == hepsi); tb.add_theme_font_size_override("font_size", 24); tb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
					var h_: bool = d[1]; var bb_ := b
					tb.pressed.connect(func(): kayit_v["ekimHepsi"] = h_; bina_goster(bb_)); hbe.add_child(tb)
			var sc := ScrollContainer.new(); sc.custom_minimum_size = Vector2(0, 260); eylem_kutu.add_child(sc)
			var vb := VBoxContainer.new(); vb.size_flags_horizontal = Control.SIZE_EXPAND_FILL; sc.add_child(vb)
			var tipler: Array = VERI["ekin"].keys(); tipler.sort_custom(func(a, c): return int(VERI["ekin"][a]["lv"]) < int(VERI["ekin"][c]["lv"]))
			for tip in tipler:
				var e: Dictionary = VERI["ekin"][tip]; var kilit: bool = int(e["lv"]) > klv
				var bt := Button.new(); bt.add_theme_font_size_override("font_size", 25); bt.alignment = HORIZONTAL_ALIGNMENT_LEFT
				bt.text = ("%s · Seviye %d" % [urun_ad(tip), int(e["lv"])]) if kilit else ("%s · %s · %d altın" % [urun_ad(tip), sure_yazi(int(e["sure"])), int(e["tohum"])])
				bt.disabled = kilit
				var tp: String = tip; var bb2 := b
				bt.pressed.connect(func(): ekim_yap(bb2, tp, hepsi)); vb.add_child(bt)
		elif as_ < 2:
			var kalan: float = (float(b["ekin"]["bit"]) - simdi_ms()) / 1000.0
			eylem_dugme("%s büyüyor · %s kaldı" % [urun_ad(b["ekin"]["tip"]), sure_yazi(int(kalan))], func(): pass, false)
		else:
			eylem_dugme("Hasat et (+2 %s)" % urun_ad(b["ekin"]["tip"]), func(): hasat(b))
	elif VERI.get("tarif", {}).has(b["tip"]):
		uretim_eylem(b, klv)
	elif VERI["hayvan"].has(b["tip"]):
		var H: Dictionary = VERI["hayvan"][b["tip"]]
		hayvan_hazirla(b)
		var ac := 0; var uret := 0; var hazir := 0; var t := simdi_ms()
		for h in b["hayvan"]:
			if kayip_mi(h): continue
			if h.get("bit") == null: ac += 1
			elif float(h["bit"]) <= t: hazir += 1
			else: uret += 1
		var yem_var := int(kayit_v.get("env", {}).get(H["yem"], 0))
		# web .hayvanlar: her hayvan küçük kart (hayvan ikonu + kalan süre / Aç / hazır), altta yan yana Besle (yem ikonu + adet) ve Topla
		var hf := HFlowContainer.new(); hf.add_theme_constant_override("h_separation", 12); hf.add_theme_constant_override("v_separation", 12); eylem_kutu.add_child(hf)
		var tur: String = str(VERI["hayvan"][b["tip"]].get("tur", ""))
		for h in b["hayvan"]:
			if kayip_mi(h): continue
			var durum_ := "ac" if h.get("bit") == null else ("hazir" if float(h["bit"]) <= t else "")
			var kt := PanelContainer.new(); kt.custom_minimum_size = Vector2(116, 0)
			var ks := StyleBoxFlat.new(); ks.bg_color = Color.html("#f1fbe8") if durum_ == "hazir" else Color.html("#fffaf0"); ks.border_color = Color.html("#5aa83a") if durum_ == "hazir" else (Color.html("#e0a050") if durum_ == "ac" else Color.html("#d6c08e"))
			ks.set_border_width_all(4); ks.set_corner_radius_all(22); ks.content_margin_top = 6; ks.content_margin_bottom = 6; kt.add_theme_stylebox_override("panel", ks); hf.add_child(kt)
			var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 0); kt.add_child(v)
			var ik := urun_ikon("hv_" + tur, 44); ik.size_flags_horizontal = Control.SIZE_SHRINK_CENTER; v.add_child(ik)
			var yz := "Aç" if durum_ == "ac" else ("hazır" if durum_ == "hazir" else sure_kisa(int(ceil((float(h["bit"]) - t) / 1000.0))))
			var l := etiket(v, yz, 21, Color.html("#4a3218")); l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l.autowrap_mode = TextServer.AUTOWRAP_OFF
		var dg := HBoxContainer.new(); dg.add_theme_constant_override("separation", 12); eylem_kutu.add_child(dg)
		var bok: bool = ac > 0 and yem_var > 0
		var bb_ := web_dugme("Besle (%s)" % kisalt(float(yem_var)), "#4fa83a" if bok else "#b5c9a8", "#ffffff"); bb_.icon = load("res://ikon/urun/%s.png" % H["yem"]); bb_.expand_icon = false; bb_.add_theme_constant_override("icon_max_width", 34)
		bb_.disabled = not bok; bb_.size_flags_horizontal = Control.SIZE_EXPAND_FILL; bb_.custom_minimum_size.y = 72; bb_.pressed.connect(func(): besle(b)); dg.add_child(bb_)
		var tb := web_dugme("Topla" + ((" (%d)" % hazir) if hazir > 0 else ""), "#eab04a" if hazir > 0 else "#ecdcb4", "#3b2414"); tb.disabled = hazir <= 0; tb.size_flags_horizontal = Control.SIZE_EXPAND_FILL; tb.custom_minimum_size.y = 72
		tb.pressed.connect(func(): hayvan_topla(b)); dg.add_child(tb)
func yuk_maliyet(tip: String, lv: int) -> Dictionary:
	# web yukMaliyet ile aynı
	var c := {}; var k := 1.5 if lv == 2 else (2.5 if lv == 3 else 2.5 * pow(1.55, lv - 3))
	var cost: Dictionary = BINA_BILGI[tip].get("cost", {})
	for r in cost: c[r] = int(round(float(cost[r]) * k))
	c["alet"] = int(c.get("alet", 0)) + (2 if lv == 2 else (6 if lv == 3 else 6 + 4 * (lv - 3)))
	if tip == "ambar":
		if lv <= 4: c.erase("alet")
		else: c["alet"] = 3 * (lv - 4)
	if tip == "ev" and lv >= 4: c["tas"] = 25 * (lv - 3); c["kereste"] = 4 * (lv - 3)
	return c
func yukselt(b: Dictionary):
	var lv := int(b.get("lv", 1)); var c := yuk_maliyet(b["tip"], lv + 1)
	for k in c: if sahip(k) < float(c[k]): eksik_goster(c, "Seviye %d için" % (lv + 1)); return
	for k in c: harca(k, float(c[k]))
	b["insa"] = {"t": 0.0, "top": round(float(BINA_BILGI[b["tip"]].get("sure", 5)) * (1.5 if lv == 1 else 2.2)), "hedef": lv + 1}; _say_k = []
	bina_gorunum(b); ust_guncelle(); kayit_yaz_koy(); bina_goster(b)
var secili_b = null
func insa_adim(dt: float):
	var yenile: bool = secili_b != null and secili_b.get("insa") != null
	for b in kayit_v.get("b", []):
		if b.get("insa") == null: continue
		# web insaAdim: kazma kürekle çalışan köylü varsa hızlı, yoksa yavaş ilerler
		var ih := insa_ihtiyac(b); var ii := int(insa_isci.get(int(b["id"]), 0))
		var hz: float = 1.0 if ih == 0 else 0.35 + 0.65 * min(1.0, float(ii) / ih)
		var ins: Dictionary = b["insa"]; ins["t"] = float(ins["t"]) + dt * hz
		if float(ins["t"]) >= float(ins["top"]):
			var yeni: bool = int(ins["hedef"]) == 1
			b["lv"] = int(ins["hedef"]); b["insa"] = null; _say_k = []; _hesap_k = []; bina_hazirla(b); ses("tamam")
			etiket_uc(bina_merkez(b) + Vector3(0, 0.9, 0), ("⬆ " if int(b["lv"]) > 1 else "✔ ") + str(BINA_BILGI.get(b["tip"], {}).get("ad", b["tip"])), "", true)
			if b["tip"] == "teras": yol_yenile()  # teraslı ev prosedürel çizilir
			if b["tip"] == "bahce" and int(b["lv"]) == 3: bina_kaldir_dunya(b); bina_ciz_tek(b)  # web: seviye 3 bahçe modeli
			bina_gorunum(b)
			var tip: String = b["tip"]; var boy: int = BOY.get(tip, 1)
			var m := Vector3(b["x"] + boy / 2.0 - YARI, 0, b["z"] + boy / 2.0 - YARI)
			if tip in HAYVAN_TUR: hayvan_koy(tip, m, HAYVAN_TUR[tip][1] if yeni else 1, int(b["id"]))
			if tip == "tarla" and yeni: ekin_yenile(b)
			kayit_yaz_koy()
		else: bina_gorunum(b)
	if yenile and bilgi_panel.visible: bina_goster(secili_b)
func bina_gorunum(b: Dictionary):
	# web binaCiz: inşaatta iskele, yeni binada gövde yerden yükselir; apartman 4-5. kat
	var d = bina_dugum.get(int(b["id"])); if d == null: return
	var kok: Node3D = d.kok; var s: Node3D = d.s; var o: float = d.o
	var ins = b.get("insa"); var lvg := int(b.get("lv", 1))
	if ins != null and int(ins["hedef"]) > 1: lvg = int(ins["hedef"]) - 1
	var sy := 1.0
	if b["tip"] == "apartman" and lvg > 3: sy = 1.0 + (lvg - 3) / 3.0
	if ins != null and int(ins["hedef"]) == 1: sy *= 0.08 + 0.92 * clamp(float(ins["t"]) / float(ins["top"]), 0.0, 1.0)
	s.scale = Vector3(o, o * sy, o)
	var isk = kok.get_node_or_null("insa_iskele")
	if ins != null and isk == null:
		isk = iskele_yap(BOY.get(b["tip"], 1)); isk.name = "insa_iskele"; kok.add_child(isk)
	elif ins == null and isk != null: isk.queue_free(); kok.remove_child(isk)
	bina_sus(b, kok)
	parca_kirli(int(b["id"]))
var _isk_malz: Array = []
func iskele_yap(boy: int) -> Node3D:
	# web iskele(): dört direk, iki kat kuşak, çapraz destek
	if _isk_malz.is_empty(): _isk_malz = [malz_yap("6b4e32"), malz_yap("8a6a45")]
	var n := Node3D.new(); var h := 0.7; var w := boy * 0.46
	var kut := func(sx: Vector3, p: Vector3, mt: Material, rz := 0.0):
		var mi := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = sx; mi.mesh = bm; mi.material_override = mt; mi.position = p; mi.rotation.z = rz; n.add_child(mi)
	for sx in [-1, 1]:
		for sz in [-1, 1]: kut.call(Vector3(0.035, h, 0.035), Vector3(sx * w, h / 2, sz * w), _isk_malz[0])
	for y in [0.3, 0.62]:
		for sz in [-1, 1]:
			kut.call(Vector3(w * 2 + 0.06, 0.03, 0.08), Vector3(0, y, sz * w), _isk_malz[1])
			kut.call(Vector3(0.08, 0.03, w * 2 + 0.06), Vector3(sz * w, y, 0), _isk_malz[1])
	kut.call(Vector3(0.025, 0.7, 0.025), Vector3(0, 0.35, w), _isk_malz[0], 0.9)
	return n
func sahip(k: String) -> float:
	if k in ["altin", "odun", "tas"]: return float(kayit_v["res"].get(k, 0))
	return float(kayit_v.get("env", {}).get(k, 0))
func harca(k: String, n: float):
	if k in ["altin", "odun", "tas"]: kayit_v["res"][k] = float(kayit_v["res"].get(k, 0)) - n
	else: env_ekle(k, -int(n))
func girdi_yazi(g: Dictionary) -> String:
	var l := []
	for k in g: l.append("%d %s" % [int(g[k]), {"odun": "odun", "tas": "taş", "altin": "altın"}.get(k, urun_ad(k).to_lower())])
	return " + ".join(l)
func uretim_eylem(b: Dictionary, klv: int):
	# web TARIF paneli: her tarif krem kart (ürün ikonu, ad, süre, girdi ikonları, yeşil "Üret"); altında sıra kutucukları
	if not b.get("kuyruk") is Array: b["kuyruk"] = []
	var t := simdi_ms(); var hazir := 0
	for q in b["kuyruk"]:
		if float(q["bit"]) <= t: hazir += 1
	var kmax := 2 + int(b.get("lv", 1))
	if hazir > 0: eylem_dugme("Topla (%d ürün)" % hazir, func(): uretim_topla(b))
	for r in VERI["tarif"][b["tip"]]:
		if int(r.get("lv", 0)) > klv: continue
		var yeter_ := true
		for k in r["girdi"]:
			if sahip(k) < float(r["girdi"][k]): yeter_ = false
		var rr: Dictionary = r
		var kart := PanelContainer.new(); var ks := StyleBoxFlat.new(); ks.bg_color = Color.html("#fffaf0"); ks.border_color = Color.html("#c9a868"); ks.set_border_width_all(3); ks.set_corner_radius_all(22)
		ks.content_margin_left = 16; ks.content_margin_right = 12; ks.content_margin_top = 8; ks.content_margin_bottom = 8; kart.add_theme_stylebox_override("panel", ks); eylem_kutu.add_child(kart)
		var h := HBoxContainer.new(); h.add_theme_constant_override("separation", 8); kart.add_child(h)
		h.add_child(urun_ikon(r["urun"], 40))
		var ad := etiket(h, urun_ad(r["urun"]), 28, Color.html("#4a3218")); ad.autowrap_mode = TextServer.AUTOWRAP_OFF
		var sn := int(r["sure"]); var su := etiket(h, "%d:%02d" % [sn / 60, sn % 60], 20, Color(0.29, 0.2, 0.09, 0.75)); su.autowrap_mode = TextServer.AUTOWRAP_OFF
		var ara := Control.new(); ara.custom_minimum_size = Vector2(14, 0); h.add_child(ara)
		for k in r["girdi"]:
			h.add_child(urun_ikon(k, 30))
			var gl := etiket(h, str(int(r["girdi"][k])), 26, Color.html("#4a3218") if sahip(k) >= float(r["girdi"][k]) else Color.html("#c0392b")); gl.autowrap_mode = TextServer.AUTOWRAP_OFF
		var bos := Control.new(); bos.size_flags_horizontal = Control.SIZE_EXPAND_FILL; h.add_child(bos)
		var ok: bool = yeter_ and b["kuyruk"].size() < kmax
		var ub := web_dugme("Üret", "#4fa83a" if ok else "#b5c9a8", "#ffffff"); ub.disabled = not ok; ub.pressed.connect(func(): uretim_ekle(b, rr)); h.add_child(ub)
	# sıra kutucukları: ilk üründe kalan süre ve ilerleme çubuğu, gerisi "Sırada", boş yerler soluk
	var sh := HBoxContainer.new(); sh.add_theme_constant_override("separation", 12); eylem_kutu.add_child(sh)
	for i in kmax:
		var kt := PanelContainer.new(); kt.size_flags_horizontal = Control.SIZE_EXPAND_FILL; kt.custom_minimum_size = Vector2(0, 96)
		var ts := StyleBoxFlat.new(); ts.bg_color = Color.html("#fffaf0") if i < b["kuyruk"].size() else Color(1, 0.98, 0.94, 0.45); ts.border_color = Color.html("#c9a868"); ts.set_border_width_all(3); ts.set_corner_radius_all(20)
		kt.add_theme_stylebox_override("panel", ts); sh.add_child(kt)
		var v := VBoxContainer.new(); v.alignment = BoxContainer.ALIGNMENT_CENTER; v.add_theme_constant_override("separation", 0); kt.add_child(v)
		if i < b["kuyruk"].size():
			var q: Dictionary = b["kuyruk"][i]
			var ik := urun_ikon(q["u"], 38); ik.size_flags_horizontal = Control.SIZE_SHRINK_CENTER; v.add_child(ik)
			var kal := int(ceil((float(q["bit"]) - t) / 1000.0))
			var yz := "Hazır" if kal <= 0 else ("%dsn" % kal if i == 0 or float(q["bas"]) <= t else "Sırada")
			var l := etiket(v, yz, 21, Color.html("#4a3218")); l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l.autowrap_mode = TextServer.AUTOWRAP_OFF
			if kal > 0 and float(q["bas"]) <= t:
				var pb := ColorRect.new(); pb.color = Color.html("#4fa83a"); pb.custom_minimum_size = Vector2(0, 6)
				var oran: float = clamp((t - float(q["bas"])) / max(1.0, float(q["bit"]) - float(q["bas"])), 0.0, 1.0)
				pb.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN; pb.custom_minimum_size.x = 180 * oran; v.add_child(pb)
func uretim_ekle(b: Dictionary, r: Dictionary):
	for k in r["girdi"]: harca(k, float(r["girdi"][k]))
	var son := simdi_ms()
	if b["kuyruk"].size() > 0: son = max(son, float(b["kuyruk"][-1]["bit"]))
	var hz := 1.0
	if BINA_BILGI[b["tip"]].get("isci", false): hz = max(1.0, 0.4 + 0.6 * calisan(b))
	b["kuyruk"].append({"u": r["urun"], "bas": son, "bit": son + float(r["sure"]) * 1000.0 / hz})
	ust_guncelle(); kayit_yaz_koy(); bina_goster(b)
func uretim_topla(b: Dictionary): uretim_topla_s(b); ust_guncelle(); kayit_yaz_koy(); bina_goster(b)
func uretim_topla_s(b: Dictionary) -> int:
	var t := simdi_ms(); var n := 0; var xp := 0.0
	while b.get("kuyruk", []).size() > 0 and float(b["kuyruk"][0]["bit"]) <= t:
		var q = b["kuyruk"].pop_front(); env_ekle(q["u"], 1); n += 1; xp += float(VERI["urun"].get(q["u"], {}).get("xp", 0))
		etiket_uc(bina_merkez(b) + Vector3(0, 0.7 + n * 0.15, 0), "+1", str(q["u"]), true)
	if n > 0:
		xp_ekle(xp)
		if b["tip"] in ["fabrika", "mandira", "keresteci"] and nakliye_is.size() < 6 and kasaba_mi():
			var og = null
			for q in kayit_v["b"]:
				if q["tip"] == "otogar" and q.get("insa") == null: og = q; break
			nakliye_iste(b, og if og != null else nak_kaynak({}, b))
	return n

func sure_yazi(sn: int) -> String:
	if sn >= 3600: return "%d sa %d dk" % [sn / 3600, (sn % 3600) / 60]
	if sn >= 60: return "%d dk %d sn" % [sn / 60, sn % 60]
	return "%d sn" % max(0, sn)
func ek(b: Dictionary, tip: String) -> bool:
	# web ek(): tohum parası, gübre varsa %20 kısa sürer
	var e: Dictionary = VERI["ekin"][tip]
	if b.get("insa") != null or b.get("ekin") is Dictionary: return false
	if float(kayit_v["res"].get("altin", 0)) < float(e["tohum"]): return false
	kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) - float(e["tohum"])
	var gub := 1.0
	if int(kayit_v.get("env", {}).get("gubre", 0)) >= 1: env_ekle("gubre", -1); gub = 0.8
	var kis_y := (1.6 if float(mevsim()["kis"]) > 0.5 and not b.get("sera", false) else 1.0) * (1.4 if hava() == "kuraklik" and not kuyu_var() else 1.0)
	gub *= kis_y
	var t := simdi_ms(); b["ekin"] = {"tip": tip, "bas": t, "bit": t + float(e["sure"]) * 1000.0 * gub, "gubre": gub < 1.0}
	ekin_yenile(b); return true
func ekim_yap(b: Dictionary, tip: String, hepsi: bool):
	var hedefler: Array = kayit_v["b"].filter(func(q): return q["tip"] == "tarla" and q.get("insa") == null and not q.get("ekin") is Dictionary) if hepsi else [b]
	var n := 0
	for q in hedefler:
		if not ek(q, tip): break
		n += 1
	if n == 0: bildir("Tohum için altın yetmiyor"); return
	bildir("%d tarlaya %s ekildi" % [n, urun_ad(tip).to_lower()]); ust_guncelle(); kayit_yaz_koy(); bilgi_panel.visible = false
# web otoTopla: çiftçiler olgun tarlayı biçer, aynı tohumu yeniden eker (tohum parası düşer)
var _oto_say := 0
func hazirla_hepsi():
	for b in kayit_v.get("b", []): if b.get("insa") == null: bina_hazirla(b)
var _ot_tur := {}
var _rh_tl := []
var _rh_tl_k := [-1]
func _ot_tur_kur():
	for t in BINA_BILGI.keys() + VERI["hayvan"].keys() + VERI["tarif"].keys() + VERI.get("agac", {}).keys() + VERI.get("topla", {}).keys() + ["ev"]:
		_ot_tur[t] = 1 if VERI["hayvan"].has(t) else (2 if VERI["tarif"].has(t) else (3 if VERI.get("agac", {}).has(t) else (4 if VERI.get("topla", {}).has(t) else (5 if t == "ev" else 0))))
func oto_topla():
	var n_top := 0; _sessiz_topla = true  # web sessizTopla: otomatik toplamada uçan yazı yok
	for b in (kayit_v.get("b", []) if kayit_v.get("otoTopla") != false else []):
		if b["tip"] != "tarla" or b.get("insa") != null or b.get("otoKapali", false) == true: continue
		if not b.get("ekin") is Dictionary or ekin_asama(b) != 2: continue
		var tip: String = b["ekin"]["tip"]; env_ekle(tip, 2); b["ekin"] = null; n_top += 1
		xp_ekle(float(VERI["urun"].get(tip, {}).get("xp", 0)) * 2)
		if VERI["ekin"].has(tip) and int(VERI["ekin"][tip].get("lv", 1)) <= klv(): ek(b, tip)
		ekin_yenile(b)
	if kayit_v.get("otoTopla") != false:
		# bina türünün toplama çeşidi önbellekte (2.900 binalı köyde her binada beş sözlük araması ~7 ms tutuyordu); sıra ve kural aynı
		if _ot_tur.is_empty(): _ot_tur_kur()
		var ts := simdi_ms()
		for b in kayit_v["b"]:
			var tur: int = _ot_tur.get(b["tip"], 0)
			if tur == 0 or b.get("insa") != null or b.get("otoKapali", false) == true: continue
			if tur == 1:
				if b.get("hayvan") is Array: n_top += hayvan_topla_s(b)
			elif tur == 2:
				if b.get("kuyruk") is Array: n_top += uretim_topla_s(b)
			elif tur == 3:
				if b.get("meyve") != null and ts >= float(b["meyve"]): n_top += agac_topla_s(b)
			elif tur == 4: n_top += kovan_topla_s(b)
			else:
				var th = b.get("tarh")
				if not th is Dictionary or ts - float(th["son"]) >= TARH_SURE * 1000.0: n_top += tarh_topla(b)
	_sessiz_topla = false
	if n_top > 0: ust_guncelle(); kayit_yaz_koy()
	if _oto_uretim_sonra: return  # üretim ve dükkân saati bir sonraki karede (_tik_asama 4)
	hesapla(); oto_uretim(); _oto_dukkan()
var _oto_uretim_sonra := false
func _oto_dukkan():
	if not mesaide():
		for b in kayit_v["b"]:
			if not b["tip"] in DUKKAN or b.get("insa") != null: continue
			if b.get("kovan") is Dictionary: b["kovan"]["son"] = float(b["kovan"]["son"]) + 3000.0
			for q in b.get("kuyruk", []):
				if float(q["bas"]) > simdi_ms(): q["bas"] = float(q["bas"]) + 3000.0
				if float(q["bit"]) > simdi_ms(): q["bit"] = float(q["bit"]) + 3000.0
func hasat(b: Dictionary):
	if ekin_asama(b) != 2: return
	env_ekle(b["ekin"]["tip"], 2); b["ekin"] = null
	ekin_yenile(b); ust_guncelle(); kayit_yaz_koy(); bina_goster(b)
func hayvan_hazirla(b: Dictionary):
	var H: Dictionary = VERI["hayvan"][b["tip"]]
	if not b.get("hayvan") is Array: b["hayvan"] = []
	var n: int = int(H["adet"]) + int(b.get("lv", 1)) - 1
	while b["hayvan"].size() < n: b["hayvan"].append({"bit": null})
func kayip_hayvan_adim():
	# kaçan inek: kayıp süresince ahırda görünmez, süre dolunca kendi döner
	var bm := {}
	for b in kayit_v["b"]:
		if b.get("hayvan") is Array: bm[int(b["id"])] = b
	var t := simdi_ms()
	for h in hayvanlar:
		var b = bm.get(int(h.get("bid", 0)))
		if b == null or int(h.get("j", 0)) >= b["hayvan"].size(): continue
		var e: Dictionary = b["hayvan"][int(h["j"])]
		if e.get("kayip") == null: continue
		if float(e["kayip"]) > t:
			if not h.has("sahneP"): h.d.visible = false
		else:
			e.erase("kayip"); h.d.visible = true; h.d.position = h.m + Vector3(0, 0.04, 0.4)
			gazete("🐄 Kaçan inek kendi kendine ahıra döndü, köylüler sevindi."); kayit_yaz_koy()
func kayip_mi(h: Dictionary) -> bool: return float(h.get("kayip", 0) if h.get("kayip") != null else 0) > simdi_ms()
func besle(b: Dictionary):
	var H: Dictionary = VERI["hayvan"][b["tip"]]; var env: Dictionary = kayit_v.get("env", {}); var nb := 0
	for h in b["hayvan"]:
		if h.get("bit") != null or kayip_mi(h): continue
		if int(env.get(H["yem"], 0)) < 1: break
		env_ekle(H["yem"], -1); h["bit"] = simdi_ms() + float(H["sure"]) * 1000.0; nb += 1
	if nb > 0: etiket_uc(bina_merkez(b) + Vector3(0, 0.6, 0), "−%d" % nb, str(H["yem"]))
	kayit_yaz_koy(); bina_goster(b)
func hayvan_topla(b: Dictionary): hayvan_topla_s(b); ust_guncelle(); kayit_yaz_koy(); bina_goster(b)
func hayvan_topla_s(b: Dictionary) -> int:
	var H: Dictionary = VERI["hayvan"][b["tip"]]; var t := simdi_ms(); var n := 0
	for h in b.get("hayvan", []):
		if h.get("bit") != null and float(h["bit"]) <= t: h["bit"] = null; n += 1
	if n > 0: env_ekle(H["urun"], n); xp_ekle(float(VERI["urun"].get(H["urun"], {}).get("xp", 0)) * n); etiket_uc(bina_merkez(b) + Vector3(0, 0.6, 0), "+%d" % n, str(H["urun"]), true)
	return n
# --- ağaç ve kovan (web agacTopla/kovanSay/kovanTopla), DUKKAN mesai dışı bekler
const DUKKAN := ["kuyumcu", "bakkal", "berber", "elektrikci", "bobinaj", "torna", "cnc", "keresteci", "demirci"]
func bina_hazirla(b: Dictionary):
	var t: String = b["tip"]
	if VERI.get("agac", {}).has(t) and b.get("meyve") == null: b["meyve"] = simdi_ms() + float(VERI["agac"][t]["sure"]) * 1000.0
	if VERI.get("topla", {}).has(t) and not b.get("kovan") is Dictionary: b["kovan"] = {"son": simdi_ms()}
	if VERI["tarif"].has(t) and not b.get("kuyruk") is Array: b["kuyruk"] = []
func topla_sure(b: Dictionary) -> float:
	var K: Dictionary = VERI["topla"][b["tip"]]
	var s := float(K["sure"])
	if BINA_BILGI.get(b["tip"], {}).get("isci", false): s = s / max(1.0, 0.4 + 0.6 * calisan(b))
	return s * memnun_carpani()
func kovan_say(b: Dictionary) -> int:
	if not b.get("kovan") is Dictionary: b["kovan"] = {"son": simdi_ms()}
	var K: Dictionary = VERI["topla"][b["tip"]]
	return min(int(K["max"]) + int(b.get("lv", 1)) - 1, int(floor((simdi_ms() - float(b["kovan"]["son"])) / (topla_sure(b) * 1000.0))))
func kovan_topla_s(b: Dictionary) -> int:
	var n := kovan_say(b); if n <= 0: return 0
	var K: Dictionary = VERI["topla"][b["tip"]]; env_ekle(K["urun"], n)
	b["kovan"]["son"] = simdi_ms() if n >= int(K["max"]) + int(b.get("lv", 1)) - 1 else float(b["kovan"]["son"]) + n * topla_sure(b) * 1000.0
	xp_ekle(float(VERI["urun"].get(K["urun"], {}).get("xp", 0)) * n); etiket_uc(bina_merkez(b) + Vector3(0, 0.6, 0), "+%d" % n, str(K["urun"]), true); return n
func agac_topla_s(b: Dictionary) -> int:
	var A: Dictionary = VERI["agac"][b["tip"]]
	if b.get("meyve") == null or simdi_ms() < float(b["meyve"]): return 0
	var g := int(A["adet"]); env_ekle(A["urun"], g)
	b["meyve"] = simdi_ms() + float(A["sure"]) * 1000.0; xp_ekle(float(VERI["urun"].get(A["urun"], {}).get("xp", 0)) * g); etiket_uc(bina_merkez(b) + Vector3(0, 0.9, 0), "+%d" % g, str(A["urun"]), true); return g
func topla_eylem(b: Dictionary):
	var t: String = b["tip"]; var bk := b
	if VERI.get("topla", {}).has(t):
		var K: Dictionary = VERI["topla"][t]; var n := kovan_say(b)
		etiket(eylem_kutu, "%s Biriken %s: %d/%d" % [VERI["urun"].get(K["urun"], {}).get("ik", ""), urun_ad(K["urun"]).to_lower(), n, int(K["max"]) + int(b.get("lv", 1)) - 1], 26, Color(0.25, 0.17, 0.1))
		if n > 0: eylem_dugme("%s topla" % urun_ad(K["urun"]), func(): kovan_topla_s(bk); ust_guncelle(); kayit_yaz_koy(); bina_goster(bk))
		else:
			var ts := topla_sure(b) * 1000.0; var gecen := simdi_ms() - float(b["kovan"]["son"])
			etiket(eylem_kutu, "Sonraki %s: %s" % [urun_ad(K["urun"]).to_lower(), sure_kisa(int(ceil((ts - fmod(gecen, ts)) / 1000.0)))], 22, Color(0.29, 0.2, 0.09, 0.75))
	elif VERI.get("agac", {}).has(t):
		var A: Dictionary = VERI["agac"][t]
		if b.get("meyve") != null and simdi_ms() >= float(b["meyve"]): eylem_dugme("Topla (+%d %s)" % [int(A["adet"]), urun_ad(A["urun"])], func(): agac_topla_s(bk); ust_guncelle(); kayit_yaz_koy(); bina_goster(bk))
		else: etiket(eylem_kutu, str(VERI["urun"].get(A["urun"], {}).get("ik", "")) + " Meyveler olgunlaşıyor: %s" % sure_kisa(int(max(0.0, (float(b.get("meyve", simdi_ms())) - simdi_ms()) / 1000.0))), 26, Color(0.25, 0.17, 0.1))
	if VERI["tarif"].has(t) or VERI["hayvan"].has(t):  # web: yalnız atölye ve hayvan binasında
		var kapali: bool = b.get("otoKapali", false) == true
		eylem_dugme(("🤖 Kendi kendine üretsin: %s" if VERI["tarif"].has(t) else ("🤖 Kendi kendine beslensin: %s" if VERI["hayvan"].has(t) else "Otomatik: %s")) % ("kapalı" if kapali else "açık"), func(): bk["otoKapali"] = not kapali; kayit_yaz_koy(); bina_goster(bk))
func mesaide() -> bool: var h := oyun_saati(); return h >= 8 and h < 18
# web otoUretim: işçisi olan atölye boş sırasını doldurur, hayvanlar ambardaki yemle beslenir (yedek bırakılır)
var _oto_sira := {}
func oto_uretim():
	var istenen := {}
	for sp in kayit_v.get("siparis", []): for k in sp["istek"]: istenen[k] = true
	var yedek := func(k): return 15.0 if k in ["altin", "odun", "tas"] else 2.0
	var yeter_y := func(c):
		for k in c:
			if sahip(k) - float(c[k]) < yedek.call(k): return false
		return true
	var degisti := false
	for b in kayit_v["b"]:
		if b.get("insa") != null or b.get("otoKapali", false) == true: continue
		var t: String = b["tip"]
		if VERI["tarif"].has(t):
			if BINA_BILGI.get(t, {}).get("isci", false) and calisan(b) == 0: continue
			if not b.get("kuyruk") is Array: b["kuyruk"] = []
			var g := 0
			while g < 4 and b["kuyruk"].size() < 2 + int(b.get("lv", 1)):
				var l := []
				for r in VERI["tarif"][t]: if int(r.get("lv", 0)) <= klv() and yeter_y.call(r["girdi"]): l.append(r)
				if l.is_empty(): break
				var once := l.filter(func(r): return istenen.has(r["urun"]))
				var havuz: Array = once if once.size() > 0 else l
				b["otoSira"] = int(b.get("otoSira", 0) if b.get("otoSira") != null else 0) + 1
				var r: Dictionary = havuz[int(b["otoSira"]) % havuz.size()]
				for k in r["girdi"]: harca(k, float(r["girdi"][k]))
				if g == 0 and nakliye_is.size() < 6 and kasaba_mi(): nakliye_iste(nak_kaynak(r["girdi"], b), b)  # kaynak araması yalnız kuyruğa girecekse
				var son := float(b["kuyruk"][-1]["bit"]) if b["kuyruk"].size() > 0 else 0.0
				var bas: float = max(simdi_ms(), son)
				b["kuyruk"].append({"u": r["urun"], "bas": bas, "bit": bas + float(r["sure"]) * 1000.0 / max(1.0, 0.4 + 0.6 * calisan(b))})
				degisti = true; g += 1
		elif VERI["hayvan"].has(t) and b.get("hayvan") is Array:
			var H: Dictionary = VERI["hayvan"][t]
			for h in b["hayvan"]:
				if h.get("bit") != null or kayip_mi(h) or sahip(H["yem"]) - 1 < yedek.call(H["yem"]): continue
				harca(H["yem"], 1); h["bit"] = simdi_ms() + float(H["sure"]) * 1000.0; degisti = true
	if degisti: kayit_yaz_koy()
func ambar_ac():
	# web ambarCiz: alttan krem çekmece; her satırda ürün ikonu, ad, "adet · tanesi X altın", koyu "Sat 1" ve turuncu "Hepsi"
	var env: Dictionary = kayit_v.get("env", {})
	var top := 0
	for k in env: top += int(env[k])
	var liste := panel_alt("Ambar · %s ürün" % noktali(top), "ambar")
	liste.add_theme_constant_override("separation", 0)
	var anahtar := env.keys().filter(func(x): return int(env[x]) > 0)  # web gibi ambardaki sırayla
	for k in anahtar:
		var h := HBoxContainer.new(); h.add_theme_constant_override("separation", 14); h.custom_minimum_size = Vector2(0, 92); liste.add_child(h)
		h.add_child(urun_ikon(k, 56))
		var v := VBoxContainer.new(); v.size_flags_horizontal = Control.SIZE_EXPAND_FILL; v.alignment = BoxContainer.ALIGNMENT_CENTER; v.add_theme_constant_override("separation", 0); h.add_child(v)
		var fiyat := int(VERI["urun"].get(k, {}).get("fiyat", 1))
		etiket(v, urun_ad(k), 28, Color.html("#4a3218"))
		etiket(v, "%s adet · tanesi %d altın" % [noktali(int(env[k])), fiyat], 21, Color(0.29, 0.2, 0.09, 0.75))
		var kk: String = k
		var b1 := web_dugme("Sat 1", "#5a4632", "#fff3d6"); b1.size_flags_vertical = Control.SIZE_SHRINK_CENTER; b1.pressed.connect(func(): ambar_sat(kk, 1)); h.add_child(b1)
		var b2 := web_dugme("Hepsi", "#eab04a", "#3b2414"); b2.size_flags_vertical = Control.SIZE_SHRINK_CENTER; b2.pressed.connect(func(): ambar_sat(kk, -1)); h.add_child(b2)
		var cz := ColorRect.new(); cz.color = Color.html("#d6c08e"); cz.custom_minimum_size = Vector2(0, 2); liste.add_child(cz)
	if anahtar.is_empty(): etiket(liste, "Ambar boş. Tarla ek, hayvan besle!")
func ambar_sat(k: String, n: int):
	var env: Dictionary = kayit_v.get("env", {})
	if int(env.get(k, 0)) <= 0: return
	if n < 0: n = int(env[k])
	harca(k, n); var g := n * int(VERI["urun"].get(k, {}).get("fiyat", 1))
	kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) + g
	bildir("%d %s satıldı: +%d altın" % [n, urun_ad(k).to_lower(), g]); ust_guncelle(); kayit_yaz_koy(); ambar_ac()

# --- iş gücü ve kendiliğinden gelir: web hesapla()/pasifAdim() ile aynı formüller
const YASLI_YAS := 60; const YETISKIN_YAS := 18; const YIL_GUN := 6; const GUN_SN_W := 2880.0; const KESIM_SURE := 30.0
const BS := 14; const SN_ := 9
var durum := {}   # bina id -> {calisan, yer, kuyu, agac, komsu, hiz} (kayda yazılmaz, web'deki b.durum)
var sonuc := {"yer": 0, "isciKul": 0, "evYer": 0, "hiz": {"odun": 0.0, "tas": 0.0}}
func ev_mi(t: String) -> bool: return t in ["ev", "teras", "cadir", "apartman", "site", "rezidans"]
func bina_boy(t: String) -> int: return int(BINA_BILGI.get(t, {}).get("boy", BOY.get(t, 1)))
func bina_mesafe(a: Dictionary, b: Dictionary) -> int:
	var sa := bina_boy(a["tip"]); var sb := bina_boy(b["tip"])
	var dx: int = max(0, max(int(a["x"]), int(b["x"])) - min(int(a["x"]) + sa - 1, int(b["x"]) + sb - 1))
	var dz: int = max(0, max(int(a["z"]), int(b["z"])) - min(int(a["z"]) + sa - 1, int(b["z"]) + sb - 1))
	return max(dx, dz)
func karo_acik(i: int) -> bool:
	var ac = kayit_v.get("ac")
	if not ac is Array: return true
	var s := int(floor(float(i / WN) / BS)) * SN_ + int(floor(float(i % WN) / BS))
	return s < ac.size() and int(ac[s]) == 1
func komsu_say(b: Dictionary, tip: int) -> int:
	var s := bina_boy(b["tip"]); var n := 0
	for z in range(int(b["z"]) - 2, int(b["z"]) + s + 2):
		for x in range(int(b["x"]) - 2, int(b["x"]) + s + 2):
			if x < 0 or z < 0 or x >= WN or z >= WN: continue
			var i := z * WN + x
			if int(arazi_t[i]) == tip and not karo_bina.has(i) and karo_acik(i): n += 1
	return n
func agac_say(b: Dictionary, r := 7) -> int:
	var n := 0
	for z in range(int(b["z"]) - r, int(b["z"]) + r + 1):
		for x in range(int(b["x"]) - r, int(b["x"]) + r + 1):
			if x < 0 or z < 0 or x >= WN or z >= WN: continue
			var i := z * WN + x
			if int(arazi_t[i]) == 2 and not karo_bina.has(i) and karo_acik(i): n += 1
	return n
func isci_istek(b: Dictionary) -> int:
	if b.get("isci") != null: return int(b["isci"])
	return int(b.get("lv", 1)) if b["tip"] == "oduncu" else 1
func isci_max(b: Dictionary) -> int: return min(12, 2 + 2 * int(b.get("lv", 1)))
func calisan(b: Dictionary) -> int: return int(durum.get(int(b["id"]), {}).get("calisan", 0))
func nufus_say() -> int: return max((kayit_v.get("nufus", []) as Array).size(), int(floor(float(kayit_v.get("halk", 0) if kayit_v.get("halk") != null else 0))))
func yas(k: Dictionary) -> int:
	var yg := 0.5 if (kayit_v.get("nufus") != null and kayit_v.get("yasSurum") != 2) else float(YIL_GUN)
	return max(0, int(floor((simdi_ms() / 1000.0 / GUN_SN_W - float(k.get("dogum", 0))) / yg)))
func emekli_say(yer: int) -> int:
	var l := (kayit_v.get("nufus", []) as Array).filter(func(k): return yas(k) >= YETISKIN_YAS and not k.get("asker", false))
	l.sort_custom(func(a, b): return int(a.get("id", 0)) < int(b.get("id", 0)))
	return l.slice(0, min(40, yer)).filter(func(k): return yas(k) >= YASLI_YAS).size()
var _kuyu_imza := -1
var _kuyu_yakin := {}
var _hesap_k := []
var _ev_kb := {}
var _hs_tur := {}
func hesapla(cevrimdisi := false) -> Dictionary:
	# aynı karede ikinci kez çağrılırsa (pasif + oto_topla) yeniden hesaplama
	var hk := [Engine.get_process_frames(), kayit_v["b"].size(), cevrimdisi]
	if not cevrimdisi and hk == _hesap_k and not sonuc.is_empty(): return sonuc
	_hesap_k = hk
	durum.clear()
	# tek geçişte kuyular, evler ve kale; evin kuyu bonusu kuyular/ev yeri değişmedikçe önbellekten (büyük köyde ~6 ms → ~1 ms; formül aynı)
	var kuyular := []; var evler := []; var kale := 0; var iscili := []
	for b in kayit_v["b"]:
		var bt: String = b["tip"]
		var tur: int = _hs_tur.get(bt, -1)
		if tur < 0:
			tur = 1 if bt == "kuyu" else (2 if bt == "kale" else (3 if ev_mi(bt) else 0))
			if BINA_BILGI.get(bt, {}).get("isci", false): tur += 8
			if not BINA_BILGI.is_empty(): _hs_tur[bt] = tur
		if tur >= 8: iscili.append(b)  # işçili binalar yapımdakiler dahil (eskisi gibi)
		if (tur & 7) == 0 or b.get("insa") != null: continue
		if (tur & 7) == 1: kuyular.append(b)
		elif (tur & 7) == 2: kale += 1
		else: evler.append(b)
	# kuyuya en çok 2 kare uzaklıktaki karolar (bina_mesafe <= 2 ile aynı); kuyular değişmedikçe önbellekten
	var kimza := kuyular.size(); for q in kuyular: kimza = kimza * 31 + int(q["x"]) * 7 + int(q["z"])
	if kimza != _kuyu_imza:
		_kuyu_imza = kimza; _kuyu_yakin = {}; _ev_kb = {}
		for q in kuyular:
			for dx in range(-2, 3):
				for dz in range(-2, 3):
					var xx := int(q["x"]) + dx; var zz := int(q["z"]) + dz
					if xx >= 0 and zz >= 0 and xx < WN and zz < WN: _kuyu_yakin[zz * WN + xx] = true
	var kuyu_yakin: Dictionary = _kuyu_yakin
	var yer := 20 * kale
	for b in evler:
		var bt: String = b["tip"]; var bx := int(b["x"]); var bz := int(b["z"])
		var kb := 0
		if bt != "cadir":
			var ak := (bz * WN + bx) * 8 + bina_boy(bt)
			if _ev_kb.has(ak): kb = _ev_kb[ak]
			else:
				var sb := bina_boy(bt)
				for dx in sb:
					for dz in sb:
						if kuyu_yakin.has((bz + dz) * WN + bx + dx): kb = 2
				_ev_kb[ak] = kb
		var lv := int(b.get("lv", 1))
		var y := 2 if bt == "cadir" else (4 + 2 * lv if bt == "apartman" else (20 * lv if bt == "site" else (60 * lv if bt == "rezidans" else 3 * lv + kb)))
		durum[int(b["id"])] = {"yer": y, "kuyu": kb}; yer += y
	var hiz := {"odun": 0.0, "tas": 0.0}
	var ev_yer := yer; var nf := int(floor(nufus_say() * 0.45))
	var kayip := int(kayit_v.get("kayip", 0) if kayit_v.get("kayip") != null else 0)
	var is_gucu: int = max(0, max(yer, nf) - emekli_say(yer) - kayip); var kalan := is_gucu
	iscili.sort_custom(func(a, b): return int(a["id"]) < int(b["id"]))
	var kul := 0
	for b in iscili:
		var ist := isci_istek(b); kul += ist
		var c: int = 0 if b.get("insa") != null else max(0, min(ist, kalan)); kalan -= ist
		var d := {"calisan": c}; durum[int(b["id"])] = d
		var bb: Dictionary = BINA_BILGI[b["tip"]]
		if b["tip"] == "oduncu":
			# oyun açıkken oduncular ağacı tek tek keser (oduncu_adim); kapalıyken web'in çevrimdışı hesabı
			d["agac"] = agac_say(b)
			if cevrimdisi and c > 0 and d["agac"] > 0: hiz["odun"] += (12 + 3 * int(b.get("lv", 1))) / KESIM_SURE * c
			continue
		if c > 0 and bb.has("uret"):
			var kom := komsu_say(b, int(bb.get("komsu", 0))); d["komsu"] = kom
			for r in bb["uret"]:
				var v := (float(bb["uret"][r]) + kom * float(bb.get("kb", 0))) * int(b.get("lv", 1)) * (0.4 + 0.6 * c)
				d["hiz"] = v; hiz[r] = float(hiz.get(r, 0)) + v
	sonuc = {"evYer": max(0, ev_yer - kayip), "hiz": hiz, "yer": is_gucu, "isciKul": kul}
	return sonuc
func pasif_adim(dt: float, cevrimdisi := false):
	if kayit_v.is_empty() or BINA_BILGI.is_empty(): return
	var h: Dictionary = hesapla(cevrimdisi)["hiz"]
	kayit_v["res"]["odun"] = float(kayit_v["res"].get("odun", 0)) + float(h["odun"]) * dt
	kayit_v["res"]["tas"] = float(kayit_v["res"].get("tas", 0)) + float(h["tas"]) * dt
	if cevrimdisi: return
	# web pasifAdim: enerji ve turist geliri hazineye; belediye varsa vergi kasaya, bakım kasadan, kasa taşarsa hazineye
	# enerji geliri ve belediye gideri tek geçişte (aynı formül ve toplama sırası)
	var eg := _enerji_gider()
	var m := muhasebe_carpan(); var diger: float = (float(eg[0]) + turist_geliri()) * m * dt / 60.0
	if not bina_var("belediye"):
		kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) + diger; return
	var gelir := vergi_geliri() * float(vergi_kademe()["k"]) * m; var gider: float = eg[1]
	kayit_v["kasa"] = float(kayit_v.get("kasa", 0) if kayit_v.get("kasa") != null else 0) + (gelir - gider) * dt / 60.0
	var tavan: float = max(500.0, gelir * 5)
	if float(kayit_v["kasa"]) > tavan:
		kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) + float(kayit_v["kasa"]) - tavan; kayit_v["kasa"] = tavan
	kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) + diger
	if float(kayit_v["kasa"]) < 0:
		kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) + float(kayit_v["kasa"]); kayit_v["kasa"] = 0.0
const HIZMET_KAP := {"okul": 3000, "lise": 10000, "saglik": 8000, "hastane": 60000, "karakol": 20000, "itfaiye": 25000, "hamam": 10000}
const YETER_KAP := {"park": 2500, "kahvehane": 2000, "universite": 150000, "stadyum": 150000, "okul": 3000, "lise": 10000, "saglik": 8000, "hastane": 60000, "karakol": 20000, "itfaiye": 25000, "hamam": 10000}
const VERGI := {"dusuk": {"ad": "Düşük", "k": 0.6, "m": 6}, "orta": {"ad": "Orta", "k": 1.0, "m": 0}, "yuksek": {"ad": "Yüksek", "k": 1.5, "m": -10}}
func vergi_kademe() -> Dictionary: return VERGI.get(kayit_v.get("vergi", "orta") if kayit_v.get("vergi") != null else "orta", VERGI["orta"])
func muhasebe_carpan() -> float: return 1.2 if bina_var("muhasebe") else 1.0
func _enerji_gider() -> Array:
	var g := 0.0; var gd := 0.0; var h := oyun_saati(); var gunduz := h > 6.5 and h < 19; var kis: float = mevsim()["kis"]
	for b in kayit_v["b"]:
		var bt: String = b["tip"]
		if bt == "gunes":
			if gunduz and b.get("insa") == null: g += 2 * int(b.get("lv", 1)) * (1 - kis * 0.6)
		elif bt == "ruzgar":
			if b.get("insa") == null: g += 3 * int(b.get("lv", 1))
		elif HIZMET_KAP.has(bt) or bt == "park" or bt == "fenisleri":
			if b.get("insa") == null: gd += 12.0 if bt == "hastane" else (6.0 if bt == "fenisleri" else 2.0)
	return [g, gd]
func enerji_geliri() -> float:
	var g := 0.0; var h := oyun_saati(); var gunduz := h > 6.5 and h < 19; var kis: float = mevsim()["kis"]
	for b in kayit_v["b"]:
		if b.get("insa") != null: continue
		if b["tip"] == "gunes" and gunduz: g += 2 * int(b.get("lv", 1)) * (1 - kis * 0.6)
		if b["tip"] == "ruzgar": g += 3 * int(b.get("lv", 1))
	return g
func turist_geliri() -> float:
	return ((3 + memnun_puan() / 8.0) * (1.2 if bina_var("karakol") else 1.0) if bina_var("otogar") else 0.0) + (25.0 if bina_var("stadyum") else 0.0)
func vergi_geliri() -> float:
	if not bina_var("belediye"): return 0.0
	var isim := (kayit_v.get("nufus", []) as Array).size(); var diger: int = max(0, nufus_say() - isim)
	return (isim * 0.3 + diger * 0.05) * (1.2 if bina_var("universite") else 1.0)
func belediye_gider() -> float:
	var g := 0.0
	for b in kayit_v["b"]:
		if b.get("insa") != null: continue
		if HIZMET_KAP.has(b["tip"]) or b["tip"] in ["park", "fenisleri"]: g += 12.0 if b["tip"] == "hastane" else (6.0 if b["tip"] == "fenisleri" else 2.0)
	return g
# --- köy memnuniyeti: web memnuniyet() (yangın, çöp, makine işsizliği, sanayi dumanı henüz yok)
func hizmet_oran(t: String) -> float:
	var n := nufus_say()
	if not kasaba_mi() or n < 1500: return 1.0
	return min(1.0, sayi_tam(t) * float(YETER_KAP[t]) / n)
func sayi_tam(t: String) -> int:
	_say_tazele(); return int(_say_tam.get(t, 0))
func bayram() -> String:
	var g := gun_no() % 14
	return "Ramazan Bayramı" if g == 7 else ("Kurban Bayramı" if g == 0 else "")
# web tarimDurum/sanayiDenge: köylülerin sabanı, pulluğu, traktörü tarlada kaç kişinin çalıştığını belirler; boşta kalanları fabrika ve atölyeler alır
const TARIM_KISI := [3, 2, 2, 1]
const SANAYI_IS := {"fabrika": 8, "mandira": 2, "degirmen": 2, "firin": 2, "dokuma": 2, "keresteci": 2, "elektrikci": 2, "bobinaj": 2, "torna": 2, "cnc": 2, "kuyumcu": 2, "demirci": 2}
var _tarim_c := {"t": -1e9, "v": {}}
func tarim_durum() -> Dictionary:
	var sn := Time.get_ticks_msec()
	if sn - float(_tarim_c["t"]) < 2000 and not (_tarim_c["v"] as Dictionary).is_empty(): return _tarim_c["v"]
	var saban := 0; var pulluk := 0; var traktor := 0
	for x in (kayit_v.get("kp", []) if kayit_v.get("kp") is Array else []):
		if not x is Dictionary: continue
		if x.get("traktor"): traktor += 1
		elif int(x.get("alet", 0) if x.get("alet") != null else 0) >= 2: pulluk += 1
		elif int(x.get("alet", 0) if x.get("alet") != null else 0) == 1: saban += 1
	var tl: Array = kayit_v["b"].filter(func(b): return b["tip"] == "tarla" and b.get("insa") == null)
	tl.sort_custom(func(p, q): return int(p["x"]) < int(q["x"]) or (int(p["x"]) == int(q["x"]) and int(p["z"]) < int(q["z"])))
	var kademe := {}
	var koop := bina_var("kooperatif"); var kt := traktor * 4; var kpu := pulluk * 2; var ks := saban * 2; var simdi_ := 0
	for b in tl:
		var L := 0
		if kt > 0: kt -= 1; L = 3
		elif kpu > 0: kpu -= 1; L = 2
		elif ks > 0: ks -= 1; L = 1
		kademe[int(b["id"])] = L
		simdi_ += min(3, TARIM_KISI[L] + (1 if koop and L > 0 else 0))
	var elle := tl.size() * 3; var serbest := elle - simdi_; var sanayi := 0
	for b in kayit_v["b"]:
		if SANAYI_IS.has(b["tip"]) and b.get("insa") == null: sanayi += int(SANAYI_IS[b["tip"]]) * int(b.get("lv", 1))
	var fab: int = min(serbest, sanayi)
	var v := {"elle": elle, "simdi": simdi_, "serbest": serbest, "fabrikada": fab, "issiz": serbest - fab, "koop": koop, "kademe": kademe}
	_tarim_c = {"t": sn, "v": v}; return v
func sanayi_denge() -> Dictionary:
	var atolye := 0
	for t in ["demirci", "keresteci", "mandira", "dokuma", "torna", "cnc", "bobinaj", "elektrikci"]: atolye += sayi_tam(t)
	var kir := sayi_tam("fabrika") * 3 + atolye * 0.4; var yesil := sayi_tam("park") * 1.5 + (sayi_tam("elma") + sayi_tam("armut")) * 0.3
	return {"kir": max(0, int(round(kir - yesil))), "sanayi": sayi_tam("fabrika") + atolye}
func memnuniyet() -> Dictionary:
	var l := []
	var ekle := func(ok: bool, puan: float, metin: String):
		if ok: l.append([puan, metin])
	var hizmet := func(t: String, puan: float, metin: String):
		if not bina_var(t): return
		var o := hizmet_oran(t) if YETER_KAP.has(t) else 1.0
		l.append([round(puan * o * 10) / 10.0, metin + ((" (yetmiyor: %d tane)" % sayi_tam(t)) if o < 0.95 else "")])
	ekle.call(bina_var("cami"), 10, "🕌 Cami"); hizmet.call("kahvehane", 8, "☕ Kahvehane"); hizmet.call("park", 6, "🛝 Çocuk parkı"); hizmet.call("okul", 8, "🏫 Okul")
	hizmet.call("hamam", 6, "🛁 Hamam"); ekle.call(bina_var("sifa"), 6, "🌿 Şifa evi"); hizmet.call("saglik", 10, "🏥 Sağlık ocağı"); hizmet.call("lise", 6, "🎓 Lise"); ekle.call(bina_var("belediye"), 6, "🏛️ Belediye"); hizmet.call("hastane", 8, "🏥 Devlet hastanesi"); hizmet.call("universite", 6, "🎓 Üniversite"); hizmet.call("stadyum", 8, "🏟️ Stadyum")
	ekle.call(bina_var("bakkal"), 4, "🧺 Bakkal"); ekle.call(bina_var("berber"), 3, "💈 Berber"); ekle.call(bina_var("mezarlik"), 3, "🪦 Mezarlık")
	var lamba := sayi_tam("lamba"); ekle.call(lamba > 0, min(8, lamba * 2), "💡 Sokak lambası (%d)" % lamba)
	ekle.call(sayi_tam("yol") + sayi_tam("asfalt") >= 4, 5, "🛤️ Yollar"); ekle.call(sayi_tam("asfalt") >= 6, 6, "🛣️ Asfalt yollar")
	var bah := sayi_tam("bahce"); ekle.call(bah > 0, min(6, bah * 2), "🍅 Ev bahçeleri (%d)" % bah)
	ekle.call(bayram() != "", 10, "🎉 Bayram havası"); ekle.call(float(kayit_v.get("olayMutlu", 0) if kayit_v.get("olayMutlu") != null else 0) > simdi_ms(), 6, "😄 Köyde güzel bir olay konuşuluyor")
	ekle.call(kayit_v.get("yangin") is Dictionary, -12, "🔥 Köyde yangın var"); hizmet.call("itfaiye", 5, "🚒 İtfaiye"); hizmet.call("karakol", 6, "🚓 Polis karakolu")
	var td := tarim_durum(); ekle.call(int(td["issiz"]) > 0, -min(12, int(ceil(int(td["issiz"]) / 2.0))), "🚜 Makine yüzünden işsiz kalanlar (%d)" % int(td["issiz"])); ekle.call(td["koop"], 5, "🤝 Köy kooperatifi")
	if kasaba_mi():
		for q in [["okul", "Okullar"], ["saglik", "Sağlık ocakları"]]: ekle.call(hizmet_oran(q[0]) < 0.3, -8, "%s yetmiyor, sıra bekleniyor" % q[1])
		var sd := sanayi_denge(); ekle.call(int(sd["kir"]) > 3, -min(10, int(sd["kir"])), "🏭 Fabrika dumanı (park ve meyve bahçesi iyi gelir)"); ekle.call(int(sd["sanayi"]) > 0 and int(td["issiz"]) == 0, 4, "🏭 Fabrikalarda iş var")
	var vk := vergi_kademe()
	if bina_var("belediye") and kayit_v.get("vergi", "orta") != "orta" and kayit_v.get("vergi") != null: ekle.call(true, vk["m"], "🏦 Vergiler düşük" if int(vk["m"]) > 0 else "🏦 Vergiler yüksek")
	ekle.call(int(sonuc.get("yer", 0)) > 0 and koyluler.size() > int(sonuc.get("yer", 0)) * 1.4, -10, "🏚️ Evler kalabalık")
	ekle.call(float(mevsim()["kis"]) > 0.5 and not bina_var("hamam"), -5, "🥶 Kış soğuğu (hamam iyi gelir)")
	ekle.call(copler.size() > 2, -min(15, copler.size() * 2), "🗑️ Yerlerde çöp (%d)" % copler.size())
	ekle.call(kayit_v.get("cenaze") is Dictionary and int(kayit_v["cenaze"]["gun"]) == gun_no(), -8, "🕊️ Köyde yas var")
	ekle.call(hava() == "kuraklik" and not bina_var("kuyu"), -6, "☀️ Kuraklık (kuyu yok)"); ekle.call(hava() == "firtina", -3, "🌪️ Fırtına")
	var eksik := [["cami", 10, "🕌 Cami"], ["kahvehane", 8, "☕ Kahvehane"], ["okul", 8, "🏫 Okul"], ["park", 6, "🛝 Çocuk parkı"], ["hamam", 6, "🛁 Hamam"], ["sifa", 6, "🌿 Şifa evi"], ["bakkal", 4, "🧺 Bakkal"], ["berber", 3, "💈 Berber"], ["lamba", 2, "💡 Sokak lambası"]].filter(func(e): return not bina_var(e[0]))
	if kasaba_mi():
		var koyca := ["🕌 Cami", "🌿 Şifa evi", "🧺 Bakkal", "💈 Berber", "🪦 Mezarlık", "💡 Sokak lambası", "🛤️ Yollar", "🛣️ Asfalt yollar", "🍅 Ev bahçeleri"]
		for x in l:
			if x[0] > 0 and koyca.any(func(e): return str(x[1]).begins_with(e)): x[0] = x[0] / 2.0
		var bek: int = min(30, max(0, int(round(10 * log(max(1.0, nufus_say() / 1500.0)) / log(10.0)))))
		ekle.call(bek > 0, -bek, "🏙️ Kalabalık büyüdükçe beklenti artıyor")
	var top := 0.0
	for x in l: top += float(x[0])
	var puan: float = clamp(40 + top, 0, 100)
	return {"puan": puan, "eksik": eksik, "l": l}
var _memnun_c := {"t": -99999.0, "p": 60.0}
func memnun_puan() -> float:
	var sn := Time.get_ticks_msec()
	if sn - float(_memnun_c["t"]) > 2000: _memnun_c = {"t": sn, "p": memnuniyet()["puan"]}
	return _memnun_c["p"]
func memnun_carpani() -> float:
	var p := memnun_puan(); return (0.9 if p >= 80 else (1.12 if p < 40 else 1.0)) * (0.92 if bina_var("lise") else 1.0)
func memnun_ac():
	var m := memnuniyet(); var liste := panel_ac("Köyün keyfi: %%%d" % int(m["puan"]), "memnun")
	etiket(liste, "Köylüler mutluysa üretim hızlanır, mutsuzsa yavaşlar.", 22, Color(0.45, 0.38, 0.3))
	for x in m["l"]: etiket(liste, "%s%s  %s" % ["+" if float(x[0]) > 0 else "", str(x[0]), x[1]], 26, Color(0.2, 0.45, 0.15) if float(x[0]) > 0 else Color(0.7, 0.2, 0.15))
	if m["eksik"].size() > 0:
		etiket(liste, "Kurarsan sevinirler:", 26, Color(0.25, 0.17, 0.1))
		for e in m["eksik"]: etiket(liste, "  %s (+%d)" % [e[2], int(e[1])], 24)
# web panelGuncelle: binaya göre bilgi satırları
# --- dayıbaşı (web dayiAdim/dayiPlan/dayiSec/dayiPanel): olgun tarlaları biçer, boşlara ekin eker, gerekirse ağaç/kaya işaretler; tarla başına yevmiye
const YEVMIYE := 2
var _dayi_z := 0
# --- köylü birikimi (web koyluKazanc/aileArabaAl): çalışan köylü para biriktirir; esnaf bisiklet→motor→araba, çiftçi at→at arabası→saban/pulluk→traktör→biçerdöver alır
const CIFTCI_IS := ["oduncu", "maden", "ocak", "tarla", "ahir", "agil", "kumes", "kovan", "atcilik", "balikci", "iskele", "keresteci", "bahce", "elma", "armut"]
const KOYLU_AT_FIYAT := 60
const KOYLU_ARABA_FIYAT := 110
const KOYLU_TRAKTOR_FIYAT := 260
const KOYLU_BICER_FIYAT := 450
const KOYLU_SABAN_FIYAT := 50
const KOYLU_PULLUK_FIYAT := 120
func kp_l() -> Array:
	if not kayit_v.get("kp") is Array: kayit_v["kp"] = []
	var l: Array = kayit_v["kp"]
	while l.size() < koyluler.size(): l.append({"para": 0.0, "at": false})
	for i in l.size():
		if not l[i] is Dictionary: l[i] = {"para": 0.0, "at": false}
	return l
func kp_say(f: Callable) -> int: return kp_l().filter(func(x): return f.call(x)).size()
func koylu_kazanc(a: float):
	if koyluler.is_empty(): return
	var kp := kp_l(); var ciftlik := bina_var("atcilik"); var esnaf_oda := bina_var("esnafodasi"); var ind := 0.8 if esnaf_oda else 1.0
	var tarla_n := sayi_tam("tarla"); var bayi := bina_var("bayi"); var benzin := bina_var("benzinlik")
	for i in koyluler.size():
		var k: Dictionary = koyluler[i]; var x: Dictionary = kp[i]; var isb = k.get("isB")
		var calisiyor: bool = isb != null and (k.get("isD") == "is" or k.get("od") in ["kes", "tasi"])
		if calisiyor: x["para"] = float(x["para"]) + a / SAAT_SN * (2.4 if x.get("bicer") else (1.8 if x.get("traktor") else (1.4 if x.get("araba") else 1.0))) * (1.3 if esnaf_oda and not isb["tip"] in CIFTCI_IS else 1.0)
		if x.get("bicer") and tarla_n > 0: x["para"] = float(x["para"]) + a / SAAT_SN * 0.3
		var esnaf: bool = isb != null and not isb["tip"] in CIFTCI_IS and not x.get("at") and not x.get("araba") and not x.get("traktor")
		var p := float(x["para"])
		if esnaf and x.get("binek") == null and not x.get("oto") and p >= 40 * ind and kp_say(func(q): return q.get("binek") == "bisiklet") < 12:
			x["binek"] = "bisiklet"; x["para"] = p - 40 * ind; bildir("Bir esnaf kendine bisiklet aldı!")
		elif esnaf and x.get("binek") == "bisiklet" and p >= 150 * ind and bayi and benzin and kp_say(func(q): return q.get("binek") == "motor") < 8:
			x["binek"] = "motor"; x["para"] = p - 150 * ind; bildir("Bir köylü bisikletini sattı, motosiklet aldı!")
		elif esnaf and x.get("binek") == "motor" and p >= 320 * ind and benzin and sayi_tam("asfalt") >= 4 and kp_say(func(q): return q.get("oto")) < 8:
			x.erase("binek"); x["oto"] = true; x["para"] = p - 320 * ind; bildir("Bir esnaf motorunu sattı, araba aldı!")
		elif ciftlik and not x.get("at") and x.get("binek") == null and not x.get("oto") and not aile_at_var(i) and p >= KOYLU_AT_FIYAT and kp_say(func(q): return q.get("at")) < 10:
			x["at"] = true; x["para"] = p - KOYLU_AT_FIYAT; bildir("🐎 Bir köylü biriktirdiği parayla kendine at aldı!")
		elif x.get("traktor") and not x.get("bicer") and p >= KOYLU_BICER_FIYAT and bayi and benzin and tarla_n >= 4 and kp_say(func(q): return q.get("bicer")) < min(2, tarla_n / 8):
			x["bicer"] = true; x["para"] = p - KOYLU_BICER_FIYAT; bildir("Bir çiftçi biçerdöver aldı! Olgun tarlaları biçecek."); gazete("🌾 Köye ilk biçerdöver geldi.")
		elif x.get("araba") and not x.get("traktor") and aile_alet(i) >= 2 and p >= KOYLU_TRAKTOR_FIYAT and bayi and benzin and kp_say(func(q): return q.get("traktor")) < min(5, tarla_n / 4):
			x["traktor"] = true; x["at"] = false; x["araba"] = false; x["para"] = p - KOYLU_TRAKTOR_FIYAT + 40; bildir("Bir çiftçi at arabasını sattı, traktör aldı!"); gazete("Köyde bir aile traktör sahibi oldu.")
	aile_araba_al(ciftlik)
	if "--kp" in OS.get_cmdline_user_args() and Engine.get_process_frames() % 50 == 0:
		var top := 0.0
		for x in kp: top += float(x["para"])
		print("KP toplam ", int(top), " bisiklet ", kp_say(func(q): return q.get("binek") == "bisiklet"), " at ", kp_say(func(q): return q.get("at")), " araba ", kp_say(func(q): return q.get("araba")), " traktor ", kp_say(func(q): return q.get("traktor")))
func aile_es(i: int) -> int: return i ^ 1 if (i ^ 1) < koyluler.size() else -1  # Godot köylüleri kişilere bağlı değil: yan yana iki köylü bir aile sayılır
func aile_at_var(i: int) -> bool:
	var j := aile_es(i); if j < 0: return false
	var x: Dictionary = kp_l()[j]; return x.get("at") or x.get("araba") or x.get("traktor")
func aile_alet(i: int) -> int:
	var m := 0
	for j in [i, aile_es(i)]:
		if j < 0: continue
		var x: Dictionary = kp_l()[j]; m = max(m, int(x.get("alet", 0) if x.get("alet") != null else 0), 2 if x.get("traktor") else 0)
	return m
func aile_araba_al(ciftlik: bool):
	if sayi_tam("tarla") == 0: return
	var kp := kp_l()
	for i in range(0, koyluler.size(), 2):
		var uy: Array = [i] + ([i + 1] if i + 1 < koyluler.size() else [])
		var top := 0.0
		for j in uy: top += float(kp[j]["para"])
		var arabali := -1
		for j in uy:
			if kp[j].get("araba") and not kp[j].get("traktor"): arabali = j
		if arabali >= 0:
			var al: int = 0
			for j in uy: al = max(al, int(kp[j].get("alet", 0) if kp[j].get("alet") != null else 0))
			var f := KOYLU_SABAN_FIYAT if al == 0 else (KOYLU_PULLUK_FIYAT if al == 1 and bina_var("demirci") else -1)
			if f > 0 and top >= f:
				var kalan := float(f)
				for j in [arabali] + uy.filter(func(q): return q != arabali): var d: float = min(float(kp[j]["para"]), kalan); kp[j]["para"] = float(kp[j]["para"]) - d; kalan -= d
				kp[arabali]["alet"] = al + 1; bildir("Bir aile %s! Tarlalar daha hızlı hazırlanacak." % ("tarlayı sürmek için ahşap karasaban yaptırdı" if al == 0 else "demirciden demir pulluk aldı")); return
			continue
		if not ciftlik or uy.any(func(j): return kp[j].get("araba") or kp[j].get("traktor") or kp[j].get("bicer")): continue
		var atli := -1
		for j in uy:
			if kp[j].get("at"): atli = j
		if atli < 0 or top < KOYLU_ARABA_FIYAT: continue
		var kal := float(KOYLU_ARABA_FIYAT)
		for j in [atli] + uy.filter(func(q): return q != atli): var d2: float = min(float(kp[j]["para"]), kal); kp[j]["para"] = float(kp[j]["para"]) - d2; kal -= d2
		kp[atli]["araba"] = true; bildir("Bir aile birikimlerini birleştirip at arabası aldı!"); gazete("Bir aile at arabası sahibi oldu."); return
func dayi_ayar() -> Dictionary:
	if not kayit_v.get("dayi") is Dictionary: kayit_v["dayi"] = {"ekin": "oto", "acik": true, "orman": true}
	return kayit_v["dayi"]
func dayi_plan() -> Dictionary:
	var p := {}
	for k in VERI["ekin"]:
		if int(VERI["ekin"][k].get("lv", 1)) <= klv(): p[k] = float(sahip(k))
	for b in kayit_v["b"]:
		if b["tip"] == "tarla" and b.get("ekin") is Dictionary and p.has(b["ekin"]["tip"]): p[b["ekin"]["tip"]] += 2
	for sp in kayit_v.get("siparis", []):
		for k in sp["istek"]:
			if p.has(k): p[k] -= float(sp["istek"][k]) * 1.5
	return p
func dayi_sec(p: Dictionary) -> String:
	var en := "bugday"; var d := INF
	for k in p:
		var v: float = p[k] + (-4.0 if k == "bugday" else 0.0)
		if v < d: d = v; en = k
	return en
func dayi_adim():
	_dayi_z += 1
	if _dayi_z < 3: return
	_dayi_z = 0
	var dbb = null
	for q in kayit_v["b"]:
		if q["tip"] == "dayibasi" and q.get("insa") == null: dbb = q; break
	if dbb == null: return
	var h := oyun_saati(); if h < 6.5 or h > 20: return
	var ayar := dayi_ayar(); if ayar.get("acik") != true: return
	var hasat := 0; var ekim := 0
	for b in kayit_v["b"]:
		if b["tip"] != "tarla" or b.get("insa") != null: continue
		if b.get("ekin") is Dictionary and ekin_asama(b) == 2:
			var k: String = b["ekin"]["tip"]; env_ekle(k, 2); xp_ekle(float(VERI["urun"].get(k, {}).get("xp", 0)) * 2); b["ekin"] = null; ekin_yenile(b); hasat += 1
			kayit_v["res"]["altin"] = max(0.0, float(kayit_v["res"]["altin"]) - (1 if bina_var("muhasebe") else YEVMIYE))
			if hasat >= 3: break
	var sabit: String = ayar["ekin"] if VERI["ekin"].has(ayar.get("ekin")) and int(VERI["ekin"][ayar["ekin"]].get("lv", 1)) <= klv() else ""
	var plan := {} if sabit != "" else dayi_plan()
	for b in kayit_v["b"]:
		if ekim >= 3: break
		if b["tip"] == "tarla" and b.get("insa") == null and not b.get("ekin") is Dictionary:
			var tip := sabit if sabit != "" else dayi_sec(plan)
			if not ek(b, tip): break
			if sabit == "": plan[tip] = float(plan.get(tip, 0)) + 2
			ekin_yenile(b); ekim += 1
	if ayar.get("orman") == true and randf() < 0.15 and (kayit_v.get("kesim", {}) if kayit_v.get("kesim") is Dictionary else {}).size() < 2:
		var m := bina_merkez(dbb); var cx := int(round(m.x + YARI)); var cz := int(round(m.z + YARI))
		var istek := 2 if float(kayit_v["res"]["odun"]) < float(kayit_v["res"]["tas"]) else 3
		for r in range(2, 13):
			var bul := -1
			for dz in range(-r, r + 1):
				for dx in range(-r, r + 1):
					var x := cx + dx; var z := cz + dz
					if x < 0 or z < 0 or x >= WN or z >= WN: continue
					var i := z * WN + x
					if int(arazi_t[i]) == istek and karo_acik(i) and not (kayit_v.get("kesim", {}) as Dictionary).has(str(i)) and not agac_rezerve.has(i): bul = i; break
				if bul >= 0: break
			if bul >= 0:
				if not kayit_v.get("kesim") is Dictionary: kayit_v["kesim"] = {}
				kayit_v["kesim"][str(bul)] = 1; isaret_ciz(); break
	if hasat > 0 or ekim > 0:
		if hasat > 0: ses("kes")
		ust_guncelle(); kayit_yaz_koy()
func dayi_panel(b: Dictionary):
	var ayar := dayi_ayar(); var tl: Array = kayit_v["b"].filter(func(q): return q["tip"] == "tarla")
	var olgun := tl.filter(func(q): return q.get("ekin") is Dictionary and ekin_asama(q) == 2).size(); var bos := tl.filter(func(q): return not q.get("ekin") is Dictionary).size()
	etiket(eylem_kutu, "Dayıbaşı %s · %d tarla (%d olgun, %d boş)" % ["işbaşında" if ayar.get("acik") == true else "izinde", tl.size(), olgun, bos], 24, Color(0.25, 0.17, 0.1))
	var ob := OptionButton.new(); ob.add_theme_font_size_override("font_size", 24); ob.custom_minimum_size = Vector2(0, 56)
	ob.add_item("Ambara göre (ne azsa onu eker)"); ob.set_item_metadata(0, "oto")
	var l: Array = VERI["ekin"].keys().filter(func(k): return int(VERI["ekin"][k].get("lv", 1)) <= klv())
	l.sort_custom(func(x, y): return int(VERI["ekin"][x]["lv"]) < int(VERI["ekin"][y]["lv"]))
	for k in l: ob.add_item(urun_ad(k)); ob.set_item_metadata(ob.item_count - 1, k)
	for i in ob.item_count:
		if ob.get_item_metadata(i) == ayar.get("ekin", "oto"): ob.select(i)
	ob.item_selected.connect(func(i): ayar["ekin"] = ob.get_item_metadata(i); kayit_yaz_koy(); bina_goster(b))
	etiket(eylem_kutu, "Boş tarlalara ekilecek:", 22); eylem_kutu.add_child(ob)
	if ayar.get("ekin", "oto") == "oto": etiket(eylem_kutu, "Sıradaki ekim: %s (ambarda en az olan)" % urun_ad(dayi_sec(dayi_plan())), 22, Color(0.4, 0.32, 0.24))
	etiket(eylem_kutu, "Her biçilen tarla için %d altın yevmiye alır. Gece çalışmaz." % (1 if bina_var("muhasebe") else YEVMIYE), 22, Color(0.4, 0.32, 0.24))
	eylem_dugme("İşi durdur" if ayar.get("acik") == true else "İşe başlat", func(): ayar["acik"] = not (ayar.get("acik") == true); kayit_yaz_koy(); bina_goster(b))
	eylem_dugme("Orman/taş işi: %s" % ("açık" if ayar.get("orman") == true else "kapalı"), func(): ayar["orman"] = not (ayar.get("orman") == true); kayit_yaz_koy(); bina_goster(b))
func secim_adim():
	# web secimAdim: köyde muhtarı köylüler kendi arasında belirler (en yaşlı 40-80 yaş erkek), 30 günde bir
	kayit_v.erase("secim")
	if kasaba_mi() or not bina_var("muhtar") or nufus_say() < 80: return
	var g0 := gun_no(); var mh = kayit_v.get("muhtar")
	if mh is Dictionary and mh.get("bitis") != null and g0 < int(mh["bitis"]): return
	var l: Array = (kayit_v.get("nufus", []) as Array).filter(func(k): return k["cins"] == "e" and yas(k) >= 40 and yas(k) < 80 and not k.get("asker") is Dictionary)
	if l.is_empty(): return
	l.sort_custom(func(x, y): return yas(x) > yas(y))
	var ad: Dictionary = l[0]; var yeni: bool = not mh is Dictionary or mh.get("id") != ad["id"]
	kayit_v["muhtar"] = {"id": ad["id"], "ad": ad["ad"], "vaat": mh.get("vaat", "") if mh is Dictionary else "", "bitis": g0 + 30}
	if yeni: gazete("🏛️ Köyün büyükleri toplandı, %s muhtar oldu." % ad["ad"])
	kayit_yaz_koy()
func nufus_ozet() -> Array:
	var l: Array = kayit_v.get("nufus", []); var say := {"bebek": 0, "cocuk": 0, "yetiskin": 0, "yasli": 0}
	for k in l:
		var y := yas(k); say["bebek" if y < 3 else ("cocuk" if y < YETISKIN_YAS else ("yetiskin" if y < YASLI_YAS else "yasli"))] += 1
	var s: Array = l.duplicate(); s.sort_custom(func(x, y): return float(x["dogum"]) > float(y["dogum"]))
	return ["Nüfus kütüğü — %d kişi: %d bebek · %d çocuk · %d yetişkin · %d yaşlı" % [l.size(), say["bebek"], say["cocuk"], say["yetiskin"], say["yasli"]], ", ".join(s.slice(0, 40).map(func(k): return "%s (%d)" % [k["ad"], yas(k)]))]
func bina_bilgi(b: Dictionary):
	var t: String = b["tip"]; var d: Dictionary = durum.get(int(b["id"]), {}); var bb: Dictionary = BINA_BILGI.get(t, {})
	if b.get("insa") == null and is_same(plan_merkez(), b) and t != "muhtar": eylem_dugme("📐 İmar planı yap" if t == "belediye" else "📐 Muhtar köyü düzenlesin", func(): plan_ac())
	var yaz := func(s: String): etiket(eylem_kutu, s, 24, Color(0.25, 0.17, 0.1))
	if bb.get("isci", false) and calisan(b) == 0: etiket(eylem_kutu, "Çalışan yok: işçi ekle ya da ev kur.", 24, Color(0.7, 0.2, 0.1))
	if t == "ambar":
		var et := 0
		for k in (kayit_v.get("env", {}) as Dictionary): et += int(kayit_v["env"][k])
		yaz.call("Ambarda %s ürün · sınırsız" % noktali(et)); eylem_dugme("📦 Ambarı aç", func(): bilgi_panel.visible = false; ambar_ac())
	if t == "oduncu":
		yaz.call("🪓 %d/%d oduncu çalışıyor · 7 kare çevrede %d ağaç" % [calisan(b), int(b.get("lv", 1)), int(d.get("agac", 0))])
		yaz.call("Her ağaç %d odun getirir. Kesilen yerin kütüğü çürür, kıyıda fidan biter." % (12 + 3 * int(b.get("lv", 1))))
	elif bb.has("uret") and calisan(b) > 0:
		var r: String = bb["uret"].keys()[0]
		yaz.call("Üretim: +%.1f %s/dk · %d %s yakında" % [float(d.get("hiz", 0)) * 60, "odun" if r == "odun" else "taş", int(d.get("komsu", 0)), "ağaç" if int(bb.get("komsu", 0)) == 2 else "kaya"])
	if t in ["gunes", "ruzgar"]: yaz.call("Köyün enerji geliri: %.1f altın/dk%s" % [enerji_geliri(), " (gece panel üretmez)" if t == "gunes" and enerji_geliri() == 0 else ""])
	if t == "hamam":
		var kalan := (4 - gun_no() % 7 + 7) % 7
		yaz.call("Hamam günü: Cuma (16:00–18:00) · %s" % ("bugün hamam günü!" if kalan == 0 else "%d gün sonra" % kalan))
	if t == "karakol": yaz.call(("Polis arabası asfalt yollarda devriyede." if sayi_tam("asfalt") >= 4 else "Devriye için en az 4 kare asfalt yol lazım.") + " Turist geliri %20 arttı.")
	if t == "dayibasi": dayi_panel(b)
	if t in ["benzinlik", "atcilik"]:
		var kp: Array = kayit_v.get("kp", []) if kayit_v.get("kp") is Array else []
		if t == "benzinlik": yaz.call("Traktörü olan köylü: %d · motoru ya da arabası olan: %d" % [kp.filter(func(x): return x is Dictionary and x.get("traktor")).size(), kp.filter(func(x): return x is Dictionary and (x.get("binek") == "motor" or x.get("oto"))).size()])
		else: yaz.call("Atı olan köylü: %d. Köylüler çalıştıkça para biriktirip buradan at alır (%d altın)." % [kp.filter(func(x): return x is Dictionary and x.get("at")).size(), KOYLU_AT_FIYAT])
		var en := 0.0
		for x in kp: if x is Dictionary: en = max(en, float(x.get("para", 0)))
		yaz.call("En çok biriktiren köylünün parası: %d" % int(en))
	if t in ["bayi", "kooperatif", "dayibasi"]:
		var td := tarim_durum()
		if int(td["elle"]) > 0:
			yaz.call("Tarım: tarlalarda %d kişi çalışıyor." % int(td["simdi"]))
			if int(td["serbest"]) > 0: yaz.call("Makineler %d kişinin işini yapıyor: %s%s" % [int(td["serbest"]), ("%d kişi fabrika ve atölyelerde" % int(td["fabrikada"])) if int(td["fabrikada"]) > 0 else "fabrika ve atölye yok", (", %d kişi işsiz" % int(td["issiz"])) if int(td["issiz"]) > 0 else ""])
	if t == "muhtar":
		var mh = kayit_v.get("muhtar")
		if mh is Dictionary:
			yaz.call("🧔 Muhtar: %s" % mh.get("ad", ""))
			etiket(eylem_kutu, "Vaadi: “%s” · sonraki seçim %d gün sonra" % [emoji_sil(str(mh.get("vaat", ""))).strip_edges(), max(0, int(mh.get("bitis", 0)) - gun_no())], 22, Color(0.4, 0.32, 0.24))
		elif not kasaba_mi(): yaz.call("Nüfus 80 olunca köy ilk muhtarını seçecek." if nufus_say() < 80 else "Seçim yakında yapılacak.")
		if b.get("insa") == null and is_same(plan_merkez(), b): eylem_dugme("📐 Muhtar köyü düzenlesin", func(): plan_ac())
		elif b.get("insa") == null and plan_merkez() != null and plan_merkez()["tip"] == "belediye": etiket(eylem_kutu, "Köy planını artık belediye yapıyor (imar planı).", 22, Color(0.4, 0.32, 0.24))
		var gz: Array = (kayit_v.get("gazete", []) as Array).slice(-5); gz.reverse()
		if not gz.is_empty():
			yaz.call("Son haberler:")
			for g in gz: etiket(eylem_kutu, "• " + emoji_sil(str(g["m"])), 22, Color(0.4, 0.32, 0.24))
		var no := nufus_ozet(); yaz.call(no[0]); etiket(eylem_kutu, no[1], 20, Color(0.4, 0.32, 0.24))
		var kk := int(kayit_v.get("kayip", 0) if kayit_v.get("kayip") != null else 0)
		yaz.call("Vefat eden ya da askerdeki köylü sayısı: %d" % kk)
		if kk > 0: eylem_dugme("Yeni köylü al (150 altın)", func():
			if float(kayit_v["res"]["altin"]) < 150: bildir("Köylü almak için 150 altın lazım"); return
			kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) - 150; kayit_v["kayip"] = int(kayit_v["kayip"]) - 1; hesapla(); ust_guncelle(); kayit_yaz_koy(); bildir("👤 Köye yeni bir köylü katıldı!"); bina_goster(b))
	if t == "muhasebe":
		var v := vergi_geliri() * 1.2; var tu := turist_geliri() * 1.2; var en := enerji_geliri() * 1.2
		var soz: String = ["Hesap kitap tamam, içiniz rahat olsun.", "Vergiyi zamanında yatırdık, cezaya girmedik.", "Bu ay kâr güzel, devam böyle.", "Fiş kesmeyen esnafa uyarı yaptık.", "Beyannameler hazır, imzaya bekliyorum."][gun_no() % 5]
		yaz.call("SMMM Bedri Ulaş: “%s”" % soz)
		yaz.call("Vergi %.1f · Turizm %.1f · Enerji %.1f altın/dk" % [v, tu, en]); yaz.call("Toplam: %.1f altın/dk (müşavir katkısı +%.1f)" % [v + tu + en, (v + tu + en) / 6.0])
	if t == "besi":
		var n := 0
		for q in kayit_v["b"]:
			if q["tip"] == "ahir" and q.get("insa") == null and abs(int(q["x"]) - int(b["x"])) <= 5 and abs(int(q["z"]) - int(b["z"])) <= 5: n += 1
		yaz.call(("%d ahırın inekleri gündüz burada besleniyor, süt %%30 hızlı." % n) if n > 0 else "Yakında ahır yok: ahırın en çok 4 kare yakınına kur.")
	if t == "otogar": yaz.call("Turistler köyde dakikada %.1f altın harcıyor. Köy mutlu oldukça artar (keyif %%%d)." % [turist_geliri(), int(memnun_puan())])
	if t in ["okul", "lise"]:
		var og: Array = (kayit_v.get("nufus", []) as Array).filter(func(k): return yas(k) >= (6 if t == "okul" else 14) and yas(k) < YETISKIN_YAS)
		if t == "lise": yaz.call("🎓 Lise öğrencisi: %d · Atölyeler %%8 hızlı" % og.size())
		else:
			var hs := oyun_saati()
			yaz.call("🎒 Öğrenci: %d · %s" % [og.size(), ("🔔 Teneffüs!" if fmod(hs * 60.0, 60.0) >= 50.0 else "📖 Derste") if hs >= 8.5 and hs < 14.0 else "🏠 Okul kapalı (ders 08:30–14:00)"])
		yaz.call(" · ".join(og.map(func(k): return "%s (%d)" % [str(k.get("ad", "")), yas(k)])) if not og.is_empty() else ("Henüz lise çağında genç yok." if t == "lise" else "Henüz okul çağında çocuk yok."))
	if t == "cami":
		yaz.call("🕌 İmam: Eray Hoca")
		var ek: Dictionary = _etk
		if ek.get("tur", "") == "namaz": yaz.call("Şu an %s namazı kılınıyor." % str(ek.get("ad", "")))
		else:
			var hs := oyun_saati(); var sv = null
			for v in VAKIT:
				if float(v[1]) > hs: sv = v; break
			var kal: float = ((float(sv[1]) - hs) if sv != null else (24.0 - hs + float(VAKIT[0][1]))) * GUN_SN / 24.0
			yaz.call("Sıradaki ezan: %s (%s)" % [str(sv[0]) if sv != null else "Sabah", sure_kisa(int(ceil(kal)))])
	if t == "saglik": yaz.call("Doktor köylülere bakıyor: yaşlılar çok daha uzun yaşıyor, vefatlar yarıya indi.")
	if t == "sifa": yaz.call("Şifa evi sayesinde köyün yaşlıları daha uzun yaşıyor.")
	if t == "mezarlik":
		var l: Array = kayit_v.get("mezarlar", []) if kayit_v.get("mezarlar") is Array else []
		yaz.call(("Burada yatanlar: " + ", ".join(l.slice(-8).map(func(x): return str(x.get("ad", ""))))) if not l.is_empty() else "Henüz kimse defnedilmedi.")
	if t == "pazar": eylem_dugme("📜 Siparişleri aç", func(): bilgi_panel.visible = false; siparis_ac())
func isci_eylem(b: Dictionary):
	var bb: Dictionary = BINA_BILGI.get(b["tip"], {})
	if b.get("insa") != null: return
	if ev_mi(b["tip"]):
		var d: Dictionary = durum.get(int(b["id"]), {})
		etiket(eylem_kutu, "%d köylü%s" % [int(d.get("yer", 0)), "  (kuyu +2)" if int(d.get("kuyu", 0)) > 0 else ""], 26, Color(0.25, 0.17, 0.1))
	if not bb.get("isci", false): return
	var ist := isci_istek(b); var c := calisan(b); var bos: int = max(0, int(sonuc["yer"]) - int(sonuc["isciKul"]))
	var h := HBoxContainer.new(); h.add_theme_constant_override("separation", 10); eylem_kutu.add_child(h)
	var l := etiket(h, "👷 İşçi: %d%s" % [c, ("  (%d istendi)" % ist) if c < ist else ""], 28, Color(0.25, 0.17, 0.1)); l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var bk := b
	for d in [["−", -1], ["+", 1]]:
		var bt := web_dugme(d[0], "#6b5a48" if d[1] < 0 else "#4fa83a", "#ffffff", Vector2(64, 64)); bt.add_theme_font_size_override("font_size", 30); var yon: int = d[1]
		bt.disabled = (ist <= 0) if yon < 0 else (ist >= isci_max(b))
		bt.pressed.connect(func(): isci_degis(bk, yon)); h.add_child(bt)
	etiket(eylem_kutu, "Boştaki köylü: %d · En çok %d işçi. İşçi arttıkça üretim hızlanır." % [bos, isci_max(b)], 22, Color(0.45, 0.38, 0.3))
	if c == 0: etiket(eylem_kutu, "Çalışan yok — işçi ekle ya da ev kur.", 24, Color(0.75, 0.2, 0.15))
func isci_degis(b: Dictionary, yon: int):
	hesapla()
	if yon > 0:
		var bos: int = max(0, int(sonuc["yer"]) - int(sonuc["isciKul"]))
		if bos <= 0: bildir("Boşta köylü yok. Ev kur ya da başka binadan işçi al."); return
		b["isci"] = min(isci_max(b), isci_istek(b) + 1)
	else: b["isci"] = max(0, isci_istek(b) - 1)
	hesapla(); kayit_yaz_koy(); bina_goster(b)

# --- siparişler: web siparisUret/siparisAdim/siparisTeslim ile aynı kurallar
const SIP_OMUR := 45 * 60000.0
var sip_rozet: Label
# bina sayıları her karede bir kez sayılır (büyük köyde her bina_var çağrısı binlerce binayı tarıyordu)
var _say_k := []
var _say_tam := {}
var _say_hep := {}
var _say_bl = null
var _say_gen := 0
var _cocuk_evler_k := []
func _halk_k() -> Array: return [kayit_v.get("b", []).size(), _say_gen, _say_k.is_empty()]
var _say_kontrol := "--saykontrol" in OS.get_cmdline_user_args()
func _say_tazele():
	# bina sayımı her karede değil, bina listesi değişince (boyut/dizi) ya da tür/yapım durumu değiştiren yerlerde (_say_k = []) yenilenir; ayrıca saniyede bir güvenlik için
	var bl: Array = kayit_v.get("b", [])
	if _say_kontrol and not _say_k.is_empty() and is_same(bl, _say_bl) and bl.size() == int(_say_k[0]):
		var hep := {}; var tam := {}
		for b in bl:
			var t: String = b["tip"]; hep[t] = int(hep.get(t, 0)) + 1
			if b.get("insa") == null: tam[t] = int(tam.get(t, 0)) + 1
		if hep != _say_hep or tam != _say_tam: print("SAYKONTROL FARK kare ", Engine.get_process_frames())
	if not _say_k.is_empty() and is_same(bl, _say_bl) and bl.size() == int(_say_k[0]): return
	_say_k = [bl.size()]; _say_bl = bl; _say_tam = {}; _say_hep = {}; _say_gen += 1
	for b in bl:
		var t: String = b["tip"]; _say_hep[t] = int(_say_hep.get(t, 0)) + 1
		if b.get("insa") == null: _say_tam[t] = int(_say_tam.get(t, 0)) + 1
func bina_var(t: String) -> bool:
	_say_tazele(); return _say_tam.has(t)
func klv() -> int: return int(kayit_v.get("lv", 1) if kayit_v.get("lv") != null else 1)
func acik_urunler() -> Array:
	var l := []
	for e in VERI["ekin"]:
		if int(VERI["ekin"][e].get("lv", 1)) <= klv(): l.append(e)
	for t in VERI["hayvan"]:
		if bina_var(t): l.append(VERI["hayvan"][t]["urun"])
	for t in VERI["tarif"]:
		if t != "demirci" and bina_var(t):
			for r in VERI["tarif"][t]:
				if int(r.get("lv", 0)) <= klv(): l.append(r["urun"])
	for t in VERI.get("agac", {}):
		if bina_var(t): l.append(VERI["agac"][t]["urun"])
	if bina_var("kovan"): l.append("bal")
	return l
func siparis_kim() -> String:
	var l := ["Komşu köyden Ayşe Teyze", "Komşu köyden Hasan Usta", "Değirmenci Ali", "Kervancı Yusuf", "Yayladan Fatma Hanım", "Seyyar satıcı Rıza"]
	if bina_var("han"): l.append_array(["Han Sahibi", "Handa konaklayan kervan"])
	if bina_var("pazar") or bina_var("hal"): l.append_array(["Pazarcı Zeynep", "Haldeki komisyoncu"])
	for b in kayit_v["b"]:
		if b["tip"] == "liman": l.append_array(["Gemiyle gelen tüccar", "Limandaki kaptan"]); break
	if bina_var("otogar"): l.append_array(["Şehirden gelen manav", "Otobüsle gelen tüccar Mehmet"])
	if bina_var("kahvehane"): l.append("Kahveci Osman")
	if bina_var("bakkal"): l.append("Bakkal Cemil")
	var bos := l.filter(func(x): return not kayit_v.get("siparis", []).any(func(sp): return sp["kim"] == x))
	var h: Array = bos if bos.size() > 0 else l
	return h[randi() % h.size()]
func siparis_max() -> int:
	return 2 + (1 if bina_var("pazar") or bina_var("hal") else 0) + (1 if bina_var("hal") else 0) + (1 if bina_var("otogar") else 0) + (1 if klv() >= 12 else 0)
func siparis_aralik() -> float:
	var liman := false
	for b in kayit_v["b"]: if b["tip"] == "liman": liman = true
	var k := 1.0 + (0.25 if bina_var("pazar") else 0.0) + (0.25 if bina_var("hal") else 0.0) + (0.2 if bina_var("otogar") else 0.0) + (0.15 if liman else 0.0)
	return round(4 * 60000.0 / k * (0.75 + randf() * 0.5))
func siparis_uret():
	var l := acik_urunler(); l.shuffle()
	var tur: int = min(l.size(), 1 + int(floor(randf() * min(3.0, 1.0 + klv() / 3.0))))
	var istek := {}; var altin := 5.0; var xp := 1.0
	for k in l.slice(0, tur):
		var n: int = (2 + randi() % 5) if VERI["ekin"].has(k) else (1 + randi() % 3)
		istek[k] = n; var u: Dictionary = VERI["urun"].get(k, {"fiyat": 1, "xp": 1})
		altin += float(u.get("fiyat", 1)) * n * 1.5; xp += float(u.get("xp", 1)) * n * 1.2
	kayit_v["sipSayac"] = int(kayit_v.get("sipSayac", 0) if kayit_v.get("sipSayac") != null else 0) + 1
	kayit_v["siparis"].append({"id": kayit_v["sipSayac"], "kim": siparis_kim(), "istek": istek, "altin": round(altin), "xp": round(xp), "bitis": simdi_ms() + SIP_OMUR})
func yeter_hepsi(c: Dictionary) -> bool:
	for k in c: if sahip(k) < float(c[k]): return false
	return true
func siparis_adim():
	if kayit_v.is_empty() or VERI.is_empty(): return
	if not kayit_v.get("siparis") is Array: kayit_v["siparis"] = []
	var t := simdi_ms(); var degisti := false
	for sp in kayit_v["siparis"]: if sp.get("bitis") == null: sp["bitis"] = t + SIP_OMUR
	var giden: Array = kayit_v["siparis"].filter(func(sp): return float(sp["bitis"]) <= t)
	if giden.size() > 0: kayit_v["siparis"] = kayit_v["siparis"].filter(func(sp): return float(sp["bitis"]) > t); degisti = true
	if kayit_v.get("sipSonraki") == null: kayit_v["sipSonraki"] = t + (siparis_aralik() if kayit_v["siparis"].size() > 0 else 20000.0)
	if t >= float(kayit_v["sipSonraki"]):
		if kayit_v["siparis"].size() < siparis_max() and acik_urunler().size() > 0: siparis_uret(); degisti = true
		kayit_v["sipSonraki"] = t + siparis_aralik()
	var n := 0
	for sp in kayit_v["siparis"]: if yeter_hepsi(sp["istek"]): n += 1
	if sip_rozet: sip_rozet.text = str(n); sip_rozet.visible = n > 0
	if degisti:
		kayit_yaz_koy()
		if insa_panel and insa_panel.name == "siparis": siparis_ac()
func xp_gerek(l: int) -> int: return int(round(12 * pow(l, 1.6)))
func xp_ekle(n: float):
	if n <= 0: return
	kayit_v["xp"] = float(kayit_v.get("xp", 0) if kayit_v.get("xp") != null else 0) + n
	while float(kayit_v["xp"]) >= xp_gerek(klv()):
		kayit_v["xp"] = float(kayit_v["xp"]) - xp_gerek(klv()); kayit_v["lv"] = klv() + 1
		var odul := 10 * klv(); kayit_v["res"]["altin"] = float(kayit_v["res"].get("altin", 0)) + odul
		seviye_modal(klv(), odul)
func siparis_teslim(id):
	for sp in kayit_v["siparis"]:
		if sp["id"] == id:
			if not yeter_hepsi(sp["istek"]): return
			for k in sp["istek"]: harca(k, float(sp["istek"][k]))
			kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) + float(sp["altin"])
			kayit_v["siparis"].erase(sp)
			ses("gorev"); bildir("%s memnun! +%d altın, +%d tecrübe" % [sp["kim"], int(sp["altin"]), int(sp["xp"])])
			xp_ekle(float(sp["xp"])); ust_guncelle(); kayit_yaz_koy(); siparis_adim(); siparis_ac(); return
# web .alt paneli: alttan açılan krem çekmece (ambar, siparişler), başlık ve ✕
func panel_alt(baslik: String, ad: String, kayan := true) -> VBoxContainer:
	if insa_panel: insa_panel.queue_free()
	bilgi_panel.visible = false
	insa_panel = PanelContainer.new(); insa_panel.name = ad
	insa_panel.anchor_left = 0; insa_panel.anchor_right = 1; insa_panel.anchor_top = 1; insa_panel.anchor_bottom = 1
	insa_panel.offset_left = 0; insa_panel.offset_right = 0; insa_panel.offset_bottom = 0; insa_panel.offset_top = 0; insa_panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	var ps := StyleBoxFlat.new(); ps.bg_color = Color.html("#efe0bc"); ps.corner_radius_top_left = 36; ps.corner_radius_top_right = 36; ps.border_width_top = 6; ps.border_color = Color.html("#b9862a")
	ps.content_margin_left = 26; ps.content_margin_right = 26; ps.content_margin_top = 26; ps.content_margin_bottom = 40; ps.shadow_color = Color(0, 0, 0, 0.35); ps.shadow_size = 20
	insa_panel.add_theme_stylebox_override("panel", ps); _kok_cl.add_child(insa_panel)
	var vb := VBoxContainer.new(); vb.add_theme_constant_override("separation", 14); insa_panel.add_child(vb)
	var ust := HBoxContainer.new(); vb.add_child(ust)
	var bl := Label.new(); bl.text = baslik; bl.add_theme_font_size_override("font_size", 34); bl.add_theme_color_override("font_color", Color.html("#4a3218")); bl.size_flags_horizontal = Control.SIZE_EXPAND_FILL; ust.add_child(bl)
	var kp := Button.new(); kp.text = "✕"; kp.custom_minimum_size = Vector2(66, 66); kp.add_theme_font_size_override("font_size", 30)
	var xs := StyleBoxFlat.new(); xs.bg_color = Color.html("#d9c49a"); xs.set_corner_radius_all(22)
	for d in ["normal", "hover", "pressed", "focus"]: kp.add_theme_stylebox_override(d, xs)
	kp.add_theme_color_override("font_color", Color.html("#4a3218")); kp.add_theme_color_override("font_hover_color", Color.html("#4a3218"))
	kp.pressed.connect(func(): insa_panel.queue_free(); insa_panel = null); ust.add_child(kp)
	var liste := VBoxContainer.new(); liste.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if kayan:
		var sc := ScrollContainer.new(); sc.custom_minimum_size = Vector2(0, 880); sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED; vb.add_child(sc); sc.add_child(liste)
	else: vb.add_child(liste)
	return liste
func web_dugme(yazi: String, renk: String, yazi_renk: String, boy := Vector2(0, 0)) -> Button:
	var bt := Button.new(); bt.text = yazi; bt.add_theme_font_size_override("font_size", 24); bt.custom_minimum_size = boy
	var st := StyleBoxFlat.new(); st.bg_color = Color.html(renk); st.set_corner_radius_all(20); st.content_margin_left = 18; st.content_margin_right = 18; st.content_margin_top = 12; st.content_margin_bottom = 12
	st.shadow_color = Color.html(renk).darkened(0.35); st.shadow_offset = Vector2(0, 5); st.shadow_size = 0
	var st2 := st.duplicate(); st2.bg_color = Color.html(renk).darkened(0.1)
	for d in ["normal", "hover", "focus"]: bt.add_theme_stylebox_override(d, st)
	bt.add_theme_stylebox_override("pressed", st2); var dis := st.duplicate(); dis.bg_color = Color.html(renk); bt.add_theme_stylebox_override("disabled", dis)
	for c in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]: bt.add_theme_color_override(c, Color.html(yazi_renk))
	bt.add_theme_color_override("font_disabled_color", Color.html(yazi_renk))
	return bt
func urun_ikon(k: String, boy := 52) -> Control:
	var yol := "res://ikon/urun/%s.png" % k
	if not FileAccess.file_exists(yol) and k in ["altin", "odun", "tas"]: yol = "res://ikon/%s.svg" % k
	var tr := TextureRect.new(); tr.custom_minimum_size = Vector2(boy, boy); tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if FileAccess.file_exists(yol): tr.texture = load(yol)
	return tr
func panel_ac(baslik: String, ad: String) -> VBoxContainer:
	if insa_panel: insa_panel.queue_free()
	bilgi_panel.visible = false
	insa_panel = PanelContainer.new(); insa_panel.name = ad; insa_panel.set_anchors_preset(Control.PRESET_FULL_RECT); insa_panel.offset_top = 300; insa_panel.offset_bottom = -190; insa_panel.offset_left = 16; insa_panel.offset_right = -16
	insa_panel.add_theme_stylebox_override("panel", kutu_stil(Color(1.0, 0.97, 0.9, 0.98), 26)); _kok_cl.add_child(insa_panel)
	var vb := VBoxContainer.new(); insa_panel.add_child(vb)
	var ust := HBoxContainer.new(); vb.add_child(ust)
	var bl := Label.new(); bl.text = baslik; bl.add_theme_font_size_override("font_size", 42); bl.add_theme_color_override("font_color", Color(0.25, 0.17, 0.1)); bl.size_flags_horizontal = Control.SIZE_EXPAND_FILL; ust.add_child(bl)
	var kp := Button.new(); kp.text = " X "; kp.add_theme_font_size_override("font_size", 32); kp.pressed.connect(func(): insa_panel.queue_free(); insa_panel = null); ust.add_child(kp)
	var sc := ScrollContainer.new(); sc.size_flags_vertical = Control.SIZE_EXPAND_FILL; vb.add_child(sc)
	var liste := VBoxContainer.new(); liste.size_flags_horizontal = Control.SIZE_EXPAND_FILL; liste.add_theme_constant_override("separation", 12); sc.add_child(liste)
	return liste
func etiket(ata: Control, yazi: String, boy := 26, renk := Color(0.3, 0.22, 0.15)) -> Label:
	var l := Label.new(); l.text = yazi; l.add_theme_font_size_override("font_size", boy); l.add_theme_color_override("font_color", renk); l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; ata.add_child(l); return l
func siparis_ac():
	# web siparisCiz: alttan krem çekmece; kartta müşteri, ⏳ süre, ürün ikonlu adetler, altın/tecrübe, yeşil "Teslim et" ve ✕
	if kayit_v.is_empty(): return
	if not kayit_v.get("siparis") is Array: kayit_v["siparis"] = []
	var liste := panel_alt("Siparişler", "siparis", false); liste.add_theme_constant_override("separation", 16)
	for sp in kayit_v["siparis"]:
		var ok := yeter_hepsi(sp["istek"])
		var kart := PanelContainer.new(); liste.add_child(kart)
		var ks := StyleBoxFlat.new(); ks.bg_color = Color.html("#f1fbe8") if ok else Color.html("#fffaf0"); ks.border_color = Color.html("#5aa83a") if ok else Color.html("#c9a868"); ks.set_border_width_all(4); ks.set_corner_radius_all(26)
		ks.content_margin_left = 20; ks.content_margin_right = 20; ks.content_margin_top = 16; ks.content_margin_bottom = 16; kart.add_theme_stylebox_override("panel", ks)
		var g := GridContainer.new(); g.columns = 2; g.add_theme_constant_override("h_separation", 14); g.add_theme_constant_override("v_separation", 8); kart.add_child(g)
		var kal: int = max(1, int(ceil((float(sp["bitis"]) - simdi_ms()) / 60000.0)))
		var sol := VBoxContainer.new(); sol.size_flags_horizontal = Control.SIZE_EXPAND_FILL; sol.add_theme_constant_override("separation", 0); g.add_child(sol)
		etiket(sol, str(sp["kim"]), 25, Color.html("#4a3218"))
		etiket(sol, "⏳ %d dk" % kal, 20, Color.html("#c0392b") if kal <= 10 else Color(0.29, 0.2, 0.09, 0.75))
		var si := HBoxContainer.new(); si.alignment = BoxContainer.ALIGNMENT_END; si.size_flags_vertical = Control.SIZE_SHRINK_CENTER; si.add_theme_constant_override("h_separation", 18); g.add_child(si)
		for k in sp["istek"]:
			var h := HBoxContainer.new(); h.add_theme_constant_override("separation", 4); si.add_child(h)
			h.add_child(urun_ikon(k, 34))
			var az := sahip(k) < float(sp["istek"][k])
			etiket(h, "%d/%d" % [int(min(sahip(k), float(sp["istek"][k]))), int(sp["istek"][k])], 26, Color.html("#c0392b") if az else Color.html("#4a3218")).autowrap_mode = TextServer.AUTOWRAP_OFF
		var so := HBoxContainer.new(); so.add_theme_constant_override("separation", 6); g.add_child(so)
		so.size_flags_vertical = Control.SIZE_SHRINK_CENTER; so.alignment = BoxContainer.ALIGNMENT_END
		so.add_child(urun_ikon("altin", 30)); etiket(so, str(int(sp["altin"])), 27, Color.html("#4a3218")).autowrap_mode = TextServer.AUTOWRAP_OFF; etiket(so, "  ⭐%d" % int(sp["xp"]), 22, Color(0.29, 0.2, 0.09, 0.8)).autowrap_mode = TextServer.AUTOWRAP_OFF
		var sd := HBoxContainer.new(); sd.alignment = BoxContainer.ALIGNMENT_END; sd.size_flags_vertical = Control.SIZE_SHRINK_CENTER; sd.add_theme_constant_override("separation", 12); g.add_child(sd)
		var id = sp["id"]
		var bt := web_dugme("Teslim et", "#4fa83a" if ok else "#b5c9a8", "#ffffff"); bt.disabled = not ok; bt.pressed.connect(func(): siparis_teslim(id)); sd.add_child(bt)
		var sl := web_dugme("✕", "#5a4632", "#fff3d6", Vector2(64, 0)); sl.pressed.connect(func(): kayit_v["siparis"] = kayit_v["siparis"].filter(func(x): return x["id"] != id); kayit_yaz_koy(); siparis_ac()); sd.add_child(sl)
	var son := "Liste dolu; teslim ettikçe yeni müşteri gelir." if kayit_v["siparis"].size() >= siparis_max() else "Sıradaki müşteri %d dk içinde gelir." % max(1, int(ceil((float(kayit_v.get("sipSonraki", simdi_ms())) - simdi_ms()) / 60000.0)))
	var bk := PanelContainer.new(); var bs := StyleBoxFlat.new(); bs.bg_color = Color(1, 0.98, 0.94, 0.6); bs.border_color = Color(0.79, 0.66, 0.41, 0.6); bs.set_border_width_all(4); bs.set_corner_radius_all(26); bs.content_margin_top = 16; bs.content_margin_bottom = 16
	bk.add_theme_stylebox_override("panel", bs); liste.add_child(bk)
	var bl := etiket(bk, son, 24, Color(0.29, 0.2, 0.09, 0.6)); bl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
# web xpEkle penceresi: "Seviye N!", ödül ve yeni açılanlar
func seviye_modal(lv: int, odul: int):
	ses("gorev")
	var acilan := []
	for t in BINA_BILGI:
		if int(BINA_BILGI[t].get("lv", 1)) == lv and not BINA_BILGI[t].get("gizli", false): acilan.append(BINA_BILGI[t]["ad"])
	for e in VERI["ekin"]:
		if int(VERI["ekin"][e].get("lv", 1)) == lv: acilan.append(urun_ad(e))
	# web gibi: kararan arka plan, ⭐ ikonu, ortak pencere
	var sat := ["Ödül: +%d altın" % odul]
	if acilan.size() > 0: sat.append("Yeni açılanlar: " + ", ".join(acilan))
	modal_ac("Seviye %d!" % lv, sat, [["Harika!", func(): pass]], "yildiz")
# --- köy olayları + gazete: web OLAYLAR/olayAdim/gazete/gazeteAdim — en sık 15 dakikada bir, iki seçenekli kısa olay; sonuç hiçbir zaman ceza değil
var _modal: Control
func modal_ac(baslik: String, satirlar: Array, butonlar: Array, ikon := ""):
	if _modal: _modal.queue_free()
	# web .modal: arkası kararır, pencere ortada; isteğe bağlı üstte büyük ikon (web .kupa)
	var kar := ColorRect.new(); kar.color = Color(0.08, 0.05, 0.02, 0.45); kar.set_anchors_preset(Control.PRESET_FULL_RECT); kar.mouse_filter = Control.MOUSE_FILTER_STOP; _kok_cl.add_child(kar); kar.z_index = 50
	var p := PanelContainer.new(); p.set_anchors_preset(Control.PRESET_CENTER); p.custom_minimum_size = Vector2(640, 0); p.grow_horizontal = Control.GROW_DIRECTION_BOTH; p.grow_vertical = Control.GROW_DIRECTION_BOTH
	var st := kutu_stil(Color(1.0, 0.96, 0.86), 30); st.border_color = Color(0.72, 0.52, 0.28); st.set_border_width_all(5); st.content_margin_left = 30; st.content_margin_right = 30; st.content_margin_top = 24; st.content_margin_bottom = 24
	p.add_theme_stylebox_override("panel", st); kar.add_child(p); _modal = kar
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 14); p.add_child(v)
	if ikon != "" and FileAccess.file_exists("res://ikon/urun/%s.png" % ikon):
		var ik := urun_ikon(ikon, 96); ik.size_flags_horizontal = Control.SIZE_SHRINK_CENTER; v.add_child(ik)
	var b := etiket(v, baslik, 44, Color(0.45, 0.28, 0.08)); b.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	for s in satirlar: etiket(v, s, 28)
	for d in butonlar:
		var bt := Button.new(); bt.text = d[0]; bt.add_theme_font_size_override("font_size", 28); bt.custom_minimum_size = Vector2(0, 76); bt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		var renk := Color.html("#4fa83a") if d.size() < 3 else Color.html("#6b5a48")
		var yb := kutu_stil(renk, 22); yb.shadow_color = renk.darkened(0.4); yb.shadow_offset = Vector2(0, 6); var yb2: StyleBoxFlat = yb.duplicate(); yb2.bg_color = renk.darkened(0.1)
		bt.add_theme_stylebox_override("normal", yb); bt.add_theme_stylebox_override("hover", yb); bt.add_theme_stylebox_override("pressed", yb2); bt.add_theme_stylebox_override("focus", yb)
		for c in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]: bt.add_theme_color_override(c, Color.html("#fff3d6"))
		var f: Callable = d[1]
		bt.pressed.connect(func(): kar.queue_free(); _modal = null; f.call()); v.add_child(bt)
func emoji_sil(s: String) -> String:
	var o := ""
	for ch in s:
		var c := ch.unicode_at(0)
		if c >= 0x2190 and not ThemeDB.fallback_font.has_char(c) and c != 0xFE0F and c != 0x200D: continue  # emoji yazı tipinde olmayan işaret atılır
		o += ch
	return o.strip_edges().replace("  ", " ")
func gazete(m: String):
	if not kayit_v.get("gazete") is Array: kayit_v["gazete"] = []
	var g: Array = kayit_v["gazete"]; g.append({"gun": gun_no(), "m": m})
	if OS.is_debug_build() and DisplayServer.get_name() == "headless": print("GAZETE ", m, " halk=", kayit_v.get("halk"))
	if g.size() > 60: g.reverse(); g.resize(60); g.reverse()
const GUN_AD := ["Pazartesi", "Salı", "Çarşamba", "Perşembe", "Cuma", "Cumartesi", "Pazar"]
func gazete_adim():
	var bugun := gun_no(); var h := oyun_saati(); var zorla := "--gazete" in OS.get_cmdline_user_args()
	if kayit_v.get("gazeteOkundu") == null: kayit_v["gazeteOkundu"] = bugun; return
	if zorla and not _gazete_zorlandi: _gazete_zorlandi = true; kayit_v["gazeteOkundu"] = bugun - 3
	if int(kayit_v["gazeteOkundu"]) >= bugun or h < 7 or h > 12 or _modal != null or insa_panel != null: return
	var dun: Array = (kayit_v.get("gazete", []) as Array).filter(func(g): return int(g["gun"]) >= int(kayit_v["gazeteOkundu"]) and int(g["gun"]) < bugun)
	if zorla and dun.is_empty(): dun = (kayit_v.get("gazete", []) as Array).slice(-8)
	kayit_v["gazeteOkundu"] = bugun
	if dun.is_empty(): return
	if kayit_v.get("ilkGun") == null: kayit_v["ilkGun"] = bugun - 1
	var yil := int(floor((bugun - int(kayit_v["ilkGun"])) / 8.0)) + 1; var m := mevsim()
	var sat := ["%s · %d. yıl · %s" % [m["ad"], yil, GUN_AD[bugun % 7]]]
	for g in dun.slice(-8): sat.append("• " + emoji_sil(str(g["m"])))
	modal_ac("%s Gazetesi" % str(kayit_v.get("ad", "Köy") if kayit_v.get("ad") != null else "Köy"), sat, [["Okudum", func(): pass]], "gazete")
	kayit_yaz_koy()
var _gazete_zorlandi := false
var _olaytik := false
# Türkçe ek uyumu: Ayşe'nin, Ahmet'in, Saniye'yi
const UNLU := "aeıioöuüâîû"
func son_unlu(ad: String) -> String:
	var k := ad.to_lower().replace("I", "ı"); var u := "e"
	for ch in k:
		if UNLU.contains(ch): u = ch
	return u
func ek_i(ad: String, kay: String) -> String:
	var u := "e" if (ad.ends_with("al") or ad.ends_with("âl")) else son_unlu(ad)
	var d := "ı" if "aıâ".contains(u) else ("i" if "eiî".contains(u) else ("u" if "ouû".contains(u) else "ü"))
	return ad + "'" + (kay if UNLU.contains(ad.right(1).to_lower()) else "") + d
func ilgi(ad: String) -> String: return ek_i(ad, "n") + "n"
func belirtme(ad: String) -> String: return ek_i(ad, "y")
func rast_kisi(f = null):
	var l: Array = (kayit_v.get("nufus", []) as Array).filter(func(k): return yas(k) >= 18 and (f == null or f.call(k)))
	return l[randi() % l.size()] if not l.is_empty() else null
func olay_odul(o: Dictionary) -> String:
	var l := []
	if o.has("altin"): kayit_v["res"]["altin"] = float(kayit_v["res"]["altin"]) + o["altin"]; l.append("+%d altın" % o["altin"])
	if o.has("odun"): kayit_v["res"]["odun"] = float(kayit_v["res"]["odun"]) + o["odun"]; l.append("+%d odun" % o["odun"])
	if o.has("env"):
		for k in o["env"]: env_ekle(k, int(o["env"][k])); l.append("+%d %s" % [o["env"][k], urun_ad(k)])
	if o.has("xp"): xp_ekle(float(o["xp"])); l.append("+%d tecrübe" % o["xp"])
	if o.has("dugun") and not kayit_v.get("ozel") is Dictionary: ozel_planla({"tur": "dugun", "damat": o["dugun"][0], "gelin": o["dugun"][1]})
	if o.has("mutlu"): kayit_v["olayMutlu"] = simdi_ms() + float(o["mutlu"]) * 60000.0; l.append("köy memnun")
	ust_guncelle(); kayit_yaz_koy(); return ", ".join(l)
const OLAY_SART := {"tavuk": [15, "kumes"], "inek": [15, "ahir"], "kizisteme": [40, ""], "gurbetci": [80, ""], "imece": [30, ""], "kahvetv": [100, "kahvehane"], "yagmur": [15, ""], "akraba": [15, ""], "telefon": [150, "muhtar"], "elektrik": [250, ""], "otobus": [400, ""], "sunnet": [60, ""], "karne": [150, "okul"], "dugunkurban": [50, ""], "maya": [30, "mandira"], "baytar": [40, "ahir"], "yayla": [25, "agil"], "mektup": [100, ""]}
const OLAY_TEK := ["telefon", "elektrik", "otobus"]
func olay_kosul(id: String) -> bool:
	var s: Array = OLAY_SART[id]
	if nufus_say() < int(s[0]): return false
	if s[1] != "" and not bina_var(s[1]): return false
	if id in OLAY_TEK and (kayit_v.get("olayGor", {}) as Dictionary).has(id): return false
	if id == "akraba": return nufus_say() < 80
	if id == "otobus": return kasaba_mi() or bina_var("otogar")
	if id == "yayla": return int(mevsim()["i"]) == 1
	if id == "mektup": return not kasaba_mi()
	return true
func olay_yap(id: String) -> Variant:
	var kad := func(k): return k["cins"] == "k"
	var erk := func(k): return k["cins"] == "e"
	match id:
		"tavuk":
			var a = rast_kisi(kad); if a == null: return null
			var b = rast_kisi(func(k): return k["id"] != a["id"]); if b == null: return null
			return {"b": "Tavuk kavgası", "m": "%s Hanım'ın tavukları yine %s bahçesine girmiş, maydanozları dibinden yemiş! %s kapıya dikilmiş, söyleniyor." % [a["ad"], ilgi(b["ad"]), b["ad"]],
				"s": [["🤝 Arayı bul, çay demlet", "İki komşu bir demlik çayla barıştı. Tavuklar da affedildi.", {"mutlu": 20, "xp": 3}], ["🪵 Araya çit çektir", "Çit çekildi; tavuklar şimdi çitin üstünden bakıp gıdaklıyor.", {"xp": 5, "env": {"yumurta": 2}}]]}
		"inek":
			return {"b": "Sarıkız kaçtı!", "m": "Ahırın kapısı açık kalmış, Sarıkız dağa doğru gidiyor! Biri peşine düşmezse geri gelmeyebilir.",
				"s": [["🏃 Çocuklarla birlikte yakalayın", "Yarım saatlik kovalamacadan sonra Sarıkız yakalandı. Çocuklar bunu yıllarca anlatacak!", {"mutlu": 25, "xp": 4}], ["🌾 Bir kova yemle çağır", "Sarıkız yemi görünce kendi kendine ahıra döndü. Akıllı hayvan!", {"env": {"sut": 2}, "xp": 3}]]}
		"kizisteme":
			var d = rast_kisi(func(k): return k["cins"] == "e" and k.get("es") == null and yas(k) < 35)
			var g = rast_kisi(func(k): return k["cins"] == "k" and k.get("es") == null and yas(k) < 33)
			if d == null or g == null: return null
			return {"b": "Kız isteme", "m": "%s ailesiyle %s istemeye gitti. Gelin adayı kahveleri getirdi… %s kahvesinden tuz kokusu geliyor." % [d["ad"], belirtme(g["ad"]), ilgi(d["ad"])],
				"s": [["😬 Hiç bozmadan iç", "%s tuzlu kahveyi tek dikişte içti, gözünü bile kırpmadı. \"Bu çocuk sabırlıymış\" dendi, kız verildi! Düğün hazırlıkları başladı." % d["ad"], {"mutlu": 30, "xp": 6, "dugun": [d["id"], g["id"]]}], ["Gülüp \"bir şeker alayım\" de", "Herkes kahkahaya boğuldu, buzlar eridi. %s babası \"Esprili damat iyidir\" dedi." % ilgi(g["ad"]), {"mutlu": 30, "altin": 15}]]}
		"gurbetci":
			var a = rast_kisi()
			return {"b": "Almancı geldi!", "m": "%s Almanya'daki amcası yaz tatiline geldi: Mercedes'in bagajı hediye dolu, köy meydanında kalabalık var." % (ilgi(a["ad"]) if a != null else "Köyün"),
				"s": [["🎁 Hediyeleri köyde dağıtsın", "Çocuklara çikolata, kadınlara kahve makinesi, kahveye televizyon! \"Bizim orada böyle değil\" sohbeti üç gün sürdü.", {"mutlu": 30, "xp": 5}], ["🕌 Camiye bağış yapsın", "Amca camiye halı aldırdı, köye de bir miktar para bıraktı.", {"altin": 40, "xp": 4}]]}
		"imece":
			var a = rast_kisi(erk)
			return {"b": "İmece", "m": "%s evinin çatısı akıyor, iskele kuruldu. Köylüler \"Ne duruyoruz, imeceye!\" dedi." % (ilgi(a["ad"]) if a != null else "Bir köylünün"),
				"s": [["🔨 Bütün köy toplansın", "Sabah başlandı, öğlene çatı bitti, akşama da kazanlar kuruldu. Ortaya pilav, ayran, helva!", {"mutlu": 30, "xp": 6}], ["🪵 Ambardan kereste ver", "Ustalar keresteyle işi çabuk bitirdi, ev sahibi teşekkür için ambara ürün getirdi.", {"env": {"bugday": 4}, "xp": 4}]]}
		"kahvetv":
			return {"b": "Kahvede maç", "m": "Kahvehanede akşam maç var ama televizyon karlı gösteriyor. Antenin başına kim çıkacak?",
				"s": [["📡 Gençleri çatıya gönder", "\"Tamam! Biraz sola… Tamam tamam!\" Son dakikada görüntü geldi, gol de o an oldu!", {"mutlu": 25, "xp": 3}], ["📻 Radyodan dinleyin", "Herkes radyonun başında toplandı, spiker anlattıkça kahve inledi. Eski günler gibi.", {"mutlu": 20, "altin": 8}]]}
		"yagmur":
			return {"b": "Yağmur duası", "m": "Uzun zamandır yağmur yok, tarlalar susadı. Yaşlılar \"yağmur duasına çıkalım\" diyor.",
				"s": [["🤲 Bütün köy tepeye çıksın", "Dua edildi, kazanlarda yemek pişti. Akşamüstü bulutlar toplandı, ertesi gün bereketli bir yağmur yağdı!", {"env": {"bugday": 4}, "mutlu": 20, "xp": 4}], ["💧 Kuyulardan su taşıyın", "🪣 Köylüler kova kova su taşıdı. Yorgun ama mutlu bir gün oldu.", {"xp": 5, "altin": 6}]]}
		"akraba":
			var a = rast_kisi()
			return {"b": "Göçebe akrabalar", "m": "Yayladan inen bir kervan köyün kenarında durdu: %s uzak akrabaları! Develer çöktü, çadırlar kuruluyor." % (ilgi(a["ad"]) if a != null else "ailenin"),
				"s": [["🍲 Kazan kurup ağırla", "Bütün gece ateş başında eski hikâyeler anlatıldı. Akrabalar \"boş ev olursa biz de kalırız\" dedi.", {"mutlu": 30, "xp": 5}], ["🧀 Yayla peyniri al", "Akrabalar tulum peyniri ve yün bıraktı, karşılığında bir çuval un aldılar.", {"env": {"yun": 3}, "altin": 10}]]}
		"telefon":
			return {"b": "Köyün ilk telefonu", "m": "Muhtarlığa köyün ilk telefonu bağlandı! Daha ilk gün çaldı: \"Alo, Almanya'dan arıyoruz!\" Bütün köy muhtarlığın önüne toplandı.",
				"s": [["📞 Herkes sırayla konuşsun", "Herkes gurbetteki akrabasıyla üç dakika konuştu, nineler telefona bağırarak \"duyuyor musun oğlum?\" dedi.", {"mutlu": 40, "xp": 10}], ["📒 Muhtar deftere yazsın", "Muhtar \"telefon defteri\" tuttu; arayanın adı, saati, konuşulan dakika… Düzen sağlandı!", {"altin": 30, "xp": 8}]]}
		"elektrik":
			return {"b": "Köye elektrik geldi!", "m": "Direkler dikildi, teller çekildi. Bu akşam köyde ilk kez ampuller yanacak! Herkes meydanda bekliyor.",
				"s": [["🎉 Şalteri muhtar indirsin", "Muhtar \"Bismillah\" deyip şalteri indirdi, köy bir anda aydınlandı! Çocuklar çığlık attı, yaşlılar gözyaşlarını sildi.", {"mutlu": 50, "xp": 15}], ["🕯️ Son gaz lambası gecesi", "Elektrik yarına bırakıldı; son bir gece gaz lambası ışığında türküler söylendi. Ertesi akşam ampuller yandı.", {"mutlu": 40, "xp": 12}]]}
		"otobus":
			return {"b": "İlk otobüs seferi", "m": "Şehre ilk otobüs seferi başladı! Muavin \"Şehre gidenler, son iki koltuk!\" diye bağırıyor. Tavuk sepetini kucağına alan teyze ön koltuğa kuruldu.",
				"s": [["🎒 Gençler şehri görsün", "Gençler şehirden döndü: \"Orada binalar göğe değiyor!\" Akşam kahvede şehir hikâyeleri dinlendi.", {"mutlu": 35, "xp": 10}], ["🧺 Ürünleri şehre götürün", "Otobüsün bagajı sepet, çuval doldu. Şehir pazarında iyi fiyata satıldı!", {"altin": 60, "xp": 8}]]}
		"sunnet":
			var c: Array = (kayit_v.get("nufus", []) as Array).filter(func(k): return k["cins"] == "e" and yas(k) >= 5 and yas(k) <= 10)
			if c.is_empty(): return null
			var a: Dictionary = c[randi() % c.size()]
			return {"b": "Sünnet düğünü", "m": "Küçük %s sünnet olacak! Pelerini, şapkası, asası hazır; ata binip köyü dolaşmak istiyor." % a["ad"],
				"s": [["🐎 Atla köy turu", "%s beyaz atın üstünde köyü dolaştı, herkes cebine para sıkıştırdı. \"Maşallah, aslan gibi!\"" % a["ad"], {"mutlu": 30, "xp": 5}], ["🎪 Meydanda şenlik", "Meydanda kukla oynatıldı, pişmaniye dağıtıldı; çocuklar akşama kadar eğlendi.", {"mutlu": 35, "altin": 10}]]}
		"karne":
			var c: Array = (kayit_v.get("nufus", []) as Array).filter(func(k): return yas(k) >= 7 and yas(k) < 15)
			var a = c[randi() % c.size()] if not c.is_empty() else null
			return {"b": "Karne günü", "m": "Okulda karneler dağıtıldı. %s Kahvede babalar karne konuşuyor." % ((a["ad"] + " takdir aldı!") if a != null else "Çocuklar karnelerini kapıp evlerine koştu."),
				"s": [["🍦 Çocuklara dondurma", "Bakkalın bütün dondurmaları bitti! Çocuklar yaz tatiline mutlu girdi.", {"mutlu": 30, "xp": 4}], ["📖 Öğretmene teşekkür", "Köylüler öğretmene ev yapımı reçel ve peynir götürdü; öğretmen çok duygulandı.", {"mutlu": 20, "xp": 6}]]}
		"dugunkurban":
			return {"b": "Kazan kaynıyor", "m": "Hasat iyi geçti, kadınlar \"meydanda keşkek kazanı kuralım\" diyor.",
				"s": [["🍲 Kazanlar kurulsun", "Bütün gece keşkek dövüldü, davul zurna eşliğinde köy doydu.", {"mutlu": 30, "xp": 5}], ["🥖 Fırında ekmek dağıtılsın", "Fırından sıcak ekmek kokusu yayıldı, her eve iki somun gitti.", {"env": {"ekmek": 2}, "mutlu": 15}]]}
		"maya":
			var a = rast_kisi(kad); if a == null: return null
			var g = rast_kisi(func(k): return k["cins"] == "k" and k["id"] != a["id"]); if g == null: return null
			return {"b": "Maya istemeye geldi", "m": "Köye yeni gelin gelen %s, %s meşhur yoğurdundan bir kaşık maya istiyor." % [g["ad"], ilgi(a["ad"])],
				"s": [["🥄 Mayayı ver, tarifi de anlat", "%s hem maya verdi hem sütün ne kadar ılık olacağını gösterdi. Ertesi sabah %s yoğurdu kaşık dikecek kadar tuttu!" % [a["ad"], ilgi(g["ad"])], {"env": {"yogurt": 2}, "mutlu": 20, "xp": 4}], ["👭 Mandırada birlikte mayalasınlar", "İki kadın mandırada bir kazan süt mayaladı; gelin köye ısındı, mandıranın da yeni bir eli oldu.", {"env": {"yogurt": 3}, "xp": 6}]]}
		"baytar":
			var a = rast_kisi(erk)
			return {"b": "Baytar köyde", "m": "İlçeden baytar (veteriner) geldi, hayvanlara aşı yapacak.%s" % ((" " + a["ad"] + " Ağa \"bizimkiler sapasağlam\" diye homurdanıyor.") if a != null else ""),
				"s": [["💉 Bütün hayvanlar aşılansın", "Baytar akşama kadar ahır ahır dolaştı. Hayvanlar aşılandı, sütü de bereketlendi.", {"env": {"sut": 3}, "xp": 6}], ["📚 Gençlere hayvan bakımını anlatsın", "Baytar kahvede gençlere yem, su ve ahır temizliğini anlattı. İçlerinden biri \"ben de baytar olacağım\" dedi!", {"mutlu": 20, "xp": 8}]]}
		"yayla":
			return {"b": "Yayla vakti", "m": "Ovada ot sarardı. Çobanlar \"koyunları yaylaya çıkaralım\" diyor.",
				"s": [["🐑 Sürüyle yaylaya çıkın", "Sürü yaylada bir hafta otladı; çobanlar dönüşte tulum tulum yün ve yayla tereyağı getirdi.", {"env": {"yun": 3, "tereyag": 1}, "xp": 5}], ["🔥 Yaylada şenlik", "Yaylada kazanlar kuruldu, kemençe çalındı, horon tepildi. Köy serinleyip döndü.", {"mutlu": 35, "xp": 4}]]}
		"mektup":
			var a = rast_kisi(func(k): return yas(k) >= 40); if a == null: return null
			return {"b": "Şehirden mektup", "m": "%s, şehirde çalışan oğlundan mektup aldı: \"Köy kasaba olursa dönüp orada iş kuracağım.\"" % a["ad"],
				"s": [["\"Dön oğul, köyde iş çok\" yazsın", "%s mektuba köyün yeni dükkânlarını, mandırayı, fırını anlattı. Kahvede herkes \"kasaba olmaya az kaldı\" diye konuştu." % a["ad"], {"mutlu": 30, "xp": 8}], ["📦 Koli yollasın: peynir, tarhana, yün çorap", "Koli ertesi gün şehre yola çıktı. Oğlundan cevap geldi: \"Koliyi açınca bütün koğuş köy kokusuna toplandı!\"", {"mutlu": 20, "altin": 15, "xp": 5}]]}
	return null
var _olay_sayac := 0
func olay_adim():
	var zorla := ""
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--olay="): zorla = a.substr(7)
	_olay_sayac += 1
	if _olay_sayac < (3 if zorla != "" else 30): return
	_olay_sayac = 0
	if _modal != null or insa_panel != null or hayalet != null or koyluler.size() < 2 or not sahne.is_empty() or not _etk.is_empty(): return
	var t := simdi_ms()
	if zorla == "":
		if t < float(kayit_v.get("olaySon", 0) if kayit_v.get("olaySon") != null else 0) + 15 * 60000.0 or randf() > 0.35: return
	elif _olay_zorlandi: return
	_olay_zorlandi = true
	if not kayit_v.get("olayGor") is Dictionary: kayit_v["olayGor"] = {}
	var gor: Dictionary = kayit_v["olayGor"]
	var aday: Array = OLAY_SART.keys().filter(func(id): return olay_kosul(id))
	aday.shuffle(); aday.sort_custom(func(a, b): return float(gor.get(a, 0)) < float(gor.get(b, 0)))
	if zorla != "": aday = [zorla]
	for id in aday.slice(0, 4):
		var v: Variant = olay_yap(id)
		if v == null: continue
		kayit_v["olaySon"] = t; gor[id] = t
		sahne_kur(id, v); kayit_yaz_koy()
		if zorla != "": hedef = sahne["yer"]; kamera_guncelle()  # test: kamerayı olay yerine al
		if "--olaysec" in OS.get_cmdline_user_args(): sahne_tikla()
		return
var _olay_zorlandi := false
var _halk_say := 0
var _gelen_test := false
# --- aşamalar: web statuAdi/kasabaMi/ilceMi/sehirMi/halkAdim/sonrakiHedef — Oba → Mezra → Köy → Kasaba → İlçe → Şehir (yalnız nüfusa bağlı; binalar önerilir)
const KASABA_NUFUS := 2000
const ILCE_NUFUS := 10000
const SEHIR_NUFUS := 50000
const KASABA_BINA := [["muhtar", "Muhtarlık"], ["okul", "Okul"], ["cami", "Cami"], ["pazar", "Pazar"]]
const ILCE_BINA := [["belediye", "Belediye"], ["lise", "Lise"], ["saglik", "Sağlık Ocağı"], ["karakol", "Polis Karakolu"]]
const SEHIR_BINA := [["hastane", "Devlet Hastanesi"], ["universite", "Üniversite"], ["stadyum", "Stadyum"], ["esnafodasi", "Esnaf Odası"]]
const GOC_SINIR := 40
func sehir_mi() -> bool: return kayit_v.get("sehir", false) == true or (ilce_mi() and nufus_say() >= SEHIR_NUFUS)
func statu_adi() -> String:
	var n := nufus_say()
	if sehir_mi(): return "Şehir"
	if ilce_mi(): return "İlçe"
	if kasaba_mi(): return "Kasaba"
	return "Oba" if n < 15 else ("Mezra" if n < 80 else "Köy")
func ev_kapasite(b: Dictionary) -> int:
	if b.get("insa") != null: return 0
	var lv := int(b.get("lv", 1)); var t: String = b["tip"]; var c := 0
	if t == "cadir": c = 4
	elif t == "ev" or t == "teras": c = 4 + 4 * lv
	elif t == "apartman": c = 30 * lv
	elif t == "site": c = 400 * lv
	elif t == "rezidans": c = 2000 * lv
	elif t == "lojman": c = 5
	return int(ceil(c / 2.0)) if b.get("hasar", false) == true else c
func nufus_kapasite() -> int:
	var t := 0
	for b in kayit_v["b"]: t += ev_kapasite(b)
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--kapek="): t += int(a.substr(8))  # test: ek konut kapasitesi
	return t
func halk_adim():
	# her 2 saniyede nüfus kapasiteye doğru yavaşça büyür; memnuniyet hızlandırır
	var kap := nufus_kapasite(); var isim := (kayit_v.get("nufus", []) as Array).size()
	if kayit_v.get("halk") == null: kayit_v["halk"] = max(isim, round(kap * 0.85))
	var h := float(kayit_v["halk"])
	if h < isim: h = isim
	if h > kap: h = max(isim, kap)
	elif h < kap:
		var mp := memnun_puan()
		var once := h
		if mp >= GOC_SINIR or nufus_say() < 80: h = min(float(kap), h + max(0.02, (kap - h) * 0.003) * (0.4 + mp / 80.0))
		var yeni := int(floor(h / AILE_KISI)) - int(floor(once / AILE_KISI))
		if yeni > 0 and once > 10: gelen_aile += yeni
	if "--gelen" in OS.get_cmdline_user_args() and gelen_aile == 0 and gelen_k.is_empty() and not _gelen_test: _gelen_test = true; gelen_aile = 2; gelen_bekle = 0
	kayit_v["halk"] = h
	statu_kontrol(); goc_kontrol()
func ev_yeniden_ciz():
	for b in kayit_v["b"]:
		if b["tip"] == "ev": bina_kaldir_dunya(b); bina_ciz_tek(b)
func statu_kontrol():
	if _modal != null: return
	var ad: String = str(kayit_v.get("ad", "")) if kayit_v.get("ad") != null else ""
	if kayit_v.get("ilce", false) == true and kayit_v.get("sehir", false) != true and sehir_mi():
		kayit_v["sehir"] = true; ses("gorev"); kayit_yaz_koy(); ev_yeniden_ciz(); gazete("%s artık bir şehir! Köyden indik, şehre vardık." % (ad if ad != "" else "İlçemiz"))
		modal_ac("Tebrikler, artık bir şehirsin!", ["Nüfusun %s oldu." % noktali(nufus_say()), "Bir çadırla başlayan oba; mezra, köy, kasaba, ilçe derken koca bir şehir oldu. Köyden indin, şehre vardın!"], [["Harika!", func(): pass]], "kupa_sehir")
	elif kayit_v.get("kasaba", false) == true and kayit_v.get("ilce", false) != true and nufus_say() >= ILCE_NUFUS:
		kayit_v["ilce"] = true; ses("gorev"); kayit_yaz_koy(); ev_yeniden_ciz(); gazete("%s artık bir ilçe!" % (ad if ad != "" else "Kasabamız"))
		modal_ac("Tebrikler, artık ilçesin!", ["Nüfusun %s oldu." % noktali(nufus_say()), "İnşa → İlçe bölümü açıldı: Esnaf Odası ve Rezidans (her seviye 2000 kişi). Şehir olmak için nüfusu rezidanslarla büyüt."], [["Harika!", func(): pass]], "kupa_ilce")
	elif kayit_v.get("kasaba", false) != true and nufus_say() >= KASABA_NUFUS:
		kayit_v["kasaba"] = true; ses("gorev"); kayit_yaz_koy(); ev_yeniden_ciz(); gazete("%s nüfusu %s oldu, artık kasaba!" % [ad if ad != "" else "Köyümüz", noktali(nufus_say())])
		modal_ac("Tebrikler, artık kasabasın!", ["Nüfusun %s oldu." % noktali(nufus_say()), "İnşa → Kasaba bölümü açıldı: belediye, lise, sağlık ocağı, itfaiye, karakol, otogar, fabrika, asfalt yol ve Konut Sitesi (her seviye 400 kişi).", "Apartmanlar artık 5 kata kadar büyüyebilir."], [["Harika!", func(): pass]], "kupa_kasaba")
func hedef_ac():
	var n := nufus_say(); var kap := nufus_kapasite(); var ad := statu_adi(); var h := {}
	if ad == "Oba": h = {"ad": "Mezra", "nuf": 15, "bina": [], "ipucu": "Ev kur, aile büyüsün; akrabalar gelip yerleşir."}
	elif ad == "Mezra": h = {"ad": "Köy", "nuf": 80, "bina": [], "ipucu": "Evleri çoğalt ve büyüt (her seviye +4 kişi)."}
	elif ad == "Köy": h = {"ad": "Kasaba", "nuf": KASABA_NUFUS, "bina": KASABA_BINA, "ipucu": "Köy Apartmanı kur (kat başına 30 kişi), evleri 6. seviyeye çıkar."}
	elif ad == "Kasaba": h = {"ad": "İlçe", "nuf": ILCE_NUFUS, "bina": ILCE_BINA, "ipucu": "Konut Sitesi kur (seviye başına 400 kişi), apartmanları 5 kata çıkar."}
	elif ad == "İlçe": h = {"ad": "Şehir", "nuf": SEHIR_NUFUS, "bina": SEHIR_BINA, "ipucu": "Rezidans kur (seviye başına 2000 kişi); hastane, üniversite, stadyum yap."}
	else:
		modal_ac("Koca bir şehir oldun!", ["Bir çadırla başlayan yolculuk şehirde bitti. Nüfusun %s." % noktali(n)], [["Tamam", func(): pass]]); return
	var ek := {"Oba": "sın", "Mezra": "sın", "Köy": "sün", "Kasaba": "sın", "İlçe": "sin"}
	var sat := ["Şu an %s%s. Genel ilerleme %%%d." % [ad, ek.get(ad, "sın"), int(round(min(1.0, float(n) / h["nuf"]) * 100))], "Nüfus %s / %s" % [noktali(n), noktali(h["nuf"])]]
	if not (h["bina"] as Array).is_empty():
		sat.append("Önerilen binalar (şart değil, nüfus %s olunca kendiliğinden %s olursun):" % [noktali(h["nuf"]), str(h["ad"]).to_lower()])
		for x in h["bina"]: sat.append("• %s (%s)" % [x[1], "var" if bina_var(x[0]) else "yok"])
	if kap < int(h["nuf"]): sat.append("Evlerin en çok %s kişi alıyor. %s kişiye ulaşmak için daha çok konut gerek." % [noktali(kap), noktali(h["nuf"])])
	sat.append("İpucu: " + h["ipucu"])
	modal_ac("Sıradaki hedef: " + h["ad"], sat, [["Tamam", func(): pass]])
# --- olay köyde sahnelenir (web sahneKur/sahneAdim/sahneZaman/sahneTikla): olay yerinde işaret belirir, yakındaki köylüler toplanır;
# dokununca seçim yapılır, dokunulmazsa SAHNE_BEKLE sonunda olay kendi seyrinde biter
const SAHNE_BEKLE := 240.0
var sahne := {}
func sahne_yer(id: String) -> Vector3:
	var bul := func(t: String):
		for b in kayit_v["b"]:
			if b["tip"] == t and b.get("insa") == null: return b
		return null
	var tip_ := {"maya": "mandira", "baytar": "ahir", "yayla": "agil", "mektup": "muhtar", "kahvetv": "kahvehane", "karne": "okul", "telefon": "muhtar", "otobus": "otogar", "inek": "ahir", "tavuk": "kumes"}
	var b = bul.call(tip_[id]) if tip_.has(id) else null
	if b == null and id == "otobus": b = bul.call("muhtar")
	if id == "imece" and _imece_ev != null: b = _imece_ev
	if b == null and id in ["kizisteme", "imece"]:
		var ev: Array = kayit_v["b"].filter(func(q): return ev_mi(q["tip"]) and q.get("insa") == null)
		if not ev.is_empty(): b = ev[randi() % ev.size()]
	if b == null: b = bul.call("meydan")
	if b == null: b = bul.call("muhtar")
	if b == null:
		var ev: Array = kayit_v["b"].filter(func(q): return ev_mi(q["tip"]) and q.get("insa") == null)
		if not ev.is_empty(): b = ev[0]
	if b == null: return Vector3(hedef.x, 0, hedef.z)
	var kp := kapi_poz(b); var m := bina_merkez(b); var yon := (kp - m); yon.y = 0
	return kp + (yon.normalized() * 0.45 if yon.length() > 0.01 else Vector3.ZERO)
var _imece_ev = null
func imece_iskele(ev: Dictionary) -> Node3D:
	var d = bina_dugum.get(int(ev["id"]))
	if d == null or not is_instance_valid(d["kok"]): return null
	var isk := iskele_yap(BOY.get(ev["tip"], 1)); isk.scale.y = 1.15; d["kok"].add_child(isk); parca_kirli(int(ev["id"])); return isk
func sahne_kur(id: String, v: Dictionary, yer_ = null, kac_ := 5):
	_imece_ev = null
	if id == "imece":
		var l: Array = kayit_v["b"].filter(func(b): return b["tip"] == "ev" and b.get("insa") == null and b.get("hasar", false) != true and bina_dugum.has(int(b["id"])))
		if not l.is_empty(): _imece_ev = l[randi() % l.size()]
	var yer: Vector3 = yer_ if yer_ != null else sahne_yer(id)
	var inek = null
	if id == "inek":
		# ahırdan bir inek kaçar: dağa doğru 6 kare öteye yürür
		var ahirlar: Array = kayit_v["b"].filter(func(b): return b["tip"] == "ahir" and b.get("insa") == null and b.get("hayvan") is Array)
		ahirlar.shuffle()
		for b in ahirlar:
			for h in hayvanlar:
				if int(h["bid"]) != int(b["id"]) or not h.d.visible or h.has("sahneP"): continue
				var hv: Array = b["hayvan"]
				if int(h["j"]) < hv.size() and kayip_mi(hv[int(h["j"])]): continue
				inek = h; inek["b"] = b; break
			if inek != null: break
		if inek != null:
			var m := bina_merkez(inek["b"]); var kac := m
			for dene in 12:
				var aa := randf() * TAU; var p := m + Vector3(cos(aa), 0, sin(aa)) * 6.0; var xi := int(floor(p.x + YARI)); var zi := int(floor(p.z + YARI))
				if xi < 0 or zi < 0 or xi >= WN or zi >= WN: continue
				var tt := int(arazi_t[zi * WN + xi])
				if tt != 0 and tt != 4 and not karo_bina.has(zi * WN + xi): kac = p; break
			inek["sahneP"] = kac; inek["sahneHiz"] = 0.2; yer = kapi_poz(inek["b"]); kac_ = 1
	var tavuklar := []; var kumes = null; var oto := {}
	if id == "tavuk":
		# kümesten üç tavuk en yakın evin bahçesine girer
		for b in kayit_v["b"]:
			if b["tip"] == "kumes" and b.get("insa") == null and b.get("hayvan") is Array: kumes = b; break
		if kumes != null:
			var m := bina_merkez(kumes); var ev = null; var d := 1e9
			for b in kayit_v["b"]:
				if ev_mi(b["tip"]) and b.get("insa") == null:
					var dd: float = (bina_merkez(b) - m).length_squared()
					if dd < d: d = dd; ev = b
			if ev != null:
				yer = kapi_poz(ev); kac_ = 1
				for h in hayvanlar:
					if int(h["bid"]) == int(kumes["id"]) and h.d.visible and tavuklar.size() < 3:
						h["sahneP"] = yer + Vector3(randf_range(-0.3, 0.3), 0, randf_range(-0.3, 0.3)); h["sahneHiz"] = 0.3; tavuklar.append(h)
	if id == "gurbetci":
		# Almancı amcanın arabası köy yollarından gelip meydanda durur
		var gr := Node3D.new(); add_child(gr); var s := sahne_yukle("oto_m")
		if s != null:
			gr.add_child(s); var bas := kamyon_bas(yer); var dur := yer
			var yi := en_yakin_yol(yer)
			if yi >= 0 and (karo_poz(yi) - yer).length() < 3: dur = karo_poz(yi)
			gr.position = bas; oto = {"gr": gr, "yol": yol_rota(bas, dur), "bas": bas}
		else: gr.queue_free()
	var aday: Array = koyluler.filter(func(k): return k.get("insaB") == null)
	aday.sort_custom(func(a, b): return (a.gr.position - yer).length_squared() < (b.gr.position - yer).length_squared())
	var kat: Array = aday.slice(0, kac_)
	for i in kat.size():
		var k: Dictionary = kat[i]; oduncu_birak(k); var a: float = TAU * i / max(1, kat.size()) + randf() * 0.4
		k["sahneH"] = yer + Vector3(cos(a), 0, sin(a)) * 0.5; k["sahneM"] = yer
	var isr := Node3D.new(); add_child(isr); isr.position = yer
	var l := Label3D.new(); l.text = "!"; l.font_size = 160; l.outline_size = 30; l.modulate = Color(1, 0.82, 0.2); l.outline_modulate = Color(0.35, 0.2, 0.05)
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED; l.no_depth_test = true; l.pixel_size = 0.0018; l.position.y = 0.75; isr.add_child(l)
	var l2 := Label3D.new(); l2.text = v["b"]; l2.font_size = 60; l2.outline_size = 16; l2.modulate = Color(1, 0.97, 0.88); l2.outline_modulate = Color(0.25, 0.15, 0.05)
	l2.billboard = BaseMaterial3D.BILLBOARD_ENABLED; l2.no_depth_test = true; l2.pixel_size = 0.0018; l2.position.y = 0.52; isr.add_child(l2)
	sahne = {"id": id, "v": v, "yer": yer, "kat": kat, "faz": "bekle", "t": 0.0, "isaret": isr}
	if _imece_ev != null: sahne["ev"] = _imece_ev; sahne["isk"] = imece_iskele(_imece_ev)
	if inek != null: sahne["inek"] = inek
	if not tavuklar.is_empty(): sahne["tavuklar"] = tavuklar; sahne["kumes"] = kumes
	if not oto.is_empty(): sahne["oto"] = oto
	if id != "tamir": bildir("Köyde bir şey oluyor: %s. Sarı işarete dokun." % v["b"])
func sahne_bitir():
	if sahne.is_empty(): return
	for k in sahne["kat"]:
		k.erase("sahneH"); k.erase("sahneM"); k.ust.rotation.x = 0; k.bekle = 0.0
	if is_instance_valid(sahne["isaret"]): sahne["isaret"].queue_free()
	if sahne.get("isk") != null and is_instance_valid(sahne["isk"]): sahne["isk"].queue_free()
	for h in sahne.get("tavuklar", []): h.erase("sahneP")
	if sahne.get("oto") != null and is_instance_valid(sahne["oto"].gr): sahne["oto"].gr.queue_free()
	if sahne.get("inek") != null:
		var ik = sahne["inek"]; ik.erase("sahneP")
		if ik.has("hiz_eski"): ik.hiz = ik["hiz_eski"]; ik.erase("hiz_eski")
	if sahne.get("tamir", false) and sahne.get("ev") != null:
		sahne["ev"].erase("hasar"); hesapla(); kayit_yaz_koy(); hasar_ciz(); gazete("🔨 Akan çatı imeceyle onarıldı, ev yine eskisi gibi.")
	sahne = {}
func sahne_adim(dt: float):
	if sahne.is_empty(): return
	sahne["t"] = float(sahne["t"]) + dt
	if goc_adim(dt): return
	var isr: Node3D = sahne["isaret"]
	if is_instance_valid(isr): isr.get_child(0).position.y = 0.75 + sin(float(sahne["t"]) * 3.0) * 0.05; isr.visible = sahne["faz"] == "bekle"
	if sahne.get("oto") != null and sahne["id"] == "gurbetci":
		var o: Dictionary = sahne["oto"]
		if sahne["faz"] == "git":
			if kamyon_sur(o, dt, 1.6) or float(sahne["t"]) > 60: sahne_bitir()
			return
		kamyon_sur(o, dt, 1.4)
		if sahne["faz"] == "cozum" and float(sahne["t"]) > 18:
			sahne["faz"] = "git"; sahne["t"] = 0.0; o["yol"] = yol_rota(o.gr.position, o["bas"])
			for k in sahne["kat"]: k.erase("sahneH"); k.erase("sahneM"); k.ust.rotation.x = 0
			sahne["kat"] = []
			return
	if sahne.get("tavuklar") != null and sahne["faz"] == "cozum" and not sahne.get("donus", false) and float(sahne["t"]) > 5:
		sahne["donus"] = true
		for h in sahne["tavuklar"]: h.erase("sahneP")
	var inek = sahne.get("inek")
	if inek != null:
		if is_instance_valid(isr): isr.position = inek.d.position
		if "--olay=inek" in OS.get_cmdline_user_args(): hedef = inek.d.position; kamera_guncelle()
		if sahne["faz"] == "bekle":
			# kovalayan köylü ineğin ardından gider
			for k in sahne["kat"]: k["sahneH"] = inek.d.position + Vector3(0.25, 0, 0.25); k["sahneM"] = inek.d.position
		elif sahne["faz"] == "kacti":
			var f2: Vector3 = inek.sahneP - inek.d.position; f2.y = 0
			if f2.length() < 0.1 or float(sahne["t"]) > 40:
				inek.d.visible = false; var hv: Array = inek["b"]["hayvan"]
				if int(inek["j"]) < hv.size(): hv[int(inek["j"])]["kayip"] = simdi_ms() + 3 * GUN_SN_W * 1000.0; hv[int(inek["j"])]["bit"] = null
				inek.erase("sahneP"); kayit_yaz_koy(); sahne_bitir()
				if "--sahnezaman" in OS.get_cmdline_user_args(): print("INEK kayip ", hv[int(inek["j"])])
			return
		elif sahne["faz"] == "cozum" and not sahne.get("donus", false) and float(sahne["t"]) > 7:
			sahne["donus"] = true; inek.erase("sahneP"); inek.d.position = inek.d.position  # ağılına döner (normal dolaşma hedefi)
			inek["hiz_eski"] = inek.hiz; inek.hiz = 0.24
	if sahne["faz"] == "bekle":
		if float(sahne["t"]) > (5.0 if "--sahnezaman" in OS.get_cmdline_user_args() else SAHNE_BEKLE): sahne_zaman(); print("SAHNE ", kayit_v["gazete"][-1])
	elif float(sahne["t"]) > (24.0 if sahne["id"] == "imece" else 20.0): sahne_bitir()
func sahne_zaman():
	# kimse dokunmadı: olay kendi seyrinde biter (ilk seçeneğin sonucu, keyif artmadan)
	var v: Dictionary = sahne["v"]; var s: Array = v["s"][0]; var od: Dictionary = (s[2] as Dictionary).duplicate(); od.erase("mutlu")
	var yazi := ""
	if sahne["id"] == "inek" and sahne.get("inek") != null:
		var ik = sahne["inek"]; ik["sahneP"] = ik.d.position + (ik.sahneP - bina_merkez(ik["b"])) * 0.6; ik["sahneHiz"] = 0.25
		sahne["faz"] = "kacti"; sahne["t"] = 0.0
		for k in sahne["kat"]: k.erase("sahneH"); k.erase("sahneM")
		sahne["kat"] = []
		gazete("Sarıkız kaçtı! Kimse peşine düşmeyince Sarıkız dağa vurdu; ahırda bir inek eksik. Birkaç gün sonra kendi döner belki."); bildir("🐄 Sarıkız dağa kaçtı, ahırda bir inek eksik")
		return
	if sahne["id"] == "inek": yazi = "Kimse peşine düşmeyince Sarıkız kendi kendine ahıra döndü."
	elif sahne["id"] == "gurbetci":
		gazete("🚗 Almancı amca meydanda kimseyi bulamadı, hediyeleriyle şehre döndü.")
		if sahne.get("oto") != null:
			sahne["faz"] = "git"; sahne["t"] = 0.0; sahne["oto"]["yol"] = yol_rota(sahne["oto"].gr.position, sahne["oto"]["bas"])
			for k in sahne["kat"]: k.erase("sahneH"); k.erase("sahneM"); k.ust.rotation.x = 0
			sahne["kat"] = []
		else: sahne_bitir()
		return
	elif sahne["id"] == "tavuk" and sahne.get("kumes") != null:
		for e in sahne["kumes"]["hayvan"]: e["bit"] = null
		kayit_yaz_koy(); gazete("Tavuk kavgası: Komşu tavukları süpürgeyle kovaladı; telaşlanan tavuklar bu sefer yumurtlamadı."); sahne_bitir(); return
	elif sahne["id"] == "imece" and sahne.get("ev") != null:
		sahne["ev"]["hasar"] = true; hesapla(); kayit_yaz_koy(); hasar_ciz()
		gazete("🔨 Kimse imeceye gelmeyince çatı aktı; ev tamir edilene kadar yarı kapasite."); bildir("🔨 Bir evin çatısı aktı, tamir bekliyor")
		var hev: Dictionary = sahne["ev"]; sahne_bitir()
		if "--tamir" in OS.get_cmdline_user_args(): imece_cagir(hev); print("TAMIR basladi ", sahne.get("faz"), " hasar ", hev.get("hasar"))
		return
	else: yazi = s[1]
	olay_odul(od); gazete(("%s %s" if str(v["b"]).ends_with("!") else "%s: %s") % [v["b"], yazi]); sahne_bitir()
func sahne_tikla():
	if sahne.is_empty() or sahne["faz"] != "bekle" or _modal != null: return
	if sahne["id"] == "goc": goc_tikla(); return
	var v: Dictionary = sahne["v"]; var bt := []
	for s in v["s"]:
		var sec: Array = s
		var sf := func():
			if sahne.is_empty() or sahne["faz"] != "bekle": return
			var od := olay_odul(sec[2]); gazete(("%s %s" if str(v["b"]).ends_with("!") else "%s: %s") % [v["b"], sec[1]])
			sahne["faz"] = "cozum"; sahne["t"] = 0.0; ses("gorev")
			modal_ac(v["b"], [sec[1], od], [["Güzel!", func(): pass]], "olay_" + str(sahne.get("id", "")))
		bt.append([sec[0], sf])
	modal_ac(v["b"], [v["m"]], bt, "olay_" + str(sahne.get("id", "")))
func sahne_dokundu(ekran: Vector2) -> bool:
	if sahne.is_empty() or sahne["faz"] != "bekle": return false
	var p: Vector3 = sahne["yer"] + Vector3(0, 0.6, 0)
	if kamera.is_position_behind(p): return false
	if kamera.unproject_position(p).distance_to(ekran) < 110 or kamera.unproject_position(sahne["yer"]).distance_to(ekran) < 90:
		sahne_tikla(); return true
	return false
func sahne_koylu(k: Dictionary, dt: float) -> bool:
	if not k.has("sahneH"): return false
	var hz: float = k.hiz; k.hiz = 0.45  # olay yerine koşar adım
	var vardi := koylu_yuru(k, k.sahneH, dt); k.hiz = hz
	if vardi:
		var m: Vector3 = k.sahneM; k.gr.rotation.y = lerp_angle(k.gr.rotation.y, atan2(m.x - k.gr.position.x, m.z - k.gr.position.z), dt * 6)
		k.faz += dt
		if sahne.get("faz", "") == "cozum":
			var f := sin(k.faz * 9.0); k.kR.rotation.x = -1.6 + f * 0.3; k.kL.rotation.x = -1.6 - f * 0.3  # el çırpar, sevinir
		else:
			k.kR.rotation.x = -0.5 + sin(k.faz * 2.0) * 0.25; k.kL.rotation.x = lerp(k.kL.rotation.x, 0.0, dt * 4)  # konuşur, el kol sallar
		k.bL.rotation.x = 0.0; k.bR.rotation.x = 0.0
	return true
# --- göç ve gelen aileler (web gocKontrol/gocTikla/gelenAdim): köy mutsuzsa arada bir aile kamyona yükler; sebep düzelirse vazgeçer,
# dokunulmazsa göçer (nüfus 4 azalır). Nüfus her 4 kişi arttıkça bir aile kamyonla gelip evine yerleşir.
const AILE_KISI := 4
const GOC_ARA := 20 * 60000.0
const SOYAD := ["Yılmaz", "Kaya", "Demir", "Şahin", "Çelik", "Aydın", "Öztürk", "Arslan", "Doğan", "Kılıç", "Koç", "Kurt", "Özdemir", "Polat", "Erdem", "Aksoy", "Tekin", "Güneş", "Bulut", "Karaca", "Uçar", "Ateş"]
func aile_adi() -> String: return SOYAD[randi() % SOYAD.size()]
func goc_kamyon() -> Dictionary:
	var gr := Node3D.new(); add_child(gr)
	var bos := sahne_yukle("gockamyon"); var dolu := sahne_yukle("gockamyon_yuklu")
	if bos == null or dolu == null: gr.queue_free(); return {}
	for m in [bos, dolu]: m.scale = Vector3.ONE * 1.1; gr.add_child(m)
	return {"gr": gr, "bos": bos, "dolu": dolu, "yol": []}
func kamyon_yuklu(k: Dictionary, v: bool): k.dolu.visible = v; k.bos.visible = not v
func en_yakin_yol(p: Vector3) -> int:
	var en := -1; var d := 1e9
	for i in _yol_komsu:
		var dd: float = (karo_poz(i) - p).length_squared()
		if dd < d: d = dd; en = i
	return en
func yol_rota(a: Vector3, b: Vector3) -> Array:
	# köyün yollarından BFS; yol yoksa düz gider
	var s := en_yakin_yol(a); var e := en_yakin_yol(b)
	if s < 0 or e < 0: return [b]
	var once := {s: -1}; var kuyruk := [s]; var qi := 0
	while qi < kuyruk.size():
		var i: int = kuyruk[qi]; qi += 1
		if i == e: break
		for j in _yol_komsu.get(i, []):
			if not once.has(j): once[j] = i; kuyruk.append(j)
	if not once.has(e): return [b]
	var l := []; var c := e
	while c != -1: l.push_front(karo_poz(c)); c = once[c]
	l.append(b); return l
func kamyon_bas(p: Vector3) -> Vector3:
	var yol := []
	for b in kayit_v["b"]:
		if b["tip"] in ["yol", "asfalt"]: yol.append(karo_poz(int(b["z"]) * WN + int(b["x"])))
	var uygun := yol.filter(func(q): var d: float = (q - p).length(); return d > 8 and d < 16)
	if not uygun.is_empty(): return uygun[randi() % uygun.size()]
	if not yol.is_empty():
		yol.sort_custom(func(x, y): return (x - p).length() > (y - p).length()); return yol[0]
	var a := atan2(p.z, p.x) + randf_range(-0.4, 0.4); return p + Vector3(cos(a), 0, sin(a)) * 11
func kamyon_sur(k: Dictionary, dt: float, hiz: float) -> bool:
	var gr: Node3D = k.gr; var yol: Array = k.yol
	while not yol.is_empty():
		var h: Vector3 = yol[0]; var f := h - gr.position; f.y = 0
		if f.length() < 0.06: yol.pop_front(); continue
		gr.position += f.normalized() * min(f.length(), hiz * dt); gr.rotation.y = lerp_angle(gr.rotation.y, atan2(f.x, f.z) + PI, dt * 6)  # kabin modelin -z ucunda
		return false
	return true
func goc_park(ev: Dictionary) -> Vector3:
	# kamyon evin önündeki yola yanaşır (yol yoksa kapıya)
	var kp := kapi_poz(ev); var i := en_yakin_yol(kp)
	if i >= 0 and (karo_poz(i) - kp).length() < 2.6: return karo_poz(i)
	return kp
func goc_ev_sec():
	var l: Array = kayit_v["b"].filter(func(b): return ev_mi(b["tip"]) and b["tip"] != "cadir" and b.get("insa") == null and b.get("hasar", false) != true)
	return l[randi() % l.size()] if not l.is_empty() else null
func goc_sebep() -> Dictionary:
	var m := memnuniyet(); var kotu: Array = (m["l"] as Array).filter(func(x): return float(x[0]) < 0)
	kotu.sort_custom(func(a, b): return float(a[0]) < float(b[0]))
	if not kotu.is_empty(): return {"metin": str(kotu[0][1]).split(" (")[0].to_lower()}
	if not (m["eksik"] as Array).is_empty(): return {"metin": str(m["eksik"][0][2]).to_lower() + " yok", "bina": true}
	return {"metin": "köyde huzur kalmadı"}
func goc_log(t: String, n: int):
	var g := gun_no(); var l: Array = (kayit_v.get("gocLog", []) if kayit_v.get("gocLog") is Array else []).filter(func(x): return int(x["g"]) > g - 7)
	var e = null
	for x in l:
		if int(x["g"]) == g and x["t"] == t: e = x
	if e == null: e = {"g": g, "t": t, "n": 0}; l.append(e)
	e["n"] = int(e["n"]) + n; kayit_v["gocLog"] = l
func goc_kontrol():
	if not sahne.is_empty() or koyluler.size() < 2 or _modal != null or hayalet != null or not _etk.is_empty(): return
	var halk := float(kayit_v.get("halk", 0) if kayit_v.get("halk") != null else 0)
	if nufus_say() < 80 or halk - (kayit_v.get("nufus", []) as Array).size() < AILE_KISI: return
	var zorla := "--goc" in OS.get_cmdline_user_args()
	if not zorla and (memnun_puan() >= GOC_SINIR or simdi_ms() < float(kayit_v.get("gocSon", 0) if kayit_v.get("gocSon") != null else 0) + GOC_ARA): return
	var ev = goc_ev_sec(); if ev == null: return
	var k := goc_kamyon(); if k.is_empty(): return
	var park := goc_park(ev); var bas := kamyon_bas(park)
	k.gr.position = bas; k["yol"] = yol_rota(bas, park); kamyon_yuklu(k, false)
	kayit_v["gocSon"] = simdi_ms()
	var ad := aile_adi()
	sahne_kur("goc", {"b": "%s ailesi göç ediyor" % ad, "m": "", "s": []}, park, 2)
	sahne.merge({"ev": ev, "park": park, "bas": bas, "ad": ad, "sebep": goc_sebep(), "oto": k, "yuk": 0.0, "uzat": false})
	if zorla: hedef = park; kamera_guncelle()
func goc_adim(dt: float) -> bool:
	if sahne.get("id") != "goc": return false
	var k: Dictionary = sahne["oto"]
	if sahne["faz"] == "bekle":
		if not k.yol.is_empty():
			kamyon_sur(k, dt, 1.3); sahne["t"] = min(float(sahne["t"]), 1.0)
			if "--goc" in OS.get_cmdline_user_args(): hedef = k.gr.position; kamera_guncelle()
			return true
		sahne["yuk"] = float(sahne["yuk"]) + dt
		if float(sahne["yuk"]) > 12: kamyon_yuklu(k, true)
		if memnun_puan() >= GOC_SINIR and not "--goc" in OS.get_cmdline_user_args():
			kamyon_yuklu(k, false); goc_gonder(); gazete("%s ailesi vazgeçti, eşyalarını geri indirdi. \"Burada kalıyoruz\" dediler." % sahne["ad"]); bildir("%s ailesi göçten vazgeçti" % sahne["ad"])
			return true
		if float(sahne["t"]) > (8.0 if "--gocbitir" in OS.get_cmdline_user_args() else SAHNE_BEKLE):
			kamyon_yuklu(k, true); goc_gonder()
			kayit_v["halk"] = max((kayit_v.get("nufus", []) as Array).size(), float(kayit_v.get("halk", 0)) - AILE_KISI); goc_log("-", 1); kayit_yaz_koy()
			gazete("%s ailesi eşyasını kamyona yükleyip göçtü. Giderken \"%s\" dediler. Evleri boş kaldı." % [sahne["ad"], sahne["sebep"]["metin"]]); bildir("%s ailesi göçtü: %s" % [sahne["ad"], sahne["sebep"]["metin"]])
		return true
	if sahne["faz"] == "git":
		if kamyon_sur(k, dt, 1.3) or float(sahne["t"]) > 60:
			k.gr.queue_free(); sahne_bitir()
		return true
	return true
func goc_gonder():
	sahne["faz"] = "git"; sahne["t"] = 0.0; sahne["oto"]["yol"] = yol_rota(sahne["oto"].gr.position, sahne["bas"])
	for k in sahne["kat"]: k.erase("sahneH"); k.erase("sahneM"); k.ust.rotation.x = 0
	sahne["kat"] = []
	if is_instance_valid(sahne["isaret"]): sahne["isaret"].visible = false
func goc_tikla():
	var s := sahne; var bt := []
	if not s["uzat"]:
		var mf := func():
			if sahne == s: s["uzat"] = true; s["t"] = min(float(s["t"]), 0.0); gazete("Muhtar %s ailesiyle konuştu; biraz daha beklemeye razı oldular." % s["ad"])
		bt.append(["🤝 Muhtar gidip konuşsun", mf])
	if s["sebep"].get("bina", false): bt.append(["🏗️ İnşaat menüsü", func(): insa_ac()])
	bt.append(["Tamam", func(): pass, true])
	modal_ac("%s ailesi göç ediyor" % s["ad"], ["Eşyalarını kamyona yüklüyorlar. \"%s\" diyorlar." % str(s["sebep"]["metin"]).capitalize(), "Sebep düzelirse eşyalarını geri indirip kalırlar. Kamyon yola çıkarsa ev boş kalır."], bt)
var gelen_aile := 0
var gelen_k := {}
var gelen_bekle := 20.0
var _hasar_kok: Node3D
func hasar_ciz():
	# çatısı akan evlerin üstünde küçük “Tamir” işareti
	if _hasar_kok: _hasar_kok.queue_free()
	_hasar_kok = Node3D.new(); add_child(_hasar_kok)
	for b in kayit_v["b"]:
		if b.get("hasar", false) != true or (sahne.get("ev") == b): continue
		var l := Label3D.new(); l.text = "Çatı akıyor"; l.font_size = 44; l.outline_size = 12; l.modulate = Color(1, 0.85, 0.5); l.outline_modulate = Color(0.3, 0.15, 0.05)
		l.billboard = BaseMaterial3D.BILLBOARD_ENABLED; l.no_depth_test = true; l.pixel_size = 0.0018; l.position = bina_merkez(b) + Vector3(0, 0.95, 0); _hasar_kok.add_child(l)
func imece_cagir(b: Dictionary):
	if not sahne.is_empty(): bildir("Köylüler şu an başka bir işte, biraz sonra"); return
	if float(kayit_v["res"].get("odun", 0)) < 12: bildir("Tamir için 12 odun lazım"); return
	kayit_v["res"]["odun"] = float(kayit_v["res"]["odun"]) - 12; ust_guncelle(); bilgi_panel.visible = false
	var yer := kapi_poz(b)
	sahne_kur("tamir", {"b": "Çatı tamiri", "m": "", "s": []}, yer, 6)
	sahne["faz"] = "cozum"; sahne["t"] = 0.0; sahne["ev"] = b; sahne["tamir"] = true; sahne["isk"] = imece_iskele(b); sahne["id"] = "imece"
	hasar_ciz()
func gelen_adim(dt: float):
	if gelen_k.is_empty():
		gelen_bekle -= dt
		if gelen_aile < 1 or gelen_bekle > 0: return
		var ev = goc_ev_sec(); var k := goc_kamyon() if ev != null else {}
		if k.is_empty(): gelen_aile = 0; return
		var park := goc_park(ev); var bas := kamyon_bas(park)
		k.gr.position = bas; k["yol"] = yol_rota(bas, park); kamyon_yuklu(k, true)
		gelen_k = {"k": k, "ev": ev, "park": park, "bas": bas, "faz": "gel", "t": 0.0, "n": gelen_aile, "ad": aile_adi(), "insan": []}; gelen_aile = 0; return
	var g := gelen_k; g["t"] = float(g["t"]) + dt
	if not kayit_v["b"].has(g["ev"]) and g["faz"] != "git": g["faz"] = "git"; g["k"]["yol"] = yol_rota(g["k"].gr.position, g["bas"])
	if g["faz"] == "gel":
		if kamyon_sur(g["k"], dt, 1.3) or float(g["t"]) > 60:
			g["faz"] = "in"; g["t"] = 0.0
			for i in 3:
				var r := insan_yap(("k" if i == 1 else "e") + str(randi() % 4)); add_child(r.gr)
				if i == 2: r.gr.scale = Vector3.ONE * 0.65
				r.gr.position = g["park"] + Vector3((i - 1) * 0.2, 0, 0.1); r["hiz"] = 0.3; r["bekle"] = i * 1.2; r["faz"] = 0.0; g["insan"].append(r)
	elif g["faz"] == "in":
		var kp := kapi_poz(g["ev"])
		for r in g["insan"]:
			if not r.gr.visible: continue
			r.bekle -= dt
			if r.bekle > 0: continue
			if koylu_yuru(r, kp, dt): r.gr.visible = false
		if float(g["t"]) > 4: kamyon_yuklu(g["k"], false)
		if g["insan"].all(func(r): return not r.gr.visible) or float(g["t"]) > 20:
			for r in g["insan"]: r.gr.queue_free()
			g["insan"] = []; g["faz"] = "git"; g["t"] = 0.0; g["k"]["yol"] = yol_rota(g["k"].gr.position, g["bas"]); goc_log("+", int(g["n"]))
			if kayit_v.get("gelenGaz") != gun_no():
				kayit_v["gelenGaz"] = gun_no()
				gazete("%s ailesi eşyalarını kamyondan indirip %s yerleşti.%s" % [g["ad"], "köye" if statu_adi() == "Köy" else "buraya", (" Onlarla birlikte %d aile daha geldi." % (int(g["n"]) - 1)) if int(g["n"]) > 1 else ""])
	elif kamyon_sur(g["k"], dt, 1.4) or float(g["t"]) > 60:
		g["k"].gr.queue_free(); gelen_k = {}; gelen_bekle = 45.0
# --- yangın ve itfaiye (web yanginAdim/yanginSondur): seviye 8'den sonra ortalama yarım saatte bir bir bina tutuşur;
# yanarken üretim durur, keyif −12; itfaiye varsa 15 sn'de söndürür, yoksa köylülerle söndürülür (20 altın)
const YANMAZ := ["tarla", "yol", "asfalt", "cit", "lamba", "kopru", "bahce", "kuyu", "elma", "armut", "mezarlik", "park", "gunes", "ruzgar", "itfaiye", "cami"]
var _yangin_z := 0.0
var _yangin_fx: Node3D
func bulunma(ad: String) -> String:
	var u := son_unlu(ad); var ince := "eiöüî".contains(u); var son := ad.right(1).to_lower()
	var sert := "fsthşçkp".contains(son); var tamlama := ad.contains(" ") and "ıiuü".contains(son)
	return ad + ("n" if tamlama else "") + ("t" if sert else "d") + ("e" if ince else "a")
func yangin_bina() -> Variant:
	var y = kayit_v.get("yangin")
	if not y is Dictionary: return null
	for b in kayit_v["b"]:
		if int(b["id"]) == int(y["id"]): return b
	return null
func itfaiye_var() -> bool: return bina_var("itfaiye")
func yangin_adim(dt: float):
	if kayit_v.is_empty(): return
	if not kayit_v.get("yangin") is Dictionary:
		if _yangin_fx: _yangin_fx.queue_free(); _yangin_fx = null
		_yangin_z += dt
		if _yangin_z < 5: return
		_yangin_z = 0
		var zorla := "--yangin" in OS.get_cmdline_user_args() and not _yangin_test
		if not zorla and (klv() < 8 or randf() > 5.0 / (60 * 30)): return
		_yangin_test = true
		var l: Array = kayit_v["b"].filter(func(b): return b.get("insa") == null and not b["tip"] in YANMAZ)
		if l.is_empty(): return
		var b: Dictionary = l[randi() % l.size()]; kayit_v["yangin"] = {"id": b["id"], "bas": simdi_ms()}; kayit_yaz_koy()
		var ad: String = BINA_BILGI[b["tip"]]["ad"]
		bildir(("%s yanıyor! İtfaiye yola çıktı…" if itfaiye_var() else "%s yanıyor! Dokun ve söndür.") % ad)
		if zorla: hedef = bina_merkez(b); kamera_guncelle()
		return
	var b: Variant = yangin_bina()
	if b == null: kayit_v.erase("yangin"); return
	if b.get("kuyruk") is Array:
		for q in b["kuyruk"]: q["bit"] = float(q["bit"]) + dt * 1000; q["bas"] = float(q["bas"]) + dt * 1000  # yanarken üretim durur
	if _yangin_fx == null: _yangin_fx = yangin_fx_yap(b)
	if "--yangin" in OS.get_cmdline_user_args(): hedef = bina_merkez(b); kamera_guncelle()
	if itfaiye_var() and simdi_ms() - float(kayit_v["yangin"]["bas"]) > 15000: yangin_sondur("itfaiye")
	elif "--sondur" in OS.get_cmdline_user_args() and simdi_ms() - float(kayit_v["yangin"]["bas"]) > 3000: yangin_sondur("koylu")
func yangin_fx_yap(b: Dictionary) -> Node3D:
	var kok := Node3D.new(); add_child(kok); kok.position = bina_merkez(b)
	var boy: float = BOY.get(b["tip"], 1); var tepe := 0.8
	var d = bina_dugum.get(int(b["id"]))
	if d != null and is_instance_valid(d["kok"]): tepe = min(2.5, aabb_bul(d["kok"]).end.y)
	for tur in 2:
		var p := CPUParticles3D.new(); kok.add_child(p)
		var q := QuadMesh.new(); q.size = Vector2.ONE * (0.2 if tur == 0 else 0.5); p.mesh = q
		var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
		mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mt.vertex_color_use_as_albedo = true; q.material = mt
		var gt := GradientTexture2D.new(); gt.fill = GradientTexture2D.FILL_RADIAL; gt.fill_from = Vector2(0.5, 0.5); gt.fill_to = Vector2(1.0, 0.5); gt.width = 64; gt.height = 64
		var gg := Gradient.new(); gg.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0)]); gt.gradient = gg; mt.albedo_texture = gt
		p.amount = 90 if tur == 0 else 50; p.lifetime = 0.8 if tur == 0 else 2.6
		p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX; p.emission_box_extents = Vector3(0.35 * boy, tepe * 0.22, 0.35 * boy)
		p.position.y = tepe * 0.78 + (0.35 if tur == 1 else 0.0)
		p.direction = Vector3.UP; p.spread = 12; p.gravity = Vector3.ZERO
		p.initial_velocity_min = 0.9 if tur == 0 else 0.5; p.initial_velocity_max = 1.6 if tur == 0 else 0.9
		var g := Gradient.new()
		if tur == 0: g.colors = PackedColorArray([Color(1, 0.76, 0.16, 1), Color(1, 0.35, 0.04, 0.9), Color(0.6, 0.1, 0, 0)])
		else: g.colors = PackedColorArray([Color(0.2, 0.19, 0.18, 0.0), Color(0.24, 0.23, 0.22, 0.85), Color(0.35, 0.33, 0.32, 0)])
		g.offsets = PackedFloat32Array([0.0, 0.4, 1.0]); p.color_ramp = g
		var c := Curve.new(); c.add_point(Vector2(0, 0.6)); c.add_point(Vector2(1, 1.0 if tur == 1 else 0.2)); p.scale_amount_curve = c
	var isik := OmniLight3D.new(); isik.light_color = Color(1, 0.5, 0.15); isik.light_energy = 0.9; isik.omni_range = 1.8; isik.position.y = tepe; kok.add_child(isik)
	return kok
func yangin_sondur(kim: String):
	var b: Variant = yangin_bina(); kayit_v.erase("yangin")
	if _yangin_fx: _yangin_fx.queue_free(); _yangin_fx = null
	if b == null: return
	var ad: String = BINA_BILGI[b["tip"]]["ad"]; kayit_yaz_koy()
	bildir(("🚒 İtfaiye geldi, %s yangınını söndürdü!" if kim == "itfaiye" else "🪣 Köylüler kova kova su taşıdı, %s yangını söndü.") % ad)
	gazete(("%s çıkan yangını itfaiye kısa sürede söndürdü." if kim == "itfaiye" else "%s yangın çıktı, köylüler el birliğiyle söndürdü.") % bulunma(ad))
	if secili_b == b and bilgi_panel.visible: bina_goster(b)
var _yangin_test := false
# --- vefat, cenaze, askerlik uğurlaması ve düğün (web olumKontrol/cenazeBitir/askerDugunAdim/ozelPlanla/ozelBitti)
# cenaze öğle namazından sonra mezarlıkta (camiye dokunulmaz); uğurlama ve düğün 16:30'da köy meydanında, kısa sürer
const OZEL_BAS_S := 16.5
const OZEL_SURE_S := 110.0 / 120.0   # oyun saati cinsinden
const CENAZE_BAS_S := 13.0
const CENAZE_SURE_S := 195.0 / 120.0
const ASKER_GUN := 0.5
func gun_kesir() -> float: return simdi_ms() / 1000.0 / GUN_SN_W
func kisi_bul(id) -> Variant:
	for k in kayit_v.get("nufus", []):
		if k["id"] == id: return k
	return null
func omur(k: Dictionary) -> int:
	return 68 + (int(k["id"]) * 7919) % 25 + (6 if bina_var("saglik") else (3 if bina_var("sifa") else 0)) + (4 if bina_var("hastane") else 0)
const ERKEK_AD := ["Ahmet", "Mehmet", "Mustafa", "Ali", "Hasan", "Hüseyin", "İbrahim", "Osman", "Yusuf", "Ömer", "Murat", "Emre", "Kemal", "Halil", "Recep", "Ramazan", "İsmail", "Süleyman", "Kadir", "Cemal", "Yakup", "Bekir", "Selim", "Rıza"]
const KADIN_AD := ["Ayşe", "Fatma", "Emine", "Hatice", "Zeynep", "Elif", "Meryem", "Hacer", "Esra", "Merve", "Havva", "Sultan", "Gülsüm", "Şerife", "Hanife", "Zehra", "Kübra", "Saniye", "Nuriye", "Dilek", "Songül", "Hayriye", "Fadime", "Nazife"]
func kisi_yap(cins: String, yas_yil: float) -> Dictionary:
	kayit_v["kisiId"] = int(kayit_v.get("kisiId", 0) if kayit_v.get("kisiId") != null else 0) + 1
	var l: Array = KADIN_AD if cins == "k" else ERKEK_AD
	return {"id": kayit_v["kisiId"], "ad": l[randi() % l.size()], "cins": cins, "dogum": gun_kesir() - yas_yil * YIL_GUN - randf() * YIL_GUN * 0.9}
func nufus_kur():
	# web nufusKur: geçersiz kişi kayıtları atılır; liste boşsa köylüler adlarıyla yeniden kurulur
	var l: Array = (kayit_v.get("nufus", []) if kayit_v.get("nufus") is Array else []).filter(func(k): return k is Dictionary and k.has("id") and k.has("dogum") and k.has("cins") and k.has("ad"))
	if not l.is_empty(): kayit_v["nufus"] = l; return
	kayit_v["yasSurum"] = 2; l = []
	var n: int = max(3, int(sonuc.get("yer", 3)))
	for i in n: l.append(kisi_yap("k" if i % 2 else "e", (61 + randi() % 12) if i % 5 == 4 else (20 + randi() % 35)))
	var ev_say: int = kayit_v["b"].filter(func(b): return ev_mi(b["tip"])).size()
	for i in min(8, int(ceil(ev_say * 0.7))): var c := kisi_yap("k" if randf() < 0.5 else "e", 1 + randi() % 15); c["dogumKoy"] = true; l.append(c)
	kayit_v["nufus"] = l
var _yas_goc := false
func olum_kontrol():
	if not _yas_goc: _yas_goc = true; nufus_kur(); yas_gocu()
	var bugun := gun_no(); var h := oyun_saati(); var mez := bina_var("mezarlik")
	if not kayit_v.get("mezarlar") is Array: kayit_v["mezarlar"] = []
	if kayit_v.get("cenaze") is Dictionary:
		var c: Dictionary = kayit_v["cenaze"]
		if mez and (bugun > int(c["gun"]) or (bugun == int(c["gun"]) and h >= CENAZE_BAS_S + CENAZE_SURE_S)): cenaze_bitir()
		elif not mez and bugun > int(c["gun"]): c["gun"] = bugun
		return
	var l: Array = kayit_v.get("nufus", [])
	if l.size() < 6 or float(kayit_v.get("sonOlum", 0) if kayit_v.get("sonOlum") != null else 0) >= bugun or h < 6.5 or h > 11.5: return
	var yasli: Array = l.filter(func(k): return yas(k) >= omur(k))
	if yasli.is_empty(): return
	yasli.sort_custom(func(a, b): return float(a["dogum"]) < float(b["dogum"]))
	var olen: Dictionary = yasli[0]; l.erase(olen)
	var ad := "%s %s (%d)" % [olen["ad"], "Nine" if olen["cins"] == "k" else "Dede", yas(olen)]
	kayit_v["cenaze"] = {"gun": bugun, "ad": ad}; gazete("%s Hakk'ın rahmetine kavuştu." % ad)
	kayit_v["kayip"] = int(kayit_v.get("kayip", 0) if kayit_v.get("kayip") != null else 0) + 1; kayit_v["sonOlum"] = bugun
	hesapla(); kayit_yaz_koy()
	modal_ac("Vefat haberi", ["Köyümüzden %s Hakk'ın rahmetine kavuştu." % ad, "Cenazesi bugün öğle namazından sonra kaldırılacak. Bütün köy mezarlıkta toplanıp defnedecek." if mez else "Köyde mezarlık yok! Defin için Mezarlık kurmalısın."], [["Allah rahmet eylesin", func(): pass]], "vefat")
# mezar taşları (web mezarTaslari/MEZAR_YER): her mezarlık bölümünde 4×3 mezar; dolunca yanına yeni bölüm açılır (mezarYeriAc)
var MEZAR_YER := []
func mezar_ciz():
	if MEZAR_YER.is_empty():
		for z in 3:
			for x in 4: MEZAR_YER.append(Vector2(-0.6 + x * 0.4, -0.5 + z * 0.42))
	var n_top: int = (kayit_v.get("mezarlar", []) as Array).size()
	for b in kayit_v["b"]:
		if not b["tip"] in ["mezarlik", "mezarlik2"] or b.get("insa") != null: continue
		var d = bina_dugum.get(int(b["id"]))
		if d == null or not is_instance_valid(d["kok"]): continue
		var eski = d["kok"].get_node_or_null("mezarlar")
		if eski: eski.queue_free()
		var g := Node3D.new(); g.name = "mezarlar"; d["kok"].add_child(g)
		var bas := int(b.get("ekNo", 0)) * MEZAR_YER.size(); var n: int = clamp(n_top - bas, 0, MEZAR_YER.size())
		for k in n:
			var m := sahne_yukle("mezar")
			if m == null: break
			m.scale = Vector3.ONE * float(OLCEK.get("mezar", 0.33)); m.position = Vector3(MEZAR_YER[k].x, 0.03, MEZAR_YER[k].y); g.add_child(m)
func mezar_yeri_ac():
	var mez = null
	for b in kayit_v["b"]:
		if b["tip"] == "mezarlik" and b.get("insa") == null: mez = b; break
	if mez == null: return
	var ekler: Array = kayit_v["b"].filter(func(b): return b["tip"] == "mezarlik2")
	if (kayit_v.get("mezarlar", []) as Array).size() < MEZAR_YER.size() * (1 + ekler.size()): return
	for t in [mez] + ekler:
		for o in [[2, 0], [-2, 0], [0, -2], [0, 2]]:
			var x: int = int(t["x"]) + o[0]; var z: int = int(t["z"]) + o[1]; var bos := true
			for dz in 2:
				for dx in 2:
					var xx := x + dx; var zz := z + dz
					if xx < 0 or zz < 0 or xx >= WN or zz >= WN or karo_bina.has(zz * WN + xx) or int(arazi_t[zz * WN + xx]) != 1 or yol_serit.has(zz * WN + xx): bos = false
			if not bos: continue
			var yid := 1
			for q in kayit_v["b"]: yid = max(yid, int(q["id"]) + 1)
			var yb := {"id": yid, "tip": "mezarlik2", "x": x, "z": z, "rot": int(mez.get("rot", 0)), "lv": 1, "insa": null, "ekNo": ekler.size() + 1}
			kayit_v["b"].append(yb); karo_isle(yb, true); bina_ciz_tek(yb); gazete("🪦 Mezarlık doldu, yanına yeni bir bölüm açıldı."); kayit_yaz_koy(); return
	bildir("🪦 Mezarlık doldu! Yanında 2×2 boş yer aç ki genişleyebilsin.")
func cenaze_bitir():
	var c: Dictionary = kayit_v["cenaze"]
	if bina_var("mezarlik"): gazete("🍩 Lokmacı Samet, %s için mezarlığın önünde hayır lokması dağıttı. Allah rahmet eylesin." % c["ad"])
	if bina_var("hayiryeri") and int(c["gun"]) == gun_no(): kayit_v["hayirYemek"] = {"gun": gun_no(), "bas": oyun_saati(), "tur": "cenaze", "ad": c["ad"]}
	kayit_v["mezarlar"].append({"ad": c["ad"], "gun": c["gun"]}); kayit_v.erase("cenaze"); kayit_yaz_koy()
	mezar_yeri_ac(); mezar_ciz()
func ozel_planla(o: Dictionary):
	o["gun"] = gun_no() + (0 if oyun_saati() < OZEL_BAS_S - 0.2 else 1); kayit_v["ozel"] = o; kayit_yaz_koy()
func ozel_bitti():
	var o: Dictionary = kayit_v["ozel"]
	if o["tur"] == "ugurlama":
		var k = kisi_bul(o["kisi"])
		if k != null:
			k["asker"] = {"bit": gun_kesir() + ASKER_GUN}; kayit_v["kayip"] = int(kayit_v.get("kayip", 0) if kayit_v.get("kayip") != null else 0) + 1; hesapla()
			gazete("%s davul zurnayla askere uğurlandı." % k["ad"]); bildir("%s askere gitti. Yolun açık olsun, bir yıl sonra dönecek!" % k["ad"])
	elif o["tur"] == "dugun":
		if bina_var("hayiryeri") and int(o["gun"]) == gun_no(): kayit_v["hayirYemek"] = {"gun": gun_no(), "bas": oyun_saati(), "tur": "dugun"}
		var d = kisi_bul(o["damat"]); var g = kisi_bul(o["gelin"])
		if d != null and g != null:
			d["es"] = g["id"]; g["es"] = d["id"]
			gazete("%s ile %s dünya evine girdi, meydanda halaylar çekildi." % [d["ad"], g["ad"]]); bildir("%s ile %s evlendi! Allah bir yastıkta kocatsın." % [d["ad"], g["ad"]])
	kayit_v.erase("ozel"); kayit_yaz_koy()
# web yasGoc + yasDuzelt: eski kayıtların yaş hızı yeni sisteme taşınır, ömrünü çoktan aşmış köylüler gerçekçi yaşa çekilir
func yas_gocu():
	var l = kayit_v.get("nufus")
	if not l is Array: return
	var g := gun_kesir()
	if kayit_v.get("yasSurum") != 2:
		for k in l: var a: float = max(0.0, (g - float(k["dogum"])) / 0.5); k["dogum"] = g - a * YIL_GUN
		kayit_v["yasSurum"] = 2
		var yet: Array = l.filter(func(k): return yas(k) >= YETISKIN_YAS); var yasli: Array = yet.filter(func(k): return yas(k) >= YASLI_YAS)
		var fazla := yasli.size() - int(floor(yet.size() * 0.3))
		if fazla > 0:
			yasli.sort_custom(func(a, b): return (int(a["id"]) * 7919 % 101) < (int(b["id"]) * 7919 % 101))
			for k in yasli.slice(0, fazla): var y := 22 + (int(k["id"]) * 7919 % 33); k["dogum"] = g - y * YIL_GUN - YIL_GUN * 0.5
	for k in l:
		var o := omur(k)
		if yas(k) > o + 2: var y2: int = max(YASLI_YAS + 5, o - 1 - (int(k["id"]) % 12)); k["dogum"] = g - y2 * YIL_GUN - YIL_GUN * 0.5
var _etk_test := false
func asker_dugun_adim():
	var l: Array = kayit_v.get("nufus", [])
	if not _etk_test:
		_etk_test = true
		var ar := OS.get_cmdline_user_args()
		if "--duguntest" in ar: kayit_v["ozel"] = {"tur": "dugun", "damat": l[0]["id"], "gelin": l[1]["id"], "gun": gun_no()}
		if "--ugurlamatest" in ar: kayit_v["ozel"] = {"tur": "ugurlama", "kisi": l[0]["id"], "gun": gun_no()}
		if "--cenazetest" in ar: kayit_v["cenaze"] = {"gun": gun_no(), "ad": "Deneme Dede (90)"}
	if kayit_v.get("ciftKur") != true:
		for k in l:
			if k["cins"] == "e" and yas(k) >= 23: k["askerlikBitti"] = true
		var be: Array = l.filter(func(k): return k["cins"] == "e" and yas(k) >= 23 and k.get("es") == null); var bk: Array = l.filter(func(k): return k["cins"] == "k" and yas(k) >= 20 and k.get("es") == null)
		for i in min(be.size(), bk.size()): be[i]["es"] = bk[i]["id"]; bk[i]["es"] = be[i]["id"]
		kayit_v["ciftKur"] = true
	var oz = kayit_v.get("ozel")
	if oz is Dictionary and (gun_no() > int(oz["gun"]) or (gun_no() == int(oz["gun"]) and oyun_saati() >= OZEL_BAS_S + OZEL_SURE_S)): ozel_bitti()
	if nufus_say() < 15 or kayit_v.get("ozel") is Dictionary: return
	for k in l:
		if k.get("asker") is Dictionary and gun_kesir() >= float(k["asker"]["bit"]):
			k.erase("asker"); k["askerlikBitti"] = true
			if int(kayit_v.get("kayip", 0) if kayit_v.get("kayip") != null else 0) > 0: kayit_v["kayip"] = int(kayit_v["kayip"]) - 1; hesapla()
			gazete("%s askerliğini bitirip köye döndü." % k["ad"]); bildir("%s askerden döndü! Köy onu sevinçle karşıladı." % k["ad"])
			var gl: Array = l.filter(func(q): return q["cins"] == "k" and q.get("es") == null and yas(q) >= 19 and yas(q) <= 35)
			gl.sort_custom(func(a, b): return abs(yas(a) - yas(k)) < abs(yas(b) - yas(k)))
			if not gl.is_empty():
				ozel_planla({"tur": "dugun", "damat": k["id"], "gelin": gl[0]["id"]})
				bildir("%s ile %s nişanlandı! Düğün %s 16:30'da köy meydanında." % [k["ad"], gl[0]["ad"], "bugün" if int(kayit_v["ozel"]["gun"]) == gun_no() else "yarın"])
			kayit_yaz_koy(); return
	for k in l:
		if k["cins"] == "e" and k.get("askerlikBitti") != true and not k.get("asker") is Dictionary and yas(k) >= 20:
			ozel_planla({"tur": "ugurlama", "kisi": k["id"]})
			bildir("%s askere çağrıldı! %s 16:30'da köy meydanında davul zurnayla uğurlanacak." % [k["ad"], "Bugün" if int(kayit_v["ozel"]["gun"]) == gun_no() else "Yarın"])
			return
# etkinlik: şu an cenaze ya da uğurlama/düğün var mı, nerede
# web günün akışı (saat cinsinden; web saniyeleri / 120): namaz 75 sn, piknik öğle namazından sonra 90 sn, ateş yatsıdan sonra 23:00'e kadar, 23:00–05:45 uyku
const VAKIT := [["Sabah", 6.0], ["Öğle", 12.5], ["İkindi", 15.5], ["Akşam", 18.5], ["Yatsı", 20.0]]
const NAMAZ_S := 75.0 / 120.0
const PIKNIK_BAS_S := 12.5 + 85.0 / 120.0
const PIKNIK_S := 90.0 / 120.0
const ATES_BAS_S := 20.0 + 90.0 / 120.0
const ATES_BIT_S := 23.0
const UYKU_BIT_S := 5.75
const BAYRAM_BAS_S := 8.0
const BAYRAM_BIT_S := 10.5
var _cami_b = null
var _hayir_b = null
var _lojman_b = null
func hidirellez() -> bool:
	var t := (simdi_ms() / 1000.0 / GUN_SN_W) / 2.0
	return int(floor(t)) % 4 == 0 and t - floor(t) < 0.5
# web hayirMinder: hayır yerinde 3 uzun sofra × 8 × 2 yan minder
func hayir_minder(b: Dictionary, i: int) -> Array:
	var tz: float = [-0.6, 0.0, 0.6][i % 3]; var sl: int = (i / 3) % 16; var sd := 1.0 if sl & 1 else -1.0
	var lx := -1.0 + (sl >> 1) * 0.286; var lz := tz + sd * 0.21
	var aa: float = int(b.get("rot", 0)) * PI / 2; var c := cos(aa); var s := sin(aa); var m := bina_merkez(b)
	return [Vector3(m.x + lx * c + lz * s, 0, m.z - lx * s + lz * c), atan2(-sd * s, -sd * c)]
func etkinlik() -> Dictionary:
	var h := oyun_saati()
	if _cami_b != null:
		for v in VAKIT:
			if h >= float(v[1]) and h < float(v[1]) + NAMAZ_S: return {"tur": "namaz", "ad": v[0], "yer": kapi_poz(_cami_b), "f": (h - float(v[1])) / NAMAZ_S}
	var c = kayit_v.get("cenaze")
	if c is Dictionary and int(c["gun"]) == gun_no() and h >= CENAZE_BAS_S and h < CENAZE_BAS_S + CENAZE_SURE_S and bina_var("mezarlik"):
		for b in kayit_v["b"]:
			if b["tip"] == "mezarlik" and b.get("insa") == null: return {"tur": "cenaze", "yer": cenaze_musalla(b), "mez": b, "f": (h - CENAZE_BAS_S) / CENAZE_SURE_S}
	var o = kayit_v.get("ozel")
	if o is Dictionary and int(o["gun"]) == gun_no() and h >= OZEL_BAS_S and h < OZEL_BAS_S + OZEL_SURE_S:
		var yer := Vector3(hedef.x, 0, hedef.z)
		for t in ["meydan", "muhtar"]:
			var bulundu := false
			for b in kayit_v["b"]:
				if b["tip"] == t and b.get("insa") == null: yer = kapi_poz(b) + (kapi_poz(b) - bina_merkez(b)).normalized() * 0.6; bulundu = true; break
			if bulundu: break
		return {"tur": o["tur"], "yer": yer, "f": (h - OZEL_BAS_S) / OZEL_SURE_S}
	var hy = kayit_v.get("hayirYemek")
	if hy is Dictionary and int(hy["gun"]) == gun_no() and h >= float(hy["bas"]) and h < float(hy["bas"]) + PIKNIK_S and _hayir_b != null and koyluler.size() >= 2:
		return {"tur": "piknik", "yemek": hy["tur"], "yer": bina_merkez(_hayir_b), "f": (h - float(hy["bas"])) / PIKNIK_S}
	if koyluler.size() >= 2:
		if bayram() != "" and h >= BAYRAM_BAS_S and h < BAYRAM_BIT_S: return {"tur": "bayram", "ad": bayram(), "yer": ates_yeri(), "f": (h - BAYRAM_BAS_S) / (BAYRAM_BIT_S - BAYRAM_BAS_S)}
		var cz = kayit_v.get("cenaze")
		if h >= PIKNIK_BAS_S and h < PIKNIK_BAS_S + PIKNIK_S and not (cz is Dictionary and int(cz["gun"]) == gun_no()): return {"tur": "piknik", "yer": sofra_yeri(0), "f": (h - PIKNIK_BAS_S) / PIKNIK_S}
		if h >= ATES_BAS_S and h < ATES_BIT_S: return {"tur": "ates", "yer": ates_yeri(), "f": (h - ATES_BAS_S) / (ATES_BIT_S - ATES_BAS_S)}
	if h >= ATES_BIT_S or h < UYKU_BIT_S: return {"tur": "uyku", "yer": Vector3(hedef.x, 0, hedef.z), "f": 0.0}
	return {}
# web bosMeydan: tarla, bina, yol ve su olmayan 3x3 boş alan (yakından uzağa arar)
var _meydan_c := {}
func bos_meydan(anahtar: String, ref: Vector3, kacin: Array = []) -> Vector3:
	var imza := "%d:%d,%d" % [kayit_v["b"].size(), int(round(ref.x)), int(round(ref.z))]
	var c = _meydan_c.get(anahtar)
	if c != null and c[0] == imza: return c[1]
	var dolu := {}
	for b in kayit_v["b"]:
		var s := bina_boy(b["tip"])
		for dx in s:
			for dz in s: dolu[(int(b["z"]) + dz) * WN + int(b["x"]) + dx] = true
	var bos := func(x: int, z: int) -> bool:
		if x < 0 or z < 0 or x >= WN or z >= WN: return false
		var i := z * WN + x
		return int(arazi_t[i]) == 1 and not dolu.has(i)
	var rx := int(floor(ref.x + YARI)); var rz := int(floor(ref.z + YARI)); var en = null
	for r in 11:
		for dz in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if en != null or max(abs(dx), abs(dz)) != r: continue
				var ok := true
				for aa in [-1, 0, 1]:
					for bb in [-1, 0, 1]:
						if ok and not bos.call(rx + dx + aa, rz + dz + bb): ok = false
				if not ok: continue
				var p := Vector3(rx + dx + 0.5 - YARI, 0, rz + dz + 0.5 - YARI); var uzak := true
				for q in kacin: if (q as Vector3).distance_to(p) < 1.8: uzak = false
				if uzak: en = p
		if en != null: break
	var v: Vector3 = en if en != null else ref
	_meydan_c[anahtar] = [imza, v]; return v
func ates_yeri() -> Vector3:
	var b = null
	for t in ["muhtar", "ambar"]:
		for q in kayit_v["b"]:
			if q["tip"] == t and q.get("insa") == null: b = q; break
		if b != null: break
	if b == null: return Vector3(hedef.x, 0, hedef.z)
	var m := bina_merkez(b); var s := bina_boy(b["tip"]); var aa: float = int(b.get("rot", 0)) * PI / 2
	return bos_meydan("ates", m + Vector3(sin(aa), 0, cos(aa)) * (s / 2.0 + 1.4))
func sofra_sayisi() -> int: return min(5, max(1, int(ceil((koyluler.size() + 1) / 4.0))))
func sofra_yeri(g: int) -> Vector3:
	var b = null
	for t in ["park", "ambar"]:
		for q in kayit_v["b"]:
			if q["tip"] == t and q.get("insa") == null: b = q; break
		if b != null: break
	if b == null: return Vector3(hedef.x, 0, hedef.z)
	var m := bina_merkez(b); var s := bina_boy(b["tip"]); var aa := float(g) / sofra_sayisi() * TAU + 0.6; var r := s / 2.0 + 1.6 + (g % 2) * 0.9
	var once := []
	for k in g: once.append(sofra_yeri(k))
	return bos_meydan("sofra%d" % g, m + Vector3(cos(aa) * r, 0, sin(aa) * r), once)
var _etk := {}
var _etk_kok: Node3D
func etkinlik_adim():
	var e := etkinlik()
	if e.is_empty() != _etk.is_empty() or (not e.is_empty() and e["tur"] != _etk.get("tur")):
		if _etk_kok: _etk_kok.queue_free(); _etk_kok = null
		for k in koyluler:
			k.erase("etkH"); k.erase("etkGiz"); k.erase("etkKapi"); k.erase("etkBak"); k.erase("etkRy"); k.erase("etkVar"); k.erase("hayat"); k.erase("czH")
			if k.has("sepetN"): k.sepetN.visible = false
			k.ust.rotation.x = 0; k.gr.visible = true; k.gr.position.y = 0
			k.bL.rotation.x = 0; k.bR.rotation.x = 0
		if not e.is_empty():
			_etk_kok = Node3D.new(); add_child(_etk_kok); _etk_kok.position = e["yer"]
			if e["tur"] == "cenaze":
				_cz_bas = Time.get_ticks_msec() / 1000.0 - float(e["f"]) * 195.0; _cz_rota = {}
				var tb := Node3D.new(); _etk_kok.add_child(tb); tb.name = "tabut"  # web tabut: ahşap sandık, yeşil örtü, sarı yazılı şerit
				for q in [[Vector3(0.1, 0.06, 0.32), "#5b3a22", 0.03], [Vector3(0.11, 0.035, 0.33), "#1f6b3a", 0.075], [Vector3(0.112, 0.012, 0.06), "#e6c03a", 0.08]]:
					var mi := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = q[0]; mi.mesh = bm; mi.material_override = _smt(q[1]); mi.position.y = q[2]; tb.add_child(mi)

			if e["tur"] in ["namaz", "uyku", "piknik", "ates", "bayram"]: gunluk_etkinlik_kur(e)
			var kat: Array = koyluler.filter(func(k): return k.get("insaB") == null)
			kat.sort_custom(func(a, b): return (a.gr.position - e["yer"]).length_squared() < (b.gr.position - e["yer"]).length_squared())
			kat = kat.slice(0, 18 if e["tur"] != "cenaze" else 24)
			if e["tur"] in ["namaz", "uyku", "piknik", "ates", "bayram"]: kat = []
			for i in kat.size():
				var k: Dictionary = kat[i]; oduncu_birak(k)
				if e["tur"] == "cenaze":
					var sira := i / 6; var yan := i % 6
					k["etkH"] = e["yer"] + Vector3((yan - 2.5) * 0.16, 0, 0.35 + sira * 0.18)
				else:
					var a := TAU * i / kat.size(); k["etkH"] = e["yer"] + Vector3(cos(a), 0, sin(a)) * 0.6
				k["etkI"] = i
	_etk = e
	if not e.is_empty() and e["tur"] == "ates" and is_instance_valid(_etk_kok): ates_titret()
	if not e.is_empty() and "--etktest" in OS.get_cmdline_user_args():
		hedef = e["yer"] + Vector3(0.3, 0, 0.3); kamera_guncelle()
		if _halk_say % 10 == 0: print("ETK ", e["tur"], " havada ", koyluler.filter(func(k): return k.gr.position.y > 0.05).size(), " gorunen ", koyluler.filter(func(k): return k.gr.visible).size(), "/", koyluler.size(), " varan ", koyluler.filter(func(k): return k.has("etkH") and (k.gr.position - k.etkH).length() < 0.1).size())
	if not e.is_empty() and ("--ugurlamatest" in OS.get_cmdline_user_args()): hedef = e["yer"] + Vector3(0.8, 0, 0); kamera_guncelle()
# --- web kiyafetGiy/kiyafetCikar: düğünde gelin gelinlik, damat damatlık giyer (gövde, kol, bacak modelleri değişir); bitince eski kıyafet geri gelir
func _uzuv_degis(ata: Node3D, yeni: Node3D, eskiler: Array):
	var eski := ata.get_child(0); ata.remove_child(eski); eskiler.append(eski)
	if yeni: ata.add_child(yeni); ata.move_child(yeni, 0)
func kiyafet_giy(k: Dictionary, ad: String):
	if k.get("kiyafet") == ad: return
	if k.has("kiyafet"): kiyafet_cikar(k)
	var gv := sahne_yukle("insan_%s_govde" % ad); if gv == null: return
	gv.position.y = -0.112; var eskiler := []
	_uzuv_degis(k.ust, gv, eskiler)
	for u in [k.bL, k.bR]: _uzuv_degis(u, sahne_yukle("insan_%s_bacak" % ad), eskiler)
	for u in [k.kL, k.kR]: _uzuv_degis(u, sahne_yukle("insan_%s_kol" % ad), eskiler)
	k["kiyafet"] = ad; k["kiyafetEski"] = eskiler
func kiyafet_cikar(k: Dictionary):
	if not k.has("kiyafet"): return
	var eskiler: Array = k.kiyafetEski; var atalar := [k.ust, k.bL, k.bR, k.kL, k.kR]
	for j in 5:
		var ata: Node3D = atalar[j]; var simdiki := ata.get_child(0); ata.remove_child(simdiki); simdiki.queue_free()
		ata.add_child(eskiler[j]); ata.move_child(eskiler[j], 0)
	k.erase("kiyafet"); k.erase("kiyafetEski")
# uğurlama ve düğün görselleri (web ozelGorselAdim): askeri kamyon meydanın yanında bekler, asker el sallar, sonunda binip gider; düğünde gelinin al duvağı
var _kamyon: Node3D
var _duvak: Node3D
func ozel_gorsel_adim(dt: float):
	var tur: String = _etk.get("tur", "")
	if tur != "ugurlama" and _kamyon: _kamyon.queue_free(); _kamyon = null
	if tur != "dugun" and _duvak: _duvak.queue_free(); _duvak = null
	if tur != "dugun":
		for k in koyluler: if k.has("kiyafet"): kiyafet_cikar(k)
	var ozk: Array = koyluler.filter(func(k): return k.has("etkH") and int(k.get("etkI", -1)) <= 1)
	ozk.sort_custom(func(x, y): return int(x.etkI) < int(y.etkI))
	if tur == "" or ozk.is_empty(): return
	var m: Vector3 = _etk["yer"]; var k0: Dictionary = ozk[0]
	if tur == "ugurlama":
		if _kamyon == null:
			_kamyon = Node3D.new(); add_child(_kamyon); var s := sahne_yukle("kamyon")
			if s: s.scale = Vector3.ONE * 1.2; s.rotation.y = PI; _kamyon.add_child(s)
		var kalan: float = (1.0 - float(_etk["f"])) * 110.0; var gidis: float = max(0.0, 14.0 - kalan)
		var baz := Vector3(m.x + 1.7, 0, m.z - 0.2); _kamyon.position = Vector3(baz.x, 0, baz.z + gidis * gidis * 0.06)
		if kalan < 22:
			k0["etkH"] = Vector3(baz.x - 0.35, 0, baz.z - 0.35)
			if kalan <= 15: k0.gr.visible = false
		else:
			k0["asker"] = true
	elif tur == "dugun":
		# gelin ile damat ortada; gelin gelinlikli, damat damatlıklı (model yoksa gelinin başında al duvak)
		k0["etkH"] = m + Vector3(0.08, 0, 0)
		if ozk.size() > 1: ozk[1]["etkH"] = m - Vector3(0.08, 0, 0); kiyafet_giy(ozk[1], "damat")
		kiyafet_giy(k0, "gelin")
		if "--duguntest" in OS.get_cmdline_user_args(): hedef = k0.gr.position; kamera_guncelle()
		if k0.get("kiyafet") == "gelin": pass
		elif _duvak == null or _duvak.get_parent() != k0.ust:
			if _duvak: _duvak.queue_free()
			_duvak = Node3D.new(); var c := MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 0.0; cm.bottom_radius = 0.05; cm.height = 0.11; c.mesh = cm
			var mt := StandardMaterial3D.new(); mt.albedo_color = Color.html("#c4141c"); c.material_override = mt; _duvak.add_child(c)
			var t := MeshInstance3D.new(); var sm := SphereMesh.new(); sm.radius = 0.012; sm.height = 0.024; t.mesh = sm; var mt2 := StandardMaterial3D.new(); mt2.albedo_color = Color.html("#e8c65a"); t.material_override = mt2; t.position.y = 0.06; _duvak.add_child(t)
			_duvak.position = Vector3(0, 0.2, -0.004); k0.ust.add_child(_duvak)
# web etkinlikKoylu: namazda erkekler camiye girer, kadınlar evinde kılar; gece herkes evine çekilir; öğlen sofralarda piknik, akşam ateş başı, bayramda meydanda bayramlaşma
var _hdr := false
func gunluk_etkinlik_kur(e: Dictionary):
	var tur: String = e["tur"]; var n := koyluler.size(); _hdr = hidirellez() or "--hidirellez" in OS.get_cmdline_user_args()
	var evler: Array = kayit_v["b"].filter(func(q): return ev_mi(q["tip"]) and q.get("insa") == null)
	if tur == "ates":
		_etk_kok.add_child(ates_yap())
		if e["f"] < 0.02: bildir("Akşam oldu, köylüler ateşin başında toplandı.")
	if tur == "bayram" and e["f"] < 0.02: bildir("%s kutlu olsun! Köylüler meydanda bayramlaşıyor." % e["ad"]); gazete("%s: köy meydanında bayramlaşıldı, büyüklerin eli öpüldü." % e["ad"])
	if tur == "piknik" and e.has("yemek") and e["f"] < 0.05:
		bildir("Hayır yerinde %s yemeği veriliyor, köylüler sofraya oturdu." % ("düğün" if e["yemek"] == "dugun" else "hayır"))
	if tur == "ates" and hidirellez() and e["f"] < 0.02: bildir("Hıdırellez! Gençler ateşin üstünden atlıyor."); gazete("Hıdırellez kutlandı, gençler ateşin üstünden atladı.")
	if tur == "piknik" and _hayir_b == null:
		for g in sofra_sayisi():
			var so := sofra_yap(g); _etk_kok.add_child(so); so.global_position = sofra_yeri(g); so.rotation.y = g * 0.9
	for i in n:
		var k: Dictionary = koyluler[i]; oduncu_birak(k)
		if k.get("insaB") != null: insaat_birak(k)
		k["etkI"] = i; k.erase("etkGiz"); k.erase("etkBak"); k.erase("etkRy"); k.erase("etkVar")
		var kadin := i % 2 == 1
		if tur == "uyku" or (tur == "namaz" and kadin):
			if evler.is_empty(): continue
			k["etkH"] = kapi_poz(evler[i % evler.size()]); k["etkGiz"] = true
		elif tur == "namaz":
			var cm := bina_merkez(_cami_b); var ca: float = int(_cami_b.get("rot", 0)) * PI / 2
			k["etkKapi"] = kapi_poz(_cami_b); k["etkH"] = cm + Vector3(sin(ca), 0, cos(ca)) * 0.05 + Vector3(cos(ca), 0, -sin(ca)) * ((i % 3) - 1) * 0.12; k["etkGiz"] = true
		elif tur == "ates":
			var m := ates_yeri(); var aa: float = TAU * i / max(1, n); var r := 0.75 + (i % 2) * 0.25
			k["etkH"] = m + Vector3(cos(aa), 0, sin(aa)) * r
		elif tur == "bayram":
			var m := ates_yeri(); var cn := i >> 1; var nn: int = max(1, int(ceil(n / 2.0))); var ca := TAU * cn / nn
			var mer := m + Vector3(cos(ca), 0, sin(ca)) * 0.95; var yan := Vector3(cos(ca + PI / 2), 0, sin(ca + PI / 2)) * (0.09 if i % 2 else -0.09)
			k["etkH"] = mer + yan; k["etkBak"] = mer
		elif _hayir_b != null:
			var hm := hayir_minder(_hayir_b, i); k["etkH"] = hm[0]; k["etkRy"] = hm[1]
		else:
			var ns := sofra_sayisi(); var g := i % ns; var sira := i / ns; var m := sofra_yeri(g); var aa: float = sira / 4.0 * TAU + g
			k["etkH"] = m + Vector3(cos(aa) * 0.48, 0, sin(aa) * 0.48 * 0.85); k["etkBak"] = m
var _sofra_mt := {}
func _smt(h: String) -> StandardMaterial3D:
	if not _sofra_mt.has(h): var m := StandardMaterial3D.new(); m.albedo_color = Color.html(h); m.roughness = 0.9; _sofra_mt[h] = m
	return _sofra_mt[h]
func sofra_yap(g: int) -> Node3D:
	var n := Node3D.new(); var renk: String = ["#c23b3b", "#3e6fa8", "#d9a33a", "#3e8a4a", "#8a3a6a"][g % 5]
	var parca := func(pm: PrimitiveMesh, h: String, p: Vector3):
		var mi := MeshInstance3D.new(); mi.mesh = pm; mi.material_override = _smt(h); mi.position = p; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; n.add_child(mi)
	var b0 := BoxMesh.new(); b0.size = Vector3(0.8, 0.008, 0.6); parca.call(b0, renk, Vector3(0, 0.006, 0))
	for k in 3: var bs := BoxMesh.new(); bs.size = Vector3(0.8, 0.009, 0.05); parca.call(bs, "#f2ede0", Vector3(0, 0.007, -0.2 + k * 0.2))
	var sp := CylinderMesh.new(); sp.top_radius = 0.07; sp.bottom_radius = 0.055; sp.height = 0.08; parca.call(sp, "#c49b45", Vector3(0.08, 0.05, 0.04))  # sepet
	var ek := SphereMesh.new(); ek.radius = 0.03; ek.height = 0.06; parca.call(ek, "#c4302b", Vector3(0, 0.035, -0.08))  # domates
	var ky := CylinderMesh.new(); ky.top_radius = 0.045; ky.bottom_radius = 0.045; ky.height = 0.025; parca.call(ky, "#d6a565", Vector3(-0.16, 0.02, 0.08))  # ekmek
	var si := CylinderMesh.new(); si.top_radius = 0.02; si.bottom_radius = 0.025; si.height = 0.08; parca.call(si, "#3e6b4a", Vector3(-0.05, 0.045, 0.12))  # ayran şişesi
	return n
# web ates: taş çember, çapraz odunlar, titreyen alevler ve turuncu ışık
var _alevler: Array = []
var _ates_isik: OmniLight3D
func ates_yap() -> Node3D:
	var g := Node3D.new(); _alevler = []
	for k in 7:
		var aa := k / 7.0 * TAU; var t := MeshInstance3D.new(); var sm := SphereMesh.new(); sm.radius = 0.06; sm.height = 0.08; sm.radial_segments = 6; sm.rings = 3; t.mesh = sm
		t.material_override = _smt("#8a857c"); t.position = Vector3(cos(aa) * 0.2, 0.03, sin(aa) * 0.2); g.add_child(t)
	for k in 4:
		var o := MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 0.025; cm.bottom_radius = 0.03; cm.height = 0.3; cm.radial_segments = 6; o.mesh = cm
		o.material_override = _smt("#4a3020"); o.position.y = 0.06; o.rotation = Vector3(0, k * 0.8, 1.2); g.add_child(o)
	for k in 5:
		var al := MeshInstance3D.new(); var cn := CylinderMesh.new(); cn.top_radius = 0.0; cn.bottom_radius = 0.05 + (k % 2) * 0.02; cn.height = 0.22; cn.radial_segments = 6; al.mesh = cn
		var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.albedo_color = Color.html("#ffe08a" if k < 2 else "#ffa23a"); al.material_override = mt
		al.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; al.position = Vector3(cos(k * 1.3) * 0.05, 0.14, sin(k * 1.3) * 0.05); g.add_child(al); _alevler.append(al)
	_ates_isik = OmniLight3D.new(); _ates_isik.light_color = Color.html("#ff9a40"); _ates_isik.omni_range = 4.0; _ates_isik.light_energy = 1.6; _ates_isik.position.y = 0.35; g.add_child(_ates_isik)
	return g
func ates_titret():
	var t := Time.get_ticks_msec() * 0.001
	for j in _alevler.size():
		var al: MeshInstance3D = _alevler[j]
		if is_instance_valid(al): al.scale = Vector3(1, 0.75 + 0.45 * abs(sin(t * 9.0 + j * 1.7)), 1)
	if is_instance_valid(_ates_isik): _ates_isik.light_energy = 1.4 + 0.4 * sin(t * 13.0)
func gunluk_koylu(k: Dictionary, dt: float) -> bool:
	var tur: String = _etk["tur"]; var i: int = k.etkI
	if k.has("etkGiz") and not k.gr.visible: return true
	var hz: float = k.hiz; k.hiz = 0.4
	var h: Vector3 = k.etkH
	if k.has("etkKapi"):
		h = k.etkKapi
		if (k.gr.position - h).length() < 0.08: k.erase("etkKapi")
	var atlar: bool = tur == "ates" and _hdr and i % 3 == 1 and not k.get("yasli", false) and k.get("etkVar", false)
	var vardi := true if atlar else koylu_yuru(k, h, dt)
	k.hiz = hz
	if not vardi or k.has("etkKapi"): return true
	k["etkVar"] = true
	if k.has("etkGiz"): k.gr.visible = false; binek_in(k); return true
	var t := simdi_ms() / 1000.0
	if tur == "ates" or tur == "piknik":
		var m: Vector3 = _etk["yer"] if tur == "ates" else k.get("etkBak", _etk["yer"])
		k.gr.rotation.y = float(k["etkRy"]) if k.has("etkRy") else atan2(m.x - k.gr.position.x, m.z - k.gr.position.z)
		if tur == "ates" and _hdr and i % 3 == 1 and not k.get("yasli", false):
			# web Hıdırellez: sırayla koşup ateşin üstünden atlar, çemberin arkasından yerine döner
			var sira := i / 3; var per := 5.0; var f := fmod(t * 0.6 + sira * per * 0.37, per) / per
			var hp: Vector3 = k.etkH; var a0 := atan2(hp.z - m.z, hp.x - m.x); var ux := cos(a0); var uz := sin(a0)
			if f < 0.35:
				var u := f / 0.35; var d := 0.75 - u * 1.5
				k.gr.position = Vector3(m.x + ux * d, sin(u * PI) * 0.22, m.z + uz * d); k.gr.rotation.y = atan2(-ux, -uz)
				k.bL.rotation.x = -0.9; k.bR.rotation.x = 0.5; k.kL.rotation.x = -2.6; k.kR.rotation.x = -2.6
			elif f < 0.85:
				var u := (f - 0.35) / 0.5; var aa := PI + u * PI
				k.gr.position = Vector3(m.x + cos(a0 + aa) * 0.75, 0, m.z + sin(a0 + aa) * 0.75); k.gr.rotation.y = atan2(-sin(a0 + aa), cos(a0 + aa))
				k.faz += dt * 9.0; var sl := sin(k.faz) * 0.5; k.bL.rotation.x = sl; k.bR.rotation.x = -sl; k.kL.rotation.x = 0; k.kR.rotation.x = 0
			else:
				k.gr.position = Vector3(m.x + ux * 0.75, 0, m.z + uz * 0.75); k.kR.rotation.x = -2.8; k.bL.rotation.x = 0; k.bR.rotation.x = 0
		elif tur == "ates" and i % 3 == 0:
			# halay çeken / oynayanlar
			var f := t * 6.0 + i
			k.gr.position.y = abs(sin(f)) * 0.03; k.kR.rotation.x = -2.4 + sin(f) * 0.3; k.kL.rotation.x = k.kR.rotation.x
			k.bL.rotation.x = sin(f) * 0.4; k.bR.rotation.x = -sin(f) * 0.4; k.gr.rotation.y += sin(t * 1.5 + i) * 0.5
		else:
			# yere bağdaş kurup oturur, ara ara elini uzatır
			k.ust.rotation.x = 0.0; k.gr.position.y = -0.08; k.bL.rotation.x = -1.4; k.bR.rotation.x = -1.4
			k.kR.rotation.x = -1.2 if sin(t * 2.0 + i) > 0.6 else -0.3; k.kL.rotation.x = -0.3
	elif tur == "bayram":
		var mer: Vector3 = k.etkBak; k.gr.rotation.y = atan2(mer.x - k.gr.position.x, mer.z - k.gr.position.z)
		k.bL.rotation.x = 0.0; k.bR.rotation.x = 0.0
		if i % 4 == 1: k.ust.rotation.x = 0.55 + sin(t * 2.0 + i) * 0.1; k.kR.rotation.x = -1.2  # genç olan büyüğün elini öper
		else: k.ust.rotation.x = 0.0; k.kR.rotation.x = -0.8 + sin(t * 6.0 + i) * 0.15
	return true
# --- web cenaze: musallada cenaze namazı (cami önünde; cami modeline dokunulmaz), tabut omuzlarda yollardan mezarlığa taşınır, defin, dua
var _cz_bas := 0.0
var _cz_rota := {}
func cenaze_gecen() -> float:
	# test ve ileri sarılmış saatte gerçek zamanla ilerler; normalde oyun saatinden (sn)
	if saat_arg >= 0: return Time.get_ticks_msec() / 1000.0 - _cz_bas
	return (oyun_saati() - CENAZE_BAS_S) * 120.0
func cenaze_asama(g: float) -> String: return "namaz" if g < 55 else ("yuru" if g < 105 else ("defin" if g < 140 else "dua"))
func cenaze_musalla(mez: Dictionary) -> Vector3:
	if _cami_b != null:
		var kp := kapi_poz(_cami_b); var aa: float = int(_cami_b.get("rot", 0)) * PI / 2
		return kp + Vector3(sin(aa), 0, cos(aa)) * 0.55
	var kp2 := kapi_poz(mez); var a2: float = int(mez.get("rot", 0)) * PI / 2
	return kp2 + Vector3(sin(a2), 0, cos(a2)) * 0.8
func cenaze_kabir(mez: Dictionary) -> Vector3:
	if MEZAR_YER.is_empty():
		for z in 3:
			for x in 4: MEZAR_YER.append(Vector2(-0.6 + x * 0.4, -0.5 + z * 0.42))
	var n_top: int = (kayit_v.get("mezarlar", []) as Array).size(); var bol := n_top / MEZAR_YER.size(); var yer: Vector2 = MEZAR_YER[n_top % MEZAR_YER.size()]
	var hedefb := mez
	for b in kayit_v["b"]:
		if b["tip"] == "mezarlik2" and int(b.get("ekNo", 0)) == bol and bol > 0: hedefb = b
	var d = bina_dugum.get(int(hedefb["id"]))
	if d == null or not is_instance_valid(d.kok): return bina_merkez(hedefb)
	return (d.kok as Node3D).global_transform * Vector3(yer.x, 0, yer.y)
func cenaze_rota() -> Dictionary:
	if not _cz_rota.is_empty(): return _cz_rota
	var mez: Dictionary = _etk["mez"]; var mus: Vector3 = _etk["yer"]; var kab := cenaze_kabir(mez); var kp := kapi_poz(mez)
	var p: Array = [mus]
	for q in yol_rota(mus, kp): p.append(Vector3(q.x, 0, q.z))
	p.append(kp); p.append(kab)
	var L := [0.0]
	for j in range(1, p.size()): L.append(float(L[j - 1]) + (p[j] as Vector3).distance_to(p[j - 1]))
	_cz_rota = {"p": p, "L": L, "top": L[L.size() - 1], "kabir": kab}
	return _cz_rota
func rota_nokta(R: Dictionary, s: float) -> Array:
	s = clamp(s, 0.0, float(R.top)); var p: Array = R.p; var L: Array = R.L; var j := 1
	while j < p.size() - 1 and float(L[j]) < s: j += 1
	var u: float = float(L[j]) - float(L[j - 1]); var f: float = (s - float(L[j - 1])) / u if u > 1e-6 else 0.0
	var d: Vector3 = (p[j] as Vector3) - (p[j - 1] as Vector3); d.y = 0
	if d.length_squared() < 1e-8: d = Vector3(0, 0, 1)
	return [(p[j - 1] as Vector3).lerp(p[j], f), d.normalized()]
func cenaze_yuru_s(g: float) -> float: return smoothstep(0.0, 1.0, (g - 55.0) / 50.0) * float(cenaze_rota().top)
# her karede: tabutun yeri ve köylülerin hedefi
func cenaze_adim(dt: float):
	if _etk.get("tur", "") != "cenaze" or not is_instance_valid(_etk_kok): return
	var tb: Node3D = _etk_kok.get_node_or_null("tabut"); if tb == null: return
	var g := cenaze_gecen(); var as_ := cenaze_asama(g); var mus: Vector3 = _etk["yer"]; var R := cenaze_rota(); var kab: Vector3 = R.kabir
	tb.visible = as_ != "dua"
	if as_ == "namaz": tb.global_position = mus + Vector3(0, 0.12, 0); tb.rotation.y = 0.0
	elif as_ == "yuru":
		var n := rota_nokta(R, cenaze_yuru_s(g)); tb.global_position = (n[0] as Vector3) + Vector3(0, 0.3, 0)
		tb.rotation.y = lerp_angle(tb.rotation.y, atan2(n[1].x, n[1].z), 0.15)
	elif as_ == "defin": var f: float = min(1.0, (g - 105.0) / 30.0); tb.global_position = kab + Vector3(0, 0.12 - f * 0.2, 0)
	var n_ := koyluler.filter(func(k): return k.has("etkH")).size()
	for k in koyluler:
		if not k.has("etkH"): continue
		var i: int = k.etkI; var h := {}
		if as_ == "namaz":
			var yon: float = int(_cami_b.get("rot", 0)) * PI / 2 if _cami_b != null else 0.0; var sira := i / 5; var yan := (i % 5) - 2; var fx := sin(yon); var fz := cos(yon)
			h = {"p": mus + Vector3(fx * (0.45 + sira * 0.28) + fz * yan * 0.2, 0, fz * (0.45 + sira * 0.28) - fx * yan * 0.2), "bak": atan2(-fx, -fz), "poz": "kiyam"}
		elif as_ == "yuru":
			var s0 := cenaze_yuru_s(g); var hz: float = max(0.6, 1.7 * float(R.top) / 50.0)
			if i < 4:
				var o: Array = [[0.12, 0.08], [-0.12, 0.08], [0.12, -0.08], [-0.12, -0.08]][i]; var nn := rota_nokta(R, s0 + o[0]); var yanv := Vector3(-nn[1].z, 0, nn[1].x)
				h = {"p": (nn[0] as Vector3) + yanv * o[1], "tasi": true, "hiz": hz}
			else:
				var geri := 0.45 + ((i - 4) / 3) * 0.25; var y2 := ((i - 4) % 3 - 1) * 0.14; var nn := rota_nokta(R, s0 - geri); var yanv := Vector3(-nn[1].z, 0, nn[1].x)
				h = {"p": (nn[0] as Vector3) + yanv * y2, "hiz": hz}
		else:
			var aa: float = TAU * i / max(1, n_); var r := 0.42 + (i % 2) * 0.18
			h = {"p": kab + Vector3(cos(aa) * r, 0, sin(aa) * r), "bak": atan2(-cos(aa), -sin(aa)), "poz": "dua"}
		k["etkH"] = h.p; k["czH"] = h
	if "--cenazetest" in OS.get_cmdline_user_args():
		hedef = tb.global_position; kamera_guncelle()
		if Engine.get_process_frames() % 60 == 0: print("CZ ", as_, " g ", int(g), " tabut ", tb.global_position, " vis ", tb.visible, " mus ", mus, " cami ", _cami_b != null, " varan ", koyluler.filter(func(k): return k.has("czH") and (k.gr.position - k.czH.p).length() < 0.1).size(), "/", n_)
func cenaze_koylu(k: Dictionary, dt: float) -> bool:
	var h: Dictionary = k.get("czH", {}); if h.is_empty(): return true
	var hz: float = k.hiz; k.hiz = (float(h.get("hiz", 0.6)) * 0.35) if h.has("hiz") else 0.4
	var vardi := koylu_yuru(k, h.p, dt); k.hiz = hz
	if h.get("tasi", false): k.kL.rotation.x = -2.7; k.kR.rotation.x = -2.7; k.ust.rotation.x = 0.0; return true  # tabutu omuzda tutar
	if not vardi: k.ust.rotation.x = 0.0; return true
	if h.has("bak"): k.gr.rotation.y = lerp_angle(k.gr.rotation.y, float(h.bak), dt * 6)
	k.bL.rotation.x = 0.0; k.bR.rotation.x = 0.0
	if h.get("poz") == "kiyam": k.ust.rotation.x = 0.0; k.kL.rotation.x = -0.85; k.kR.rotation.x = -0.85
	else: k.ust.rotation.x = lerp(k.ust.rotation.x, 0.25, dt * 3); k.kL.rotation.x = -1.1; k.kR.rotation.x = -1.1  # dua
	return true
func etkinlik_koylu(k: Dictionary, dt: float) -> bool:
	if _etk.is_empty() or not k.has("etkH"): return false
	if _etk["tur"] == "cenaze": return cenaze_koylu(k, dt)
	if _etk["tur"] in ["namaz", "uyku", "piknik", "ates", "bayram"]: return gunluk_koylu(k, dt)
	var hz: float = k.hiz; k.hiz = 0.4
	var vardi := koylu_yuru(k, k.etkH, dt); k.hiz = hz
	if not vardi: return true
	var m: Vector3 = _etk["yer"]; k.gr.rotation.y = lerp_angle(k.gr.rotation.y, atan2(m.x - k.gr.position.x, m.z - k.gr.position.z), dt * 6)
	k.bL.rotation.x = 0.0; k.bR.rotation.x = 0.0
	if _etk["tur"] == "cenaze":
		k.ust.rotation.x = lerp(k.ust.rotation.x, 0.25, dt * 3)
		k.kR.rotation.x = lerp(k.kR.rotation.x, -0.5, dt * 3); k.kL.rotation.x = k.kR.rotation.x  # eller bağlı, başlar eğik
	elif int(k.get("etkI", -1)) == 0 and _etk["tur"] == "ugurlama":
		k.kR.rotation.x = -2.6 + sin(simdi_ms() / 1000.0 * 6.0) * 0.4; k.kL.rotation.x = 0.0  # asker el sallar
	elif int(k.get("etkI", -1)) <= 1 and _etk["tur"] == "dugun":
		k.kR.rotation.x = lerp(k.kR.rotation.x, 0.0, dt * 4); k.kL.rotation.x = lerp(k.kL.rotation.x, 0.0, dt * 4)
	else:
		# halay: kollar havada, omuz omuza sallanır, ritimle adım
		var t := simdi_ms() / 1000.0 * 4.0 + int(k.etkI) * 0.0
		k.kR.rotation.x = -2.4 + sin(t) * 0.25; k.kL.rotation.x = -2.4 + sin(t) * 0.25
		k.bL.rotation.x = max(0.0, sin(t)) * 0.5; k.bR.rotation.x = max(0.0, -sin(t)) * 0.5
		k.gr.position.y = abs(sin(t)) * 0.015
	return true
# --- sesler (web ses()/nota(): Web Audio osilatörleriyle aynı notalar, burada PCM olarak bir kez üretilir) ve ayarlar penceresi
const SES_HZ := 22050
var _ses_tampon := {}
var _ses_cal: Array = []
func nota_yaz(buf: PackedFloat32Array, f: float, t0: float, sure: float, tip: String, vol: float, kayma: float):
	var bas := int(t0 * SES_HZ); var n := int((sure + 0.05) * SES_HZ); var faz := 0.0
	if buf.size() < bas + n: buf.resize(bas + n)
	for i in n:
		var t := float(i) / SES_HZ
		var fr := f * pow(kayma, min(1.0, t / sure)) if kayma > 0 else f
		faz += fr / SES_HZ; var p := fmod(faz, 1.0)
		var v := 0.0
		match tip:
			"square": v = 1.0 if p < 0.5 else -1.0
			"triangle": v = 4.0 * abs(p - 0.5) - 1.0
			"sawtooth": v = 2.0 * p - 1.0
			_: v = sin(TAU * p)
		var g := 0.0
		if t < 0.01: g = 0.0001 * pow(vol / 0.0001, t / 0.01)
		elif t < sure: g = vol * pow(0.0001 / vol, (t - 0.01) / (sure - 0.01))
		buf[bas + i] += v * g
func ses_uret(ad: String) -> AudioStreamWAV:
	var b := PackedFloat32Array()
	match ad:
		"kes": nota_yaz(b, 220, 0, 0.09, "square", 0.05, 0.5); nota_yaz(b, 160, 0.08, 0.12, "triangle", 0.08, 0.6)
		"tas": nota_yaz(b, 400, 0, 0.05, "square", 0.04, 0.4); nota_yaz(b, 300, 0.05, 0.08, "square", 0.04, 0.4)
		"insa": nota_yaz(b, 330, 0, 0.1, "triangle", 0.1, 0); nota_yaz(b, 440, 0.1, 0.14, "triangle", 0.1, 0)
		"tamam": nota_yaz(b, 523, 0, 0.12, "triangle", 0.09, 0); nota_yaz(b, 659, 0.1, 0.12, "triangle", 0.09, 0); nota_yaz(b, 784, 0.2, 0.2, "triangle", 0.09, 0)
		"gorev":
			var fl := [523, 659, 784, 1046]
			for i in 4: nota_yaz(b, fl[i], i * 0.09, 0.22, "triangle", 0.1, 0)
		"yik": nota_yaz(b, 160, 0, 0.3, "sawtooth", 0.06, 0.4)
		"hata": nota_yaz(b, 180, 0, 0.15, "square", 0.05, 0.8)
		"balta": nota_yaz(b, 300, 0, 0.04, "square", 0.025, 0.5); nota_yaz(b, 140, 0.03, 0.07, "triangle", 0.04, 0.7)
	var pcm := PackedByteArray(); pcm.resize(b.size() * 2)
	for i in b.size(): pcm.encode_s16(i * 2, int(clamp(b[i] * 2.2, -1.0, 1.0) * 32767))
	var w := AudioStreamWAV.new(); w.format = AudioStreamWAV.FORMAT_16_BITS; w.mix_rate = SES_HZ; w.stereo = false; w.data = pcm
	return w
func ses(ad: String):
	if ad == "tik" or kayit_v.is_empty() or kayit_v.get("ses") == false: return
	if not _ses_tampon.has(ad): _ses_tampon[ad] = ses_uret(ad)
	var o: AudioStreamPlayer = null
	for p in _ses_cal:
		if not p.playing: o = p; break
	if o == null:
		if _ses_cal.size() >= 6: return
		o = AudioStreamPlayer.new(); add_child(o); _ses_cal.append(o)
	o.stream = _ses_tampon[ad]; o.play()
func ayar_ac():
	var ses_acik: bool = kayit_v.get("ses") != false
	modal_ac("Köy Ayarları", [
		"Kamera: Tek parmakla kaydır, iki parmakla yakınlaştır ve döndür.",
		"Tarla: Boş tarlaya dokun, ekin seç. Olgunlaşınca dokun, hepsi biçilir.",
		"Hayvanlar: Ahıra/kümese dokun, besle; ürün hazır olunca tekrar dokun.",
		"Üretim: Değirmen, fırın, mandıraya dokunup ne yapılacağını seç.",
		"Siparişler: Siparişler düğmesinden siparişleri teslim et, altın ve tecrübe kazan."], [
		["🔊 Ses açık" if ses_acik else "🔇 Ses kapalı", func(): kayit_v["ses"] = not ses_acik; kayit_yaz_koy(); ayar_ac(), true],
		["✏️ Köyün adı", func(): ad_sor(), true],
		["☁️ Hesap ve yedek", func(): modal_ac("☁️ Hesap ve yedek", ["Köyünün bulut yedeği ve köy koduyla başka telefona taşıma bu sürümde henüz yok; web sürümünde Ayarlar → Hesap ve yedek bölümünden yapılır."], [["Tamam", func(): pass]]), true],
		["🎨 Grafik kalitesi", func(): kalite_menu(), true],
		["🧺 Ürünleri köylüler toplasın" if kayit_v.get("otoTopla") != false else "🧺 Ürünleri ben toplarım", func():
			kayit_v["otoTopla"] = kayit_v.get("otoTopla") == false; kayit_yaz_koy()
			bildir("🧺 Hazır ürünleri artık köylüler toplayıp ambara taşıyacak" if kayit_v["otoTopla"] else "🧺 Hazır ürünleri sen toplayacaksın"), true],
		["🏞️ Dereyi taşı", func(): dere_ciz_basla()],
		["💡 Yol gösteren baloncuk: " + ("kapalı" if kayit_v.get("rehberKapali", false) == true else "açık"), func():
			kayit_v["rehberKapali"] = not (kayit_v.get("rehberKapali", false) == true); kayit_yaz_koy(); rehber_guncelle(), true],
		["🎥 Kamerayı ortala", func(): ortala(), true],
		["Kapat", func(): pass]])
func ad_sor():
	var p := PanelContainer.new(); p.set_anchors_preset(Control.PRESET_CENTER); p.custom_minimum_size = Vector2(600, 0); p.grow_horizontal = Control.GROW_DIRECTION_BOTH; p.grow_vertical = Control.GROW_DIRECTION_BOTH; p.z_index = 50
	var st := kutu_stil(Color(1.0, 0.96, 0.86), 30); st.content_margin_left = 30; st.content_margin_right = 30; st.content_margin_top = 24; st.content_margin_bottom = 24; p.add_theme_stylebox_override("panel", st); _kok_cl.add_child(p); _modal = p
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 14); p.add_child(v)
	etiket(v, "Köyünün adı", 40, Color(0.45, 0.28, 0.08))
	var g := LineEdit.new(); g.max_length = 16; g.text = str(kayit_v.get("ad", "")) if kayit_v.get("ad") != null else ""; g.add_theme_font_size_override("font_size", 32); g.custom_minimum_size = Vector2(0, 70); v.add_child(g)
	var bt := Button.new(); bt.text = "Kaydet"; bt.add_theme_font_size_override("font_size", 30); bt.custom_minimum_size = Vector2(0, 76); v.add_child(bt)
	var yb := kutu_stil(Color(0.36, 0.66, 0.26), 22); bt.add_theme_stylebox_override("normal", yb); bt.add_theme_stylebox_override("hover", yb); bt.add_theme_stylebox_override("pressed", yb)
	bt.pressed.connect(func():
		var y := g.text.strip_edges().left(16)
		if y != "": kayit_v["ad"] = y; kayit_yaz_koy(); ust_guncelle()
		p.queue_free(); _modal = null)
# --- çöpler (web copAdim/copKaldir): ara sıra evlerin, yolların, pazarın yanına çöp düşer; boştaki köylüler eğilip toplar. Çöp keyfi düşürür
var copler: Array = []
var _cop_sayac := 20.0
var _cop_mt: Array = []
func cop_adim(dt: float):
	_cop_sayac -= dt
	if _cop_sayac > 0: return
	_cop_sayac = randf_range(35, 75) if not "--cop" in OS.get_cmdline_user_args() else 1.0
	if "--cop" in OS.get_cmdline_user_args(): print("COP bos=", koyluler.filter(func(k): return k.get("isB") == null).size(), " od=", koyluler.filter(func(k): return k.get("od") != null).size(), " ", copler.size(), " alinan ", copler.filter(func(c): return c["alan"] != null).size(), " toplayan ", koyluler.filter(func(k): return k.has("cop")).size())
	var yerler: Array = kayit_v["b"].filter(func(b): return b.get("insa") == null and (ev_mi(b["tip"]) or b["tip"] in ["yol", "asfalt", "pazar", "hal", "park", "muhtar"]))
	if copler.size() >= 8 or yerler.is_empty() or koyluler.is_empty(): return
	if _cop_mt.is_empty():
		for r in ["#e8e2d0", "#3e6b4a", "#a8743a"]: var m := StandardMaterial3D.new(); m.albedo_color = Color.html(r); m.roughness = 0.9 if r != "#3e6b4a" else 0.3; _cop_mt.append(m)
	var b: Dictionary = yerler[randi() % yerler.size()]; var mm := bina_merkez(b); var s: float = BOY.get(b["tip"], 1)
	var a := randf() * TAU; var r := s / 2 + 0.2 + randf() * 0.4; var k := randi() % 3
	var mi := MeshInstance3D.new()
	if k == 0: var bm := BoxMesh.new(); bm.size = Vector3(0.05, 0.004, 0.035); mi.mesh = bm  # kâğıt
	elif k == 1: var cm := CylinderMesh.new(); cm.top_radius = 0.012; cm.bottom_radius = 0.012; cm.height = 0.05; mi.mesh = cm; mi.rotation.x = PI / 2  # şişe
	else: var sm := SphereMesh.new(); sm.radius = 0.02; sm.height = 0.04; mi.mesh = sm  # kese
	mi.material_override = _cop_mt[k]; mi.rotation.y = randf() * TAU; add_child(mi)
	mi.position = Vector3(mm.x + cos(a) * r, 0.012 if k == 1 else 0.008, mm.z + sin(a) * r)
	copler.append({"m": mi, "alan": null})
func cop_kaldir(c: Dictionary):
	copler.erase(c)
	if is_instance_valid(c["m"]): c["m"].queue_free()
func cop_koylu(k: Dictionary, dt: float) -> bool:
	# boştaki köylü yerdeki çöpü görünce gidip eğilir, alır
	if not k.has("cop"):
		if copler.is_empty() or k.get("isB") != null or k.get("od") != null or float(k.bekle) > 0 or randf() > dt * 0.5: return false
		var en = null; var d := 1e9
		for c in copler:
			if c["alan"] != null: continue
			var dd: float = (c["m"].position - k.gr.position).length_squared()
			if dd < d: d = dd; en = c
		if en == null or d > 64: return false
		en["alan"] = k; k["cop"] = en; k["copT"] = 0.0
	var c: Dictionary = k["cop"]
	if not copler.has(c): k.erase("cop"); k.ust.rotation.x = 0; return false
	var p: Vector3 = c["m"].position; p.y = 0
	if not koylu_yuru(k, p - Vector3(0.12, 0, 0), dt): return true
	k["copT"] = float(k.copT) + dt; k.ust.rotation.x = min(1.2, float(k.copT) * 3); k.kR.rotation.x = -0.4
	k.gr.rotation.y = lerp_angle(k.gr.rotation.y, atan2(p.x - k.gr.position.x, p.z - k.gr.position.z), dt * 6)
	if float(k.copT) > 1.1:
		cop_kaldir(c); k.erase("cop"); k.ust.rotation.x = 0; k.bekle = 0.3
		# en yakın yola dön
		var en := en_yakin_yol(k.gr.position)
		if en >= 0: k.karo = en; k.hedef = karo_poz(en)
	return true
# --- rehber: web rehberAdaylar/rehberGuncelle — altta sıradaki işi öneren kart
var rehber_kart: PanelContainer
var rehber_sus := {}
var rehber_son := {}
func insa_git(tp: String):
	for k in VERI.get("kategori", []):
		if tp in k[2]: aktif_kat = k[0]; break
	insa_ac()
func rehber_adaylar() -> Array:
	var l := []; var t := simdi_ms()
	# tarla listesi bina listesi değişmedikçe önbellekten (aynı süzgeç ve sıra)
	_say_tazele()
	if _rh_tl_k != _halk_k(): _rh_tl = kayit_v["b"].filter(func(b): return b["tip"] == "tarla" and b.get("insa") == null); _rh_tl_k = _halk_k()
	var tl: Array = _rh_tl
	# göçebe çadırıyla başlayan oba: kuyu → tarla → ilk ekim → ilk ev
	if sayi("cadir") > 0:
		if sayi("kuyu") == 0: l.append({"k": "g_kuyu", "m": "Su olmadan yerleşilmez. Çadırın yakınına bir kuyu kaz.", "d": "İnşa", "f": func(): insa_git("kuyu")})
		elif sayi("tarla") == 0: l.append({"k": "g_tarla", "m": "Ailenin karnı doymalı: ilk tarlanı sür.", "d": "İnşa", "f": func(): insa_git("tarla")})
		else:
			if kayit_v.get("ilkEkim") != true and kayit_v["b"].any(func(b): return b["tip"] == "tarla" and b.get("ekin") is Dictionary): kayit_v["ilkEkim"] = true
			var t0 = null
			for b in tl:
				if not b.get("ekin") is Dictionary: t0 = b; break
			if kayit_v.get("ilkEkim") != true and t0 != null and sayi("ev") == 0: l.append({"k": "g_ek", "m": "Tarlan hazır! Dokun, buğday ek; hasatta ailenin karnı doyar.", "d": "Ek", "f": func(): bina_odak(t0)})
			elif sayi("ev") == 0: l.append({"k": "g_ev", "m": "Kış gelmeden aileyi çadırdan kurtar: ilk evini yap.", "d": "İnşa", "f": func(): insa_git("ev")})
	var olgun := tl.filter(func(b): return b.get("ekin") is Dictionary and ekin_asama(b) == 2)
	if olgun.size() > 0: l.append({"k": "hasat", "m": "%d tarla hasada hazır! Topla, tecrübe kazan." % olgun.size(), "d": "Topla", "f": func(): hasat_hepsi(olgun)})
	var sip: Array = kayit_v.get("siparis", []).filter(func(x): return yeter_hepsi(x["istek"]))
	if sip.size() > 0: l.append({"k": "sip", "m": "%s siparişini teslim edebilirsin: +%d tecrübe, +%d altın." % [sip[0]["kim"], int(sip[0]["xp"]), int(sip[0]["altin"])], "d": "Siparişler", "f": siparis_ac})
	if _ot_tur.is_empty(): _ot_tur_kur()
	for b in kayit_v["b"]:
		var tur: int = _ot_tur.get(b["tip"], 0)
		if (tur != 1 and tur != 2) or b.get("insa") != null: continue  # yalnız atölye (tarif) ve hayvan binaları; sıra aynı
		var bb = b
		if tur == 2:
			var hazir := false
			for q in b.get("kuyruk", []):
				if float(q["bit"]) <= t: hazir = true; break
			if hazir:
				l.append({"k": "ur%d" % int(b["id"]), "m": "%s ürünler hazır, al." % BINA_BILGI[b["tip"]]["ad"], "d": "Git", "f": func(): bina_odak(bb)}); break
		else:
			var hazir := false
			for h in b.get("hayvan", []):
				if h.get("bit") != null and float(h["bit"]) <= t: hazir = true; break
			if hazir:
				l.append({"k": "hy%d" % int(b["id"]), "m": "%s ürün hazır (süt, yumurta…), topla." % BINA_BILGI[b["tip"]]["ad"], "d": "Git", "f": func(): bina_odak(bb)}); break
	for b in kayit_v["b"]:
		var bb = b
		if VERI["hayvan"].has(b["tip"]) and b.get("insa") == null and b.get("hayvan", []).any(func(h): return h.get("bit") == null and not kayip_mi(h)) and sahip(VERI["hayvan"][b["tip"]]["yem"]) > 0:
			l.append({"k": "ac%d" % int(b["id"]), "m": "%s hayvanlar aç. Besle ki ürün versin." % BINA_BILGI[b["tip"]]["ad"], "d": "Besle", "f": func(): bina_odak(bb)}); break
	var bos := tl.filter(func(b): return not b.get("ekin") is Dictionary)
	var b0 = bos[0] if bos.size() > 0 else null
	if b0 != null: l.append({"k": "ekim", "m": "%d tarla boş duruyor. Ekin ek, hasatta tecrübe kazan." % bos.size(), "d": "Ek", "f": func(): bina_odak(b0)})
	for b in kayit_v["b"]:
		var bb = b
		if VERI["tarif"].has(b["tip"]) and b.get("insa") == null and b.get("kuyruk", []).size() == 0 and VERI["tarif"][b["tip"]].any(func(r): return int(r.get("lv", 0)) <= klv() and yeter_hepsi(r["girdi"])):
			l.append({"k": "bos%d" % int(b["id"]), "m": "%s boşta. Malzemen var, üretime başlat." % BINA_BILGI[b["tip"]]["ad"], "d": "Git", "f": func(): bina_odak(bb)}); break
	var kp_ara: bool = (kayit_v.get("kp", []) if kayit_v.get("kp") is Array else []).any(func(x): return x is Dictionary and (x.get("araba") or x.get("binek") == "bisiklet"))
	if klv() >= int(BINA_BILGI["dayibasi"]["lv"]) and sayi("dayibasi") == 0 and tl.size() >= 3 and yeter(BINA_BILGI["dayibasi"]["cost"]): l.append({"k": "dayi", "m": "Dayıbaşı kur: tarlaları senin yerine biçip eksin, sen köyü büyütmeye bak.", "d": "İnşa", "f": func(): insa_git("dayibasi")})
	if klv() >= int(BINA_BILGI["bayi"]["lv"]) and not bina_var("bayi") and kp_ara and yeter(BINA_BILGI["bayi"]["cost"]): l.append({"k": "bayi", "m": "Köylüler traktör ve motor almak için para biriktiriyor ama satan yer yok. Tarım Makineleri Bayisi kur.", "d": "İnşa", "f": func(): insa_git("bayi")})
	if klv() >= int(BINA_BILGI["benzinlik"]["lv"]) and bina_var("bayi") and not bina_var("benzinlik") and kp_ara and yeter(BINA_BILGI["benzinlik"]["cost"]): l.append({"k": "benzin", "m": "Köylüler traktör ve motosiklet almak için para biriktiriyor ama yakıt alacak yer yok. Benzin istasyonu kur.", "d": "İnşa", "f": func(): insa_git("benzinlik")})
	for tp in BINA_BILGI:
		var d: Dictionary = BINA_BILGI[tp]
		if d.get("gizli", false) or int(d.get("lv", 1)) > klv() or sayi(tp) > 0 or not yeter(d.get("cost", {})) or kart_engel(tp) != "": continue
		if not VERI.get("kategori", []).any(func(k): return tp in k[2]): continue
		l.append({"k": "yeni" + tp, "m": "Yeni: %s kurabilirsin. Yeni bina köyü büyütür." % d["ad"], "d": "İnşa", "f": insa_ac}); break
	if tl.size() < 2 + klv() / 3 and yeter(BINA_BILGI["tarla"].get("cost", {})): l.append({"k": "tarla", "m": "Bir tarla daha kur: daha çok hasat, daha hızlı seviye.", "d": "İnşa", "f": insa_ac})
	if sayi("cadir") == 0:
		var n := nufus_say(); var ns: Dictionary = VERI.get("nuf_sart", {}); var en := ""
		for tp in ns:
			if int(ns[tp]) > n and BINA_BILGI.has(tp) and int(BINA_BILGI[tp].get("lv", 1)) <= klv() and sayi(tp) == 0 and (en == "" or int(ns[tp]) < int(ns[en])): en = tp
		if en != "": l.append({"k": "nuf" + en, "m": "Nüfus %s olunca %s kurulabilir (şu an %s). Ev kur ya da evleri büyüt, yeni aileler gelsin." % [noktali(int(ns[en])), BINA_BILGI[en]["ad"], noktali(n)], "d": "Ev kur", "f": func(): insa_git("ev")})
	if l.is_empty(): l.append({"k": "bekle", "m": "Ekinler büyüyor. Bu arada köyü güzelleştir.", "d": ""})
	return l.filter(func(a): return float(rehber_sus.get(a["k"], 0)) <= t)
func bina_odak(b: Dictionary):
	var m := bina_merkez(b); hedef = Vector3(m.x, 0, m.z); kamera_guncelle(); bina_goster(b)
func hasat_hepsi(l: Array):
	if not l.is_empty(): ses("kes")
	for b in l: hasat_s(b)
func hasat_s(b: Dictionary):
	if ekin_asama(b) != 2: return
	var tip: String = b["ekin"]["tip"]; env_ekle(tip, 2); b["ekin"] = null; xp_ekle(float(VERI["urun"].get(tip, {}).get("xp", 0)) * 2); etiket_uc(bina_merkez(b) + Vector3(0, 0.5, 0), "+2", tip); ekin_yenile(b); ust_guncelle(); kayit_yaz_koy()
func rehber_dugme():
	if rehber_son.has("f"): rehber_son["f"].call()
	rehber_sus[rehber_son.get("k", "")] = simdi_ms() + 20000; rehber_guncelle()
func rehber_guncelle():
	# web #rehber: alt düğmelerin üstünde krem konuşma balonu — ikon, metin, ✕; altında ⭐ tecrübe ve yeşil düğme
	if rehber_kart == null:
		rehber_kart = PanelContainer.new(); rehber_kart.set_anchors_preset(Control.PRESET_BOTTOM_WIDE); rehber_kart.offset_bottom = -190; rehber_kart.offset_left = 22; rehber_kart.offset_right = -170; rehber_kart.grow_vertical = Control.GROW_DIRECTION_BEGIN
		var rs := StyleBoxFlat.new(); rs.bg_color = Color.html("#fff3d6"); rs.border_color = Color.html("#d4a64a"); rs.set_border_width_all(4); rs.set_corner_radius_all(26)
		rs.content_margin_left = 20; rs.content_margin_right = 16; rs.content_margin_top = 14; rs.content_margin_bottom = 14; rs.shadow_color = Color(0, 0, 0, 0.3); rs.shadow_size = 10; rs.shadow_offset = Vector2(0, 4)
		rehber_kart.add_theme_stylebox_override("panel", rs); _kok_cl.add_child(rehber_kart)
		var kuyruk := Polygon2D.new(); kuyruk.polygon = PackedVector2Array([Vector2(50, 0), Vector2(90, 0), Vector2(62, 30)]); kuyruk.color = Color.html("#fff3d6"); kuyruk.name = "kuyruk"; rehber_kart.add_child(kuyruk)
		var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 8); rehber_kart.add_child(v)
		var h := HBoxContainer.new(); h.add_theme_constant_override("separation", 12); v.add_child(h)
		var ik := TextureRect.new(); ik.name = "ikon"; ik.custom_minimum_size = Vector2(44, 44); ik.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; ik.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; ik.size_flags_vertical = Control.SIZE_SHRINK_BEGIN; h.add_child(ik)
		var m := etiket(h, "", 25, Color.html("#3b2414")); m.name = "metin"; m.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var k := Button.new(); k.text = "✕"; k.flat = true; k.add_theme_font_size_override("font_size", 26); k.add_theme_color_override("font_color", Color.html("#7a5a3a")); k.size_flags_vertical = Control.SIZE_SHRINK_BEGIN; h.add_child(k)
		k.pressed.connect(func(): rehber_sus[rehber_son.get("k", "")] = simdi_ms() + 180000; rehber_guncelle())
		var h2 := HBoxContainer.new(); h2.add_theme_constant_override("separation", 10); v.add_child(h2)
		var x := etiket(h2, "", 21, Color(0.29, 0.2, 0.09, 0.8)); x.name = "xp"; x.size_flags_horizontal = Control.SIZE_EXPAND_FILL; x.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		var d := web_dugme("", "#4fa83a", "#ffffff"); d.name = "dug"; d.add_theme_font_size_override("font_size", 24); h2.add_child(d)
		d.pressed.connect(rehber_dugme)
		rehber_kart.resized.connect(func(): (rehber_kart.get_node("kuyruk") as Polygon2D).position = Vector2(0, rehber_kart.size.y - 2))
	var gizli: bool = kayit_v.is_empty() or not dere_ciz.is_empty() or (insa_panel != null and is_instance_valid(insa_panel)) or bilgi_panel.visible or hayalet != null or kayit_v.get("rehberKapali", false) == true
	if gizli:
		rehber_kart.visible = false; return
	var l := rehber_adaylar()
	if l.is_empty():
		rehber_kart.visible = false; return
	var a: Dictionary = l[0]; rehber_son = a
	(rehber_kart.find_child("metin", true, false) as Label).text = a["m"]
	var rik: TextureRect = rehber_kart.find_child("ikon", true, false); var ky: String = str(a.get("k", ""))
	rik.texture = load("res://ikon/siparis.svg") if ky == "sip" else (load("res://ikon/insa.svg") if ky in ["bina", "insa", "ev"] else load("res://ikon/hedef.svg"))
	(rehber_kart.find_child("xp", true, false) as Label).text = "⭐ Seviye %d: %d tecrübe kaldı" % [klv() + 1, max(0, int(ceil(xp_gerek(klv()) - float(kayit_v.get("xp", 0) if kayit_v.get("xp") != null else 0))))]
	var dg: Button = rehber_kart.find_child("dug", true, false); dg.text = a["d"]; dg.visible = a["d"] != ""
	rehber_kart.visible = true
# kısa bildirim (web toast)
var _bildirim: Label
var _cekildi := false
func bildir(yazi: String):
	if _bildirim == null:
		# web #toast: koyu kahve (rgba(43,29,20,.95)), altın kenar, krem kalın yazı, üst çubuğun altında ortada
		_bildirim = Label.new(); _bildirim.add_theme_font_size_override("font_size", 26); _bildirim.add_theme_color_override("font_color", Color.html("#fff3d6"))
		var ts := kutu_stil(Color(43 / 255.0, 29 / 255.0, 20 / 255.0, 0.95), 30); ts.border_color = Color.html("#b9862a"); ts.set_border_width_all(4); ts.content_margin_left = 30; ts.content_margin_right = 30; ts.content_margin_top = 16; ts.content_margin_bottom = 16
		_bildirim.add_theme_stylebox_override("normal", ts); _bildirim.set_anchors_preset(Control.PRESET_TOP_WIDE); _bildirim.offset_top = 300; _bildirim.offset_left = 70; _bildirim.offset_right = -70; _bildirim.mouse_filter = Control.MOUSE_FILTER_IGNORE; _bildirim.z_index = 45
		_bildirim.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; _bildirim.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; _kok_cl.add_child(_bildirim)
	_bildirim.text = yazi; _bildirim.visible = true; _bildirim.modulate.a = 1.0
	# web #toast: üstten 64px (×2), yazı kadar geniş (en çok ekranın %92'si), ortada, düğmelerin üstünde (z 25)
	var vw := get_viewport().get_visible_rect().size.x
	var fw: float = _bildirim.get_theme_font("font").get_string_size(yazi, HORIZONTAL_ALIGNMENT_LEFT, -1, 26).x + 68.0
	var gen: float = min(fw, vw * 0.92)
	_bildirim.offset_top = 128; _bildirim.offset_left = (vw - gen) / 2.0; _bildirim.offset_right = -(vw - gen) / 2.0; _bildirim.z_index = 25
	var tw := create_tween(); tw.tween_interval(2.4); tw.tween_property(_bildirim, "modulate:a", 0.0, 0.4)
func ust_guncelle():
	if ust_etiket == null: return
	if kayit_v.is_empty(): ust_etiket.text = "Köy · 42 kişi    Odun 120   Taş 80   Altın 65"; return
	var res: Dictionary = kayit_v.get("res", {})
	var asama := statu_adi()
	var ad: String = str(kayit_v.get("ad", "")) if kayit_v.get("ad") != null else ""
	var nf: int = max((kayit_v.get("nufus", []) as Array).size(), int(floor(float(kayit_v.get("halk", 0) if kayit_v.get("halk") != null else 0))))
	ust_etiket.text = "%s%s · %s kişi" % [(ad + " " if ad != "" else ""), asama, noktali(nf)]
	ust_etiket.add_theme_font_size_override("font_size", 27 if ust_etiket.text.length() <= 22 else (24 if ust_etiket.text.length() <= 25 else 21))
	ust_lv.text = str(int(kayit_v.get("lv", 1) if kayit_v.get("lv") != null else 1))
	ust_cip["altin"].text = bicim(float(res.get("altin", 0))); ust_cip["odun"].text = bicim(float(res.get("odun", 0))); ust_cip["tas"].text = bicim(float(res.get("tas", 0)))
	# web k_nufus: çalışan köylü / iş gücü (fazlaysa kırmızı); k_ambar: ambardaki ürünlerin toplamı
	ust_cip["nufus"].text = "%d/%d" % [int(sonuc.get("isciKul", 0)), int(sonuc.get("yer", 0))]
	ust_cip["nufus"].add_theme_color_override("font_color", Color(1, 0.55, 0.45) if int(sonuc.get("isciKul", 0)) > int(sonuc.get("yer", 0)) else Color(1, 0.96, 0.88))
	var et := 0
	for k in (kayit_v.get("env", {}) as Dictionary): et += int(kayit_v["env"][k])
	ust_cip["ambar"].text = str(et)  # web envToplam: düz sayı
	var hz: Dictionary = sonuc.get("hiz", {})
	for r in ["odun", "tas"]:
		var v: float = float(hz.get(r, 0)); ust_alt[r].text = ("+%d/dk" % int(round(v * 60))) if v > 0.005 else ""; ust_alt[r].visible = v > 0.005
	ust_alt["nufus"].text = "çalışan" if kasaba_mi() else "köylü"; ust_alt["nufus"].visible = true; ust_alt["ambar"].text = "ambar"; ust_alt["ambar"].visible = true
	if ust_xp: ust_xp.value = clamp(float(kayit_v.get("xp", 0) if kayit_v.get("xp") != null else 0) / max(1.0, xp_gerek(klv())), 0.0, 1.0)
	saat_guncelle()
func saat_guncelle():
	if ust_saat == null: return
	var h := oyun_saati(); ust_saat.text = " %02d:%02d" % [int(h), int(fmod(h, 1.0) * 60)]
	var mi := int(mevsim()["i"]); if ust_mevsim and ust_mevsim.get_meta("i", -1) != mi: ust_mevsim.texture = load("res://ikon/urun/mevsim%d.png" % mi); ust_mevsim.set_meta("i", mi)
	if ust_ay: ust_ay.visible = gece_oran() > 0.5
	if ust_keyif and not kayit_v.is_empty() and not VERI.is_empty():
		var p := memnun_puan(); var gh := goc_hafta()
		var yz := "iyi" if p >= 80 else ("orta" if p >= 60 else ("notr" if p >= 40 else "kotu"))
		if ust_keyif.get_meta("yz", "") != yz: ust_keyif.icon = load("res://ikon/urun/yuz_%s.png" % yz); ust_keyif.set_meta("yz", yz)
		ust_keyif.text = ((" +%s" % noktali(gh[0])) if gh[0] > 0 else "") + ((" −%d" % gh[1]) if gh[1] > 0 else "")
		ust_keyif.add_theme_color_override("font_color", Color(0.6, 0.95, 0.5) if p >= 60 else (Color(1, 0.96, 0.88) if p >= 40 else Color(1, 0.55, 0.45)))
var ust_lv: Label
var ust_mevsim: TextureRect
var ust_ay: TextureRect
var ust_xp: ProgressBar
var ust_saat: Label
var ust_keyif: Button
var ust_cip := {}
func cip_stil() -> StyleBoxFlat:
	var s := kutu_stil(Color(0.22, 0.15, 0.09, 0.82), 22); s.content_margin_left = 12; s.content_margin_right = 14; s.content_margin_top = 6; s.content_margin_bottom = 6; return s
func ikon_yap(ad: String, boy: int) -> TextureRect:
	var t := TextureRect.new(); t.texture = load("res://ikon/%s.svg" % ad); t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; t.custom_minimum_size = Vector2(boy, boy); return t
var ust_alt := {}
func cip_yap(ata: Control, ad: String) -> Label:
	# web .kaynak: ikon, kalın miktar, altında küçük yazı (+36/dk, köylü, ambar)
	var p := PanelContainer.new(); p.add_theme_stylebox_override("panel", cip_stil()); ata.add_child(p)
	var h := HBoxContainer.new(); h.add_theme_constant_override("separation", 6); p.add_child(h); h.add_child(ikon_yap(ad, 36))
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", -6); v.alignment = BoxContainer.ALIGNMENT_CENTER; h.add_child(v)
	var l := Label.new(); l.add_theme_font_size_override("font_size", 27); l.add_theme_color_override("font_color", Color(1, 0.96, 0.88)); v.add_child(l)
	var a := Label.new(); a.add_theme_font_size_override("font_size", 17); a.add_theme_color_override("font_color", Color.html("#9be08a") if ad in ["odun", "tas"] else Color(1, 0.96, 0.88, 0.8)); a.visible = false; v.add_child(a); ust_alt[ad] = a
	return l

func bina_goster(b: Dictionary):
	hesapla()
	if b["tip"] == "tarla" and b.get("insa") == null and ekin_asama(b) < 0: ekim_ac(b); return
	var bb: Dictionary = BINA_BILGI.get(b["tip"], {"ad": b["tip"], "acik": ""})
	var lv := int(b.get("lv", 1)); var ml := max_lv(b)
	var yildiz := ""
	if ml > 3: yildiz = "   Sv %d/%d" % [lv, ml]
	bilgi_baslik.text = str(bb["ad"]) + yildiz
	if not bilgi_panel.visible or secili_b != b: _panel_odak(b)
	_baslik_yildiz(lv if ml > 1 and ml <= 3 else 0, ml if ml > 1 and ml <= 3 else 0)
	bilgi_yazi.text = str(bb["acik"])
	secili_b = b
	ciftlik_eylem(b)
	# web gibi: Yık/Taşı/Döndür satırı ve seviye düğmesi panelin en altında
	for c in eylem_kutu.get_children():
		if c.has_meta("yik_satir"): eylem_kutu.move_child(c, -1)
	for c in eylem_kutu.get_children():
		if c is Button and (c as Button).text.begins_with("⬆"): eylem_kutu.move_child(c, -1)
	bilgi_panel.visible = true
	call_deferred("bilgi_boyut"); get_tree().create_timer(0.05).timeout.connect(bilgi_boyut)  # yazılar sarıldıktan sonra yeniden ölç

func bilgi_boyut():
	if not is_instance_valid(bilgi_kaydir): return
	var ic: Control = bilgi_kaydir.get_child(0)
	var en: float = get_viewport().get_visible_rect().size.y * 0.55
	bilgi_kaydir.custom_minimum_size.y = min(ic.size.y if ic.size.y > 0 else ic.get_combined_minimum_size().y, en)
	bilgi_panel.offset_left = 0; bilgi_panel.offset_right = 0; bilgi_panel.offset_bottom = 0
	bilgi_panel.offset_top = bilgi_panel.offset_bottom - bilgi_panel.get_combined_minimum_size().y
var _dokunma_bas := Vector2.ZERO
var _surukledi := false
func dokunma_sec(ekran: Vector2):
	if sahne_dokundu(ekran): return
	if dere_ciz.is_empty() and hayalet == null:
		var kk = koylu_bul(ekran)
		if kk != null: ses("tik"); koylu_karti(kk); return
	# kameradan ışın → zemin (y=0) → karo → bina
	var o := kamera.project_ray_origin(ekran); var d := kamera.project_ray_normal(ekran)
	if abs(d.y) < 1e-4: return
	var t := -o.y / d.y; if t < 0: return
	var p := o + d * t
	var x := int(floor(p.x + YARI)); var z := int(floor(p.z + YARI))
	if not dere_ciz.is_empty(): dere_nokta(x, z); return
	if hayalet: var bx: int = BOY.get(secili_tip, 1); hayalet_tasi(Vector2i(x - (bx - 1) / 2, z - (bx - 1) / 2)); return
	var b = karo_bina.get(z * WN + x)
	if b == null: b = ek_bul(x, z, "lamba")
	if b == null: b = ek_bul(x, z, "cit")
	if b != null: bina_dokun(b); return
	bilgi_panel.visible = false
	if x < 0 or z < 0 or x >= WN or z >= WN: return
	var i := z * WN + x; var tt := int(arazi_t[i])
	if tt == 2 or tt == 3: kesim_isaretle(i)
	elif tt == 5: bildir("⛰️ Dağlık arazi. Buraya bina yapılamaz.")
	elif tt == 4: bildir("🏞️ Dere. Kenarına balıkçı kulübesi kurabilirsin.")

# --- ağaç kesme / kaya kırma: web kesimIsaretle + oduncuAdim (KESIM_SURE 30 sn, ağaç devrilir, kütük kalır, yük taşınır)
var agac_rezerve := {}
func kesim_isaretle(i: int):
	if not kayit_v.get("kesim") is Dictionary: kayit_v["kesim"] = {}
	var ks: Dictionary = kayit_v["kesim"]; var k := str(i)
	var kaya := int(arazi_t[i]) == 3
	if ks.has(k):
		ks.erase(k); bildir("Kaya kırma iptal edildi." if kaya else "Kesim iptal edildi."); kayit_yaz_koy(); isaret_ciz(); return
	ks[k] = 1
	bildir("⛏️ Kaya işaretlendi. Boştaki köylüler gelip kıracak (30 sn)." if kaya else ("🪓 Ağaç işaretlendi. Boştaki köylüler gelip kesecek (30 sn)." if koyluler.size() > 0 else "🪓 Ağaç işaretlendi. Kesmek için köylü lazım: ev yap."))
	kayit_yaz_koy(); isaret_ciz()
func karo_poz(i: int) -> Vector3: return Vector3(i % WN + 0.5 - YARI, 0, i / WN + 0.5 - YARI)
func isaretli_bul(p0: Vector3) -> int:
	var en := -1; var en_d := 1e9
	var ks: Dictionary = kayit_v.get("kesim", {}) if kayit_v.get("kesim") is Dictionary else {}
	for k in ks.keys():
		var i := int(k)
		if not int(arazi_t[i]) in [2, 3] or karo_bina.has(i): ks.erase(k); continue
		if agac_rezerve.has(i): continue
		var d := (karo_pos2(i) - Vector2(p0.x, p0.z)).length_squared()
		if d < en_d: en_d = d; en = i
	return en
func karo_pos2(i: int) -> Vector2: return Vector2(i % WN + 0.5 - YARI, i / WN + 0.5 - YARI)
var _isaret_kok: Node3D
func isaret_ciz():
	# işaretli ağaç/kayanın üstünde küçük sarı kurdele
	if _isaret_kok: _isaret_kok.queue_free()
	_isaret_kok = Node3D.new(); add_child(_isaret_kok)
	var mt := StandardMaterial3D.new(); mt.albedo_color = Color.html("#f2c14e"); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	for k in (kayit_v.get("kesim", {}) as Dictionary).keys():
		var mi := MeshInstance3D.new(); var m := SphereMesh.new(); m.radius = 0.06; m.height = 0.12; mi.mesh = m; mi.material_override = mt
		mi.position = karo_poz(int(k)) + Vector3(0, 0.95 if int(arazi_t[int(k)]) == 2 else 0.4, 0); _isaret_kok.add_child(mi)
var _balta_mt: Array = []
func balta_yap() -> Node3D:
	if _balta_mt.is_empty():
		var a := StandardMaterial3D.new(); a.albedo_color = Color.html("#7a5532"); var b := StandardMaterial3D.new(); b.albedo_color = Color.html("#8f9aa3"); b.metallic = 0.3; _balta_mt = [a, b]
	var n := Node3D.new(); n.position = Vector3(0, -0.11, 0.02); n.rotation.x = 1.2
	var s1 := MeshInstance3D.new(); var m1 := BoxMesh.new(); m1.size = Vector3(0.012, 0.012, 0.15); s1.mesh = m1; s1.material_override = _balta_mt[0]; s1.position.z = 0.05; n.add_child(s1)
	var s2 := MeshInstance3D.new(); var m2 := BoxMesh.new(); m2.size = Vector3(0.008, 0.04, 0.035); s2.mesh = m2; s2.material_override = _balta_mt[1]; s2.position = Vector3(0, 0.02, 0.12); n.add_child(s2)
	n.visible = false; return n
func oduncu_ata():
	# boştaki (inşaatta olmayan, işi olmayan) köylüler işaretli ağaçlara gider — web: k.is olmayanlar
	var sinir := koyluler.size(); var aktif := koyluler.filter(func(k): return k.get("od") != null).size()
	for k in koyluler:
		if aktif >= sinir: return
		if k.get("insaB") != null or k.get("od") != null or k.get("isB") != null: continue
		var i := isaretli_bul(k.gr.position)
		if i < 0: return
		agac_rezerve[i] = true; k["od"] = "git"; k["agac"] = i; aktif += 1
		var p := karo_poz(i); var yon: Vector3 = k.gr.position - p; yon.y = 0
		yon = yon.normalized() if yon.length() > 0.01 else Vector3.FORWARD
		k["odHedef"] = p + yon * 0.4
func oduncu_birak(k: Dictionary):
	if k.get("agac") != null: agac_rezerve.erase(int(k["agac"]))
	k.erase("od"); k.erase("agac"); k["ust"].rotation.x = 0
	if k.has("balta"): k.balta.visible = false
	if k.has("yuk"): k.yuk.visible = false
func agac_bul(b: Dictionary, r := 7) -> int:
	var en := -1; var en_d := 1e9
	for z in range(int(b["z"]) - r, int(b["z"]) + r + 1):
		for x in range(int(b["x"]) - r, int(b["x"]) + r + 1):
			if x < 0 or z < 0 or x >= WN or z >= WN: continue
			var i := z * WN + x
			if int(arazi_t[i]) != 2 or karo_bina.has(i) or agac_rezerve.has(i) or not karo_acik(i): continue
			var d: float = pow(x - int(b["x"]), 2) + pow(z - int(b["z"]), 2) + randf() * 2
			if d < en_d: en_d = d; en = i
	return en
func oduncu_adim(k: Dictionary, dt: float, b = null):
	var gr: Node3D = k.gr
	if b != null and k.get("od") == null: k["od"] = "bos"
	if not k.has("balta"):
		k["balta"] = balta_yap(); k.kR.add_child(k.balta)
		var y := MeshInstance3D.new(); var bm := BoxMesh.new(); bm.size = Vector3(0.12, 0.05, 0.05); y.mesh = bm; y.position = Vector3(0, 0.29, -0.04); y.visible = false; k.ust.add_child(y); k["yuk"] = y
	var yuru := func(h: Vector3, hiz: float) -> bool:
		var f: Vector3 = h - gr.position; f.y = 0
		if f.length() < 0.04: return true
		gr.position += f.normalized() * min(f.length(), hiz * dt); gr.rotation.y = lerp_angle(gr.rotation.y, atan2(f.x, f.z), dt * 8)
		k.faz += dt * 9.0; var sl := sin(k.faz) * 0.5
		k.bL.rotation.x = sl; k.bR.rotation.x = -sl; k.kL.rotation.x = -sl * 0.8; k.kR.rotation.x = sl * 0.8
		return false
	var od: String = k.od
	if od == "bos":
		var kp := kapi_poz(b); var i := isaretli_bul(kp)
		if i < 0: i = agac_bul(b)
		if i < 0:
			k.balta.visible = false
			if yuru.call(kp, 0.4):
				for u in [k.bL, k.bR, k.kL, k.kR]: u.rotation.x = lerp(u.rotation.x, 0.0, dt * 6)
			return
		agac_rezerve[i] = true; k["agac"] = i; k["od"] = "git"
		var p := karo_poz(i); var yon: Vector3 = kp - p; yon.y = 0
		yon = yon.normalized() if yon.length() > 0.01 else Vector3.FORWARD
		k["odHedef"] = p + yon * 0.4
		return
	if od == "git":
		k.balta.visible = true
		if not int(arazi_t[int(k.agac)]) in [2, 3]:
			if b != null: agac_rezerve.erase(int(k.agac)); k.erase("agac"); k["od"] = "bos"
			else: oduncu_birak(k)
			return
		if yuru.call(k.odHedef, 0.5):
			var p := karo_poz(int(k.agac)); gr.rotation.y = atan2(p.x - gr.position.x, p.z - gr.position.z); k["od"] = "kes"; k["kfaz"] = 0.0
	elif od == "kes":
		var i := int(k.agac); var key := str(i)
		if not kayit_v.get("kesimSure") is Dictionary: kayit_v["kesimSure"] = {}
		var ks: Dictionary = kayit_v["kesimSure"]; ks[key] = float(ks.get(key, 0)) + dt
		k["kfaz"] = float(k.kfaz) + dt * 7; var sal := sin(float(k.kfaz))
		k["vurus"] = float(k.get("vurus", 0.3)) - dt
		if float(k.vurus) <= 0:
			k["vurus"] = TAU / 7
			if Vector2(gr.position.x - hedef.x, gr.position.z - hedef.z).length() < 7 and mesafe < 20: ses("tas" if int(arazi_t[i]) == 3 else "balta")
		k.kR.rotation.x = -2.5 * sal if sal > 0 else -0.4 - sal * 0.2; k.kL.rotation.x = k.kR.rotation.x * 0.85
		k.bL.rotation.x = 0.0; k.bR.rotation.x = 0.0
		if not int(arazi_t[i]) in [2, 3]:
			if b != null: agac_rezerve.erase(i); k.erase("agac"); k["od"] = "bos"
			else: oduncu_birak(k)
			return
		if float(ks[key]) >= KESIM_SURE:
			k["yukTip"] = "tas" if int(arazi_t[i]) == 3 else "odun"
			if int(arazi_t[i]) == 2:
				agac_devir(i, gr.rotation.y)
				if not kayit_v.get("k") is Dictionary: kayit_v["k"] = {}
				kayit_v["k"][key] = {"d": "kutuk", "z": simdi_ms()}
			arazi_t[i] = 1; ks.erase(key)
			if kayit_v.get("kesim") is Dictionary: kayit_v["kesim"].erase(key)
			agac_rezerve.erase(i); k.erase("agac"); k["od"] = "tasi"; k.balta.visible = false; k.yuk.visible = true
			k.yuk.material_override = _balta_mt[0] if k.yukTip == "odun" else malz_yap("a7a298")
			orman_yenile(); kutuk_ciz(); isaret_ciz(); kayit_yaz_koy()
			# en yakın yola taşır
			var en := int(k.karo); var d := 1e9
			for j in _yol_komsu:
				var dd: float = (karo_poz(j) - gr.position).length_squared()
				if dd < d: d = dd; en = j
			k.karo = en; k["odHedef"] = karo_poz(en)
			if b != null:
				k["odHedef"] = kapi_poz(b)
				if k.yukTip == "odun":
					for q in kayit_v["b"]:
						if q["tip"] == "keresteci" and q.get("insa") == null: k["odHedef"] = kapi_poz(q); break
	elif od == "tasi":
		if yuru.call(k.odHedef, 0.55):
			var r: String = k.yukTip; var n := 10 if r == "tas" else (12 + 3 * int(b.get("lv", 1)) if b != null else 12)
			kayit_v["res"][r] = float(kayit_v["res"].get(r, 0)) + n
			bildir("+%d %s" % [n, "taş" if r == "tas" else "odun"]); ust_guncelle(); kayit_yaz_koy()
			k.hedef = gr.position
			if b != null: k["od"] = "bos"; k.yuk.visible = false
			else: oduncu_birak(k)
var _kutuk_kok: Node3D
var _fmt: StandardMaterial3D
func _fidan_mt() -> StandardMaterial3D:
	if _fmt == null: _fmt = StandardMaterial3D.new(); _fmt.albedo_color = Color.html("#4f7a2e")
	return _fmt
func kutuk_ciz():
	# kesilen ağaçların kütükleri; 90 sn sonra çürür (web S.k)
	if _kutuk_kok: _kutuk_kok.queue_free()
	_kutuk_kok = Node3D.new(); add_child(_kutuk_kok)
	var kk = kayit_v.get("k")
	if not kk is Dictionary: return
	var mt := malz_yap("8a7660")
	for key in kk.keys():
		var e: Dictionary = kk[key]
		var i := int(key)
		if e.get("d") == "fidan":
			var sc: float = 0.7 + min(1.0, (simdi_ms() - float(e.get("z", 0))) / 150000.0) * 0.8
			for q in 2:
				var fm := MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 0.0; cm.bottom_radius = 0.035 * sc; cm.height = 0.12 * sc; fm.mesh = cm; fm.material_override = _fidan_mt()
				fm.position = karo_poz(i) + Vector3((rnd(i, 10 + q) - 0.5) * 0.5, 0.06 * sc, (rnd(i, 20 + q) - 0.5) * 0.5); _kutuk_kok.add_child(fm)
			continue
		if e.get("d") != "kutuk": continue
		for q in 2:
			var mi := MeshInstance3D.new(); mi.mesh = sil_m(0.075 * 0.3, 0.09 * 0.3, 0.12 * 0.3, 9); mi.material_override = mt
			mi.position = karo_poz(i) + Vector3((rnd(i, 31 + q) - 0.5) * 0.4, 0.018, (rnd(i, 41 + q) - 0.5) * 0.4); _kutuk_kok.add_child(mi)
# web yokkenGecen: kapalıyken geçen süre (en çok 4 saat) odun/taş olarak eklenir
var _yokken := -1.0
var _rapor := 0
func isci_rapor():
	if not "--isci" in OS.get_cmdline_user_args(): return
	_rapor += 1
	if _rapor % 10 != 0: return
	var say := {}
	for k in koyluler:
		var t: String = (k["isB"]["tip"] if k.get("isB") != null else "-") + ":" + str(k.get("od", k.get("isD", "")))
		say[t] = int(say.get(t, 0)) + 1
	print("ISCI n=", koyluler.size(), " ", say, " odun=", int(kayit_v["res"]["odun"]), " tas=", int(kayit_v["res"]["tas"]))
func yokken_gecen():
	if _yokken < 30: return
	var once := [float(kayit_v["res"].get("odun", 0)), float(kayit_v["res"].get("tas", 0))]
	var t: float = min(4 * 3600.0, _yokken); _yokken = -1.0
	while t > 0:
		var a: float = min(10.0, t); pasif_adim(a, true); t -= a
	hesapla()
	var fo := int(float(kayit_v["res"]["odun"]) - once[0]); var ft := int(float(kayit_v["res"]["tas"]) - once[1])
	var l := []
	if fo > 0: l.append("+%d odun" % fo)
	if ft > 0: l.append("+%d taş" % ft)
	if not l.is_empty(): bildir("Sen yokken: " + ", ".join(l))
func kiyi_yer_bul() -> int:
	# web kiyiYerBul: kütük çürüyünce fidan köyden uzak, deniz kıyısında biter
	for d in 120:
		var j := randi() % (WN * WN)
		if int(arazi_t[j]) != 1 or karo_bina.has(j) or not karo_acik(j) or koy_yakin(j): continue
		if kayit_v.get("k") is Dictionary and kayit_v["k"].has(str(j)): continue
		var x := j % WN; var z := j / WN; var kiyi := false
		for a in range(-3, 4):
			for c in range(-3, 4):
				var xx := x + a; var zz := z + c
				if xx < 0 or zz < 0 or xx >= WN or zz >= WN or int(arazi_t[zz * WN + xx]) == 0: kiyi = true; break
			if kiyi: break
		if not kiyi: continue
		var yakin := false
		for b in kayit_v["b"]:
			if abs(int(b["x"]) - x) <= 6 and abs(int(b["z"]) - z) <= 6: yakin = true; break
		if not yakin: return j
	return -1
func koy_yakin(i: int) -> bool:
	var x := i % WN; var z := i / WN
	for b in kayit_v["b"]:
		if not b["tip"] in ["yol", "asfalt", "lamba"] and abs(int(b["x"]) - x) <= 7 and abs(int(b["z"]) - z) <= 7: return true
	return false
var agac_cikti := false
func kutuk_adim():
	var kk = kayit_v.get("k")
	if not kk is Dictionary: return
	var t := simdi_ms(); var degisti := false
	for key in kk.keys():
		var e: Dictionary = kk[key]; var i := int(key)
		if karo_bina.has(i): kk.erase(key); degisti = true; continue
		if e.get("d") == "kutuk" and t - float(e.get("z", 0)) > 90000:
			kk.erase(key); degisti = true
			var j := kiyi_yer_bul()
			if j >= 0: kk[str(j)] = {"d": "fidan", "z": t}
		elif e.get("d") == "fidan" and t - float(e.get("z", 0)) > 150000:
			kk.erase(key); degisti = true; arazi_t[i] = 2; agac_cikti = true
	if agac_cikti: orman_yenile(); agac_cikti = false
	if degisti: kutuk_ciz(); kayit_yaz_koy()

func kamera_guncelle():
	# web oyunundaki kamera: yakında alçak, uzakta dik bakış
	var t: float = clamp((mesafe - 5.0) / 30.0, 0.0, 1.0)
	var pitch: float = 0.62 + t * 0.42
	var cp := cos(pitch)
	kamera.position = Vector3(hedef.x + mesafe * cp * sin(aci_y), mesafe * sin(pitch), hedef.z + mesafe * cp * cos(aci_y))
	kamera.look_at(hedef, Vector3.UP)

func _unhandled_input(o):
	if o is InputEventScreenTouch:
		if o.pressed:
			dokunuslar[o.index] = o.position
			if dokunuslar.size() == 1: _dokunma_bas = o.position; _surukledi = false
		else:
			dokunuslar.erase(o.index)
			if dokunuslar.is_empty() and not _surukledi and o.position.distance_to(_dokunma_bas) < 20: dokunma_sec(o.position)
	elif o is InputEventScreenDrag:
		if o.position.distance_to(_dokunma_bas) > 20: _surukledi = true; takip_k = null; _kam_kay = null
		var eski: Vector2 = dokunuslar.get(o.index, o.position)
		if dokunuslar.size() >= 2:
			var ks := dokunuslar.keys(); var diger: Vector2 = dokunuslar[ks[0] if ks[0] != o.index else ks[1]]
			var d0: float = eski.distance_to(diger); var d1: float = o.position.distance_to(diger)
			if d0 > 1: mesafe = clamp(mesafe * d0 / max(d1, 1.0), 5.0, 40.0)
		else:
			var r: Vector2 = o.relative * mesafe * 0.0016
			var sag := Vector3(cos(aci_y), 0, -sin(aci_y)); var ileri := Vector3(-sin(aci_y), 0, -cos(aci_y))
			hedef -= sag * r.x - ileri * r.y * -1.0
			hedef.x = clamp(hedef.x, 0, N); hedef.z = clamp(hedef.z, 0, N)
		dokunuslar[o.index] = o.position
		kamera_guncelle()
	elif o is InputEventMouseButton and o.pressed:
		if o.button_index == MOUSE_BUTTON_WHEEL_UP: mesafe = max(5.0, mesafe * 0.9); kamera_guncelle()
		elif o.button_index == MOUSE_BUTTON_WHEEL_DOWN: mesafe = min(32.0, mesafe * 1.1); kamera_guncelle()

func hale_kur():
	# geceleri lambaların altındaki sıcak ışık halkası (web lambaZemin gibi)
	if lamba_yer.is_empty(): return
	var gr := Gradient.new(); gr.set_color(0, Color(1, 0.78, 0.45, 0.9)); gr.set_color(1, Color(1, 0.7, 0.4, 0.0))
	var tx := GradientTexture2D.new(); tx.gradient = gr; tx.fill = GradientTexture2D.FILL_RADIAL; tx.fill_from = Vector2(0.5, 0.5); tx.fill_to = Vector2(1.0, 0.5); tx.width = 64; tx.height = 64
	var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mt.blend_mode = BaseMaterial3D.BLEND_MODE_ADD; mt.albedo_texture = tx; mt.no_depth_test = false
	var q := QuadMesh.new(); q.size = Vector2(1.3, 1.3); q.orientation = PlaneMesh.FACE_Y; q.material = mt
	var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = q; mm.instance_count = lamba_yer.size()
	for i in lamba_yer.size(): mm.set_instance_transform(i, Transform3D(Basis(), lamba_yer[i] + Vector3(0, 0.03, 0)))
	lamba_hale = MultiMeshInstance3D.new(); lamba_hale.multimesh = mm; lamba_hale.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(lamba_hale)

func oyun_saati() -> float:
	# web gunAn ile aynı: gerçek saate bağlı, gündüz daha uzun sürer
	if saat_arg >= 0: return saat_arg
	var p := fmod(Time.get_unix_time_from_system() + _ileri + 9 * SAAT_SN, GUN_SN) / GUN_SN
	var h := 6 + 14 * p / GUNDUZ_PAY if p < GUNDUZ_PAY else 20 + 10 * (p - GUNDUZ_PAY) / (1 - GUNDUZ_PAY)
	return fmod(h, 24.0)

func gun_isigi():
	if gunes == null: return
	var h := oyun_saati()
	var gnd: float = clamp(sin((h - 5.5) / 15.0 * PI), 0.0, 1.0)   # 5.5 doğuş, 20.5 batış
	var gece := 1.0 - smoothstep(0.0, 0.25, gnd)
	# güneşin yönü web gunIsikAdim ile aynı: 5'te doğar, 20.5'te batar; gece ay ışığı AY_YON'dan
	var fw := (h - 5.0) / 15.5; var yuk_h := sin(PI * fw)
	var gun_w: float = smoothstep(-0.18, 0.22, yuk_h) if (h > 2.5 and h < 22.5) else 0.0
	var az := PI * (0.15 + fw * 0.7)
	var yon := Vector3(cos(az) * 0.9, 0.12 + max(0.0, yuk_h) * 0.9, sin(az) * 0.55).normalized() if gun_w > 0.02 else Vector3(-10, 14, -6).normalized()
	gunes.basis = Basis.looking_at(-yon, Vector3.UP)
	gunes.light_energy = 0.55 * smoothstep(0.0, 0.3, gnd) + 0.36 * gece  # gece mavi ay ışığı, gölgeli
	# web gunIsikAdim: şafak/akşam kızıllığı yalnız güneş ufka çok yakınken (yuk≈0.12), akşam 19'da ışık hâlâ beyaza yakın
	var yuk_w: float = max(0.0, sin(PI * (h - 5.0) / 15.5)); var safak: float = max(0.0, 1.0 - abs(yuk_w - 0.12) * 5.0) * (1.0 - gece)
	gunes.light_color = Color.html("#ffe6c4").lerp(Color.html("#ffb070"), safak).lerp(Color.html("#8798bd"), gece)
	ortam_e.background_color = Color.html("#d3e1e6").lerp(Color.html("#e8a066"), safak * 0.6).lerp(Color.html("#0c1424"), gece)
	ortam_e.fog_light_color = ortam_e.background_color
	ortam_e.ambient_light_color = Color.html("#a9ad9f").lerp(Color.html("#4c5874"), gece)
	# web'de güneş alçaldıkça sahne belirgin kararır (akşam 19'da öğlenin ~%68'i): ortam ışığı da alçak güneşte kısılır
	var alcak: float = (1.0 - smoothstep(0.15, 0.6, yuk_w)) * (1.0 - gece)
	ortam_e.ambient_light_energy = (0.44 + 0.02 * gece) * (1.0 - 0.8 * alcak)
	# web'deki gibi gece renkler solar, mavimsi ay ışığı (yeşiller parlamasın)
	ortam_e.adjustment_saturation = lerp(1.3, 0.85, gece); ortam_e.adjustment_brightness = lerp(0.92, 0.92, gece)
	if lamba_hale: lamba_hale.visible = gece > 0.1
	lamba_isik_adim(gece)
	# geceleri pencereler ve sokak lambaları yanar
	for hx in ["26343a", "ffd98a"]:
		if _malz.has(hx):
			var m: StandardMaterial3D = _malz[hx]
			m.emission_enabled = gece > 0.05; m.emission = Color.html("#ffc86a"); m.emission_energy_multiplier = gece * (2.5 if hx == "ffd98a" else 1.2)

var _isik_say := 0.0
var _perf := "--perf" in OS.get_cmdline_user_args()
var _yk := {}
var _perf_yuk := "--yukolc" in OS.get_cmdline_user_args()
var _perf_t := {}
var _perf_n := 0
var lamba_yer := []
var lamba_hale: MultiMeshInstance3D
var _tak := "--takilma" in OS.get_cmdline_user_args()
var _tak_l := []
func _process(dt):
	if _tak:
		var _p0 := Time.get_ticks_usec(); var tik: bool = _isik_say - dt <= 0
		_process_ic(dt)
		var ms: float = (Time.get_ticks_usec() - _p0) / 1000.0
		if Engine.get_process_frames() > 60: _tak_l.append([ms, tik])
		if Engine.get_process_frames() == 1250:
			var tikli := _tak_l.filter(func(x): return x[1]); var tiksiz := _tak_l.filter(func(x): return not x[1])
			print("TAKILMA kare ", _tak_l.size(), " 16ms+ ", _tak_l.filter(func(x): return x[0] > 16).size(), " tikli ", tikli.size(), " tikli_max ", tikli.map(func(x): return x[0]).max() if not tikli.is_empty() else 0, " tikli_ort ", (tikli.reduce(func(a, x): return a + x[0], 0.0) / max(1, tikli.size())), " tiksiz_max ", tiksiz.map(func(x): return x[0]).max(), " tiksiz_ort ", tiksiz.reduce(func(a, x): return a + x[0], 0.0) / max(1, tiksiz.size()), " tiksiz16+ ", tiksiz.filter(func(x): return x[0] > 16).size())
		return
	_process_ic(dt)
func _process_ic(dt):
	kalite_adim(dt)
	if _hizli > 1.0:
		_ileri += dt * (_hizli - 1.0)
		if Engine.get_process_frames() % 600 == 0 and not kayit_v.is_empty():
			print("UZUN kare %d gun %.2f dugum %d nesne %d bellek %.0fMB kayit %dKB bina %d nufus %d baloncuk %d ucan %d" % [Engine.get_process_frames(), gun_kesir(), Performance.get_monitor(Performance.OBJECT_NODE_COUNT), Performance.get_monitor(Performance.OBJECT_COUNT), Performance.get_monitor(Performance.MEMORY_STATIC) / 1048576.0, JSON.stringify(kayit_v).length() / 1024, kayit_v["b"].size(), (kayit_v.get("nufus", []) as Array).size(), _balonlar.size() + _kumeler.size(), _ucanlar.size()])
			if "--bellek" in OS.get_cmdline_user_args():
				var d := {"kaynak": Performance.get_monitor(Performance.OBJECT_RESOURCE_COUNT), "yetim": Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT), "vbel": Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED) / 1048576.0}
				for k in ["_ekin", "dokunuslar", "_pc", "_pm_dizi", "_binek_s", "_at_mat", "_dolu", "ev_hayat", "parca_kirli_l", "ekin_p_kirli", "_alet", "yaprak_mt", "_birlesik", "_onbellek", "_malz", "_dis_ornek", "_doku", "_duz", "tarla_kap", "tarla_as", "_oto_sira", "durum", "_ev_kb", "gelen_k", "_meydan_c", "_sofra_mt", "_cz_rota", "_ses_tampon", "rehber_sus", "agac_rezerve", "_yk", "_izin_m", "_olta_mt", "_model_var", "insa_isci", "bicerler", "sandallar", "_bah_map", "devrilen", "camasirlar", "nakliye_is", "_ti_grup", "lamba_isiklar", "saticilar", "kepenkler", "leylekler"]:
					var v = get(k)
					if v is Dictionary or v is Array: d[k] = v.size()
				print("BELLEK ", d)
				var say := {}
				for c in get_children():
					var key := c.get_class() + ":" + str(c.name).left(12).rstrip("0123456789@")
					var n: int = c.get_child_count()
					var e: Array = say.get(key, [0, 0]); e[0] += 1; e[1] += n; say[key] = e
				print("COCUK ", say)
				var alt := {}
				for c in get_children(): alt[str(c.get_instance_id())] = [str(c.name), c.get_child_count(), c.find_children("*", "", true, false).size()]
				print("ALT ", JSON.stringify(alt))
	if _kam_kay != null:
		# web kamGuncelle: hedefe yumuşak kayma (k = 1 - 0,0001^dt)
		hedef = hedef.lerp(_kam_kay, 1.0 - pow(0.0001, dt)); kamera_guncelle()
		if hedef.distance_to(_kam_kay) < 0.01: _kam_kay = null
	_halka_guncelle()
	if takip_k != null:
		if is_instance_valid(takip_k.get("gr")) and takip_k.gr.visible: hedef = hedef.lerp(Vector3(takip_k.gr.position.x, 0, takip_k.gr.position.z), min(1.0, dt * 4)); kamera_guncelle()
		elif not is_instance_valid(takip_k.get("gr")): takip_k = null
	_isik_say -= dt
	if _tik_asama > 0 and not kayit_v.is_empty():
		_tik_devam()
		# kare hızı düşükse (dt ≥ 0,2 sn) saniyelik işlerin kalanı aynı karede biter: web setInterval gibi saniyede bir iş kaçmaz (otomatik toplama vb.)
		while dt >= 0.2 and _tik_asama > 0: _tik_devam()
	elif _isik_say <= 0:
		var tk0 := Time.get_ticks_usec()
		_tik_ic()
		if _perf: _perf_t["tik1sn"] = float(_perf_t.get("tik1sn", 0)) + (Time.get_ticks_usec() - tk0) * 1.0
	_process_devam(dt)
	balon_konum()
	lod_adim(dt)
	_ucan_adim(dt)
func _tik_olc():
	var l := [["isik", gun_isigi], ["saat", saat_guncelle], ["koylu_ayarla", koylu_ayarla], ["yokken", yokken_gecen], ["isci_rapor", isci_rapor], ["dayi", dayi_adim], ["kazanc", koylu_kazanc.bind(1.0)],
		["cocuk_ayarla", cocuk_ayarla], ["kahve", kahve_hamam_sirasi], ["meydan", meydan_sirasi], ["traktor_park", traktor_park_adim], ["olay", olay_adim], ["gazete", gazete_adim], ["kayip", kayip_hayvan_adim],
		["tarlaci_yenile", tarlaci_yenile], ["insaatci", insaatci_ata], ["oduncu_ata", oduncu_ata], ["kutuk", kutuk_adim], ["mevsim", mevsim_adim], ["rehber", rehber_guncelle], ["insa", insa_adim.bind(1.0)],
		["cubuk", cubuk_guncelle], ["siparis", siparis_adim], ["pasif", pasif_adim.bind(1.0)], ["ust", ust_guncelle], ["halk", halk_adim], ["olum", olum_kontrol], ["asker", asker_dugun_adim], ["secim", secim_adim], ["etkinlik", etkinlik_adim], ["oto_topla", oto_topla], ["X_hesapla", hesapla], ["X_otouretim", oto_uretim], ["X_memnun", memnuniyet], ["X_rehberaday", rehber_adaylar], ["X_bina_var", bina_var.bind("belediye")], ["X_enerji", enerji_geliri]]
	for x in l:
		var t0 := Time.get_ticks_usec(); (x[1] as Callable).call(); _perf_t["T_" + x[0]] = float(_perf_t.get("T_" + x[0], 0)) + (Time.get_ticks_usec() - t0)
	var t1 := Time.get_ticks_usec()
	for b in kayit_v["b"]:
		if b["tip"] == "tarla" and b.get("ekin") is Dictionary: ekin_yenile(b)
	_perf_t["T_ekin"] = float(_perf_t.get("T_ekin", 0)) + (Time.get_ticks_usec() - t1)
	var t2 := Time.get_ticks_usec()
	_atcilik_var = bina_var("atcilik"); _benzinlik_var = bina_var("benzinlik")
	_perf_t["T_binavar"] = float(_perf_t.get("T_binavar", 0)) + (Time.get_ticks_usec() - t2)
	_isik_say = 1.0; _halk_say += 1
func _sahne_dok():
	var say := {}
	for c in get_children():
		var ad: String = c.get_class()
		if c is Node3D:
			var n: int = c.find_children("*", "MeshInstance3D", true, false).size() + (1 if c is MeshInstance3D else 0)
			var key := ad + ":" + str(c.name).left(10).rstrip("0123456789@")
			if bina_dugum_kok_mu(c): key = "BINA"
			var e: Array = say.get(key, [0, 0]); e[0] += 1; e[1] += n; say[key] = e
	var l: Array = say.keys(); l.sort_custom(func(x, y): return say[x][1] > say[y][1])
	for k in l.slice(0, 15): print("DOK ", k, " ", say[k])
	var mc := func(arr: Array) -> int:
		var n := 0
		for x in arr:
			var g = x.gr if x is Dictionary and x.has("gr") else (x.d if x is Dictionary and x.has("d") else x)
			if g is Node: n += g.find_children("*", "MeshInstance3D", true, false).size()
		return n
	print("DOK2 koylu ", mc.call(koyluler), " tarlaci ", mc.call(tarlacilar), " hayvan ", mc.call(hayvanlar), " cocuk ", mc.call(cocuklar), " ahirat ", mc.call(ahir_atlari), " parktr ", mc.call(park_tr.values()), " tarla_kap ", mc.call(tarla_kap.values()))
var _bina_koklar := {}
func bina_dugum_kok_mu(c: Node) -> bool:
	if _bina_koklar.is_empty():
		for d in bina_dugum.values(): _bina_koklar[d.kok] = true
	return _bina_koklar.has(c)
var _tt_b = null
var _tt_v := 0
func _parca_vsay(k) -> int:
	var pm = parca_mi.get(k); if pm == null or not is_instance_valid(pm): return 0
	var n := 0
	for i in pm.mesh.get_surface_count(): n += pm.mesh.surface_get_array_len(i)
	return n
func _tik_ic():
	if "--toplutest" in OS.get_cmdline_user_args():
		if _halk_say == 3:
			for b in kayit_v["b"]:
				if b["tip"] == "ev" and b.get("insa") == null: _tt_b = b; break
			var k = bina_parca[int(_tt_b["id"])]; _tt_v = _parca_vsay(k)
			print("TT once v=", _tt_v, " gizli=", not bina_dugum[int(_tt_b["id"])].s.visible); bina_dondur(_tt_b)
		elif _halk_say == 5:
			var k = bina_parca[int(_tt_b["id"])]; print("TT dondu v=", _parca_vsay(k), " kirli=", parca_kirli_l.size()); _tt_v = _parca_vsay(k); bina_yik(_tt_b)
		elif _halk_say == 7:
			var k := Vector2i(int(_tt_b["x"]) >> 3, int(_tt_b["z"]) >> 3); print("TT yikildi v=", _parca_vsay(k), " once ", _tt_v)
	if "--dok" in OS.get_cmdline_user_args() and _halk_say == 4: _sahne_dok()
	for a_ in OS.get_cmdline_user_args():
		if a_.begins_with("--gizle="):
			var g := a_.substr(8)
			if g == "hayvan": for h in hayvanlar: h.d.visible = false
			if g == "golge": gunes.shadow_enabled = false
			var kapat := func(l: Array):
				for x in l:
					var n = x.gr if x is Dictionary and x.has("gr") else (x.d if x is Dictionary and x.has("d") else x)
					if n is Node:
						for m in n.find_children("*", "GeometryInstance3D", true, false): m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			if g == "hayvangolge": kapat.call(hayvanlar)
			if g == "insangolge": kapat.call(koyluler); kapat.call(tarlacilar)
			if g == "ormangolge" and orman_kok: kapat.call([orman_kok])
			if g == "binadisigolge" or g == "binagolge":
				var bk := {}
				for d in bina_dugum.values(): bk[d.kok] = true
				for c in get_children():
					if c is Node3D and (bk.has(c) == (g == "binagolge")):
						for m in c.find_children("*", "GeometryInstance3D", true, false): m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			if g == "bina": for d in bina_dugum.values(): d.kok.visible = false
			if g == "ekin": for d in tarla_kap.values(): d.visible = false
			if g == "insan":
				for k in koyluler: k.gr.visible = false
				for k in tarlacilar: k.gr.visible = false
	if "--perftik" in OS.get_cmdline_user_args(): _tik_olc(); return
	if true:
		gun_isigi(); _isik_say = 1.0; saat_guncelle(); _say_k = []  # bina sayımı saniyede bir yeniden (güvenlik)
		if not kayit_v.is_empty():
			koylu_ayarla(); yokken_gecen(); isci_rapor(); dayi_adim(); koylu_kazanc(1.0); _atcilik_var = bina_var("atcilik"); _atcilik_b = null
			for b_ in kayit_v["b"]:
				if b_["tip"] == "atcilik" and b_.get("insa") == null: _atcilik_b = b_; break
			_cami_b = null; _hayir_b = null; _lojman_b = null
			for b_ in kayit_v["b"]:
				if b_.get("insa") != null: continue
				if b_["tip"] == "cami" and _cami_b == null: _cami_b = b_
				elif b_["tip"] == "hayiryeri" and _hayir_b == null: _hayir_b = b_
				elif b_["tip"] == "lojman" and _lojman_b == null: _lojman_b = b_
			cocuk_ayarla(); kahve_hamam_sirasi(); meydan_sirasi()
			if "--hayattest" in OS.get_cmdline_user_args() and _halk_say % 10 == 0: print("HAYAT sec ", _hs_say, " bos ", koyluler.filter(func(k): return k.get("isB") == null).size(), " ev ", ev_hayat.size(), " sepet ", koyluler.filter(func(k): return k.get("hayat") is Dictionary and k.hayat.tur == "sepet").size(), " kopek ", koyluler.filter(func(k): return k.get("hayat") is Dictionary and k.hayat.tur == "kopek" and k.hayat.get("vardi", false)).size(), " guv ", koyluler.filter(func(k): return k.get("hayat") is Dictionary and k.hayat.tur == "guv" and k.hayat.get("terasta", false)).size())
			if "--kahvetest" in OS.get_cmdline_user_args() and _halk_say % 10 == 0: print("KAHVE sira ", _kahve_sira.size(), " oturan ", koyluler.filter(func(k): return k.get("kahvede", false)).size(), " hamam ", _hamam_sira.size(), " icerde ", koyluler.filter(func(k): return k.get("hamamda", false) and not k.gr.visible).size())
			if "--cocuktest" in OS.get_cmdline_user_args() and _halk_say % 10 == 0: print("COCUK ", cocuklar.size(), " kosan ", cocuklar.filter(func(c): return c.get("kos", false)).size(), " gorunen ", cocuklar.filter(func(c): return c.gr.visible).size(), " meydan ", _meydan_sira.size(), " oturan ", koyluler.filter(func(k): return k.get("meydanda", false)).size(), " yaslar ", (kayit_v.get("nufus", []) as Array).map(func(q): return yas(q)).slice(-12))
			_iskeleler = kayit_v["b"].filter(func(q): return q["tip"] == "iskele" and q.get("insa") == null)
			_benzinlik_var = bina_var("benzinlik") or _bt_on
			# saniyelik işler üç kareye yayılır (büyük köyde tek karede ~90 ms takılma yapıyordu); sıra ve sıklık aynı
			_tik_asama = 1
			if _tak_tek: _tik_devam(); _tik_devam(); _tik_devam(); _tik_devam()
			if _halk_say == 4 and "--hedefac" in OS.get_cmdline_user_args() and _modal == null: hedef_ac()
			if _halk_say == 1 and "--hayirtest" in OS.get_cmdline_user_args(): kayit_v["hayirYemek"] = {"gun": gun_no(), "bas": oyun_saati() - 0.05, "tur": "dugun"}
			if _halk_say == 3 and "--isktest" in OS.get_cmdline_user_args():
				for b in kayit_v["b"]:
					if b["tip"] == "iskele":
						var d = bina_dugum.get(int(b["id"]))
						print("ISK ", b, " dugum ", d != null, " ", (d.kok.global_position if d != null else null), " ", (d.kok.is_visible_in_tree() if d != null else null), " ", (d.kok.get_child_count() if d != null else 0))
			if _halk_say == 3 and "--rehber" in OS.get_cmdline_user_args(): print("REHBER ", rehber_adaylar().map(func(x): return x["k"]))
			if _halk_say == 4 and "--ayarac" in OS.get_cmdline_user_args() and _modal == null: ayar_ac()
			if _halk_say == 3 and "--sestest" in OS.get_cmdline_user_args():
				for s in ["kes", "tas", "insa", "tamam", "gorev", "yik", "hata", "balta"]: var w := ses_uret(s); print("SES ", s, " ", w.data.size()); ses(s)
		if not kayit_v.is_empty():
			for b in kayit_v["b"]:
				if b["tip"] == "tarla" and b.get("ekin") is Dictionary: ekin_yenile(b)
var _tik_asama := 0
var _tak_tek := "--tektik" in OS.get_cmdline_user_args()
var _asama_t := {}
func _tik_devam():
	var _a0 := Time.get_ticks_usec(); var _as := _tik_asama
	_tik_devam_ic()
	if _tak:
		var ms: float = (Time.get_ticks_usec() - _a0) / 1000.0; var e: Array = _asama_t.get(_as, [0.0, 0.0, 0]); e[0] += ms; e[1] = max(e[1], ms); e[2] += 1; _asama_t[_as] = e
		if Engine.get_process_frames() % 300 == 0: print("ASAMA ", _asama_t)
func _tik_devam_ic():
	if _tik_asama == 1:
		traktor_park_adim(); olay_adim(); gazete_adim(); kayip_hayvan_adim(); tarlaci_yenile(); _halk_say += 1; insaatci_ata(); oduncu_ata(); kutuk_adim(); mevsim_adim()
		_tik_asama = 5
	elif _tik_asama == 5:
		rehber_guncelle()  # rehber balonu (binaları birkaç kez tarıyor, büyük köyde 4–7 ms) kendi karesinde
		_tik_asama = 6
	elif _tik_asama == 6:
		topla_guncelle(); balon_hesapla()  # web toplaGuncelle (1,5 sn) ve bina baloncukları
		_tik_asama = 2
	elif _tik_asama == 2:
		insa_adim(1.0); cubuk_guncelle(); siparis_adim(); pasif_adim(1.0); ust_guncelle(); _oto_say += 1
		if _halk_say % 2 == 0: cadir_kontrol(); halk_adim(); olum_kontrol(); asker_dugun_adim(); secim_adim()
		etkinlik_adim()
		_tik_asama = 3
	elif _tik_asama == 3:
		if _oto_say >= 3: _oto_say = 0; _oto_uretim_sonra = true; oto_topla(); _oto_uretim_sonra = false; _tik_asama = 4
		else: _tik_asama = 0
	elif _tik_asama == 4:
		hesapla(); oto_uretim(); _oto_dukkan()
		_tik_asama = 0
func _process_devam(dt: float):
	var _h0 := Time.get_ticks_usec()
	_process_devam_hayvan(dt)
	if _perf: _perf_t["Zhayvan"] = float(_perf_t.get("Zhayvan", 0)) + (Time.get_ticks_usec() - _h0)
	_process_devam2(dt)
func _process_devam_hayvan(dt: float):
	for i in inekler:
		i.bekle -= dt
		var d: Node3D = i.d
		var fark: Vector3 = i.hedef - d.position
		if fark.length() > 0.05 and i.bekle <= 0:
			d.position += fark.normalized() * dt * 0.25
			d.rotation.y = lerp_angle(d.rotation.y, atan2(fark.x, fark.z), dt * 3)
		elif i.bekle <= 0:
			i.hedef = Vector3(6.7 + randf() * 0.5, 0, 7.3 + randf() * 0.3); i.bekle = 2 + randf() * 4
	for h in hayvanlar:
		h.bekle -= dt
		var d: Node3D = h.d
		if h.has("sahneP"):
			var f2: Vector3 = h.sahneP - d.position; f2.y = 0
			if f2.length() > 0.05:
				d.position += f2.normalized() * min(f2.length(), float(h.sahneHiz) * dt); d.rotation.y = lerp_angle(d.rotation.y, atan2(f2.x, f2.z), dt * 5)
			continue
		var hedef_d: Vector3 = h.m + h.h
		var fark := hedef_d - d.position; fark.y = 0
		if h.bekle > 0: continue
		if fark.length() > 0.03:
			d.position += fark.normalized() * min(fark.length(), h.hiz * dt)
			d.rotation.y = lerp_angle(d.rotation.y, atan2(fark.x, fark.z), dt * 4)
		else:
			h.h = Vector3(randf_range(-0.55, 0.55), 0.04, randf_range(-0.1, 0.9)); h.bekle = 1.5 + randf() * 4
func _process_devam2(dt: float):
	if _perf:
		var t0 := Time.get_ticks_usec()
		koylu_adim(dt); var t1 := Time.get_ticks_usec(); tarlaci_adim(dt); makine_adim(dt); bicer_adim(dt); var t2 := Time.get_ticks_usec()
		traktor_park_gor(); at_ciftligi_adim(dt); sandal_adim(dt); imam_adim(dt); var t3 := Time.get_ticks_usec(); cocuk_adim(dt); var u1 := Time.get_ticks_usec(); ev_hayat_adim(dt); var u2 := Time.get_ticks_usec(); yagis_adim(dt); var u3 := Time.get_ticks_usec(); parca_guncelle(); var u4 := Time.get_ticks_usec(); ekin_parca_guncelle(); var t4 := Time.get_ticks_usec()
		for x in [["Zcocuk", u1 - t3], ["Zev", u2 - u1], ["Zyagis", u3 - u2], ["Zparca", u4 - u3], ["Zekin", t4 - u4]]: _perf_t[x[0]] = float(_perf_t.get(x[0], 0)) + x[1]
		for x in [["koylu", t1 - t0], ["tarla", t2 - t1], ["diger", t3 - t2], ["cocukev", t4 - t3]]: _perf_t[x[0]] = float(_perf_t.get(x[0], 0)) + x[1]
		_perf_n += 1
		if _perf_n % (30 if DisplayServer.get_name() != "headless" else 300) == 0:
			var s := "PERF kare %d proc %.2fms fps %d cagri %d nesne %d ucgen %d dugum %d | " % [_perf_n, Performance.get_monitor(Performance.TIME_PROCESS) * 1000, Performance.get_monitor(Performance.TIME_FPS), Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME), Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME), Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME), Performance.get_monitor(Performance.OBJECT_NODE_COUNT)]
			var ks: Array = _perf_t.keys(); ks.sort_custom(func(x, y): return _perf_t[x] > _perf_t[y])
			for kk in ks.slice(0, 14): s += "%s %.0f " % [kk, _perf_t[kk] / 10.0 if str(kk).begins_with("T_") else _perf_t[kk] / 300.0]
			print(s); _perf_t = {}
	else:
		koylu_adim(dt); tarlaci_adim(dt); makine_adim(dt); bicer_adim(dt); traktor_park_gor(); at_ciftligi_adim(dt); sandal_adim(dt); imam_adim(dt); cocuk_adim(dt); ev_hayat_adim(dt); yagis_adim(dt); parca_guncelle(); ekin_parca_guncelle()
	kare += 1
	if kare == 8 and insa_arg != "": yerlestir_basla(insa_arg)
	if kare == 12 and dokun_arg.x >= 0: dokunma_sec(dokun_arg)
	if kare == 11:
		for a in OS.get_cmdline_user_args():
			if a.begins_with("--bosalt="):
				for b in kayit_v["b"]:
					if b["tip"] == "tarla": b["ekin"] = null; b["otoKapali"] = true; ekin_yenile(b)
				if OS.get_cmdline_user_args().has("--ekhepsi"):
					var a0 := float(kayit_v["res"]["altin"]); ekim_yap(kayit_v["b"][0], "misir", true)
					print("EKIM ", kayit_v["b"].filter(func(q): return q["tip"] == "tarla" and q.get("ekin") is Dictionary).size(), " altin ", a0, " -> ", kayit_v["res"]["altin"])
	if kare == 12:
		for a in OS.get_cmdline_user_args():
			if a.begins_with("--kes="):
				var p := a.substr(6).split(","); kesim_isaretle((int(p[1]) + 63) * WN + int(p[0]) + 63)
			if a.begins_with("--tasi=") or a.begins_with("--yik="):
				var id := int(a.split("=")[1])
				for b in kayit_v["b"].duplicate():
					if int(b["id"]) != id: continue
					if a.begins_with("--yik="): var o := float(kayit_v["res"]["odun"]); bina_yik(b); print("YIK odun ", o, " -> ", kayit_v["res"]["odun"], " var mi ", kayit_v["b"].has(b))
					else: tasi_basla(b); hayalet_tasi(Vector2i(63, 62)); yerlestir_onay(); print("TASI ", b["x"], ",", b["z"], " karo ", karo_bina.get(62 * WN + 63) == b)
	if kare == 12 and OS.get_cmdline_user_args().has("--insapanel"): insa_ac()
	if kare == 12 and OS.get_cmdline_user_args().has("--ayar"): ayar_ac()
	if kare == 30 and OS.get_cmdline_user_args().has("--ekimpanel"):
		for b in kayit_v["b"]:
			if b["tip"] == "tarla" and b.get("insa") == null: b["ekin"] = null; ekin_yenile(b); ekim_ac(b); break
	if kare == 30 and OS.get_cmdline_user_args().has("--gocpanel"): goc_pencere()
	if kare == 15 and OS.get_cmdline_user_args().has("--uctest"): uc_test()
	if kare > 20 and not _olaytik and OS.get_cmdline_user_args().has("--olaytik") and not sahne.is_empty() and sahne["faz"] == "bekle": _olaytik = true; sahne_tikla()
	if kare == 12 and OS.get_cmdline_user_args().has("--eksik"): eksik_goster({"altin": 999999, "odun": 5, "alet": 999999, "peynir": 99999}, "Seviye 4 için")
	if kare == 12 and OS.get_cmdline_user_args().has("--plan"):
		plan_ac()
		if OS.get_cmdline_user_args().has("--plangor") and _modal: _modal.queue_free(); _modal = null
		print("PLAN ", kayit_v.get("plan", {}).get("yol", []).size() if kayit_v.get("plan") is Dictionary else -1)
	if kare == 12:
		for a in OS.get_cmdline_user_args():
			if a.begins_with("--koylukart=") and int(a.substr(12)) < koyluler.size(): koylu_karti(koyluler[int(a.substr(12))])
	if kare == 12:
		for a in OS.get_cmdline_user_args():
			if a.begins_with("--deretest="):
				dere_ciz_basla(); var pl: PackedStringArray = a.substr(11).split(";")
				for pq in pl: var xy := pq.split(","); dere_nokta(int(xy[0]), int(xy[1]))
				print("DERE yol ", dere_hesap()); hedef = karo_poz(int(dere_ciz["noktalar"][0])); kamera_guncelle()
	if kare == 20 and OS.get_cmdline_user_args().has("--dereuygula") and not dere_ciz.is_empty():
		var ir = kayit_v.get("irmak")
		if not (ir is Dictionary and ir.get("yol") is Array and (ir["yol"] as Array).size() > 0 and int(ir["yol"][0]) == int(dere_ciz["noktalar"][0])): dere_uygula()
		else: dere_bitir()
	if kare == 12 and OS.get_cmdline_user_args().has("--seviye"): seviye_modal(28, 280)
	if kare == 12 and OS.get_cmdline_user_args().has("--keyif"): goc_pencere(); print("KEYIF ", memnuniyet()["puan"], " ", memnuniyet()["l"], " ", tarim_durum(), " enerji ", enerji_geliri(), " turist ", turist_geliri(), " vergi ", vergi_geliri())
	if kare % 50 == 0 and OS.get_cmdline_user_args().has("--tarlacitest"): print("TARLACI kare ", kare, " n ", tarlacilar.size(), " gorunen ", tarlacilar.filter(func(k): return k.gr.visible).size(), " tarla ", tarlacilar.map(func(k): return int(k.b["id"])).reduce(func(a, x): a[x] = 1; return a, {}).size(), " etk ", _etk.get("tur", ""), " saat ", snapped(oyun_saati(), 0.1), " mesafe ", mesafe)
	if kare == 30:
		for a in OS.get_cmdline_user_args():
			if a.begins_with("--binapanel="):
				var tp := a.substr(12)
				for b in kayit_v["b"]:
					if b["tip"] == tp and b.get("insa") == null: bina_goster(b); break
	if kare == 12 and OS.get_cmdline_user_args().has("--yukselttest"):
		var es := kayit_v; var v := {"res": {"altin": 0.0, "odun": 0.0, "tas": 0.0}, "env": {}, "nufus": [], "b": [{"tip": "asfalt", "x": 5, "z": 5}, {"tip": "asfalt", "x": 6, "z": 5}, {"tip": "kale", "x": 9, "z": 9}, {"tip": "cit", "x": 1, "z": 1}, {"tip": "tarla", "x": 2, "z": 2}, {"tip": "cit", "x": 2, "z": 2}]}
		kayit_v = v; _dunya_yukselt(v); print("YT b ", v["b"].map(func(q): return q["tip"]), " res ", v["res"], " env ", v["env"]); kayit_v = es
	if kare == 14 and OS.get_cmdline_user_args().has("--toplatest"):
		for b in kayit_v["b"]:
			if VERI["hayvan"].has(b["tip"]) and b.get("hayvan") is Array and b["hayvan"].size() > 0 and b.get("insa") == null: b["hayvan"][0]["bit"] = simdi_ms() - 1000; break
		var once := hazir_binalar().size(); var xp0 := float(kayit_v.get("xp", 0)); var n := hepsini_topla()
		print("TOPLA once ", once, " toplanan ", n, " sonra ", hazir_binalar().size(), " xp+", float(kayit_v.get("xp", 0)) - xp0, " dugme ", topla_btn.visible)
		var _balon_say0 := _balonlar.size(); mesafe = 45.0; balon_hesapla(); print("KUMETEST kume ", _kumeler.size(), " balon_once ", _balon_say0)
		for t in 5: pass
		if not _kumeler.is_empty(): var k0: String = _kumeler.keys()[0]; kume_tikla(k0); print("KUMETIK hedef ", hedef, " mesafe ", mesafe)
		ortala(); print("ORTALA ", hedef, " ", mesafe, " ", snapped(rad_to_deg(aci_y), 1))
		for b in kayit_v["b"]:
			if VERI["hayvan"].has(b["tip"]) and b.get("hayvan") is Array and b["hayvan"].size() > 0 and b.get("insa") == null:
				b["hayvan"][0]["bit"] = simdi_ms() - 1000; var x0 := float(kayit_v.get("xp", 0)); bina_dokun(b); print("DOKUN topla xp+", float(kayit_v.get("xp", 0)) - x0, " panel ", bilgi_panel.visible); print("UCAN ", _ucanlar.size()); hedef = bina_merkez(b); mesafe = 9.0; kamera_guncelle(); break
		for b in kayit_v["b"]:
			if b["tip"] == "tarla" and b.get("ekin") is Dictionary and ekin_asama(b) < 2: bina_dokun(b); print("DOKUN tarla bildirim ", _bildirim.text if _bildirim else "", " panel ", bilgi_panel.visible); break
	if (kare % 60 == 12) and OS.get_cmdline_user_args().has("--hazirgit"):
		var hl := hazir_binalar(); var hs := {}
		for q in hl: hs[q["tip"]] = int(hs.get(q["tip"], 0)) + 1
		print("HAZIR kare ", kare, " t ", Time.get_ticks_msec() / 1000, " ", hl.size(), " ", hs, " asama ", _tik_asama, " oto ", _oto_say)
		if "--otodene" in OS.get_cmdline_user_args() and hl.size() > 0:
			oto_topla(); var h2 := {}
			for q in hazir_binalar(): h2[q["tip"]] = int(h2.get(q["tip"], 0)) + 1
			print("OTO SONRA ", h2)
		if not hl.is_empty(): hedef = bina_merkez(hl[0]); mesafe = mesafe_arg if mesafe_arg > 0 else 16.0; kamera_guncelle(); balon_hesapla(); print("KUME ", _kumeler.size(), " BALON ", _balonlar.size())
	if kare == 12 and OS.get_cmdline_user_args().has("--hesap"):
		var r := hesapla(); print("HESAP yer ", r["yer"], " evYer ", r["evYer"], " isciKul ", r["isciKul"], " hiz ", r["hiz"])
		var dk := durum.keys(); dk.sort(); print("DURUM ", str(dk.map(func(i): return [i, durum[i]])).md5_text(), " ", dk.size())
	if kare == 12 and OS.get_cmdline_user_args().has("--ambar"):
		if OS.get_cmdline_user_args().has("--sat"):
			var once := float(kayit_v["res"]["altin"]); ambar_sat("un", -1); print("SAT altin ", once, " -> ", kayit_v["res"]["altin"], " un ", kayit_v["env"].get("un"))
		ambar_ac()
	if kare == 12 and OS.get_cmdline_user_args().has("--sip"):
		siparis_adim(); while kayit_v["siparis"].size() < 3: siparis_uret()
		# test: ilk siparişi karşılayacak kadar malı ambara koy
		if OS.get_cmdline_user_args().has("--teslim"):
			var sp = kayit_v["siparis"][0]; for k in sp["istek"]: env_ekle(k, int(sp["istek"][k]))
			var once := float(kayit_v["res"]["altin"]); siparis_teslim(sp["id"]); print("TESLIM altin ", once, " -> ", kayit_v["res"]["altin"], " xp ", kayit_v.get("xp"), " kalan ", kayit_v["siparis"].size())
		siparis_adim(); siparis_ac()
	if kare == 12:
		for a in OS.get_cmdline_user_args():
			if a.begins_with("--ekim="):
				for b in kayit_v["b"]:
					if int(b["id"]) == int(a.substr(7)): ekim_ac(b)
	if kare == 12 and sec_arg >= 0:
		for b in kayit_v["b"]:
			if int(b["id"]) == sec_arg: bina_goster(b)
	if kare == 16 and dugme_arg:
		var d: Array = eylem_kutu.get_children().filter(func(c): return c is Button and not c.disabled)
		if d.size() > 0: d[0].emit_signal("pressed")
		print("DUGME env=", kayit_v.get("env", {}).get("misir"), " havuc=", kayit_v.get("env", {}).get("havuc"))
	if kare == 14 and onay_arg:
		var once: int = kayit_v["b"].size(); yerlestir_onay(); print("INSA SONUC ", once, " -> ", kayit_v["b"].size(), " kayit=", FileAccess.file_exists("user://koy.json"))
	if kare == 19 and OS.get_cmdline_user_args().has("--olc"):
		var l := []
		for n in find_children("*", "GeometryInstance3D", true, false):
			var tri := 0
			if n is MeshInstance3D and n.mesh: tri = n.mesh.get_faces().size() / 3
			elif n is MultiMeshInstance3D and n.multimesh and n.multimesh.mesh: tri = n.multimesh.mesh.get_faces().size() / 3 * n.multimesh.instance_count
			l.append([tri, str(n.get_path()).right(60)])
		l.sort_custom(func(a, b): return a[0] > b[0])
		var top := 0; for x in l: top += x[0]
		print("TOPLAM ", top, " adet ", l.size()); for x in l.slice(0, 12): print(x)
		print("OLC dugum=", Performance.get_monitor(Performance.OBJECT_NODE_COUNT), " nesne=", Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME), " cizim=", Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME), " ucgen=", Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME), " fps=", Engine.get_frames_per_second())
	var bekle_sn := 0.0
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--bekle="): bekle_sn = float(a.substr(8))
	if ekran_yolu != "" and kare >= 20 and Time.get_ticks_msec() / 1000.0 >= bekle_sn and not _cekildi:
		_cekildi = true
		print("ODUNCU ", koyluler.filter(func(k): return k.get("od") != null).map(func(k): return k.od), " kesimSure ", kayit_v.get("kesimSure"), " odun ", kayit_v["res"]["odun"])
		_rapor = 9; isci_rapor()
		print("INSAATCI ", koyluler.filter(func(k): return k.get("insaB") != null).size(), " calisan ", insa_isci, " koylu ", koyluler.size())
		for b in kayit_v["b"]:
			if b.get("insa") != null: print("INSA ", b["tip"], " ", b["insa"])
		get_viewport().get_texture().get_image().save_png(ekran_yolu); get_tree().quit()

func _notification(n):
	if n == NOTIFICATION_WM_CLOSE_REQUEST or n == NOTIFICATION_APPLICATION_PAUSED: kayit_yaz()

func kayit_yaz():
	var f := FileAccess.open("user://kayit.json", FileAccess.WRITE)
	if f: f.store_string(JSON.stringify({"hx": hedef.x, "hz": hedef.z, "m": mesafe}))

func kayit_yukle():
	if not FileAccess.file_exists("user://kayit.json"): return
	var v = JSON.parse_string(FileAccess.get_file_as_string("user://kayit.json"))
	if v is Dictionary: hedef = Vector3(v.get("hx", 12), 0, v.get("hz", 11)); mesafe = v.get("m", 16)

# --- web fenAdim: fen işleri ekibi (finişer, asfalt kamyonu, silindir) sıraya yazılan toprak yolları kendisi asfaltlar
const ASFALT_HIZ := 0.16
var fen_ekip := {}
func asfalt_is() -> Array:
	var l = kayit_v.get("asfaltIs")
	if not l is Array: l = []; kayit_v["asfaltIs"] = l
	return l
func fen_bina():
	if not bina_var("fenisleri"): return null
	for b in kayit_v["b"]:
		if b["tip"] == "fenisleri" and b.get("insa") == null: return b
	return null
func mahalle_yol(b: Dictionary, n := 24) -> Array:
	var sira := [b]; var gor := {int(b["id"]): true}; var i := 0
	while i < sira.size() and sira.size() < n:
		var c: Dictionary = sira[i]; i += 1
		for d in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
			var x: int = int(c["x"]) + d[0]; var z: int = int(c["z"]) + d[1]
			if x < 0 or z < 0 or x >= WN or z >= WN: continue
			var q = karo_bina.get(z * WN + x)
			if q is Dictionary and q["tip"] == "yol" and not gor.has(int(q["id"])) and sira.size() < n: gor[int(q["id"])] = true; sira.append(q)
	return sira
func asfalt_is_ekle(l: Array):
	var var_ := {}
	for id in asfalt_is(): var_[int(id)] = true
	var yeni := l.filter(func(q): return q["tip"] == "yol" and not var_.has(int(q["id"])))
	if yeni.is_empty(): bildir("Bu yollar zaten sırada"); return
	var c := {}
	for r in BINA_BILGI["asfalt"]["cost"]: c[r] = float(BINA_BILGI["asfalt"]["cost"][r]) * yeni.size()
	var kasadan := 0.0; var kasa := float(kayit_v.get("kasa", 0) if kayit_v.get("kasa") != null else 0)
	if c.has("altin") and kasa >= float(c["altin"]): kasadan = float(c["altin"]); c.erase("altin")
	if not yeter(c): eksik_goster(c, "Asfalt için"); return
	for r in c: kayit_v["res"][r] = float(kayit_v["res"][r]) - float(c[r])
	if kasadan > 0: kayit_v["kasa"] = kasa - kasadan
	for q in yeni: asfalt_is().append(int(q["id"]))
	kayit_yaz_koy(); ust_guncelle(); bilgi_panel.visible = false
	bildir("🚧 %d kare yol fen işlerine yazıldı; ekip yola çıkıyor" % yeni.size())
func fen_arac(ad: String, olcek: float) -> Dictionary:
	var gr := Node3D.new(); add_child(gr); var s := sahne_yukle(ad)
	if s: s.scale = Vector3.ONE * olcek; s.rotation.y = PI; gr.add_child(s)
	return {"gr": gr, "poz": Vector3.ZERO, "hedef": Vector3.ZERO, "rota": [], "rh": Vector3(1e9, 0, 0)}
func fen_sur(a: Dictionary, dt: float, hiz: float) -> bool:
	if (a.rh - a.hedef).length() > 0.6: a.rota = yol_rota(a.poz, a.hedef); a.rh = a.hedef
	var rota: Array = a.rota
	while not rota.is_empty():
		var h: Vector3 = rota[0]; var f: Vector3 = h - a.poz; f.y = 0
		if f.length() < 0.08: rota.pop_front(); continue
		a.poz += f.normalized() * min(f.length(), hiz * dt)
		a.gr.rotation.y = lerp_angle(a.gr.rotation.y, atan2(f.x, f.z), min(1.0, dt * 6)); a.gr.position = Vector3(a.poz.x, 0.035, a.poz.z)
		return false
	return true
func fen_iz(e: Dictionary, d: float) -> Array:
	var l: Array = e.iz; var kalan := d
	for i in range(l.size() - 1, 0, -1):
		var a: Vector3 = l[i]; var b: Vector3 = l[i - 1]; var L := a.distance_to(b)
		if L >= kalan: return [a.lerp(b, kalan / L), atan2(a.x - b.x, a.z - b.z)]
		kalan -= L
	return [l[0] if not l.is_empty() else e.f.poz, e.f.gr.rotation.y]
func fen_temizle():
	if fen_ekip.is_empty(): return
	for k in ["f", "k", "s"]: fen_ekip[k].gr.queue_free()
	fen_ekip = {}
func fen_sonraki(e: Dictionary):
	var l := asfalt_is(); var en = null; var d := 1e9; var kal := []
	for id in l:
		var q = null
		for b in kayit_v["b"]:
			if int(b["id"]) == int(id): q = b; break
		if q == null or q["tip"] != "yol": continue
		kal.append(int(id)); var x: float = (bina_merkez(q) - e.f.poz).length_squared()
		if x < d: d = x; en = q
	kayit_v["asfaltIs"] = kal
	return en
func fen_adim(dt: float):
	if fen_ekip.is_empty():
		if "--fentest" in OS.get_cmdline_user_args() and not kayit_v.has("_fent"):
			kayit_v["_fent"] = 1; var y0 = null; var dd := 1e9
			for b in kayit_v["b"]:
				if b["tip"] == "yol" and (bina_merkez(b) - hedef).length() < dd: dd = (bina_merkez(b) - hedef).length(); y0 = b
			if y0 != null:
				for q in mahalle_yol(y0, 8): asfalt_is().append(int(q["id"]))
		if asfalt_is().is_empty() or _etk.get("tur", "") != "": return
		var g = fen_bina()
		if g == null: return
		var f := fen_arac("finiser", 0.62); var k := fen_arac("asfaltkamyon", 0.74); var s := fen_arac("silindir", 0.48)
		var kp := kapi_poz(g)
		for a in [f, k, s]: a.poz = kp; a.gr.position = kp
		var pt := CPUParticles3D.new(); f.gr.add_child(pt); pt.position = Vector3(0, 0.08, 0.32); pt.amount = 12; pt.lifetime = 1.4; pt.emitting = false
		var qm := QuadMesh.new(); qm.size = Vector2(0.07, 0.07); var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
		mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mt.albedo_color = Color("#d8d4cc", 0.75); qm.material = mt; pt.mesh = qm
		pt.direction = Vector3.UP; pt.spread = 15; pt.initial_velocity_min = 0.18; pt.initial_velocity_max = 0.26; pt.gravity = Vector3.ZERO
		fen_ekip = {"f": f, "k": k, "s": s, "faz": "sec", "iz": [kp], "t": 0.0, "q": null, "pt": pt}
		return
	var e := fen_ekip; e.t += dt; var f: Dictionary = e.f
	var g = fen_bina()
	if e.faz == "sec":
		var q = fen_sonraki(e) if g != null else null
		if q == null: e.faz = "don"; f.hedef = kapi_poz(g) if g != null else f.poz
		else:
			e.q = q; var p := bina_merkez(q); f.hedef = p
			e.faz = "calis" if f.poz.distance_to(p) < 1.1 else "git"
	if e.faz == "git":
		if fen_sur(f, dt, 0.9) or e.t > 90: e.faz = "calis"; e.t = 0.0
	elif e.faz == "don":
		if fen_sur(f, dt, 0.9) or e.t > 90: fen_temizle(); return
	elif e.faz == "calis":
		var d: Vector3 = f.hedef - f.poz; d.y = 0; var L := d.length()
		if L > 0.02:
			f.poz += d.normalized() * min(L, ASFALT_HIZ * dt); f.gr.rotation.y = lerp_angle(f.gr.rotation.y, atan2(d.x, d.z), min(1.0, dt * 3)); f.gr.position = Vector3(f.poz.x, 0.035, f.poz.z)
		if L <= 0.02 or e.t > 30:
			var q = e.q
			if q != null and q["tip"] == "yol": q["tip"] = "asfalt"; _say_k = []; yol_yenile()
			kayit_v["asfaltIs"] = asfalt_is().filter(func(id): return q == null or int(id) != int(q["id"]))
			kayit_yaz_koy(); e.faz = "sec"; e.t = 0.0
			if asfalt_is().is_empty(): gazete("🛣️ Fen işleri ekibi asfaltı bitirdi, yollar pırıl pırıl.")
	e.pt.emitting = e.faz == "calis"
	var iz: Array = e.iz
	if "--fentest" in OS.get_cmdline_user_args(): hedef = f.poz; kamera_guncelle()
	if "--fentest" in OS.get_cmdline_user_args() and int(e.t * 5) % 25 == 0: print("FEN ", e.faz, " ", f.poz, " kalan ", asfalt_is().size())
	if f.poz.distance_to(iz[iz.size() - 1]) > 0.03:
		iz.append(f.poz)
		if iz.size() > 300: iz.pop_front()
	var fy: float = f.gr.rotation.y; var k: Dictionary = e.k; var s: Dictionary = e.s
	if e.faz == "calis": k.poz = Vector3(f.poz.x - sin(fy + PI) * 0.55, 0, f.poz.z - cos(fy + PI) * 0.55); k.gr.rotation.y = fy
	else: var t := fen_iz(e, 0.8); k.poz = t[0]; k.gr.rotation.y = t[1]
	k.gr.position = Vector3(k.poz.x, 0.035, k.poz.z)
	var ts := fen_iz(e, 0.75 + sin(Time.get_ticks_msec() * 0.0009) * 0.18 if e.faz == "calis" else 1.6); s.poz = ts[0]; s.gr.rotation.y = ts[1]; s.gr.position = Vector3(s.poz.x, 0.035, s.poz.z)
# --- web lambaIsikAdim: kameraya en yakın 4 sokak lambası geceleri yere gerçek sıcak ışık düşürür
var lamba_isiklar := []
func lamba_isik_adim(gece: float):
	if lamba_isiklar.is_empty():
		for k in 4:
			var L := OmniLight3D.new(); L.light_color = Color.html("#ffc27a"); L.omni_range = 4.5; L.omni_attenuation = 1.5; L.shadow_enabled = false; L.visible = false; add_child(L); lamba_isiklar.append(L)
	var l := []
	if gece > 0.15:
		for p in lamba_yer:
			var d: float = Vector2(p.x - hedef.x, p.z - hedef.z).length_squared()
			if l.size() < 4: l.append([d, p]); l.sort_custom(func(a, b): return a[0] < b[0])
			elif d < l[3][0]: l[3] = [d, p]; l.sort_custom(func(a, b): return a[0] < b[0])
	for k in 4:
		var L: OmniLight3D = lamba_isiklar[k]
		if k < l.size(): L.visible = true; L.position = Vector3(l[k][1].x, 0.7, l[k][1].z); L.light_energy = 1.2 * gece
		else: L.visible = false
# --- web izin günleri: her köylünün haftada bir izin günü var; o gün kendi aktivitesini seçer (balık, ziyaret, kahve, gezinti, dinlenme)
const GUN_ADI := ["Pazartesi", "Salı", "Çarşamba", "Perşembe", "Cuma", "Cumartesi", "Pazar"]
func izin_gunu(i: int) -> int: return (i * 3 + 1) % 7
func izinli(i: int) -> bool:
	if "--izintest" in OS.get_cmdline_user_args(): return i < 12
	return i >= 0 and izin_gunu(i) == gun_no() % 7
var _izin_gun := -1
var _izin_m := {}
var _izin_n := 0
func izin_plan(i: int) -> String:
	if i < 0 or i >= koyluler.size() or not izinli(i) or kayit_v.is_empty(): return ""
	var g := gun_no()
	if _izin_gun != g or _izin_n != koyluler.size(): _izin_gun = g; _izin_m = {}; _izin_n = koyluler.size()
	if _izin_m.has(i): return _izin_m[i]
	var k: Dictionary = koyluler[i]; var kadin := i % 2 == 1; var yasli: bool = k.get("yasli", false) and not "--izintest" in OS.get_cmdline_user_args()
	var ev_say := 0
	for b in kayit_v["b"]:
		if ev_mi(b["tip"]) and b.get("insa") == null: ev_say += 1
		if ev_say > 1: break
	var sec := []
	if not kadin and not yasli and int(kayit_v.get("lv", 1) if kayit_v.get("lv") != null else 1) >= 4 and not "kamp" in _izin_m.values(): sec.append(["kamp", 3])
	if not kadin and bina_var("kahvehane"): sec.append(["kahve", 5 if yasli else 3])
	if not irmak_seg.is_empty() and not yasli: sec.append(["balik", 1 if kadin else 3])
	if ev_say > 1: sec.append(["ziyaret", 4 if kadin else 2])
	sec.append(["gezinti", 2]); sec.append(["dinlen", 3 if yasli else 1])
	# web ile aynı sonuç: JS çarpımı double, sonra 32 bit
	var hh: int = (int(fmod(float(g) * 2654435761.0, 4294967296.0)) ^ (i * 40503 + 977)) & 0xffffffff
	hh = int(fmod(float(hh ^ (hh >> 15)) * 2246822519.0, 4294967296.0)) & 0xffffffff; hh ^= hh >> 13
	if "--izintest" in OS.get_cmdline_user_args() and i == 0: print("IZINSEC ", sec)
	var top := 0.0
	for x in sec: top += x[1]
	var v: float = (hh % 1000) / 1000.0 * top; var sonuc: String = sec[sec.size() - 1][0]
	for x in sec:
		if v < x[1]: sonuc = x[0]; break
		v -= x[1]
	_izin_m[i] = sonuc; return sonuc
func izin_balik_yeri(i: int):
	if irmak_seg.is_empty(): return null
	var m := Vector3.ZERO
	for b in kayit_v["b"]:
		if ev_mi(b["tip"]) and b.get("insa") == null: m = bina_merkez(b); break
	var l := []
	for j in irmak_seg.size():
		var q: Array = irmak_seg[j]; var c: Vector2 = (q[0] + q[1]) / 2
		l.append([c.distance_squared_to(Vector2(m.x, m.z)), j])
	l.sort_custom(func(a, b): return a[0] < b[0]); l = l.slice(0, 14)
	for t in l.size():
		var q: Array = irmak_seg[l[(t + i * 3 + gun_no()) % l.size()][1]]; var A: Vector2 = q[0]; var B: Vector2 = q[1]
		var D := B - A; var L: float = max(1e-6, D.length()); var n := Vector2(-D.y / L, D.x / L)
		for sg in [1.0, -1.0]:
			var p: Vector2 = (A + B) / 2 + n * 0.85 * sg
			var xi := int(floor(p.x + YARI)); var zi := int(floor(p.y + YARI))
			if xi < 0 or zi < 0 or xi >= WN or zi >= WN: continue
			var ti := zi * WN + xi
			if int(arazi_t[ti]) != 1 or karo_bina.has(ti) or yol_serit.has(ti): continue
			var im := irmak_mesafe(p.x, p.y)
			if im < 0.84 or im > 1.3: continue
			var dolu := false
			for q2 in koyluler:
				var y2 = q2.get("izinY")
				if q2.get("izinGun", -1) == gun_no() and y2 is Dictionary and Vector2(y2.p.x - p.x, y2.p.z - p.y).length() < 0.5: dolu = true; break
			if dolu: continue
			return {"p": Vector3(p.x, 0, p.y), "bak": atan2(-n.x * sg, -n.y * sg)}
	return null
func izin_bitir(k: Dictionary):
	if not k.has("izinD"): return
	k.erase("izinD"); k.erase("izinVardi"); k.gr.visible = true; k.gr.position.y = 0; olta(k, false)
	k.bL.rotation.x = 0; k.bR.rotation.x = 0; k.kL.rotation.x = 0; k.kR.rotation.x = 0; k.bekle = 0.0
func izin_koylu(k: Dictionary, dt: float) -> bool:
	var i := koyluler.find(k); var plan := izin_plan(i); var h := oyun_saati()
	if plan == "kamp" and (h >= 9.5 or h < 6): return kamp_koylu(k, i, dt)
	elif k.has("kampVardi"): kamp_birak(k)
	if "--izintest" in OS.get_cmdline_user_args() and str(k.get("_izp", "-")) != plan: k["_izp"] = plan; print("IZINPLAN ", i, " ", plan)
	if plan in ["", "kamp", "kahve", "gezinti"] or h < 8.5 or h > 20:
		izin_bitir(k); return false
	if k.get("od") != null: oduncu_birak(k)
	if plan == "balik":
		if not k.has("izinY") or int(k.get("izinGun", -1)) != gun_no(): k["izinY"] = izin_balik_yeri(i); k["izinGun"] = gun_no()
		var y = k["izinY"]
		if y == null: izin_bitir(k); return false
		k["izinD"] = "balik"
		if not k.get("izinVardi", false):
			if "--izintest" in OS.get_cmdline_user_args(): k.gr.position = y.p
			if koylu_yuru(k, y.p, dt): k["izinVardi"] = true
			return true
		k.gr.position = Vector3(y.p.x, -0.05, y.p.z); k.gr.rotation.y = y.bak
		if "--izintest" in OS.get_cmdline_user_args() and not kayit_v.has("_izt") and not kayit_v.has("_kmt"): kayit_v["_izt"] = 1; print("IZIN balik ", i, " ", y.p); hedef = y.p; kamera_guncelle()
		k.bL.rotation.x = -1.4; k.bR.rotation.x = -1.4
		k.kR.rotation.x = -0.9 + sin(simdi_ms() / 1000.0 * 1.3 + float(k.faz)) * 0.08; k.kL.rotation.x = -0.6; olta(k, true)
		return true
	# ziyaret / dinlenme: bir evin kapısına gidip içeride vakit geçirir; öğlen bir ara dışarı çıkar
	var evler: Array = kayit_v["b"].filter(func(b): return ev_mi(b["tip"]) and b.get("insa") == null)
	if evler.is_empty(): izin_bitir(k); return false
	var ev: Dictionary = evler[i % evler.size()] if plan == "dinlen" else evler[(i * 7 + gun_no() + 1) % evler.size()]
	if h > 12.5 and h < 13.5:
		if k.has("izinD"): k.gr.visible = true; k["izinVardi"] = false
		return false
	k["izinD"] = plan
	if not k.get("izinVardi", false):
		k.gr.visible = true
		if koylu_yuru(k, kapi_poz(ev), dt): k["izinVardi"] = true; k.gr.visible = false
		return true
	k.gr.visible = false; return true
# web oltaGeo: balık tutan köylünün sağ elinde olta
var _olta_mt := {}
func olta(k: Dictionary, acik: bool):
	var o = k.get("oltaN")
	if not acik:
		if is_instance_valid(o): o.visible = false
		return
	if not is_instance_valid(o):
		if _olta_mt.is_empty():
			var a := StandardMaterial3D.new(); a.albedo_color = Color.html("#8a5a32"); var b := StandardMaterial3D.new(); b.albedo_color = Color.html("#e8e8e0"); b.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			_olta_mt = {"a": a, "b": b}
		o = Node3D.new(); o.position = Vector3(0, -0.12, 0.01); o.rotation.x = PI / 2 + 0.5
		var c := CylinderMesh.new(); c.top_radius = 0.005; c.bottom_radius = 0.009; c.height = 0.62; c.radial_segments = 5; c.rings = 1; c.material = _olta_mt.a
		var m := MeshInstance3D.new(); m.mesh = c; m.position.y = 0.31; m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; o.add_child(m)
		var ip := BoxMesh.new(); ip.size = Vector3(0.002, 0.3, 0.002); ip.material = _olta_mt.b
		var m2 := MeshInstance3D.new(); m2.mesh = ip; m2.position = Vector3(0, 0.48, 0.08); m2.rotation.x = 0.5; m2.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; o.add_child(m2)
		k.kR.add_child(o); k["oltaN"] = o
	o.visible = true
# --- web kampAdim: izin günü kampı seçen köylü köyün kenarına çadır kurar, ateş başında oturur, gece çadırda uyur
var kamp_g: Node3D = null
var _kamp_kul := false
var _kamp_yer = null
var _kamp_gun := -1
func kamp_yeri_bul():
	var g := gun_no()
	if _kamp_gun == g: return _kamp_yer
	_kamp_gun = g; _kamp_yer = null
	var cx := 0.0; var cz := 0.0; var n := 0; var bl := []
	for b in kayit_v["b"]:
		if b.get("insa") != null or b["tip"] in ["yol", "asfalt"]: continue
		cx += int(b["x"]); cz += int(b["z"]); n += 1; bl.append(b)
	if n == 0: return null
	var ix := int(round(cx / n)); var iz := int(round(cz / n))
	var bos := func(x: int, z: int) -> bool:
		for dz in range(-1, 2):
			for dx in range(-1, 2):
				var xx := x + dx; var zz := z + dz
				if xx < 1 or zz < 1 or xx >= WN - 1 or zz >= WN - 1: return false
				var t := zz * WN + xx
				if int(arazi_t[t]) != 1 or karo_bina.has(t) or yol_serit.has(t) or not karo_acik(t): return false
		return true
	var yedek = null
	for r in range(16, 35):
		for k in 40:
			var a := (k / 32.0 + g * 0.137) * TAU; var x := int(round(ix + cos(a) * r)); var z := int(round(iz + sin(a) * r))
			if not bos.call(x, z): continue
			var yakin := false
			for b in bl:
				if abs(int(b["x"]) - x) < 8 and abs(int(b["z"]) - z) < 8: yakin = true; break
			if yakin: continue
			var agac := false
			for dz in range(-3, 4):
				for dx in range(-3, 4):
					var xx := x + dx; var zz := z + dz
					if xx >= 0 and zz >= 0 and xx < WN and zz < WN and int(arazi_t[zz * WN + xx]) == 2: agac = true
			if agac: _kamp_yer = {"x": x, "z": z, "cx": ix, "cz": iz}; return _kamp_yer
			if yedek == null: yedek = {"x": x, "z": z, "cx": ix, "cz": iz}
	_kamp_yer = yedek; return _kamp_yer
func kamp_kur():
	kamp_g = Node3D.new(); add_child(kamp_g); kamp_g.visible = false
	var c := sahne_yukle("cadir")
	if c: c.scale = Vector3.ONE * 1.5; kamp_g.add_child(c)
	var ates := Node3D.new(); ates.name = "ates"; kamp_g.add_child(ates)
	for j in 2:
		var pt := CPUParticles3D.new(); ates.add_child(pt)
		var q := QuadMesh.new(); var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES; mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mt.vertex_color_use_as_albedo = true; q.material = mt
		var yg := Gradient.new(); yg.set_color(0, Color(1, 1, 1, 1)); yg.set_color(1, Color(1, 1, 1, 0))
		var tx := GradientTexture2D.new(); tx.gradient = yg; tx.fill = GradientTexture2D.FILL_RADIAL; tx.fill_from = Vector2(0.5, 0.5); tx.fill_to = Vector2(1.0, 0.5); tx.width = 32; tx.height = 32; mt.albedo_texture = tx
		if j == 0:  # alev
			q.size = Vector2(0.08, 0.08); pt.amount = 16; pt.lifetime = 0.6; pt.position.y = 0.04; pt.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE; pt.emission_sphere_radius = 0.03
			pt.direction = Vector3.UP; pt.spread = 12; pt.initial_velocity_min = 0.35; pt.initial_velocity_max = 0.6; pt.gravity = Vector3.ZERO
			var gr := Gradient.new(); gr.set_color(0, Color(1, 0.76, 0.16, 1)); gr.set_color(1, Color(1, 0.42, 0.06, 0)); pt.color_ramp = gr
		else:  # duman
			q.size = Vector2(0.16, 0.16); pt.amount = 6; pt.lifetime = 2.5; pt.position.y = 0.25
			pt.direction = Vector3.UP; pt.spread = 20; pt.initial_velocity_min = 0.25; pt.initial_velocity_max = 0.4; pt.gravity = Vector3.ZERO
			var gr := Gradient.new(); gr.set_color(0, Color(0.54, 0.52, 0.5, 0.45)); gr.set_color(1, Color(0.54, 0.52, 0.5, 0)); pt.color_ramp = gr
		pt.mesh = q
func kamp_birak(k: Dictionary):
	k.erase("kampVardi"); k.gr.visible = true; k.gr.position.y = 0; k.bL.rotation.x = 0; k.bR.rotation.x = 0; k.kL.rotation.x = 0; k.kR.rotation.x = 0; k.bekle = 0.0
func kamp_koylu(k: Dictionary, i: int, dt: float) -> bool:
	var y = kamp_yeri_bul()
	if y == null: return false
	if kamp_g == null: kamp_kur()
	_kamp_kul = true
	var p := karo_poz(int(y.z) * WN + int(y.x)); var c := karo_poz(int(y.cz) * WN + int(y.cx))
	var ry := atan2(c.x - p.x, c.z - p.z); var f := Vector3(sin(ry), 0, cos(ry)); var sy := Vector3(cos(ry), 0, -sin(ry))
	kamp_g.position = p; kamp_g.rotation.y = ry
	var ates_p := p + f * 0.42 + sy * 0.04; var otur := p + f * 0.46 - sy * 0.2
	(kamp_g.get_node("ates") as Node3D).position = Vector3(0.04, 0, 0.42)
	if k.get("od") != null: oduncu_birak(k)
	var h := oyun_saati()
	if "--izintest" in OS.get_cmdline_user_args() and not k.has("kampVardi") and not kayit_v.has("_kmt"): kayit_v["_kmt"] = 1; k.gr.position = otur; hedef = p; kamera_guncelle(); print("KAMP ", p)
	if not k.get("kampVardi", false):
		k.gr.visible = true
		if koylu_yuru(k, otur, dt):
			k["kampVardi"] = true; kamp_g.visible = true; toz_kaldir(p)
			if Vector2(hedef.x - p.x, hedef.z - p.z).length() < 12:
				var ad := "Bir köylü"; var yl := (kayit_v.get("nufus", []) as Array).filter(func(q): return yas(q) >= YETISKIN_YAS and not q.get("asker", false))
				yl.sort_custom(func(a, b): return int(a.get("id", 0)) < int(b.get("id", 0)))
				if i < yl.size(): ad = str(yl[i]["ad"])
				bildir("⛺ %s izin gününde köyün kenarına çadır kurdu!" % ad)
		return true
	kamp_g.visible = true
	if h >= 21.5 or h < 6: k.gr.visible = false; return true  # çadırda uyuyor
	k.gr.visible = true; k.gr.position = Vector3(otur.x, -0.05, otur.z); k.gr.rotation.y = atan2(ates_p.x - otur.x, ates_p.z - otur.z)
	k.bL.rotation.x = -1.4; k.bR.rotation.x = -1.4; k.kR.rotation.x = -0.6 + sin(simdi_ms() / 1000.0 * 1.3) * 0.1; k.kL.rotation.x = -0.6
	return true
# --- web nakliyeAdim: sanayi zinciri — ham madde tarladan/ahırdan/ormandan kamyonla atölyeye gelir, ürün kamyonla ambara/otogara gider (yalnız görsel)
const NAKLIYE_MAX := 3
var nakliyeler := []
var nakliye_is := []
func nak_kaynak(girdi: Dictionary, hedef_b: Dictionary):
	var k: String = girdi.keys()[0] if not girdi.is_empty() else ""
	var tip := "ambar"
	if k != "":
		if VERI["ekin"].has(k) or k in ["misir", "bugday"]: tip = "tarla"
		elif k == "sut": tip = "ahir"
		elif k == "yumurta": tip = "kumes"
		elif k == "odun": tip = "oduncu"
		elif k == "cevher": tip = "maden"
	var m := bina_merkez(hedef_b); var en = null; var ed := 1e18
	for b in kayit_v["b"]:
		if b.get("insa") != null or is_same(b, hedef_b) or not (b["tip"] == tip or (tip != "ambar" and b["tip"] == "ambar")): continue
		var d: float = (0.0 if b["tip"] == tip else 1000.0) + (bina_merkez(b) - m).length_squared()
		if d < ed: ed = d; en = b
	return en
func nakliye_iste(nereden, nereye):
	if nereden == null or nereye == null or not kasaba_mi(): return
	if nakliye_is.size() < 6: nakliye_is.append([nereden, nereye])
func nakliye_adim(dt: float):
	if not nakliye_is.is_empty() and nakliyeler.size() < NAKLIYE_MAX and _etk.get("tur", "") == "":
		var is_: Array = nakliye_is.pop_front()
		if kayit_v["b"].has(is_[0]) and kayit_v["b"].has(is_[1]):
			var a := fen_arac("nakliye", 0.85); var y := sahne_yukle("nakliye_yuklu")
			if y: y.scale = Vector3.ONE * 0.85; y.rotation.y = PI; a.gr.add_child(y)
			a.gr.get_child(0).visible = false; a["yuk"] = y
			var kp := kapi_poz(is_[0]); a.poz = kp; a.gr.position = Vector3(kp.x, 0.035, kp.z); a.hedef = kapi_poz(is_[1])
			nakliyeler.append({"a": a, "is": is_, "faz": "git", "t": 0.0})
			if "--nakliyetest" in OS.get_cmdline_user_args(): print("NAKLIYE ", is_[0]["tip"], " -> ", is_[1]["tip"])
	for i in range(nakliyeler.size() - 1, -1, -1):
		var n: Dictionary = nakliyeler[i]; n.t += dt; var a: Dictionary = n.a
		if "--nakliyetest" in OS.get_cmdline_user_args() and i == 0: hedef = a.poz; kamera_guncelle()
		if n.faz == "git":
			if fen_sur(a, dt, 1.2) or n.t > 70: n.faz = "bosalt"; n.t = 0.0
		elif n.faz == "bosalt":
			if n.t > 2.5:
				if is_instance_valid(a.yuk): a.yuk.visible = false
				a.gr.get_child(0).visible = true; n.faz = "don"; n.t = 0.0; a.hedef = kamyon_bas(a.poz)
		elif fen_sur(a, dt, 1.3) or n.t > 70:
			a.gr.queue_free(); nakliyeler.remove_at(i)
# --- web imarAdim: kasabada imar alanlarında dönemin binası kendiliğinden yükselir (parası ve işçisi oyuncudan çıkmaz)
const IMAR := {"imar_konut": ["Konut", "🏘️"], "imar_carsi": ["Çarşı", "🛍️"], "imar_sanayi": ["Sanayi", "🏭"]}
var _imar_t := 0.0
func imar_sec(tip: String) -> Array:
	var lv := klv(); var buyuk := ilce_mi() or sehir_mi()
	if tip == "imar_konut": return ["rezidans" if buyuk and lv >= int(BINA_BILGI["rezidans"].get("lv", 1)) and randf() < 0.5 else "site"]
	if tip == "imar_carsi": return ["kahvehane"] if randf() < 0.35 else ["bakkal", "berber", "firin", "bakkal"]
	return ["fabrika"] if lv >= int(BINA_BILGI["fabrika"].get("lv", 1)) and randf() < 0.45 else ["demirci", "keresteci", "mandira", "demirci"]
func imar_talep(tip: String) -> float:
	if tip == "imar_konut": return 1.0 if nufus_kapasite() <= nufus_say() * 1.05 else 0.35
	if tip == "imar_sanayi": return 1.0 if int(tarim_durum()["issiz"]) > 0 else 0.4
	return 0.5
func yola_bak(b: Dictionary):
	if not (ev_mi(b["tip"]) or b["tip"] in ["lojman", "muhtar"]): return
	var sb: int = BOY.get(b["tip"], 1); var yon := [[0, 1], [1, 0], [0, -1], [-1, 0]]
	var kapi_yolda := func(r: int) -> bool:
		var dx: int = yon[r][0]; var dz: int = yon[r][1]
		for k in sb:
			var x: int = int(b["x"]) + sb if dx == 1 else (int(b["x"]) - 1 if dx == -1 else int(b["x"]) + k)
			var z: int = int(b["z"]) + sb if dz == 1 else (int(b["z"]) - 1 if dz == -1 else int(b["z"]) + k)
			var q = karo_bina.get(z * WN + x)
			if q is Dictionary and q["tip"] in YOL_TIP: return true
		return false
	if kapi_yolda.call(int(b.get("rot", 0))): return
	for r in 4:
		if kapi_yolda.call(r): b["rot"] = r; return
func imar_adim(dt: float):
	if kayit_v.is_empty(): return
	_imar_t += dt
	if _imar_t < (2.0 if "--imartest" in OS.get_cmdline_user_args() else 20.0): return
	_imar_t = 0.0
	var l := []
	for b in kayit_v["b"]:
		if IMAR.has(b["tip"]) and b.get("insa") == null and simdi_ms() > float(b.get("imarT", 0) if b.get("imarT") != null else 0): l.append(b)
	if l.is_empty(): return
	if "--imargor" in OS.get_cmdline_user_args(): hedef = bina_merkez(l[0]); kamera_guncelle(); return
	var b: Dictionary = l[randi() % l.size()]
	if randf() > imar_talep(b["tip"]) * 0.6 and not "--imartest" in OS.get_cmdline_user_args(): return
	var hd := imar_sec(b["tip"]); var alan: String = b["tip"]; var x0 := int(b["x"]); var z0 := int(b["z"])
	karo_isle(b, false); bina_kaldir_dunya(b); kayit_v["b"].erase(b)
	var yid := 1
	for q in kayit_v["b"]: yid = max(yid, int(q["id"]) + 1)
	var yeni := []
	if hd.size() == 1: yeni.append({"id": yid, "tip": hd[0], "x": x0, "z": z0, "rot": int(b.get("rot", 0)), "lv": 1, "imar": alan, "insa": {"t": 0.0, "top": float(BINA_BILGI[hd[0]].get("sure", 5)), "hedef": 1}})
	else:
		for i in hd.size(): yeni.append({"id": yid + i, "tip": hd[i], "x": x0 + (i % 2), "z": z0 + (i >> 1), "rot": 0, "lv": 1, "imar": alan, "insa": {"t": 0.0, "top": float(BINA_BILGI[hd[i]].get("sure", 5)), "hedef": 1}})
	for q in yeni: yola_bak(q); kayit_v["b"].append(q); karo_isle(q, true)
	for q in yeni: bina_ciz_tek(q)
	_say_k = []; toz_kaldir(Vector3(x0 + 1 - YARI, 0, z0 + 1 - YARI)); kayit_yaz_koy()
	if "--imartest" in OS.get_cmdline_user_args(): print("IMAR ", alan, " -> ", hd); hedef = Vector3(x0 + 1 - YARI, 0, z0 + 1 - YARI); kamera_guncelle()
	if simdi_ms() > float(kayit_v.get("imarGaz", 0) if kayit_v.get("imarGaz") != null else 0) + 10 * 60000:
		kayit_v["imarGaz"] = simdi_ms()
		var adlar := []
		for t in hd:
			var a: String = str(BINA_BILGI[t]["ad"]).to_lower()
			if not a in adlar: adlar.append(a)
		gazete("🏗️ %s %s alanında inşaat başladı: %s yükseliyor." % [IMAR[alan][1], IMAR[alan][0], str(BINA_BILGI[hd[0]]["ad"]) if hd.size() == 1 else ", ".join(adlar)])
# web .adEtiket: imamın adı ekran katmanında yeşil zeminli yuvarlak rozet (rgba(62,122,78,.9), beyaz kalın yazı)
var _rozet: PanelContainer = null
func imam_rozet(gr: Node3D, gor: bool):
	if _rozet == null:
		var cl := CanvasLayer.new(); cl.layer = 0; add_child(cl)
		_rozet = PanelContainer.new(); _rozet.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var st := StyleBoxFlat.new(); st.bg_color = Color(62 / 255.0, 122 / 255.0, 78 / 255.0, 0.9); st.set_corner_radius_all(18)
		st.content_margin_left = 15; st.content_margin_right = 15; st.content_margin_top = 4; st.content_margin_bottom = 4
		_rozet.add_theme_stylebox_override("panel", st)
		var l := Label.new(); l.text = "İmam Eray"; l.add_theme_font_size_override("font_size", 23); l.add_theme_color_override("font_color", Color.WHITE)
		l.add_theme_constant_override("outline_size", 2); l.add_theme_color_override("font_outline_color", Color.WHITE)  # kalın görünsün
		_rozet.add_child(l); cl.add_child(_rozet)
	var v := gr.global_position + Vector3(0, 0.5, 0)
	var ok := gor and mesafe < 26 and not kamera.is_position_behind(v)
	if ok:
		var p := kamera.unproject_position(v); var vs := get_viewport().get_visible_rect().size
		ok = p.x > -0.05 * vs.x and p.x < 1.05 * vs.x and p.y > -0.05 * vs.y and p.y < 1.05 * vs.y
		_rozet.position = p - _rozet.size / 2
	_rozet.visible = ok
# web #ekimPanel: "Ne ekelim?" — 4 sütun ekin kartları (ikon, ad, ⏱ süre, tohum altını), kilitliler gri; altta "Sadece bu tarla" / "Boş tarlaların hepsi"
func sure_kisa(sn: int) -> String: return ("%dsn" % sn) if sn < 60 else ("%d:%02d" % [sn / 60, sn % 60])
func ekim_ac(b: Dictionary):
	var liste := panel_alt("Ne ekelim?", "ekim", false)
	var bos: int = kayit_v["b"].filter(func(q): return q["tip"] == "tarla" and q.get("insa") == null and not q.get("ekin") is Dictionary).size()
	var hepsi: bool = kayit_v.get("ekimHepsi", false) == true and bos > 1
	var g := GridContainer.new(); g.columns = 4; g.add_theme_constant_override("h_separation", 16); g.add_theme_constant_override("v_separation", 18); liste.add_child(g)
	var tipler: Array = VERI["ekin"].keys(); tipler.sort_custom(func(a, c): return int(VERI["ekin"][a]["lv"]) < int(VERI["ekin"][c]["lv"]))
	for tip in tipler:
		var e: Dictionary = VERI["ekin"][tip]; var kilit: bool = int(e["lv"]) > klv()
		var kart := Button.new(); kart.custom_minimum_size = Vector2(0, 206); kart.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var st := StyleBoxFlat.new(); st.bg_color = Color.html("#fffaf0"); st.border_color = Color.html("#c9a868"); st.set_border_width_all(4); st.set_corner_radius_all(26); st.shadow_color = Color.html("#a8864c"); st.shadow_offset = Vector2(0, 6)
		var st2: StyleBoxFlat = st.duplicate(); st2.bg_color = Color.html("#f3ead6")
		for d in ["normal", "hover", "focus", "disabled"]: kart.add_theme_stylebox_override(d, st)
		kart.add_theme_stylebox_override("pressed", st2)
		var v := VBoxContainer.new(); v.set_anchors_preset(Control.PRESET_FULL_RECT); v.alignment = BoxContainer.ALIGNMENT_CENTER; v.add_theme_constant_override("separation", 0); v.mouse_filter = Control.MOUSE_FILTER_IGNORE; kart.add_child(v)
		var ik := urun_ikon(tip, 62); ik.size_flags_horizontal = Control.SIZE_SHRINK_CENTER; v.add_child(ik)
		var ad := etiket(v, urun_ad(tip), 25, Color.html("#4a3218")); ad.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; ad.autowrap_mode = TextServer.AUTOWRAP_OFF; ad.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var su := etiket(v, ("🔒 Seviye %d" % int(e["lv"])) if kilit else ("⏱ " + sure_kisa(int(e["sure"]))), 20, Color(0.29, 0.2, 0.09, 0.8)); su.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; su.autowrap_mode = TextServer.AUTOWRAP_OFF; su.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var mh := HBoxContainer.new(); mh.alignment = BoxContainer.ALIGNMENT_CENTER; mh.mouse_filter = Control.MOUSE_FILTER_IGNORE; v.add_child(mh)
		mh.add_child(urun_ikon("altin", 26)); var tl := etiket(mh, str(int(e["tohum"])), 25, Color.html("#4a3218")); tl.autowrap_mode = TextServer.AUTOWRAP_OFF; tl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		if kilit: kart.modulate = Color(0.75, 0.75, 0.75, 0.6)
		var tp: String = tip; var bb := b; var kl := kilit
		kart.pressed.connect(func():
			if kl: bildir("Seviye %d gerekir" % int(VERI["ekin"][tp]["lv"])); return
			ekim_yap(bb, tp, kayit_v.get("ekimHepsi", false) == true and bos > 1)
			if insa_panel: insa_panel.queue_free(); insa_panel = null)
		g.add_child(kart)
	var hb := HBoxContainer.new(); hb.add_theme_constant_override("separation", 12); liste.add_child(hb)
	var secenek := [["🌱 Sadece bu tarla", false]]
	if bos > 1: secenek.append(["Boş tarlaların hepsi (%d)" % bos, true])
	for d in secenek:
		var on: bool = d[1] == hepsi
		var tb := web_dugme(d[0], "#4fa83a" if on else "#fffaf0", "#ffffff" if on else "#4a3218"); tb.size_flags_horizontal = Control.SIZE_EXPAND_FILL; tb.custom_minimum_size.y = 72
		var h_: bool = d[1]; var bb_ := b
		tb.pressed.connect(func(): kayit_v["ekimHepsi"] = h_; ekim_ac(bb_)); hb.add_child(tb)
	var ah := HBoxContainer.new(); ah.add_theme_constant_override("separation", 12); liste.add_child(ah)
	var bb3 := b
	for d in [["↔ Taşı", func(): insa_panel.queue_free(); insa_panel = null; tasi_basla(bb3)], ["Yık", func(): insa_panel.queue_free(); insa_panel = null; bina_goster_dolu(bb3)]]:
		var x := Button.new(); x.text = d[0]; x.add_theme_font_size_override("font_size", 24); x.custom_minimum_size = Vector2(0, 60); x.size_flags_horizontal = Control.SIZE_EXPAND_FILL; x.pressed.connect(d[1]); web_stil(x); ah.add_child(x)
func bina_goster_dolu(b: Dictionary):
	# ekim paneli yerine tarlanın kendi panelini (Yık onayı) aç
	bilgi_baslik.text = str(BINA_BILGI["tarla"]["ad"]); bilgi_yazi.text = str(BINA_BILGI["tarla"]["acik"]); secili_b = b
	for c in eylem_kutu.get_children(): c.queue_free()
	yik_sor(b); bilgi_panel.visible = true; call_deferred("bilgi_boyut")
# web gocPencere: keyif çipine dokununca "Gelen ve giden aileler" — sayı değil sebepler
func goc_hafta() -> Array:
	var gel := 0; var git := 0; var g := gun_no()
	for x in (kayit_v.get("gocLog", []) if kayit_v.get("gocLog") is Array else []):
		if int(x["g"]) > g - 7:
			if x["t"] == "+": gel += int(x["n"])
			else: git += int(x["n"])
	return [gel, git]
func goc_pencere():
	var m := memnuniyet(); var h := goc_hafta()
	var iyi: Array = (m["l"] as Array).filter(func(x): return float(x[0]) > 0); var kotu: Array = (m["l"] as Array).filter(func(x): return float(x[0]) < 0)
	var st := statu_adi(); var yer := "Köye" if st == "Köy" else ("Kasabaya" if st == "Kasaba" else "Buraya")
	var puan := float(m["puan"])
	var durum_ := "😟 Huzursuzluk var: aileler eşyasını toplayıp gitmeye başlayabilir. Sebebi düzeltirsen kalırlar." if puan < GOC_SINIR else ("🏠 Evler dolu: yeni aileler ev bekliyor. Ev kur ya da büyüt." if nufus_kapasite() <= nufus_say() else ("😀 Herkes halinden memnun: aileler hızla geliyor." if puan >= 80 else "🙂 Aileler geliyor. Eksik binaları kurarsan daha hızlı gelirler."))
	var sat := ["Bu hafta: " + ((noktali(h[0]) + " aile geldi") if h[0] > 0 else "gelen aile yok") + ((", %d aile göçtü" % h[1]) if h[1] > 0 else "") + ".", durum_]
	if not kotu.is_empty(): sat.append("Şikâyetler: " + " · ".join(kotu.map(func(x): return str(x[1]))))
	if not iyi.is_empty(): sat.append("%s çeken şeyler: " % yer + " · ".join(iyi.map(func(x): return str(x[1]).split(" (")[0])))
	var ek: Array = m["eksik"]
	if not ek.is_empty(): sat.append("Kurulursa daha çok aile gelir: " + " · ".join(ek.slice(0, 5).map(func(x): return str(x[2]))))
	modal_ac("Gelen ve giden aileler", sat, [["Tamam", func(): pass, "gri"]], "kamyon")
# web kaliteMenu/kaliteUygula: Otomatik / Yüksek / Orta / Düşük — çözünürlük ölçeği ve gölge haritası; seçim cihaza yazılır (köy kaydına değil, web'de de localStorage'da)
const KALITE := {"yuksek": {"ad": "Yüksek", "olcek": 1.0, "golge": 2048}, "orta": {"ad": "Orta", "olcek": 0.75, "golge": 1024}, "dusuk": {"ad": "Düşük", "olcek": 0.55, "golge": 1024}}
var kalite_secim := "oto"
var kalite_akt := "yuksek"
var _fps_t := 0.0
var _fps_n := 0
func kalite_yukle():
	var f := FileAccess.open("user://ayar.json", FileAccess.READ)
	if f:
		var d = JSON.parse_string(f.get_as_text())
		if d is Dictionary and d.get("kalite") in ["oto", "yuksek", "orta", "dusuk"]: kalite_secim = d["kalite"]
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--kalite="): kalite_secim = a.substr(9)
	kalite_uygula("yuksek" if kalite_secim == "oto" else kalite_secim)
func kalite_uygula(k: String):
	kalite_akt = k; var q: Dictionary = KALITE[k]
	get_viewport().scaling_3d_scale = float(q["olcek"])
	RenderingServer.directional_shadow_atlas_set_size(int(q["golge"]), true)
func kalite_adim(dt: float):
	if kalite_secim != "oto" or kalite_akt == "dusuk": return
	_fps_t += dt; _fps_n += 1
	if _fps_t >= 3.0:
		var fps := _fps_n / _fps_t; _fps_t = 0.0; _fps_n = 0
		if fps < 40 and Engine.get_process_frames() > 300: kalite_uygula("orta" if kalite_akt == "yuksek" else "dusuk")
func kalite_menu():
	var s := func(k: String) -> String: return ("✓ " if kalite_secim == k else "") + ("Otomatik (şu an %s)" % KALITE[kalite_akt]["ad"] if k == "oto" else str(KALITE[k]["ad"]))
	var sec := func(k: String):
		kalite_secim = k
		var f := FileAccess.open("user://ayar.json", FileAccess.WRITE); if f: f.store_string(JSON.stringify({"kalite": k}))
		kalite_uygula("yuksek" if k == "oto" else k); bildir("Grafik: " + ("Otomatik" if k == "oto" else str(KALITE[k]["ad"])))
	modal_ac("🎨 Grafik kalitesi", ["Oyun kasıyorsa Düşük seç. Otomatik, telefon zorlanınca kaliteyi kendisi düşürür."], [
		[s.call("oto"), func(): sec.call("oto")], [s.call("yuksek"), func(): sec.call("yuksek"), true], [s.call("orta"), func(): sec.call("orta"), true], [s.call("dusuk"), func(): sec.call("dusuk"), true]])
# --- web dereCizBasla/dereNokta/dereHesap/dereUygula: oyuncu derenin yeni yatağını çizer; dere son noktadan denize akar
var dere_ciz := {}
var _dere_bar: PanelContainer = null
var _dere_g: Node3D = null
func dere_gecer(i: int) -> bool:
	var t := int(arazi_t[i])
	if not (t >= 1 and t <= 4): return false
	var b = karo_bina.get(i)
	return b == null or b["tip"] in ["cit", "lamba"]
func dere_yolu(ax: int, az: int, bx: int, bz: int, denize := false):
	# 4 komşulu en kısa yol (binaların ve dağın etrafından); web ile aynı maliyet: çayır/dere 1, orman/kaya 1.6
	var R := 40; var x0: int = max(0, min(ax, bx) - R); var z0: int = max(0, min(az, bz) - R); var x1: int = min(WN - 1, max(ax, bx) + R); var z1: int = min(WN - 1, max(az, bz) + R)
	var g := {}; var ata := {}; var s0 := az * WN + ax; var hd := -1 if denize else bz * WN + bx
	g[s0] = 0.0; var q := [[0.0, s0]]; var son := -1; var say := 0
	while not q.is_empty() and say < 20000:
		say += 1
		var m := 0
		for j in range(1, q.size()):
			if q[j][0] < q[m][0]: m = j
		var e: Array = q[m]; q.remove_at(m); var d: float = e[0]; var c: int = e[1]
		if d > float(g.get(c, INF)): continue
		if c == hd or (denize and int(arazi_t[c]) == 0): son = c; break
		var cx := c % WN; var cz := c / WN
		for dd in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
			var nx: int = cx + dd[0]; var nz: int = cz + dd[1]
			if nx < x0 or nz < z0 or nx > x1 or nz > z1: continue
			var ni := nz * WN + nx
			if not (ni == hd or (denize and int(arazi_t[ni]) == 0) or dere_gecer(ni)): continue
			var nd := d + (1.0 if int(arazi_t[ni]) in [1, 4] else 1.6)
			if nd < float(g.get(ni, INF)): g[ni] = nd; ata[ni] = c; q.append([nd, ni])
	if son < 0: return null
	var l := []; var c2 := son
	while true:
		if int(arazi_t[c2]) != 0: l.push_front(c2)
		if c2 == s0 or not ata.has(c2): break
		c2 = ata[c2]
	return l
func dere_hesap():
	var n: Array = dere_ciz.get("noktalar", [])
	if n.is_empty(): return []
	var yol := [n[0]]
	for k in range(1, n.size()):
		var p = dere_yolu(int(n[k - 1]) % WN, int(n[k - 1]) / WN, int(n[k]) % WN, int(n[k]) / WN)
		if p == null: return null
		yol += (p as Array).slice(1)
	var sn: int = yol[-1]; var dz = dere_yolu(sn % WN, sn / WN, 0, 0, true)
	if dz != null: yol += (dz as Array).slice(1)
	var tek := []
	for v in yol:
		if not v in tek: tek.append(v)
	return tek
func dere_onizle():
	if _dere_g: _dere_g.queue_free(); _dere_g = null
	if dere_ciz.is_empty(): return
	_dere_g = Node3D.new(); add_child(_dere_g)
	var yol = dere_hesap(); if yol == null: yol = []
	var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mt.albedo_color = Color(0.25, 0.6, 0.95, 0.55)
	var q := PlaneMesh.new(); q.size = Vector2(0.92, 0.92); q.material = mt
	var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = q; mm.instance_count = (yol as Array).size()
	for j in (yol as Array).size(): mm.set_instance_transform(j, Transform3D(Basis(), karo_poz(int(yol[j])) + Vector3(0, 0.05, 0)))
	var mi := MultiMeshInstance3D.new(); mi.multimesh = mm; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; _dere_g.add_child(mi)
	var nm := StandardMaterial3D.new(); nm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; nm.albedo_color = Color(1, 1, 1)
	for i in dere_ciz["noktalar"]:
		var cy := CylinderMesh.new(); cy.top_radius = 0.28; cy.bottom_radius = 0.28; cy.height = 0.02; cy.radial_segments = 16; cy.material = nm
		var c := MeshInstance3D.new(); c.mesh = cy; c.position = karo_poz(int(i)) + Vector3(0, 0.07, 0); _dere_g.add_child(c)
	if _dere_bar: (_dere_bar.find_child("bilgi", true, false) as Label).text = ("%d nokta · %d kare dere (denize kadar)" % [dere_ciz["noktalar"].size(), (yol as Array).size()]) if dere_ciz["noktalar"].size() > 0 else "Derenin başlayacağı yere dokun, sonra geçeceği yerlere sırayla dokun."
func dere_ciz_basla():
	if insa_panel: insa_panel.queue_free(); insa_panel = null
	bilgi_panel.visible = false; dere_ciz = {"noktalar": []}
	if _dere_bar == null:
		_dere_bar = PanelContainer.new(); _dere_bar.set_anchors_preset(Control.PRESET_BOTTOM_WIDE); _dere_bar.offset_bottom = -24; _dere_bar.offset_left = 16; _dere_bar.offset_right = -16; _dere_bar.grow_vertical = Control.GROW_DIRECTION_BEGIN
		var st := StyleBoxFlat.new(); st.bg_color = Color.html("#efe0bc"); st.border_color = Color.html("#b9862a"); st.set_border_width_all(4); st.set_corner_radius_all(26); st.content_margin_left = 20; st.content_margin_right = 20; st.content_margin_top = 14; st.content_margin_bottom = 14
		_dere_bar.add_theme_stylebox_override("panel", st); _kok_cl.add_child(_dere_bar); _dere_bar.z_index = 40
		var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 8); _dere_bar.add_child(v)
		etiket(v, "Dereyi taşı", 30, Color.html("#4a3218"))
		var bl := etiket(v, "", 22, Color(0.29, 0.2, 0.09, 0.85)); bl.name = "bilgi"
		var h := HBoxContainer.new(); h.add_theme_constant_override("separation", 12); v.add_child(h)
		for d in [["↶ Geri", "#6b5a48", func(): if not dere_ciz.is_empty() and dere_ciz["noktalar"].size() > 0: dere_ciz["noktalar"].pop_back(); dere_onizle()], ["✕", "#d9503e", func(): dere_bitir()], ["Tamam", "#4fa83a", func(): dere_uygula()]]:
			var b := web_dugme(d[0], d[1], "#ffffff"); b.size_flags_horizontal = Control.SIZE_EXPAND_FILL; b.custom_minimum_size.y = 70; b.pressed.connect(d[2]); h.add_child(b)
	_dere_bar.visible = true; dere_onizle(); rehber_guncelle(); bildir("🏞️ Derenin geçeceği yerlere sırayla dokun; dere son noktadan denize akar.")
func dere_nokta(x: int, z: int):
	if x < 0 or z < 0 or x >= WN or z >= WN: return
	var i := z * WN + x
	if int(arazi_t[i]) in [0, 5]: bildir("Denize ya da dağa olmaz"); return
	if not dere_gecer(i): bildir("Binanın üstüne olmaz"); return
	dere_ciz["noktalar"].append(i)
	if dere_hesap() == null: dere_ciz["noktalar"].pop_back(); bildir("Buraya yol bulunamadı, binaların arasından geçemiyor"); return
	ses("tik"); dere_onizle()
func dere_bitir():
	dere_ciz = {}
	if _dere_g: _dere_g.queue_free(); _dere_g = null
	if _dere_bar: _dere_bar.visible = false
func dere_uygula():
	var yol = dere_hesap() if not dere_ciz.is_empty() else null
	if yol == null or (yol as Array).size() < 3: bildir("En az bir nokta koy"); return
	var yeni := {}
	for i in yol: yeni[int(i)] = true
	for i in WN * WN:
		if int(arazi_t[i]) == 4 and not yeni.has(i): arazi_t[i] = 1   # eski yatak çayır olur
	var kop: Array = kayit_v["b"].filter(func(b): return b["tip"] == "kopru" and not yeni.has(int(b["z"]) * WN + int(b["x"])))
	for b in kop: kayit_v["b"].erase(b)
	if kop.size() > 0: kayit_v["res"]["odun"] = float(kayit_v["res"].get("odun", 0)) + kop.size() * 12
	for i in yol:
		arazi_t[int(i)] = 4
		if kayit_v.get("k") is Dictionary: (kayit_v["k"] as Dictionary).erase(str(i))
	kayit_v["t"] = arazi_t; kayit_v["irmak"] = {"yol": yol, "golet": [], "selale": null}
	kayit_yaz_koy()
	bildir("🏞️ Dere yeni yatağına aktı!" + ((" Kuruda kalan %d köprü söküldü, odunu geri geldi." % kop.size()) if kop.size() > 0 else ""))
	dere_bitir()
	if kayit_adi == "ornek": get_tree().call_deferred("reload_current_scene")  # arazi ve dere ağı kayıttan yeniden kurulur
	else: print("DERE uygulandı ", (yol as Array).size(), " kare (test kaydı, yeniden kurulmadı)")
# --- web koyluKarti/koyluBul: köylüye dokununca kart — ad, yaş, iş, meslek, haftalık izin, evli/bekâr, askerlik, aracı, birikimi; "Takip et"
const MESLEK := {"oduncu": "Oduncu", "maden": "Madenci", "ocak": "Taşçı", "balikci": "Balıkçı", "iskele": "Balıkçı", "firin": "Fırıncı", "degirmen": "Değirmenci", "mandira": "Mandıracı", "demirci": "Demirci", "kahvehane": "Kahveci", "bakkal": "Bakkal", "berber": "Berber", "dokuma": "Dokumacı", "keresteci": "Keresteci", "kovan": "Arıcı", "ahir": "Hayvancı", "agil": "Çoban", "kumes": "Tavukçu", "tarla": "Çiftçi", "atcilik": "Seyis", "okul": "Öğretmen", "saglik": "Sağlıkçı", "karakol": "Polis", "itfaiye": "İtfaiyeci", "benzinlik": "Pompacı", "kuyumcu": "Kuyumcu", "elektrikci": "Elektrikçi", "bobinaj": "Bobinajcı", "torna": "Tornacı", "cnc": "CNC ustası", "fabrika": "Fabrika işçisi", "hamam": "Tellak", "han": "Hancı", "cami": "İmam", "muhtar": "Muhtar", "muhasebe": "Mali müşavir", "bayi": "Bayi", "dayibasi": "Dayıbaşı", "lise": "Öğretmen", "belediye": "Memur", "otogar": "Şoför", "esnafodasi": "Oda memuru", "mezarlik": "Bekçi", "park": "Bahçıvan", "sera": "Seracı", "elma": "Bahçıvan", "armut": "Bahçıvan", "bahce": "Bahçıvan", "pazar": "Pazarcı", "hal": "Komisyoncu", "sifa": "Şifacı"}
const IZIN_AD := {"kamp": "kampa gitti", "kahve": "kahvede dinleniyor", "balik": "derede balık tutuyor", "ziyaret": "akraba/komşu ziyaretinde", "gezinti": "köyde geziniyor", "dinlen": "evde dinleniyor"}
var takip_k = null
func koylu_bul(ekran: Vector2):
	var o := kamera.project_ray_origin(ekran); var d := kamera.project_ray_normal(ekran)
	var en = null; var ed := 0.35
	for k in koyluler + cocuklar:
		if not k.gr.visible: continue
		var p: Vector3 = k.gr.global_position + Vector3(0, 0.15, 0)
		var t: float = max(0.0, (p - o).dot(d)); var dd := (o + d * t).distance_to(p)
		if dd < ed: ed = dd; en = k
	return en
func koylu_kisi(k: Dictionary):
	if k.get("cocuk", false): return k.get("kisi")
	var i := koyluler.find(k)
	# köylünün modeli tek sırada erkek, çift sırada kadın: kartta da aynı cinsiyetten biri (id sırasıyla)
	# emekliyse yaşlılardan, çalışıyorsa yaşlı olmayanlardan — kart ile "Emekli" yazısı tutarlı olsun
	var cins := "k" if i % 2 == 1 else "e"; var yasli: bool = k.get("yasli", false)
	var l := (kayit_v.get("nufus", []) as Array).filter(func(q): return yas(q) >= YETISKIN_YAS and not q.get("asker", false) and q.get("cins") == cins and (yas(q) >= YASLI_YAS) == yasli)
	l.sort_custom(func(a, b): return int(a.get("id", 0)) < int(b.get("id", 0)))
	var sira := 0
	for j in i:
		if j % 2 == i % 2 and koyluler[j].get("yasli", false) == yasli: sira += 1
	return l[sira] if sira < l.size() else null
func koylu_karti(k: Dictionary):
	var kisi = koylu_kisi(k); var i := koyluler.find(k); var cocuk: bool = k.get("cocuk", false); var yasli: bool = k.get("yasli", false)
	var kp_: Array = kayit_v.get("kp", []) if kayit_v.get("kp") is Array else []
	var kp: Dictionary = kp_[i] if i >= 0 and i < kp_.size() and kp_[i] is Dictionary else {}
	var isb = k.get("isB")
	var is_ := "🧓 Emekli: çalışmıyor, kahvede, bahçede, torunlarıyla vakit geçiriyor" if yasli and not cocuk else ("🏖️ Bugün izinli, gezip dinleniyor" if i >= 0 and izinli(i) and not cocuk else (str(BINA_BILGI[isb["tip"]]["ad"]) if isb != null else ("Öğrenci" if cocuk else "Boşta")))
	var sat := []
	if kisi is Dictionary: sat.append("%d yaşında · %s" % [yas(kisi), "Kadın" if kisi["cins"] == "k" else "Erkek"])
	sat.append(is_)
	if not cocuk and not yasli:
		var mes := ""
		if kp.get("bicer"): mes = "Biçerdöverci"
		elif kp.get("traktor"): mes = "Traktörcü"
		elif kp.get("araba"): mes = "At arabacı"
		elif isb != null: mes = MESLEK.get(isb["tip"], str(BINA_BILGI[isb["tip"]]["ad"]) + " çalışanı") + (" (arabalı)" if kp.get("oto") else "")
		elif i % 2 == 1: mes = "Ev hanımı"
		else: mes = "🔎 İş arıyor (yeni iş yeri kurulunca çalışır)"
		sat.append("Mesleği: " + mes)
		if i >= 0: sat.append("Haftalık izni: " + GUN_ADI[izin_gunu(i)] + ((" · bugün izinli: " + IZIN_AD.get(izin_plan(i), "")) if izin_plan(i) != "" else ""))
	if kisi is Dictionary:
		var es = kisi_bul(kisi["es"]) if kisi.get("es") != null else null
		if es is Dictionary: sat.append("%s ile evli" % es["ad"])
		elif yas(kisi) >= 20: sat.append("Bekâr")
		if kisi["cins"] == "e" and yas(kisi) >= 18: sat.append("Askerliğini yaptı" if kisi.get("askerlikBitti") == true else "Askerlik yaşı bekleniyor")
	var arac := "Biçerdöveri ve traktörü var" if kp.get("bicer") else ("Traktörü var" if kp.get("traktor") else ("At arabacı" if kp.get("araba") else ("Atı var" if kp.get("at") else ("🚗 Otomobili var" if kp.get("oto") else ("🏍️ Motosikleti var" if kp.get("binek") == "motor" else ("🚲 Bisikleti var" if kp.get("binek") == "bisiklet" else ""))))))
	if arac != "": sat.append(arac)
	if kp.get("para") != null and not cocuk: sat.append("Birikimi: %d" % int(floor(float(kp["para"]))))
	var ik := "kisi_e"
	if kisi is Dictionary:
		var y := yas(kisi); var kad: bool = kisi["cins"] == "k"
		ik = ("kisi_ky" if kad else "kisi_ey") if y >= YASLI_YAS else (("kisi_kc" if kad else "kisi_ec") if y < YETISKIN_YAS else ("kisi_k" if kad else "kisi_e"))
	var kk := k
	modal_ac(str(kisi["ad"]) if kisi is Dictionary else "Köylü", sat, [["Takip et", func(): takip_k = kk; mesafe = min(mesafe, 9.0); kamera_guncelle(); bildir("%s takip ediliyor. Haritayı kaydırınca bırakır." % (str(kisi["ad"]) if kisi is Dictionary else "Köylü"))], ["Tamam", func(): pass, "gri"]], ik)
# --- web koyPlaniYap/planCiz/planOner/planYollariYap/planAc: muhtarın köy planı (ilçede belediyenin imar planı) — yeni yollar, ev arsaları, tarla yerleri
const PLAN_DISI := ["yol", "asfalt", "kopru", "cit", "lamba", "tarla", "bahce", "elma", "armut", "mezarlik2", "liman"]
var _plan_g: Node3D = null
var plan_gorunur := false
func plan_merkez():
	var bel = null; var mh = null
	for b in kayit_v["b"]:
		if b.get("insa") != null: continue
		if b["tip"] == "belediye" and bel == null: bel = b
		elif b["tip"] == "muhtar" and mh == null: mh = b
	if ilce_mi() and bel != null: return bel
	return mh if mh != null else bel
func plan_kapi(b: Dictionary) -> Vector2i: var kp := kapi_poz(b); return Vector2i(int(floor(kp.x + YARI)), int(floor(kp.z + YARI)))
func _plan_dolu(i: int) -> bool:
	var b = karo_bina.get(i); return b != null and not b["tip"] in ["cit", "lamba"]
func koy_plani_yap():
	var mh = plan_merkez(); if mh == null: return null
	var yol_mu := {}
	for b in kayit_v["b"]:
		if b["tip"] in ["yol", "asfalt", "kopru"]: yol_mu[int(b["z"]) * WN + int(b["x"])] = true
	var ag := yol_mu.duplicate(); var yeni := {}; var mk := plan_kapi(mh); ag[mk.y * WN + mk.x] = true
	var bos := func(i: int) -> bool: return int(arazi_t[i]) == 1 and not _plan_dolu(i) and karo_acik(i)
	var gecer := func(i: int) -> bool: return int(arazi_t[i]) in [2, 3] and not _plan_dolu(i) and karo_acik(i)
	var hedefler := []
	for b in kayit_v["b"]:
		if b["tip"] in PLAN_DISI or is_same(b, mh): continue
		var k := plan_kapi(b); hedefler.append([Vector2(k.x - mk.x, k.y - mk.y).length(), k])
	hedefler.sort_custom(func(a, c): return a[0] < c[0])
	for h in hedefler:
		var sk: Vector2i = h[1]
		if sk.x < 0 or sk.y < 0 or sk.x >= WN or sk.y >= WN: continue
		var si := sk.y * WN + sk.x
		if ag.has(si) or (not bos.call(si) and not gecer.call(si) and not yol_mu.has(si)): continue
		var R := 26; var x0: int = max(0, sk.x - R); var z0: int = max(0, sk.y - R); var x1: int = min(WN - 1, sk.x + R); var z1: int = min(WN - 1, sk.y + R)
		var g := {si: 0.0}; var ata := {}; var q := [[0.0, si]]; var son := -1
		while not q.is_empty():
			var m := 0
			for j in range(1, q.size()):
				if q[j][0] < q[m][0]: m = j
			var e: Array = q[m]; q.remove_at(m); var d: float = e[0]; var c: int = e[1]
			if d > float(g.get(c, INF)): continue
			if ag.has(c): son = c; break
			var cx := c % WN; var cz := c / WN
			for dd in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
				var nx: int = cx + dd[0]; var nz: int = cz + dd[1]
				if nx < x0 or nz < z0 or nx > x1 or nz > z1: continue
				var ni := nz * WN + nx
				var mal := 0.3 if ag.has(ni) else (1.0 if bos.call(ni) else (2.2 if gecer.call(ni) else INF))
				if mal == INF: continue
				var nd := d + mal + (0.4 if dd[0] != 0 and ata.has(c) and abs(int(ata[c]) - c) != 1 else 0.0)  # dönüş cezası: düz yollar
				if nd < float(g.get(ni, INF)): g[ni] = nd; ata[ni] = c; q.append([nd, ni])
			if q.size() > 4000: break
		if son < 0: continue
		var c2 := son
		while true:
			if not ag.has(c2): ag[c2] = true; if not yol_mu.has(c2): yeni[c2] = true
			if c2 == si or not ata.has(c2): break
			c2 = ata[c2]
		if yeni.size() > 160: break
	# ev arsaları ve tarla yerleri: yol kenarında, merkeze yakın
	var tutulan := ag.duplicate()
	var komsu_yol := func(i: int) -> bool:
		var x := i % WN; var z := i / WN
		for dd in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
			if ag.has((z + dd[1]) * WN + x + dd[0]): return true
		return false
	var aday := []
	for z in range(max(0, mk.y - 16), min(WN - 1, mk.y + 16) + 1):
		for x in range(max(0, mk.x - 16), min(WN - 1, mk.x + 16) + 1):
			var i := z * WN + x
			if bos.call(i) and not tutulan.has(i) and komsu_yol.call(i): aday.append([Vector2(x - mk.x, z - mk.y).length(), i])
	aday.sort_custom(func(a, c): return a[0] < c[0])
	var ev := []; var tarla := []
	var yakin := func(i: int, l: Array) -> bool:
		for j in l:
			if abs(int(j) % WN - i % WN) <= 1 and abs(int(j) / WN - i / WN) <= 1: return true
		return false
	for a in aday:
		if ev.size() >= 10: break
		if a[0] < 10 and not yakin.call(int(a[1]), ev): ev.append(int(a[1])); tutulan[int(a[1])] = true
	for a in aday:
		if tarla.size() >= 12: break
		var i: int = a[1]
		if a[0] < 5 or tutulan.has(i): continue
		var x := i % WN; var z := i / WN
		if x + 1 >= WN or z + 1 >= WN: continue
		var blok := [i, i + 1, i + WN, i + WN + 1]; var ok := true
		for j in blok:
			if not bos.call(j) or tutulan.has(j): ok = false
		if not ok: continue
		for j in blok: tarla.append(j); tutulan[j] = true
	kayit_v["plan"] = {"yol": yeni.keys(), "ev": ev, "tarla": tarla, "gun": gun_no()}; plan_ciz(); kayit_yaz_koy()
	return kayit_v["plan"]
func plan_ciz():
	if _plan_g: _plan_g.queue_free(); _plan_g = null
	var P = kayit_v.get("plan")
	if not P is Dictionary or not plan_gorunur: return
	_plan_g = Node3D.new(); add_child(_plan_g)
	var renk := {"yol": Color(0.55, 0.38, 0.2, 0.6), "ev": Color(0.95, 0.8, 0.2, 0.55), "tarla": Color(0.35, 0.75, 0.25, 0.55)}
	for tur in ["yol", "ev", "tarla"]:
		var l: Array = (P.get(tur, []) as Array).filter(func(i): return not _plan_dolu(int(i)) and int(arazi_t[int(i)]) >= 1 and int(arazi_t[int(i)]) <= 3 and not yol_serit.has(int(i)))
		P[tur] = l
		if l.is_empty(): continue
		var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mt.albedo_color = renk[tur]
		var q := PlaneMesh.new(); q.size = Vector2(0.94, 0.94); q.material = mt
		var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = q; mm.instance_count = l.size()
		for j in l.size(): mm.set_instance_transform(j, Transform3D(Basis(), karo_poz(int(l[j])) + Vector3(0, 0.04, 0)))
		var mi := MultiMeshInstance3D.new(); mi.multimesh = mm; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; _plan_g.add_child(mi)
	if (P["yol"] as Array).is_empty() and (P["ev"] as Array).is_empty() and (P["tarla"] as Array).is_empty(): kayit_v["plan"] = null
func plan_oner(tip: String, x: int, z: int):
	var P = kayit_v.get("plan"); var konut := ev_mi(tip) and tip != "cadir"
	if not P is Dictionary or (not konut and tip != "tarla"): return null
	var l: Array = (P["ev"] if konut else P["tarla"]).filter(func(i): return yer_uygun(int(i) % WN, int(i) / WN, BOY.get(tip, 1)))
	if l.is_empty(): return null
	l.sort_custom(func(a, c): return Vector2(int(a) % WN - x, int(a) / WN - z).length() < Vector2(int(c) % WN - x, int(c) / WN - z).length())
	return Vector2i(int(l[0]) % WN, int(l[0]) / WN)
func plan_yollari_yap() -> int:
	var P = kayit_v.get("plan"); if not P is Dictionary or (P["yol"] as Array).is_empty(): return 0
	var yt := "asfalt" if kasaba_mi() else "yol"
	var l: Array = (P["yol"] as Array).filter(func(i): return not _plan_dolu(int(i)) and int(arazi_t[int(i)]) in [1, 2, 3] and karo_acik(int(i)))
	if l.is_empty(): return 0
	var bedel := {}
	for r in BINA_BILGI[yt]["cost"]: bedel[r] = float(BINA_BILGI[yt]["cost"][r]) * l.size()
	if not yeter(bedel): eksik_goster(bedel, "Asfalt için malzeme yetmiyor" if yt == "asfalt" else "Yollar için altın yetmiyor"); return -1
	for r in bedel: kayit_v["res"][r] = float(kayit_v["res"][r]) - float(bedel[r])
	var yid := 1
	for q in kayit_v["b"]: yid = max(yid, int(q["id"]) + 1)
	for i in l:
		var ii := int(i)
		if int(arazi_t[ii]) == 2: kayit_v["res"]["odun"] = float(kayit_v["res"]["odun"]) + 3
		if int(arazi_t[ii]) == 3: kayit_v["res"]["tas"] = float(kayit_v["res"]["tas"]) + 2
		if int(arazi_t[ii]) in [2, 3]: arazi_t[ii] = 1; temizle_karolar(ii % WN, ii / WN, 1)
		var b := {"id": yid, "tip": yt, "x": ii % WN, "z": ii / WN, "rot": 0, "lv": 1, "insa": null}; yid += 1
		kayit_v["b"].append(b); karo_bina[ii] = b; yol_serit[ii] = b
	P["yol"] = []; _say_k = []; yol_yenile(); plan_ciz(); hesapla(); ust_guncelle(); kayit_yaz_koy()
	return l.size()
func plan_ac():
	var P = koy_plani_yap()
	if P == null: bildir("Önce muhtarlık lazım"); return
	plan_gorunur = true; plan_ciz(); bilgi_panel.visible = false
	var mh = plan_merkez(); var bel: bool = mh != null and mh["tip"] == "belediye"
	if mh != null: hedef = bina_merkez(mh); mesafe = 26.0; kamera_guncelle()
	var sat := [("Belediye imar müdürlüğü ilçeyi dolaştı, imar planını çizdi:" if bel else "Muhtar köyü dolaştı, haritaya işaretledi:"),
		"Kahverengi: %d kare yeni yol — evleri, dükkânları %s bağlar (ağaç ve kaya varsa kesilir)" % [P["yol"].size(), "belediyeye" if bel else "muhtarlığa"],
		"Sarı: %d ev arsası — yol kenarında, köyün içinde" % P["ev"].size(),
		"Yeşil: %d kare tarla yeri — köyün biraz dışında, yol kenarında" % P["tarla"].size(),
		"Ev ya da tarla kurarken yerleştirme kendiliğinden en yakın arsaya gelir. Plan, sen kurdukça haritadan silinir."]
	var dug := []
	if P["yol"].size() > 0:
		var c: Dictionary = BINA_BILGI["asfalt"]["cost"]
		dug.append([("🛣️ Asfalt yolları yaptır (%d altın, %d taş)" % [P["yol"].size() * int(c.get("altin", 0)), P["yol"].size() * int(c.get("tas", 0))]) if kasaba_mi() else ("🛣️ Yolları yaptır (%d altın)" % (P["yol"].size() * int(BINA_BILGI["yol"]["cost"].get("altin", 1)))), func():
			var n := plan_yollari_yap()
			if n > 0: bildir("%s %d kare yolu yaptırıyor" % ["Belediye" if bel else "Muhtar", n])])
	dug.append(["Haritada bak", func(): pass, "gri"])
	dug.append(["Planı sil", func(): kayit_v["plan"] = null; plan_ciz(); kayit_yaz_koy(), "gri"])
	modal_ac(("Belediyenin imar planı" if bel else "Muhtarın köy planı"), sat, dug)
# --- web eksikGoster/eksikBalon/nereden: "Malzeme eksik" penceresi — eksik kalemler ve nereden bulunur
func nereden(r: String) -> String:
	if r == "odun": return "Ağaca dokun, köylüler baltayla kesip getirir. Oduncu kurarsan o da keser."
	if r == "tas": return "Kayaya dokun, köylüler kırıp getirir. Taş Ocağı da kendiliğinden taş çıkarır."
	if r == "altin": return "Siparişleri teslim et ya da Ambar'dan ürün sat."
	if r == "alet": return "Demirci'de odun ve taştan yapılır. İnşa → Üretim → Demirci (seviye 3)."
	if VERI["ekin"].has(r): return "Tarlaya " + urun_ad(r).to_lower() + " ek, olgunlaşınca biç."
	for t in VERI["hayvan"]:
		if VERI["hayvan"][t]["urun"] == r: return str(BINA_BILGI[t]["ad"]) + "'daki hayvanları " + urun_ad(VERI["hayvan"][t]["yem"]).to_lower() + " ile besle."
	for t in VERI["tarif"]:
		for q in VERI["tarif"][t]:
			if q["urun"] == r: return str(BINA_BILGI[t]["ad"]) + "'da yapılır: " + " + ".join(q["girdi"].keys().map(func(k): return "%d %s" % [int(q["girdi"][k]), urun_ad(k).to_lower()])) + "."
	for t in VERI.get("agac", {}):
		if VERI["agac"][t]["urun"] == r: return str(BINA_BILGI[t]["ad"]) + " kur, ara ara meyve verir."
	for t in VERI.get("topla", {}):
		if VERI["topla"][t]["urun"] == r: return str(BINA_BILGI[t]["ad"]) + " kur, biriktirir; dokunup topla."
	return ""
func eksik_goster(c: Dictionary, baslik := ""):
	ses("hata")
	var sat := ["Eksik olanlar ve nereden bulunur:"]
	for r in c:
		if sahip(r) < float(c[r]):
			var ad: String = {"odun": "odun", "tas": "taş", "altin": "altın", "alet": "alet"}.get(r, urun_ad(r).to_lower())
			sat.append("%d %s — %s" % [int(ceil(float(c[r]) - sahip(r))), ad, nereden(r)])
	modal_ac(baslik if baslik != "" else "Malzeme eksik", sat, [["Tamam", func(): pass]])
# --- uçtan uca test (yalnız --uctest): düğmeleri metinle bulup basar, sonucu yazar
func _dugme_bul(kok: Node, bas: String) -> Button:
	for c in kok.find_children("*", "Button", true, false):
		if (c as Button).is_visible_in_tree() and (_yalin((c as Button).text).begins_with(bas) or (c as Button).text.strip_edges().begins_with(bas) or str((c as Button).get_meta("yazi", "")).begins_with(bas)): return c
	return null
func _bas(bas: String) -> bool:
	var b := _dugme_bul(_kok_cl, bas)
	if b == null: print("UC YOK: ", bas); return false
	if b.disabled: print("UC KAPALI: ", bas); return false
	b.pressed.emit(); return true
func _bekle(n := 3):
	for i in n: await get_tree().process_frame
func uc_test():
	var res: Dictionary = kayit_v["res"]; var env: Dictionary = kayit_v["env"]
	# 1 inşa: çekmece → Ev kartı → yerleştir
	var nb: int = kayit_v["b"].size(); insa_ac(); await _bekle()
	var kart := _dugme_bul(insa_panel, "")
	var evk: Button = null
	for c in insa_panel.find_children("*", "Button", true, false):
		for l in c.find_children("*", "Label", true, false):
			if (l as Label).text == "Ev": evk = c
	if evk: evk.pressed.emit()
	await _bekle()
	print("UC insa hayalet=", hayalet != null)
	if hayalet:
		for dz in range(-8, 9):
			for dx in range(-8, 9):
				var k := Vector2i(int(floor(hedef.x + YARI)) + dx, int(floor(hedef.z + YARI)) + dz)
				if yer_uygun(k.x, k.y, 1): hayalet_tasi(k); break
			if hayalet_karo != null and yer_uygun(hayalet_karo.x, hayalet_karo.y, 1): break
		_bas("Yerleştir"); await _bekle()
	print("UC ev eklendi: ", kayit_v["b"].size() - nb)
	# 2 ambar sat
	var a0 := float(res["altin"]); ambar_ac(); await _bekle(); _bas("Sat 1"); await _bekle(); print("UC sat1 altin +", float(kayit_v["res"]["altin"]) - a0)
	a0 = float(kayit_v["res"]["altin"]); _bas("Hepsi"); await _bekle(); print("UC hepsi altin +", float(kayit_v["res"]["altin"]) - a0)
	# 3 mandıra üret
	var md = null
	for b in kayit_v["b"]:
		if b["tip"] == "mandira" and b.get("insa") == null: md = b; break
	if md:
		kayit_v["env"]["sut"] = 50; md["kuyruk"] = []; bina_goster(md); await _bekle()
		var q0: int = md["kuyruk"].size(); _bas("Üret"); await _bekle(); print("UC uret kuyruk ", q0, " -> ", md["kuyruk"].size())
	# 4 sipariş teslim
	if kayit_v.get("siparis") is Array and kayit_v["siparis"].size() > 0:
		var sp: Dictionary = kayit_v["siparis"][0]
		for k in sp["istek"]: env_ekle(k, int(sp["istek"][k]))
		var n0: int = kayit_v["siparis"].size(); siparis_ac(); await _bekle(); _bas("Teslim et"); await _bekle(); print("UC teslim siparis ", n0, " -> ", kayit_v["siparis"].size())
	# 5 seviye düğmesi malzeme yok → eksik penceresi
	var ev = null
	for b in kayit_v["b"]:
		if b["tip"] == "ev" and b.get("insa") == null and int(b.get("lv", 1)) < max_lv(b): ev = b; break
	if ev:
		var kay: Dictionary = (kayit_v["res"] as Dictionary).duplicate(); for r in ["odun", "tas", "alet"]: kayit_v["res"][r] = 0
		bina_goster(ev); await _bekle(); _bas("⬆"); await _bekle(); print("UC eksik pencere=", _modal != null)
		for r in kay: kayit_v["res"][r] = kay[r]
		if _modal: _modal.queue_free(); _modal = null
	# 6 keyif çipi
	ust_keyif.pressed.emit(); await _bekle(); print("UC keyif pencere=", _modal != null); if _modal: _modal.queue_free(); _modal = null
	# 7 köylü kartı takip
	koylu_karti(koyluler[0]); await _bekle(); _bas("Takip et"); await _bekle(); print("UC takip=", takip_k != null); takip_k = null
	# 8 plan yolları
	plan_ac(); await _bekle(); var y0: int = kayit_v["b"].filter(func(b): return b["tip"] in ["yol", "asfalt"]).size()
	_bas("Asfalt yolları yaptır" if kasaba_mi() else "Yolları yaptır"); await _bekle(); print("UC plan yol +", kayit_v["b"].filter(func(b): return b["tip"] in ["yol", "asfalt"]).size() - y0)
	# 9 ekim: boş tarla yap ve ek
	var t = null
	for b in kayit_v["b"]:
		if b["tip"] == "tarla" and b.get("insa") == null: t = b; break
	if t:
		t.erase("ekin"); ekim_ac(t); await _bekle()
		var bug: Button = null
		for c in insa_panel.find_children("*", "Button", true, false):
			for l in c.find_children("*", "Label", true, false):
				if (l as Label).text == "Buğday": bug = c
		if bug: bug.pressed.emit()
		await _bekle(); print("UC ekim ", t.get("ekin") is Dictionary)
	print("UC BITTI")
# model dosyası var mı (sonuç önbellekte; yüklemede her bina için dosya sistemine sorulmasın)
var _model_var := {}
func model_var(ad: String) -> bool:
	if not _model_var.has(ad): _model_var[ad] = FileAccess.file_exists("res://modeller/%s.glb" % ad)
	return _model_var[ad]

# --- web #toplaBtn, hazirBinalar, hepsiniTopla
var topla_btn: Button
var topla_say: Label
func ortala():
	# web ortalaBtn: kamera köy merkezine, mesafe 15, 45° açı
	ses("tik"); takip_k = null; hedef = Vector3.ZERO; mesafe = 15.0; aci_y = PI / 4; kamera_guncelle(); balon_hesapla()
func hazir_binalar() -> Array:
	var t := simdi_ms(); var l := []
	if _ot_tur.is_empty(): _ot_tur_kur()
	for b in kayit_v.get("b", []):
		if b.get("insa") != null: continue
		var bt: String = b["tip"]
		if bt == "tarla":
			if b.get("ekin") is Dictionary and ekin_asama(b) == 2: l.append(b)
			continue
		var tur: int = _ot_tur.get(bt, 0)
		if tur == 1:
			if b.get("hayvan") is Array:
				for h in b["hayvan"]:
					if h.get("bit") != null and float(h["bit"]) <= t: l.append(b); break
		elif tur == 2:
			if b.get("kuyruk") is Array:
				for q in b["kuyruk"]:
					if float(q["bit"]) <= t: l.append(b); break
		elif tur == 3:
			if b.get("meyve") != null and t >= float(b["meyve"]): l.append(b)
		elif tur == 4:
			if kovan_say(b) > 0: l.append(b)
	return l
func topla_guncelle():
	if topla_btn == null: return
	var n := 0 if kayit_v.is_empty() else hazir_binalar().size()
	topla_btn.visible = n > 0 and hayalet == null; topla_say.text = str(n)
func _topla_liste(l: Array) -> int:
	var n := 0; var tl := l.filter(func(b): return b["tip"] == "tarla" and b.get("ekin") is Dictionary and ekin_asama(b) == 2)
	if not tl.is_empty(): hasat_hepsi(tl); n += tl.size()
	if _ot_tur.is_empty(): _ot_tur_kur()
	for b in l:
		if b["tip"] == "tarla": continue
		var tur: int = _ot_tur.get(b["tip"], 0)
		if tur == 1 and b.get("hayvan") is Array: n += 1 if hayvan_topla_s(b) > 0 else 0
		elif tur == 2 and b.get("kuyruk") is Array: n += 1 if uretim_topla_s(b) > 0 else 0
		elif tur == 3 and b.get("meyve") != null: n += 1 if agac_topla_s(b) > 0 else 0
		elif tur == 4: n += 1 if kovan_topla_s(b) > 0 else 0
	if n > 0: ses("tamam"); ust_guncelle(); kayit_yaz_koy()
	return n
func hepsini_topla() -> int:
	var l := hazir_binalar(); if l.is_empty(): return 0
	var n := _topla_liste(l)
	if n > 0: bildir("🧺 %d yerden toplandı" % n)
	topla_guncelle(); balon_hesapla(); return n

# --- web balonBilgi/etiketGuncelle: binaların üstünde ilerleme çubuğu ya da hazır ürün baloncuğu; kamera uzaktayken bölge bölge tek baloncuk
const KUME_MESAFE := 34.0
const KUME_KARE := 12
var _balon_kat: Control
var _balonlar := {}   # id -> {d, b, imza, bar, y}
var _kumeler := {}    # anahtar -> {d, mx, mz, ids, imza}
var _balon_kume := false
var _balon_yeni := false
func balon_bilgi(b: Dictionary):
	var t := simdi_ms()
	if b.get("insa") is Dictionary: return {"bar": true}
	var bt: String = b["tip"]
	if bt == "tarla":
		var a := ekin_asama(b)
		if a == 2: return {"ik": str(b["ekin"]["tip"])}
		if a >= 0: return {"bar": true, "ince": true}
		return null
	if _ot_tur.is_empty(): _ot_tur_kur()
	var tur: int = _ot_tur.get(bt, 0)
	if tur == 1:
		var H: Dictionary = VERI["hayvan"][bt]; var ac := 0; var hazir := 0
		for h in (b["hayvan"] if b.get("hayvan") is Array else []):
			if kayip_mi(h): continue
			if h.get("bit") == null: ac += 1
			elif float(h["bit"]) <= t: hazir += 1
		if hazir > 0: return {"ik": str(H["urun"]), "n": hazir}
		if ac > 0: return {"ik": str(H["yem"]), "ac": true}
		return null
	if tur == 2:
		var ku: Array = b["kuyruk"] if b.get("kuyruk") is Array else []
		var n := 0
		for q in ku:
			if float(q["bit"]) <= t: n += 1
		if n > 0: return {"ik": str(ku[0]["u"]), "n": n}
		if ku.size() > 0: return {"bar": true, "ince": true}
		return null
	if tur == 3: return {"ik": str(VERI["agac"][bt]["urun"])} if b.get("meyve") != null and t >= float(b["meyve"]) else null
	if tur == 4:
		var n := kovan_say(b)
		return {"ik": str(VERI["topla"][bt]["urun"]), "n": n} if n > 0 else null
	return null
func _bar_oran(b: Dictionary) -> float:
	var t := simdi_ms()
	if b.get("insa") is Dictionary: return float(b["insa"].get("t", 0)) / max(0.001, float(b["insa"].get("top", 1)))
	if b["tip"] == "tarla" and b.get("ekin") is Dictionary: return (t - float(b["ekin"]["bas"])) / max(1.0, float(b["ekin"]["bit"]) - float(b["ekin"]["bas"]))
	if b.get("kuyruk") is Array and b["kuyruk"].size() > 0:
		var q: Dictionary = b["kuyruk"][0]
		return max(0.0, (t - float(q["bas"])) / max(1.0, float(q["bit"]) - float(q["bas"])))
	return 0.0
func _balon_yap(ik: String, n: int, ac: bool, kume := false) -> Control:
	# web .balon: krem damla (sol alt köşe sivri), yeşil kenar, gölge; aç hayvan: turuncu kenar, küçük, yarı saydam; küme: altın kenar, büyük, dokunulur
	var boy := 92.0 if kume else (64.0 if ac else 80.0)
	var d := Control.new(); d.size = Vector2(boy, boy); d.pivot_offset = Vector2(boy, boy) / 2
	var pn := Panel.new(); pn.size = Vector2(boy, boy); pn.mouse_filter = Control.MOUSE_FILTER_IGNORE; d.add_child(pn)
	var st := StyleBoxFlat.new(); st.bg_color = Color.html("#fffaf0"); st.set_border_width_all(4)
	st.border_color = Color.html("#e0a050") if ac else (Color.html("#e9b949") if kume else Color.html("#5aa83a"))
	st.corner_radius_top_left = int(boy / 2); st.corner_radius_top_right = int(boy / 2); st.corner_radius_bottom_right = int(boy / 2); st.corner_radius_bottom_left = 16
	st.shadow_color = Color(0, 0, 0, 0.35); st.shadow_size = 8; st.shadow_offset = Vector2(0, 6); pn.add_theme_stylebox_override("panel", st)
	var ib := int(boy * 0.55); var ic := urun_ikon(ik, ib); ic.size = Vector2(ib, ib); ic.position = Vector2((boy - ib) / 2, (boy - ib) / 2); d.add_child(ic)
	if n > 1:
		var r := PanelContainer.new(); var rs := StyleBoxFlat.new(); rs.bg_color = Color.html("#d23c2c"); rs.set_corner_radius_all(18); rs.content_margin_left = 10; rs.content_margin_right = 10; rs.content_margin_top = 0; rs.content_margin_bottom = 2
		r.add_theme_stylebox_override("panel", rs); r.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var lb := Label.new(); lb.text = str(n); lb.add_theme_font_size_override("font_size", 22); lb.add_theme_color_override("font_color", Color.WHITE); r.add_child(lb)
		d.add_child(r); r.position = Vector2(boy - 26 - 10 * (str(n).length() - 1), -12)
	d.mouse_filter = Control.MOUSE_FILTER_STOP if kume else Control.MOUSE_FILTER_IGNORE
	return d
func _cubuk_yap(ince: bool) -> Control:
	# web .cubuk: koyu kahve zemin, krem kenar, altın dolgu; ince: tarla/üretim
	var w := 80.0 if ince else 108.0; var h := 14.0 if ince else 20.0
	var d := Panel.new(); d.size = Vector2(w, h); d.pivot_offset = Vector2(w, h) / 2; d.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var st := StyleBoxFlat.new(); st.bg_color = Color(43 / 255.0, 29 / 255.0, 20 / 255.0, 0.85); st.border_color = Color.html("#fff3d6"); st.set_border_width_all(3 if ince else 4); st.set_corner_radius_all(12)
	d.add_theme_stylebox_override("panel", st)
	var f := Panel.new(); f.mouse_filter = Control.MOUSE_FILTER_IGNORE; var fs := StyleBoxFlat.new(); fs.bg_color = Color.html("#eab04a"); fs.set_corner_radius_all(8); f.add_theme_stylebox_override("panel", fs)
	var k := 3.0 if ince else 4.0
	f.position = Vector2(k, k); f.size = Vector2(0, h - 2 * k); f.name = "dol"; d.add_child(f)
	return d
func balon_hesapla():
	if _balon_kat == null or kayit_v.is_empty(): return
	_balon_kume = mesafe > KUME_MESAFE
	var aktif := {}; var kume := {}
	for b in kayit_v["b"]:
		var bi = balon_bilgi(b)
		if bi == null: continue
		if _balon_kume:
			if not bi.has("ik"): continue
			var key := "%d,%d" % [int(floor(int(b["x"]) / float(KUME_KARE))), int(floor(int(b["z"]) / float(KUME_KARE)))]; var p := bina_merkez(b)
			if not kume.has(key): kume[key] = {"n": 0, "x": 0.0, "z": 0.0, "ik": {}, "ids": [], "ac": 0}
			var k: Dictionary = kume[key]; k.n += 1; k.x += p.x; k.z += p.z; k.ik[bi.ik] = float(k.ik.get(bi.ik, 0.0)) + (0.5 if bi.get("ac", false) else 1.0); k.ids.append(int(b["id"]))
			if bi.get("ac", false): k.ac += 1
			continue
		var id := int(b["id"]); aktif[id] = true
		var imza: String = ("i%s%d%s" % [bi.ik, int(bi.get("n", 0)), "a" if bi.get("ac", false) else ""]) if bi.has("ik") else ("b" + ("i" if bi.get("ince", false) else ""))
		var e = _balonlar.get(id)
		if e == null or e.imza != imza:
			if e != null: e.d.queue_free()
			var d: Control = _balon_yap(bi.ik, int(bi.get("n", 0)), bi.get("ac", false)) if bi.has("ik") else _cubuk_yap(bi.get("ince", false))
			_balon_kat.add_child(d)
			var pp := bina_merkez(b); pp.y = 0.45 if b["tip"] == "tarla" else 0.95 + (BOY.get(b["tip"], 1) - 1) * 0.3
			_balonlar[id] = {"d": d, "b": b, "imza": imza, "bar": not bi.has("ik"), "p": pp, "ac": bi.get("ac", false)}
			d.visible = false; _balon_yeni = true
		else:
			e.b = b; var pp := bina_merkez(b); pp.y = e.p.y
			if pp != e.p: e.p = pp; _balon_yeni = true
	for id in _balonlar.keys():
		if not aktif.has(id): _balonlar[id].d.queue_free(); _balonlar.erase(id)
	var kaktif := {}
	for key in kume:
		var k: Dictionary = kume[key]; kaktif[key] = true
		var ik := ""; var en := -1.0
		for x in k.ik:
			if float(k.ik[x]) > en: en = float(k.ik[x]); ik = x
		var imza := "%s%d%s" % [ik, k.n, "a" if k.ac == k.n else ""]
		var e = _kumeler.get(key)
		if e == null or e.imza != imza:
			if e != null: e.d.queue_free()
			var d := _balon_yap(ik, k.n, false, true)
			if k.ac == k.n: ((d.get_child(0) as Panel).get_theme_stylebox("panel") as StyleBoxFlat).border_color = Color.html("#e0a050")
			var kk: String = key
			d.gui_input.connect(func(o): if o is InputEventMouseButton and o.pressed and o.button_index == MOUSE_BUTTON_LEFT: kume_tikla(kk))
			_balon_kat.add_child(d); e = {"d": d, "imza": imza}; _kumeler[key] = e
			_balon_yeni = true
		if e.get("mx") != k.x / k.n or e.get("mz") != k.z / k.n: _balon_yeni = true
		e["ids"] = k.ids; e["mx"] = k.x / k.n; e["mz"] = k.z / k.n
	for key in _kumeler.keys():
		if not kaktif.has(key): _kumeler[key].d.queue_free(); _kumeler.erase(key)
func kume_tikla(key: String):
	# web kumeTikla: bölgedeki hazırları toplar; toplanamayan (aç hayvan vb.) varsa kamerayı oraya yaklaştırır
	var e = _kumeler.get(key)
	if e == null: return
	var ids := {}
	for i in e.ids: ids[int(i)] = true
	var l: Array = kayit_v["b"].filter(func(b): return ids.has(int(b["id"])))
	var n := _topla_liste(l)
	topla_guncelle()
	var kalan := false
	for b in l:
		var bi = balon_bilgi(b)
		if bi != null and bi.has("ik"): kalan = true; break
	if n == 0 or kalan: takip_k = null; hedef = Vector3(float(e.mx), 0, float(e.mz)); mesafe = 22.0; kamera_guncelle()
	balon_hesapla()
var _bk_kam := Transform3D()
var _bk_mes := -1.0
var _bk_bar_t := 0.0
func balon_konum():
	if _balon_kat == null: return
	if (mesafe > KUME_MESAFE) != _balon_kume: balon_hesapla()
	var gizli := kayit_v.is_empty() or not dere_ciz.is_empty()
	_balon_kat.visible = not gizli
	if gizli: return
	# konumlar yalnız kamera oynayınca (ya da baloncuklar yenilenince) hesaplanır; çubuk doluluğu 0,25 sn'de bir — büyük köyde (167 baloncuk) her karede ~10 ms tutuyordu
	var oyna := kamera.global_transform != _bk_kam or mesafe != _bk_mes or _balon_yeni
	var t := Time.get_ticks_msec() / 1000.0; var bar_vakti := t - _bk_bar_t >= 0.25
	if not oyna and not bar_vakti: return
	if bar_vakti: _bk_bar_t = t
	_bk_kam = kamera.global_transform; _bk_mes = mesafe; _balon_yeni = false
	var bol: float = clamp(20.0 / mesafe, 0.42, 1.0)
	var bop: float = max(0.35, 1.0 - (mesafe - 55.0) / 40.0) if mesafe > 55 else 1.0
	var ek := get_viewport().get_visible_rect().size; var pay := 120.0
	for id in _balonlar:
		var e: Dictionary = _balonlar[id]; var d: Control = e.d
		if oyna:
			var p: Vector3 = e.p
			var sp := kamera.unproject_position(p)
			var gor := not kamera.is_position_behind(p) and sp.x > -pay and sp.y > -pay and sp.x < ek.x + pay and sp.y < ek.y + pay
			if d.visible != gor: d.visible = gor
			if not gor: continue
			d.scale = Vector2.ONE * bol; d.position = sp - d.size / 2; d.modulate.a = bop * (0.85 if e.ac else 1.0)
		if e.bar and bar_vakti and d.visible:
			var f := d.get_node("dol") as Panel; var k := f.position.x
			f.size.x = floor(clamp(_bar_oran(e.b), 0.0, 1.0) * 100.0) / 100.0 * (d.size.x - 2 * k)
	if oyna:
		for key in _kumeler:
			var e: Dictionary = _kumeler[key]; var d: Control = e.d; var p := Vector3(float(e.mx), 1.1, float(e.mz))
			if kamera.is_position_behind(p): d.visible = false; continue
			d.visible = true; d.scale = Vector2.ONE * max(0.7, bol); d.position = kamera.unproject_position(p) - d.size / 2

# --- web binaDokun: dokununca önce hazırı toplar ya da aç hayvanı besler; büyüyen tarlada kalan süre; pazar/hal siparişleri açar; yoksa panel
const TARIM_METIN := ["elle, çapayla", "karasabanla", "demir pullukla", "traktörle"]
const TARIM_IK := ["🧑‍🌾", "🪵", "⚙️", "🚜"]
func bina_dokun(b: Dictionary):
	if b.get("insa") != null: bina_goster(b); return
	var t: String = b["tip"]
	if t == "tarla":
		var a := ekin_asama(b)
		if a == 2:
			hasat_hepsi(kayit_v["b"].filter(func(q): return q["tip"] == "tarla" and q.get("insa") == null and q.get("ekin") is Dictionary and ekin_asama(q) == 2)); topla_guncelle(); balon_hesapla(); return
		if a < 0: ekim_ac(b); return
		var td := tarim_durum(); var L := int(td.get("kademe", {}).get(int(b["id"]), 0)); var n: int = min(3, TARIM_KISI[L] + (1 if td.get("koop", false) and L > 0 else 0))
		var e: Dictionary = b["ekin"]
		bildir("%s %s: %s kaldı · %s %d kişi %s çalışıyor" % [VERI["urun"].get(str(e["tip"]), {}).get("ik", ""), urun_ad(str(e["tip"])), sure_kisa(int(ceil((float(e["bit"]) - simdi_ms()) / 1000.0))), TARIM_IK[L], n, TARIM_METIN[L]]); return
	var oldu := false
	if VERI["hayvan"].has(t):
		if hayvan_topla_s(b) > 0: oldu = true
		else:
			var H: Dictionary = VERI["hayvan"][t]; var ac := 0
			for h in (b["hayvan"] if b.get("hayvan") is Array else []):
				if h.get("bit") == null and not kayip_mi(h): ac += 1
			if ac > 0 and sahip(H["yem"]) >= 1:
				besle(b); if not (secili_b == b and bilgi_panel.visible): bilgi_panel.visible = false
				balon_hesapla(); return
	elif VERI["tarif"].has(t): oldu = uretim_topla_s(b) > 0
	elif VERI.get("agac", {}).has(t): oldu = agac_topla_s(b) > 0
	elif VERI.get("topla", {}).has(t): oldu = kovan_topla_s(b) > 0
	if oldu: ses("tamam"); ust_guncelle(); kayit_yaz_koy(); topla_guncelle(); balon_hesapla(); return
	if t == "pazar" or t == "hal": siparis_ac(); return
	bina_goster(b)
func _baslik_yildiz(lv: int, ml: int):
	# web .sv: dolu yıldızlar altın, kalanlar soluk (yazı tipinde ★ yok — çizilmiş yıldız)
	var k = bilgi_baslik.get_node_or_null("yildiz")
	if k != null: k.queue_free()
	if ml <= 0: return
	var h := HBoxContainer.new(); h.name = "yildiz"; h.add_theme_constant_override("separation", 2); h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var fnt := bilgi_baslik.get_theme_font("font"); var fs := bilgi_baslik.get_theme_font_size("font_size")
	h.position = Vector2(fnt.get_string_size(bilgi_baslik.text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x + 14, 4)
	for i in ml:
		var y := _yildiz_ciz(30.0, Color.html("#e9b949") if i < lv else Color(0.85, 0.78, 0.62)); h.add_child(y)
	bilgi_baslik.add_child(h)
func _yildiz_ciz(boy: float, renk: Color) -> Control:
	var c := Control.new(); c.custom_minimum_size = Vector2(boy, boy); c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pg := Polygon2D.new(); var pts := PackedVector2Array()
	for i in 10:
		var r := boy * (0.5 if i % 2 == 0 else 0.21); var a := -PI / 2 + i * PI / 5
		pts.append(Vector2(boy / 2 + cos(a) * r, boy / 2 + sin(a) * r))
	pg.polygon = pts; pg.color = renk; c.add_child(pg)
	return c
func _seviye_dugme(yeni_lv: int, c: Dictionary, yeter_mi: bool, f: Callable) -> Button:
	# web #pYuk: altın düğme, üstte "⬆ Seviye N", altında maliyet ikonları; malzeme yetmiyorsa soluk (basınca eksikler)
	var bt := Button.new(); bt.size_flags_horizontal = Control.SIZE_EXPAND_FILL; bt.size_flags_stretch_ratio = 1.5; bt.custom_minimum_size = Vector2(0, 76)
	var st := StyleBoxFlat.new(); st.bg_color = Color.html("#eab04a"); st.set_corner_radius_all(14); st.shadow_color = Color(0, 0, 0, 0.2); st.shadow_offset = Vector2(0, 4)
	for k in ["normal", "hover", "pressed", "focus"]: bt.add_theme_stylebox_override(k, st)
	var v := VBoxContainer.new(); v.set_anchors_preset(Control.PRESET_FULL_RECT); v.alignment = BoxContainer.ALIGNMENT_CENTER; v.add_theme_constant_override("separation", 0); v.mouse_filter = Control.MOUSE_FILTER_IGNORE; bt.add_child(v)
	var l := Label.new(); l.text = "⬆ Seviye %d" % yeni_lv; l.add_theme_font_size_override("font_size", 25); l.add_theme_color_override("font_color", Color.html("#3b2414")); l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; v.add_child(l)
	var mm := HBoxContainer.new(); mm.alignment = BoxContainer.ALIGNMENT_CENTER; mm.add_theme_constant_override("separation", 10); mm.mouse_filter = Control.MOUSE_FILTER_IGNORE; v.add_child(mm)
	for k in c:
		var p := HBoxContainer.new(); p.add_theme_constant_override("separation", 2); p.mouse_filter = Control.MOUSE_FILTER_IGNORE; mm.add_child(p)
		p.add_child(urun_ikon(k, 24))
		var n := Label.new(); n.text = kisalt(float(c[k])); n.add_theme_font_size_override("font_size", 20); n.add_theme_color_override("font_color", Color.html("#3b2414") if sahip(k) >= float(c[k]) else Color.html("#b03a2a")); p.add_child(n)
	if not yeter_mi: bt.modulate = Color(1, 1, 1, 0.6)
	bt.text = ""; bt.set_meta("yazi", l.text); bt.pressed.connect(f)
	return bt

# --- web panelAc: panel açılınca kamera binaya kayar (mesafenin %20'si kadar bakış yönünde geri), binanın altında sarı seçim halkası; alan etkili binada (komşu/kuyu/değirmen) çevre kareleri soluk sarı
var _kam_kay = null
var _halka: MeshInstance3D
var _alan: MultiMeshInstance3D
func _panel_odak(b: Dictionary):
	var m := bina_merkez(b); var d := mesafe * 0.2
	_kam_kay = Vector3(m.x + sin(aci_y) * d, 0, m.z + cos(aci_y) * d); takip_k = null
	if _halka == null:
		var am := ArrayMesh.new(); var v := PackedVector3Array(); var ix := PackedInt32Array()
		for i in 41:
			var a := i * TAU / 40.0
			v.append(Vector3(cos(a) * 0.5, 0, sin(a) * 0.5)); v.append(Vector3(cos(a) * 0.58, 0, sin(a) * 0.58))
		for i in 40:
			var k := i * 2; ix.append_array([k, k + 1, k + 2, k + 1, k + 3, k + 2])
		var ar := []; ar.resize(Mesh.ARRAY_MAX); ar[Mesh.ARRAY_VERTEX] = v; ar[Mesh.ARRAY_INDEX] = ix; am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, ar)
		var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.albedo_color = Color(1.0, 0.835, 0.31, 0.9); mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mt.cull_mode = BaseMaterial3D.CULL_DISABLED; mt.no_depth_test = false
		_halka = MeshInstance3D.new(); _halka.mesh = am; _halka.material_override = mt; _halka.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(_halka)
		_alan = MultiMeshInstance3D.new(); var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; var pm := PlaneMesh.new(); pm.size = Vector2(0.92, 0.92); mm.mesh = pm; mm.instance_count = 64; mm.visible_instance_count = 0; _alan.multimesh = mm
		var am2 := StandardMaterial3D.new(); am2.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; am2.albedo_color = Color(1.0, 0.945, 0.66, 0.32); am2.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; _alan.material_override = am2; _alan.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(_alan)
	var s: float = BOY.get(b["tip"], 1)
	_halka.scale = Vector3.ONE * (s * 0.95 + 0.1); _halka.position = Vector3(m.x, 0.03, m.z)
	# alanGoster: komşu sayan binalar, kuyu ve değirmen — 2 kare çevredeki kara kareleri
	var bd: Dictionary = BINA_BILGI.get(b["tip"], {}); var n := 0
	if bd.get("komsu", 0) or b["tip"] in ["kuyu", "degirmen"]:
		var x := int(b["x"]); var z := int(b["z"]); var sb := int(s)
		for zz in range(z - 2, z + sb + 2):
			for xx in range(x - 2, x + sb + 2):
				if xx < 0 or zz < 0 or xx >= WN or zz >= WN or int(arazi_t[zz * WN + xx]) == 0: continue
				if xx >= x and xx < x + sb and zz >= z and zz < z + sb: continue
				if karo_bina.has(zz * WN + xx): continue  # web'de yol/bina üstü vurgu altta kalıyor
				if n < 64: _alan.multimesh.set_instance_transform(n, Transform3D(Basis(), Vector3(xx + 0.5 - YARI, 0.02, zz + 0.5 - YARI))); n += 1
	_alan.multimesh.visible_instance_count = n
func _halka_guncelle():
	if _halka == null: return
	var g: bool = bilgi_panel.visible and secili_b != null
	if _halka.visible != g: _halka.visible = g; _alan.visible = g
	if g and rehber_kart != null and rehber_kart.visible: rehber_kart.visible = false  # web: panel açıkken rehber balonu gizli

# --- web cadirKontrol: göçebe çadırla başlayan köyde ilk ev bitince çadır kalkar, "İlk ev!" penceresi
func cadir_kontrol():
	var c = null
	for b in kayit_v["b"]:
		if b["tip"] == "cadir": c = b; break
	if c == null: return
	if not kayit_v["b"].any(func(b): return (b["tip"] == "ev" or b["tip"] == "teras") and b.get("insa") == null): return
	karo_isle(c, false); bina_kaldir_dunya(c); kayit_v["b"].erase(c); _say_k = []; hesapla(); kayit_v["gocebe"] = false
	for a in kayit_v["b"]:
		if a["tip"] == "ambar" and a.get("gocebe", false) == true: a["gocebe"] = false; bina_kaldir_dunya(a); bina_ciz_tek(a)
	kayit_yaz_koy(); ses("gorev")
	gazete("🏠 Göçebe aile çadırını topladı, ilk evine taşındı. Artık burası onların yurdu.")
	get_tree().create_timer(0.5).timeout.connect(func(): modal_ac("İlk ev!", ["Aile çadırını topladı, yeni evine taşındı. Artık burası yurdumuz.", "Yükler de çadır altından çıkıp yeni ambara kondu. Ev büyüdükçe ve yeni evler kurdukça akrabalar gelip yerleşecek, nüfus artacak."], [["🎉 Hayırlı olsun!", func(): pass]], "ilk_ev"))

# --- web etiketUc: toplayınca/besleyince/inşaat bitince binanın üstünde yükselip sönen yazı (+2 ve ürün ikonu); otomatik toplamada yok (sessizTopla)
var _sessiz_topla := false
var _ucanlar := []
func etiket_uc(p: Vector3, metin: String, ik := "", iyi := false):
	if _sessiz_topla or _balon_kat == null or kayit_v.is_empty(): return
	var h := HBoxContainer.new(); h.mouse_filter = Control.MOUSE_FILTER_IGNORE; h.add_theme_constant_override("separation", 4)
	var l := Label.new(); l.text = metin; l.add_theme_font_size_override("font_size", 30 if iyi else 32); l.add_theme_color_override("font_color", Color.html("#ffe082") if iyi else Color.WHITE)
	l.add_theme_color_override("font_outline_color", Color.html("#3b2414")); l.add_theme_constant_override("outline_size", 9); h.add_child(l)
	if ik != "": h.add_child(urun_ikon(ik, 34))
	_balon_kat.add_child(h); h.size = h.get_combined_minimum_size(); h.visible = false
	_ucanlar.append({"d": h, "p": p, "yas": 0.0})
func _ucan_adim(dt: float):
	for i in range(_ucanlar.size() - 1, -1, -1):
		var e: Dictionary = _ucanlar[i]; e.yas += dt; var d: Control = e.d
		if e.yas > 1.3: d.queue_free(); _ucanlar.remove_at(i); continue
		var q: Vector3 = e.p + Vector3(0, e.yas * 0.6, 0)
		if kamera.is_position_behind(q): d.visible = false; continue
		d.visible = true; d.size = d.get_combined_minimum_size(); d.position = kamera.unproject_position(q) - d.size / 2; d.modulate.a = min(1.0, (1.3 - e.yas) * 3.0)

# --- web dunyaYukselt (yükleme düzeltmeleri): kale oyundan çıkarıldı (kaldırılır, malzemesi iade), kasaba olmamış köyde asfalt toprak yola döner (parası iade),
# altında tarla/bahçe kalmayan çit kalkar (odunu iade)
func _iade(v: Dictionary, c: Dictionary):
	for r in c:
		if (v["res"] as Dictionary).has(r): v["res"][r] = float(v["res"][r]) + float(c[r])
		else:
			if not v.get("env") is Dictionary: v["env"] = {}
			v["env"][r] = int(v["env"].get(r, 0)) + int(c[r])
func _dunya_yukselt(v: Dictionary):
	if BINA_BILGI.is_empty(): BINA_BILGI = JSON.parse_string(FileAccess.get_file_as_string("res://bina.json"))
	var bl: Array = v.get("b", [])
	var kl := bl.filter(func(b): return b["tip"] == "kale")
	for b in kl: _iade(v, BINA_BILGI["kale"]["cost"]); bl.erase(b)
	if not kl.is_empty(): print("YUKSELT kale ", kl.size())
	if not kasaba_mi():
		var al := bl.filter(func(b): return b["tip"] == "asfalt")
		for b in al: b["tip"] = "yol"; _iade(v, BINA_BILGI["asfalt"]["cost"])
		if not al.is_empty():
			print("YUKSELT asfalt ", al.size()); var n := al.size()
			get_tree().create_timer(3.0).timeout.connect(func(): bildir("🛣️ Asfalt kasaba olunca dökülür: %d kare asfalt toprak yola döndü, parası iade edildi." % n))
	var ort := {}  # tarla/bahçe altındaki kareler
	for q in bl:
		if q["tip"] != "tarla" and q["tip"] != "bahce": continue
		var bx: int = BOY.get(q["tip"], 1)
		for dz in bx:
			for dx in bx: ort[(int(q["z"]) + dz) * 100000 + int(q["x"]) + dx] = true
	var alt := func(c): return ort.has(int(c["z"]) * 100000 + int(c["x"]))
	var cl := bl.filter(func(c): return c["tip"] == "cit" and not alt.call(c))
	for c in cl: bl.erase(c)
	if not cl.is_empty(): v["res"]["odun"] = float(v["res"]["odun"]) + cl.size(); print("YUKSELT cit ", cl.size())

# --- emoji: varsayılan yazı tipinde emoji yok; yalnız oyunda geçen emojilerle küçültülmüş Noto Color Emoji (OFL, yazi/OFL-emoji.txt) yedek yazı tipi olarak eklenir
func emoji_yazi_kur():
	var e = load("res://yazi/emoji.ttf")
	if e == null: return
	var fb: Font = ThemeDB.fallback_font
	var l: Array[Font] = fb.fallbacks.duplicate(); l.append(e); fb.fallbacks = l

func _yalin(t: String) -> String:
	# baştaki emoji/işaret ve boşlukları atar (düğme rengi ve testler metnin kendisine bakar)
	var i := 0
	while i < t.length() and (t.unicode_at(i) >= 0x2190 or t[i] == " ") and not t[i] in ["⬆", "↔", "↻"]: i += 1
	return t.substr(i)

# --- web lodAdim/lodKur: 400'den çok binalı köyde kameraya 42 birimden uzak binalar tek renk gövde + çatı kutusu olur (0,35 sn'de bir);
# düz binalar (LOD_DUZ) hep ayrıntılı, LOD_GIZLE uzakta hiç çizilmez. Godot'ta binalar 8×8 karelik parçalarda birleşik çizildiği için karar parça merkezine göre verilir.
const LOD_R := 42.0
const LOD_DUZ := ["imar_konut", "imar_carsi", "imar_sanayi", "tarla", "bahce", "park", "mezarlik", "meydan", "sera", "havuz", "iskele", "teras"]
const LOD_GIZLE := ["lamba", "kuyu", "cit", "kovan", "duba"]
var _lod_t := 0.0
var _lod_g: MultiMeshInstance3D
var _lod_c: MultiMeshInstance3D
var _lod_acik := not "--lodkapali" in OS.get_cmdline_user_args()
var _id_tip_k := -1
var _id_tip_d := {}
func _id_tip() -> Dictionary:
	var bl: Array = kayit_v.get("b", [])
	if _id_tip_k != bl.size() or _id_tip_d.is_empty():
		_id_tip_d = {}; _id_tip_k = bl.size()
		for b in bl: _id_tip_d[int(b["id"])] = str(b["tip"])
	return _id_tip_d
func _lod_kutu(kb: AABB, renk_l: Array) -> Array:
	# web lodBilgi: taban üstündeki kutu, alt %62'nin ortalama rengi gövde, üstü çatı
	var taban := kb.position.y; var h: float = max(0.04, kb.end.y - max(0.0, taban)); var esik := taban + h * 0.62
	var alt := Vector4.ZERO; var ust := Vector4.ZERO
	for r in renk_l:
		var c: Color = r[0]; var w := float(max(1, int(r[2])))
		if float(r[1]) > esik: ust += Vector4(c.r * w, c.g * w, c.b * w, w)
		else: alt += Vector4(c.r * w, c.g * w, c.b * w, w)
	var ca := Color(alt.x / alt.w, alt.y / alt.w, alt.z / alt.w) if alt.w > 0 else (Color(ust.x / ust.w, ust.y / ust.w, ust.z / ust.w) if ust.w > 0 else Color(0.6, 0.6, 0.6))
	var cu := Color(ust.x / ust.w, ust.y / ust.w, ust.z / ust.w) if ust.w > 0 else ca
	var c := kb.get_center()
	return [Vector3(c.x, max(0.0, taban), c.z), max(0.05, kb.size.x * 0.9), max(0.05, kb.size.z * 0.9), h, ca, cu]
func lod_adim(dt: float):
	_lod_t -= dt
	if _lod_t > 0: return
	_lod_t = 0.35
	if kayit_v.is_empty(): return
	var buyuk: bool = _lod_acik and kayit_v["b"].size() > 400
	if not buyuk and _lod_g == null: return
	var cp := kamera.global_position; var kutular := []
	var sec_k = null
	if secili_b != null and bilgi_panel.visible: sec_k = Vector2i(int(secili_b["x"]) >> 3, int(secili_b["z"]) >> 3)
	for k in parca_mi:
		var pm = parca_mi[k]
		if not is_instance_valid(pm): continue
		var uzak: bool = buyuk and k != sec_k and (pm.get_meta("lod_merkez", Vector3.ZERO) as Vector3).distance_to(cp) > LOD_R
		if pm.visible == uzak: pm.visible = not uzak
		if uzak: kutular.append_array(pm.get_meta("lod_kutu", []))
	# parçaya katılmayan (hareketli/özel) binalar tek tek: web gibi bütün bina grubu gizlenir, yerine kutu
	var tipler := _id_tip(); var sec_id := int(secili_b["id"]) if secili_b != null and bilgi_panel.visible else -1
	for id in bina_dugum:
		var d = bina_dugum[id]
		if not is_instance_valid(d.kok): continue
		var s_: Node3D = d.s
		if not is_instance_valid(s_) or not s_.visible and not d.has("lod_gizli"): continue  # parçaya katılmış
		var tp: String = tipler.get(int(id), "")
		if tp in LOD_DUZ or tp == "": continue
		var uzak: bool = buyuk and int(id) != sec_id and (d.kok as Node3D).global_position.distance_to(cp) > LOD_R
		if uzak:
			if not d.has("lod_k"):
				var kb := AABB(); var ilk := true; var renk_l := []
				for m in s_.find_children("*", "MeshInstance3D", true, false):
					var mi: MeshInstance3D = m
					if mi.mesh == null: continue
					var ab: AABB = mi.global_transform * mi.mesh.get_aabb()
					if ilk: kb = ab; ilk = false
					else: kb = kb.merge(ab)
					for i in mi.mesh.get_surface_count():
						var mt: Material = mi.get_surface_override_material(i)
						if mt == null: mt = mi.material_override
						if mt == null: mt = mi.mesh.surface_get_material(i)
						if mt is BaseMaterial3D: renk_l.append([(mt as BaseMaterial3D).albedo_color, ab.get_center().y, 24])
				d["lod_k"] = [] if ilk or tp in LOD_GIZLE else [_lod_kutu(kb, renk_l)]
			if d.kok.visible: d.kok.visible = false; d["lod_gizli"] = true
			kutular.append_array(d["lod_k"])
		elif d.has("lod_gizli"):
			d.kok.visible = true; d.erase("lod_gizli")
	if _lod_g == null:
		if kutular.is_empty(): return
		var bm := BoxMesh.new(); bm.size = Vector3.ONE
		var mt := StandardMaterial3D.new(); mt.roughness = 0.92; mt.vertex_color_use_as_albedo = true
		for i in 2:
			var mi := MultiMeshInstance3D.new(); var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.use_colors = true; mm.mesh = bm
			mi.multimesh = mm; mi.material_override = mt; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON; add_child(mi)
			if i == 0: _lod_g = mi
			else: _lod_c = mi
	var n := kutular.size()
	for mi in [_lod_g, _lod_c]:
		var mm: MultiMesh = mi.multimesh
		if mm.instance_count < n: mm.instance_count = int(ceil(n * 1.3)) + 16
		mm.visible_instance_count = n
	for i in n:
		var q: Array = kutular[i]; var p: Vector3 = q[0]; var sx: float = q[1]; var sz: float = q[2]; var h: float = q[3]
		_lod_g.multimesh.set_instance_transform(i, Transform3D(Basis.from_scale(Vector3(sx, h * 0.68, sz)), p + Vector3(0, h * 0.34, 0)))
		_lod_g.multimesh.set_instance_color(i, q[4])
		_lod_c.multimesh.set_instance_transform(i, Transform3D(Basis.from_scale(Vector3(sx * 1.04, h * 0.32, sz * 1.04)), p + Vector3(0, h * 0.68 + h * 0.16, 0)))
		_lod_c.multimesh.set_instance_color(i, q[5])
