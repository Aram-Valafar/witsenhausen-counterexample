import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7d77a75e7a6987a58a7a43c7a2bc7a10579f2c79d3179b1e798f7796c,
        0x77948d7924e7900e78dd178b97789647873778510782f2780df77ed477cd177a,
        0xd9778eb7770577529773567718c76fcc76e1576c6576abf7692076789765fa76,
        0x472762f2761787600575e9875d3375bd375a7975925757d77568e7554b7540d7,
        0x52d37519f7507074f4574e1e74cfc74bde74ac4749ae7489d7478e746847457d,
        0x7447a7437a7427d741847408e73f9b73eab73dbd73cd373bec73b0773a257394,
        0x6738697378f736b7735e17350e7343d7336f732a2731d8731107304a72f8672e,
        0xc472e0472d4572c8972bcf72b1672a5f729aa728f67284472794726e57263872,
        0x58d724e37243b72394722ee7224a721a7721067206671fc771f2a71e8e71df37,
        0x1d5971cc171c2a71b9471aff71a6c719d971948718b8718297179a7170d71681,
        0x715f67156d714e47145c713d57134f712c971245711c271140710be7103d70fb,
        0xe70f3f70ec170e4470dc770d4c70cd170c5770bde70b6570aee70a7770a01709,
        0x8b70917708a37082f707bd7074b706da70669705f97058a7051c704ae7044170,
        0x3d470368702fd7029270228701be70155700ed700857001e6ffb76ff516feec6,
        0xfe876fe226fdbf6fd5b6fcf86fc966fc346fbd36fb726fb126fab26fa536f9f4,
        0x6f9966f9386f8db6f87e6f8216f7c66f76a6f70f6f6b46f65a6f6016f5a76f54,
        0xe6f4f66f49e6f4466f3ef6f3996f3426f2ec6f2976f2426f1ed6f1996f1456f0,
        0xf16f09e6f04b6eff96efa76ef556ef046eeb36ee626ee126edc26ed726ed236e,
        0xcd46ec866ec386ebea6eb9c6eb4f6eb026eab66ea6a6ea1e6e9d26e9876e93c6,
        0xe8f26e8a76e85d6e8146e7ca6e7816e7396e6f06e6a86e6606e6196e5d16e58a,
        0x6e5446e4fd6e4b76e4716e42c6e3e66e3a16e35c6e3186e2d46e2906e24c6e20,
        0x96e1c56e1826e1406e0fd6e0bb6e0796e0386dff66dfb56df746df336def36de,
        0xb36de736de336ddf36ddb46dd756dd366dcf86dcb96dc7b6dc3d6dc006dbc26d,
        0xb856db486db0b6dacf6da926da566da1a6d9df6d9a36d9686d92d6d8f26d8b76,
        0xd87d6d8426d8086d7ce6d7956d75b6d7226d6e96d6b06d6776d63f6d6076d5cf,
        0x6d5976d55f6d5276d4f06d4b96d4826d44b6d4156d3de6d3a86d3726d33c6d30,
        0x66d2d16d29b6d2666d2316d1fc6d1c86d1936d15f6d12b6d0f76d0c36d08f6d0,
        0x5c6d0286cff56cfc26cf8f6cf5d6cf2a6cef86cec66ce946ce626ce306cdff6c,
        0xdcd6cd9c6cd6b6cd3a6cd096ccd96cca86cc786cc486cc186cbe86cbb86cb886,
        0xcb596cb2a6cafb6cacc6ca9d6ca6e6ca3f6ca116c9e36c9b56c9876c9596c92b,
        0x6c8fd6c8d06c8a36c8756c8486c81c6c7ef6c7c26c7966c7696c73d6c7116c6e,
        0x56c6b96c68d6c6626c6366c60b6c5e06c5b56c58a6c55f6c5346c50a6c4df6c4,
        0xb56c48b6c4616c4376c40d6c3e36c3ba6c3906c3676c33e6c3146c2eb6c2c36c,
        0x29a6c2716c2496c2206c1f86c1d06c1a86c1806c1586c1306c1096c0e16c0ba6,
        0xc0936c06b6c0446c01d6bff76bfd06bfa96bf836bf5c6bf366bf106beea6bec4,
        0x6be9e6be786be536be2d6be086bde36bdbd6bd986bd736bd4e6bd2a6bd056bce,
        0x06bcbc6bc976bc736bc4f6bc2b6bc076bbe36bbbf6bb9c6bb786bb556bb316bb,
        0x0e6baeb6bac86baa56ba826ba5f6ba3c6ba1a6b9f76b9d56b9b26b9906b96e6b,
        0x94c6b92a6b9086b8e66b8c56b8a36b8826b8606b83f6b81e6b7fd6b7dc6b7bb6,
        0xb79a6b7796b7586b7386b7176b6f76b6d76b6b66b6966b6766b6566b6366b616,
        0x6b5f76b5d76b5b86b5986b5796b55a6b53a6b51b6b4fc6b4dd6b4bf6b4a06b48,
        0x16b4626b4446b4266b4076b3e96b3cb6b3ad6b38f6b3716b3536b3356b3176b2,
        0xfa6b2dc6b2bf6b2a16b2846b2676b24a6b22d6b2106b1f36b1d66b1b96b19d6b,
        0x1806b1646b1476b12b6b10f6b0f26b0d66b0ba6b09e6b0826b0676b04b6b02f6,
        0xb0146aff86afdd6afc16afa66af8b6af706af556af3a6af1f6af046aee96aecf,
        0x6aeb46ae9a6ae7f6ae656ae4a6ae306ae166adfc6ade26adc86adae6ad946ad7,
        0xb6ad616ad476ad2e6ad146acfb6ace26acc86acaf6ac966ac7d6ac646ac4b6ac,
        0x326ac1a6ac016abe86abd06abb76ab9f6ab876ab6e6ab566ab3e6ab266ab0e6a,
        0xaf66aade6aac66aaaf6aa976aa7f6aa686aa506aa396aa226aa0a6a9f36a9dc6,
        0xa9c56a9ae6a9976a9806a96a6a9536a93c6a9266a90f6a8f96a8e26a8cc6a8b6,
        0x6a89f6a8896a8736a85d6a8476a8316a81b6a8066a7f06a7da6a7c56a7af6a79,
        0xa6a7846a76f6a75a6a7456a7306a71b6a7066a6f16a6dc6a6c76a6b26a69e6a6,
        0x896a6746a6606a64b6a6376a6236a60e6a5fa6a5e66a5d26a5be6a5aa6a5966a,
        0x5826a56f6a55b6a5476a5346a5206a50d6a4f96a4e66a4d36a4bf6a4ac6a4996,
        0xa4866a4736a4606a44d6a43b6a4286a4156a4036a3f06a3de6a3cb6a3b96a3a6,
        0x6a3946a3826a3706a35e6a34c6a33a6a3286a3166a3046a2f26a2e16a2cf6a2b,
        0xd6a2ac6a29a6a2896a2786a2666a2556a2446a2336a2226a2116a2006a1ef6a1,
        0xde6a1ce6a1bd6a1ac6a19c6a18b6a17b6a16a6a15a6a14a6a1396a1296a1196a,
        0x1096a0f96a0e96a0d96a0c96a0b96a0aa6a09a6a08a6a07b6a06b6a05c6a04c6,
        0xa03d6a02e6a01f6a00f6a00069ff169fe269fd369fc469fb669fa769f9869f89,
        0x69f7b69f6c69f5e69f4f69f4169f3369f2469f1669f0869efa69eec69ede69ed,
        0x069ec269eb469ea669e9969e8b69e7d69e7069e6269e5569e4769e3a69e2d69e,
        0x1f69e1269e0569df869deb69dde69dd169dc469db869dab69d9e69d9269d8569,
        0xd7869d6c69d6069d5369d4769d3b69d2e69d2269d1669d0a69cfe69cf269ce66,
        0x9cdb69ccf69cc369cb869cac69ca069c9569c8a69c7e69c7369c6869c5c69c51,
        0x69c4669c3b69c3069c2569c1a69c0f69c0569bfa69bef69be569bda69bd069bc,
        0x569bbb69bb069ba669b9c69b9269b8869b7e69b7469b6a69b6069b5669b4c69b,
        0x4269b3969b2f69b2569b1c69b1269b0969b0069af669aed69ae469adb69ad269,
        0xac969ac069ab769aae69aa569a9c69a9469a8b69a8269a7a69a7169a6969a616,
        0x9a5869a5069a4869a4069a3869a3069a2869a2069a1869a1069a0869a00699f9,
        0x699f1699ea699e2699db699d3699cc699c5699be699b6699af699a8699a16999,
        0xa699946998d699866997f69979699726996b699656995f69958699526994c699,
        0x456993f69939699336992d69927699216991c69916699106990a69905698ff69,
        0x8fa698f5698ef698ea698e5698df698da698d5698d0698cb698c6698c2698bd6,
        0x98b8698b3698af698aa698a6698a16989d6989969894698906988c6988869884,
        0x698806987c6987869874698716986d6986969866698626985f6985c698586985,
        0x5698526984f6984c698496984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698216981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7ec7a79a7a6fa7a6107a4e27a37a7a1dd7a01579e2b79c2379a06797da795a,
        0x5793697912978eeb78caf78a79788497861f783fd781e577fd677dcf77bd1779,
        0xde777f4776147743d7726e770a976eee76d3a76b90769ed76852766bf7653476,
        0x3b076233760bc75f4d75de475c8175b24759ce7587d75731755eb754aa7536f7,
        0x52387510674fd974eb074d8c74c6c74b5074a3874924748147470874600744fa,
        0x743f9742fb74200741087401373f2273e3373d4873c5f73b7973a95739b5738d,
        0x7737fb737227364b73577734a5733d6733087323d73174730ac72fe772f2472e,
        0x6372da472ce772c2b72b7272aba72a047294f7289d727ec7273c7268f725e272,
        0x5387248e723e7723407229c721f872156720b67201671f7871edc71e4071da67,
        0x1d0d71c7571bdf71b4971ab571a22719907190071870717e171754716c77163c,
        0x715b1715287149f71418713917130c712877120371181710ff7107e70ffd70f7,
        0xe70f0070e8270e0570d8970d0e70c9470c1a70ba170b2970ab270a3c709c6709,
        0x51708dc70869707f67078470712706a170631705c270553704e5704777040a70,
        0x39e70332702c77025d701f37018a70121700b9700516ffeb6ff846ff1e6feb96,
        0xfe556fdf06fd8d6fd2a6fcc76fc656fc046fba36fb426fae26fa836fa236f9c5,
        0x6f9676f9096f8ac6f8506f7f36f7986f73c6f6e26f6876f62d6f5d46f57b6f52,
        0x26f4ca6f4726f41b6f3c46f36d6f3176f2c16f26c6f2176f1c36f16e6f11b6f0,
        0xc76f0746f0226efd06ef7e6ef2c6eedb6ee8a6ee3a6edea6ed9a6ed4b6ecfc6e,
        0xcad6ec5f6ec116ebc36eb766eb296eadc6ea906ea446e9f86e9ad6e9626e9176,
        0xe8cd6e8826e8396e7ef6e7a66e75d6e7146e6cc6e6846e63c6e5f56e5ae6e567,
        0x6e5206e4da6e4946e44e6e4096e3c46e37f6e33a6e2f66e2b26e26e6e22a6e1e,
        0x76e1a46e1616e11e6e0dc6e09a6e0586e0176dfd56df946df546df136ded36de,
        0x936de536de136ddd46dd956dd566dd176dcd96dc9a6dc5c6dc1e6dbe16dba46d,
        0xb666db2a6daed6dab06da746da386d9fc6d9c16d9856d94a6d90f6d8d46d89a6,
        0xd85f6d8256d7eb6d7b26d7786d73f6d7066d6cd6d6946d65b6d6236d5eb6d5b3,
        0x6d57b6d5436d50c6d4d46d49d6d4666d4306d3f96d3c36d38d6d3576d3216d2e,
        0xb6d2b66d2816d24c6d2176d1e26d1ad6d1796d1456d1116d0dd6d0a96d0756d0,
        0x426d00f6cfdc6cfa96cf766cf436cf116cedf6cead6ce7b6ce496ce176cde66c,
        0xdb56cd836cd526cd226ccf16ccc06cc906cc606cc306cc006cbd06cba06cb716,
        0xcb416cb126cae36cab46ca856ca576ca286c9fa6c9cc6c99e6c9706c9426c914,
        0x6c8e76c8b96c88c6c85f6c8326c8056c7d86c7ac6c77f6c7536c7276c6fb6c6c,
        0xf6c6a36c6786c64c6c6216c5f56c5ca6c59f6c5746c54a6c51f6c4f46c4ca6c4,
        0xa06c4766c44c6c4226c3f86c3ce6c3a56c37b6c3526c3296c3006c2d76c2ae6c,
        0x2856c25d6c2346c20c6c1e46c1bc6c1946c16c6c1446c11c6c0f56c0ce6c0a66,
        0xc07f6c0586c0316c00a6bfe36bfbd6bf966bf706bf496bf236befd6bed76beb1,
        0x6be8b6be666be406be1b6bdf56bdd06bdab6bd866bd616bd3c6bd176bcf36bcc,
        0xe6bcaa6bc856bc616bc3d6bc196bbf56bbd16bbad6bb8a6bb666bb436bb1f6ba,
        0xfc6bad96bab66ba936ba706ba4d6ba2b6ba086b9e66b9c36b9a16b97f6b95d6b,
        0x93b6b9196b8f76b8d56b8b46b8926b8716b8506b82e6b80d6b7ec6b7cb6b7aa6,
        0xb7896b7696b7486b7276b7076b6e76b6c66b6a66b6866b6666b6466b6266b607,
        0x6b5e76b5c76b5a86b5896b5696b54a6b52b6b50c6b4ed6b4ce6b4af6b4906b47,
        0x26b4536b4356b4166b3f86b3da6b3bc6b39e6b3806b3626b3446b3266b3096b2,
        0xeb6b2ce6b2b06b2936b2766b2586b23b6b21e6b2016b1e56b1c86b1ab6b18e6b,
        0x1726b1556b1396b11d6b1016b0e46b0c86b0ac6b0906b0756b0596b03d6b0226,
        0xb0066afeb6afcf6afb46af996af7d6af626af476af2c6af126aef76aedc6aec1,
        0x6aea76ae8c6ae726ae586ae3d6ae236ae096adef6add56adbb6ada16ad876ad6,
        0xe6ad546ad3a6ad216ad086acee6acd56acbc6aca36ac8a6ac716ac586ac3f6ac,
        0x266ac0d6abf56abdc6abc46abab6ab936ab7a6ab626ab4a6ab326ab1a6ab026a,
        0xaea6aad26aabb6aaa36aa8b6aa746aa5c6aa456aa2d6aa166a9ff6a9e86a9d16,
        0xa9ba6a9a36a98c6a9756a95e6a9476a9316a91a6a9046a8ed6a8d76a8c16a8aa,
        0x6a8946a87e6a8686a8526a83c6a8266a8116a7fb6a7e56a7d06a7ba6a7a56a78,
        0xf6a77a6a7656a74f6a73a6a7256a7106a6fb6a6e66a6d16a6bd6a6a86a6936a6,
        0x7f6a66a6a6566a6416a62d6a6196a6046a5f06a5dc6a5c86a5b46a5a06a58c6a,
        0x5786a5656a5516a53d6a52a6a5166a5036a4f06a4dc6a4c96a4b66a4a36a4906,
        0xa47d6a46a6a4576a4446a4316a41f6a40c6a3f96a3e76a3d46a3c26a3b06a39d,
        0x6a38b6a3796a3676a3556a3436a3316a31f6a30d6a2fb6a2e96a2d86a2c66a2b,
        0x56a2a36a2926a2806a26f6a25e6a24d6a23c6a22a6a2196a2086a1f86a1e76a1,
        0xd66a1c56a1b56a1a46a1936a1836a1726a1626a1526a1416a1316a1216a1116a,
        0x1016a0f16a0e16a0d16a0c16a0b26a0a26a0926a0836a0736a0646a0546a0456,
        0xa0356a0266a0176a00869ff969fea69fdb69fcc69fbd69fae69f9f69f9169f82,
        0x69f7469f6569f5769f4869f3a69f2b69f1d69f0f69f0169ef369ee569ed769ec,
        0x969ebb69ead69e9f69e9269e8469e7669e6969e5b69e4e69e4169e3369e2669e,
        0x1969e0c69dff69df269de569dd869dcb69dbe69db169da569d9869d8b69d7f69,
        0xd7269d6669d5969d4d69d4169d3569d2869d1c69d1069d0469cf869cec69ce16,
        0x9cd569cc969cbd69cb269ca669c9b69c8f69c8469c7869c6d69c6269c5769c4c,
        0x69c4169c3669c2b69c2069c1569c0a69bff69bf569bea69bdf69bd569bca69bc,
        0x069bb669bab69ba169b9769b8d69b8369b7969b6f69b6569b5b69b5169b4769b,
        0x3d69b3469b2a69b2169b1769b0e69b0469afb69af269ae969adf69ad669acd69,
        0xac469abb69ab269aaa69aa169a9869a8f69a8769a7e69a7669a6d69a6569a5c6,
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

private def grid := tile 134 202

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
        checkHeight grid (reachTick 134 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 202 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 202 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 202 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 202 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 202 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 202 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P202
