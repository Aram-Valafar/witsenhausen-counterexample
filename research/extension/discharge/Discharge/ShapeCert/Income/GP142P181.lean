import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fe753fa753f2753e7753d9753c8753b47539d7538475367753477532,
        0x4752ff752d7752ac7527e7524e7521b751e6751ae7517375137750f8750b6750,
        0x727502d74fe574f9b74f4f74f0174eb274e6074e0d74db874d6274d0a74cb074,
        0xc5574bf874b9b74b3b74adb74a7a74a17749b37494e748e9748827481b747b27,
        0x4749746df74674746097459d74530744c374456743e7743797430a7429b7422b,
        0x741bb7414b740da7406a73ff973f8873f1673ea573e3473dc273d5073cdf73c6,
        0xd73bfb73b8a73b1873aa773a35739c473953738e273871738007378f7371f736,
        0xae7363e735ce7355f734ef7348073411733a273333732c573257731e97317c73,
        0x10f730a27303672fc972f5e72ef272e8772e1c72db172d4772cdd72c7372c0a7,
        0x2ba172b3972ad172a6972a017299a72933728cd72867728017279c72737726d2,
        0x7266e7260a725a772544724e17247f7241d723bb7235a722f97229872238721d,
        0x8721797211a720bb7205c71fff71fa171f4471ee771e8a71e2e71dd271d7771d,
        0x1b71cc171c6671c0c71bb271b5971b0071aa771a4f719f77199f71948718f171,
        0x89b71844717ee7179971743716ef7169a71646715f27159e7154b714f8714a57,
        0x145371401713af7135e7130d712bc7126b7121b711cb7117c7112d710de7108f,
        0x7104170ff370fa570f5870f0b70ebe70e7170e2570dd970d8d70d4270cf770ca,
        0xc70c6170c1770bcd70b8370b3a70af170aa870a5f70a17709cf709877093f708,
        0xf8708b17086a70824707de70797707527070c706c7706827063d705f9705b570,
        0x5717052d704e9704a67046370420703de7039b7035970317702d670294702537,
        0x0212701d2701917015170111700d17009170052700136ffd46ff956ff576ff19,
        0x6feda6fe9d6fe5f6fe226fde46fda76fd6b6fd2e6fcf26fcb56fc796fc3e6fc0,
        0x26fbc76fb8c6fb516fb166fadb6faa16fa676fa2d6f9f36f9b96f9806f9466f9,
        0x0d6f8d56f89c6f8636f82b6f7f36f7bb6f7836f74c6f7146f6dd6f6a66f66f6f,
        0x6386f6026f5cc6f5956f55f6f52a6f4f46f4bf6f4896f4546f41f6f3ea6f3b66,
        0xf3816f34d6f3196f2e56f2b16f27d6f24a6f2176f1e36f1b06f17e6f14b6f118,
        0x6f0e66f0b46f0826f0506f01e6efec6efbb6ef8a6ef586ef276eef76eec66ee9,
        0x56ee656ee356ee056edd56eda56ed756ed456ed166ece76ecb86ec896ec5a6ec,
        0x2b6ebfd6ebce6eba06eb726eb446eb166eae86eabb6ea8d6ea606ea336ea066e,
        0x9d96e9ac6e97f6e9536e9266e8fa6e8ce6e8a26e8766e84a6e81f6e7f36e7c86,
        0xe79c6e7716e7466e71b6e6f16e6c66e69b6e6716e6476e61d6e5f36e5c96e59f,
        0x6e5756e54c6e5226e4f96e4d06e4a76e47e6e4556e42c6e4046e3db6e3b36e38,
        0xa6e3626e33a6e3126e2ea6e2c36e29b6e2746e24c6e2256e1fe6e1d76e1b06e1,
        0x896e1626e13c6e1156e0ef6e0c86e0a26e07c6e0566e0306e00b6dfe56dfbf6d,
        0xf9a6df746df4f6df2a6df056dee06debb6de976de726de4d6de296de056dde06,
        0xddbc6dd986dd746dd506dd2d6dd096dce56dcc26dc9f6dc7b6dc586dc356dc12,
        0x6dbef6dbcc6dbaa6db876db656db426db206dafe6dadb6dab96da976da766da5,
        0x46da326da116d9ef6d9ce6d9ac6d98b6d96a6d9496d9286d9076d8e66d8c66d8,
        0xa56d8856d8646d8446d8236d8036d7e36d7c36d7a36d7836d7646d7446d7246d,
        0x7056d6e66d6c66d6a76d6886d6696d64a6d62b6d60c6d5ed6d5cf6d5b06d5926,
        0xd5736d5556d5376d5186d4fa6d4dc6d4be6d4a16d4836d4656d4476d42a6d40c,
        0x6d3ef6d3d26d3b56d3976d37a6d35d6d3406d3246d3076d2ea6d2ce6d2b16d29,
        0x56d2786d25c6d2406d2246d2076d1eb6d1d06d1b46d1986d17c6d1616d1456d1,
        0x2a6d10e6d0f36d0d86d0bc6d0a16d0866d06b6d0506d0356d01b6d0006cfe56c,
        0xfcb6cfb06cf966cf7c6cf616cf476cf2d6cf136cef96cedf6cec56ceac6ce926,
        0xce786ce5f6ce456ce2c6ce126cdf96cde06cdc76cdae6cd956cd7c6cd636cd4a,
        0x6cd316cd196cd006cce76cccf6ccb76cc9e6cc866cc6e6cc566cc3e6cc266cc0,
        0xe6cbf66cbde6cbc66cbae6cb976cb7f6cb686cb506cb396cb226cb0b6caf36ca,
        0xdc6cac56caae6ca976ca806ca6a6ca536ca3c6ca266ca0f6c9f96c9e26c9cc6c,
        0x9b66c99f6c9896c9736c95d6c9476c9316c91b6c9066c8f06c8da6c8c56c8af6,
        0xc89a6c8846c86f6c8596c8446c82f6c81a6c8056c7f06c7db6c7c66c7b16c79c,
        0x6c7886c7736c75f6c74a6c7366c7216c70d6c6f96c6e46c6d06c6bc6c6a86c69,
        0x46c6806c66c6c6586c6456c6316c61d6c60a6c5f66c5e36c5cf6c5bc6c5a96c5,
        0x956c5826c56f6c55c6c5496c5366c5236c5106c4fe6c4eb6c4d86c4c66c4b36c,
        0x4a16c48e6c47c6c4696c4576c4456c4336c4216c40f6c3fd6c3eb6c3d96c3c76,
        0xc3b56c3a36c3926c3806c36f6c35d6c34c6c33a6c3296c3186c3066c2f56c2e4,
        0x6c2d36c2c26c2b16c2a06c28f6c27f6c26e6c25d6c24d6c23c6c22c6c21b6c20,
        0xb6c1fa6c1ea6c1da6c1ca6c1ba6c1a96c1996c1896c17a6c16a6c15a6c14a6c1,
        0x3a6c12b6c11b6c10c6c0fc6c0ed6c0dd6c0ce6c0bf6c0af6c0a06c0916c0826c,
        0x0736c0646c0556c0466c0386c0296c01a6c00b6bffd6bfee6bfe06bfd16bfc36,
        0xbfb56bfa66bf986bf8a6bf7c6bf6e6bf606bf526bf446bf366bf286bf1a6bf0d,
        0x6beff6bef16bee46bed66bec96bebc6beae6bea16be946be866be796be6c6be5,
        0xf6be526be456be386be2c6be1f6be126be056bdf96bdec6bde06bdd36bdc76bd,
        0xba6bdae6bda26bd966bd896bd7d6bd716bd656bd596bd4d6bd416bd366bd2a6b,
        0xd1e6bd136bd076bcfb6bcf06bce46bcd96bcce6bcc26bcb76bcac6bca16bc966,
        0xbc8b6bc806bc756bc6a6bc5f6bc546bc496bc3f6bc346bc2a6bc1f6bc156bc0a,
        0x6bc006bbf56bbeb6bbe16bbd76bbcd6bbc26bbb86bbae6bba56bb9b6bb916bb8,
        0x76bb7d6bb746bb6a6bb616bb576bb4e6bb446bb3b6bb316bb286bb1f6bb166bb,
        0x0d6bb046bafb6baf26bae96bae06bad76bace6bac66babd6bab46baac6baa36b,
        0xa9b6ba936ba8a6ba826ba7a6ba716ba696ba616ba596ba516ba496ba416ba3a6,
        0xba326ba2a6ba226ba1b6ba136ba0c6ba046b9fd6b9f56b9ee6b9e76b9e06b9d8,
        0x6b9d16b9ca6b9c36b9bc6b9b56b9af6b9a86b9a16b99a6b9946b98d6b9876b98,
        0x06b97a6b9736b96d6b9676b9606b95a6b9546b94e6b9486b9426b93c6b9366b9,
        0x316b92b6b9256b91f6b91a6b9146b90f6b9096b9046b8ff6b8f96b8f46b8ef6b,
        0x8ea6b8e56b8e06b8db6b8d66b8d16b8cc6b8c86b8c36b8be6b8ba6b8b56b8b16,
        0xb8ac6b8a86b8a46b89f6b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8716b86d6b86a6b8666b8636b85f6b85c6b8596b8566b8536b85,
        0x06b84d6b84a6b8476b8446b8416b83f6b83c6b8396b8376b8346b8326b82f6b8,
        0x2d6b82b6b8296b8266b8246b8226b8206b81e6b81d6b81b6b8196b8176b8166b,
        0x8146b8136b8116b8106b80e6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753ff753fc753f6753ed753e0753d1753be753a9753917537575357753367531,
        0x2752eb752c175295752667523475200751ca751907515575117750d775094750,
        0x507500974fc074f7574f2874ed974e8974e3774de374d8d74d3574cdd74c8274,
        0xc2774bc974b6b74b0b74aaa74a48749e5749817491b748b57484e747e67477d7,
        0x4714746a97463e745d374566744fa7448c7441e743b074341742d274263741f3,
        0x7418374112740a27403173fc073f4f73ede73e6c73dfb73d8973d1773ca673c3,
        0x473bc373b5173adf73a6e739fd7398b7391a738a973838737c773757736e6736,
        0x76736067359673527734b773448733d97336b732fc7328e73220731b37314573,
        0x0d87306c72fff72f9372f2872ebc72e5172de672d7c72d1272ca872c3f72bd67,
        0x2b6d72b0572a9d72a35729ce72967729007289a72834727cf7276972705726a0,
        0x7263c725d97257572512724b07244d723ec7238a72329722c87226872208721a,
        0x872149720ea7208c7202d71fd071f7271f1571eb871e5c71e0071da471d4971c,
        0xee71c9371c3971bdf71b8671b2c71ad471a7b71a23719cb719747191d718c671,
        0x86f71819717c37176e71719716c4716707161c715c87157471521714ce7147c7,
        0x142a713d87138671335712e47129471243711f3711a47115471105710b671068,
        0x7101a70fcc70f7e70f3170ee470e9770e4b70dff70db370d6770d1c70cd170c8,
        0x770c3c70bf270ba870b5f70b1570acc70a8370a3b709f3709ab709637091c708,
        0xd57088e7084770801707ba707757072f706ea706a4706607061b705d77059270,
        0x54f7050b704c87048470441703ff703bc7037a70338702f6702b570274702337,
        0x01f2701b17017170131700f1700b170072700326fff36ffb56ff766ff386fef9,
        0x6febc6fe7e6fe406fe036fdc66fd896fd4c6fd106fcd36fc976fc5b6fc206fbe,
        0x46fba96fb6e6fb336faf86fabe6fa846fa4a6fa106f9d66f99c6f9636f92a6f8,
        0xf16f8b86f8806f8476f80f6f7d76f79f6f7676f7306f6f96f6c26f68b6f6546f,
        0x61d6f5e76f5b16f57a6f5456f50f6f4d96f4a46f46f6f43a6f4056f3d06f39b6,
        0xf3676f3336f2ff6f2cb6f2976f2646f2306f1fd6f1ca6f1976f1646f1326f0ff,
        0x6f0cd6f09b6f0696f0376f0056efd46efa26ef716ef406ef0f6eede6eeae6ee7,
        0xd6ee4d6ee1d6edec6edbd6ed8d6ed5d6ed2e6ecfe6eccf6eca06ec716ec436ec,
        0x146ebe56ebb76eb896eb5b6eb2d6eaff6ead16eaa46ea766ea496ea1c6e9ef6e,
        0x9c26e9966e9696e93c6e9106e8e46e8b86e88c6e8606e8346e8096e7dd6e7b26,
        0xe7876e75c6e7316e7066e6db6e6b16e6866e65c6e6326e6086e5de6e5b46e58a,
        0x6e5606e5376e50e6e4e46e4bb6e4926e4696e4416e4186e3ef6e3c76e39e6e37,
        0x66e34e6e3266e2fe6e2d76e2af6e2876e2606e2396e2116e1ea6e1c36e19c6e1,
        0x766e14f6e1286e1026e0dc6e0b56e08f6e0696e0436e01d6dff86dfd26dfad6d,
        0xf876df626df3d6df186def36dece6dea96de846de606de3b6de176ddf26ddce6,
        0xddaa6dd866dd626dd3e6dd1b6dcf76dcd46dcb06dc8d6dc6a6dc476dc246dc01,
        0x6dbde6dbbb6db986db766db536db316db0f6daed6daca6daa86da876da656da4,
        0x36da216da006d9de6d9bd6d99c6d97b6d9596d9386d9186d8f76d8d66d8b56d8,
        0x956d8746d8546d8346d8136d7f36d7d36d7b36d7936d7746d7546d7346d7156d,
        0x6f56d6d66d6b76d6976d6786d6596d63a6d61b6d5fd6d5de6d5bf6d5a16d5826,
        0xd5646d5466d5286d5096d4eb6d4cd6d4af6d4926d4746d4566d4396d41b6d3fe,
        0x6d3e06d3c36d3a66d3896d36c6d34f6d3326d3156d2f86d2dc6d2bf6d2a36d28,
        0x66d26a6d24e6d2326d2156d1f96d1dd6d1c26d1a66d18a6d16e6d1536d1376d1,
        0x1c6d1006d0e56d0ca6d0af6d0946d0796d05e6d0436d0286d00d6cff36cfd86c,
        0xfbe6cfa36cf896cf6f6cf546cf3a6cf206cf066ceec6ced26ceb86ce9f6ce856,
        0xce6b6ce526ce386ce1f6ce066cded6cdd36cdba6cda16cd886cd6f6cd566cd3e,
        0x6cd256cd0c6ccf46ccdb6ccc36ccaa6cc926cc7a6cc626cc4a6cc326cc1a6cc0,
        0x26cbea6cbd26cbba6cba36cb8b6cb746cb5c6cb456cb2d6cb166caff6cae86ca,
        0xd16caba6caa36ca8c6ca756ca5e6ca486ca316ca1a6ca046c9ed6c9d76c9c16c,
        0x9ab6c9946c97e6c9686c9526c93c6c9266c9106c8fb6c8e56c8cf6c8ba6c8a46,
        0xc88f6c8796c8646c84f6c83a6c8256c80f6c7fa6c7e56c7d16c7bc6c7a76c792,
        0x6c77d6c7696c7546c7406c72b6c7176c7036c6ee6c6da6c6c66c6b26c69e6c68,
        0xa6c6766c6626c64f6c63b6c6276c6146c6006c5ec6c5d96c5c66c5b26c59f6c5,
        0x8c6c5796c5666c5536c5406c52d6c51a6c5076c4f46c4e26c4cf6c4bc6c4aa6c,
        0x4976c4856c4736c4606c44e6c43c6c42a6c4186c4066c3f46c3e26c3d06c3be6,
        0xc3ac6c39b6c3896c3776c3666c3546c3436c3326c3206c30f6c2fe6c2ed6c2dc,
        0x6c2cb6c2ba6c2a96c2986c2876c2766c2666c2556c2446c2346c2236c2136c20,
        0x36c1f26c1e26c1d26c1c26c1b16c1a16c1916c1816c1726c1626c1526c1426c1,
        0x336c1236c1136c1046c0f46c0e56c0d66c0c66c0b76c0a86c0996c08a6c07b6c,
        0x06c6c05d6c04e6c03f6c0306c0216c0136c0046bff66bfe76bfd96bfca6bfbc6,
        0xbfad6bf9f6bf916bf836bf756bf676bf596bf4b6bf3d6bf2f6bf216bf146bf06,
        0x6bef86beeb6bedd6bed06bec26beb56bea86be9a6be8d6be806be736be666be5,
        0x96be4c6be3f6be326be256be186be0c6bdff6bdf26bde66bdd96bdcd6bdc16bd,
        0xb46bda86bd9c6bd8f6bd836bd776bd6b6bd5f6bd536bd476bd3c6bd306bd246b,
        0xd186bd0d6bd016bcf66bcea6bcdf6bcd36bcc86bcbd6bcb26bca66bc9b6bc906,
        0xbc856bc7a6bc6f6bc646bc5a6bc4f6bc446bc396bc2f6bc246bc1a6bc0f6bc05,
        0x6bbfb6bbf06bbe66bbdc6bbd26bbc86bbbd6bbb36bbaa6bba06bb966bb8c6bb8,
        0x26bb796bb6f6bb656bb5c6bb526bb496bb3f6bb366bb2d6bb246bb1a6bb116bb,
        0x086baff6baf66baed6bae46badc6bad36baca6bac16bab96bab06baa86ba9f6b,
        0xa976ba8e6ba866ba7e6ba766ba6d6ba656ba5d6ba556ba4d6ba456ba3d6ba366,
        0xba2e6ba266ba1f6ba176ba0f6ba086ba006b9f96b9f26b9ea6b9e36b9dc6b9d5,
        0x6b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99e6b9976b9906b98a6b9836b97,
        0xd6b9766b9706b96a6b9646b95d6b9576b9516b94b6b9456b93f6b9396b9336b9,
        0x2e6b9286b9226b91d6b9176b9126b90c6b9076b9016b8fc6b8f76b8f26b8ec6b,
        0x8e76b8e26b8dd6b8d86b8d46b8cf6b8ca6b8c56b8c16b8bc6b8b76b8b36b8af6,
        0xb8aa6b8a66b8a16b89d6b8996b8956b8916b88d6b8896b8856b8816b87d6b87a,
        0x6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85b6b8576b8546b8516b84,
        0xe6b84b6b8486b8456b8436b8406b83d6b83b6b8386b8356b8336b8316b82e6b8,
        0x2c6b82a6b8286b8256b8236b8216b81f6b81e6b81c6b81a6b8186b8176b8156b,
        0x8136b8126b8116b80f6b80e6b80d6b80b6b80a6b8096b8086b8076b8066b8056,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 181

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
        checkHeight grid (reachTick 142 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 142 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 142 181 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 142 181 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 181 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P181
