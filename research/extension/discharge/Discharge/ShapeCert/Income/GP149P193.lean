import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fd783f3783e3783cc783b07838d7836378334782ff782c5782847823,
        0xe781f3781a27814c780f2780927802f77fc677f5a77eea77e7677dfe77d8377d,
        0x0477c8377bff77b7877aee77a62779d377943778b17781d77787776ef7765777,
        0x5bc7752277485773e87734a772ac7720c7716d770cc7702c76f8b76eea76e487,
        0x6da776d0676c6476bc376b2276a81769e076940768a07680076761766c276624,
        0x76586764e87644b763af7631376278761de76144760ab7601275f7a75ee375e4,
        0xc75db775d2275c8d75bfa75b6775ad575a43759b275923758947580575777756,
        0xeb7565f755d375549754bf75436753ad753267529f75219751947510f7508b75,
        0x00874f8674f0474e8474e0374d8474d0574c8774c0a74b8e74b1274a9674a1c7,
        0x49a274929748b174839747c27474c746d674661745ec74578745057449374421,
        0x743b07433f742cf74260741f17418274115740a87403b73fd073f6473efa73e8,
        0xf73e2673dbd73d5473ced73c8573c1e73bb873b5273aed73a8973a24739c1739,
        0x5e738fb7389973837737d67377573715736b673656735f87359a7353c734de73,
        0x48273425733c97336e73313732b87325e73204731ab73152730fa730a27304a7,
        0x2ff372f9c72f4672ef072e9a72e4572df072d9c72d4872cf472ca172c4e72bfc,
        0x72baa72b5872b0772ab672a6572a15729c57297572926728d7728897283b727e,
        0xd7279f7275272705726b97266d72621725d57258a7253f724f5724ab72461724,
        0x17723ce723857233c722f4722ac722647221d721d57218f7214872102720bc72,
        0x0767203171feb71fa671f6271f1d71ed971e9671e5271e0f71dcc71d8971d477,
        0x1d0471cc271c8171c3f71bfe71bbd71b7c71b3c71afc71abc71a7c71a3d719fe,
        0x719bf719807194171903718c5718877184a7180c717cf717927175671719716d,
        0xd716a1716657162a715ee715b3715787153d71503714c97148f714557141b713,
        0xe2713a87136f71337712fe712c57128d712557121d711e6711ae711777114071,
        0x109710d27109c710657102f70ff970fc470f8e70f5970f2370eee70eb970e857,
        0x0e5070e1c70de870db470d8070d4c70d1970ce670cb370c8070c4d70c1a70be8,
        0x70bb570b8370b5170b2070aee70abd70a8b70a5a70a29709f8709c8709977096,
        0x77093770907708d7708a7708777084870819707e9707bb7078c7075d7072e707,
        0x00706d2706a470676706487061a705ed705bf7059270565705387050b704df70,
        0x4b270486704597042d70401703d5703aa7037e7035370327702fc702d1702a67,
        0x027b7025070226701fb701d1701a77017d701537012970100700d6700ad70083,
        0x7005a70031700086ffdf6ffb76ff8e6ff666ff3d6ff156feed6fec56fe9d6fe7,
        0x56fe4e6fe266fdff6fdd86fdb06fd896fd636fd3c6fd156fcee6fcc86fca26fc,
        0x7b6fc556fc2f6fc096fbe36fbbe6fb986fb736fb4d6fb286fb036fade6fab96f,
        0xa946fa6f6fa4a6fa266fa016f9dd6f9b96f9956f9716f94d6f9296f9056f8e26,
        0xf8be6f89b6f8776f8546f8316f80e6f7eb6f7c86f7a56f7836f7606f73e6f71b,
        0x6f6f96f6d76f6b56f6936f6716f64f6f62e6f60c6f5eb6f5c96f5a86f5876f56,
        0x66f5456f5246f5036f4e26f4c16f4a16f4806f4606f4406f41f6f3ff6f3df6f3,
        0xbf6f39f6f3806f3606f3406f3216f3016f2e26f2c36f2a46f2856f2666f2476f,
        0x2286f2096f1ea6f1cc6f1ad6f18f6f1716f1526f1346f1166f0f86f0da6f0bc6,
        0xf09f6f0816f0636f0466f0286f00b6efee6efd16efb46ef966ef7a6ef5d6ef40,
        0x6ef236ef076eeea6eecd6eeb16ee956ee786ee5c6ee406ee246ee086edec6edd,
        0x16edb56ed996ed7e6ed626ed476ed2b6ed106ecf56ecda6ecbf6eca46ec896ec,
        0x6e6ec536ec396ec1e6ec046ebe96ebcf6ebb46eb9a6eb806eb666eb4c6eb326e,
        0xb186eafe6eae46eacb6eab16ea986ea7e6ea656ea4b6ea326ea196ea006e9e76,
        0xe9ce6e9b56e99c6e9836e96b6e9526e9396e9216e9086e8f06e8d86e8c06e8a7,
        0x6e88f6e8776e85f6e8476e82f6e8186e8006e7e86e7d16e7b96e7a26e78a6e77,
        0x36e75c6e7456e72e6e7176e7006e6e96e6d26e6bb6e6a46e68e6e6776e6606e6,
        0x4a6e6336e61d6e6076e5f16e5da6e5c46e5ae6e5986e5826e56c6e5576e5416e,
        0x52b6e5166e5006e4eb6e4d56e4c06e4aa6e4956e4806e46b6e4566e4416e42c6,
        0xe4176e4026e3ed6e3d96e3c46e3af6e39b6e3866e3726e35e6e3496e3356e321,
        0x6e30d6e2f96e2e56e2d16e2bd6e2a96e2956e2826e26e6e25a6e2476e2336e22,
        0x06e20d6e1f96e1e66e1d36e1c06e1ad6e19a6e1876e1746e1616e14e6e13b6e1,
        0x296e1166e1036e0f16e0df6e0cc6e0ba6e0a76e0956e0836e0716e05f6e04d6e,
        0x03b6e0296e0176e0056dff46dfe26dfd06dfbf6dfad6df9c6df8a6df796df686,
        0xdf566df456df346df236df126df016def06dedf6dece6debe6dead6de9c6de8c,
        0x6de7b6de6b6de5a6de4a6de3a6de296de196de096ddf96dde96ddd96ddc96ddb,
        0x96dda96dd996dd896dd7a6dd6a6dd5a6dd4b6dd3b6dd2c6dd1d6dd0d6dcfe6dc,
        0xef6dce06dcd06dcc16dcb26dca36dc946dc866dc776dc686dc596dc4b6dc3c6d,
        0xc2e6dc1f6dc116dc026dbf46dbe66dbd76dbc96dbbb6dbad6db9f6db916db836,
        0xdb756db676db596db4c6db3e6db306db236db156db086dafa6daed6dae06dad2,
        0x6dac56dab86daab6da9e6da916da846da776da6a6da5d6da506da436da376da2,
        0xa6da1e6da116da056d9f86d9ec6d9df6d9d36d9c76d9bb6d9af6d9a36d9976d9,
        0x8b6d97f6d9736d9676d95b6d94f6d9446d9386d92d6d9216d9166d90a6d8ff6d,
        0x8f36d8e86d8dd6d8d26d8c76d8bb6d8b06d8a56d89a6d8906d8856d87a6d86f6,
        0xd8656d85a6d84f6d8456d83a6d8306d8256d81b6d8116d8076d7fc6d7f26d7e8,
        0x6d7de6d7d46d7ca6d7c06d7b66d7ad6d7a36d7996d78f6d7866d77c6d7736d76,
        0x96d7606d7576d74d6d7446d73b6d7326d7296d71f6d7166d70e6d7056d6fc6d6,
        0xf36d6ea6d6e16d6d96d6d06d6c86d6bf6d6b76d6ae6d6a66d69e6d6956d68d6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63e6d6366d62e6d6276,
        0xd61f6d6186d6106d6096d6026d5fa6d5f36d5ec6d5e56d5de6d5d76d5d06d5c9,
        0x6d5c26d5bb6d5b46d5ae6d5a76d5a06d59a6d5936d58d6d5866d5806d57a6d57,
        0x36d56d6d5676d5616d55b6d5556d54f6d5496d5436d53d6d5376d5326d52c6d5,
        0x266d5216d51b6d5166d5106d50b6d5066d5016d4fb6d4f66d4f16d4ec6d4e76d,
        0x4e26d4dd6d4d86d4d46d4cf6d4ca6d4c66d4c16d4bc6d4b86d4b46d4af6d4ab6,
        0xd4a76d4a26d49e6d49a6d4966d4926d48e6d48a6d4866d4826d47f6d47b6d477,
        0x6d4746d4706d46d6d4696d4666d4636d45f6d45c6d4596d4566d4536d4506d44,
        0xd6d44a6d4476d4446d4426d43f6d43c6d43a6d4376d4356d4326d4306d42e6d4,
        0x2c6d4296d4276d4256d4236d4216d41f6d41d6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40a6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fe783f8783eb783d8783be7839e783787834c7831a782e2782a4782617821,
        0x8781ca781777811f780c27806077ffa77f9077f2277eb077e3a77dc077d4377c,
        0xc477c4177bbb77b3277aa777a1a7798b778f977866777d17773b776a37760977,
        0x56f774d37743677399772fb7725c771bc7711c7707c76fdb76f3a76e9976df77,
        0x6d5676cb576c1376b7276ad176a3076990768ef76850767b07671176672765d4,
        0x7653776499763fd76361762c57622b76190760f77605e75fc675f2e75e9775e0,
        0x175d6c75cd775c4375bb075b1d75a8c759fb7596a758db7584c757be75731756,
        0xa4756197558e755037547a753f175369752e27525c751d675151750cd7504a74,
        0xfc774f4574ec474e4374dc374d4474cc674c4974bcc74b4f74ad474a59749df7,
        0x4966748ed74875747fd74787747107469b74626745b27453f744cc7445a743e8,
        0x74377743077429774228741b97414c740de740717400573f9a73f2f73ec473e5,
        0xb73df173d8973d2073cb973c5273beb73b8573b2073abb73a56739f27398f739,
        0x2c738ca7386873807737a673745736e57368673627735c97356b7350d734b073,
        0x453733f77339b73340732e57328b73231731d77317e73126730ce730767301e7,
        0x2fc772f7172f1b72ec572e6f72e1a72dc672d7272d1e72ccb72c7772c2572bd3,
        0x72b8172b2f72ade72a8d72a3d729ed7299d7294e728ff728b07286272814727c,
        0x6727797272c726df7269372647725fb725b0725657251a724d0724867243c723,
        0xf3723a97236172318722d07228872240721f9721b27216b72125720df7209972,
        0x0537200e71fc971f8471f4071efb71eb771e7471e3071ded71daa71d6871d257,
        0x1ce371ca271c6071c1f71bde71b9d71b5c71b1c71adc71a9c71a5c71a1d719de,
        0x7199f7196171922718e4718a6718687182b717ee717b17177471737716fb716b,
        0xf71683716477160c715d1715967155b71520714e6714ac7147271438713fe713,
        0xc57138c713537131a712e2712a9712717123971201711ca711927115b7112471,
        0x0ee710b7710807104a7101470fde70fa970f7370f3e70f0970ed470e9f70e6a7,
        0x0e3670e0270dce70d9a70d6670d3370cff70ccc70c9970c6670c3370c0170bcf,
        0x70b9c70b6a70b3870b0770ad570aa470a7370a4270a11709e0709af7097f7094,
        0xf7091f708ef708bf7088f708607083070801707d2707a3707747074670717706,
        0xe9706bb7068d7065f7063170603705d6705a97057c7054f70522704f5704c870,
        0x49c7046f7044370417703eb703bf70394703687033d70312702e6702bb702917,
        0x02667023b70211701e6701bc70192701687013e70114700eb700c1700987006f,
        0x700467001d6fff46ffcb6ffa26ff7a6ff516ff296ff016fed96feb16fe896fe6,
        0x26fe3a6fe136fdeb6fdc46fd9d6fd766fd4f6fd286fd026fcdb6fcb56fc8e6fc,
        0x686fc426fc1c6fbf66fbd06fbab6fb856fb606fb3a6fb156faf06facb6faa66f,
        0xa816fa5d6fa386fa146f9ef6f9cb6f9a76f9836f95f6f93b6f9176f8f36f8d06,
        0xf8ac6f8896f8666f8426f81f6f7fc6f7da6f7b76f7946f7716f74f6f72d6f70a,
        0x6f6e86f6c66f6a46f6826f6606f63f6f61d6f5fb6f5da6f5b96f5976f5766f55,
        0x56f5346f5136f4f26f4d26f4b16f4916f4706f4506f42f6f40f6f3ef6f3cf6f3,
        0xaf6f3906f3706f3506f3316f3116f2f26f2d26f2b36f2946f2756f2566f2376f,
        0x2186f1fa6f1db6f1bd6f19e6f1806f1616f1436f1256f1076f0e96f0cb6f0ad6,
        0xf0906f0726f0556f0376f01a6effc6efdf6efc26efa56ef886ef6b6ef4e6ef31,
        0x6ef156eef86eedc6eebf6eea36ee876ee6a6ee4e6ee326ee166edfa6edde6edc,
        0x36eda76ed8b6ed706ed546ed396ed1e6ed036ece76eccc6ecb16ec966ec7c6ec,
        0x616ec466ec2b6ec116ebf66ebdc6ebc26eba76eb8d6eb736eb596eb3f6eb256e,
        0xb0b6eaf16ead86eabe6eaa46ea8b6ea716ea586ea3f6ea266ea0c6e9f36e9da6,
        0xe9c16e9a96e9906e9776e95e6e9466e92d6e9156e8fc6e8e46e8cc6e8b36e89b,
        0x6e8836e86b6e8536e83b6e8246e80c6e7f46e7dd6e7c56e7ae6e7966e77f6e76,
        0x86e7506e7396e7226e70b6e6f46e6dd6e6c66e6b06e6996e6826e66c6e6556e6,
        0x3f6e6286e6126e5fc6e5e56e5cf6e5b96e5a36e58d6e5776e5626e54c6e5366e,
        0x5206e50b6e4f56e4e06e4ca6e4b56e4a06e48b6e4756e4606e44b6e4366e4216,
        0xe40d6e3f86e3e36e3ce6e3ba6e3a56e3916e37c6e3686e3546e33f6e32b6e317,
        0x6e3036e2ef6e2db6e2c76e2b36e29f6e28c6e2786e2646e2516e23d6e22a6e21,
        0x66e2036e1f06e1dc6e1c96e1b66e1a36e1906e17d6e16a6e1586e1456e1326e1,
        0x1f6e10d6e0fa6e0e86e0d56e0c36e0b16e09e6e08c6e07a6e0686e0566e0446e,
        0x0326e0206e00e6dffc6dfeb6dfd96dfc86dfb66dfa46df936df826df706df5f6,
        0xdf4e6df3d6df2c6df1b6df0a6def96dee86ded76dec66deb56dea56de946de83,
        0x6de736de626de526de426de316de216de116de016ddf16dde16ddd16ddc16ddb,
        0x16dda16dd916dd826dd726dd626dd536dd436dd346dd246dd156dd066dcf66dc,
        0xe76dcd86dcc96dcba6dcab6dc9c6dc8d6dc7e6dc6f6dc616dc526dc436dc356d,
        0xc266dc186dc096dbfb6dbed6dbde6dbd06dbc26dbb46dba66db986db8a6db7c6,
        0xdb6e6db606db526db456db376db296db1c6db0e6db016daf46dae66dad96dacc,
        0x6dabe6dab16daa46da976da8a6da7d6da706da636da576da4a6da3d6da306da2,
        0x46da176da0b6d9fe6d9f26d9e66d9d96d9cd6d9c16d9b56d9a96d99d6d9916d9,
        0x856d9796d96d6d9616d9556d94a6d93e6d9326d9276d91b6d9106d9046d8f96d,
        0x8ee6d8e26d8d76d8cc6d8c16d8b66d8ab6d8a06d8956d88a6d87f6d8756d86a6,
        0xd85f6d8556d84a6d8406d8356d82b6d8206d8166d80c6d8016d7f76d7ed6d7e3,
        0x6d7d96d7cf6d7c56d7bb6d7b16d7a86d79e6d7946d78b6d7816d7786d76e6d76,
        0x56d75b6d7526d7496d73f6d7366d72d6d7246d71b6d7126d7096d7006d6f76d6,
        0xef6d6e66d6dd6d6d46d6cc6d6c36d6bb6d6b26d6aa6d6a26d6996d6916d6896d,
        0x6816d6796d6716d6696d6616d6596d6516d6496d6416d63a6d6326d62a6d6236,
        0xd61b6d6146d60d6d6056d5fe6d5f76d5ef6d5e86d5e16d5da6d5d36d5cc6d5c5,
        0x6d5be6d5b86d5b16d5aa6d5a46d59d6d5966d5906d5896d5836d57d6d5766d57,
        0x06d56a6d5646d55e6d5586d5526d54c6d5466d5406d53a6d5356d52f6d5296d5,
        0x246d51e6d5196d5136d50e6d5086d5036d4fe6d4f96d4f46d4ef6d4ea6d4e56d,
        0x4e06d4db6d4d66d4d16d4cd6d4c86d4c36d4bf6d4ba6d4b66d4b16d4ad6d4a96,
        0xd4a46d4a06d49c6d4986d4946d4906d48c6d4886d4846d4816d47d6d4796d476,
        0x6d4726d46f6d46b6d4686d4646d4616d45e6d45b6d4576d4546d4516d44e6d44,
        0xb6d4496d4466d4436d4406d43e6d43b6d4396d4366d4346d4316d42f6d42d6d4,
        0x2b6d4286d4266d4246d4226d4206d41e6d41d6d41b6d4196d4176d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 193

private def matrix : ℕ → ℕ → ℕ
    | 0, 0 => eval% (column (codes grid (probes heights) 0 0) - 1)
    | 1, 0 => eval% (column (codes grid (probes heights) 1 0) - 1)
    | 1, 1 => eval% (column (codes grid (probes heights) 1 1) - 1)
    | 2, 0 => eval% (column (codes grid (probes heights) 2 0) - 1)
    | 2, 1 => eval% (column (codes grid (probes heights) 2 1) - 1)
    | 2, 2 => eval% (column (codes grid (probes heights) 2 2) - 1)
    | 3, 0 => eval% (column (codes grid (probes heights) 3 0) - 1)
    | 3, 1 => eval% (column (codes grid (probes heights) 3 1) - 1)
    | 3, 2 => eval% (column (codes grid (probes heights) 3 2) - 1)
    | 3, 3 => eval% (column (codes grid (probes heights) 3 3) - 1)
    | 4, 0 => eval% (column (codes grid (probes heights) 4 0) - 1)
    | 4, 1 => eval% (column (codes grid (probes heights) 4 1) - 1)
    | 4, 2 => eval% (column (codes grid (probes heights) 4 2) - 1)
    | 4, 3 => eval% (column (codes grid (probes heights) 4 3) - 1)
    | 4, 4 => eval% (column (codes grid (probes heights) 4 4) - 1)
    | 5, 0 => eval% (column (codes grid (probes heights) 5 0) - 1)
    | 5, 1 => eval% (column (codes grid (probes heights) 5 1) - 1)
    | 5, 2 => eval% (column (codes grid (probes heights) 5 2) - 1)
    | 5, 3 => eval% (column (codes grid (probes heights) 5 3) - 1)
    | 5, 4 => eval% (column (codes grid (probes heights) 5 4) - 1)
    | 5, 5 => eval% (column (codes grid (probes heights) 5 5) - 1)
    | _, _ => 0

private def raw := totalPlane (fun i => variance grid i (probes middles i)) 10 0

private def speedTable : Plane := ⟨
    ⟨eval% raw.c.a,eval% raw.c.b,eval% raw.c.c,eval% raw.c.d⟩,
    ⟨eval% raw.x.a,eval% raw.x.b,eval% raw.x.c,eval% raw.x.d⟩,
    ⟨eval% raw.y.a,eval% raw.y.b,eval% raw.y.c,eval% raw.y.d⟩⟩

def ledger : Ledger := ⟨matrix,speedTable⟩

private theorem heights_ok :
        checkHeight grid (reachTick 149 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 193 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 193 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 193 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 193 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 193 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P193
