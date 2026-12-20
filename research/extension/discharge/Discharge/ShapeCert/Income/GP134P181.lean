import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fd753f3753e2753cb753ae7538b7536175331752fb752bf7527d7523,
        0x6751e9751967513f750e2750817501b74fb174f4174ecf74e5874ddd74d5f74c,
        0xdd74c5874bd074b4574ab874a27749957490074869747d17473674699745fc74,
        0x55c744bc7441a74378742d4742307418a740e47403e73f9773ef073e4873da07,
        0x3cf873c5073ba873b0073a58739b07390873861737ba737137366c735c673520,
        0x7347b733d6733317328e731ea73147730a57300472f6372ec372e2372d8472ce,
        0x672c4872bab72b0f72a74729d97293f728a67280d72776726df72648725b3725,
        0x1e7248b723f772365722d372242721b272123720947200771f7a71eed71e6271,
        0xdd771d4d71cc471c3b71bb371b2c71aa671a217199c7191871894718117178f7,
        0x170e7168e7160e7158f715107149271415713997131d712a271227711ae71134,
        0x710bc7104470fcd70f5670ee070e6b70df670d8270d0f70c9c70c2970bb870b4,
        0x770ad670a66709f7709887091a708ac7083f707d370767706fb7069070626705,
        0xbc70553704ea704827041a703b37034c702e6702807021b701b670152700ee70,
        0x08b700286ffc66ff646ff036fea26fe416fde16fd826fd236fcc46fc666fc086,
        0xfbab6fb4e6faf16fa956fa3a6f9de6f9846f9296f8cf6f8766f81c6f7c46f76b,
        0x6f7136f6bc6f6656f60e6f5b76f5616f50c6f4b66f4616f40d6f3b96f3656f31,
        0x16f2be6f26b6f2196f1c76f1756f1246f0d36f0826f0326efe26ef926ef426ee,
        0xf36eea56ee566ee086edbb6ed6d6ed206ecd36ec876ec3a6ebef6eba36eb586e,
        0xb0d6eac26ea786ea2e6e9e46e99a6e9516e9086e8c06e8776e82f6e7e76e7a06,
        0xe7586e7116e6cb6e6846e63e6e5f86e5b36e56d6e5286e4e36e49f6e45a6e416,
        0x6e3d26e38f6e34c6e3086e2c66e2836e2416e1ff6e1bd6e17b6e13a6e0f96e0b,
        0x86e0776e0366dff66dfb66df776df376def86deb96de7a6de3b6ddfd6ddbf6dd,
        0x816dd436dd056dcc86dc8b6dc4e6dc116dbd56db986db5c6db206dae56daa96d,
        0xa6e6da336d9f86d9be6d9836d9496d90f6d8d56d89b6d8626d8286d7ef6d7b66,
        0xd77e6d7456d70d6d6d56d69d6d6656d62d6d5f66d5bf6d5886d5516d51a6d4e4,
        0x6d4ad6d4776d4416d40b6d3d56d3a06d36b6d3366d3016d2cc6d2976d2636d22,
        0xe6d1fa6d1c66d1926d15f6d12b6d0f86d0c56d0926d05f6d02c6cffa6cfc76cf,
        0x956cf636cf316cf006cece6ce9c6ce6b6ce3a6ce096cdd86cda86cd776cd476c,
        0xd166cce66ccb66cc866cc576cc276cbf86cbc96cb9a6cb6b6cb3c6cb0d6cadf6,
        0xcab06ca826ca546ca266c9f86c9ca6c99d6c96f6c9426c9156c8e86c8bb6c88e,
        0x6c8616c8356c8096c7dc6c7b06c7846c7586c72d6c7016c6d56c6aa6c67f6c65,
        0x46c6296c5fe6c5d36c5a96c57e6c5546c5296c4ff6c4d56c4ab6c4826c4586c4,
        0x2f6c4056c3dc6c3b36c38a6c3616c3386c30f6c2e76c2be6c2966c26d6c2456c,
        0x21d6c1f56c1ce6c1a66c17e6c1576c12f6c1086c0e16c0ba6c0936c06c6c0466,
        0xc01f6bff96bfd26bfac6bf866bf606bf3a6bf146beee6bec86bea36be7e6be58,
        0x6be336be0e6bde96bdc46bd9f6bd7a6bd566bd316bd0d6bce96bcc46bca06bc7,
        0xc6bc586bc346bc116bbed6bbca6bba66bb836bb606bb3c6bb196baf66bad46ba,
        0xb16ba8e6ba6c6ba496ba276ba046b9e26b9c06b99e6b97c6b95a6b9396b9176b,
        0x8f56b8d46b8b36b8916b8706b84f6b82e6b80d6b7ec6b7cb6b7ab6b78a6b76a6,
        0xb7496b7296b7096b6e96b6c96b6a96b6896b6696b6496b62a6b60a6b5eb6b5cb,
        0x6b5ac6b58d6b56e6b54f6b5306b5116b4f26b4d46b4b56b4966b4786b45a6b43,
        0xb6b41d6b3ff6b3e16b3c36b3a56b3876b36a6b34c6b32e6b3116b2f46b2d66b2,
        0xb96b29c6b27f6b2626b2456b2286b20b6b1ef6b1d26b1b56b1996b17d6b1606b,
        0x1446b1286b10c6b0f06b0d46b0b86b09c6b0806b0656b0496b02e6b0126aff76,
        0xafdc6afc16afa66af8b6af706af556af3a6af1f6af046aeea6aecf6aeb56ae9b,
        0x6ae806ae666ae4c6ae326ae186adfe6ade46adca6adb06ad976ad7d6ad646ad4,
        0xa6ad316ad176acfe6ace56accc6acb36ac9a6ac816ac686ac4f6ac376ac1e6ac,
        0x066abed6abd56abbc6aba46ab8c6ab746ab5c6ab446ab2c6ab146aafc6aae46a,
        0xacd6aab56aa9d6aa866aa6f6aa576aa406aa296aa126a9fa6a9e36a9cd6a9b66,
        0xa99f6a9886a9716a95b6a9446a92e6a9176a9016a8eb6a8d46a8be6a8a86a892,
        0x6a87c6a8666a8506a83a6a8256a80f6a7f96a7e46a7ce6a7b96a7a46a78e6a77,
        0x96a7646a74f6a73a6a7256a7106a6fb6a6e66a6d16a6bd6a6a86a6946a67f6a6,
        0x6b6a6566a6426a62e6a61a6a6056a5f16a5dd6a5c96a5b66a5a26a58e6a57a6a,
        0x5676a5536a5406a52c6a5196a5056a4f26a4df6a4cc6a4b96a4a66a4936a4806,
        0xa46d6a45a6a4476a4346a4226a40f6a3fd6a3ea6a3d86a3c66a3b36a3a16a38f,
        0x6a37d6a36b6a3596a3476a3356a3236a3116a3006a2ee6a2dc6a2cb6a2b96a2a,
        0x86a2976a2856a2746a2636a2526a2416a2306a21f6a20e6a1fd6a1ec6a1dc6a1,
        0xcb6a1ba6a1aa6a1996a1896a1786a1686a1586a1486a1376a1276a1176a1076a,
        0x0f76a0e76a0d86a0c86a0b86a0a86a0996a0896a07a6a06a6a05b6a04c6a03c6,
        0xa02d6a01e6a00f6a00069ff169fe269fd369fc469fb569fa769f9869f8969f7b,
        0x69f6c69f5e69f5069f4169f3369f2569f1769f0969efa69eec69edf69ed169ec,
        0x369eb569ea769e9a69e8c69e7e69e7169e6369e5669e4969e3b69e2e69e2169e,
        0x1469e0769dfa69ded69de069dd369dc669dba69dad69da069d9469d8769d7b69,
        0xd6e69d6269d5569d4969d3d69d3169d2569d1969d0d69d0169cf569ce969cdd6,
        0x9cd269cc669cba69caf69ca369c9869c8c69c8169c7669c6b69c5f69c5469c49,
        0x69c3e69c3369c2869c1d69c1369c0869bfd69bf369be869bdd69bd369bc969bb,
        0xe69bb469baa69b9f69b9569b8b69b8169b7769b6d69b6369b5969b5069b4669b,
        0x3c69b3369b2969b2069b1669b0d69b0369afa69af169ae869adf69ad669acd69,
        0xac469abb69ab269aa969aa069a9869a8f69a8669a7e69a7569a6d69a6569a5c6,
        0x9a5469a4c69a4469a3c69a3469a2c69a2469a1c69a1469a0c69a04699fd699f5,
        0x699ee699e6699df699d7699d0699c9699c2699ba699b3699ac699a56999e6999,
        0x8699916998a699836997d699766996f69969699626995c699566994f69949699,
        0x436993d69937699316992b699256991f6991a699146990e6990969903698fe69,
        0x8f8698f3698ed698e8698e3698de698d9698d4698cf698ca698c5698c0698bb6,
        0x98b7698b2698ae698a9698a5698a06989c69898698936988f6988b6988769883,
        0x6987f6987b6987769874698706986c6986969865698626985e6985b698586985,
        0x4698516984e6984b6984869845698426983f6983d6983a698376983569832698,
        0x306982d6982b69829698276982469822698206981e6981c6981b698196981769,
        0x8156981469812698116980f6980e6980d6980b6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753fe753f8753eb753d7753bd7539c753767534975316752dd7529e752597520,
        0xf751c07516a75110750b17504e74fe674f7974f0874e9374e1a74d9e74d1e74c,
        0x9a74c1474b8b74afe74a6f749de7494a748b47481d74783746e77464a745ac74,
        0x50c7446b743c97432574281741dd741377409173fea73f4373e9c73df473d4c7,
        0x3ca473bfc73b5473aac73a047395c738b47380d73766736bf7361973573734cd,
        0x7342873383732df7323c73198730f67305472fb372f1272e7272dd372d3572c9,
        0x772bf972b5d72ac172a267298c728f272859727c17272a72693725fd72568724,
        0xd472441723ae7231c7228b721fa7216a720db7204d71fc071f3371ea771e1c71,
        0xd9271d0871c7f71bf771b7071ae971a63719de71959718d671853717d07174f7,
        0x16ce7164d715ce7154f714d171454713d77135b712df71264711ea71171710f8,
        0x710807100870f9170f1b70ea570e3070dbc70d4870cd570c6270bf070b7f70b0,
        0xe70a9e70a2e709bf70951708e370876708097079c70731706c67065b705f1705,
        0x877051e704b67044e703e67037f70319702b37024e701e97018470120700bd70,
        0x05a6fff76ff956ff336fed26fe716fe116fdb16fd526fcf36fc956fc376fbd96,
        0xfb7c6fb1f6fac36fa676fa0c6f9b16f9566f8fc6f8a26f8496f7f06f7976f73f,
        0x6f6e76f6906f6396f5e26f58c6f5366f4e16f48c6f4376f3e36f38e6f33b6f2e,
        0x86f2956f2426f1f06f19e6f14c6f0fb6f0aa6f05a6f0096efba6ef6a6ef1b6ee,
        0xcc6ee7d6ee2f6ede16ed946ed466ecf96ecad6ec616ec146ebc96eb7d6eb326e,
        0xae76ea9d6ea536ea096e9bf6e9766e92d6e8e46e89b6e8536e80b6e7c36e77c6,
        0xe7356e6ee6e6a86e6616e61b6e5d56e5906e54b6e5066e4c16e47c6e4386e3f4,
        0x6e3b16e36d6e32a6e2e76e2a46e2626e2206e1de6e19c6e15a6e1196e0d86e09,
        0x76e0576e0166dfd66df966df576df176ded86de996de5a6de1c6ddde6dd9f6dd,
        0x626dd246dce76dca96dc6c6dc2f6dbf36dbb66db7a6db3e6db036dac76da8c6d,
        0xa516da166d9db6d9a06d9666d92c6d8f26d8b86d87e6d8456d80c6d7d36d79a6,
        0xd7616d7296d6f16d6b96d6816d6496d6126d5da6d5a36d56c6d5356d4ff6d4c8,
        0x6d4926d45c6d4266d3f06d3bb6d3856d3506d31b6d2e66d2b16d27d6d2496d21,
        0x46d1e06d1ac6d1796d1456d1126d0de6d0ab6d0786d0466d0136cfe16cfae6cf,
        0x7c6cf4a6cf186cee76ceb56ce846ce536ce226cdf16cdc06cd8f6cd5f6cd2e6c,
        0xcfe6ccce6cc9e6cc6f6cc3f6cc106cbe06cbb16cb826cb536cb246caf66cac76,
        0xca996ca6b6ca3d6ca0f6c9e16c9b46c9866c9596c92b6c8fe6c8d16c8a46c878,
        0x6c84b6c81f6c7f26c7c66c79a6c76e6c7426c7176c6eb6c6c06c6956c6696c63,
        0xe6c6136c5e96c5be6c5936c5696c53f6c5146c4ea6c4c06c4976c46d6c4436c4,
        0x1a6c3f06c3c76c39e6c3756c34c6c3236c2fb6c2d26c2aa6c2826c2596c2316c,
        0x2096c1e16c1ba6c1926c16b6c1436c11c6c0f56c0ce6c0a76c0806c0596c0326,
        0xc00c6bfe56bfbf6bf996bf736bf4d6bf276bf016bedb6beb66be906be6b6be46,
        0x6be206bdfb6bdd66bdb16bd8d6bd686bd436bd1f6bcfb6bcd66bcb26bc8e6bc6,
        0xa6bc466bc236bbff6bbdb6bbb86bb946bb716bb4e6bb2b6bb086bae56bac26ba,
        0x9f6ba7d6ba5a6ba386ba166b9f36b9d16b9af6b98d6b96b6b9496b9286b9066b,
        0x8e56b8c36b8a26b8816b8606b83e6b81e6b7fd6b7dc6b7bb6b79b6b77a6b75a6,
        0xb7396b7196b6f96b6d96b6b96b6996b6796b6596b63a6b61a6b5fa6b5db6b5bc,
        0x6b59d6b57d6b55e6b53f6b5206b5026b4e36b4c46b4a66b4876b4696b44a6b42,
        0xc6b40e6b3f06b3d26b3b46b3966b3786b35b6b33d6b3206b3026b2e56b2c86b2,
        0xaa6b28d6b2706b2536b2366b21a6b1fd6b1e06b1c46b1a76b18b6b16e6b1526b,
        0x1366b11a6b0fe6b0e26b0c66b0aa6b08e6b0736b0576b03c6b0206b0056afe96,
        0xafce6afb36af986af7d6af626af476af2d6af126aef76aedd6aec26aea86ae8d,
        0x6ae736ae596ae3f6ae256ae0b6adf16add76adbd6ada46ad8a6ad706ad576ad3,
        0xd6ad246ad0b6acf26acd96acbf6aca66ac8e6ac756ac5c6ac436ac2a6ac126ab,
        0xf96abe16abc96abb06ab986ab806ab686ab506ab386ab206ab086aaf06aad86a,
        0xac16aaa96aa926aa7a6aa636aa4c6aa346aa1d6aa066a9ef6a9d86a9c16a9aa6,
        0xa9936a97d6a9666a94f6a9396a9226a90c6a8f66a8df6a8c96a8b36a89d6a887,
        0x6a8716a85b6a8456a8306a81a6a8046a7ef6a7d96a7c46a7ae6a7996a7846a76,
        0xe6a7596a7446a72f6a71a6a7056a6f16a6dc6a6c76a6b26a69e6a6896a6756a6,
        0x616a64c6a6386a6246a6106a5fb6a5e76a5d36a5c06a5ac6a5986a5846a5706a,
        0x55d6a5496a5366a5226a50f6a4fc6a4e86a4d56a4c26a4af6a49c6a4896a4766,
        0xa4636a4516a43e6a42b6a4196a4066a3f46a3e16a3cf6a3bc6a3aa6a3986a386,
        0x6a3746a3626a3506a33e6a32c6a31a6a3096a2f76a2e56a2d46a2c26a2b16a29,
        0xf6a28e6a27d6a26c6a25a6a2496a2386a2276a2166a2056a1f56a1e46a1d36a1,
        0xc36a1b26a1a16a1916a1816a1706a1606a1506a13f6a12f6a11f6a10f6a0ff6a,
        0x0ef6a0e06a0d06a0c06a0b06a0a16a0916a0826a0726a0636a0536a0446a0356,
        0xa0266a0166a00769ff869fe969fdb69fcc69fbd69fae69f9f69f9169f8269f74,
        0x69f6569f5769f4869f3a69f2c69f1e69f1069f0169ef369ee569ed869eca69eb,
        0xc69eae69ea069e9369e8569e7869e6a69e5d69e4f69e4269e3569e2869e1a69e,
        0x0d69e0069df369de669dd969dcd69dc069db369da669d9a69d8d69d8169d7469,
        0xd6869d5c69d4f69d4369d3769d2b69d1f69d1369d0769cfb69cef69ce369cd76,
        0x9ccc69cc069cb569ca969c9e69c9269c8769c7b69c7069c6569c5a69c4f69c44,
        0x69c3969c2e69c2369c1869c0d69c0369bf869bed69be369bd869bce69bc369bb,
        0x969baf69ba569b9a69b9069b8669b7c69b7269b6869b5e69b5569b4b69b4169b,
        0x3869b2e69b2469b1b69b1169b0869aff69af669aec69ae369ada69ad169ac869,
        0xabf69ab669aad69aa569a9c69a9369a8b69a8269a7a69a7169a6969a6069a586,
        0x9a5069a4869a4069a3869a3069a2869a2069a1869a1069a0869a01699f9699f1,
        0x699ea699e3699db699d4699cc699c5699be699b7699b0699a9699a26999b6999,
        0x46998d699876998069979699736996c699666995f69959699536994c69946699,
        0x406993a699346992e69928699226991c69917699116990b6990669900698fb69,
        0x8f5698f0698eb698e6698e0698db698d6698d1698cc698c7698c3698be698b96,
        0x98b4698b0698ab698a7698a26989e6989a69895698916988d698896988569881,
        0x6987d6987969876698726986e6986b6986769863698606985d69859698566985,
        0x3698506984d6984a6984769844698416983e6983b69839698366983469831698,
        0x2f6982c6982a698286982669823698216981f6981d6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 181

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
        checkHeight grid (reachTick 134 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 134 181 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 181 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 134 181 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 181 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 181 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 181 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 181 :=
    (Slice.join 137663
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 181 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 181 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 181 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 181 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P181
