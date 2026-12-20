import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3f87a3e17a3b97a3837a33d7a2eb7a2887a2197a19d7a1157a08079fe,
        0x279f3979e8679dca79d0679c3b79b6a79a92799b4798d1797eb7970179612795,
        0x227942f7933a792437914b7905278f5978e5f78d6578c6c78b7278a797898178,
        0x889787937869e785aa784b7783c6782d6781e7780fa7800f77f2677e3e77d587,
        0x7c7477b9177ab1779d2778f57781a777407766977594774c0773ee7731e77250,
        0x77184770b976ff076f2976e6476da076cde76c1e76b6076aa3769e87692e7687,
        0x6767c07670b76658765a6764f6764487639b762ef762457619c760f47604e75f,
        0xaa75f0675e6475dc475d2475c8675be975b4e75ab375a1a75982758ec7585675,
        0x7c27572e7569c7560b7557b754ec7545e753d275346752bb75232751a9751217,
        0x509b7501574f9074f0c74e8974e0774d8674d0674c8674c0874b8a74b0e74a92,
        0x74a167499c74923748aa74832747bb74745746cf7465a745e674573745007448,
        0xe7441d743ad7433d742ce7425f741f27418574118740ac7404173fd773f6d73f,
        0x0473e9b73e3373dcc73d6573cff73c9973c3473bcf73b6b73b0873aa573a4373,
        0x9e1739807391f738bf7386073801737a273744736e6736897362d735d1735757,
        0x351a734bf734657340b733b27335973301732a973252731fb731a47314e730f8,
        0x730a37304e72ff972fa572f5272efe72eac72e5972e0772db572d6472d1372cc,
        0x372c7372c2372bd472b8572b3672ae872a9a72a4c729ff729b27296672919728,
        0xce7288272837727ec727a2727577270e726c47267b72632725ea725a17255972,
        0x512724cb724847243d723f6723b07236b72325722e07229b7225672212721ce7,
        0x218a7214672103720c07207e7203b71ff971fb771f7671f3471ef371eb271e72,
        0x71e3171df171db171d7271d3371cf371cb571c7671c3871bfa71bbc71b7e71b4,
        0x171b0471ac771a8a71a4e71a11719d57199a7195e71923718e8718ad71872718,
        0x38717fd717c37178a7175071717716dd716a47166c71633715fb715c37158b71,
        0x5537151b714e4714ad714767143f71409713d27139c7136671330712fb712c57,
        0x12907125b71226711f1711bd711897115471120710ed710b971086710527101f,
        0x70fec70fba70f8770f5570f2270ef070ebe70e8d70e5b70e2a70df970dc770d9,
        0x770d6670d3570d0570cd570ca470c7470c4570c1570be670bb670b8770b5870b,
        0x2970afa70acc70a9d70a6f70a4170a13709e5709b77098a7095c7092f7090270,
        0x8d5708a87087c7084f70823707f6707ca7079e70772707477071b706f0706c47,
        0x06997066e7064370618705ee705c3705997056f705447051a704f0704c77049d,
        0x704747044a70421703f8703cf703a67037d703557032c70304702db702b37028,
        0xb702637023c70214701ec701c57019e701767014f7012870102700db700b4700,
        0x8e70067700417001b6fff56ffcf6ffa96ff836ff5e6ff386ff136feed6fec86f,
        0xea36fe7e6fe596fe356fe106fdeb6fdc76fda36fd7e6fd5a6fd366fd126fcee6,
        0xfccb6fca76fc846fc606fc3d6fc1a6fbf76fbd46fbb16fb8e6fb6b6fb496fb26,
        0x6fb046fae16fabf6fa9d6fa7b6fa596fa376fa156f9f46f9d26f9b16f98f6f96,
        0xe6f94d6f92c6f90b6f8ea6f8c96f8a86f8886f8676f8476f8276f8066f7e66f7,
        0xc66f7a66f7866f7666f7476f7276f7076f6e86f6c96f6a96f68a6f66b6f64c6f,
        0x62d6f60e6f5ef6f5d16f5b26f5946f5756f5576f5396f51a6f4fc6f4de6f4c06,
        0xf4a26f4856f4676f4496f42c6f40e6f3f16f3d46f3b76f3996f37c6f3606f343,
        0x6f3266f3096f2ec6f2d06f2b36f2976f27b6f25e6f2426f2266f20a6f1ee6f1d,
        0x26f1b76f19b6f17f6f1646f1486f12d6f1116f0f66f0db6f0c06f0a56f08a6f0,
        0x6f6f0546f0396f01f6f0046efea6efcf6efb56ef9b6ef806ef666ef4c6ef326e,
        0xf186eefe6eee56eecb6eeb16ee986ee7e6ee656ee4b6ee326ee196ee006ede66,
        0xedcd6edb46ed9c6ed836ed6a6ed516ed396ed206ed086ecef6ecd76ecbf6eca6,
        0x6ec8e6ec766ec5e6ec466ec2e6ec176ebff6ebe76ebd06ebb86eba16eb896eb7,
        0x26eb5a6eb436eb2c6eb156eafe6eae76ead06eab96eaa36ea8c6ea756ea5f6ea,
        0x486ea326ea1b6ea056e9ef6e9d96e9c26e9ac6e9966e9806e96a6e9556e93f6e,
        0x9296e9146e8fe6e8e96e8d36e8be6e8a86e8936e87e6e8696e8546e83f6e82a6,
        0xe8156e8006e7eb6e7d66e7c26e7ad6e7996e7846e7706e75b6e7476e7336e71f,
        0x6e70a6e6f66e6e26e6ce6e6bb6e6a76e6936e67f6e66c6e6586e6446e6316e61,
        0xd6e60a6e5f76e5e46e5d06e5bd6e5aa6e5976e5846e5716e55e6e54c6e5396e5,
        0x266e5146e5016e4ee6e4dc6e4ca6e4b76e4a56e4936e4806e46e6e45c6e44a6e,
        0x4386e4266e4156e4036e3f16e3df6e3ce6e3bc6e3ab6e3996e3886e3766e3656,
        0xe3546e3436e3326e3206e30f6e2fe6e2ee6e2dd6e2cc6e2bb6e2aa6e29a6e289,
        0x6e2796e2686e2586e2476e2376e2276e2176e2066e1f66e1e66e1d66e1c66e1b,
        0x66e1a66e1976e1876e1776e1686e1586e1486e1396e12a6e11a6e10b6e0fc6e0,
        0xec6e0dd6e0ce6e0bf6e0b06e0a16e0926e0836e0746e0666e0576e0486e03a6e,
        0x02b6e01d6e00e6e0006dff26dfe36dfd56dfc76dfb96dfab6df9d6df8f6df816,
        0xdf736df656df576df496df3c6df2e6df216df136df066def86deeb6dedd6ded0,
        0x6dec36deb66dea96de9c6de8f6de826de756de686de5b6de4e6de426de356de2,
        0x86de1c6de0f6de036ddf66ddea6ddde6ddd16ddc56ddb96ddad6dda16dd956dd,
        0x896dd7d6dd716dd656dd596dd4e6dd426dd366dd2b6dd1f6dd146dd086dcfd6d,
        0xcf26dce66dcdb6dcd06dcc56dcba6dcaf6dca46dc996dc8e6dc836dc786dc6e6,
        0xdc636dc586dc4e6dc436dc396dc2e6dc246dc1a6dc0f6dc056dbfb6dbf16dbe7,
        0x6dbdd6dbd36dbc96dbbf6dbb56dbab6dba26db986db8e6db856db7b6db726db6,
        0x86db5f6db556db4c6db436db3a6db306db276db1e6db156db0c6db036dafb6da,
        0xf26dae96dae06dad86dacf6dac76dabe6dab66daad6daa56da9d6da946da8c6d,
        0xa846da7c6da746da6c6da646da5c6da546da4c6da446da3d6da356da2d6da266,
        0xda1e6da176da0f6da086da016d9fa6d9f26d9eb6d9e46d9dd6d9d66d9cf6d9c8,
        0x6d9c16d9ba6d9b46d9ad6d9a66d9a06d9996d9936d98c6d9866d97f6d9796d97,
        0x36d96d6d9666d9606d95a6d9546d94e6d9486d9426d93d6d9376d9316d92c6d9,
        0x266d9206d91b6d9156d9106d90b6d9056d9006d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d36d8cf6d8ca6d8c56d8c16d8bc6d8b86d8b36d8af6d8ab6,
        0xd8a66d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3fc7a3ec7a3cd7a39e7a3607a3147a2b97a2517a1db7a1597a0ca7a03179f8,
        0xd79edf79e2779d6879ca079bd279afd79a22799427985e797757968979599794,
        0xa8793b4792be791c6790ce78fd478edb78de178ce778bee78af4789fc7890478,
        0x80d78718786237852f7843d7834d7825d781707808477f9a77eb177dca77ce57,
        0x7c0277b2077a417796377887777ac776d4775fe775297745777386772b7771e9,
        0x7711e7705476f8c76ec676e0176d3f76c7e76bbe76b0176a457698b768d27681,
        0xb76765766b1765ff7654e7649f763f17634476299761f076148760a175ffb75f,
        0x5875eb575e1475d7475cd575c3775b9b75b0075a67759ce75937758a07580b75,
        0x778756e575653755c375533754a5754187538c7530075276751ed75165750de7,
        0x505774fd274f4e74eca74e4874dc674d4674cc674c4774bc974b4c74acf74a54,
        0x749d97495f748e67486e747f6747807470a7469574620745ac74539744c77445,
        0x6743e574375743057429674228741bb7414e740e2740777400c73fa273f3873e,
        0xcf73e6773dff73d9873d3273ccc73c6673c0173b9d73b3a73ad673a7473a1273,
        0x9b073950738ef7388f73830737d17377373715736b87365b735ff735a3735477,
        0x34ec7349273438733df733867332d732d57327d73226731cf7317973123730cd,
        0x730787302472fcf72f7b72f2872ed572e8272e3072dde72d8d72d3c72ceb72c9,
        0xb72c4b72bfb72bac72b5d72b0f72ac172a7372a25729d87298c7293f728f3728,
        0xa87285c72811727c77277d72733726e9726a0726577260e725c57257d7253672,
        0x4ee724a7724607241a723d37238d7234872302722bd7227972234721f0721ac7,
        0x216872125720e27209f7205c7201a71fd871f9671f5571f1471ed371e9271e51,
        0x71e1171dd171d9271d5271d1371cd471c9571c5771c1971bdb71b9d71b5f71b2,
        0x271ae571aa871a6c71a2f719f3719b77197c7194071905718ca7188f71855718,
        0x1a717e0717a67176d71733716fa716c1716887164f71617715df715a77156f71,
        0x53771500714c8714917145b71424713ed713b7713817134b71316712e0712ab7,
        0x1275712417120c711d7711a37116f7113a71107710d37109f7106c7103971006,
        0x70fd370fa070f6e70f3c70f0970ed770ea670e7470e4270e1170de070daf70d7,
        0xe70d4d70d1d70ced70cbc70c8c70c5d70c2d70bfd70bce70b9f70b6f70b4070b,
        0x1270ae370ab570a8670a5870a2a709fc709ce709a1709737094670919708ec70,
        0x8bf7089270865708397080c707e0707b4707887075c7073170705706da706af7,
        0x0684706597062e70603705d8705ae70584705597052f70505704dc704b270488,
        0x7045f704367040c703e3703ba70392703697034070318702f0702c77029f7027,
        0x77024f7022870200701d9701b17018a701637013c70115700ee700c7700a1700,
        0x7a700547002e700086ffe26ffbc6ff966ff706ff4b6ff256ff006fedb6feb66f,
        0xe916fe6c6fe476fe226fdfe6fdd96fdb56fd906fd6c6fd486fd246fd006fcdd6,
        0xfcb96fc956fc726fc4f6fc2b6fc086fbe56fbc26fb9f6fb7c6fb5a6fb376fb15,
        0x6faf26fad06faae6fa8c6fa6a6fa486fa266fa056f9e36f9c16f9a06f97f6f95,
        0xe6f93c6f91b6f8fa6f8da6f8b96f8986f8786f8576f8376f8166f7f66f7d66f7,
        0xb66f7966f7766f7566f7376f7176f6f86f6d86f6b96f69a6f67a6f65b6f63c6f,
        0x61e6f5ff6f5e06f5c16f5a36f5846f5666f5486f5296f50b6f4ed6f4cf6f4b16,
        0xf4946f4766f4586f43b6f41d6f4006f3e26f3c56f3a86f38b6f36e6f3516f334,
        0x6f3176f2fb6f2de6f2c26f2a56f2896f26d6f2506f2346f2186f1fc6f1e06f1c,
        0x46f1a96f18d6f1716f1566f13a6f11f6f1046f0e96f0cd6f0b26f0976f07c6f0,
        0x626f0476f02c6f0126eff76efdc6efc26efa86ef8d6ef736ef596ef3f6ef256e,
        0xf0b6eef16eed86eebe6eea46ee8b6ee716ee586ee3f6ee256ee0c6edf36edda6,
        0xedc16eda86ed8f6ed766ed5e6ed456ed2c6ed146ecfb6ece36eccb6ecb36ec9a,
        0x6ec826ec6a6ec526ec3a6ec226ec0b6ebf36ebdb6ebc46ebac6eb956eb7d6eb6,
        0x66eb4f6eb386eb216eb0a6eaf36eadc6eac56eaae6ea976ea816ea6a6ea536ea,
        0x3d6ea266ea106e9fa6e9e46e9cd6e9b76e9a16e98b6e9756e9606e94a6e9346e,
        0x91e6e9096e8f36e8de6e8c86e8b36e89e6e8886e8736e85e6e8496e8346e81f6,
        0xe80a6e7f66e7e16e7cc6e7b76e7a36e78e6e77a6e7666e7516e73d6e7296e715,
        0x6e7006e6ec6e6d86e6c46e6b16e69d6e6896e6756e6626e64e6e63b6e6276e61,
        0x46e6006e5ed6e5da6e5c76e5b46e5a16e58e6e57b6e5686e5556e5426e52f6e5,
        0x1d6e50a6e4f86e4e56e4d36e4c06e4ae6e49c6e48a6e4776e4656e4536e4416e,
        0x42f6e41d6e40c6e3fa6e3e86e3d76e3c56e3b36e3a26e3906e37f6e36e6e35d6,
        0xe34b6e33a6e3296e3186e3076e2f66e2e56e2d46e2c46e2b36e2a26e2916e281,
        0x6e2706e2606e2506e23f6e22f6e21f6e20e6e1fe6e1ee6e1de6e1ce6e1be6e1a,
        0xe6e19f6e18f6e17f6e16f6e1606e1506e1416e1316e1226e1136e1036e0f46e0,
        0xe56e0d66e0c76e0b86e0a96e09a6e08b6e07c6e06d6e05e6e0506e0416e0326e,
        0x0246e0156e0076dff96dfea6dfdc6dfce6dfc06dfb26dfa46df966df886df7a6,
        0xdf6c6df5e6df506df436df356df276df1a6df0c6deff6def16dee46ded76deca,
        0x6debc6deaf6dea26de956de886de7b6de6e6de616de556de486de3b6de2f6de2,
        0x26de156de096ddfc6ddf06dde46ddd76ddcb6ddbf6ddb36dda76dd9b6dd8f6dd,
        0x836dd776dd6b6dd5f6dd546dd486dd3c6dd316dd256dd1a6dd0e6dd036dcf76d,
        0xcec6dce16dcd66dcca6dcbf6dcb46dca96dc9e6dc936dc896dc7e6dc736dc686,
        0xdc5e6dc536dc496dc3e6dc346dc296dc1f6dc156dc0a6dc006dbf66dbec6dbe2,
        0x6dbd86dbce6dbc46dbba6dbb06dba66db9d6db936db896db806db766db6d6db6,
        0x36db5a6db516db476db3e6db356db2c6db236db1a6db116db086daff6daf66da,
        0xed6dae56dadc6dad36dacb6dac26daba6dab16daa96daa16da986da906da886d,
        0xa806da786da706da686da606da586da506da486da416da396da316da2a6da226,
        0xda1b6da136da0c6da046d9fd6d9f66d9ef6d9e86d9e06d9d96d9d26d9cc6d9c5,
        0x6d9be6d9b76d9b06d9aa6d9a36d99c6d9966d98f6d9896d9826d97c6d9766d97,
        0x06d9696d9636d95d6d9576d9516d94b6d9456d9406d93a6d9346d92e6d9296d9,
        0x236d91e6d9186d9136d90d6d9086d9036d8fe6d8f86d8f36d8ee6d8e96d8e46d,
        0x8df6d8da6d8d66d8d16d8cc6d8c86d8c36d8be6d8ba6d8b56d8b16d8ad6d8a86,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8806d87d6d8796d875,
        0x6d8726d86e6d86b6d8686d8646d8616d85e6d85a6d8576d8546d8516d84e6d84,
        0xb6d8496d8466d8436d8406d83e6d83b6d8386d8366d8346d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 201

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
        checkHeight grid (reachTick 150 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 201 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 201 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 201 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 201 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P201
