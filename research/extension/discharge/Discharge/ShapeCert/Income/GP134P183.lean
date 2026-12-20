import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfc75bef75bdb75bbe75b9975b6d75b3875afc75ab975a6e75a1c759c,
        0x475964758fe7589275820757a97572c756aa75623755977550775473753db753,
        0x3f752a0751fe75159750b17500674f5974eab74dfa74d4874c9374bde74b2774,
        0xa6f749b6748fd7484274787746cc746107455474498743dc7431f74263741a77,
        0x40eb7403073f7573eba73e0073d4673c8d73bd573b1d73a66739af738f973844,
        0x73790736dd7362a73578734c87341873369732ba7320d73161730b57300b72f6,
        0x172eb972e1172d6a72cc572c2072b7c72ad972a3772997728f772858727ba727,
        0x1d72681725e57254b724b27241972382722ec72256721c17212d7209b7200971,
        0xf7871ee771e5871dca71d3c71caf71c2371b9871b0e71a85719fc71974718ed7,
        0x1867717e27175d716da71657715d571553714d271453713d371355712d77125a,
        0x711de71162710e77106d70ff470f7b70f0370e8c70e1570d9f70d2970cb470c4,
        0x070bcd70b5a70ae870a7670a057099570925708b670847707d97076c706ff706,
        0x9370627705bc70551704e77047e70415703ac70344702dd7027670210701aa70,
        0x145700e07007c700186ffb56ff526fef06fe8e6fe2d6fdcc6fd6c6fd0c6fcac6,
        0xfc4d6fbef6fb916fb336fad66fa796fa1d6f9c16f9656f90a6f8b06f8566f7fc,
        0x6f7a36f74a6f6f16f6996f6416f5ea6f5936f53c6f4e66f4906f43b6f3e66f39,
        0x16f33d6f2e96f2956f2426f1ef6f19d6f14b6f0f96f0a86f0576f0066efb66ef,
        0x666ef166eec76ee776ee296edda6ed8c6ed3f6ecf16eca46ec576ec0b6ebbf6e,
        0xb736eb276eadc6ea916ea476e9fc6e9b26e9696e91f6e8d66e88d6e8456e7fc6,
        0xe7b46e76d6e7256e6de6e6976e6516e60a6e5c46e57f6e5396e4f46e4af6e46a,
        0x6e4266e3e16e39d6e35a6e3166e2d36e2906e24d6e20b6e1c96e1876e1456e10,
        0x46e0c26e0816e0416e0006dfc06df806df406df006dec16de826de436de046dd,
        0xc66dd876dd496dd0c6dcce6dc916dc536dc166dbda6db9d6db616db256dae96d,
        0xaad6da726da366d9fb6d9c06d9866d94b6d9116d8d76d89d6d8636d82a6d7f06,
        0xd7b76d77e6d7466d70d6d6d56d69d6d6656d62d6d5f56d5be6d5876d5506d519,
        0x6d4e26d4ab6d4756d43f6d4096d3d36d39e6d3686d3336d2fe6d2c96d2946d25,
        0xf6d22b6d1f76d1c26d18e6d15b6d1276d0f46d0c06d08d6d05a6d0276cff56cf,
        0xc26cf906cf5e6cf2c6cefa6cec86ce976ce656ce346ce036cdd26cda16cd706c,
        0xd406cd0f6ccdf6ccaf6cc7f6cc506cc206cbf06cbc16cb926cb636cb346cb056,
        0xcad76caa86ca7a6ca4b6ca1d6c9ef6c9c26c9946c9666c9396c90c6c8df6c8b2,
        0x6c8856c8586c82c6c7ff6c7d36c7a76c77a6c74f6c7236c6f76c6cb6c6a06c67,
        0x56c64a6c61f6c5f46c5c96c59e6c5746c5496c51f6c4f56c4cb6c4a16c4776c4,
        0x4d6c4236c3fa6c3d16c3a76c37e6c3556c32c6c3046c2db6c2b26c28a6c2626c,
        0x23a6c2116c1ea6c1c26c19a6c1726c14b6c1236c0fc6c0d56c0ae6c0876c0606,
        0xc0396c0136bfec6bfc66bf9f6bf796bf536bf2d6bf076bee16bebc6be966be71,
        0x6be4b6be266be016bddc6bdb76bd926bd6d6bd496bd246bd006bcdb6bcb76bc9,
        0x36bc6f6bc4b6bc276bc036bbe06bbbc6bb996bb756bb526bb2f6bb0c6bae96ba,
        0xc66baa36ba806ba5e6ba3b6ba196b9f76b9d46b9b26b9906b96e6b94d6b92b6b,
        0x9096b8e86b8c66b8a56b8836b8626b8416b8206b7ff6b7de6b7bd6b79d6b77c6,
        0xb75c6b73b6b71b6b6fb6b6db6b6ba6b69b6b67b6b65b6b63b6b61b6b5fc6b5dc,
        0x6b5bd6b59e6b57f6b5606b5406b5226b5036b4e46b4c56b4a76b4886b46a6b44,
        0xb6b42d6b40f6b3f16b3d36b3b56b3976b3796b35b6b33e6b3206b3026b2e56b2,
        0xc86b2aa6b28d6b2706b2536b2366b2196b1fd6b1e06b1c36b1a76b18a6b16e6b,
        0x1526b1356b1196b0fd6b0e16b0c56b0a96b08e6b0726b0566b03b6b01f6b0046,
        0xafe96afcd6afb26af976af7c6af616af466af2b6af116aef66aedb6aec16aea6,
        0x6ae8c6ae726ae586ae3d6ae236ae096adef6add56adbc6ada26ad886ad6f6ad5,
        0x56ad3c6ad226ad096acf06acd76acbe6aca56ac8c6ac736ac5a6ac416ac286ac,
        0x106abf76abdf6abc66abae6ab966ab7e6ab656ab4d6ab356ab1d6ab066aaee6a,
        0xad66aabe6aaa76aa8f6aa786aa606aa496aa326aa1b6aa036a9ec6a9d56a9be6,
        0xa9a86a9916a97a6a9636a94d6a9366a9206a9096a8f36a8dd6a8c66a8b06a89a,
        0x6a8846a86e6a8586a8426a82d6a8176a8016a7ec6a7d66a7c16a7ab6a7966a78,
        0x16a76b6a7566a7416a72c6a7176a7026a6ed6a6d96a6c46a6af6a69b6a6866a6,
        0x726a65d6a6496a6356a6206a60c6a5f86a5e46a5d06a5bc6a5a86a5946a5816a,
        0x56d6a5596a5466a5326a51f6a50b6a4f86a4e56a4d26a4bf6a4ab6a4986a4856,
        0xa4736a4606a44d6a43a6a4286a4156a4026a3f06a3dd6a3cb6a3b96a3a66a394,
        0x6a3826a3706a35e6a34c6a33a6a3286a3166a3056a2f36a2e16a2d06a2be6a2a,
        0xd6a29c6a28a6a2796a2686a2576a2456a2346a2236a2126a2026a1f16a1e06a1,
        0xcf6a1bf6a1ae6a19e6a18d6a17d6a16c6a15c6a14c6a13c6a12b6a11b6a10b6a,
        0x0fb6a0eb6a0dc6a0cc6a0bc6a0ac6a09d6a08d6a07e6a06e6a05f6a04f6a0406,
        0xa0316a0226a0136a00369ff469fe569fd769fc869fb969faa69f9b69f8d69f7e,
        0x69f7069f6169f5369f4469f3669f2869f1a69f0c69efe69ef069ee269ed469ec,
        0x669eb869eaa69e9c69e8f69e8169e7469e6669e5969e4b69e3e69e3169e2469e,
        0x1769e0969dfc69def69de269dd669dc969dbc69daf69da369d9669d8969d7d69,
        0xd7169d6469d5869d4b69d3f69d3369d2769d1b69d0f69d0369cf769ceb69cdf6,
        0x9cd469cc869cbc69cb169ca569c9a69c8e69c8369c7869c6c69c6169c5669c4b,
        0x69c4069c3569c2a69c1f69c1469c0a69bff69bf469bea69bdf69bd569bca69bc,
        0x069bb569bab69ba169b9769b8d69b8369b7969b6f69b6569b5b69b5169b4769b,
        0x3e69b3469b2a69b2169b1769b0e69b0569afb69af269ae969ae069ad769ace69,
        0xac569abc69ab369aaa69aa169a9969a9069a8769a7f69a7669a6e69a6669a5d6,
        0x9a5569a4d69a4569a3d69a3469a2c69a2569a1d69a1569a0d69a05699fe699f6,
        0x699ef699e7699e0699d8699d1699ca699c2699bb699b4699ad699a66999f6999,
        0x8699916998b699846997d699776997069969699636995d69956699506994a699,
        0x446993e69937699316992c69926699206991a699146990f6990969903698fe69,
        0x8f9698f3698ee698e9698e3698de698d9698d4698cf698ca698c5698c1698bc6,
        0x98b7698b2698ae698a9698a5698a06989c69898698946988f6988b6988769883,
        0x6987f6987b6987869874698706986c6986969865698626985e6985b698586985,
        0x5698516984e6984b698486984569842698406983d6983a698376983569832698,
        0x306982e6982b69829698276982569822698206981e6981d6981b698196981769,
        0x8156981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bfe75bf675be575bcc75bac75b8375b5275b1a75adb75a9375a45759f07599,
        0x475931758c875859757e47576a756eb75666755dd7554f754bd754277538d752,
        0xf07524f751ab751047505b74faf74f0274e5274da074ced74c3874b8274aca74,
        0xa12749597489f747e4747297466e745b2744f5744397437d742c174205741497,
        0x408d73fd273f1773e5d73da373ce973c3173b7873ac173a0a739547389f737ea,
        0x7373673683735d1735207346f733c07331173263731b77310b7306072fb672f0,
        0xd72e6572dbd72d1772c7272bce72b2b72a88729e772946728a7728087276b726,
        0xce7263372598724fe72465723cd72337722a07220b72177720e47205171fc071,
        0xf2f71e9f71e1171d8271cf571c6971bde71b5371ac971a40719b871931718aa7,
        0x1824717a07171b7169871615715947151371492714137139471316712987121c,
        0x711a071125710aa7103070fb770f3f70ec770e5070dda70d6470cef70c7a70c0,
        0x670b9370b2170aaf70a3d709cd7095d708ed7087e70810707a270735706c8706,
        0x5d705f1705867051c704b270449703e07037870311702aa70243701dd7017770,
        0x112700ae7004a6ffe66ff836ff216febf6fe5d6fdfc6fd9c6fd3c6fcdc6fc7d6,
        0xfc1e6fbc06fb626fb046faa76fa4b6f9ef6f9936f9386f8dd6f8836f8296f7cf,
        0x6f7766f71d6f6c56f66d6f6156f5be6f5676f5116f4bb6f4666f4106f3bb6f36,
        0x76f3136f2bf6f26c6f2196f1c66f1746f1226f0d06f07f6f02e6efde6ef8d6ef,
        0x3e6eeee6ee9f6ee506ee026edb36ed656ed186eccb6ec7e6ec316ebe56eb996e,
        0xb4d6eb026eab76ea6c6ea226e9d76e98e6e9446e8fb6e8b26e8696e8216e7d86,
        0xe7916e7496e7026e6bb6e6746e62e6e5e76e5a16e55c6e5166e4d16e48c6e448,
        0x6e4036e3bf6e37b6e3386e2f56e2b26e26f6e22c6e1ea6e1a86e1666e1246e0e,
        0x36e0a26e0616e0206dfe06dfa06df606df206dee06dea16de626de236dde56dd,
        0xa66dd686dd2a6dced6dcaf6dc726dc356dbf86dbbb6db7f6db436db076dacb6d,
        0xa8f6da546da196d9de6d9a36d9686d92e6d8f46d8ba6d8806d8476d80d6d7d46,
        0xd79b6d7626d7296d6f16d6b96d6816d6496d6116d5da6d5a26d56b6d5346d4fd,
        0x6d4c76d4906d45a6d4246d3ee6d3b86d3836d34d6d3186d2e36d2ae6d27a6d24,
        0x56d2116d1dc6d1a86d1756d1416d10d6d0da6d0a76d0746d0416d00e6cfdb6cf,
        0xa96cf776cf456cf136cee16ceaf6ce7e6ce4c6ce1b6cdea6cdb96cd896cd586c,
        0xd286ccf76ccc76cc976cc676cc386cc086cbd96cba96cb7a6cb4b6cb1c6caee6,
        0xcabf6ca916ca636ca346ca066c9d96c9ab6c97d6c9506c9226c8f56c8c86c89b,
        0x6c86e6c8426c8156c7e96c7bd6c7916c7646c7396c70d6c6e16c6b66c68a6c65,
        0xf6c6346c6096c5de6c5b36c5896c55e6c5346c50a6c4e06c4b66c48c6c4626c4,
        0x386c40f6c3e56c3bc6c3936c36a6c3416c3186c2ef6c2c76c29e6c2766c24e6c,
        0x2266c1fd6c1d66c1ae6c1866c15f6c1376c1106c0e96c0c16c09a6c0736c04d6,
        0xc0266bfff6bfd96bfb36bf8c6bf666bf406bf1a6bef46becf6bea96be836be5e,
        0x6be396be136bdee6bdc96bda46bd806bd5b6bd366bd126bced6bcc96bca56bc8,
        0x16bc5d6bc396bc156bbf26bbce6bbaa6bb876bb646bb406bb1d6bafa6bad76ba,
        0xb56ba926ba6f6ba4d6ba2a6ba086b9e66b9c36b9a16b97f6b95d6b93c6b91a6b,
        0x8f86b8d76b8b56b8946b8736b8526b8306b80f6b7ef6b7ce6b7ad6b78c6b76c6,
        0xb74b6b72b6b70b6b6eb6b6cb6b6ab6b68b6b66b6b64b6b62b6b60c6b5ec6b5cd,
        0x6b5ad6b58e6b56f6b5506b5316b5126b4f36b4d56b4b66b4976b4796b45a6b43,
        0xc6b41e6b4006b3e26b3c46b3a66b3886b36a6b34c6b32f6b3116b2f46b2d66b2,
        0xb96b29c6b27f6b2626b2456b2286b20b6b1ee6b1d26b1b56b1996b17c6b1606b,
        0x1446b1276b10b6b0ef6b0d36b0b76b09c6b0806b0646b0496b02d6b0126aff66,
        0xafdb6afc06afa56af8a6af6f6af546af396af1e6af036aee96aece6aeb46ae99,
        0x6ae7f6ae656ae4a6ae306ae166adfc6ade26adc96adaf6ad956ad7b6ad626ad4,
        0x86ad2f6ad166acfc6ace36acca6acb16ac986ac7f6ac666ac4d6ac356ac1c6ac,
        0x046abeb6abd36abba6aba26ab8a6ab726ab596ab416ab296ab116aafa6aae26a,
        0xaca6aab36aa9b6aa836aa6c6aa556aa3d6aa266aa0f6a9f86a9e16a9ca6a9b36,
        0xa99c6a9856a96f6a9586a9416a92b6a9146a8fe6a8e86a8d16a8bb6a8a56a88f,
        0x6a8796a8636a84d6a8376a8226a80c6a7f66a7e16a7cb6a7b66a7a06a78b6a77,
        0x66a7616a74c6a7376a7226a70d6a6f86a6e36a6ce6a6ba6a6a56a6906a67c6a6,
        0x676a6536a63f6a62a6a6166a6026a5ee6a5da6a5c66a5b26a59e6a58b6a5776a,
        0x5636a5506a53c6a5296a5156a5026a4ee6a4db6a4c86a4b56a4a26a48f6a47c6,
        0xa4696a4566a4446a4316a41e6a40c6a3f96a3e76a3d46a3c26a3b06a39d6a38b,
        0x6a3796a3676a3556a3436a3316a31f6a30e6a2fc6a2ea6a2d96a2c76a2b66a2a,
        0x46a2936a2826a2706a25f6a24e6a23d6a22c6a21b6a20a6a1f96a1e86a1d86a1,
        0xc76a1b66a1a66a1956a1856a1746a1646a1546a1446a1336a1236a1136a1036a,
        0x0f36a0e36a0d46a0c46a0b46a0a56a0956a0856a0766a0666a0576a0486a0386,
        0xa0296a01a6a00b69ffc69fed69fde69fcf69fc069fb269fa369f9469f8669f77,
        0x69f6869f5a69f4c69f3d69f2f69f2169f1369f0569ef769ee969edb69ecd69eb,
        0xf69eb169ea369e9669e8869e7a69e6d69e6069e5269e4569e3869e2a69e1d69e,
        0x1069e0369df669de969ddc69dcf69dc269db669da969d9c69d9069d8369d7769,
        0xd6a69d5e69d5269d4569d3969d2d69d2169d1569d0969cfd69cf169ce569cda6,
        0x9cce69cc269cb769cab69ca069c9469c8969c7d69c7269c6769c5c69c5169c46,
        0x69c3a69c3069c2569c1a69c0f69c0469bfa69bef69be469bda69bcf69bc569bb,
        0xb69bb069ba669b9c69b9269b8869b7e69b7469b6a69b6069b5669b4c69b4369b,
        0x3969b2f69b2669b1c69b1369b0969b0069af769aee69ae469adb69ad269ac969,
        0xac069ab769aaf69aa669a9d69a9469a8c69a8369a7b69a7269a6a69a6169a596,
        0x9a5169a4969a4169a3969a3069a2969a2169a1969a1169a0969a02699fa699f2,
        0x699eb699e3699dc699d5699cd699c6699bf699b8699b1699aa699a36999c6999,
        0x56998e69987699806997a699736996d699666996069959699536994d69947699,
        0x416993a699346992e69929699236991d69917699116990c6990669901698fb69,
        0x8f6698f1698eb698e6698e1698dc698d7698d2698cd698c8698c3698be698b96,
        0x98b5698b0698ac698a7698a36989e6989a69896698926988d698896988569881,
        0x6987d6987a69876698726986e6986b6986769864698606985d69859698566985,
        0x3698506984d6984a6984769844698416983e6983b69839698366983469831698,
        0x2f6982c6982a698286982669823698216981f6981d6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 183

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
        checkHeight grid (reachTick 134 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 134 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 134 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 183 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 183 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 183 :=
    (Slice.join 137663
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 183 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 183 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 183 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P183
