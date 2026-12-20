import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777f7777db777ac7776b77718776b677641775be7752b7748a773db7732,
        0x17725b77189770ae76fca76ede76deb76cf176bf176aed769e4768d7767c7766,
        0xb4765a0764897637276259761407602775f0e75df575cdd75bc575aaf7599a75,
        0x886757737566275553754467533a75231751297502374f2074e1e74d1f74c217,
        0x4b2674a2d7493774842747507466074571744867439c742b5741cf740ec7400b,
        0x73f2c73e4f73d7373c9a73bc373aee73a1b7394a7387b737ad736e2736187355,
        0x07348a733c5733037324273182730c57300972f4e72e9672ddf72d2972c7572b,
        0xc272b1172a62729b4729077285b727b27270972662725bc7251772474723d272,
        0x33172292721f472157720bb7202071f8771eee71e5771dc171d2c71c9871c057,
        0x1b7471ae371a53719c571937718aa7181e717947170a71681715f971572714ec,
        0x71467713e37135f712dd7125b711da7115a710db7105d70fdf70f6270ee670e6,
        0xb70df170d7770cfe70c8670c0e70b9870b2270aac70a38709c470951708de708,
        0x6c707fb7078a7071a706ab7063d705cf70561704f4704887041d703b27034770,
        0x2de702747020c701a47013c700d57006f700096ffa46ff3f6fedb6fe776fe146,
        0xfdb16fd4f6fced6fc8c6fc2c6fbcb6fb6c6fb0c6faae6fa4f6f9f26f9946f937,
        0x6f8db6f87f6f8246f7c86f76e6f7146f6ba6f6616f6086f5af6f5576f4ff6f4a,
        0x86f4516f3fb6f3a56f34f6f2fa6f2a56f2506f1fc6f1a96f1556f1026f0b06f0,
        0x5e6f00c6efba6ef696ef186eec86ee786ee286edd96ed8a6ed3b6ecec6ec9e6e,
        0xc516ec036ebb66eb6a6eb1d6ead16ea856ea3a6e9ef6e9a46e9596e90f6e8c56,
        0xe87c6e8326e7e96e7a16e7586e7106e6c86e6816e6396e5f26e5ac6e5656e51f,
        0x6e4d96e4946e44e6e4096e3c56e3806e33c6e2f86e2b46e2716e22d6e1ea6e1a,
        0x86e1656e1236e0e16e09f6e05e6e01d6dfdc6df9b6df5a6df1a6deda6de9a6de,
        0x5b6de1b6dddc6dd9d6dd5f6dd206dce26dca46dc666dc296dbec6dbae6db726d,
        0xb356daf96dabc6da806da446da096d9ce6d9926d9576d91d6d8e26d8a86d86d6,
        0xd8346d7fa6d7c06d7876d74e6d7156d6dc6d6a36d66b6d6336d5fb6d5c36d58b,
        0x6d5546d51c6d4e56d4ae6d4786d4416d40b6d3d56d39f6d3696d3336d2fe6d2c,
        0x86d2936d25e6d2296d1f56d1c06d18c6d1586d1246d0f06d0bd6d0896d0566d0,
        0x236cff06cfbd6cf8b6cf586cf266cef46cec26ce906ce5e6ce2d6cdfb6cdca6c,
        0xd996cd686cd376cd076ccd66cca66cc766cc466cc166cbe66cbb76cb876cb586,
        0xcb296cafa6cacb6ca9c6ca6e6ca3f6ca116c9e36c9b56c9876c9596c92c6c8fe,
        0x6c8d16c8a46c8776c84a6c81d6c7f06c7c46c7976c76b6c73f6c7136c6e76c6b,
        0xb6c6906c6646c6396c60e6c5e36c5b86c58d6c5626c5386c50d6c4e36c4b96c4,
        0x8f6c4656c43b6c4116c3e76c3be6c3956c36b6c3426c3196c2f06c2c76c29f6c,
        0x2766c24e6c2266c1fd6c1d56c1ad6c1856c15e6c1366c10f6c0e76c0c06c0996,
        0xc0726c04b6c0246bffd6bfd66bfb06bf896bf636bf3d6bf176bef16becb6bea5,
        0x6be806be5a6be356be0f6bdea6bdc56bda06bd7b6bd566bd316bd0d6bce86bcc,
        0x46bc9f6bc7b6bc576bc336bc0f6bbeb6bbc86bba46bb806bb5d6bb3a6bb166ba,
        0xf36bad06baad6ba8a6ba686ba456ba226ba006b9de6b9bb6b9996b9776b9556b,
        0x9336b9116b8f06b8ce6b8ad6b88b6b86a6b8486b8276b8066b7e56b7c46b7a46,
        0xb7836b7626b7426b7216b7016b6e16b6c06b6a06b6806b6606b6406b6216b601,
        0x6b5e16b5c26b5a36b5836b5646b5456b5266b5076b4e86b4c96b4aa6b48c6b46,
        0xd6b44f6b4306b4126b3f46b3d66b3b86b39a6b37c6b35e6b3406b3226b3056b2,
        0xe76b2ca6b2ad6b28f6b2726b2556b2386b21b6b1fe6b1e16b1c56b1a86b18b6b,
        0x16f6b1536b1366b11a6b0fe6b0e26b0c66b0aa6b08e6b0726b0566b03b6b01f6,
        0xb0046afe86afcd6afb26af976af7c6af606af466af2b6af106aef56aeda6aec0,
        0x6aea56ae8b6ae716ae566ae3c6ae226ae086adee6add46adba6ada06ad866ad6,
        0xd6ad536ad3a6ad206ad076acee6acd46acbb6aca26ac896ac706ac576ac3e6ac,
        0x266ac0d6abf46abdc6abc36abab6ab936ab7a6ab626ab4a6ab326ab1a6ab026a,
        0xaea6aad26aabb6aaa36aa8b6aa746aa5d6aa456aa2e6aa176a9ff6a9e86a9d16,
        0xa9ba6a9a36a98c6a9766a95f6a9486a9326a91b6a9056a8ee6a8d86a8c26a8ab,
        0x6a8956a87f6a8696a8536a83d6a8286a8126a7fc6a7e66a7d16a7bb6a7a66a79,
        0x16a77b6a7666a7516a73c6a7276a7126a6fd6a6e86a6d36a6be6a6a96a6956a6,
        0x806a66c6a6576a6436a62f6a61a6a6066a5f26a5de6a5ca6a5b66a5a26a58e6a,
        0x57a6a5676a5536a5406a52c6a5196a5056a4f26a4de6a4cb6a4b86a4a56a4926,
        0xa47f6a46c6a4596a4466a4346a4216a40e6a3fc6a3e96a3d76a3c46a3b26a3a0,
        0x6a38d6a37b6a3696a3576a3456a3336a3216a3106a2fe6a2ec6a2da6a2c96a2b,
        0x76a2a66a2946a2836a2726a2616a24f6a23e6a22d6a21c6a20b6a1fa6a1ea6a1,
        0xd96a1c86a1b76a1a76a1966a1866a1756a1656a1556a1446a1346a1246a1146a,
        0x1046a0f46a0e46a0d46a0c46a0b56a0a56a0956a0866a0766a0676a0576a0486,
        0xa0396a0296a01a6a00b69ffc69fed69fde69fcf69fc069fb169fa369f9469f85,
        0x69f7769f6869f5a69f4b69f3d69f2f69f2069f1269f0469ef669ee869eda69ec,
        0xc69ebe69eb069ea369e9569e8769e7a69e6c69e5f69e5169e4469e3769e2969e,
        0x1c69e0f69e0269df569de869ddb69dce69dc169db569da869d9b69d8f69d8269,
        0xd7669d6969d5d69d5069d4469d3869d2c69d2069d1469d0869cfc69cf069ce46,
        0x9cd869ccc69cc169cb569ca969c9e69c9369c8769c7c69c7069c6569c5a69c4f,
        0x69c4469c3969c2e69c2369c1869c0d69c0369bf869bed69be369bd869bce69bc,
        0x369bb969bae69ba469b9a69b9069b8669b7c69b7269b6869b5e69b5469b4a69b,
        0x4169b3769b2d69b2469b1a69b1169b0769afe69af569aec69ae269ad969ad069,
        0xac769abe69ab569aad69aa469a9b69a9269a8a69a8169a7969a7069a6869a5f6,
        0x9a5769a4f69a4769a3f69a3669a2e69a2669a1f69a1769a0f69a07699ff699f8,
        0x699f0699e9699e1699da699d2699cb699c4699bd699b6699ae699a7699a06999,
        0xa699936998c699856997e69978699716996b699646995e69957699516994b699,
        0x456993f69939699336992d69927699216991b69915699106990a69904698ff69,
        0x8f9698f4698ef698e9698e4698df698da698d5698d0698cb698c6698c1698bc6,
        0x98b8698b3698ae698aa698a5698a16989d6989869894698906988c6988869884,
        0x698806987c6987869874698716986d6986969866698626985f6985b698586985,
        0x5698526984f6984b698486984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698216981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fb777e9777c37778b77742776e77767b775ff77574774da774327737e772b,
        0xd771f27711b7703b76f5376e6476d6d76c7076b6e76a677695d7684e7673d766,
        0x2976514763fd762e4761cb760b275f9975e8075d6875c5075b3975a237590f75,
        0x7fb756ea755da754cb753bf752b5751ac750a574fa074e9e74d9e74c9f74ba37,
        0x4aa9749b1748bc747c8746d7745e8744fb7441074328742417415d7407b73f9a,
        0x73ebc73de073d0673c2e73b5873a84739b2738e273813737477367c735b3734e,
        0xc7342773363732a2731e2731237306672fab72ef272e3a72d8372ccf72c1b72b,
        0x6972ab972a0a7295d728b1728067275d726b57260f72569724c5724237238272,
        0x2e172243721a5721097206d71fd371f3a71ea371e0c71d7671ce271c4f71bbc7,
        0x1b2b71a9b71a0c7197d718f071864717d97174f716c57163d715b57152f714a9,
        0x71425713a17131e7129c7121a7119a7111a7109c7101e70fa070f2470ea970e2,
        0xe70db470d3a70cc270c4a70bd370b5c70ae770a72709fe7098a70917708a5708,
        0x33707c270752706e37067470605705987052b704be70452703e77037c7031270,
        0x2a970240701d87017070109700a27003c6ffd66ff716ff0d6fea96fe456fde26,
        0xfd806fd1e6fcbd6fc5c6fbfb6fb9b6fb3c6fadd6fa7e6fa206f9c36f9666f909,
        0x6f8ad6f8516f7f66f79b6f7416f6e76f68d6f6346f5db6f5836f52b6f4d46f47,
        0xd6f4266f3d06f37a6f3246f2cf6f27b6f2266f1d26f17f6f12c6f0d96f0876f0,
        0x356efe36ef926ef416eef06eea06ee506ee006edb16ed626ed146ecc56ec776e,
        0xc2a6ebdd6eb906eb436eaf76eaab6ea606ea146e9c96e97f6e9346e8ea6e8a06,
        0xe8576e80e6e7c56e77c6e7346e6ec6e6a46e65d6e6166e5cf6e5886e5426e4fc,
        0x6e4b66e4716e42c6e3e76e3a26e35e6e31a6e2d66e2926e24f6e20c6e1c96e18,
        0x66e1446e1026e0c06e07e6e03d6dffc6dfbb6df7b6df3a6defa6deba6de7a6de,
        0x3b6ddfc6ddbd6dd7e6dd3f6dd016dcc36dc856dc486dc0a6dbcd6db906db536d,
        0xb176dada6da9e6da626da276d9eb6d9b06d9756d93a6d8ff6d8c56d88b6d8506,
        0xd8176d7dd6d7a36d76a6d7316d6f86d6c06d6876d64f6d6176d5df6d5a76d56f,
        0x6d5386d5016d4ca6d4936d45c6d4266d3f06d3ba6d3846d34e6d3186d2e36d2a,
        0xe6d2796d2446d20f6d1db6d1a66d1726d13e6d10a6d0d76d0a36d0706d03c6d0,
        0x096cfd76cfa46cf716cf3f6cf0d6cedb6cea96ce776ce456ce146cde36cdb16c,
        0xd806cd506cd1f6ccee6ccbe6cc8e6cc5e6cc2e6cbfe6cbce6cb9f6cb6f6cb406,
        0xcb116cae26cab46ca856ca566ca286c9fa6c9cc6c99e6c9706c9426c9156c8e7,
        0x6c8ba6c88d6c8606c8336c8076c7da6c7ae6c7816c7556c7296c6fd6c6d16c6a,
        0x66c67a6c64f6c6236c5f86c5cd6c5a26c5786c54d6c5226c4f86c4ce6c4a46c4,
        0x7a6c4506c4266c3fc6c3d36c3a96c3806c3576c32e6c3056c2dc6c2b36c28b6c,
        0x2626c23a6c2116c1e96c1c16c1996c1726c14a6c1226c0fb6c0d36c0ac6c0856,
        0xc05e6c0376c0106bfea6bfc36bf9d6bf766bf506bf2a6bf046bede6beb86be92,
        0x6be6d6be476be226bdfd6bdd76bdb26bd8d6bd686bd446bd1f6bcfa6bcd66bcb,
        0x26bc8d6bc696bc456bc216bbfd6bbd96bbb66bb926bb6f6bb4b6bb286bb056ba,
        0xe26babf6ba9c6ba796ba566ba346ba116b9ef6b9cd6b9aa6b9886b9666b9446b,
        0x9226b9016b8df6b8bd6b89c6b87a6b8596b8386b8176b7f66b7d56b7b46b7936,
        0xb7726b7526b7316b7116b6f16b6d06b6b06b6906b6706b6506b6316b6116b5f1,
        0x6b5d26b5b26b5936b5746b5546b5356b5166b4f76b4d96b4ba6b49b6b47c6b45,
        0xe6b43f6b4216b4036b3e56b3c76b3a96b38b6b36d6b34f6b3316b3146b2f66b2,
        0xd96b2bb6b29e6b2816b2646b2466b2296b20d6b1f06b1d36b1b66b19a6b17d6b,
        0x1616b1446b1286b10c6b0f06b0d46b0b86b09c6b0806b0646b0496b02d6b0126,
        0xaff66afdb6afbf6afa46af896af6e6af536af386af1d6af026aee86aecd6aeb3,
        0x6ae986ae7e6ae636ae496ae2f6ae156adfb6ade16adc76adad6ad936ad7a6ad6,
        0x06ad466ad2d6ad146acfa6ace16acc86acaf6ac966ac7d6ac646ac4b6ac326ac,
        0x196ac016abe86abd06abb76ab9f6ab866ab6e6ab566ab3e6ab266ab0e6aaf66a,
        0xade6aac76aaaf6aa976aa806aa686aa516aa396aa226aa0b6a9f46a9dd6a9c66,
        0xa9af6a9986a9816a96a6a9546a93d6a9266a9106a8f96a8e36a8cd6a8b76a8a0,
        0x6a88a6a8746a85e6a8486a8326a81d6a8076a7f16a7dc6a7c66a7b16a79b6a78,
        0x66a7716a75b6a7466a7316a71c6a7076a6f26a6dd6a6c96a6b46a69f6a68b6a6,
        0x766a6626a64d6a6396a6246a6106a5fc6a5e86a5d46a5c06a5ac6a5986a5846a,
        0x5716a55d6a5496a5366a5226a50f6a4fb6a4e86a4d56a4c26a4af6a49b6a4886,
        0xa4756a4636a4506a43d6a42a6a4186a4056a3f26a3e06a3cd6a3bb6a3a96a397,
        0x6a3846a3726a3606a34e6a33c6a32a6a3186a3076a2f56a2e36a2d26a2c06a2a,
        0xf6a29d6a28c6a27a6a2696a2586a2476a2366a2256a2146a2036a1f26a1e16a1,
        0xd06a1c06a1af6a19f6a18e6a17e6a16d6a15d6a14d6a13c6a12c6a11c6a10c6a,
        0x0fc6a0ec6a0dc6a0cc6a0bc6a0ad6a09d6a08d6a07e6a06e6a05f6a0506a0406,
        0xa0316a0226a0136a00369ff469fe569fd669fc869fb969faa69f9b69f8d69f7e,
        0x69f6f69f6169f5369f4469f3669f2869f1969f0b69efd69eef69ee169ed369ec,
        0x569eb769eaa69e9c69e8e69e8169e7369e6569e5869e4b69e3d69e3069e2369e,
        0x1669e0869dfb69dee69de169dd569dc869dbb69dae69da169d9569d8869d7c69,
        0xd6f69d6369d5769d4a69d3e69d3269d2669d1a69d0e69d0269cf669cea69cde6,
        0x9cd269cc769cbb69caf69ca469c9869c8d69c8169c7669c6b69c6069c5469c49,
        0x69c3e69c3369c2869c1e69c1369c0869bfd69bf369be869bdd69bd369bc869bb,
        0xe69bb469ba969b9f69b9569b8b69b8169b7769b6d69b6369b5969b4f69b4569b,
        0x3c69b3269b2969b1f69b1669b0c69b0369af969af069ae769ade69ad569acc69,
        0xac369aba69ab169aa869a9f69a9769a8e69a8569a7d69a7469a6c69a6469a5b6,
        0x9a5369a4b69a4369a3a69a3269a2a69a2269a1b69a1369a0b69a03699fc699f4,
        0x699ec699e5699de699d6699cf699c8699c0699b9699b2699ab699a46999d6999,
        0x66998f69989699826997b699756996e69967699616995b699546994e69948699,
        0x426993c69936699306992a699246991e69918699126990d6990769902698fc69,
        0x8f7698f1698ec698e7698e2698dc698d7698d2698cd698c8698c4698bf698ba6,
        0x98b5698b1698ac698a8698a36989f6989b69896698926988e6988a6988669882,
        0x6987e6987a69876698726986f6986b6986769864698616985d6985a698576985,
        0x3698506984d6984a6984769844698416983e6983c69839698366983469831698,
        0x2f6982d6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 190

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
        checkHeight grid (reachTick 134 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 190 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 190 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 190 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 190 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 190 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 190 :=
    (Slice.join 137663
        range430_0
        range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 134 190 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P190
