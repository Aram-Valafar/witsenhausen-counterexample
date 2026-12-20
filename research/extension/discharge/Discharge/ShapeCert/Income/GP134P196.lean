import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078fed78fb378f5378ecf78e2978d6478c7f78b8078a697893a787f8786a,
        0x678546783d978261780e377f5d77dd477c4777ab77792777798776087747a772,
        0xee7716576fde76e5b76cdb76b5f769e876875767057659b76434762d37617676,
        0x01d75ec975d7975c2e75ae7759a5758677572d755f7754c6753987526e751487,
        0x502674f0874dee74cd774bc474ab4749a87489f7479974696745977449b743a1,
        0x742ab741b8740c773fd973eee73e0573d2073c3c73b5c73a7d739a1738c8737f,
        0x17371c7364973579734aa733de733147324c73185730c172fff72f3f72e8072d,
        0xc372d0872c4f72b9872ae272a2e7297b728ca7281b7276d726c1726167256d72,
        0x4c57241f7237a722d67223472193720f37205571fb871f1c71e8271de871d507,
        0x1cb971c2371b8f71afb71a69719d871947718b87182a7179d7171171686715fc,
        0x71573714eb71464713de71359712d471251711ce7114d710cc7104c70fcd70f4,
        0xf70ed170e5570dd970d5e70ce470c6a70bf270b7a70b0370a8c70a16709a1709,
        0x2d708ba70847707d570763706f27068270613705a470536704c87045b703ef70,
        0x38370318702ae70244701db701727010a700a27003c6ffd56ff6f6ff0a6fea56,
        0xfe416fddd6fd7a6fd186fcb56fc546fbf36fb926fb326fad36fa736fa156f9b7,
        0x6f9596f8fc6f89f6f8436f7e76f78b6f7316f6d66f67c6f6226f5c96f5706f51,
        0x86f4c06f4696f4126f3bb6f3656f30f6f2b96f2646f2106f1bb6f1686f1146f0,
        0xc16f06e6f01c6efca6ef786ef276eed66ee856ee356ede56ed966ed476ecf86e,
        0xca96ec5b6ec0e6ebc06eb736eb266eada6ea8e6ea426e9f66e9ab6e9606e9166,
        0xe8cb6e8816e8386e7ee6e7a56e75d6e7146e6cc6e6846e63c6e5f56e5ae6e567,
        0x6e5216e4db6e4956e44f6e40a6e3c56e3806e33c6e2f76e2b36e2706e22c6e1e,
        0x96e1a66e1636e1216e0df6e09d6e05b6e01a6dfd86df976df576df166ded66de,
        0x966de566de176ddd76dd986dd5a6dd1b6dcdd6dc9e6dc606dc236dbe56dba86d,
        0xb6b6db2e6daf26dab56da796da3d6da016d9c66d98a6d94f6d9146d8da6d89f6,
        0xd8656d82b6d7f16d7b76d77e6d7446d70b6d6d26d69a6d6616d6296d5f16d5b9,
        0x6d5816d5496d5126d4db6d4a46d46d6d4366d4006d3c96d3936d35d6d3286d2f,
        0x26d2bd6d2876d2526d21e6d1e96d1b46d1806d14c6d1186d0e46d0b06d07d6d0,
        0x496d0166cfe36cfb06cf7d6cf4b6cf196cee66ceb46ce826ce516ce1f6cdee6c,
        0xdbc6cd8b6cd5a6cd296ccf96ccc86cc986cc686cc376cc086cbd86cba86cb796,
        0xcb496cb1a6caeb6cabc6ca8d6ca5f6ca306ca026c9d46c9a66c9786c94a6c91c,
        0x6c8ef6c8c26c8946c8676c83a6c80d6c7e16c7b46c7886c75c6c72f6c7036c6d,
        0x76c6ac6c6806c6556c6296c5fe6c5d36c5a86c57d6c5526c5286c4fd6c4d36c4,
        0xa86c47e6c4546c42a6c4016c3d76c3ae6c3846c35b6c3326c3096c2e06c2b76c,
        0x28e6c2666c23d6c2156c1ed6c1c56c19d6c1756c14d6c1256c0fe6c0d66c0af6,
        0xc0886c0616c03a6c0136bfec6bfc66bf9f6bf796bf526bf2c6bf066bee06beba,
        0x6be946be6f6be496be246bdfe6bdd96bdb46bd8f6bd6a6bd456bd206bcfc6bcd,
        0x76bcb36bc8e6bc6a6bc466bc226bbfe6bbda6bbb66bb936bb6f6bb4c6bb286bb,
        0x056bae26babf6ba9c6ba796ba566ba346ba116b9ef6b9cc6b9aa6b9886b9666b,
        0x9446b9226b9006b8de6b8bd6b89b6b87a6b8586b8376b8166b7f56b7d46b7b36,
        0xb7926b7726b7516b7306b7106b6f06b6cf6b6af6b68f6b66f6b64f6b62f6b610,
        0x6b5f06b5d06b5b16b5916b5726b5536b5346b5156b4f66b4d76b4b86b4996b47,
        0xb6b45c6b43e6b41f6b4016b3e36b3c56b3a66b3886b36b6b34d6b32f6b3116b2,
        0xf46b2d66b2b96b29c6b27e6b2616b2446b2276b20a6b1ed6b1d06b1b46b1976b,
        0x17b6b15e6b1426b1256b1096b0ed6b0d16b0b56b0996b07d6b0616b0466b02a6,
        0xb00f6aff36afd86afbc6afa16af866af6b6af506af356af1a6aeff6aee56aeca,
        0x6aeaf6ae956ae7a6ae606ae466ae2c6ae116adf76addd6adc36adaa6ad906ad7,
        0x66ad5c6ad436ad296ad106acf76acdd6acc46acab6ac926ac796ac606ac476ac,
        0x2e6ac166abfd6abe46abcc6abb36ab9b6ab836ab6a6ab526ab3a6ab226ab0a6a,
        0xaf26aada6aac36aaab6aa936aa7c6aa646aa4d6aa356aa1e6aa076a9f06a9d96,
        0xa9c26a9ab6a9946a97d6a9666a94f6a9396a9226a90c6a8f56a8df6a8c96a8b2,
        0x6a89c6a8866a8706a85a6a8446a82e6a8186a8036a7ed6a7d76a7c26a7ac6a79,
        0x76a7816a76c6a7576a7426a72d6a7186a7036a6ee6a6d96a6c46a6af6a69b6a6,
        0x866a6726a65d6a6496a6346a6206a60c6a5f86a5e36a5cf6a5bb6a5a76a5946a,
        0x5806a56c6a5586a5456a5316a51e6a50a6a4f76a4e46a4d06a4bd6a4aa6a4976,
        0xa4846a4716a45e6a44b6a4386a4266a4136a4006a3ee6a3db6a3c96a3b66a3a4,
        0x6a3926a3806a36e6a35c6a34a6a3386a3266a3146a3026a2f06a2df6a2cd6a2b,
        0xb6a2aa6a2996a2876a2766a2656a2536a2426a2316a2206a20f6a1fe6a1ed6a1,
        0xdd6a1cc6a1bb6a1aa6a19a6a1896a1796a1696a1586a1486a1386a1286a1176a,
        0x1076a0f76a0e76a0d76a0c86a0b86a0a86a0986a0896a0796a06a6a05a6a04b6,
        0xa03c6a02c6a01d6a00e69fff69ff069fe169fd269fc369fb469fa569f9769f88,
        0x69f7969f6b69f5c69f4e69f4069f3169f2369f1569f0769ef969eeb69edd69ec,
        0xf69ec169eb369ea569e9769e8a69e7c69e6f69e6169e5469e4669e3969e2c69e,
        0x1e69e1169e0469df769dea69ddd69dd069dc369db769daa69d9d69d9169d8469,
        0xd7769d6b69d5f69d5269d4669d3a69d2e69d2169d1569d0969cfd69cf169ce66,
        0x9cda69cce69cc269cb769cab69ca069c9469c8969c7d69c7269c6769c5c69c50,
        0x69c4569c3a69c2f69c2469c1a69c0f69c0469bf969bef69be469bd969bcf69bc,
        0x569bba69bb069ba669b9b69b9169b8769b7d69b7369b6969b5f69b5569b4b69b,
        0x4269b3869b2e69b2569b1b69b1269b0869aff69af669aed69ae369ada69ad169,
        0xac869abf69ab669aad69aa569a9c69a9369a8b69a8269a7969a7169a6969a606,
        0x9a5869a5069a4769a3f69a3769a2f69a2769a1f69a1769a1069a0869a00699f8,
        0x699f1699e9699e2699da699d3699cc699c5699bd699b6699af699a8699a16999,
        0xa699936998c699866997f69978699726996b699656995e69958699526994b699,
        0x456993f69939699336992d69927699216991b69916699106990a69905698ff69,
        0x8fa698f4698ef698ea698e4698df698da698d5698d0698cb698c6698c1698bd6,
        0x98b8698b3698af698aa698a6698a16989d6989969894698906988c6988869884,
        0x698806987c6987869874698716986d6986969866698626985f6985c698586985,
        0x5698526984f6984c698496984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698216981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ff678fd078f8378f1178e7c78dc678cf178bff78af3789d0788977874d785f,
        0x47848e7831b781a07801e77e9677d0b77b7d779ed7785d776ce7753f773b1772,
        0x277709f76f1a76d9976c1b76aa17692c767bb7664e764e67638276223760c875,
        0xf7175e2075cd275b8975a4575904757c8756907555d7542d75302751da750b67,
        0x4f9674e7a74d6274c4c74b3b74a2d749227481b7471774616745187441d74325,
        0x742307413e7404f73f6373e7973d9273cad73bcb73aec73a0f739347385c7378,
        0x6736b2735e0735117344473378732af731e8731237306072f9e72edf72e2172d,
        0x6572cab72bf372b3c72a87729d47292272872727c4727177266b725c17251972,
        0x471723cc7232772285721e372143720a47200671f6a71ecf71e3571d9c71d047,
        0x1c6e71bd971b4571ab271a207198f7190071871717e471757716cb71641715b7,
        0x7152f714a7714217139b71316712927120f7118d7110c7108c7100c70f8e70f1,
        0x070e9370e1770d9b70d2170ca770c2e70bb570b3e70ac770a51709dc70967708,
        0xf3708807080e7079c7072b706ba7064a705db7056d704ff7049270425703b970,
        0x34e702e3702797020f701a67013e700d67006f700086ffa26ff3d6fed86fe736,
        0xfe0f6fdac6fd496fce66fc856fc236fbc26fb626fb026faa36fa446f9e66f988,
        0x6f92a6f8cd6f8716f8156f7b96f75e6f7036f6a96f64f6f5f66f59d6f5446f4e,
        0xc6f4946f43d6f3e66f3906f33a6f2e46f28f6f23a6f1e66f1916f13e6f0ea6f0,
        0x986f0456eff36efa16ef4f6eefe6eeae6ee5d6ee0d6edbe6ed6e6ed1f6ecd16e,
        0xc826ec346ebe76eb996eb4c6eb006eab46ea686ea1c6e9d16e9856e93b6e8f06,
        0xe8a66e85c6e8136e7ca6e7816e7386e6f06e6a86e6606e6196e5d26e58b6e544,
        0x6e4fe6e4b86e4726e42d6e3e76e3a36e35e6e3196e2d56e2916e24e6e20b6e1c,
        0x76e1856e1426e1006e0be6e07c6e03a6dff96dfb86df776df366def66deb66de,
        0x766de366ddf76ddb86dd796dd3a6dcfc6dcbd6dc7f6dc426dc046dbc76db896d,
        0xb4d6db106dad36da976da5b6da1f6d9e36d9a86d96d6d9326d8f76d8bc6d8826,
        0xd8486d80e6d7d46d79a6d7616d7286d6ef6d6b66d67d6d6456d60d6d5d56d59d,
        0x6d5656d52e6d4f66d4bf6d4886d4526d41b6d3e56d3ae6d3786d3436d30d6d2d,
        0x76d2a26d26d6d2386d2036d1cf6d19a6d1666d1326d0fe6d0ca6d0966d0636d0,
        0x306cffd6cfca6cf976cf646cf326ceff6cecd6ce9b6ce696ce386ce066cdd56c,
        0xda46cd736cd426cd116cce06ccb06cc806cc4f6cc1f6cbf06cbc06cb906cb616,
        0xcb326cb036cad46caa56ca766ca486ca196c9eb6c9bd6c98f6c9616c9336c906,
        0x6c8d86c8ab6c87e6c8516c8246c7f76c7ca6c79e6c7726c7456c7196c6ed6c6c,
        0x26c6966c66a6c63f6c6146c5e86c5bd6c5926c5686c53d6c5126c4e86c4be6c4,
        0x936c4696c43f6c4166c3ec6c3c26c3996c3706c3466c31d6c2f46c2cb6c2a36c,
        0x27a6c2516c2296c2016c1d96c1b16c1896c1616c1396c1126c0ea6c0c36c09b6,
        0xc0746c04d6c0266c0006bfd96bfb26bf8c6bf656bf3f6bf196bef36becd6bea7,
        0x6be816be5c6be366be116bdec6bdc66bda16bd7c6bd576bd336bd0e6bce96bcc,
        0x56bca06bc7c6bc586bc346bc106bbec6bbc86bba56bb816bb5e6bb3a6bb176ba,
        0xf46bad16baae6ba8b6ba686ba456ba236ba006b9de6b9bb6b9996b9776b9556b,
        0x9336b9116b8ef6b8ce6b8ac6b88b6b8696b8486b8276b8056b7e46b7c46b7a36,
        0xb7826b7616b7416b7206b7006b6df6b6bf6b69f6b67f6b65f6b63f6b61f6b600,
        0x6b5e06b5c16b5a16b5826b5626b5436b5246b5056b4e66b4c76b4a96b48a6b46,
        0xb6b44d6b42e6b4106b3f26b3d46b3b56b3976b37a6b35c6b33e6b3206b3036b2,
        0xe56b2c86b2aa6b28d6b2706b2536b2366b2196b1fc6b1df6b1c26b1a56b1896b,
        0x16c6b1506b1346b1176b0fb6b0df6b0c36b0a76b08b6b06f6b0546b0386b01c6,
        0xb0016afe56afca6afaf6af946af786af5d6af426af276af0d6aef26aed76aebd,
        0x6aea26ae886ae6d6ae536ae396ae1e6ae046adea6add06adb66ad9d6ad836ad6,
        0x96ad506ad366ad1d6ad036acea6acd16acb76ac9e6ac856ac6c6ac536ac3b6ac,
        0x226ac096abf16abd86abc06aba76ab8f6ab776ab5e6ab466ab2e6ab166aafe6a,
        0xae66aace6aab76aa9f6aa876aa706aa586aa416aa2a6aa126a9fb6a9e46a9cd6,
        0xa9b66a99f6a9886a9716a95b6a9446a92d6a9176a9006a8ea6a8d46a8bd6a8a7,
        0x6a8916a87b6a8656a84f6a8396a8236a80d6a7f86a7e26a7cd6a7b76a7a26a78,
        0xc6a7776a7626a74c6a7376a7226a70d6a6f86a6e36a6ce6a6ba6a6a56a6906a6,
        0x7c6a6676a6536a63e6a62a6a6166a6026a5ee6a5d96a5c56a5b16a59e6a58a6a,
        0x5766a5626a54f6a53b6a5276a5146a5016a4ed6a4da6a4c76a4b46a4a06a48d6,
        0xa47a6a4676a4556a4426a42f6a41c6a40a6a3f76a3e56a3d26a3c06a3ad6a39b,
        0x6a3896a3776a3656a3536a3416a32f6a31d6a30b6a2f96a2e76a2d66a2c46a2b,
        0x36a2a16a2906a27e6a26d6a25c6a24b6a23a6a2296a2186a2076a1f66a1e56a1,
        0xd46a1c36a1b36a1a26a1926a1816a1716a1606a1506a1406a1306a11f6a10f6a,
        0x0ff6a0ef6a0df6a0d06a0c06a0b06a0a06a0916a0816a0726a0626a0536a0436,
        0xa0346a0256a0166a00669ff769fe869fd969fca69fbc69fad69f9e69f8f69f81,
        0x69f7269f6469f5569f4769f3869f2a69f1c69f0e69f0069ef269ee469ed669ec,
        0x869eba69eac69e9e69e9169e8369e7569e6869e5a69e4d69e4069e3269e2569e,
        0x1869e0b69dfe69df169de469dd769dca69dbd69db069da469d9769d8a69d7e69,
        0xd7169d6569d5869d4c69d4069d3469d2869d1b69d0f69d0369cf769cec69ce06,
        0x9cd469cc869cbd69cb169ca569c9a69c8e69c8369c7869c6c69c6169c5669c4b,
        0x69c4069c3569c2a69c1f69c1469c0969bff69bf469be969bdf69bd469bca69bb,
        0xf69bb569bab69ba069b9669b8c69b8269b7869b6e69b6469b5a69b5069b4769b,
        0x3d69b3369b2a69b2069b1769b0d69b0469afb69af169ae869adf69ad669acd69,
        0xac469abb69ab269aa969aa069a9869a8f69a8669a7e69a7569a6d69a6469a5c6,
        0x9a5469a4c69a4369a3b69a3369a2b69a2369a1b69a1469a0c69a04699fc699f5,
        0x699ed699e6699de699d7699cf699c8699c1699ba699b3699ac699a56999e6999,
        0x76999069989699826997c699756996e69968699626995b699556994f69948699,
        0x426993c69936699306992a699246991e69919699136990d6990869902698fc69,
        0x8f7698f2698ec698e7698e2698dd698d8698d3698ce698c9698c4698bf698ba6,
        0x98b6698b1698ac698a8698a36989f6989b69896698926988e6988a6988669882,
        0x6987e6987a69876698736986f6986b6986869864698616985d6985a698576985,
        0x3698506984d6984a6984769844698416983f6983c69839698366983469831698,
        0x2f6982d6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 196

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
        checkHeight grid (reachTick 134 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 196 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 196 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 196 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 196 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 196 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 196 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P196
