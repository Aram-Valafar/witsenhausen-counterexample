import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079be479b9079b0779a4a7995e7984a7970b795ad794317929c790f178f3,
        0x878d7278ba0789c7787ec7860d7842e782507807377e9a77cc677af67792a777,
        0x64775a5773eb772387708b76ee576d4576bad76a1a7688f76708765897641076,
        0x29d7613075fc875e6775d0b75bb575a6375917757d07568f7555175419752e57,
        0x51b67508b74f6574e4274d2474c0974af3749e0748d1747c6746be745b9744b8,
        0x743ba742c0741c8740d373fe273ef373e0873d1e73c3873b5573a7473995738b,
        0x9737e073709736347356173491733c3732f77322d73165730a072fdc72f1a72e,
        0x5a72d9c72ce072c2672b6d72ab672a017294e7289c727ec7273d72690725e572,
        0x53b72492723eb72346722a2721ff7215d720bd7201f71f8171ee571e4a71db07,
        0x1d1871c8171bea71b5671ac271a2f7199e7190d7187e717f071762716d67164b,
        0x715c171538714af71428713a27131c712987121571192711107108f7100f70f9,
        0x070f1270e9570e1870d9c70d2170ca770c2d70bb570b3d70ac670a4f709da709,
        0x65708f17087d7080a7079870727706b670646705d670568704fa7048c7041f70,
        0x3b370347702dd70272702087019f70137700cf70067700006ff9a6ff346fecf6,
        0xfe6a6fe066fda36fd406fcdd6fc7b6fc1a6fbb96fb586faf86fa996fa3a6f9db,
        0x6f97d6f91f6f8c26f8666f8096f7ae6f7536f6f86f69d6f6436f5ea6f5916f53,
        0x86f4e06f4886f4316f3da6f3836f32d6f2d86f2826f22d6f1d96f1856f1316f0,
        0xdd6f08a6f0386efe66ef946ef426eef16eea06ee506ee006edb06ed616ed126e,
        0xcc36ec746ec266ebd96eb8b6eb3e6eaf26eaa56ea596ea0e6e9c26e9776e92c6,
        0xe8e26e8986e84e6e8056e7bb6e7726e72a6e6e16e6996e6526e60a6e5c36e57c,
        0x6e5366e4ef6e4a96e4636e41e6e3d96e3946e34f6e30b6e2c66e2836e23f6e1f,
        0xc6e1b96e1766e1336e0f16e0af6e06d6e02b6dfea6dfa96df686df276dee76de,
        0xa76de676de276dde86dda96dd6a6dd2b6dced6dcae6dc706dc336dbf56dbb86d,
        0xb7a6db3d6db016dac46da886da4c6da106d9d46d9996d95e6d9236d8e86d8ad6,
        0xd8736d8396d7ff6d7c56d78b6d7526d7196d6e06d6a76d66e6d6366d5fe6d5c6,
        0x6d58e6d5566d51f6d4e76d4b06d4796d4436d40c6d3d66d39f6d3696d3346d2f,
        0xe6d2c86d2936d25e6d2296d1f46d1c06d18b6d1576d1236d0ef6d0bb6d0886d0,
        0x546d0216cfee6cfbb6cf886cf556cf236cef16cebf6ce8d6ce5b6ce296cdf86c,
        0xdc66cd956cd646cd336cd026ccd26cca16cc716cc416cc116cbe16cbb26cb826,
        0xcb536cb236caf46cac56ca966ca686ca396ca0b6c9dd6c9af6c9816c9536c925,
        0x6c8f86c8ca6c89d6c8706c8436c8166c7e96c7bc6c7906c7646c7376c70b6c6d,
        0xf6c6b46c6886c65c6c6316c6066c5db6c5af6c5856c55a6c52f6c5056c4da6c4,
        0xb06c4866c45c6c4326c4086c3de6c3b56c38b6c3626c3396c3106c2e76c2be6c,
        0x2956c26d6c2446c21c6c1f36c1cb6c1a36c17b6c1546c12c6c1046c0dd6c0b56,
        0xc08e6c0676c0406c0196bff26bfcc6bfa56bf7f6bf586bf326bf0c6bee66bec0,
        0x6be9a6be746be4f6be296be046bddf6bdb96bd946bd6f6bd4b6bd266bd016bcd,
        0xd6bcb86bc946bc6f6bc4b6bc276bc036bbdf6bbbc6bb986bb746bb516bb2e6bb,
        0x0a6bae76bac46baa16ba7e6ba5b6ba396ba166b9f46b9d16b9af6b98d6b96b6b,
        0x9496b9276b9056b8e36b8c16b8a06b87e6b85d6b83c6b81b6b7f96b7d86b7b86,
        0xb7976b7766b7556b7356b7146b6f46b6d46b6b36b6936b6736b6536b6336b614,
        0x6b5f46b5d46b5b56b5956b5766b5576b5386b5196b4fa6b4db6b4bc6b49d6b47,
        0xe6b4606b4416b4236b4056b3e66b3c86b3aa6b38c6b36e6b3506b3336b3156b2,
        0xf76b2da6b2bc6b29f6b2826b2656b2476b22a6b20d6b1f16b1d46b1b76b19a6b,
        0x17e6b1616b1456b1296b10c6b0f06b0d46b0b86b09c6b0806b0656b0496b02d6,
        0xb0126aff66afdb6afbf6afa46af896af6e6af536af386af1d6af026aee76aecd,
        0x6aeb26ae986ae7d6ae636ae486ae2e6ae146adfa6ade06adc66adac6ad926ad7,
        0x96ad5f6ad456ad2c6ad126acf96ace06acc76acad6ac946ac7b6ac626ac4a6ac,
        0x316ac186abff6abe76abce6abb66ab9d6ab856ab6d6ab556ab3c6ab246ab0c6a,
        0xaf46aadd6aac56aaad6aa956aa7e6aa666aa4f6aa386aa206aa096a9f26a9db6,
        0xa9c46a9ad6a9966a97f6a9686a9516a93b6a9246a90e6a8f76a8e16a8ca6a8b4,
        0x6a89e6a8886a8726a85c6a8466a8306a81a6a8046a7ef6a7d96a7c46a7ae6a79,
        0x96a7836a76e6a7596a7446a72e6a7196a7046a6ef6a6db6a6c66a6b16a69c6a6,
        0x886a6736a65f6a64a6a6366a6226a60d6a5f96a5e56a5d16a5bd6a5a96a5956a,
        0x5816a56e6a55a6a5466a5336a51f6a50c6a4f86a4e56a4d26a4be6a4ab6a4986,
        0xa4856a4726a45f6a44c6a43a6a4276a4146a4026a3ef6a3dd6a3ca6a3b86a3a5,
        0x6a3936a3816a36f6a35d6a34b6a3396a3276a3156a3036a2f16a2e06a2ce6a2b,
        0xd6a2ab6a29a6a2886a2776a2666a2546a2436a2326a2216a2106a1ff6a1ee6a1,
        0xde6a1cd6a1bc6a1ac6a19b6a18a6a17a6a16a6a1596a1496a1396a1286a1186a,
        0x1086a0f86a0e86a0d86a0c96a0b96a0a96a0996a08a6a07a6a06b6a05b6a04c6,
        0xa03d6a02d6a01e6a00f6a00069ff169fe269fd369fc469fb569fa669f9869f89,
        0x69f7a69f6c69f5d69f4f69f4069f3269f2469f1669f0769ef969eeb69edd69ec,
        0xf69ec169eb469ea669e9869e8a69e7d69e6f69e6269e5469e4769e3a69e2c69e,
        0x1f69e1269e0569df869deb69dde69dd169dc469db769daa69d9e69d9169d8569,
        0xd7869d6c69d5f69d5369d4769d3a69d2e69d2269d1669d0a69cfe69cf269ce66,
        0x9cda69ccf69cc369cb769cac69ca069c9569c8969c7e69c7369c6769c5c69c51,
        0x69c4669c3b69c3069c2569c1a69c0f69c0469bfa69bef69be469bda69bcf69bc,
        0x569bba69bb069ba669b9c69b9169b8769b7d69b7369b6969b5f69b5669b4c69b,
        0x4269b3869b2f69b2569b1c69b1269b0969aff69af669aed69ae469adb69ad269,
        0xac869ac069ab769aae69aa569a9c69a9369a8b69a8269a7a69a7169a6969a606,
        0x9a5869a5069a4869a4069a3769a2f69a2769a1f69a1869a1069a0869a00699f9,
        0x699f1699ea699e2699db699d3699cc699c5699bd699b6699af699a8699a16999,
        0xa699936998d699866997f69978699726996b699656995e69958699526994c699,
        0x456993f69939699336992d69927699216991b69916699106990a69905698ff69,
        0x8fa698f4698ef698ea698e5698df698da698d5698d0698cb698c6698c2698bd6,
        0x98b8698b3698af698aa698a6698a16989d6989969894698906988c6988869884,
        0x698806987c6987869874698716986d6986969866698626985f6985c698586985,
        0x5698526984f6984c698496984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698216981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bf279bba79b4b79aa8799d3798d3797a97965a794ed79364791c47901278e5,
        0x278c8678ab0788d6786f97851a7833c7815e77f8377dad77bdb77a0c77844776,
        0x81774c57730f7715f76fb576e1276c7776ae176952767c976646764cb7635476,
        0x1e47607a75f1675db775c5e75b0a759bc758727572e755ee754b47537e7524c7,
        0x511f74ff774ed274db274c9574b7d74a68749577484a747417463b7453874438,
        0x7433c742437414d7405a73f6a73e7d73d9273cab73bc673ae473a04739277384,
        0xc737737369e735ca734f9734297335c73292731c9731027303d72f7b72eba72d,
        0xfb72d3e72c8372bc972b1172a5b729a7728f57284472794726e67263a7259072,
        0x4e67243f72398722f372250721ae7210d7206e71fcf71f3371e9771dfd71d647,
        0x1ccc71c3571ba071b0b71a78719e671955718c571836717a97171c7169071606,
        0x7157c714f37146b713e57135f712da71256711d371151710d07104f70fd070f5,
        0x170ed370e5670dda70d5e70ce470c6a70bf170b7970b0170a8a70a147099f709,
        0x2b708b770843707d17075f706ee7067e7060e7059f70531704c370456703e970,
        0x37d70312702a77023d701d47016b701027009b700346ffcd6ff676ff016fe9d6,
        0xfe386fdd46fd716fd0e6fcac6fc4a6fbe96fb886fb286fac86fa696fa0a6f9ac,
        0x6f94e6f8f16f8946f8376f7dc6f7806f7256f6ca6f6706f6176f5bd6f5646f50,
        0xc6f4b46f45c6f4056f3af6f3586f3026f2ad6f2586f2036f1af6f15b6f1076f0,
        0xb46f0616f00f6efbd6ef6b6ef196eec86ee786ee286edd86ed886ed396ecea6e,
        0xc9c6ec4d6ec006ebb26eb656eb186eacc6ea7f6ea336e9e86e99d6e9526e9076,
        0xe8bd6e8736e8296e7e06e7976e74e6e7066e6bd6e6756e62e6e5e76e59f6e559,
        0x6e5126e4cc6e4866e4416e3fb6e3b66e3716e32d6e2e96e2a46e2616e21d6e1d,
        0xa6e1976e1546e1126e0d06e08e6e04c6e00b6dfc96df886df486df076dec76de,
        0x876de476de086ddc86dd896dd4a6dd0c6dccd6dc8f6dc516dc146dbd66db996d,
        0xb5c6db1f6dae26daa66da6a6da2e6d9f26d9b76d97b6d9406d9056d8cb6d8906,
        0xd8566d81c6d7e26d7a86d76f6d7356d6fc6d6c36d68b6d6526d61a6d5e26d5aa,
        0x6d5726d53a6d5036d4cc6d4956d45e6d4276d3f16d3bb6d3846d34f6d3196d2e,
        0x36d2ae6d2796d2446d20f6d1da6d1a56d1716d13d6d1096d0d56d0a16d06e6d0,
        0x3b6d0076cfd46cfa16cf6f6cf3c6cf0a6ced86cea66ce746ce426ce106cddf6c,
        0xdae6cd7d6cd4c6cd1b6ccea6ccba6cc896cc596cc296cbf96cbc96cb9a6cb6a6,
        0xcb3b6cb0c6cadd6caae6ca7f6ca516ca226c9f46c9c66c9986c96a6c93c6c90e,
        0x6c8e16c8b36c8866c8596c82c6c7ff6c7d36c7a66c77a6c74e6c7216c6f56c6c,
        0xa6c69e6c6726c6476c61b6c5f06c5c56c59a6c56f6c5446c51a6c4ef6c4c56c4,
        0x9b6c4716c4476c41d6c3f36c3c96c3a06c3776c34d6c3246c2fb6c2d26c2a96c,
        0x2816c2586c2306c2086c1df6c1b76c18f6c1676c1406c1186c0f16c0c96c0a26,
        0xc07b6c0546c02d6c0066bfdf6bfb86bf926bf6b6bf456bf1f6bef96bed36bead,
        0x6be876be626be3c6be176bdf16bdcc6bda76bd826bd5d6bd386bd136bcef6bcc,
        0xa6bca66bc826bc5d6bc396bc156bbf16bbce6bbaa6bb866bb636bb3f6bb1c6ba,
        0xf96bad66bab36ba906ba6d6ba4a6ba276ba056b9e26b9c06b99e6b97c6b95a6b,
        0x9386b9166b8f46b8d26b8b16b88f6b86e6b84c6b82b6b80a6b7e96b7c86b7a76,
        0xb7866b7666b7456b7246b7046b6e46b6c36b6a36b6836b6636b6436b6246b604,
        0x6b5e46b5c56b5a56b5866b5666b5476b5286b5096b4ea6b4cb6b4ac6b48e6b46,
        0xf6b4516b4326b4146b3f56b3d76b3b96b39b6b37d6b35f6b3416b3246b3066b2,
        0xe96b2cb6b2ae6b2906b2736b2566b2396b21c6b1ff6b1e26b1c56b1a96b18c6b,
        0x1706b1536b1376b11b6b0fe6b0e26b0c66b0aa6b08e6b0726b0576b03b6b01f6,
        0xb0046afe86afcd6afb26af976af7b6af606af456af2a6af106aef56aeda6aebf,
        0x6aea56ae8a6ae706ae566ae3b6ae216ae076aded6add36adb96ad9f6ad866ad6,
        0xc6ad526ad396ad1f6ad066acec6acd36acba6aca16ac886ac6f6ac566ac3d6ac,
        0x246ac0c6abf36abda6abc26aba96ab916ab796ab616ab486ab306ab186ab006a,
        0xae96aad16aab96aaa16aa8a6aa726aa5b6aa436aa2c6aa156a9fd6a9e66a9cf6,
        0xa9b86a9a16a98a6a9746a95d6a9466a92f6a9196a9026a8ec6a8d66a8bf6a8a9,
        0x6a8936a87d6a8676a8516a83b6a8256a80f6a7fa6a7e46a7ce6a7b96a7a36a78,
        0xe6a7796a7636a74e6a7396a7246a70f6a6fa6a6e56a6d06a6bb6a6a76a6926a6,
        0x7d6a6696a6546a6406a62c6a6176a6036a5ef6a5db6a5c76a5b36a59f6a58b6a,
        0x5776a5646a5506a53c6a5296a5156a5026a4ef6a4db6a4c86a4b56a4a26a48f6,
        0xa47c6a4696a4566a4436a4306a41e6a40b6a3f86a3e66a3d36a3c16a3af6a39c,
        0x6a38a6a3786a3666a3546a3426a3306a31e6a30c6a2fa6a2e96a2d76a2c56a2b,
        0x46a2a26a2916a2806a26e6a25d6a24c6a23b6a22a6a2196a2086a1f76a1e66a1,
        0xd56a1c56a1b46a1a36a1936a1826a1726a1616a1516a1416a1316a1206a1106a,
        0x1006a0f06a0e06a0d06a0c16a0b16a0a16a0926a0826a0726a0636a0546a0446,
        0xa0356a0266a0166a00769ff869fe969fda69fcb69fbc69fae69f9f69f9069f82,
        0x69f7369f6469f5669f4869f3969f2b69f1d69f0e69f0069ef269ee469ed669ec,
        0x869eba69ead69e9f69e9169e8469e7669e6869e5b69e4e69e4069e3369e2669e,
        0x1869e0b69dfe69df169de469dd769dca69dbe69db169da469d9769d8b69d7e69,
        0xd7269d6569d5969d4d69d4069d3469d2869d1c69d1069d0469cf869cec69ce06,
        0x9cd469cc969cbd69cb169ca669c9a69c8f69c8469c7869c6d69c6269c5669c4b,
        0x69c4069c3569c2a69c1f69c1569c0a69bff69bf469bea69bdf69bd569bca69bc,
        0x069bb569bab69ba169b9769b8c69b8269b7869b6e69b6469b5b69b5169b4769b,
        0x3d69b3469b2a69b2069b1769b0e69b0469afb69af269ae869adf69ad669acd69,
        0xac469abb69ab269aa969aa169a9869a8f69a8769a7e69a7569a6d69a6569a5c6,
        0x9a5469a4c69a4469a3b69a3369a2b69a2369a1c69a1469a0c69a04699fd699f5,
        0x699ed699e6699de699d7699d0699c8699c1699ba699b3699ac699a56999e6999,
        0x76999069989699826997c699756996f69968699626995b699556994f69948699,
        0x426993c69936699306992a699246991e69919699136990d6990869902698fd69,
        0x8f7698f2698ec698e7698e2698dd698d8698d3698ce698c9698c4698bf698ba6,
        0x98b6698b1698ad698a8698a46989f6989b69897698926988e6988a6988669882,
        0x6987e6987a69876698736986f6986b6986869864698616985d6985a698576985,
        0x3698506984d6984a6984769844698416983f6983c69839698366983469831698,
        0x2f6982d6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 199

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
        checkHeight grid (reachTick 134 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 199 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 199 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 199 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 199 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 199 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 199 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P199
