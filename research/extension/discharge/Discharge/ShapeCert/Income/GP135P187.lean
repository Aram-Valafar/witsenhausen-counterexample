import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfa76be876bca76ba076b6b76b2b76adf76a8976a29769be76949768c,
        0xc76846767b77672176683765de7653376481763ca7630d7624d76187760bd75f,
        0xf075f2075e4c75d7775c9e75bc475ae875a0b7592c7584d7576c7568b755a975,
        0x4c8753e67530475223751427506174f8174ea174dc374ce574c0874b2c74a507,
        0x49767489d747c6746ef7461a7454574472743a1742d174202741347406873f9d,
        0x73ed473e0c73d4573c8073bbc73afa73a3973979738bb737fe7374373689735d,
        0x07351973463733ae732fb7324973198730e97303b72f8e72ee272e3872d8f72c,
        0xe772c4072b9b72af772a54729b27291172872727d3727367269a725ff7256572,
        0x4cc724347239e7230872273721e07214d720bb7202b71f9b71f0c71e7f71df27,
        0x1d6671cdb71c5171bc871b4071ab871a32719ac71928718a4718217179f7171d,
        0x7169d7161d7159e71520714a271426713aa7132f712b47123a711c271149710d,
        0x27105b70fe570f7070efb70e8770e1470da170d2f70cbd70c4d70bdd70b6d70a,
        0xfe70a9070a22709b570949708dd70872708077079d70734706cb70662705fa70,
        0x5937052c704c670461703fb7039770333702cf7026c7020a701a870146700e57,
        0x0084700246ffc56ff666ff076fea96fe4b6fdee6fd916fd346fcd96fc7d6fc22,
        0x6fbc76fb6d6fb136faba6fa616fa096f9b16f9596f9026f8ab6f8546f7fe6f7a,
        0x96f7536f6fe6f6aa6f6566f6026f5ae6f55b6f5096f4b76f4656f4136f3c26f3,
        0x716f3206f2d06f2816f2316f1e26f1936f1456f0f76f0a96f05b6f00e6efc16e,
        0xf756ef296eedd6ee916ee466edfb6edb16ed666ed1c6ecd36ec896ec406ebf76,
        0xebaf6eb666eb1e6ead76ea8f6ea486ea026e9bb6e9756e92f6e8e96e8a46e85e,
        0x6e81a6e7d56e7916e74c6e7096e6c56e6826e63f6e5fc6e5b96e5776e5356e4f,
        0x36e4b16e4706e42f6e3ee6e3ad6e36d6e32d6e2ed6e2ad6e26e6e22f6e1f06e1,
        0xb16e1726e1346e0f66e0b86e07b6e03d6e0006dfc36df866df4a6df0d6ded16d,
        0xe956de5a6de1e6dde36dda86dd6d6dd326dcf86dcbd6dc836dc496dc106dbd66,
        0xdb9d6db646db2b6daf26daba6da826da496da116d9da6d9a26d96b6d9346d8fd,
        0x6d8c66d88f6d8596d8226d7ec6d7b66d7816d74b6d7166d6e06d6ab6d6766d64,
        0x26d60d6d5d96d5a46d5706d53d6d5096d4d56d4a26d46f6d43c6d4096d3d66d3,
        0xa46d3716d33f6d30d6d2db6d2a96d2776d2466d2156d1e46d1b26d1826d1516d,
        0x1206d0f06d0c06d0906d0606d0306d0006cfd16cfa16cf726cf436cf146cee56,
        0xceb76ce886ce5a6ce2c6cdfd6cdcf6cda26cd746cd466cd196ccec6ccbf6cc92,
        0x6cc656cc386cc0b6cbdf6cbb36cb866cb5a6cb2e6cb036cad76caab6ca806ca5,
        0x56ca2a6c9ff6c9d46c9a96c97e6c9546c9296c8ff6c8d56c8ab6c8816c8576c8,
        0x2d6c8046c7da6c7b16c7886c75f6c7366c70d6c6e46c6bb6c6936c66a6c6426c,
        0x61a6c5f26c5ca6c5a26c57b6c5536c52b6c5046c4dd6c4b66c48f6c4686c4416,
        0xc41a6c3f46c3cd6c3a76c3806c35a6c3346c30e6c2e86c2c36c29d6c2786c252,
        0x6c22d6c2086c1e36c1be6c1996c1746c14f6c12b6c1066c0e26c0bd6c0996c07,
        0x56c0516c02d6c0096bfe66bfc26bf9f6bf7b6bf586bf356bf126beef6becc6be,
        0xa96be866be636be416be1e6bdfc6bdda6bdb86bd966bd746bd526bd306bd0e6b,
        0xced6bccb6bcaa6bc886bc676bc466bc256bc046bbe36bbc26bba26bb816bb616,
        0xbb406bb206bb006badf6babf6ba9f6ba7f6ba606ba406ba206ba016b9e16b9c2,
        0x6b9a26b9836b9646b9456b9266b9076b8e86b8ca6b8ab6b88d6b86e6b8506b83,
        0x16b8136b7f56b7d76b7b96b79b6b77d6b7606b7426b7246b7076b6e96b6cc6b6,
        0xaf6b6926b6756b6586b63b6b61e6b6016b5e46b5c86b5ab6b58f6b5726b5566b,
        0x53a6b51e6b5026b4e66b4ca6b4ae6b4926b4766b45b6b43f6b4246b4086b3ed6,
        0xb3d26b3b76b39b6b3806b3656b34b6b3306b3156b2fa6b2e06b2c56b2ab6b290,
        0x6b2766b25c6b2426b2286b20e6b1f46b1da6b1c06b1a66b18d6b1736b15a6b14,
        0x06b1276b10e6b0f46b0db6b0c26b0a96b0906b0776b05e6b0466b02d6b0146af,
        0xfc6afe36afcb6afb36af9a6af826af6a6af526af3a6af226af0a6aef26aedb6a,
        0xec36aeab6ae946ae7d6ae656ae4e6ae376ae1f6ae086adf16adda6adc36adac6,
        0xad966ad7f6ad686ad526ad3b6ad256ad0e6acf86ace26accb6acb56ac9f6ac89,
        0x6ac736ac5d6ac476ac326ac1c6ac066abf16abdb6abc66abb06ab9b6ab866ab7,
        0x06ab5b6ab466ab316ab1c6ab076aaf36aade6aac96aab46aaa06aa8b6aa776aa,
        0x626aa4e6aa3a6aa266aa116a9fd6a9e96a9d56a9c16a9ae6a99a6a9866a9726a,
        0x95f6a94b6a9386a9246a9116a8fe6a8ea6a8d76a8c46a8b16a89e6a88b6a8786,
        0xa8656a8536a8406a82d6a81b6a8086a7f66a7e36a7d16a7be6a7ac6a79a6a788,
        0x6a7766a7646a7526a7406a72e6a71c6a70b6a6f96a6e76a6d66a6c46a6b36a6a,
        0x16a6906a67f6a66e6a65c6a64b6a63a6a6296a6186a6086a5f76a5e66a5d56a5,
        0xc56a5b46a5a46a5936a5836a5726a5626a5526a5426a5316a5216a5116a5016a,
        0x4f16a4e26a4d26a4c26a4b26a4a36a4936a4846a4746a4656a4566a4466a4376,
        0xa4286a4196a40a6a3fb6a3ec6a3dd6a3ce6a3bf6a3b06a3a26a3936a3846a376,
        0x6a3676a3596a34b6a33c6a32e6a3206a3126a3046a2f66a2e86a2da6a2cc6a2b,
        0xe6a2b06a2a36a2956a2886a27a6a26d6a25f6a2526a2446a2376a22a6a21d6a2,
        0x106a2036a1f66a1e96a1dc6a1cf6a1c26a1b66a1a96a19c6a1906a1836a1776a,
        0x16a6a15e6a1526a1466a1396a12d6a1216a1156a1096a0fd6a0f16a0e66a0da6,
        0xa0ce6a0c36a0b76a0ab6a0a06a0956a0896a07e6a0736a0676a05c6a0516a046,
        0x6a03b6a0306a0256a01b6a0106a00569ffa69ff069fe569fdb69fd069fc669fb,
        0xc69fb169fa769f9d69f9369f8969f7f69f7569f6b69f6169f5769f4d69f4469f,
        0x3a69f3069f2769f1d69f1469f0b69f0169ef869eef69ee669edd69ed469ecb69,
        0xec269eb969eb069ea769e9e69e9669e8d69e8569e7c69e7469e6b69e6369e5b6,
        0x9e5269e4a69e4269e3a69e3269e2a69e2269e1a69e1269e0b69e0369dfb69df4,
        0x69dec69de569ddd69dd669dcf69dc869dc069db969db269dab69da469d9d69d9,
        0x669d9069d8969d8269d7b69d7569d6e69d6869d6169d5b69d5569d4f69d4869d,
        0x4269d3c69d3669d3069d2a69d2469d1f69d1969d1369d0d69d0869d0269cfd69,
        0xcf769cf269ced69ce869ce269cdd69cd869cd369cce69cc969cc469cc069cbb6,
        0x9cb669cb269cad69ca969ca469ca069c9b69c9769c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7369c7069c6c69c6869c6569c6169c5e69c5b69c5769c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfd76bf176bd976bb576b8676b4b76b0576ab476a59769f3769847690b7688,
        0x9767ff7676c766d17663076588764d9764257636b762ac761e9761227605675f,
        0x8775eb575de175d0a75c3075b5575a787599a758bb757db756fa756197553875,
        0x4567537575293751b1750d174ff074f1174e3174d5374c7674b9974abd749e37,
        0x4909748317475a74684745af744db7440974338742697419b740ce7400273f38,
        0x73e7073da873ce273c1e73b5b73a99739d97391a7385c737a0736e57362c7357,
        0x4734bd7340873354732a1731f0731407309172fe472f3872e8d72de372d3b72c,
        0x9372bed72b4972aa572a0272961728c17282272784726e87264c725b27251872,
        0x480723e972352722bd7222972196721047207371fe371f5371ec571e3871dac7,
        0x1d2071c9671c0c71b8471afc71a75719ef7196a718e671862717df7175e716dd,
        0x7165c715dd7155f714e171464713e77136c712f171277711fe711857110d7109,
        0x67102070faa70f3570ec170e4d70dda70d6870cf670c8570c1470ba570b3570a,
        0xc770a59709ec7097f70913708a77083c707d270768706ff706967062e705c770,
        0x560704f9704937042e703c970365703017029e7023b701d97017770115700b57,
        0x00546fff46ff956ff366fed86fe7a6fe1c6fdbf6fd636fd066fcab6fc4f6fbf5,
        0x6fb9a6fb406fae76fa8e6fa356f9dd6f9856f92d6f8d66f87f6f8296f7d36f77,
        0xe6f7296f6d46f6806f62c6f5d86f5856f5326f4e06f48d6f43c6f3ea6f3996f3,
        0x496f2f86f2a86f2596f2096f1ba6f16c6f11e6f0d06f0826f0356efe86ef9b6e,
        0xf4f6ef036eeb76ee6c6ee216edd66ed8b6ed416ecf76ecae6ec656ec1c6ebd36,
        0xeb8a6eb426eafb6eab36ea6c6ea256e9de6e9986e9526e90c6e8c66e8816e83c,
        0x6e7f76e7b36e76e6e72a6e6e76e6a36e6606e61d6e5da6e5986e5566e5146e4d,
        0x26e4916e44f6e40e6e3ce6e38d6e34d6e30d6e2cd6e28e6e24e6e20f6e1d06e1,
        0x926e1536e1156e0d76e0996e05c6e01e6dfe16dfa56df686df2b6deef6deb36d,
        0xe776de3c6de006ddc56dd8a6dd4f6dd156dcdb6dca06dc666dc2d6dbf36dbba6,
        0xdb806db476db0f6dad66da9e6da656da2d6d9f66d9be6d9866d94f6d9186d8e1,
        0x6d8aa6d8746d83d6d8076d7d16d79b6d7666d7306d6fb6d6c66d6916d65c6d62,
        0x76d5f36d5bf6d58a6d5566d5236d4ef6d4bc6d4886d4556d4226d3ef6d3bd6d3,
        0x8a6d3586d3266d2f46d2c26d2906d25f6d22d6d1fc6d1cb6d19a6d1696d1396d,
        0x1086d0d86d0a86d0786d0486d0186cfe86cfb96cf8a6cf5b6cf2c6cefd6cece6,
        0xce9f6ce716ce436ce146cde66cdb96cd8b6cd5d6cd306cd026ccd56cca86cc7b,
        0x6cc4e6cc226cbf56cbc96cb9d6cb706cb446cb196caed6cac16ca966ca6a6ca3,
        0xf6ca146c9e96c9be6c9936c9696c93e6c9146c8ea6c8c06c8966c86c6c8426c8,
        0x186c7ef6c7c66c79c6c7736c74a6c7216c6f86c6d06c6a76c67f6c6566c62e6c,
        0x6066c5de6c5b66c58e6c5676c53f6c5186c4f06c4c96c4a26c47b6c4546c42e6,
        0xc4076c3e06c3ba6c3946c36d6c3476c3216c2fb6c2d66c2b06c28a6c2656c23f,
        0x6c21a6c1f56c1d06c1ab6c1866c1616c13d6c1186c0f46c0cf6c0ab6c0876c06,
        0x36c03f6c01b6bff86bfd46bfb06bf8d6bf6a6bf466bf236bf006bedd6beba6be,
        0x976be756be526be306be0d6bdeb6bdc96bda76bd856bd636bd416bd1f6bcfe6b,
        0xcdc6bcba6bc996bc786bc576bc366bc156bbf46bbd36bbb26bb916bb716bb506,
        0xbb306bb106baef6bacf6baaf6ba8f6ba6f6ba506ba306ba106b9f16b9d16b9b2,
        0x6b9936b9746b9556b9366b9176b8f86b8d96b8ba6b89c6b87d6b85f6b8416b82,
        0x26b8046b7e66b7c86b7aa6b78c6b76e6b7516b7336b7166b6f86b6db6b6be6b6,
        0xa06b6836b6666b6496b62c6b60f6b5f36b5d66b5b96b59d6b5816b5646b5486b,
        0x52c6b5106b4f46b4d86b4bc6b4a06b4846b4696b44d6b4316b4166b3fb6b3df6,
        0xb3c46b3a96b38e6b3736b3586b33d6b3226b3086b2ed6b2d36b2b86b29e6b283,
        0x6b2696b24f6b2356b21b6b2016b1e76b1cd6b1b36b19a6b1806b1666b14d6b13,
        0x46b11a6b1016b0e86b0cf6b0b66b09d6b0846b06b6b0526b0396b0216b0086af,
        0xf06afd76afbf6afa76af8e6af766af5e6af466af2e6af166aefe6aee76aecf6a,
        0xeb76aea06ae886ae716ae596ae426ae2b6ae146adfd6ade66adcf6adb86ada16,
        0xad8a6ad736ad5d6ad466ad306ad196ad036aced6acd66acc06acaa6ac946ac7e,
        0x6ac686ac526ac3c6ac276ac116abfb6abe66abd06abbb6aba66ab906ab7b6ab6,
        0x66ab516ab3c6ab276ab126aafd6aae86aad36aabf6aaaa6aa966aa816aa6d6aa,
        0x586aa446aa306aa1c6aa076a9f36a9df6a9cb6a9b86a9a46a9906a97c6a9696a,
        0x9556a9416a92e6a91b6a9076a8f46a8e16a8ce6a8bb6a8a76a8946a8826a86f6,
        0xa85c6a8496a8366a8246a8116a7ff6a7ec6a7da6a7c86a7b56a7a36a7916a77f,
        0x6a76d6a75b6a7496a7376a7256a7136a7026a6f06a6de6a6cd6a6bb6a6aa6a69,
        0x96a6876a6766a6656a6546a6436a6326a6216a6106a5ff6a5ee6a5de6a5cd6a5,
        0xbc6a5ac6a59b6a58b6a57a6a56a6a55a6a54a6a53a6a5296a5196a5096a4f96a,
        0x4ea6a4da6a4ca6a4ba6a4ab6a49b6a48b6a47c6a46d6a45d6a44e6a43f6a42f6,
        0xa4206a4116a4026a3f36a3e46a3d56a3c66a3b86a3a96a39a6a38c6a37d6a36f,
        0x6a3606a3526a3446a3356a3276a3196a30b6a2fd6a2ef6a2e16a2d36a2c56a2b,
        0x76a2aa6a29c6a28e6a2816a2736a2666a2586a24b6a23e6a2316a2236a2166a2,
        0x096a1fc6a1ef6a1e26a1d56a1c96a1bc6a1af6a1a36a1966a1896a17d6a1716a,
        0x1646a1586a14c6a13f6a1336a1276a11b6a10f6a1036a0f76a0ec6a0e06a0d46,
        0xa0c86a0bd6a0b16a0a66a09a6a08f6a0846a0786a06d6a0626a0576a04c6a041,
        0x6a0366a02b6a0206a0156a00a6a00069ff569fea69fe069fd569fcb69fc169fb,
        0x669fac69fa269f9869f8e69f8469f7a69f7069f6669f5c69f5269f4869f3f69f,
        0x3569f2c69f2269f1969f0f69f0669efd69ef369eea69ee169ed869ecf69ec669,
        0xebd69eb469eab69ea369e9a69e9169e8969e8069e7869e6f69e6769e5f69e566,
        0x9e4e69e4669e3e69e3669e2e69e2669e1e69e1669e0f69e0769dff69df869df0,
        0x69de969de169dda69dd269dcb69dc469dbd69db669daf69da869da169d9a69d9,
        0x369d8c69d8569d7f69d7869d7269d6b69d6569d5e69d5869d5269d4b69d4569d,
        0x3f69d3969d3369d2d69d2769d2169d1c69d1669d1069d0b69d0569d0069cfa69,
        0xcf569cef69cea69ce569ce069cdb69cd669cd169ccc69cc769cc269cbd69cb96,
        0x9cb469caf69cab69ca669ca269c9e69c9969c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7569c7169c6e69c6a69c6769c6369c6069c5c69c5969c5669c5,
        0x369c4f69c4c69c4969c4669c4469c4169c3e69c3b69c3969c3669c3369c3169c,
        0x2f69c2c69c2a69c2869c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1569c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 187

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
        checkHeight grid (reachTick 135 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 187 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 187 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 187 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 187 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 187 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 187 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P187
