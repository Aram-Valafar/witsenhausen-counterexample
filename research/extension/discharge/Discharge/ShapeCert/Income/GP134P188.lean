import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ff976fe276fbe76f8a76f4976efa76e9d76e3576dbf76d3d76cb076c1,
        0x976b7876acc76a187695c76897767cd766fc7662476548764677638176298761,
        0xab760bc75fc975ed575ddf75ce775bef75af6759fb75902758067570c7561275,
        0x5187541f753277522f751387504374f4e74e5b74d6974c7974b8974a9c749af7,
        0x48c5747dc746f57460f7452b744497436874289741ac740d173ff773f1f73e48,
        0x73d7473ca173bd073b0073a32739667389c737d37370c7364673582734c0733f,
        0xf7334073283731c67310c7305372f9b72ee572e3072d7d72ccc72c1b72b6c72a,
        0xbf72a1272967728be728157276e726c97262472581724df7243e7239f7230072,
        0x263721c77212c7209371ffa71f6271ecc71e3771da271d0f71c7d71beb71b5b7,
        0x1acc71a3e719b171924718997180f71785716fd71675715ef71569714e471460,
        0x713dc7135a712d971258711d871159710db7105d70fe070f6470ee970e6f70df,
        0x570d7c70d0470c8d70c1670ba070b2a70ab670a42709ce7095c708ea70878708,
        0x087079870728706ba7064b705de7057170505704997042e703c370359702f070,
        0x2877021f701b770150700ea700847001e6ffb96ff556fef16fe8d6fe2a6fdc86,
        0xfd666fd056fca46fc436fbe46fb846fb256fac76fa696fa0b6f9ae6f9516f8f5,
        0x6f8996f83e6f7e36f7896f72f6f6d56f67c6f6236f5cb6f5736f51b6f4c46f46,
        0xd6f4176f3c16f36c6f3176f2c26f26e6f21a6f1c66f1736f1206f0cd6f07b6f0,
        0x296efd86ef876ef366eee66ee966ee466edf76eda86ed596ed0b6ecbd6ec706e,
        0xc226ebd56eb896eb3c6eaf06eaa56ea596ea0e6e9c36e9796e92f6e8e56e89b6,
        0xe8526e8096e7c06e7786e7306e6e86e6a16e6596e6126e5cc6e5856e53f6e4f9,
        0x6e4b46e46e6e4296e3e56e3a06e35c6e3186e2d46e2916e24d6e20a6e1c86e18,
        0x56e1436e1016e0bf6e07e6e03d6dffc6dfbb6df7a6df3a6defa6deba6de7b6de,
        0x3b6ddfc6ddbe6dd7f6dd406dd026dcc46dc876dc496dc0c6dbcf6db926db556d,
        0xb196dadc6daa06da646da296d9ed6d9b26d9776d93c6d9026d8c86d88d6d8536,
        0xd81a6d7e06d7a76d76d6d7346d6fc6d6c36d68b6d6526d61a6d5e26d5ab6d573,
        0x6d53c6d5056d4ce6d4976d4616d42a6d3f46d3be6d3886d3526d31d6d2e86d2b,
        0x26d27d6d2496d2146d1df6d1ab6d1776d1436d10f6d0dc6d0a86d0756d0426d0,
        0x0f6cfdc6cfa96cf776cf446cf126cee06ceae6ce7d6ce4b6ce1a6cde86cdb76c,
        0xd866cd566cd256ccf46ccc46cc946cc646cc346cc046cbd56cba56cb766cb476,
        0xcb186cae96caba6ca8b6ca5d6ca2f6ca006c9d26c9a46c9776c9496c91c6c8ee,
        0x6c8c16c8946c8676c83a6c80d6c7e16c7b46c7886c75c6c7306c7046c6d86c6a,
        0xd6c6816c6566c62b6c5ff6c5d46c5aa6c57f6c5546c52a6c4ff6c4d56c4ab6c4,
        0x816c4576c42d6c4046c3da6c3b16c3876c35e6c3356c30c6c2e36c2bb6c2926c,
        0x26a6c2416c2196c1f16c1c96c1a16c1796c1526c12a6c1036c0db6c0b46c08d6,
        0xc0666c03f6c0186bff26bfcb6bfa46bf7e6bf586bf326bf0c6bee66bec06be9a,
        0x6be756be4f6be2a6be056bddf6bdba6bd956bd706bd4c6bd276bd026bcde6bcb,
        0xa6bc956bc716bc4d6bc296bc056bbe16bbbe6bb9a6bb776bb536bb306bb0d6ba,
        0xea6bac76baa46ba816ba5e6ba3c6ba196b9f76b9d56b9b26b9906b96e6b94c6b,
        0x92a6b9096b8e76b8c56b8a46b8836b8616b8406b81f6b7fe6b7dd6b7bc6b79b6,
        0xb77b6b75a6b73a6b7196b6f96b6d96b6b86b6986b6786b6596b6396b6196b5f9,
        0x6b5da6b5ba6b59b6b57c6b55d6b53e6b51e6b5006b4e16b4c26b4a36b4856b46,
        0x66b4486b4296b40b6b3ed6b3cf6b3b16b3936b3756b3576b3396b31c6b2fe6b2,
        0xe16b2c36b2a66b2896b26c6b24f6b2326b2156b1f86b1db6b1be6b1a26b1856b,
        0x1696b14d6b1306b1146b0f86b0dc6b0c06b0a46b0886b06c6b0516b0356b01a6,
        0xaffe6afe36afc76afac6af916af766af5b6af406af256af0a6aef06aed56aebb,
        0x6aea06ae866ae6b6ae516ae376ae1d6ae036ade96adcf6adb56ad9b6ad816ad6,
        0x86ad4e6ad356ad1b6ad026ace96acd06acb66ac9d6ac846ac6b6ac536ac3a6ac,
        0x216ac086abf06abd76abbf6aba76ab8e6ab766ab5e6ab466ab2e6ab166aafe6a,
        0xae66aace6aab76aa9f6aa876aa706aa586aa416aa2a6aa136a9fb6a9e46a9cd6,
        0xa9b66a99f6a9896a9726a95b6a9446a92e6a9176a9016a8eb6a8d46a8be6a8a8,
        0x6a8926a87c6a8666a8506a83a6a8246a80e6a7f96a7e36a7cd6a7b86a7a36a78,
        0xd6a7786a7636a74e6a7386a7236a70e6a6f96a6e56a6d06a6bb6a6a66a6926a6,
        0x7d6a6696a6546a6406a62c6a6176a6036a5ef6a5db6a5c76a5b36a59f6a58b6a,
        0x5786a5646a5506a53d6a5296a5166a5026a4ef6a4dc6a4c96a4b56a4a26a48f6,
        0xa47c6a4696a4576a4446a4316a41e6a40c6a3f96a3e76a3d46a3c26a3b06a39d,
        0x6a38b6a3796a3676a3556a3436a3316a31f6a30d6a2fc6a2ea6a2d86a2c76a2b,
        0x56a2a46a2926a2816a2706a25f6a24d6a23c6a22b6a21a6a2096a1f86a1e86a1,
        0xd76a1c66a1b56a1a56a1946a1846a1736a1636a1536a1436a1326a1226a1126a,
        0x1026a0f26a0e26a0d26a0c36a0b36a0a36a0946a0846a0746a0656a0566a0466,
        0xa0376a0286a0196a00969ffa69feb69fdc69fce69fbf69fb069fa169f9269f84,
        0x69f7569f6769f5869f4a69f3c69f2d69f1f69f1169f0369ef569ee769ed969ec,
        0xb69ebd69eaf69ea169e9469e8669e7869e6b69e5d69e5069e4369e3569e2869e,
        0x1b69e0e69e0169df469de769dda69dcd69dc069db369da769d9a69d8d69d8169,
        0xd7469d6869d5c69d4f69d4369d3769d2b69d1f69d1369d0769cfb69cef69ce36,
        0x9cd769ccb69cc069cb469ca969c9d69c9269c8669c7b69c7069c6469c5969c4e,
        0x69c4369c3869c2d69c2269c1769c0d69c0269bf769bec69be269bd769bcd69bc,
        0x269bb869bae69ba469b9969b8f69b8569b7b69b7169b6769b5d69b5369b4a69b,
        0x4069b3669b2d69b2369b1a69b1069b0769afe69af469aeb69ae269ad969ad069,
        0xac769abe69ab569aac69aa369a9b69a9269a8969a8169a7869a7069a6769a5f6,
        0x9a5769a4e69a4669a3e69a3669a2e69a2669a1e69a1669a0f69a07699ff699f7,
        0x699f0699e8699e1699d9699d2699cb699c4699bc699b5699ae699a7699a06999,
        0x9699926998c699856997e69978699716996a699646995e69957699516994b699,
        0x456993e69938699326992c69926699216991b699156990f6990a69904698ff69,
        0x8f9698f4698ef698e9698e4698df698da698d5698d0698cb698c6698c1698bc6,
        0x98b8698b3698ae698aa698a5698a16989d6989869894698906988c6988869884,
        0x698806987c6987869874698706986d6986969866698626985f6985b698586985,
        0x5698526984f6984b698486984569843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698206981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffc76fed76fd076fa476f6976f2176ecc76e6976dfa76d7e76cf676c6476bc,
        0x876b2176a71769b9768f976832767647668f765b5764d6763f37630c76220761,
        0x327604275f4e75e5975d6275c6a75b7175a787597e75883757887568e7559475,
        0x49b753a2752aa751b3750bd74fc874ed474de174cf074c0074b1274a25749397,
        0x485074768746817459c744b9743d8742f87421a7413e7406373f8a73eb373ddd,
        0x73d0a73c3873b6773a99739cc73901738377376f736a9735e4735217345f7339,
        0xf732e17322473169730af72ff772f4072e8a72dd672d2472c7372bc372b1572a,
        0x68729bc7291272869727c27271b72676725d2725307248e723ee7234f722b272,
        0x21572179720df7204671fae71f1771e8171dec71d5871cc671c3471ba371b137,
        0x1a85719f77196a718df71854717ca71741716b971632715ab71526714a17141e,
        0x7139b713197129871218711987111a7109c7101f70fa270f2770eac70e3270db,
        0x870d4070cc870c5170bdb70b6570af070a7b70a087099570923708b170840707,
        0xd070760706f17068270615705a77053b704cf70463703f97038e70325702bc70,
        0x253701eb701847011d700b6700516ffeb6ff876ff236febf6fe5c6fdf96fd976,
        0xfd356fcd46fc746fc136fbb46fb546faf66fa976fa3a6f9dc6f97f6f9236f8c7,
        0x6f86b6f8106f7b66f75b6f7026f6a86f64f6f5f76f59f6f5476f4f06f4996f44,
        0x26f3ec6f3966f3416f2ec6f2986f2436f1f06f19c6f1496f0f76f0a46f0526f0,
        0x016efaf6ef5f6ef0e6eebe6ee6e6ee1f6edcf6ed816ed326ece46ec966ec496e,
        0xbfc6ebaf6eb626eb166eaca6ea7f6ea346e9e96e99e6e9546e90a6e8c06e8776,
        0xe82d6e7e56e79c6e7546e70c6e6c46e67d6e6366e5ef6e5a86e5626e51c6e4d6,
        0x6e4916e44c6e4076e3c26e37e6e33a6e2f66e2b26e26f6e22c6e1e96e1a66e16,
        0x46e1226e0e06e09f6e05d6e01c6dfdb6df9b6df5a6df1a6deda6de9b6de5b6de,
        0x1c6dddd6dd9e6dd606dd216dce36dca56dc686dc2a6dbed6dbb06db736db376d,
        0xafa6dabe6da826da476da0b6d9d06d9956d95a6d91f6d8e56d8aa6d8706d8366,
        0xd7fd6d7c36d78a6d7516d7186d6df6d6a76d66e6d6366d5fe6d5c76d58f6d558,
        0x6d5206d4e96d4b36d47c6d4456d40f6d3d96d3a36d36d6d3386d3026d2cd6d29,
        0x86d2636d22e6d1fa6d1c56d1916d15d6d1296d0f56d0c26d08e6d05b6d0286cf,
        0xf56cfc36cf906cf5e6cf2b6cef96cec76ce956ce646ce326ce016cdd06cd9f6c,
        0xd6e6cd3d6cd0d6ccdc6ccac6cc7c6cc4c6cc1c6cbec6cbbd6cb8d6cb5e6cb2f6,
        0xcb006cad16caa36ca746ca466ca176c9e96c9bb6c98e6c9606c9326c9056c8d8,
        0x6c8aa6c87d6c8516c8246c7f76c7cb6c79e6c7726c7466c71a6c6ee6c6c36c69,
        0x76c66b6c6406c6156c5ea6c5bf6c5946c5696c53f6c5146c4ea6c4c06c4966c4,
        0x6c6c4426c4186c3ef6c3c56c39c6c3736c34a6c3216c2f86c2cf6c2a66c27e6c,
        0x2556c22d6c2056c1dd6c1b56c18d6c1656c13e6c1166c0ef6c0c86c0a06c0796,
        0xc0526c02c6c0056bfde6bfb86bf916bf6b6bf456bf1f6bef96bed36bead6be87,
        0x6be626be3d6be176bdf26bdcd6bda86bd836bd5e6bd396bd156bcf06bccc6bca,
        0x76bc836bc5f6bc3b6bc176bbf36bbd06bbac6bb886bb656bb426bb1f6bafb6ba,
        0xd86bab56ba936ba706ba4d6ba2b6ba086b9e66b9c46b9a16b97f6b95d6b93b6b,
        0x91a6b8f86b8d66b8b56b8936b8726b8516b82f6b80e6b7ed6b7cd6b7ac6b78b6,
        0xb76a6b74a6b7296b7096b6e96b6c96b6a86b6886b6696b6496b6296b6096b5ea,
        0x6b5ca6b5ab6b58b6b56c6b54d6b52e6b50f6b4f06b4d16b4b36b4946b4756b45,
        0x76b4386b41a6b3fc6b3de6b3c06b3a26b3846b3666b3486b32b6b30d6b2ef6b2,
        0xd26b2b56b2976b27a6b25d6b2406b2236b2066b1e96b1cd6b1b06b1946b1776b,
        0x15b6b13e6b1226b1066b0ea6b0ce6b0b26b0966b07a6b05f6b0436b0276b00c6,
        0xaff06afd56afba6af9f6af846af696af4e6af336af186aefd6aee26aec86aead,
        0x6ae936ae786ae5e6ae446ae2a6ae106adf66addc6adc26ada86ad8e6ad756ad5,
        0xb6ad426ad286ad0f6acf56acdc6acc36acaa6ac916ac786ac5f6ac466ac2d6ac,
        0x156abfc6abe46abcb6abb36ab9a6ab826ab6a6ab526ab3a6ab226ab0a6aaf26a,
        0xada6aac26aaab6aa936aa7c6aa646aa4d6aa356aa1e6aa076a9f06a9d96a9c26,
        0xa9ab6a9946a97d6a9666a9506a9396a9236a90c6a8f66a8df6a8c96a8b36a89d,
        0x6a8876a8716a85b6a8456a82f6a8196a8036a7ee6a7d86a7c36a7ad6a7986a78,
        0x36a76d6a7586a7436a72e6a7196a7046a6ef6a6da6a6c56a6b16a69c6a6876a6,
        0x736a65f6a64a6a6366a6226a60d6a5f96a5e56a5d16a5bd6a5a96a5956a5826a,
        0x56e6a55a6a5476a5336a5206a50c6a4f96a4e56a4d26a4bf6a4ac6a4996a4866,
        0xa4736a4606a44d6a43a6a4286a4156a4026a3f06a3dd6a3cb6a3b96a3a66a394,
        0x6a3826a3706a35e6a34c6a33a6a3286a3166a3046a2f36a2e16a2cf6a2be6a2a,
        0xc6a29b6a28a6a2786a2676a2566a2456a2346a2236a2126a2016a1f06a1df6a1,
        0xce6a1be6a1ad6a19d6a18c6a17c6a16b6a15b6a14b6a13a6a12a6a11a6a10a6a,
        0x0fa6a0ea6a0da6a0cb6a0bb6a0ab6a09b6a08c6a07c6a06d6a05d6a04e6a03f6,
        0xa02f6a0206a0116a00269ff369fe469fd569fc669fb769fa969f9a69f8b69f7d,
        0x69f6e69f6069f5169f4369f3469f2669f1869f0a69efc69eee69ee069ed269ec,
        0x469eb669ea869e9b69e8d69e7f69e7269e6469e5769e4969e3c69e2f69e2269e,
        0x1469e0769dfa69ded69de069dd369dc769dba69dad69da069d9469d8769d7b69,
        0xd6e69d6269d5669d4969d3d69d3169d2569d1969d0d69d0169cf569ce969cdd6,
        0x9cd169cc669cba69cae69ca369c9769c8c69c8169c7569c6a69c5f69c5469c49,
        0x69c3e69c3369c2869c1d69c1269c0769bfc69bf269be769bdd69bd269bc869bb,
        0xd69bb369ba969b9e69b9469b8a69b8069b7669b6c69b6269b5869b4f69b4569b,
        0x3b69b3269b2869b1e69b1569b0c69b0269af969af069ae669add69ad469acb69,
        0xac269ab969ab069aa869a9f69a9669a8e69a8569a7c69a7469a6b69a6369a5b6,
        0x9a5369a4a69a4269a3a69a3269a2a69a2269a1a69a1269a0b69a03699fb699f4,
        0x699ec699e5699dd699d6699ce699c7699c0699b9699b2699ab699a46999d6999,
        0x66998f69988699826997b699746996e69967699616995a699546994e69948699,
        0x416993b699356992f69929699246991e69918699126990d6990769901698fc69,
        0x8f7698f1698ec698e7698e1698dc698d7698d2698cd698c8698c3698bf698ba6,
        0x98b5698b1698ac698a8698a36989f6989a69896698926988e6988a6988669882,
        0x6987e6987a69876698726986f6986b6986769864698606985d6985a698566985,
        0x3698506984d6984a6984769844698416983e6983c69839698366983469831698,
        0x2f6982c6982a698286982669824698226981f6981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 188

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
        checkHeight grid (reachTick 134 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 188 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 188 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 188 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 188 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 188 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 188 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P188
