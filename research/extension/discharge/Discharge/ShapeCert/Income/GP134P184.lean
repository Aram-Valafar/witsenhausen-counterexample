import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffb75fed75fd675fb675f8d75f5b75f2075edd75e9275e3e75de375d8,
        0x075d1675ca575c2d75baf75b2a75aa175a117597c758e275845757a2756fc756,
        0x52755a4754f37544075389752d175216751597509a74fdb74f1974e5674d9274,
        0xccd74c0874b4274a7b749b4748ed748267475f74697745d17450a744447437d7,
        0x42b8741f37412f7406b73fa873ee573e2473d6373ca373be473b2673a69739ac,
        0x738f1738377377d736c57360e73558734a3733ee7333b73289731d8731297307,
        0xa72fcc72f2072e7472dca72d2072c7872bd172b2a72a85729e17293e7289d727,
        0xfc7275c726bd7261f72582724e77244c723b27231972282721eb72155720c072,
        0x02c71f9971f0771e7671de671d5771cc871c3b71bae71b2271a9871a0e719847,
        0x18fc71875717ee71768716e47165f715dc71559714d871457713d671357712d8,
        0x7125a711dd71161710e57106a70ff070f7670efd70e8570e0e70d9770d2170ca,
        0xb70c3670bc270b4f70adc70a6a709f87098770917708a770838707c97075b706,
        0xee7068170615705aa7053f704d47046a704017039870330702c870261701fa70,
        0x1947012f700c970065700016ff9d6ff3a6fed86fe766fe146fdb36fd526fcf26,
        0xfc926fc336fbd46fb766fb186fabb6fa5e6fa016f9a56f94a6f8ee6f8946f839,
        0x6f7df6f7866f72d6f6d46f67c6f6246f5cc6f5756f51e6f4c86f4726f41d6f3c,
        0x86f3736f31e6f2ca6f2776f2236f1d06f17e6f12c6f0da6f0886f0376efe66ef,
        0x966ef466eef66eea76ee586ee096edba6ed6c6ed1e6ecd16ec846ec376ebea6e,
        0xb9e6eb526eb076eabc6ea716ea266e9dc6e9926e9486e8fe6e8b56e86c6e8246,
        0xe7db6e7936e74c6e7046e6bd6e6766e6306e5e96e5a36e55d6e5186e4d26e48d,
        0x6e4496e4046e3c06e37c6e3386e2f56e2b26e26f6e22c6e1ea6e1a76e1656e12,
        0x46e0e26e0a16e0606e01f6dfdf6df9e6df5e6df1e6dedf6dea06de606de216dd,
        0xe36dda46dd666dd286dcea6dcad6dc6f6dc326dbf56dbb96db7c6db406db046d,
        0xac86da8c6da516da156d9da6d99f6d9656d92a6d8f06d8b66d87c6d8426d8096,
        0xd7d06d7976d75e6d7256d6ed6d6b46d67c6d6446d60c6d5d56d59d6d5666d52f,
        0x6d4f86d4c26d48b6d4556d41f6d3e96d3b36d37d6d3486d3136d2de6d2a96d27,
        0x46d23f6d20b6d1d76d1a36d16f6d13b6d1076d0d46d0a16d06e6d03b6d0086cf,
        0xd56cfa36cf706cf3e6cf0c6ceda6cea96ce776ce466ce156cde46cdb36cd826c,
        0xd516cd216ccf16ccc06cc906cc606cc316cc016cbd26cba26cb736cb446cb156,
        0xcae76cab86ca8a6ca5b6ca2d6c9ff6c9d16c9a36c9766c9486c91b6c8ee6c8c1,
        0x6c8946c8676c83a6c80e6c7e16c7b56c7896c75d6c7316c7056c6da6c6ae6c68,
        0x36c6576c62c6c6016c5d66c5ac6c5816c5566c52c6c5026c4d86c4ae6c4846c4,
        0x5a6c4306c4076c3dd6c3b46c38b6c3626c3396c3106c2e76c2bf6c2966c26e6c,
        0x2456c21d6c1f56c1cd6c1a66c17e6c1566c12f6c1076c0e06c0b96c0926c06b6,
        0xc0446c01e6bff76bfd16bfaa6bf846bf5e6bf386bf126beec6bec66bea16be7b,
        0x6be566be306be0b6bde66bdc16bd9c6bd776bd536bd2e6bd096bce56bcc16bc9,
        0xd6bc786bc546bc316bc0d6bbe96bbc56bba26bb7e6bb5b6bb386bb156baf26ba,
        0xcf6baac6ba896ba676ba446ba226b9ff6b9dd6b9bb6b9996b9776b9556b9336b,
        0x9116b8f06b8ce6b8ad6b88b6b86a6b8496b8286b8076b7e66b7c56b7a56b7846,
        0xb7636b7436b7236b7026b6e26b6c26b6a26b6826b6626b6426b6236b6036b5e4,
        0x6b5c46b5a56b5866b5676b5476b5286b50a6b4eb6b4cc6b4ad6b48f6b4706b45,
        0x26b4346b4156b3f76b3d96b3bb6b39d6b37f6b3626b3446b3266b3096b2eb6b2,
        0xce6b2b16b2936b2766b2596b23c6b21f6b2036b1e66b1c96b1ad6b1906b1746b,
        0x1576b13b6b11f6b1036b0e76b0cb6b0af6b0936b0776b05c6b0406b0256b0096,
        0xafee6afd36afb76af9c6af816af666af4b6af316af166aefb6aee06aec66aeab,
        0x6ae916ae776ae5c6ae426ae286ae0e6adf46adda6adc06ada76ad8d6ad736ad5,
        0xa6ad406ad276ad0e6acf46acdb6acc26aca96ac906ac776ac5e6ac456ac2d6ac,
        0x146abfc6abe36abcb6abb26ab9a6ab826ab6a6ab516ab396ab216ab0a6aaf26a,
        0xada6aac26aaab6aa936aa7c6aa646aa4d6aa366aa1e6aa076a9f06a9d96a9c26,
        0xa9ab6a9946a97e6a9676a9506a93a6a9236a90d6a8f66a8e06a8ca6a8b46a89d,
        0x6a8876a8716a85c6a8466a8306a81a6a8046a7ef6a7d96a7c46a7ae6a7996a78,
        0x46a76e6a7596a7446a72f6a71a6a7056a6f06a6dc6a6c76a6b26a69e6a6896a6,
        0x746a6606a64c6a6376a6236a60f6a5fb6a5e76a5d36a5bf6a5ab6a5976a5836a,
        0x5706a55c6a5486a5356a5216a50e6a4fb6a4e76a4d46a4c16a4ae6a49b6a4886,
        0xa4756a4626a44f6a43d6a42a6a4176a4056a3f26a3e06a3cd6a3bb6a3a96a397,
        0x6a3846a3726a3606a34e6a33c6a32a6a3196a3076a2f56a2e46a2d26a2c06a2a,
        0xf6a29e6a28c6a27b6a26a6a2596a2476a2366a2256a2146a2046a1f36a1e26a1,
        0xd16a1c16a1b06a19f6a18f6a17e6a16e6a15e6a14d6a13d6a12d6a11d6a10d6a,
        0x0fd6a0ed6a0dd6a0cd6a0be6a0ae6a09e6a08f6a07f6a0706a0606a0516a0426,
        0xa0326a0236a0146a00569ff669fe769fd869fc969fba69fac69f9d69f8e69f80,
        0x69f7169f6369f5469f4669f3869f2969f1b69f0d69eff69ef169ee369ed569ec,
        0x769eb969eab69e9e69e9069e8269e7569e6769e5a69e4d69e3f69e3269e2569e,
        0x1869e0b69dfd69df069de469dd769dca69dbd69db069da469d9769d8a69d7e69,
        0xd7169d6569d5969d4c69d4069d3469d2869d1c69d1069d0469cf869cec69ce06,
        0x9cd569cc969cbd69cb269ca669c9b69c8f69c8469c7969c6d69c6269c5769c4c,
        0x69c4169c3669c2b69c2069c1569c0a69c0069bf569bea69be069bd569bcb69bc,
        0x069bb669bac69ba269b9769b8d69b8369b7969b6f69b6569b5b69b5269b4869b,
        0x3e69b3569b2b69b2269b1869b0f69b0569afc69af369ae969ae069ad769ace69,
        0xac569abc69ab369aab69aa269a9969a9069a8869a7f69a7769a6e69a6669a5e6,
        0x9a5569a4d69a4569a3d69a3569a2d69a2569a1d69a1569a0d69a06699fe699f6,
        0x699ef699e7699e0699d9699d1699ca699c3699bb699b4699ad699a66999f6999,
        0x8699926998b699846997d69977699706996a699636995d69957699506994a699,
        0x446993e69938699326992c69926699206991a699156990f6990969904698fe69,
        0x8f9698f3698ee698e9698e4698de698d9698d4698cf698ca698c5698c1698bc6,
        0x98b7698b3698ae698a9698a5698a16989c6989869894698906988b6988769883,
        0x6987f6987c6987869874698706986d6986969865698626985f6985b698586985,
        0x5698516984e6984b698486984569842698406983d6983a698386983569832698,
        0x306982e6982b69829698276982569822698206981e6981d6981b698196981769,
        0x8156981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75ffe75ff475fe275fc675fa175f7475f3e75efe75eb775e6875e1075db175d4,
        0xb75cdd75c6975bed75b6c75ae575a58759c67592f75893757f37574f756a6755,
        0xfb7554b75499753e47532d75273751b7750f97503a74f7974eb774df374d2f74,
        0xc6a74ba474ade74a177495074889747c2746fb746347456d744a6743e07431a7,
        0x425574190740cc7400973f4673e8473dc373d0373c4373b8573ac773a0a7394e,
        0x73893737da7372173669735b2734fd7344873394732e27323073180730d17302,
        0x372f7572ec972e1e72d7472ccc72c2472b7d72ad872a3372990728ed7284c727,
        0xab7270c7266e725d17253472499723ff72365722cd72236721a07210a7207671,
        0xfe271f5071ebe71e2e71d9e71d0f71c8171bf471b6871add71a52719c9719407,
        0x18b871831717ab71726716a17161d7159a715187149771416713977131771299,
        0x7121c7119f71123710a77102d70fb370f3a70ec170e4970dd270d5c70ce670c7,
        0x170bfc70b8870b1570aa370a31709bf7094f708df7086f708007079270725706,
        0xb87064b705df70574705097049f70435703cc70364702fc702947022d701c770,
        0x161700fc70097700336ffcf6ff6c6ff096fea66fe456fde36fd826fd226fcc26,
        0xfc636fc046fba56fb476fae96fa8c6fa306f9d36f9776f91c6f8c16f8666f80c,
        0x6f7b26f7596f7006f6a86f6506f5f86f5a16f54a6f4f36f49d6f4476f3f26f39,
        0xd6f3496f2f46f2a06f24d6f1fa6f1a76f1556f1036f0b16f0606f00f6efbe6ef,
        0x6e6ef1e6eece6ee7f6ee306ede16ed936ed456ecf86ecaa6ec5d6ec116ebc46e,
        0xb786eb2d6eae16ea966ea4b6ea016e9b76e96d6e9236e8da6e8916e8486e8006,
        0xe7b76e76f6e7286e6e16e69a6e6536e60c6e5c66e5806e53a6e4f56e4b06e46b,
        0x6e4266e3e26e39e6e35a6e3176e2d36e2906e24d6e20b6e1c86e1866e1446e10,
        0x36e0c26e0806e0406dfff6dfbe6df7e6df3e6deff6debf6de806de416de026dd,
        0xc46dd856dd476dd096dccb6dc8e6dc516dc146dbd76db9a6db5e6db226dae66d,
        0xaaa6da6e6da336d9f86d9bd6d9826d9486d90d6d8d36d8996d85f6d8266d7ec6,
        0xd7b36d77a6d7416d7096d6d06d6986d6606d6286d5f16d5b96d5826d54b6d514,
        0x6d4dd6d4a66d4706d43a6d4046d3ce6d3986d3636d32d6d2f86d2c36d28e6d25,
        0xa6d2256d1f16d1bd6d1896d1556d1216d0ee6d0ba6d0876d0546d0216cfee6cf,
        0xbc6cf8a6cf576cf256cef36cec26ce906ce5f6ce2d6cdfc6cdcb6cd9a6cd6a6c,
        0xd396cd096ccd86cca86cc786cc496cc196cbe96cbba6cb8b6cb5c6cb2d6cafe6,
        0xcacf6caa16ca726ca446ca166c9e86c9ba6c98d6c95f6c9326c9046c8d76c8aa,
        0x6c87d6c8516c8246c7f86c7cb6c79f6c7736c7476c71b6c6ef6c6c46c6986c66,
        0xd6c6426c6176c5ec6c5c16c5966c56c6c5416c5176c4ed6c4c36c4996c46f6c4,
        0x456c41b6c3f26c3c96c39f6c3766c34d6c3246c2fc6c2d36c2aa6c2826c25a6c,
        0x2316c2096c1e16c1b96c1926c16a6c1436c11b6c0f46c0cd6c0a66c07f6c0586,
        0xc0316c00a6bfe46bfbd6bf976bf716bf4b6bf256beff6bed96beb36be8e6be68,
        0x6be436be1e6bdf96bdd36bdae6bd8a6bd656bd406bd1c6bcf76bcd36bcaf6bc8,
        0xa6bc666bc426bc1f6bbfb6bbd76bbb46bb906bb6d6bb4a6bb266bb036bae06ba,
        0xbd6ba9b6ba786ba556ba336ba106b9ee6b9cc6b9aa6b9886b9666b9446b9226b,
        0x9016b8df6b8bd6b89c6b87b6b85a6b8386b8176b7f66b7d66b7b56b7946b7746,
        0xb7536b7336b7126b6f26b6d26b6b26b6926b6726b6526b6336b6136b5f36b5d4,
        0x6b5b56b5956b5766b5576b5386b5196b4fa6b4db6b4bd6b49e6b4806b4616b44,
        0x36b4246b4066b3e86b3ca6b3ac6b38e6b3706b3536b3356b3186b2fa6b2dd6b2,
        0xbf6b2a26b2856b2686b24b6b22e6b2116b1f46b1d86b1bb6b19e6b1826b1666b,
        0x1496b12d6b1116b0f56b0d96b0bd6b0a16b0856b06a6b04e6b0326b0176affc6,
        0xafe06afc56afaa6af8f6af746af596af3e6af236af086aeee6aed36aeb96ae9e,
        0x6ae846ae6a6ae4f6ae356ae1b6ae016ade76adcd6adb46ad9a6ad806ad676ad4,
        0xd6ad346ad1a6ad016ace86accf6acb66ac9c6ac846ac6b6ac526ac396ac206ac,
        0x086abef6abd76abbe6aba66ab8e6ab766ab5e6ab456ab2d6ab166aafe6aae66a,
        0xace6aab66aa9f6aa876aa706aa596aa416aa2a6aa136a9fc6a9e56a9ce6a9b76,
        0xa9a06a9896a9726a95c6a9456a92e6a9186a9026a8eb6a8d56a8bf6a8a96a892,
        0x6a87c6a8666a8516a83b6a8256a80f6a7fa6a7e46a7cf6a7b96a7a46a78e6a77,
        0x96a7646a74f6a73a6a7256a7106a6fb6a6e66a6d16a6bc6a6a86a6936a67f6a6,
        0x6a6a6566a6426a62d6a6196a6056a5f16a5dd6a5c96a5b56a5a16a58d6a5796a,
        0x5666a5526a53f6a52b6a5186a5046a4f16a4de6a4cb6a4b76a4a46a4916a47e6,
        0xa46c6a4596a4466a4336a4216a40e6a3fb6a3e96a3d76a3c46a3b26a3a06a38d,
        0x6a37b6a3696a3576a3456a3336a3226a3106a2fe6a2ec6a2db6a2c96a2b86a2a,
        0x66a2956a2846a2726a2616a2506a23f6a22e6a21d6a20c6a1fb6a1ea6a1da6a1,
        0xc96a1b86a1a86a1976a1876a1766a1666a1566a1456a1356a1256a1156a1056a,
        0x0f56a0e56a0d56a0c66a0b66a0a66a0976a0876a0776a0686a0596a0496a03a6,
        0xa02b6a01c6a00c69ffd69fee69fdf69fd169fc269fb369fa469f9669f8769f78,
        0x69f6a69f5b69f4d69f3f69f3069f2269f1469f0669ef869eea69edc69ece69ec,
        0x069eb269ea569e9769e8969e7c69e6e69e6169e5369e4669e3969e2b69e1e69e,
        0x1169e0469df769dea69ddd69dd069dc369db769daa69d9d69d9169d8469d7869,
        0xd6b69d5f69d5369d4669d3a69d2e69d2269d1669d0a69cfe69cf269ce669cda6,
        0x9ccf69cc369cb769cac69ca069c9569c8a69c7e69c7369c6869c5c69c5169c46,
        0x69c3b69c3069c2569c1b69c1069c0569bfa69bf069be569bdb69bd069bc669bb,
        0xb69bb169ba769b9c69b9269b8869b7e69b7469b6a69b6069b5769b4d69b4369b,
        0x3969b3069b2669b1d69b1369b0a69b0169af769aee69ae569adc69ad369aca69,
        0xac169ab869aaf69aa669a9d69a9569a8c69a8469a7b69a7369a6a69a6269a5a6,
        0x9a5169a4969a4169a3969a3169a2969a2169a1969a1169a0a69a02699fa699f3,
        0x699eb699e4699dc699d5699ce699c6699bf699b8699b1699aa699a36999c6999,
        0x56998e69987699816997a699746996d69966699606995a699536994d69947699,
        0x416993b699356992f69929699236991d69917699126990c6990669901698fb69,
        0x8f6698f1698eb698e6698e1698dc698d7698d2698cd698c8698c3698be698ba6,
        0x98b5698b0698ac698a7698a36989e6989a69896698926988d698896988569881,
        0x6987d6987a69876698726986e6986b6986769864698606985d6985a698566985,
        0x3698506984d6984a6984769844698416983e6983c69839698366983469831698,
        0x2f6982c6982a698286982669824698216981f6981d6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 184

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
        checkHeight grid (reachTick 134 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 134 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 134 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 184 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 184 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 184 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P184
