import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793ea793a97933d792a8791ed791117901178ef578dbf78c7178b0e7899,
        0xc7881b7868e784f77835a781b87801377e6a77cc177b1877972777cc77629774,
        0x89772ed7715576fc176e3176ca776b21769a176825766af7653d763d17626a76,
        0x10875fab75e5375cff75bb175a6775922757e2756a57556e7543b7530c751e17,
        0x50ba74f9774e7974d5e74c4674b3374a22749167480d74707746057450574409,
        0x743107421a741267403673f4973e5e73d7673c9173bae73ace739f0739147383,
        0xc7376573691735be734ef73421733557328c731c4730ff7303b72f7972eba72d,
        0xfc72d4072c8572bcd72b1672a61729ad728fb7284b7279d726ef726447259a72,
        0x4f17244a723a4723007225d721bb7211b7207c71fde71f4271ea771e0d71d747,
        0x1cdd71c4671bb171b1d71a8a719f871968718d87184a717bc7172f716a47161a,
        0x715907150871480713fa71374712ef7126b711e971167710e57106570fe670f6,
        0x770ee970e6d70df070d7570cfb70c8170c0870b9070b1870aa270a2c709b7709,
        0x42708ce7085b707e970777707067069670626705b770549704db7046e7040170,
        0x3957032a702bf70255701ec701837011b700b37004c6ffe56ff7f6ff1a6feb56,
        0xfe516fded6fd896fd276fcc46fc636fc016fba16fb406fae16fa816fa236f9c4,
        0x6f9666f9096f8ac6f8506f7f46f7986f73d6f6e36f6896f62f6f5d56f57d6f52,
        0x46f4cc6f4756f41d6f3c76f3706f31a6f2c56f2706f21b6f1c66f1726f11f6f0,
        0xcc6f0796f0266efd46ef826ef316eee06ee8f6ee3f6edef6eda06ed506ed026e,
        0xcb36ec656ec176ebc96eb7c6eb2f6eae36ea966ea4b6e9ff6e9b46e9696e91e6,
        0xe8d46e88a6e8406e7f76e7ae6e7656e71c6e6d46e68c6e6446e5fd6e5b66e56f,
        0x6e5296e4e26e49d6e4576e4116e3cc6e3886e3436e2ff6e2bb6e2776e2336e1f,
        0x06e1ad6e16a6e1286e0e56e0a36e0626e0206dfdf6df9e6df5d6df1d6dedc6de,
        0x9c6de5d6de1d6ddde6dd9f6dd606dd216dce36dca46dc666dc296dbeb6dbae6d,
        0xb716db346daf76dabb6da7f6da436da076d9cb6d9906d9556d91a6d8df6d8a46,
        0xd86a6d8306d7f66d7bc6d7836d7496d7106d6d76d69f6d6666d62e6d5f66d5be,
        0x6d5866d54e6d5176d4df6d4a86d4726d43b6d4046d3ce6d3986d3626d32c6d2f,
        0x76d2c16d28c6d2576d2226d1ed6d1b96d1846d1506d11c6d0e86d0b46d0816d0,
        0x4d6d01a6cfe76cfb46cf816cf4f6cf1c6ceea6ceb86ce866ce546ce236cdf16c,
        0xdc06cd8f6cd5e6cd2d6ccfc6cccc6cc9b6cc6b6cc3b6cc0b6cbdb6cbac6cb7c6,
        0xcb4d6cb1e6caef6cac06ca916ca626ca346ca056c9d76c9a96c97b6c94d6c920,
        0x6c8f26c8c56c8986c86a6c83d6c8116c7e46c7b76c78b6c75f6c7326c7066c6d,
        0xa6c6af6c6836c6576c62c6c6016c5d66c5ab6c5806c5556c52a6c5006c4d56c4,
        0xab6c4816c4576c42d6c4036c3da6c3b06c3876c35e6c3346c30b6c2e26c2ba6c,
        0x2916c2686c2406c2176c1ef6c1c76c19f6c1776c14f6c1286c1006c0d96c0b16,
        0xc08a6c0636c03c6c0156bfef6bfc86bfa16bf7b6bf556bf2e6bf086bee26bebc,
        0x6be966be716be4b6be266be006bddb6bdb66bd916bd6c6bd476bd226bcfe6bcd,
        0x96bcb56bc906bc6c6bc486bc246bc006bbdc6bbb86bb956bb716bb4e6bb2a6bb,
        0x076bae46bac16ba9e6ba7b6ba586ba366ba136b9f16b9ce6b9ac6b98a6b9686b,
        0x9466b9246b9026b8e06b8bf6b89d6b87c6b85a6b8396b8186b7f76b7d66b7b56,
        0xb7946b7736b7536b7326b7126b6f16b6d16b6b16b6916b6716b6516b6316b611,
        0x6b5f16b5d26b5b26b5936b5746b5546b5356b5166b4f76b4d86b4b96b49b6b47,
        0xc6b45d6b43f6b4216b4026b3e46b3c66b3a86b38a6b36c6b34e6b3306b3136b2,
        0xf56b2d86b2ba6b29d6b2806b2626b2456b2286b20b6b1ef6b1d26b1b56b1986b,
        0x17c6b15f6b1436b1276b10a6b0ee6b0d26b0b66b09a6b07e6b0636b0476b02b6,
        0xb0106aff46afd96afbe6afa26af876af6c6af516af366af1b6af006aee66aecb,
        0x6aeb06ae966ae7b6ae616ae476ae2d6ae126adf86adde6adc46adab6ad916ad7,
        0x76ad5d6ad446ad2a6ad116acf86acde6acc56acac6ac936ac7a6ac616ac486ac,
        0x2f6ac166abfe6abe56abcd6abb46ab9c6ab846ab6b6ab536ab3b6ab236ab0b6a,
        0xaf36aadb6aac36aaac6aa946aa7d6aa656aa4e6aa366aa1f6aa086a9f06a9d96,
        0xa9c26a9ab6a9946a97e6a9676a9506a9396a9236a90c6a8f66a8e06a8c96a8b3,
        0x6a89d6a8876a8716a85b6a8456a82f6a8196a8036a7ee6a7d86a7c26a7ad6a79,
        0x86a7826a76d6a7586a7426a72d6a7186a7036a6ee6a6da6a6c56a6b06a69b6a6,
        0x876a6726a65e6a6496a6356a6216a60c6a5f86a5e46a5d06a5bc6a5a86a5946a,
        0x5806a56d6a5596a5456a5326a51e6a50b6a4f76a4e46a4d16a4be6a4aa6a4976,
        0xa4846a4716a45e6a44c6a4396a4266a4136a4016a3ee6a3dc6a3c96a3b76a3a5,
        0x6a3926a3806a36e6a35c6a34a6a3386a3266a3146a3026a2f16a2df6a2cd6a2b,
        0xc6a2aa6a2996a2886a2766a2656a2546a2436a2326a2216a2106a1ff6a1ee6a1,
        0xdd6a1cc6a1bc6a1ab6a19a6a18a6a1796a1696a1596a1486a1386a1286a1186a,
        0x1086a0f86a0e86a0d86a0c86a0b86a0a86a0996a0896a07a6a06a6a05b6a04b6,
        0xa03c6a02d6a01e6a00e69fff69ff069fe169fd269fc369fb569fa669f9769f88,
        0x69f7a69f6b69f5d69f4e69f4069f3269f2369f1569f0769ef969eeb69edd69ec,
        0xf69ec169eb369ea569e9869e8a69e7c69e6f69e6169e5469e4669e3969e2c69e,
        0x1f69e1169e0469df769dea69ddd69dd069dc469db769daa69d9d69d9169d8469,
        0xd7869d6b69d5f69d5269d4669d3a69d2e69d2269d1669d0a69cfe69cf269ce66,
        0x9cda69cce69cc369cb769cab69ca069c9469c8969c7e69c7269c6769c5c69c51,
        0x69c4669c3a69c3069c2569c1a69c0f69c0469bf969bef69be469bda69bcf69bc,
        0x569bba69bb069ba669b9b69b9169b8769b7d69b7369b6969b5f69b5569b4c69b,
        0x4269b3869b2f69b2569b1b69b1269b0969aff69af669aed69ae469ada69ad169,
        0xac869abf69ab669aae69aa569a9c69a9369a8b69a8269a7a69a7169a6969a606,
        0x9a5869a5069a4869a3f69a3769a2f69a2769a1f69a1769a1069a0869a00699f9,
        0x699f1699e9699e2699db699d3699cc699c5699bd699b6699af699a8699a16999,
        0xa699936998d699866997f69978699726996b699656995e69958699526994b699,
        0x456993f69939699336992d69927699216991b69916699106990a69905698ff69,
        0x8fa698f4698ef698ea698e5698df698da698d5698d0698cb698c6698c1698bd6,
        0x98b8698b3698af698aa698a6698a16989d6989969894698906988c6988869884,
        0x698806987c6987869874698716986d6986969866698626985f6985c698586985,
        0x5698526984f6984c698496984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698216981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793f5793c979373792f27924a7917e7909078f8278e5978d1678bbd78a53788d,
        0xa78752785c07842678286780e377f3c77d9377bea77a427789c776f877556773,
        0xb97721f7708976ef776d6a76be276a5f768e176768765f4764857631c761b776,
        0x05875efd75da775c5675b0a759c3758807574275609754d3753a2752757514c7,
        0x502874f0774dea74cd174bbb74aa97499b74890747897468574584744867438c,
        0x742947419f740ae73fbf73ed373de973d0373c1e73b3d73a5e73981738a7737d,
        0x0736fa736277355673487733ba732f073227731617309c72fda72f1972e5a72d,
        0x9d72ce272c2972b7172abb72a0772954728a3727f47274672699725ee7254572,
        0x49d723f772352722ae7220c7216b720cb7202d71f9071ef471e5971dc071d287,
        0x1c9171bfb71b6771ad371a41719b071920718917180371776716ea7165f715d5,
        0x7154c714c47143d713b771331712ad7122a711a771126710a57102570fa670f2,
        0x870eab70e2e70db370d3870cbe70c4470bcc70b5470add70a67709f17097c709,
        0x087089570822707b07073e706ce7065e705ee7058070512704a470437703cb70,
        0x360702f57028a70220701b77014f700e77007f700186ffb26ff4c6fee76fe836,
        0xfe1e6fdbb6fd586fcf56fc936fc326fbd16fb706fb106fab16fa526f9f36f995,
        0x6f9386f8db6f87e6f8226f7c66f76b6f7106f6b56f65c6f6026f5a96f5506f4f,
        0x86f4a06f4496f3f26f39b6f3456f2ef6f29a6f2456f1f16f19c6f1496f0f56f0,
        0xa26f04f6effd6efab6ef5a6ef096eeb86ee676ee176edc76ed786ed296ecda6e,
        0xc8c6ec3e6ebf06eba36eb566eb096eabd6ea706ea256e9d96e98e6e9436e8f96,
        0xe8af6e8656e81b6e7d26e7896e7406e6f86e6b06e6686e6216e5d96e5936e54c,
        0x6e5066e4bf6e47a6e4346e3ef6e3aa6e3656e3216e2dd6e2996e2556e2126e1c,
        0xe6e18c6e1496e1076e0c46e0836e0416e0006dfbe6df7e6df3d6defc6debc6de,
        0x7c6de3d6ddfd6ddbe6dd7f6dd406dd026dcc36dc856dc486dc0a6dbcc6db8f6d,
        0xb526db166dad96da9d6da616da256d9e96d9ae6d9726d9376d8fc6d8c26d8876,
        0xd84d6d8136d7d96d7a06d7666d72d6d6f46d6bb6d6826d64a6d6126d5da6d5a2,
        0x6d56a6d5326d4fb6d4c46d48d6d4566d4206d3e96d3b36d37d6d3476d3116d2d,
        0xc6d2a66d2716d23c6d2076d1d36d19e6d16a6d1366d1026d0ce6d09a6d0676d0,
        0x346d0016cfce6cf9b6cf686cf366cf036ced16ce9f6ce6d6ce3c6ce0a6cdd96c,
        0xda76cd766cd456cd156cce46ccb46cc836cc536cc236cbf36cbc36cb946cb646,
        0xcb356cb066cad76caa86ca796ca4b6ca1c6c9ee6c9c06c9926c9646c9366c909,
        0x6c8db6c8ae6c8816c8546c8276c7fa6c7ce6c7a16c7756c7486c71c6c6f06c6c,
        0x56c6996c66d6c6426c6166c5eb6c5c06c5956c56a6c5406c5156c4eb6c4c06c4,
        0x966c46c6c4426c4186c3ef6c3c56c39c6c3726c3496c3206c2f76c2ce6c2a56c,
        0x27d6c2546c22c6c2036c1db6c1b36c18b6c1636c13c6c1146c0ec6c0c56c09e6,
        0xc0776c0506c0296c0026bfdb6bfb56bf8e6bf686bf416bf1b6bef56becf6bea9,
        0x6be846be5e6be386be136bdee6bdc86bda36bd7e6bd596bd356bd106bceb6bcc,
        0x76bca26bc7e6bc5a6bc366bc126bbee6bbca6bba76bb836bb5f6bb3c6bb196ba,
        0xf66bad26baaf6ba8d6ba6a6ba476ba246ba026b9df6b9bd6b99b6b9796b9576b,
        0x9356b9136b8f16b8cf6b8ae6b88c6b86b6b84a6b8286b8076b7e66b7c56b7a46,
        0xb7846b7636b7426b7226b7016b6e16b6c16b6a16b6816b6616b6416b6216b601,
        0x6b5e26b5c26b5a36b5836b5646b5456b5266b5076b4e86b4c96b4aa6b48b6b46,
        0xd6b44e6b4306b4116b3f36b3d56b3b76b3996b37b6b35d6b33f6b3226b3046b2,
        0xe66b2c96b2ac6b28e6b2716b2546b2376b21a6b1fd6b1e06b1c36b1a76b18a6b,
        0x16e6b1516b1356b1196b0fc6b0e06b0c46b0a86b08c6b0706b0556b0396b01d6,
        0xb0026afe76afcb6afb06af956af7a6af5e6af436af296af0e6aef36aed86aebe,
        0x6aea36ae896ae6e6ae546ae3a6ae1f6ae056adeb6add16adb76ad9e6ad846ad6,
        0xa6ad516ad376ad1e6ad046aceb6acd26acb86ac9f6ac866ac6d6ac546ac3c6ac,
        0x236ac0a6abf16abd96abc06aba86ab906ab776ab5f6ab476ab2f6ab176aaff6a,
        0xae76aacf6aab86aaa06aa886aa716aa596aa426aa2b6aa136a9fc6a9e56a9ce6,
        0xa9b76a9a06a9896a9726a95b6a9456a92e6a9186a9016a8eb6a8d46a8be6a8a8,
        0x6a8926a87c6a8666a8506a83a6a8246a80e6a7f86a7e36a7cd6a7b86a7a26a78,
        0xd6a7776a7626a74d6a7386a7236a70e6a6f96a6e46a6cf6a6ba6a6a66a6916a6,
        0x7c6a6686a6536a63f6a62b6a6166a6026a5ee6a5da6a5c66a5b26a59e6a58a6a,
        0x5776a5636a54f6a53c6a5286a5156a5016a4ee6a4da6a4c76a4b46a4a16a48e6,
        0xa47b6a4686a4556a4426a42f6a41d6a40a6a3f86a3e56a3d36a3c06a3ae6a39c,
        0x6a3896a3776a3656a3536a3416a32f6a31d6a30b6a2fa6a2e86a2d66a2c56a2b,
        0x36a2a26a2906a27f6a26e6a25c6a24b6a23a6a2296a2186a2076a1f66a1e56a1,
        0xd56a1c46a1b36a1a36a1926a1826a1716a1616a1506a1406a1306a1206a1106a,
        0x1006a0f06a0e06a0d06a0c06a0b06a0a16a0916a0816a0726a0626a0536a0446,
        0xa0346a0256a0166a00769ff869fe969fda69fcb69fbc69fad69f9e69f9069f81,
        0x69f7369f6469f5669f4769f3969f2a69f1c69f0e69f0069ef269ee469ed669ec,
        0x869eba69eac69e9e69e9169e8369e7669e6869e5b69e4d69e4069e3269e2569e,
        0x1869e0b69dfe69df169de469dd769dca69dbd69db069da469d9769d8a69d7e69,
        0xd7169d6569d5969d4c69d4069d3469d2869d1c69d1069d0469cf869cec69ce06,
        0x9cd469cc869cbd69cb169ca669c9a69c8f69c8369c7869c6d69c6169c5669c4b,
        0x69c4069c3569c2a69c1f69c1469c0969bff69bf469be969bdf69bd469bca69bb,
        0xf69bb569bab69ba169b9669b8c69b8269b7869b6e69b6469b5a69b5069b4769b,
        0x3d69b3369b2a69b2069b1769b0d69b0469afb69af169ae869adf69ad669acd69,
        0xac469abb69ab269aa969aa069a9869a8f69a8669a7e69a7569a6d69a6469a5c6,
        0x9a5469a4c69a4369a3b69a3369a2b69a2369a1b69a1469a0c69a04699fc699f5,
        0x699ed699e6699de699d7699cf699c8699c1699ba699b3699ac699a56999e6999,
        0x76999069989699826997c699756996f69968699626995b699556994f69948699,
        0x426993c69936699306992a699246991e69919699136990d6990869902698fd69,
        0x8f7698f2698ec698e7698e2698dd698d8698d3698ce698c9698c4698bf698ba6,
        0x98b6698b1698ac698a8698a36989f6989b69896698926988e6988a6988669882,
        0x6987e6987a69876698736986f6986b6986869864698616985d6985a698576985,
        0x3698506984d6984a6984769844698416983f6983c69839698366983469831698,
        0x2f6982d6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 197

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
        checkHeight grid (reachTick 134 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 197 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 197 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 197 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 197 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 197 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 197 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P197
