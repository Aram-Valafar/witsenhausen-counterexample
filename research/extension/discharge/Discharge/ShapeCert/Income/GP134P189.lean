import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773f8773df773b57737c77332772da77272771fd77179770e97704c76fa,
        0x476ef176e3376d6c76c9d76bc576ae776a027691776827767337663a7653e764,
        0x3e7633d76238761337602b75f2375e1a75d1175c0875aff759f5758ed757e575,
        0x6de755d8754d3753d0752cd751cd750ce74fd074ed474dda74ce174beb74af57,
        0x4a027491174822747357464a745607447874393742af741ce740ee7401073f34,
        0x73e5a73d8273cac73bd773b0473a347396573898737cc737037363b73575734b,
        0x0733ed7332c7326d731af730f27303872f7f72ec772e1172d5c72ca972bf772b,
        0x4772a98729eb7293f72894727eb727437269d725f772553724b17240f7236f72,
        0x2d07223272195720fa7206071fc671f2e71e9871e0271d6d71cd971c4771bb57,
        0x1b2471a9571a0671979718ec71861717d67174c716c47163c715b57152f714aa,
        0x71426713a2713207129e7121d7119d7111e710a07102270fa570f2970eae70e3,
        0x370dba70d4170cc870c5170bda70b6470aef70a7a70a067099370920708ae708,
        0x3d707cc7075c706ed7067e70610705a270536704c97045e703f3703887031e70,
        0x2b57024c701e47017c70115700af700496ffe36ff7e6ff1a6feb66fe536fdf06,
        0xfd8e6fd2c6fccb6fc6a6fc0a6fbaa6fb4a6faec6fa8d6fa2f6f9d26f9756f918,
        0x6f8bc6f8606f8056f7aa6f7506f6f66f69d6f6446f5eb6f5936f53b6f4e36f48,
        0xc6f4366f3e06f38a6f3346f2df6f28b6f2376f1e36f18f6f13c6f0e96f0976f0,
        0x456eff36efa26ef516ef016eeb06ee606ee116edc26ed736ed246ecd66ec886e,
        0xc3b6ebee6eba16eb546eb086eabc6ea716ea256e9da6e9906e9456e8fb6e8b16,
        0xe8686e81f6e7d66e78d6e7456e6fd6e6b66e66e6e6276e5e06e59a6e5536e50d,
        0x6e4c86e4826e43d6e3f86e3b36e36f6e32b6e2e76e2a36e2606e21d6e1da6e19,
        0x76e1556e1136e0d16e0906e04e6e00d6dfcc6df8c6df4b6df0b6decb6de8b6de,
        0x4c6de0d6ddce6dd8f6dd506dd126dcd46dc966dc596dc1b6dbde6dba16db646d,
        0xb286daeb6daaf6da736da376d9fc6d9c16d9866d94b6d9106d8d66d89b6d8616,
        0xd8276d7ee6d7b46d77b6d7426d7096d6d06d6986d65f6d6276d5ef6d5b86d580,
        0x6d5496d5116d4da6d4a46d46d6d4366d4006d3ca6d3946d35e6d3296d2f36d2b,
        0xe6d2896d2546d21f6d1eb6d1b66d1826d14e6d11a6d0e76d0b36d0806d04c6d0,
        0x196cfe76cfb46cf816cf4f6cf1d6ceea6ceb96ce876ce556ce246cdf26cdc16c,
        0xd906cd5f6cd2f6ccfe6ccce6cc9d6cc6d6cc3d6cc0e6cbde6cbae6cb7f6cb506,
        0xcb216caf26cac36ca946ca666ca376ca096c9db6c9ad6c97f6c9526c9246c8f7,
        0x6c8c96c89c6c86f6c8426c8166c7e96c7bd6c7906c7646c7386c70c6c6e06c6b,
        0x56c6896c65e6c6326c6076c5dc6c5b16c5866c55c6c5316c5076c4dc6c4b26c4,
        0x886c45e6c4346c40b6c3e16c3b86c38e6c3656c33c6c3136c2ea6c2c16c2996c,
        0x2706c2486c2206c1f76c1cf6c1a76c1806c1586c1306c1096c0e26c0ba6c0936,
        0xc06c6c0456c01e6bff86bfd16bfab6bf846bf5e6bf386bf126beec6bec66bea0,
        0x6be7a6be556be306be0a6bde56bdc06bd9b6bd766bd516bd2c6bd086bce36bcb,
        0xf6bc9b6bc766bc526bc2e6bc0a6bbe76bbc36bb9f6bb7c6bb586bb356bb126ba,
        0xef6bacc6baa96ba866ba636ba416ba1e6b9fc6b9d96b9b76b9956b9736b9516b,
        0x92f6b90d6b8ec6b8ca6b8a86b8876b8666b8446b8236b8026b7e16b7c06b7a06,
        0xb77f6b75e6b73e6b71d6b6fd6b6dd6b6bd6b69d6b67d6b65d6b63d6b61d6b5fd,
        0x6b5de6b5be6b59f6b5806b5616b5416b5226b5036b4e56b4c66b4a76b4886b46,
        0xa6b44b6b42d6b40f6b3f06b3d26b3b46b3966b3786b35b6b33d6b31f6b3026b2,
        0xe46b2c76b2a96b28c6b26f6b2526b2356b2186b1fb6b1de6b1c26b1a56b1896b,
        0x16c6b1506b1336b1176b0fb6b0df6b0c36b0a76b08b6b06f6b0546b0386b01d6,
        0xb0016afe66afca6afaf6af946af796af5e6af436af286af0d6aef36aed86aebd,
        0x6aea36ae886ae6e6ae546ae3a6ae1f6ae056adeb6add16adb86ad9e6ad846ad6,
        0xa6ad516ad376ad1e6ad056aceb6acd26acb96aca06ac876ac6e6ac556ac3c6ac,
        0x246ac0b6abf26abda6abc16aba96ab916ab786ab606ab486ab306ab186ab006a,
        0xae86aad06aab96aaa16aa8a6aa726aa5b6aa436aa2c6aa156a9fd6a9e66a9cf6,
        0xa9b86a9a16a98b6a9746a95d6a9466a9306a9196a9036a8ed6a8d66a8c06a8aa,
        0x6a8946a87e6a8686a8526a83c6a8266a8106a7fa6a7e56a7cf6a7ba6a7a46a78,
        0xf6a77a6a7646a74f6a73a6a7256a7106a6fb6a6e66a6d16a6bd6a6a86a6936a6,
        0x7f6a66a6a6566a6426a62d6a6196a6056a5f16a5dd6a5c96a5b56a5a16a58d6a,
        0x5796a5656a5526a53e6a52b6a5176a5046a4f16a4dd6a4ca6a4b76a4a46a4916,
        0xa47e6a46b6a4586a4456a4326a4206a40d6a3fb6a3e86a3d66a3c36a3b16a39f,
        0x6a38c6a37a6a3686a3566a3446a3326a3206a30e6a2fd6a2eb6a2d96a2c86a2b,
        0x66a2a56a2936a2826a2716a2606a24e6a23d6a22c6a21b6a20a6a1f96a1e96a1,
        0xd86a1c76a1b76a1a66a1956a1856a1746a1646a1546a1446a1336a1236a1136a,
        0x1036a0f36a0e36a0d36a0c46a0b46a0a46a0946a0856a0756a0666a0566a0476,
        0xa0386a0296a0196a00a69ffb69fec69fdd69fce69fbf69fb169fa269f9369f85,
        0x69f7669f6869f5969f4b69f3c69f2e69f2069f1269f0369ef569ee769ed969ec,
        0xb69ebe69eb069ea269e9469e8769e7969e6c69e5e69e5169e4369e3669e2969e,
        0x1c69e0e69e0169df469de769dda69dce69dc169db469da769d9b69d8e69d8269,
        0xd7569d6969d5c69d5069d4469d3769d2b69d1f69d1369d0769cfb69cef69ce36,
        0x9cd869ccc69cc069cb569ca969c9e69c9269c8769c7b69c7069c6569c5a69c4f,
        0x69c4369c3869c2d69c2369c1869c0d69c0269bf769bed69be269bd869bcd69bc,
        0x369bb869bae69ba469b9a69b9069b8569b7b69b7169b6769b5e69b5469b4a69b,
        0x4069b3769b2d69b2369b1a69b1169b0769afe69af569aeb69ae269ad969ad069,
        0xac769abe69ab569aac69aa369a9b69a9269a8969a8169a7869a7069a6869a5f6,
        0x9a5769a4f69a4669a3e69a3669a2e69a2669a1e69a1769a0f69a07699ff699f8,
        0x699f0699e9699e1699da699d2699cb699c4699bd699b5699ae699a7699a06999,
        0x9699936998c699856997e69978699716996b699646995e69957699516994b699,
        0x456993f69938699326992c69927699216991b699156990f6990a69904698ff69,
        0x8f9698f4698ef698e9698e4698df698da698d5698d0698cb698c6698c1698bc6,
        0x98b8698b3698ae698aa698a5698a16989d6989869894698906988c6988869884,
        0x698806987c6987869874698706986d6986969866698626985f6985b698586985,
        0x5698526984f6984b698486984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698206981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fc773eb773ca773987735777306772a677237771bb771317709a76ff776f4,
        0xa76e9176dcf76d0476c3076b5676a747698c7689e767ac766b6765bb764bd763,
        0xbd762ba761b5760ae75fa675e9e75d9575c8b75b8275a7975970758687576175,
        0x65a75555754517534e7524c7514d7504e74f5174e5674d5d74c6574b6f74a7b7,
        0x498974899747ab746be745d4744eb74405743207423e7415d7407e73fa173ec6,
        0x73ded73d1673c4173b6d73a9c739cc738fe73831737677369e735d7735127344,
        0xe7338c732cc7320d731507309572fdb72f2272e6b72db672d0272c5072b9f72a,
        0xef72a4172995728e97283f72797726f07264a725a57250272460723bf7231f72,
        0x281721e372147720ac7201371f7a71ee371e4c71db771d2371c9071bfe71b6c7,
        0x1adc71a4d719bf71932718a67181b717917170871680715f871572714ec71467,
        0x713e471361712df7125d711dd7115d710df7106170fe370f6770eeb70e7070df,
        0x670d7d70d0470c8d70c1570b9f70b2970ab470a40709cc70959708e770875708,
        0x047079470724706b570647705d97056c704ff7049370428703bd70353702e970,
        0x28070218701b070149700e27007c700166ffb16ff4c6fee86fe856fe216fdbf6,
        0xfd5d6fcfb6fc9a6fc3a6fbda6fb7a6fb1b6fabc6fa5e6fa006f9a36f9466f8ea,
        0x6f88e6f8336f7d86f77d6f7236f6c96f6706f6176f5bf6f5676f50f6f4b86f46,
        0x16f40b6f3b56f35f6f30a6f2b56f2616f20d6f1b96f1666f1136f0c06f06e6f0,
        0x1c6efcb6ef7a6ef296eed86ee886ee396ede96ed9a6ed4c6ecfd6ecaf6ec626e,
        0xc146ebc76eb7a6eb2e6eae26ea966ea4b6ea006e9b56e96a6e9206e8d66e88d6,
        0xe8436e7fa6e7b26e7696e7216e6d96e6926e64b6e6046e5bd6e5766e5306e4ea,
        0x6e4a56e45f6e41a6e3d66e3916e34d6e3096e2c56e2826e23e6e1fb6e1b96e17,
        0x66e1346e0f26e0b06e06f6e02e6dfed6dfac6df6b6df2b6deeb6deab6de6c6de,
        0x2c6dded6ddae6dd706dd316dcf36dcb56dc776dc3a6dbfc6dbbf6db826db466d,
        0xb096dacd6da916da556da1a6d9de6d9a36d9686d92d6d8f36d8b86d87e6d8446,
        0xd80a6d7d16d7976d75e6d7256d6ec6d6b46d67b6d6436d60b6d5d36d59c6d564,
        0x6d52d6d4f66d4bf6d4886d4526d41b6d3e56d3af6d3796d3436d30e6d2d96d2a,
        0x36d26e6d23a6d2056d1d16d19c6d1686d1346d1006d0cd6d0996d0666d0336d0,
        0x006cfcd6cf9a6cf686cf366cf036ced16cea06ce6e6ce3c6ce0b6cdda6cda96c,
        0xd786cd476cd166cce66ccb56cc856cc556cc256cbf66cbc66cb976cb676cb386,
        0xcb096cada6caac6ca7d6ca4f6ca206c9f26c9c46c9966c9686c93b6c90d6c8e0,
        0x6c8b36c8866c8596c82c6c7ff6c7d36c7a66c77a6c74e6c7226c6f66c6ca6c69,
        0xf6c6736c6486c61d6c5f26c5c76c59c6c5716c5466c51c6c4f16c4c76c49d6c4,
        0x736c4496c4206c3f66c3cc6c3a36c37a6c3516c3286c2ff6c2d66c2ad6c2856c,
        0x25c6c2346c20c6c1e36c1bb6c1946c16c6c1446c11d6c0f56c0ce6c0a76c0806,
        0xc0596c0326c00b6bfe46bfbe6bf976bf716bf4b6bf256beff6bed96beb36be8d,
        0x6be686be426be1d6bdf86bdd26bdad6bd886bd646bd3f6bd1a6bcf66bcd16bca,
        0xd6bc896bc646bc406bc1c6bbf96bbd56bbb16bb8e6bb6a6bb476bb246bb006ba,
        0xdd6baba6ba976ba756ba526ba2f6ba0d6b9eb6b9c86b9a66b9846b9626b9406b,
        0x91e6b8fc6b8db6b8b96b8986b8766b8556b8346b8136b7f26b7d16b7b06b78f6,
        0xb76f6b74e6b72e6b70d6b6ed6b6cd6b6ad6b68d6b66d6b64d6b62d6b60d6b5ee,
        0x6b5ce6b5af6b58f6b5706b5516b5326b5136b4f46b4d56b4b66b4986b4796b45,
        0xb6b43c6b41e6b4006b3e16b3c36b3a56b3876b36a6b34c6b32e6b3106b2f36b2,
        0xd66b2b86b29b6b27e6b2616b2436b2276b20a6b1ed6b1d06b1b36b1976b17a6b,
        0x15e6b1426b1256b1096b0ed6b0d16b0b56b0996b07d6b0626b0466b02a6b00f6,
        0xaff36afd86afbd6afa26af866af6b6af506af366af1b6af006aee56aecb6aeb0,
        0x6ae966ae7b6ae616ae476ae2c6ae126adf86adde6adc46adab6ad916ad776ad5,
        0xe6ad446ad2b6ad116acf86acdf6acc56acac6ac936ac7a6ac616ac496ac306ac,
        0x176abff6abe66abcd6abb56ab9d6ab846ab6c6ab546ab3c6ab246ab0c6aaf46a,
        0xadc6aac56aaad6aa956aa7e6aa666aa4f6aa386aa206aa096a9f26a9db6a9c46,
        0xa9ad6a9966a97f6a9686a9526a93b6a9256a90e6a8f86a8e16a8cb6a8b56a89f,
        0x6a8896a8736a85d6a8476a8316a81b6a8056a7f06a7da6a7c56a7af6a79a6a78,
        0x46a76f6a75a6a7456a7306a71b6a7066a6f16a6dc6a6c76a6b26a69e6a6896a6,
        0x756a6606a64c6a6376a6236a60f6a5fb6a5e76a5d36a5bf6a5ab6a5976a5836a,
        0x56f6a55c6a5486a5346a5216a50e6a4fa6a4e76a4d46a4c06a4ad6a49a6a4876,
        0xa4746a4616a44f6a43c6a4296a4166a4046a3f16a3df6a3cc6a3ba6a3a86a395,
        0x6a3836a3716a35f6a34d6a33b6a3296a3176a3066a2f46a2e26a2d16a2bf6a2a,
        0xe6a29c6a28b6a2796a2686a2576a2466a2356a2246a2136a2026a1f16a1e06a1,
        0xd06a1bf6a1ae6a19e6a18d6a17d6a16c6a15c6a14c6a13b6a12b6a11b6a10b6a,
        0x0fb6a0eb6a0db6a0cb6a0bc6a0ac6a09c6a08d6a07d6a06e6a05e6a04f6a03f6,
        0xa0306a0216a0126a00369ff469fe569fd669fc769fb869fa969f9b69f8c69f7d,
        0x69f6f69f6069f5269f4369f3569f2769f1969f0a69efc69eee69ee069ed269ec,
        0x569eb769ea969e9b69e8e69e8069e7269e6569e5769e4a69e3d69e2f69e2269e,
        0x1569e0869dfb69dee69de169dd469dc769dba69dae69da169d9469d8869d7b69,
        0xd6f69d6269d5669d4a69d3e69d3169d2569d1969d0d69d0169cf569ce969cde6,
        0x9cd269cc669cba69caf69ca369c9869c8c69c8169c7669c6a69c5f69c5469c49,
        0x69c3e69c3369c2869c1d69c1269c0869bfd69bf269be869bdd69bd269bc869bb,
        0xe69bb369ba969b9f69b9569b8a69b8069b7669b6c69b6369b5969b4f69b4569b,
        0x3b69b3269b2869b1f69b1569b0c69b0269af969af069ae769ade69ad569acb69,
        0xac369aba69ab169aa869a9f69a9669a8e69a8569a7d69a7469a6c69a6369a5b6,
        0x9a5369a4b69a4269a3a69a3269a2a69a2269a1a69a1369a0b69a03699fb699f4,
        0x699ec699e5699dd699d6699cf699c7699c0699b9699b2699ab699a46999d6999,
        0x66998f69988699826997b699746996e69967699616995b699546994e69948699,
        0x426993b699356992f69929699246991e69918699126990d6990769902698fc69,
        0x8f7698f1698ec698e7698e2698dc698d7698d2698cd698c8698c4698bf698ba6,
        0x98b5698b1698ac698a8698a36989f6989a69896698926988e6988a6988669882,
        0x6987e6987a69876698726986f6986b6986769864698606985d6985a698566985,
        0x3698506984d6984a6984769844698416983e6983c69839698366983469831698,
        0x2f6982c6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 189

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
        checkHeight grid (reachTick 134 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 189 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 189 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 189 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 189 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 189 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 189 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P189
