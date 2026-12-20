import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793f9793e4793c07938f7935079305792ac79248791d77915b790d47904,
        0x378fa878f0478e5778da378ce778c2678b5d78a8f789bc788e57880978729786,
        0x47785627847a78391782a5781b9780cb77fdd77eee77dff77d0f77c2077b3177,
        0xa4277954778677777a7768f775a5774bb773d3772ec77207771227704076f5e7,
        0x6e7e76da076cc476be976b0f76a38769617688d767ba766e97661a7654c76480,
        0x763b5762ec762257615f7609b75fd975f1875e5975d9c75ce075c2575b6c75ab,
        0x5759ff7594b75898757e67573675688755db7552f75484753db753347528d751,
        0xe975145750a27500174f6174ec374e2574d8974cee74c5474bbc74b2474a8e74,
        0x9f974964748d274840747af7471f746907460374576744ea7445f743d67434d7,
        0x42c57423e741b874133740af7402c73faa73f2873ea873e2873da973d2b73cae,
        0x73c3273bb773b3c73ac273a49739d073959738e27386c737f6737827370e7369,
        0xb73628735b673545734d573465733f6733887331a732ad73241731d57316a730,
        0xff730957302c72fc372f5b72ef372e8c72e2672dc072d5b72cf672c9272c2e72,
        0xbcb72b6972b0772aa572a44729e47298472925728c67286772809727ac7274f7,
        0x26f3726977263b725e0725867252b724d27247972420723c87237072318722c1,
        0x7226b72214721bf7216972114720c07206c7201871fc571f7271f1f71ecd71e7,
        0xb71e2a71dd971d8871d3871ce871c9871c4971bfa71bac71b5e71b1071ac371a,
        0x7671a29719dd7199171945718f9718ae7186471819717cf717857173c716f371,
        0x6aa7166271619715d17158a71543714fc714b57146e71428713e27139d713587,
        0x1313712ce7128a7124671202711be7117b71138710f5710b2710707102e70fed,
        0x70fab70f6a70f2970ee870ea870e6870e2870de870da870d6970d2a70cec70ca,
        0xd70c6f70c3170bf370bb570b7870b3b70afe70ac270a8570a4970a0d709d1709,
        0x967095a7091f708e5708aa7086f70835707fb707c1707887074e70715706dc70,
        0x6a37066b70632705fa705c27058a705537051b704e4704ad7047670440704097,
        0x03d37039d7036770332702fc702c7702927025d70228701f3701bf7018b70156,
        0x70123700ef700bb7008870055700226ffef6ffbc6ff8a6ff576ff256fef36fec,
        0x16fe8f6fe5e6fe2d6fdfb6fdca6fd996fd696fd386fd086fcd76fca76fc776fc,
        0x486fc186fbe86fbb96fb8a6fb5b6fb2c6fafd6facf6faa06fa726fa446fa166f,
        0x9e86f9ba6f98c6f95f6f9326f9056f8d86f8ab6f87e6f8516f8256f7f96f7cc6,
        0xf7a06f7746f7496f71d6f6f16f6c66f69b6f6706f6456f61a6f5ef6f5c56f59a,
        0x6f5706f5466f51b6f4f26f4c86f49e6f4746f44b6f4226f3f86f3cf6f3a66f37,
        0xd6f3556f32c6f3046f2db6f2b36f28b6f2636f23b6f2136f1ec6f1c46f19d6f1,
        0x756f14e6f1276f1006f0d96f0b36f08c6f0656f03f6f0196eff36efcc6efa76e,
        0xf816ef5b6ef356ef106eeea6eec56eea06ee7b6ee566ee316ee0c6ede76edc36,
        0xed9e6ed7a6ed566ed326ed0e6ecea6ecc66eca26ec7e6ec5b6ec376ec146ebf1,
        0x6ebce6ebab6eb886eb656eb426eb1f6eafd6eada6eab86ea966ea746ea526ea3,
        0x06ea0e6e9ec6e9ca6e9a96e9876e9666e9446e9236e9026e8e16e8c06e89f6e8,
        0x7e6e85e6e83d6e81d6e7fc6e7dc6e7bc6e79c6e77c6e75c6e73c6e71c6e6fc6e,
        0x6dd6e6bd6e69e6e67e6e65f6e6406e6216e6026e5e36e5c46e5a56e5876e5686,
        0xe54a6e52b6e50d6e4ef6e4d16e4b26e4946e4776e4596e43b6e41d6e4006e3e2,
        0x6e3c56e3a76e38a6e36d6e3506e3336e3166e2f96e2dc6e2c06e2a36e2866e26,
        0xa6e24d6e2316e2156e1f96e1dd6e1c16e1a56e1896e16d6e1516e1366e11a6e0,
        0xff6e0e36e0c86e0ad6e0926e0776e05b6e0416e0266e00b6dff06dfd56dfbb6d,
        0xfa06df866df6c6df516df376df1d6df036dee96decf6deb56de9b6de816de686,
        0xde4e6de356de1b6de026dde96ddcf6ddb66dd9d6dd846dd6b6dd526dd396dd21,
        0x6dd086dcef6dcd76dcbe6dca66dc8e6dc756dc5d6dc456dc2d6dc156dbfd6dbe,
        0x56dbcd6dbb66db9e6db866db6f6db576db406db296db116dafa6dae36dacc6da,
        0xb56da9e6da876da706da596da436da2c6da166d9ff6d9e96d9d26d9bc6d9a66d,
        0x98f6d9796d9636d94d6d9376d9216d90c6d8f66d8e06d8cb6d8b56d8a06d88a6,
        0xd8756d85f6d84a6d8356d8206d80b6d7f66d7e16d7cc6d7b76d7a26d78e6d779,
        0x6d7646d7506d73b6d7276d7136d6fe6d6ea6d6d66d6c26d6ae6d69a6d6866d67,
        0x26d65e6d64a6d6376d6236d6106d5fc6d5e96d5d56d5c26d5af6d59b6d5886d5,
        0x756d5626d54f6d53c6d5296d5166d5046d4f16d4de6d4cc6d4b96d4a76d4946d,
        0x4826d46f6d45d6d44b6d4396d4276d4156d4036d3f16d3df6d3cd6d3bb6d3aa6,
        0xd3986d3866d3756d3636d3526d3416d32f6d31e6d30d6d2fc6d2eb6d2da6d2c9,
        0x6d2b86d2a76d2966d2856d2756d2646d2536d2436d2326d2226d2126d2016d1f,
        0x16d1e16d1d16d1c06d1b06d1a06d1906d1816d1716d1616d1516d1416d1326d1,
        0x226d1136d1036d0f46d0e56d0d56d0c66d0b76d0a86d0986d0896d07a6d06c6d,
        0x05d6d04e6d03f6d0306d0226d0136d0046cff66cfe76cfd96cfcb6cfbc6cfae6,
        0xcfa06cf926cf846cf766cf686cf5a6cf4c6cf3e6cf306cf226cf156cf076cef9,
        0x6ceec6cede6ced16cec46ceb66cea96ce9c6ce8f6ce826ce746ce676ce5b6ce4,
        0xe6ce416ce346ce276ce1a6ce0e6ce016cdf56cde86cddc6cdcf6cdc36cdb76cd,
        0xaa6cd9e6cd926cd866cd7a6cd6e6cd626cd566cd4a6cd3e6cd336cd276cd1b6c,
        0xd106cd046ccf96cced6cce26ccd76cccb6ccc06ccb56ccaa6cc9f6cc946cc896,
        0xcc7e6cc736cc686cc5d6cc536cc486cc3d6cc336cc286cc1e6cc136cc096cbff,
        0x6cbf46cbea6cbe06cbd66cbcc6cbc26cbb86cbae6cba46cb9a6cb906cb876cb7,
        0xd6cb736cb6a6cb606cb576cb4d6cb446cb3b6cb316cb286cb1f6cb166cb0d6cb,
        0x046cafb6caf26cae96cae06cad86cacf6cac66cabe6cab56caac6caa46ca9c6c,
        0xa936ca8b6ca836ca7b6ca726ca6a6ca626ca5a6ca526ca4a6ca436ca3b6ca336,
        0xca2b6ca246ca1c6ca156ca0d6ca066c9fe6c9f76c9f06c9e86c9e16c9da6c9d3,
        0x6c9cc6c9c56c9be6c9b76c9b06c9aa6c9a36c99c6c9966c98f6c9886c9826c97,
        0xc6c9756c96f6c9696c9626c95c6c9566c9506c94a6c9446c93e6c9386c9336c9,
        0x2d6c9276c9226c91c6c9176c9116c90c6c9066c9016c8fc6c8f66c8f16c8ec6c,
        0x8e76c8e26c8dd6c8d86c8d36c8cf6c8ca6c8c56c8c16c8bc6c8b86c8b36c8af6,
        0xc8aa6c8a66c8a26c89d6c8996c8956c8916c88d6c8896c8856c8826c87e6c87a,
        0x6c8766c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8406c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fc793ee793d2793a8793707932b792d97927a7920f79199791177908b78ff,
        0x578f5678ead78dfd78d4578c8678bc178af578a25789507887678798786b7785,
        0xd4784ed784057831a7822e781417805377f6477e7577d8677c9777ba877ab977,
        0x9ca778dd777f077704776197752f774467735f7727877194770b076fce76eee7,
        0x6e0f76d3176c5676b7b76aa3769cc768f6768237675176681765b2764e57641a,
        0x7635076288761c2760fd7603a75f7875eb875dfa75d3d75c8275bc875b1075a5,
        0x9759a4758f17583f7578e756df7563175584754d97543075387752e07523b751,
        0x96750f37505274fb174f1274e7474dd774d3b74ca174c0874b7074ad974a4374,
        0x9ae7491b74888747f774767746d774649745bc74530744a47441a74391743097,
        0x4281741fb74176740f17406e73feb73f6973ee873e6873de973d6a73ced73c70,
        0x73bf473b7973aff73a8573a0c739947391d738a773831737bc73748736d47366,
        0x1735ef7357e7350d7349d7342e733bf73351732e3732777320a7319f73134730,
        0xca7306072ff772f8f72f2772ec072e5972df372d8d72d2872cc472c6072bfd72,
        0xb9a72b3872ad672a7572a14729b472954728f57289672838727db7277d727217,
        0x26c5726697260e725b372558724ff724a57244c723f47239b72344722ed72296,
        0x7223f721e9721947213f720ea720967204271fee71f9b71f4871ef671ea471e5,
        0x271e0171db071d6071d1071cc071c7171c2271bd371b8571b3771ae971a9c71a,
        0x4f71a03719b67196b7191f718d4718897183e717f4717aa7176171717716ce71,
        0x6867163d715f5715ae715667151f714d8714927144b71405713c07137a713357,
        0x12f0712ac7126871224711e07119c7115971116710d4710917104f7100d70fcc,
        0x70f8a70f4970f0870ec870e8870e4870e0870dc870d8970d4a70d0b70ccc70c8,
        0xe70c5070c1270bd470b9770b5a70b1d70ae070aa370a6770a2b709ef709b3709,
        0x787093d70902708c77088d7085270818707de707a57076b70732706f9706c070,
        0x6877064f70616705de705a67056f7053770500704c9704927045b70425703ee7,
        0x03b8703827034c70317702e1702ac70277702427020d701d9701a5701707013d,
        0x70109700d5700a27006e7003b700086ffd56ffa36ff706ff3e6ff0c6feda6fea,
        0x86fe776fe456fe146fde36fdb26fd816fd506fd206fcf06fcbf6fc8f6fc5f6fc,
        0x306fc006fbd16fba16fb726fb436fb156fae66fab76fa896fa5b6fa2d6f9ff6f,
        0x9d16f9a36f9766f9486f91b6f8ee6f8c16f8946f8686f83b6f80f6f7e26f7b66,
        0xf78a6f75f6f7336f7076f6dc6f6b06f6856f65a6f62f6f6056f5da6f5af6f585,
        0x6f55b6f5306f5066f4dd6f4b36f4896f4606f4366f40d6f3e46f3bb6f3926f36,
        0x96f3406f3186f2ef6f2c76f29f6f2776f24f6f2276f1ff6f1d86f1b06f1896f1,
        0x626f13b6f1146f0ed6f0c66f09f6f0796f0526f02c6f0066efdf6efb96ef946e,
        0xf6e6ef486ef236eefd6eed86eeb26ee8d6ee686ee436ee1e6edfa6edd56edb16,
        0xed8c6ed686ed446ed206ecfc6ecd86ecb46ec906ec6d6ec496ec266ec026ebdf,
        0x6ebbc6eb996eb766eb536eb316eb0e6eaec6eac96eaa76ea856ea636ea416ea1,
        0xf6e9fd6e9db6e9b96e9986e9766e9556e9346e9136e8f26e8d16e8b06e88f6e8,
        0x6e6e84d6e82d6e80d6e7ec6e7cc6e7ac6e78c6e76c6e74c6e72c6e70c6e6ec6e,
        0x6cd6e6ad6e68e6e66f6e6506e6306e6116e5f26e5d46e5b56e5966e5776e5596,
        0xe53a6e51c6e4fe6e4e06e4c16e4a36e4856e4686e44a6e42c6e40e6e3f16e3d3,
        0x6e3b66e3996e37c6e35e6e3416e3246e3076e2eb6e2ce6e2b16e2956e2786e25,
        0xc6e23f6e2236e2076e1eb6e1cf6e1b36e1976e17b6e15f6e1446e1286e10c6e0,
        0xf16e0d66e0ba6e09f6e0846e0696e04e6e0336e0186dffd6dfe36dfc86dfae6d,
        0xf936df796df5e6df446df2a6df106def66dedc6dec26dea86de8e6de756de5b6,
        0xde416de286de0f6ddf56dddc6ddc36ddaa6dd916dd786dd5f6dd466dd2d6dd14,
        0x6dcfc6dce36dccb6dcb26dc9a6dc816dc696dc516dc396dc216dc096dbf16dbd,
        0x96dbc16dbaa6db926db7b6db636db4c6db346db1d6db066daef6dad76dac06da,
        0xa96da926da7c6da656da4e6da376da216da0a6d9f46d9dd6d9c76d9b16d99b6d,
        0x9846d96e6d9586d9426d92c6d9176d9016d8eb6d8d56d8c06d8aa6d8956d87f6,
        0xd86a6d8556d8406d82a6d8156d8006d7eb6d7d66d7c26d7ad6d7986d7836d76f,
        0x6d75a6d7466d7316d71d6d7096d6f46d6e06d6cc6d6b86d6a46d6906d67c6d66,
        0x86d6546d6416d62d6d6196d6066d5f26d5df6d5cb6d5b86d5a56d5926d57f6d5,
        0x6b6d5586d5456d5336d5206d50d6d4fa6d4e76d4d56d4c26d4b06d49d6d48b6d,
        0x4796d4666d4546d4426d4306d41e6d40c6d3fa6d3e86d3d66d3c46d3b36d3a16,
        0xd38f6d37e6d36c6d35b6d3496d3386d3276d3166d3046d2f36d2e26d2d16d2c0,
        0x6d2af6d29e6d28e6d27d6d26c6d25c6d24b6d23b6d22a6d21a6d2096d1f96d1e,
        0x96d1d96d1c86d1b86d1a86d1986d1886d1796d1696d1596d1496d13a6d12a6d1,
        0x1b6d10b6d0fc6d0ec6d0dd6d0ce6d0be6d0af6d0a06d0916d0826d0736d0646d,
        0x0556d0466d0386d0296d01a6d00c6cffd6cfef6cfe06cfd26cfc46cfb56cfa76,
        0xcf996cf8b6cf7d6cf6f6cf616cf536cf456cf376cf296cf1c6cf0e6cf006cef3,
        0x6cee56ced86ceca6cebd6ceb06cea26ce956ce886ce7b6ce6e6ce616ce546ce4,
        0x76ce3a6ce2e6ce216ce146ce076cdfb6cdee6cde26cdd56cdc96cdbd6cdb06cd,
        0xa46cd986cd8c6cd806cd746cd686cd5c6cd506cd446cd396cd2d6cd216cd166c,
        0xd0a6ccfe6ccf36cce86ccdc6ccd16ccc66ccba6ccaf6cca46cc996cc8e6cc836,
        0xcc786cc6d6cc636cc586cc4d6cc436cc386cc2d6cc236cc186cc0e6cc046cbf9,
        0x6cbef6cbe56cbdb6cbd16cbc76cbbd6cbb36cba96cb9f6cb956cb8b6cb826cb7,
        0x86cb6e6cb656cb5b6cb526cb496cb3f6cb366cb2d6cb246cb1a6cb116cb086ca,
        0xff6caf66caee6cae56cadc6cad36caca6cac26cab96cab16caa86caa06ca976c,
        0xa8f6ca876ca7f6ca766ca6e6ca666ca5e6ca566ca4e6ca466ca3f6ca376ca2f6,
        0xca276ca206ca186ca116ca096ca026c9fb6c9f36c9ec6c9e56c9de6c9d76c9cf,
        0x6c9c86c9c16c9bb6c9b46c9ad6c9a66c9a06c9996c9926c98c6c9856c97f6c97,
        0x86c9726c96c6c9666c95f6c9596c9536c94d6c9476c9416c93b6c9366c9306c9,
        0x2a6c9246c91f6c9196c9146c90e6c9096c9046c8fe6c8f96c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cc6c8c86c8c36c8be6c8ba6c8b56c8b16c8ac6,
        0xc8a86c8a46c8a06c89b6c8976c8936c88f6c88b6c8876c8836c8806c87c6c878,
        0x6c8756c8716c86d6c86a6c8676c8636c8606c85d6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8456c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 197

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
        checkHeight grid (reachTick 146 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 197 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 197 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 197 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 197 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 197 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 197 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P197
