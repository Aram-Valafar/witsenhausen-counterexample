import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fa767e9767cb767a37676f76730766e67669376634765cc7655b764e,
        0x07645d763d27633e762a4762027615b760ad75ff975f4075e8375dc175cfb75c,
        0x3175b6475a94759c2758ec758157573d7566275586754aa753cc752ee7520f75,
        0x1307505174f7174e9274db374cd574bf774b1974a3c7496074884747aa746d07,
        0x45f8745207444a74374742a0741cd740fc7402b73f5c73e8e73dc273cf673c2c,
        0x73b6473a9c739d6739127384f7378d736cc7360d7355073493733d87331e7326,
        0x6731af730f97304572f9272ee072e3072d8172cd272c2672b7a72ad072a27729,
        0x80728d97283472790726ec7264b725aa7250a7246c723cf7233272297721fd72,
        0x164720cc7203671fa071f0b71e7771de571d5371cc271c3271ba371b1571a887,
        0x19fc71971718e77185e717d57174e716c771641715bc71538714b571432713b1,
        0x71330712b071231711b271134710b87103b70fc070f4570ecb70e5270dda70d6,
        0x270ceb70c7470bff70b8a70b1570aa270a2f709bc7094b708da70869707f9707,
        0x8a7071c706ae70640705d470568704fc7049170427703bd70354702eb7028370,
        0x21b701b47014d700e8700827001d6ffb96ff556fef16fe8f6fe2c6fdca6fd696,
        0xfd086fca86fc486fbe86fb896fb2b6facd6fa6f6fa126f9b56f9596f8fd6f8a2,
        0x6f8476f7ec6f7926f7386f6df6f6866f62e6f5d66f57e6f5276f4d06f47a6f42,
        0x46f3ce6f3796f3246f2d06f27b6f2286f1d46f1816f12f6f0dd6f08b6f0396ef,
        0xe86ef976ef476eef76eea76ee576ee086edb96ed6b6ed1d6eccf6ec826ec356e,
        0xbe86eb9b6eb4f6eb036eab86ea6c6ea216e9d76e98d6e9436e8f96e8af6e8666,
        0xe81d6e7d56e78d6e7456e6fd6e6b66e66e6e6286e5e16e59b6e5556e50f6e4c9,
        0x6e4846e43f6e3fb6e3b66e3726e32e6e2eb6e2a76e2646e2216e1df6e19c6e15,
        0xa6e1186e0d66e0956e0546e0136dfd26df926df526df126ded26de936de536de,
        0x146ddd56dd976dd586dd1a6dcdc6dc9f6dc616dc246dbe76dbaa6db6d6db316d,
        0xaf56dab96da7d6da416da066d9cb6d9906d9556d91b6d8e06d8a66d86c6d8326,
        0xd7f96d7c06d7866d74d6d7156d6dc6d6a46d66b6d6336d5fc6d5c46d58c6d555,
        0x6d51e6d4e76d4b06d47a6d4436d40d6d3d76d3a16d36c6d3366d3016d2cc6d29,
        0x76d2626d22d6d1f96d1c56d1906d15c6d1296d0f56d0c16d08e6d05b6d0286cf,
        0xf56cfc36cf906cf5e6cf2c6cefa6cec86ce966ce646ce336ce026cdd16cda06c,
        0xd6f6cd3e6cd0e6ccdd6ccad6cc7d6cc4d6cc1d6cbee6cbbe6cb8f6cb606cb316,
        0xcb026cad36caa56ca766ca486ca1a6c9ec6c9be6c9906c9626c9356c9076c8da,
        0x6c8ad6c8806c8536c8266c7fa6c7cd6c7a16c7756c7496c71d6c6f16c6c66c69,
        0xa6c66f6c6436c6186c5ed6c5c26c5986c56d6c5426c5186c4ee6c4c46c49a6c4,
        0x706c4466c41c6c3f36c3c96c3a06c3776c34e6c3256c2fc6c2d36c2aa6c2826c,
        0x25a6c2316c2096c1e16c1b96c1916c16a6c1426c11b6c0f36c0cc6c0a56c07e6,
        0xc0576c0306c00a6bfe36bfbc6bf966bf706bf4a6bf246befe6bed86beb26be8c,
        0x6be676be426be1c6bdf76bdd26bdad6bd886bd636bd3e6bd1a6bcf56bcd16bca,
        0xd6bc896bc646bc406bc1d6bbf96bbd56bbb16bb8e6bb6b6bb476bb246bb016ba,
        0xde6babb6ba986ba756ba536ba306ba0e6b9eb6b9c96b9a76b9856b9636b9416b,
        0x91f6b8fe6b8dc6b8bb6b8996b8786b8576b8356b8146b7f36b7d26b7b26b7916,
        0xb7706b7506b72f6b70f6b6ef6b6cf6b6af6b68f6b66f6b64f6b62f6b60f6b5f0,
        0x6b5d06b5b16b5926b5726b5536b5346b5156b4f66b4d86b4b96b49a6b47c6b45,
        0xd6b43f6b4206b4026b3e46b3c66b3a86b38a6b36c6b34f6b3316b3136b2f66b2,
        0xd86b2bb6b29e6b2816b2646b2476b22a6b20d6b1f06b1d36b1b76b19a6b17e6b,
        0x1616b1456b1296b10c6b0f06b0d46b0b86b09d6b0816b0656b0496b02e6b0126,
        0xaff76afdc6afc06afa56af8a6af6f6af546af396af1e6af046aee96aece6aeb4,
        0x6ae996ae7f6ae656ae4b6ae306ae166adfc6ade26adc86adaf6ad956ad7b6ad6,
        0x26ad486ad2f6ad156acfc6ace36acca6acb06ac976ac7e6ac666ac4d6ac346ac,
        0x1b6ac036abea6abd26abb96aba16ab896ab716ab586ab406ab286ab106aaf96a,
        0xae16aac96aab16aa9a6aa826aa6b6aa536aa3c6aa256aa0e6a9f66a9df6a9c86,
        0xa9b16a99b6a9846a96d6a9566a9406a9296a9136a8fc6a8e66a8d06a8b96a8a3,
        0x6a88d6a8776a8616a84b6a8356a8206a80a6a7f46a7df6a7c96a7b46a79e6a78,
        0x96a7746a75f6a7496a7346a71f6a70a6a6f56a6e16a6cc6a6b76a6a26a68e6a6,
        0x796a6656a6506a63c6a6286a6146a6006a5eb6a5d76a5c36a5af6a59c6a5886a,
        0x5746a5606a54d6a5396a5266a5126a4ff6a4ec6a4d86a4c56a4b26a49f6a48c6,
        0xa4796a4666a4536a4416a42e6a41b6a4096a3f66a3e46a3d16a3bf6a3ad6a39a,
        0x6a3886a3766a3646a3526a3406a32e6a31c6a30a6a2f96a2e76a2d56a2c46a2b,
        0x26a2a16a2906a27e6a26d6a25c6a24b6a23a6a2296a2186a2076a1f66a1e56a1,
        0xd46a1c46a1b36a1a26a1926a1816a1716a1616a1506a1406a1306a1206a1106a,
        0x1006a0f06a0e06a0d06a0c06a0b16a0a16a0916a0826a0726a0636a0546a0446,
        0xa0356a0266a0176a00769ff869fe969fda69fcc69fbd69fae69f9f69f9169f82,
        0x69f7369f6569f5669f4869f3a69f2b69f1d69f0f69f0169ef369ee569ed769ec,
        0x969ebb69ead69ea069e9269e8469e7769e6969e5c69e4f69e4169e3469e2769e,
        0x1a69e0c69dff69df269de569dd869dcc69dbf69db269da569d9969d8c69d8069,
        0xd7369d6769d5a69d4e69d4269d3669d2969d1d69d1169d0569cf969cee69ce26,
        0x9cd669cca69cbf69cb369ca769c9c69c9169c8569c7a69c6f69c6369c5869c4d,
        0x69c4269c3769c2c69c2169c1669c0c69c0169bf669bec69be169bd669bcc69bc,
        0x269bb769bad69ba369b9869b8e69b8469b7a69b7069b6669b5c69b5369b4969b,
        0x3f69b3669b2c69b2269b1969b1069b0669afd69af469aea69ae169ad869acf69,
        0xac669abd69ab469aab69aa369a9a69a9169a8969a8069a7869a6f69a6769a5e6,
        0x9a5669a4e69a4669a3e69a3669a2e69a2669a1e69a1669a0e69a06699ff699f7,
        0x699ef699e8699e0699d9699d2699ca699c3699bc699b5699ae699a7699a06999,
        0x9699926998b699856997e69977699716996a699646995d69957699516994a699,
        0x446993e69938699326992c69926699206991b699156990f6990a69904698fe69,
        0x8f9698f4698ee698e9698e4698df698da698d4698d0698cb698c6698c1698bc6,
        0x98b7698b3698ae698aa698a5698a16989c6989869894698906988c6988869884,
        0x698806987c6987869874698706986d6986969866698626985f6985b698586985,
        0x5698526984e6984b698486984569843698406983d6983a698386983569832698,
        0x306982e6982b69829698276982569822698206981e6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fd767f1767da767b776789767507670b766bc7666376600765937651d7649,
        0xf7641776388762f176253761ae761037605275f9c75ee175e2275d5d75c9575b,
        0xca75afc75a2a7595675880757a8756cf755f4755187543a7535c7527e7519f75,
        0x0c074fe074f0174e2274d4374c6574b8774aaa749cd748f2748177473d746637,
        0x458b744b4743df7430a74236741647409373fc373ef473e2773d5b73c9173bc7,
        0x73aff73a3973974738b0737ed7372c7366c735ae734f1734357337b732c27320,
        0xa731547309f72feb72f3972e8872dd872d2972c7c72bd072b2572a7b729d3729,
        0x2c72886727e17273e7269b725fa7255a724bb7241d72380722e57224a721b172,
        0x1187208171fea71f5571ec171e2e71d9b71d0a71c7a71bea71b5c71acf71a427,
        0x19b77192c718a271819717917170a71684715fe7157a714f671473713f171370,
        0x712f071270711f171173710f67107970ffe70f8270f0870e8f70e1670d9e70d2,
        0x670caf70c3970bc470b4f70adb70a68709f57098370912708a170831707c2707,
        0x53706e5706777060a7059d70532704c67045c703f2703887031f702b77024f70,
        0x1e7701817011a700b57004f6ffeb6ff876ff236fec06fe5d6fdfb6fd996fd386,
        0xfcd86fc776fc186fbb96fb5a6fafb6fa9e6fa406f9e36f9876f92b6f8cf6f874,
        0x6f8196f7bf6f7656f70c6f6b36f65a6f6026f5aa6f5536f4fc6f4a56f44f6f3f,
        0x96f3a36f34e6f2fa6f2a56f2526f1fe6f1ab6f1586f1066f0b46f0626f0106ef,
        0xbf6ef6f6ef1f6eecf6ee7f6ee306ede16ed926ed446ecf66eca86ec5b6ec0e6e,
        0xbc16eb756eb296eadd6ea926ea476e9fc6e9b26e9676e91e6e8d46e88b6e8426,
        0xe7f96e7b16e7696e7216e6d96e6926e64b6e6046e5be6e5786e5326e4ec6e4a7,
        0x6e4626e41d6e3d86e3946e3506e30c6e2c96e2866e2436e2006e1bd6e17b6e13,
        0x96e0f76e0b66e0746e0336dff36dfb26df726df326def26deb26de736de346dd,
        0xf56ddb66dd786dd396dcfb6dcbd6dc806dc426dc056dbc86db8c6db4f6db136d,
        0xad76da9b6da5f6da246d9e86d9ad6d9736d9386d8fd6d8c36d8896d84f6d8166,
        0xd7dc6d7a36d76a6d7316d6f86d6c06d6876d64f6d6176d5e06d5a86d5716d53a,
        0x6d5036d4cc6d4956d45f6d4286d3f26d3bc6d3866d3516d31b6d2e66d2b16d27,
        0xc6d2486d2136d1df6d1aa6d1766d1426d10f6d0db6d0a86d0756d0426d00f6cf,
        0xdc6cfa96cf776cf456cf126cee16ceaf6ce7d6ce4c6ce1a6cde96cdb86cd876c,
        0xd566cd266ccf66ccc56cc956cc656cc356cc066cbd66cba76cb776cb486cb196,
        0xcaeb6cabc6ca8d6ca5f6ca316ca036c9d56c9a76c9796c94b6c91e6c8f16c8c3,
        0x6c8966c86a6c83d6c8106c7e46c7b76c78b6c75f6c7336c7076c6db6c6b06c68,
        0x46c6596c62e6c6036c5d86c5ad6c5826c5586c52d6c5036c4d96c4af6c4856c4,
        0x5b6c4316c4076c3de6c3b56c38b6c3626c3396c3106c2e76c2bf6c2966c26e6c,
        0x2456c21d6c1f56c1cd6c1a56c17e6c1566c12e6c1076c0e06c0b96c0916c06a6,
        0xc0446c01d6bff66bfd06bfa96bf836bf5d6bf376bf116beeb6bec56be9f6be7a,
        0x6be546be2f6be0a6bde46bdbf6bd9a6bd766bd516bd2c6bd086bce36bcbf6bc9,
        0xb6bc766bc526bc2e6bc0b6bbe76bbc36bba06bb7c6bb596bb366bb126baef6ba,
        0xcc6baaa6ba876ba646ba426ba1f6b9fd6b9da6b9b86b9966b9746b9526b9306b,
        0x90e6b8ed6b8cb6b8aa6b8886b8676b8466b8256b8046b7e36b7c26b7a16b7816,
        0xb7606b7406b71f6b6ff6b6df6b6bf6b69f6b67f6b65f6b63f6b61f6b6006b5e0,
        0x6b5c16b5a16b5826b5636b5446b5256b5066b4e76b4c86b4a96b48b6b46c6b44,
        0xe6b4306b4116b3f36b3d56b3b76b3996b37b6b35d6b3406b3226b3056b2e76b2,
        0xca6b2ac6b28f6b2726b2556b2386b21b6b1fe6b1e26b1c56b1a86b18c6b16f6b,
        0x1536b1376b11b6b0fe6b0e26b0c66b0aa6b08f6b0736b0576b03c6b0206b0056,
        0xafe96afce6afb36af986af7d6af626af476af2c6af116aef66aedc6aec16aea7,
        0x6ae8c6ae726ae586ae3d6ae236ae096adef6add56adbc6ada26ad886ad6e6ad5,
        0x56ad3b6ad226ad096acef6acd66acbd6aca46ac8b6ac726ac596ac406ac286ac,
        0x0f6abf66abde6abc66abad6ab956ab7d6ab646ab4c6ab346ab1c6ab046aaed6a,
        0xad56aabd6aaa66aa8e6aa766aa5f6aa486aa306aa196aa026a9eb6a9d46a9bd6,
        0xa9a66a98f6a9786a9626a94b6a9346a91e6a9076a8f16a8db6a8c56a8ae6a898,
        0x6a8826a86c6a8566a8406a82b6a8156a7ff6a7e96a7d46a7be6a7a96a7946a77,
        0xe6a7696a7546a73f6a72a6a7156a7006a6eb6a6d66a6c16a6ad6a6986a6846a6,
        0x6f6a65b6a6466a6326a61e6a60a6a5f56a5e16a5cd6a5b96a5a66a5926a57e6a,
        0x56a6a5576a5436a5306a51c6a5096a4f56a4e26a4cf6a4bc6a4a96a4966a4836,
        0xa4706a45d6a44a6a4376a4256a4126a3ff6a3ed6a3da6a3c86a3b66a3a36a391,
        0x6a37f6a36d6a35b6a3496a3376a3256a3136a3026a2f06a2de6a2cd6a2bb6a2a,
        0xa6a2986a2876a2766a2646a2536a2426a2316a2206a20f6a1fe6a1ed6a1dd6a1,
        0xcc6a1bb6a1ab6a19a6a18a6a1796a1696a1596a1486a1386a1286a1186a1086a,
        0x0f86a0e86a0d86a0c86a0b96a0a96a0996a08a6a07a6a06b6a05b6a04c6a03d6,
        0xa02d6a01e6a00f6a00069ff169fe269fd369fc469fb569fa769f9869f8969f7b,
        0x69f6c69f5e69f4f69f4169f3369f2469f1669f0869efa69eec69ede69ed069ec,
        0x269eb469ea769e9969e8b69e7e69e7069e6369e5569e4869e3b69e2d69e2069e,
        0x1369e0669df969dec69ddf69dd269dc569db869dac69d9f69d9269d8669d7969,
        0xd6d69d6169d5469d4869d3c69d3069d2369d1769d0b69cff69cf469ce869cdc6,
        0x9cd069cc469cb969cad69ca269c9669c8b69c8069c7469c6969c5e69c5369c48,
        0x69c3d69c3269c2769c1c69c1169c0669bfb69bf169be669bdc69bd169bc769bb,
        0xc69bb269ba869b9e69b9369b8969b7f69b7569b6b69b6169b5869b4e69b4469b,
        0x3a69b3169b2769b1e69b1469b0b69b0169af869aef69ae669add69ad469acb69,
        0xac269ab969ab069aa769a9e69a9669a8d69a8469a7c69a7369a6b69a6369a5a6,
        0x9a5269a4a69a4269a3a69a3269a2a69a2269a1a69a1269a0a69a02699fb699f3,
        0x699ec699e4699dd699d5699ce699c7699c0699b8699b1699aa699a36999c6999,
        0x56998f69988699816997b699746996d69967699606995a699546994e69947699,
        0x416993b699356992f69929699236991d69918699126990c6990769901698fc69,
        0x8f6698f1698ec698e6698e1698dc698d7698d2698cd698c8698c3698bf698ba6,
        0x98b5698b0698ac698a7698a36989f6989a69896698926988e6988a6988669882,
        0x6987e6987a69876698726986f6986b6986769864698606985d6985a698566985,
        0x3698506984d6984a6984769844698416983e6983c69839698366983469831698,
        0x2f6982c6982a698286982669824698216981f6981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 186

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
        checkHeight grid (reachTick 134 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 186 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 186 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 186 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 186 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 186 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 186 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P186
