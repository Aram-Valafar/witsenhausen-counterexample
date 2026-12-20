import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797e77979d797247967c795aa794b3793957925a7910278f9278e0c78c7,
        0x878ad5789267876f785b3783f2782317806d77eaa77ce977b2c77970777b8776,
        0x0577458772ae7710a76f6b76dd376c4076ab37692b767ab7662e764b87634876,
        0x1dc7607775f1775dbc75c6775b17759cb758857574375606754ce7539a7526a7,
        0x513f7501874ef574dd674cbb74ba474a9074981748747476c746667456474466,
        0x7436a742717417c7408973f9a73ead73dc373cdc73bf773b1573a36739597387,
        0xe737a6736d0735fd7352b7345c7338f732c5731fc731357307072fae72eed72e,
        0x2e72d7172cb672bfc72b4472a8e729da7292772876727c7727197266c725c272,
        0x51872470723ca7232572281721df7213e7209f7200071f6371ec871e2d71d947,
        0x1cfc71c6571bcf71b3b71aa871a1571984718f471865717d77174a716bf71634,
        0x715aa7152171499714127138c7130771283712007117e710fc7107c70ffc70f7,
        0xd70eff70e8270e0570d8a70d0f70c9570c1c70ba370b2c70ab570a3f709c9709,
        0x54708e07086d707fb7078970717706a770637705c870559704eb7047e7041170,
        0x3a57033a702cf70265701fb701927012a700c27005a6fff46ff8d6ff286fec36,
        0xfe5e6fdfa6fd976fd346fcd16fc706fc0e6fbad6fb4d6faed6fa8e6fa2f6f9d0,
        0x6f9726f9156f8b86f85b6f7ff6f7a46f7496f6ee6f6946f63a6f5e06f5876f52,
        0xf6f4d76f47f6f4286f3d16f37a6f3246f2cf6f2796f2256f1d06f17c6f1286f0,
        0xd56f0826f0306efdd6ef8c6ef3a6eee96ee986ee486edf86eda86ed596ed0a6e,
        0xcbb6ec6d6ec1f6ebd26eb846eb376eaeb6ea9e6ea526ea076e9bb6e9706e9266,
        0xe8db6e8916e8476e7fe6e7b56e76c6e7236e6db6e6936e64b6e6046e5bd6e576,
        0x6e52f6e4e96e4a36e45e6e4186e3d36e38e6e3496e3056e2c16e27d6e2396e1f,
        0x66e1b36e1706e12e6e0eb6e0a96e0686e0266dfe56dfa46df636df226dee26de,
        0xa26de626de236dde36dda46dd656dd266dce86dcaa6dc6c6dc2e6dbf06dbb36d,
        0xb766db396dafc6dac06da846da486da0c6d9d06d9956d95a6d91f6d8e46d8a96,
        0xd86f6d8356d7fb6d7c16d7876d74e6d7156d6dc6d6a36d66a6d6326d5fa6d5c2,
        0x6d58a6d5526d51b6d4e46d4ad6d4766d43f6d4086d3d26d39c6d3666d3306d2f,
        0xa6d2c56d2906d25b6d2266d1f16d1bc6d1886d1546d1206d0ec6d0b86d0846d0,
        0x516d01e6cfeb6cfb86cf856cf526cf206ceee6cebc6ce8a6ce586ce266cdf56c,
        0xdc36cd926cd616cd306cd006cccf6cc9f6cc6e6cc3e6cc0e6cbde6cbaf6cb7f6,
        0xcb506cb216caf26cac36ca946ca656ca376ca086c9da6c9ac6c97e6c9506c923,
        0x6c8f56c8c86c89a6c86d6c8406c8136c7e76c7ba6c78e6c7616c7356c7096c6d,
        0xd6c6b16c6866c65a6c62f6c6036c5d86c5ad6c5826c5586c52d6c5026c4d86c4,
        0xae6c4846c4596c4306c4066c3dc6c3b36c3896c3606c3376c30e6c2e56c2bc6c,
        0x2936c26b6c2426c21a6c1f16c1c96c1a16c1796c1526c12a6c1026c0db6c0b46,
        0xc08c6c0656c03e6c0176bff16bfca6bfa36bf7d6bf576bf306bf0a6bee46bebe,
        0x6be986be736be4d6be286be026bddd6bdb86bd936bd6e6bd496bd246bcff6bcd,
        0xb6bcb66bc926bc6e6bc4a6bc266bc026bbde6bbba6bb966bb736bb4f6bb2c6bb,
        0x096bae66bac36baa06ba7d6ba5a6ba376ba156b9f26b9d06b9ae6b98b6b9696b,
        0x9476b9256b9036b8e26b8c06b89f6b87d6b85c6b83a6b8196b7f86b7d76b7b66,
        0xb7956b7756b7546b7336b7136b6f36b6d26b6b26b6926b6726b6526b6326b612,
        0x6b5f36b5d36b5b46b5946b5756b5566b5376b5176b4f86b4da6b4bb6b49c6b47,
        0xd6b45f6b4406b4226b4046b3e56b3c76b3a96b38b6b36d6b34f6b3326b3146b2,
        0xf66b2d96b2bb6b29e6b2816b2646b2466b2296b20c6b1f06b1d36b1b66b1996b,
        0x17d6b1606b1446b1286b10b6b0ef6b0d36b0b76b09b6b07f6b0646b0486b02c6,
        0xb0116aff56afda6afbf6afa36af886af6d6af526af376af1c6af016aee76aecc,
        0x6aeb16ae976ae7c6ae626ae486ae2d6ae136adf96addf6adc56adab6ad926ad7,
        0x86ad5e6ad456ad2b6ad126acf86acdf6acc66acad6ac946ac7b6ac626ac496ac,
        0x306ac176abff6abe66abcd6abb56ab9d6ab846ab6c6ab546ab3c6ab246ab0c6a,
        0xaf46aadc6aac46aaac6aa956aa7d6aa666aa4e6aa376aa206aa086a9f16a9da6,
        0xa9c36a9ac6a9956a97e6a9686a9516a93a6a9246a90d6a8f76a8e06a8ca6a8b4,
        0x6a89d6a8876a8716a85b6a8456a82f6a81a6a8046a7ee6a7d96a7c36a7ae6a79,
        0x86a7836a76d6a7586a7436a72e6a7196a7046a6ef6a6da6a6c56a6b16a69c6a6,
        0x876a6736a65e6a64a6a6356a6216a60d6a5f96a5e56a5d16a5bd6a5a96a5956a,
        0x5816a56d6a5596a5466a5326a51f6a50b6a4f86a4e56a4d16a4be6a4ab6a4986,
        0xa4856a4726a45f6a44c6a4396a4276a4146a4016a3ef6a3dc6a3ca6a3b76a3a5,
        0x6a3936a3816a36e6a35c6a34a6a3386a3276a3156a3036a2f16a2df6a2ce6a2b,
        0xc6a2ab6a2996a2886a2776a2656a2546a2436a2326a2216a2106a1ff6a1ee6a1,
        0xdd6a1cd6a1bc6a1ab6a19b6a18a6a17a6a1696a1596a1496a1386a1286a1186a,
        0x1086a0f86a0e86a0d86a0c86a0b96a0a96a0996a08a6a07a6a06a6a05b6a04c6,
        0xa03c6a02d6a01e6a00f6a00069ff069fe169fd369fc469fb569fa669f9769f89,
        0x69f7a69f6b69f5d69f4f69f4069f3269f2469f1569f0769ef969eeb69edd69ec,
        0xf69ec169eb369ea669e9869e8a69e7d69e6f69e6269e5469e4769e3969e2c69e,
        0x1f69e1269e0569df769dea69dde69dd169dc469db769daa69d9e69d9169d8469,
        0xd7869d6b69d5f69d5369d4669d3a69d2e69d2269d1669d0a69cfe69cf269ce66,
        0x9cda69cce69cc369cb769cac69ca069c9469c8969c7e69c7269c6769c5c69c51,
        0x69c4669c3b69c3069c2569c1a69c0f69c0469bfa69bef69be469bda69bcf69bc,
        0x569bba69bb069ba669b9c69b9169b8769b7d69b7369b6969b5f69b5569b4c69b,
        0x4269b3869b2f69b2569b1c69b1269b0969aff69af669aed69ae469ada69ad169,
        0xac869abf69ab769aae69aa569a9c69a9369a8b69a8269a7a69a7169a6969a606,
        0x9a5869a5069a4869a3f69a3769a2f69a2769a1f69a1869a1069a0869a00699f9,
        0x699f1699ea699e2699db699d3699cc699c5699bd699b6699af699a8699a16999,
        0xa699936998d699866997f69978699726996b699656995e69958699526994b699,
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
        0x797f4797c279760796d0796127952e79423792f6791ac7904878ecd78d4078ba,
        0x4789fb788487868e784d07830f7814c77f8977dc777c0777a4b77892776dc775,
        0x2c77380771da7703876e9d76d0776b77769ed76869766ea76571763fe7629076,
        0x12875fc575e6875d1075bbd75a6f75926757e2756a3755697543275301751d37,
        0x50aa74f8574e6574d4874c2e74b1974a07748f9747ef746e8745e4744e4743e7,
        0x742ed741f6741027401173f2373e3773d4f73c6973b8573aa5739c6738eb7381,
        0x17373a7366673593734c3733f5733297326073198730d27300e72f4d72e8d72d,
        0xcf72d1372c5872ba072ae972a3472980728ce7281e7276f726c2726177256d72,
        0x4c47241d72377722d3722307218e720ee7204f71fb271f1571e7a71de071d487,
        0x1cb071c1a71b8571af171a5e719cd7193c718ac7181e717917170471679715ef,
        0x71565714dd71455713cf7134a712c571241711bf7113d710bc7103b70fbc70f3,
        0xe70ec070e4370dc770d4c70cd270c5870bdf70b6770af070a7a70a047098f709,
        0x1a708a770834707c170750706df7066f705ff7059070522704b470447703db70,
        0x36f703047029a70230701c67015e700f57008e700276ffc06ff5a6fef56fe906,
        0xfe2c6fdc86fd656fd036fca06fc3f6fbde6fb7d6fb1d6fabd6fa5e6f9ff6f9a1,
        0x6f9446f8e66f88a6f82d6f7d16f7766f71b6f6c16f6676f60d6f5b46f55b6f50,
        0x36f4ab6f4536f3fc6f3a66f34f6f2f96f2a46f24f6f1fa6f1a66f1526f0ff6f0,
        0xac6f0596f0066efb46ef636ef126eec16ee706ee206edd06ed816ed316ece36e,
        0xc946ec466ebf86ebab6eb5e6eb116eac46ea786ea2d6e9e16e9966e94b6e9006,
        0xe8b66e86c6e8236e7d96e7906e7486e6ff6e6b76e66f6e6286e5e06e5996e553,
        0x6e50c6e4c66e4806e43b6e3f56e3b06e36c6e3276e2e36e29f6e25b6e2186e1d,
        0x56e1926e14f6e10d6e0ca6e0886e0476e0056dfc46df836df436df026dec26de,
        0x826de426de036ddc46dd846dd466dd076dcc96dc8b6dc4d6dc0f6dbd26db946d,
        0xb576db1b6dade6daa26da666da2a6d9ee6d9b26d9776d93c6d9016d8c66d88c6,
        0xd8526d8186d7de6d7a46d76b6d7316d6f86d6bf6d6876d64e6d6166d5de6d5a6,
        0x6d56e6d5376d4ff6d4c86d4916d45a6d4246d3ed6d3b76d3816d34b6d3156d2e,
        0x06d2aa6d2756d2406d20b6d1d76d1a26d16e6d13a6d1066d0d26d09e6d06b6d0,
        0x376d0046cfd16cf9e6cf6c6cf396cf076ced56cea36ce716ce3f6ce0d6cddc6c,
        0xdab6cd7a6cd496cd186cce76ccb76cc866cc566cc266cbf66cbc76cb976cb686,
        0xcb386cb096cada6caab6ca7c6ca4e6ca1f6c9f16c9c36c9956c9676c9396c90c,
        0x6c8de6c8b16c8846c8576c82a6c7fd6c7d06c7a46c7776c74b6c71f6c6f36c6c,
        0x76c69b6c6706c6446c6196c5ee6c5c36c5986c56d6c5426c5186c4ed6c4c36c4,
        0x996c46e6c4456c41b6c3f16c3c76c39e6c3746c34b6c3226c2f96c2d06c2a76c,
        0x27f6c2566c22e6c2066c1dd6c1b56c18d6c1656c13e6c1166c0ef6c0c76c0a06,
        0xc0796c0526c02b6c0046bfdd6bfb76bf906bf6a6bf436bf1d6bef76bed16beab,
        0x6be866be606be3a6be156bdf06bdca6bda56bd806bd5b6bd376bd126bced6bcc,
        0x96bca46bc806bc5c6bc386bc146bbf06bbcc6bba86bb856bb616bb3e6bb1a6ba,
        0xf76bad46bab16ba8e6ba6b6ba496ba266ba036b9e16b9bf6b99c6b97a6b9586b,
        0x9366b9146b8f36b8d16b8af6b88e6b86c6b84b6b82a6b8096b7e86b7c76b7a66,
        0xb7856b7646b7446b7236b7036b6e26b6c26b6a26b6826b6626b6426b6226b603,
        0x6b5e36b5c36b5a46b5856b5656b5466b5276b5086b4e96b4ca6b4ab6b48d6b46,
        0xe6b44f6b4316b4136b3f46b3d66b3b86b39a6b37c6b35e6b3406b3236b3056b2,
        0xe86b2ca6b2ad6b28f6b2726b2556b2386b21b6b1fe6b1e16b1c46b1a86b18b6b,
        0x16f6b1526b1366b11a6b0fd6b0e16b0c56b0a96b08d6b0726b0566b03a6b01e6,
        0xb0036afe86afcc6afb16af966af7b6af5f6af446af2a6af0f6aef46aed96aebf,
        0x6aea46ae8a6ae6f6ae556ae3b6ae206ae066adec6add26adb86ad9f6ad856ad6,
        0xb6ad516ad386ad1e6ad056acec6acd26acb96aca06ac876ac6e6ac556ac3c6ac,
        0x246ac0b6abf26abda6abc16aba96ab906ab786ab606ab486ab306ab186ab006a,
        0xae86aad06aab86aaa16aa896aa716aa5a6aa436aa2b6aa146a9fd6a9e66a9cf6,
        0xa9b86a9a16a98a6a9736a95c6a9456a92f6a9186a9026a8eb6a8d56a8bf6a8a9,
        0x6a8926a87c6a8666a8506a83a6a8256a80f6a7f96a7e36a7ce6a7b86a7a36a78,
        0xd6a7786a7636a74e6a7386a7236a70e6a6f96a6e56a6d06a6bb6a6a66a6926a6,
        0x7d6a6686a6546a6406a62b6a6176a6036a5ef6a5db6a5c76a5b36a59f6a58b6a,
        0x5776a5636a5506a53c6a5286a5156a5026a4ee6a4db6a4c86a4b56a4a16a48e6,
        0xa47b6a4686a4556a4436a4306a41d6a40b6a3f86a3e56a3d36a3c16a3ae6a39c,
        0x6a38a6a3786a3656a3536a3416a32f6a31e6a30c6a2fa6a2e86a2d76a2c56a2b,
        0x46a2a26a2916a27f6a26e6a25d6a24c6a23a6a2296a2186a2076a1f76a1e66a1,
        0xd56a1c46a1b46a1a36a1926a1826a1716a1616a1516a1406a1306a1206a1106a,
        0x1006a0f06a0e06a0d06a0c06a0b16a0a16a0916a0826a0726a0636a0536a0446,
        0xa0356a0256a0166a00769ff869fe969fda69fcb69fbc69fad69f9f69f9069f81,
        0x69f7369f6469f5669f4769f3969f2b69f1c69f0e69f0069ef269ee469ed669ec,
        0x869eba69eac69e9f69e9169e8369e7669e6869e5b69e4d69e4069e3369e2569e,
        0x1869e0b69dfe69df169de469dd769dca69dbd69db169da469d9769d8b69d7e69,
        0xd7269d6569d5969d4d69d4069d3469d2869d1c69d1069d0469cf869cec69ce06,
        0x9cd469cc969cbd69cb169ca669c9a69c8f69c8369c7869c6d69c6269c5669c4b,
        0x69c4069c3569c2a69c1f69c1469c0a69bff69bf469bea69bdf69bd469bca69bc,
        0x069bb569bab69ba169b9669b8c69b8269b7869b6e69b6469b5a69b5169b4769b,
        0x3d69b3369b2a69b2069b1769b0d69b0469afb69af169ae869adf69ad669acd69,
        0xac469abb69ab269aa969aa069a9869a8f69a8669a7e69a7569a6d69a6569a5c6,
        0x9a5469a4c69a4469a3b69a3369a2b69a2369a1b69a1469a0c69a04699fc699f5,
        0x699ed699e6699de699d7699d0699c8699c1699ba699b3699ac699a56999e6999,
        0x76999069989699826997c699756996f69968699626995b699556994f69948699,
        0x426993c69936699306992a699246991e69919699136990d6990869902698fd69,
        0x8f7698f2698ec698e7698e2698dd698d8698d3698ce698c9698c4698bf698ba6,
        0x98b6698b1698ac698a8698a46989f6989b69896698926988e6988a6988669882,
        0x6987e6987a69876698736986f6986b6986869864698616985d6985a698576985,
        0x3698506984d6984a6984769844698416983f6983c69839698366983469831698,
        0x2f6982d6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 198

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
        checkHeight grid (reachTick 134 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 198 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 198 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 198 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 198 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 198 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 198 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P198
