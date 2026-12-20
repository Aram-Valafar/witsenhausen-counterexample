import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3dc7a3717a2c27a1d27a0a879f5079dc579c1879a4a79863796687946,
        0x17924f7903578e1778bfb789df787c8785b4783a57819e77f9f77da677bb5779,
        0xcc777ed77615774467727f770c076f0a76d5c76bb576a1876880766f07656876,
        0x3e67626c760f775f8a75e2275cc175b6675a10758c07577675630754f1753b57,
        0x527f7514d7502174ef874dd474cb474b9874a817496d7485d747517464874543,
        0x744417434374248741507405b73f6973e7b73d8f73ca673bbf73adc739fb7391,
        0xc738407376773690735bc734e9734197334c73280731b6730ef7302a72f6672e,
        0xa572de572d2872c6c72bb272afa72a437298f728dc7282a7277b726cc7262072,
        0x575724cb724237237d722d87223472192720f17205171fb371f1671e7a71ddf7,
        0x1d4671cae71c1771b8271aed71a5a719c871937718a7718187178a716fd71671,
        0x715e77155d714d47144d713c671340712bb71237711b471132710b07103070fb,
        0x070f3270eb470e3770dbb70d3f70cc570c4b70bd270b5a70ae270a6b709f5709,
        0x807090b7089870824707b270740706cf7065f705ef7058070512704a47043770,
        0x3ca7035e702f3702897021f701b57014c700e47007c700156ffaf6ff496fee36,
        0xfe7f6fe1a6fdb66fd536fcf06fc8e6fc2c6fbcb6fb6b6fb0a6faab6fa4c6f9ed,
        0x6f98f6f9316f8d46f8776f81a6f7bf6f7636f7086f6ae6f6546f5fa6f5a16f54,
        0x86f4f06f4986f4406f3e96f3926f33c6f2e66f2916f23c6f1e76f1936f13f6f0,
        0xeb6f0986f0456eff36efa16ef4f6eefe6eead6ee5d6ee0c6edbd6ed6d6ed1e6e,
        0xccf6ec816ec336ebe56eb976eb4a6eafe6eab16ea656ea196e9ce6e9836e9386,
        0xe8ed6e8a36e8596e80f6e7c66e77d6e7346e6ec6e6a46e65c6e6146e5cd6e586,
        0x6e53f6e4f96e4b36e46d6e4286e3e26e39d6e3586e3146e2d06e28c6e2486e20,
        0x56e1c26e17f6e13c6e0fa6e0b76e0766e0346dff36dfb16df706df306deef6de,
        0xaf6de6f6de306ddf06ddb16dd726dd336dcf46dcb66dc786dc3a6dbfd6dbbf6d,
        0xb826db456db086dacc6da8f6da536da176d9dc6d9a06d9656d92a6d8ef6d8b46,
        0xd87a6d8406d8066d7cc6d7926d7596d71f6d6e66d6ad6d6756d63c6d6046d5cc,
        0x6d5946d55c6d5256d4ee6d4b66d47f6d4496d4126d3dc6d3a56d36f6d3396d30,
        0x46d2ce6d2996d2646d22f6d1fa6d1c56d1916d15d6d1286d0f46d0c16d08d6d0,
        0x5a6d0266cff36cfc06cf8d6cf5b6cf286cef66cec46ce926ce606ce2e6cdfd6c,
        0xdcb6cd9a6cd696cd386cd076ccd76cca66cc766cc466cc166cbe66cbb66cb876,
        0xcb576cb286caf96caca6ca9b6ca6c6ca3e6ca0f6c9e16c9b36c9856c9576c929,
        0x6c8fc6c8ce6c8a16c8746c8476c81a6c7ed6c7c06c7946c7686c73b6c70f6c6e,
        0x36c6b76c68c6c6606c6356c6096c5de6c5b36c5886c55d6c5336c5086c4de6c4,
        0xb36c4896c45f6c4356c40b6c3e26c3b86c38f6c3656c33c6c3136c2ea6c2c16c,
        0x2986c2706c2476c21f6c1f76c1ce6c1a66c17f6c1576c12f6c1076c0e06c0b96,
        0xc0916c06a6c0436c01c6bff56bfcf6bfa86bf826bf5b6bf356bf0f6bee96bec3,
        0x6be9d6be776be526be2c6be076bde16bdbc6bd976bd726bd4d6bd286bd046bcd,
        0xf6bcbb6bc966bc726bc4e6bc2a6bc066bbe26bbbe6bb9b6bb776bb536bb306bb,
        0x0d6baea6bac76baa46ba816ba5e6ba3b6ba196b9f66b9d46b9b16b98f6b96d6b,
        0x94b6b9296b9076b8e56b8c46b8a26b8816b85f6b83e6b81d6b7fc6b7db6b7ba6,
        0xb7996b7786b7576b7376b7166b6f66b6d66b6b56b6956b6756b6556b6356b616,
        0x6b5f66b5d66b5b76b5976b5786b5596b53a6b51a6b4fb6b4dd6b4be6b49f6b48,
        0x06b4626b4436b4256b4066b3e86b3ca6b3ac6b38e6b3706b3526b3346b3176b2,
        0xf96b2dc6b2be6b2a16b2836b2666b2496b22c6b20f6b1f26b1d56b1b96b19c6b,
        0x17f6b1636b1476b12a6b10e6b0f26b0d66b0ba6b09e6b0826b0666b04a6b02f6,
        0xb0136aff86afdc6afc16afa66af8a6af6f6af546af396af1e6af046aee96aece,
        0x6aeb46ae996ae7f6ae646ae4a6ae306ae156adfb6ade16adc76adae6ad946ad7,
        0xa6ad606ad476ad2d6ad146acfa6ace16acc86acaf6ac966ac7d6ac646ac4b6ac,
        0x326ac196ac006abe86abcf6abb76ab9e6ab866ab6e6ab566ab3e6ab256ab0d6a,
        0xaf66aade6aac66aaae6aa976aa7f6aa676aa506aa396aa216aa0a6a9f36a9dc6,
        0xa9c56a9ae6a9976a9806a9696a9526a93c6a9256a90f6a8f86a8e26a8cb6a8b5,
        0x6a89f6a8896a8736a85d6a8476a8316a81b6a8056a7f06a7da6a7c46a7af6a79,
        0xa6a7846a76f6a75a6a7446a72f6a71a6a7056a6f06a6db6a6c76a6b26a69d6a6,
        0x896a6746a65f6a64b6a6376a6226a60e6a5fa6a5e66a5d26a5be6a5aa6a5966a,
        0x5826a56e6a55b6a5476a5336a5206a50c6a4f96a4e66a4d26a4bf6a4ac6a4996,
        0xa4866a4736a4606a44d6a43a6a4286a4156a4026a3f06a3dd6a3cb6a3b86a3a6,
        0x6a3946a3826a36f6a35d6a34b6a3396a3276a3166a3046a2f26a2e06a2cf6a2b,
        0xd6a2ac6a29a6a2896a2786a2666a2556a2446a2336a2226a2116a2006a1ef6a1,
        0xde6a1cd6a1bd6a1ac6a19b6a18b6a17a6a16a6a15a6a1496a1396a1296a1196a,
        0x1096a0f96a0e96a0d96a0c96a0b96a0aa6a09a6a08a6a07b6a06b6a05c6a04c6,
        0xa03d6a02e6a01e6a00f6a00069ff169fe269fd369fc469fb569fa769f9869f89,
        0x69f7b69f6c69f5e69f4f69f4169f3269f2469f1669f0869efa69eec69ede69ed,
        0x069ec269eb469ea669e9869e8b69e7d69e7069e6269e5569e4769e3a69e2d69e,
        0x1f69e1269e0569df869deb69dde69dd169dc469db769dab69d9e69d9169d8569,
        0xd7869d6c69d5f69d5369d4769d3b69d2e69d2269d1669d0a69cfe69cf269ce66,
        0x9cdb69ccf69cc369cb769cac69ca069c9569c8969c7e69c7369c6769c5c69c51,
        0x69c4669c3b69c3069c2569c1a69c0f69c0569bfa69bef69be569bda69bd069bc,
        0x569bbb69bb069ba669b9c69b9269b8869b7d69b7369b6a69b6069b5669b4c69b,
        0x4269b3969b2f69b2569b1c69b1269b0969b0069af669aed69ae469adb69ad269,
        0xac969ac069ab769aae69aa569a9c69a9469a8b69a8269a7a69a7169a6969a616,
        0x9a5869a5069a4869a4069a3869a3069a2869a2069a1869a1069a0869a00699f9,
        0x699f1699ea699e2699db699d3699cc699c5699be699b6699af699a8699a16999,
        0xa699936998d699866997f69979699726996b699656995f69958699526994c699,
        0x456993f69939699336992d69927699216991c69916699106990a69905698ff69,
        0x8fa698f4698ef698ea698e5698df698da698d5698d0698cb698c6698c2698bd6,
        0x98b8698b3698af698aa698a6698a16989d6989969894698906988c6988869884,
        0x698806987c6987869874698716986d6986969866698626985f6985c698586985,
        0x5698526984f6984c698496984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698216981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3ee7a3a67a3197a2497a13c79ffa79e8879ceb79b2e7995379762795607935,
        0x47913d78f2278d0578ae8788cf786ba784a87829d7809a77e9f77caa77abd778,
        0xd9776fe7752b7735f7719d76fe276e3076c8676ae476949767b67662a764a576,
        0x327761b07603f75ed475d7075c1275ab97596775819756d27558f75451753197,
        0x51e5750b674f8b74e6574d4374c2574b0b749f6748e4747d6746cc745c5744c1,
        0x743c1742c5741cb740d573fe173ef173e0473d1973c3273b4d73a6b7398b738a,
        0xe737d3736fb736257355273481733b2732e57321b731527308c72fc772f0572e,
        0x4572d8672cc972c0f72b5572a9e729e97293572883727d27272372676725ca72,
        0x52072477723d07232a72285721e272141720a07200171f6471ec771e2c71d937,
        0x1cfa71c6271bcc71b3771aa371a117197f718ee7185f717d171743716b77162c,
        0x715a271518714907140971383712fd71279711f571173710f17107070ff070f7,
        0x170ef370e7570df970d7d70d0270c8770c0e70b9570b1e70aa670a30709ba709,
        0x46708d17085e707eb70779707087069770627705b870549704db7046d7040070,
        0x39470329702be70253701ea7018170118700b0700496ffe26ff7c6ff166feb16,
        0xfe4c6fde86fd856fd226fcbf6fc5d6fbfc6fb9b6fb3a6fada6fa7b6fa1c6f9be,
        0x6f9606f9026f8a56f8486f7ec6f7916f7366f6db6f6806f6276f5cd6f5746f51,
        0xc6f4c46f46c6f4146f3be6f3676f3116f2bb6f2666f2116f1bd6f1696f1156f0,
        0xc26f06f6f01c6efca6ef786ef276eed66ee856ee346ede46ed956ed456ecf76e,
        0xca86ec5a6ec0c6ebbe6eb716eb246ead76ea8b6ea3f6e9f36e9a86e95d6e9126,
        0xe8c86e87e6e8346e7eb6e7a16e7596e7106e6c86e6806e6386e5f16e5aa6e563,
        0x6e51c6e4d66e4906e44a6e4056e3c06e37b6e3366e2f26e2ae6e26a6e2266e1e,
        0x36e1a06e15d6e11b6e0d86e0966e0556e0136dfd26df916df506df106decf6de,
        0x8f6de4f6de106ddd06dd916dd526dd146dcd56dc976dc596dc1b6dbde6dba06d,
        0xb636db276daea6daad6da716da356d9f96d9be6d9826d9476d90c6d8d26d8976,
        0xd85d6d8236d7e96d7af6d7756d73c6d7036d6ca6d6916d6596d6206d5e86d5b0,
        0x6d5786d5416d5096d4d26d49b6d4646d42d6d3f76d3c06d38a6d3546d31f6d2e,
        0x96d2b46d27e6d2496d2146d1e06d1ab6d1776d1426d10e6d0da6d0a76d0736d0,
        0x406d00d6cfda6cfa76cf746cf416cf0f6cedd6ceab6ce796ce476ce156cde46c,
        0xdb36cd816cd506cd206ccef6ccbe6cc8e6cc5e6cc2e6cbfe6cbce6cb9e6cb6f6,
        0xcb3f6cb106cae16cab26ca846ca556ca266c9f86c9ca6c99c6c96e6c9406c912,
        0x6c8e56c8b86c88a6c85d6c8306c8036c7d76c7aa6c77e6c7516c7256c6f96c6c,
        0xd6c6a26c6766c64a6c61f6c5f46c5c96c59e6c5736c5486c51d6c4f36c4c96c4,
        0x9e6c4746c44a6c4206c3f76c3cd6c3a36c37a6c3516c3286c2ff6c2d66c2ad6c,
        0x2846c25c6c2336c20b6c1e36c1ba6c1926c16b6c1436c11b6c0f46c0cc6c0a56,
        0xc07e6c0576c0306c0096bfe26bfbb6bf956bf6e6bf486bf226befc6bed66beb0,
        0x6be8a6be646be3f6be196bdf46bdcf6bdaa6bd856bd606bd3b6bd166bcf16bcc,
        0xd6bca96bc846bc606bc3c6bc186bbf46bbd06bbac6bb896bb656bb426bb1e6ba,
        0xfb6bad86bab56ba926ba6f6ba4c6ba2a6ba076b9e56b9c26b9a06b97e6b95c6b,
        0x93a6b9186b8f66b8d56b8b36b8916b8706b84f6b82d6b80c6b7eb6b7ca6b7a96,
        0xb7886b7686b7476b7276b7066b6e66b6c66b6a56b6856b6656b6456b6266b606,
        0x6b5e66b5c76b5a76b5886b5686b5496b52a6b50b6b4ec6b4cd6b4ae6b4906b47,
        0x16b4526b4346b4166b3f76b3d96b3bb6b39d6b37f6b3616b3436b3266b3086b2,
        0xea6b2cd6b2af6b2926b2756b2586b23b6b21e6b2016b1e46b1c76b1aa6b18e6b,
        0x1716b1556b1386b11c6b1006b0e46b0c86b0ac6b0906b0746b0586b03d6b0216,
        0xb0056afea6afcf6afb36af986af7d6af626af476af2c6af116aef66aedb6aec1,
        0x6aea66ae8c6ae716ae576ae3d6ae236ae086adee6add46adba6ada16ad876ad6,
        0xd6ad546ad3a6ad206ad076acee6acd46acbb6aca26ac896ac706ac576ac3e6ac,
        0x266ac0d6abf46abdc6abc36abab6ab926ab7a6ab626ab4a6ab326ab196ab026a,
        0xaea6aad26aaba6aaa26aa8b6aa736aa5c6aa446aa2d6aa166a9fe6a9e76a9d06,
        0xa9b96a9a26a98b6a9756a95e6a9476a9306a91a6a9036a8ed6a8d76a8c06a8aa,
        0x6a8946a87e6a8686a8526a83c6a8266a8106a7fa6a7e56a7cf6a7ba6a7a46a78,
        0xf6a7796a7646a74f6a73a6a7256a7106a6fb6a6e66a6d16a6bc6a6a86a6936a6,
        0x7e6a66a6a6556a6416a62d6a6186a6046a5f06a5dc6a5c86a5b46a5a06a58c6a,
        0x5786a5646a5516a53d6a52a6a5166a5036a4ef6a4dc6a4c96a4b66a4a26a48f6,
        0xa47c6a4696a4576a4446a4316a41e6a40c6a3f96a3e66a3d46a3c26a3af6a39d,
        0x6a38b6a3796a3666a3546a3426a3306a31f6a30d6a2fb6a2e96a2d86a2c66a2b,
        0x46a2a36a2926a2806a26f6a25e6a24c6a23b6a22a6a2196a2086a1f76a1e76a1,
        0xd66a1c56a1b46a1a46a1936a1836a1726a1626a1526a1416a1316a1216a1116a,
        0x1016a0f16a0e16a0d16a0c16a0b16a0a26a0926a0826a0736a0636a0546a0456,
        0xa0356a0266a0176a00869ff969fea69fdb69fcc69fbd69fae69f9f69f9169f82,
        0x69f7369f6569f5669f4869f3a69f2b69f1d69f0f69f0169ef369ee569ed769ec,
        0x969ebb69ead69e9f69e9269e8469e7669e6969e5b69e4e69e4169e3369e2669e,
        0x1969e0c69dff69df169de469dd869dcb69dbe69db169da469d9869d8b69d7f69,
        0xd7269d6669d5969d4d69d4169d3469d2869d1c69d1069d0469cf869cec69ce06,
        0x9cd569cc969cbd69cb269ca669c9b69c8f69c8469c7869c6d69c6269c5769c4c,
        0x69c4069c3569c2b69c2069c1569c0a69bff69bf569bea69bdf69bd569bca69bc,
        0x069bb669bab69ba169b9769b8d69b8369b7869b6e69b6569b5b69b5169b4769b,
        0x3d69b3469b2a69b2169b1769b0e69b0469afb69af269ae869adf69ad669acd69,
        0xac469abb69ab269aa969aa169a9869a8f69a8769a7e69a7669a6d69a6569a5c6,
        0x9a5469a4c69a4469a3c69a3469a2c69a2469a1c69a1469a0c69a04699fd699f5,
        0x699ed699e6699de699d7699d0699c8699c1699ba699b3699ac699a56999e6999,
        0x76999069989699836997c699756996f69968699626995b699556994f69948699,
        0x426993c69936699306992a699246991e69919699136990d6990869902698fd69,
        0x8f7698f2698ed698e7698e2698dd698d8698d3698ce698c9698c4698bf698ba6,
        0x98b6698b1698ad698a8698a46989f6989b69897698926988e6988a6988669882,
        0x6987e6987a69876698736986f6986b6986869864698616985d6985a698576985,
        0x3698506984d6984a6984769844698416983f6983c69839698366983469831698,
        0x2f6982d6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 201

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
        checkHeight grid (reachTick 134 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 201 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 201 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 201 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 201 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 201 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 201 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P201
