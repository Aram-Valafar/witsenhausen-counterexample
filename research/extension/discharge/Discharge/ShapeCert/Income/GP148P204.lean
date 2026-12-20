import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007aff27afc87af827af227aea87ae177ad6d7acaf7abdd7aaf87aa037a8f,
        0xf7a7ee7a6d17a5a97a47a7a3437a2067a0c479f7e79e3579ceb79b9f79a51799,
        0x04797b87966c79521793d8792917914c7900a78eca78d8e78c5378b1c789e978,
        0x8b87878b786607853978415782f5781d8780be77fa877e9577d8577c7877b6e7,
        0x7a677796477863777667766b775747747f7738d7729e771b1770c876fe076efc,
        0x76e1a76d3a76c5d76b8376aaa769d476901768307676076694765c9765007643,
        0x976374762b2761f1761327607575fba75f0175e4975d9475ce075c2d75b7d75a,
        0xce75a2075975758ca758227577a756d5756307558e754ec7544c753ad7531075,
        0x274751d975140750a87501174f7b74ee774e5474dc274d3174ca174c1274b857,
        0x4af874a6d749e374959748d17484a747c47473e746ba74637745b474533744b2,
        0x74433743b474336742b97423d741c274147740ce7405573fdd73f6673eef73e7,
        0xa73e0573d9173d1e73cab73c3973bc873b5873ae873a7973a0b7399d73930738,
        0xc473858737ed7378373719736b073647735df7357873512734ab73446733e173,
        0x37d73319732b673253731f1731907312f730ce7306e7300f72fb072f5272ef47,
        0x2e9772e3a72ddd72d8172d2672ccb72c7172c1772bbd72b6472b0c72ab472a5c,
        0x72a05729ae7295872902728ac7285772802727ae7275a72707726b4726617260,
        0xf725bd7256c7251b724ca7247a7242a723da7238b7233c722ee722a072252722,
        0x05721b87216b7211f720d3720877203c71ff171fa671f5c71f1271ec871e7f71,
        0xe3671dee71da571d5d71d1571cce71c8771c4071bfa71bb371b6d71b2871ae27,
        0x1a9d71a5971a14719d07198c7194871905718c27187f7183d717fa717b871777,
        0x71735716f4716b37167271632715f2715b27157271533714f4714b5714767143,
        0x8713f9713bb7137e7134071303712c6712897124d71210711d4711987115d711,
        0x21710e6710ab710707103670ffb70fc170f8770f4e70f1470edb70ea270e6970,
        0xe3070df870dc070d8870d5070d1870ce170ca970c7270c3c70c0570bce70b987,
        0x0b6270b2c70af670ac170a8c70a5670a21709ed709b8709847094f7091b708e7,
        0x708b4708807084d7081a707e7707b4707817074f7071c706ea706b8706867065,
        0x570623705f2705c1705907055f7052e704fe704cd7049d7046d7043d7040d703,
        0xde703ae7037f7035070321702f2702c37029570267702387020a701dc701ae70,
        0x1817015370126700f9700cc7009f7007270045700196ffec6ffc06ff946ff686,
        0xff3c6ff116fee56feba6fe8e6fe636fe386fe0d6fde36fdb86fd8e6fd636fd39,
        0x6fd0f6fce56fcbb6fc916fc686fc3e6fc156fbec6fbc36fb9a6fb716fb486fb1,
        0xf6faf76facf6faa66fa7e6fa566fa2e6fa076f9df6f9b76f9906f9696f9426f9,
        0x1b6f8f46f8cd6f8a66f87f6f8596f8336f80c6f7e66f7c06f79a6f7746f74f6f,
        0x7296f7046f6de6f6b96f6946f66f6f64a6f6256f6006f5db6f5b76f5926f56e6,
        0xf54a6f5266f5026f4de6f4ba6f4966f4736f44f6f42c6f4096f3e56f3c26f39f,
        0x6f37c6f35a6f3376f3146f2f26f2cf6f2ad6f28b6f2696f2476f2256f2036f1e,
        0x16f1c06f19e6f17d6f15b6f13a6f1196f0f86f0d76f0b66f0956f0746f0546f0,
        0x336f0136eff36efd26efb26ef926ef726ef526ef326ef136eef36eed46eeb46e,
        0xe956ee756ee566ee376ee186edf96edda6edbc6ed9d6ed7e6ed606ed416ed236,
        0xed056ece76ecc96ecaa6ec8d6ec6f6ec516ec336ec166ebf86ebdb6ebbd6eba0,
        0x6eb836eb666eb496eb2c6eb0f6eaf26ead56eab96ea9c6ea806ea636ea476ea2,
        0xb6ea0f6e9f36e9d76e9bb6e99f6e9836e9676e94c6e9306e9156e8f96e8de6e8,
        0xc36e8a86e88c6e8716e8566e83c6e8216e8066e7eb6e7d16e7b66e79c6e7816e,
        0x7676e74d6e7336e7196e6ff6e6e56e6cb6e6b16e6976e67e6e6646e64b6e6316,
        0xe6186e5ff6e5e56e5cc6e5b36e59a6e5816e5686e5506e5376e51e6e5066e4ed,
        0x6e4d56e4bc6e4a46e48c6e4736e45b6e4436e42b6e4136e3fb6e3e46e3cc6e3b,
        0x46e39d6e3856e36e6e3566e33f6e3286e3106e2f96e2e26e2cb6e2b46e29d6e2,
        0x876e2706e2596e2436e22c6e2156e1ff6e1e96e1d26e1bc6e1a66e1906e17a6e,
        0x1646e14e6e1386e1226e10c6e0f76e0e16e0cc6e0b66e0a16e08b6e0766e0616,
        0xe04c6e0376e0216e00c6dff86dfe36dfce6dfb96dfa46df906df7b6df676df52,
        0x6df3e6df296df156df016deed6ded96dec56deb16de9d6de896de756de616de4,
        0xe6de3a6de266de136ddff6ddec6ddd96ddc56ddb26dd9f6dd8c6dd796dd666dd,
        0x536dd406dd2d6dd1b6dd086dcf56dce36dcd06dcbe6dcab6dc996dc866dc746d,
        0xc626dc506dc3e6dc2c6dc1a6dc086dbf66dbe46dbd26dbc16dbaf6db9e6db8c6,
        0xdb7b6db696db586db466db356db246db136db026daf16dae06dacf6dabe6daad,
        0x6da9c6da8c6da7b6da6a6da5a6da496da396da296da186da086d9f86d9e86d9d,
        0x76d9c76d9b76d9a76d9976d9886d9786d9686d9586d9496d9396d92a6d91a6d9,
        0x0b6d8fb6d8ec6d8dd6d8ce6d8be6d8af6d8a06d8916d8826d8736d8656d8566d,
        0x8476d8386d82a6d81b6d80d6d7fe6d7f06d7e16d7d36d7c56d7b76d7a86d79a6,
        0xd78c6d77e6d7706d7626d7546d7476d7396d72b6d71d6d7106d7026d6f56d6e7,
        0x6d6da6d6cd6d6bf6d6b26d6a56d6986d68b6d67e6d6716d6646d6576d64a6d63,
        0xd6d6306d6246d6176d60b6d5fe6d5f26d5e56d5d96d5cc6d5c06d5b46d5a86d5,
        0x9c6d5906d5846d5786d56c6d5606d5546d5486d53c6d5316d5256d51a6d50e6d,
        0x5036d4f76d4ec6d4e06d4d56d4ca6d4bf6d4b46d4a96d49e6d4936d4886d47d6,
        0xd4726d4676d45c6d4526d4476d43d6d4326d4286d41d6d4136d4096d3fe6d3f4,
        0x6d3ea6d3e06d3d66d3cc6d3c26d3b86d3ae6d3a46d39a6d3916d3876d37d6d37,
        0x46d36a6d3616d3576d34e6d3456d33b6d3326d3296d3206d3176d30e6d3056d2,
        0xfc6d2f36d2ea6d2e16d2d96d2d06d2c76d2bf6d2b66d2ae6d2a56d29d6d2956d,
        0x28c6d2846d27c6d2746d26c6d2646d25c6d2546d24c6d2446d23d6d2356d22d6,
        0xd2266d21e6d2166d20f6d2086d2006d1f96d1f26d1ea6d1e36d1dc6d1d56d1ce,
        0x6d1c76d1c06d1b96d1b36d1ac6d1a56d19f6d1986d1916d18b6d1846d17e6d17,
        0x86d1716d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1356d1306d1,
        0x2a6d1246d11f6d1196d1146d10e6d1096d1046d0fe6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07c6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03b6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7aff97afdd7afa57af527aee57ae5f7adc27ad0e7ac467ab6a7aa7d7a9807a87,
        0x67a75e7a63c7a5107a3dd7a2a37a1647a02079ed879d8f79c4379af6799a9798,
        0x5c79710795c57947b79333791ed790aa78f6978e2b78cef78bb678a817894f78,
        0x820786f4785cb784a678384782667814a7803277f1d77e0c77cfd77bf277aea7,
        0x79e4778e3777e4776e8775ef774f87740577314772277713c7705376f6d76e8a,
        0x76da976ccb76bef76b1676a3f7696a76898767c7766f97662d765647649c763d,
        0x6763137625176191760d37601775f5d75ea575dee75d3975c8675bd575b2575a,
        0x77759ca7591f75876757ce7572775682755df7553d7549c753fc7535f752c275,
        0x2277518d750f47505c74fc674f3174e9d74e0b74d7974ce974c5974bcb74b3e7,
        0x4ab274a287499e749157488d7480674781746fc74678745f574573744f274472,
        0x743f374375742f77427b741ff741847410a740917401973fa173f2a73eb473e3,
        0xf73dcb73d5773ce473c7273c0073b9073b2073ab073a42739d473966738fa738,
        0x8e73822737b87374e736e47367b73613735ac73545734de7347973413733af73,
        0x34b732e77328473222731c07315f730fe7309e7303f72fdf72f8172f2372ec57,
        0x2e6872e0b72daf72d5472cf972c9e72c4472bea72b9172b3872ae072a8872a30,
        0x729d9729837292c728d7728817282d727d87278472730726dd7268a72638725e,
        0x67259472543724f2724a27245272402723b37236472315722c7722797222b721,
        0xde7219172145720f9720ad720627201671fcc71f8171f3771eed71ea471e5b71,
        0xe1271dc971d8171d3971cf271caa71c6371c1d71bd671b9071b4b71b0571ac07,
        0x1a7b71a36719f2719ae7196a71927718e4718a17185e7181c717d97179871756,
        0x71715716d4716937165271612715d2715927155271513714d471495714577141,
        0x8713da7139d7135f71322712e4712a87126b7122e711f2711b67117a7113f711,
        0x04710c97108e710537101970fde70fa470f6a70f3170ef870ebe70e8570e4d70,
        0xe1470ddc70da470d6c70d3470cfc70cc570c8e70c5770c2070bea70bb370b7d7,
        0x0b4770b1170adc70aa670a7170a3c70a07709d27099e7096a7093570901708ce,
        0x7089a708677083370800707cd7079a707687073570703706d17069f7066d7063,
        0xc7060a705d9705a8705777054670516704e5704b5704857045570425703f6703,
        0xc670397703677033870309702db702ac7027e7024f70221701f3701c57019870,
        0x16a7013d7010f700e2700b5700887005c7002f700036ffd66ffaa6ff7e6ff526,
        0xff276fefb6fecf6fea46fe796fe4e6fe236fdf86fdcd6fda36fd786fd4e6fd24,
        0x6fcfa6fcd06fca66fc7d6fc536fc2a6fc006fbd76fbae6fb856fb5c6fb346fb0,
        0xb6fae36faba6fa926fa6a6fa426fa1a6f9f36f9cb6f9a46f97c6f9556f92e6f9,
        0x076f8e06f8b96f8936f86c6f8466f81f6f7f96f7d36f7ad6f7876f7616f73c6f,
        0x7166f6f16f6cb6f6a66f6816f65c6f6376f6126f5ee6f5c96f5a56f5806f55c6,
        0xf5386f5146f4f06f4cc6f4a86f4856f4616f43e6f41a6f3f76f3d46f3b16f38e,
        0x6f36b6f3486f3266f3036f2e16f2be6f29c6f27a6f2586f2366f2146f1f26f1d,
        0x16f1af6f18d6f16c6f14b6f12a6f1086f0e76f0c66f0a66f0856f0646f0446f0,
        0x236f0036efe26efc26efa26ef826ef626ef426ef236ef036eee36eec46eea46e,
        0xe856ee666ee476ee286ee096edea6edcb6edac6ed8e6ed6f6ed516ed326ed146,
        0xecf66ecd86ecb96ec9c6ec7e6ec606ec426ec246ec076ebe96ebcc6ebaf6eb92,
        0x6eb746eb576eb3a6eb1d6eb016eae46eac76eaab6ea8e6ea726ea556ea396ea1,
        0xd6ea016e9e56e9c96e9ad6e9916e9756e95a6e93e6e9226e9076e8ec6e8d06e8,
        0xb56e89a6e87f6e8646e8496e82e6e8136e7f96e7de6e7c46e7a96e78f6e7746e,
        0x75a6e7406e7266e70c6e6f26e6d86e6be6e6a46e68b6e6716e6576e63e6e6256,
        0xe60b6e5f26e5d96e5c06e5a76e58e6e5756e55c6e5436e52a6e5126e4f96e4e1,
        0x6e4c86e4b06e4986e47f6e4676e44f6e4376e41f6e4076e3ef6e3d86e3c06e3a,
        0x86e3916e3796e3626e34b6e3336e31c6e3056e2ee6e2d76e2c06e2a96e2926e2,
        0x7b6e2646e24e6e2376e2216e20a6e1f46e1de6e1c76e1b16e19b6e1856e16f6e,
        0x1596e1436e12d6e1176e1026e0ec6e0d66e0c16e0ab6e0966e0816e06b6e0566,
        0xe0416e02c6e0176e0026dfed6dfd86dfc36dfaf6df9a6df856df716df5c6df48,
        0x6df346df1f6df0b6def76dee36decf6debb6dea76de936de7f6de6b6de576de4,
        0x46de306de1d6de096ddf66dde26ddcf6ddbc6dda96dd966dd826dd6f6dd5c6dd,
        0x4a6dd376dd246dd116dcfe6dcec6dcd96dcc76dcb46dca26dc906dc7d6dc6b6d,
        0xc596dc476dc356dc236dc116dbff6dbed6dbdb6dbca6dbb86dba66db956db836,
        0xdb726db606db4f6db3e6db2d6db1b6db0a6daf96dae86dad76dac66dab66daa5,
        0x6da946da836da736da626da526da416da316da206da106da006d9f06d9df6d9c,
        0xf6d9bf6d9af6d99f6d9906d9806d9706d9606d9516d9416d9316d9226d9126d9,
        0x036d8f46d8e46d8d56d8c66d8b76d8a86d8996d88a6d87b6d86c6d85d6d84e6d,
        0x8406d8316d8226d8146d8056d7f76d7e96d7da6d7cc6d7be6d7af6d7a16d7936,
        0xd7856d7776d7696d75b6d74e6d7406d7326d7246d7176d7096d6fc6d6ee6d6e1,
        0x6d6d36d6c66d6b96d6ac6d69e6d6916d6846d6776d66a6d65d6d6506d6446d63,
        0x76d62a6d61d6d6116d6046d5f86d5eb6d5df6d5d36d5c66d5ba6d5ae6d5a26d5,
        0x966d58a6d57e6d5726d5666d55a6d54e6d5426d5376d52b6d51f6d5146d5086d,
        0x4fd6d4f16d4e66d4db6d4d06d4c46d4b96d4ae6d4a36d4986d48d6d4826d4776,
        0xd46d6d4626d4576d44c6d4426d4376d42d6d4226d4186d40e6d4036d3f96d3ef,
        0x6d3e56d3db6d3d16d3c76d3bd6d3b36d3a96d39f6d3956d38c6d3826d3796d36,
        0xf6d3656d35c6d3536d3496d3406d3376d32e6d3246d31b6d3126d3096d3006d2,
        0xf76d2ef6d2e66d2dd6d2d46d2cc6d2c36d2bb6d2b26d2aa6d2a16d2996d2916d,
        0x2886d2806d2786d2706d2686d2606d2586d2506d2486d2406d2396d2316d2296,
        0xd2226d21a6d2136d20b6d2046d1fd6d1f56d1ee6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1af6d1a96d1a26d19b6d1956d18e6d1886d1816d17b6d17,
        0x56d16e6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1326d12d6d1,
        0x276d1216d11c6d1166d1116d10c6d1066d1016d0fc6d0f76d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d86d0d46d0cf6d0ca6d0c66d0c16d0bc6d0b86d0b36d0af6d0ab6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d0496d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 204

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
        checkHeight grid (reachTick 148 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 204 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 204 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 204 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 204 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 204 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 204 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P204
