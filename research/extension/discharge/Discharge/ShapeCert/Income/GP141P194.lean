import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787f8787e0787b9787827873c786e87868478614785977850d78477783d,
        0x77832b78276781b7780f17802377f4e77e7377d9177cab77bc177ad2779e0778,
        0xea777f3776f9775fd77500774027730377204771047700576f0576e0676d0876,
        0xc0a76b0e76a12769187681e76727766307653b764487635776266761787608b7,
        0x5fa075eb775dd075ceb75c0775b2675a46759687588c757b1756d9756027552e,
        0x7545b7538a752ba751ed751217505774f8f74ec874e0374d4074c7f74bbf74b0,
        0x174a4474989748d07481874762746ad745fa7454874498743e97433c74290741,
        0xe57413c7409473fee73f4973ea573e0273d6173cc173c2273b8573ae973a4e73,
        0x9b37391b73883737ed73757736c3736307359e7350d7347d733ee73360732d37,
        0x3247731bc73133730aa7302272f9b72f1472e8f72e0b72d8872d0572c8372c03,
        0x72b8372b0472a8572a087298b7290f728947281a727a172728726b072639725c,
        0x27254d724d872463723f07237d7230b7229972228721b872149720da7206c71f,
        0xfe71f9171f2571eb971e4e71de471d7a71d1171ca871c4071bd871b7171b0b71,
        0xaa571a40719db7197771914718b17184e717ec7178b7172a716c9716697160a7,
        0x15ab7154c714ee7149171434713d77137b7131f712c4712697120f711b57115c,
        0x71103710aa7105270ffa70fa370f4c70ef670ea070e4a70df570da070d4c70cf,
        0x870ca470c5170bfe70bac70b5a70b0870ab770a6670a15709c57097570926708,
        0xd67088870839707eb7079d7075070703706b67066a7061d705d2705867053b70,
        0x4f0704a67045c70412703c87037f70336702ed702a57025d70215701ce701877,
        0x0140700f9700b37006d700276ffe26ff9d6ff586ff136fecf6fe8b6fe476fe04,
        0x6fdc06fd7d6fd3b6fcf86fcb66fc746fc326fbf16fbb06fb6f6fb2e6faee6faa,
        0xe6fa6e6fa2e6f9ee6f9af6f9706f9316f8f36f8b56f8776f8396f7fb6f7be6f7,
        0x816f7446f7076f6ca6f68e6f6526f6166f5db6f59f6f5646f5296f4ee6f4b46f,
        0x4796f43f6f4056f3cc6f3926f3596f3206f2e76f2ae6f2756f23d6f2056f1cd6,
        0xf1956f15e6f1266f0ef6f0b86f0816f04b6f0146efde6efa86ef726ef3c6ef07,
        0x6eed26ee9c6ee686ee336edfe6edca6ed956ed616ed2d6ecfa6ecc66ec936ec5,
        0xf6ec2c6ebf96ebc76eb946eb626eb2f6eafd6eacb6ea996ea686ea366ea056e9,
        0xd46e9a36e9726e9416e9116e8e16e8b06e8806e8506e8216e7f16e7c26e7926e,
        0x7636e7346e7056e6d76e6a86e67a6e64b6e61d6e5ef6e5c16e5946e5666e5396,
        0xe50b6e4de6e4b16e4846e4586e42b6e3fe6e3d26e3a66e37a6e34e6e3226e2f6,
        0x6e2cb6e29f6e2746e2496e21e6e1f36e1c86e19e6e1736e1496e11f6e0f46e0c,
        0xa6e0a16e0776e04d6e0246dffa6dfd16dfa86df7f6df566df2d6df046dedc6de,
        0xb46de8b6de636de3b6de136ddeb6ddc36dd9c6dd746dd4d6dd266dcfe6dcd76d,
        0xcb06dc8a6dc636dc3c6dc166dbef6dbc96dba36db7d6db576db316db0b6dae66,
        0xdac06da9b6da766da506da2b6da066d9e26d9bd6d9986d9746d94f6d92b6d906,
        0x6d8e26d8be6d89a6d8766d8536d82f6d80b6d7e86d7c56d7a16d77e6d75b6d73,
        0x86d7156d6f36d6d06d6ad6d68b6d6686d6466d6246d6026d5e06d5be6d59c6d5,
        0x7a6d5596d5376d5166d4f56d4d36d4b26d4916d4706d44f6d42e6d40e6d3ed6d,
        0x3cd6d3ac6d38c6d36b6d34b6d32b6d30b6d2eb6d2cb6d2ac6d28c6d26d6d24d6,
        0xd22e6d20e6d1ef6d1d06d1b16d1926d1736d1546d1366d1176d0f86d0da6d0bc,
        0x6d09d6d07f6d0616d0436d0256d0076cfe96cfcc6cfae6cf906cf736cf566cf3,
        0x86cf1b6cefe6cee16cec46cea76ce8a6ce6d6ce516ce346ce186cdfb6cddf6cd,
        0xc26cda66cd8a6cd6e6cd526cd366cd1a6ccff6cce36ccc76ccac6cc906cc756c,
        0xc5a6cc3e6cc236cc086cbed6cbd26cbb76cb9d6cb826cb676cb4d6cb326cb186,
        0xcafd6cae36cac96caaf6ca956ca7b6ca616ca476ca2d6ca146c9fa6c9e06c9c7,
        0x6c9ad6c9946c97b6c9626c9486c92f6c9166c8fd6c8e56c8cc6c8b36c89a6c88,
        0x26c8696c8516c8396c8206c8086c7f06c7d86c7c06c7a86c7906c7786c7606c7,
        0x486c7316c7196c7026c6ea6c6d36c6bc6c6a46c68d6c6766c65f6c6486c6316c,
        0x61a6c6036c5ed6c5d66c5bf6c5a96c5926c57c6c5666c54f6c5396c5236c50d6,
        0xc4f76c4e16c4cb6c4b56c49f6c48a6c4746c45f6c4496c4346c41e6c4096c3f4,
        0x6c3de6c3c96c3b46c39f6c38a6c3756c3606c34c6c3376c3226c30e6c2f96c2e,
        0x56c2d06c2bc6c2a86c2936c27f6c26b6c2576c2436c22f6c21b6c2076c1f46c1,
        0xe06c1cc6c1b96c1a56c1926c17e6c16b6c1586c1446c1316c11e6c10b6c0f86c,
        0x0e56c0d26c0c06c0ad6c09a6c0876c0756c0626c0506c03d6c02b6c0196c0076,
        0xbff46bfe26bfd06bfbe6bfac6bf9a6bf886bf776bf656bf536bf426bf306bf1f,
        0x6bf0d6befc6beea6bed96bec86beb76bea66be956be846be736be626be516be4,
        0x06be306be1f6be0e6bdfe6bded6bddd6bdcc6bdbc6bdac6bd9c6bd8b6bd7b6bd,
        0x6b6bd5b6bd4b6bd3b6bd2c6bd1c6bd0c6bcfc6bced6bcdd6bcce6bcbe6bcaf6b,
        0xca06bc906bc816bc726bc636bc546bc456bc366bc276bc186bc096bbfa6bbec6,
        0xbbdd6bbce6bbc06bbb16bba36bb956bb866bb786bb6a6bb5c6bb4d6bb3f6bb31,
        0x6bb236bb166bb086bafa6baec6bade6bad16bac36bab66baa86ba9b6ba8d6ba8,
        0x06ba736ba666ba596ba4b6ba3e6ba316ba246ba186ba0b6b9fe6b9f16b9e46b9,
        0xd86b9cb6b9bf6b9b26b9a66b9996b98d6b9816b9756b9696b95c6b9506b9446b,
        0x9386b92d6b9216b9156b9096b8fd6b8f26b8e66b8db6b8cf6b8c46b8b86b8ad6,
        0xb8a26b8976b88b6b8806b8756b86a6b85f6b8546b84a6b83f6b8346b8296b81f,
        0x6b8146b80a6b7ff6b7f56b7ea6b7e06b7d66b7cb6b7c16b7b76b7ad6b7a36b79,
        0x96b78f6b7856b77b6b7726b7686b75e6b7556b74b6b7426b7386b72f6b7256b7,
        0x1c6b7136b70a6b7016b6f76b6ee6b6e56b6dc6b6d46b6cb6b6c26b6b96b6b16b,
        0x6a86b69f6b6976b68e6b6866b67e6b6756b66d6b6656b65d6b6556b64d6b6456,
        0xb63d6b6356b62d6b6256b61e6b6166b60e6b6076b5ff6b5f86b5f06b5e96b5e2,
        0x6b5da6b5d36b5cc6b5c56b5be6b5b76b5b06b5a96b5a26b59c6b5956b58e6b58,
        0x86b5816b57b6b5746b56e6b5676b5616b55b6b5556b54e6b5486b5426b53c6b5,
        0x366b5316b52b6b5256b51f6b51a6b5146b50f6b5096b5046b4fe6b4f96b4f46b,
        0x4ee6b4e96b4e46b4df6b4da6b4d56b4d06b4cb6b4c76b4c26b4bd6b4b96b4b46,
        0xb4b06b4ab6b4a76b4a26b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4766b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fc787ec787cc7879d7875f78712786b67864c785d678552784c2784267838,
        0x0782d078216781547808977fb877ee077e0177d1d77c3577b4977a5877964778,
        0x6e777757767a7757e774807738177282771837708376f8476e8576d8676c8876,
        0xb8b76a8f769947689a767a2766ab765b5764c1763ce762de761ee76101760157,
        0x5f2b75e4375d5d75c7875b9675ab5759d6758f97581e757457566d75597754c4,
        0x753f2753217525375186750bb74ff274f2b74e6574da174cdf74c1e74b5f74aa,
        0x2749e67492c74874747bd7470774653745a1744f07444074392742e57423a741,
        0x90740e87404173f9b73ef673e5373db173d1173c7173bd373b3673a9b73a0073,
        0x967738cf73838737a27370d73679735e773555734c573435733a7733197328d7,
        0x320273177730ee7306572fde72f5772ed272e4d72dc972d4672cc472c4372bc2,
        0x72b4372ac472a46729c97294d728d272857727dd72764726ec72674725fd7258,
        0x7725127249d72429723b672344722d272260721f07218072111720a27203571f,
        0xc771f5b71eef71e8371e1971daf71d4571cdc71c7471c0c71ba571b3e71ad871,
        0xa7371a0e719a971945718e27187f7181d717bb7175a716f97169971639715da7,
        0x157b7151d714bf7146271405713a97134d712f1712977123c711e2711887112f,
        0x710d67107e7102670fcf70f7870f2170ecb70e7570e2070dcb70d7670d2270cc,
        0xe70c7b70c2870bd570b8370b3170adf70a8e70a3d709ed7099d7094d708fe708,
        0xaf7086070812707c47077670729706dc7069070643705f7705ac705617051670,
        0x4cb7048170437703ed703a47035a70312702c97028170239701f2701aa701637,
        0x011d700d6700907004a700056ffbf6ff7a6ff366fef16fead6fe696fe256fde2,
        0x6fd9f6fd5c6fd196fcd76fc956fc536fc126fbd06fb8f6fb4e6fb0e6face6fa8,
        0xe6fa4e6fa0e6f9cf6f9906f9516f9126f8d46f8966f8586f81a6f7dc6f79f6f7,
        0x626f7256f6e96f6ac6f6706f6346f5f86f5bd6f5826f5476f50c6f4d16f4976f,
        0x45c6f4226f3e86f3af6f3756f33c6f3036f2ca6f2926f2596f2216f1e96f1b16,
        0xf1796f1426f10b6f0d46f09d6f0666f0306eff96efc36ef8d6ef576ef226eeec,
        0x6eeb76ee826ee4d6ee186ede46edaf6ed7b6ed476ed136ece06ecac6ec796ec4,
        0x66ec136ebe06ebad6eb7b6eb486eb166eae46eab26ea816ea4f6ea1e6e9ed6e9,
        0xbb6e98b6e95a6e9296e8f96e8c86e8986e8686e8396e8096e7d96e7aa6e77b6e,
        0x74c6e71d6e6ee6e6bf6e6916e6626e6346e6066e5d86e5aa6e57d6e54f6e5226,
        0xe4f56e4c86e49b6e46e6e4416e4156e3e86e3bc6e3906e3646e3386e30c6e2e1,
        0x6e2b56e28a6e25f6e2346e2096e1de6e1b36e1886e15e6e1346e1096e0df6e0b,
        0x56e08c6e0626e0386e00f6dfe66dfbc6df936df6a6df426df196def06dec86de,
        0x9f6de776de4f6de276ddff6ddd76ddb06dd886dd616dd396dd126dceb6dcc46d,
        0xc9d6dc766dc506dc296dc036dbdc6dbb66db906db6a6db446db1e6daf96dad36,
        0xdaae6da886da636da3e6da196d9f46d9cf6d9aa6d9866d9616d93d6d9196d8f4,
        0x6d8d06d8ac6d8886d8656d8416d81d6d7fa6d7d66d7b36d7906d76d6d74a6d72,
        0x76d7046d6e16d6bf6d69c6d67a6d6576d6356d6136d5f16d5cf6d5ad6d58b6d5,
        0x6a6d5486d5276d5056d4e46d4c36d4a26d4816d4606d43f6d41e6d3fd6d3dd6d,
        0x3bc6d39c6d37c6d35b6d33b6d31b6d2fb6d2db6d2bc6d29c6d27c6d25d6d23d6,
        0xd21e6d1ff6d1e06d1c06d1a16d1836d1646d1456d1266d1086d0e96d0cb6d0ac,
        0x6d08e6d0706d0526d0346d0166cff86cfda6cfbd6cf9f6cf826cf646cf476cf2,
        0xa6cf0c6ceef6ced26ceb56ce986ce7c6ce5f6ce426ce266ce096cded6cdd16cd,
        0xb46cd986cd7c6cd606cd446cd286cd0c6ccf16ccd56ccb96cc9e6cc836cc676c,
        0xc4c6cc316cc166cbfb6cbe06cbc56cbaa6cb8f6cb756cb5a6cb3f6cb256cb0b6,
        0xcaf06cad66cabc6caa26ca886ca6e6ca546ca3a6ca206ca076c9ed6c9d46c9ba,
        0x6c9a16c9876c96e6c9556c93c6c9236c90a6c8f16c8d86c8bf6c8a76c88e6c87,
        0x66c85d6c8456c82c6c8146c7fc6c7e46c7cc6c7b46c79c6c7846c76c6c7546c7,
        0x3d6c7256c70d6c6f66c6df6c6c76c6b06c6996c6826c66b6c6536c63d6c6266c,
        0x60f6c5f86c5e16c5cb6c5b46c59e6c5876c5716c55b6c5446c52e6c5186c5026,
        0xc4ec6c4d66c4c06c4aa6c4956c47f6c4696c4546c43e6c4296c4146c3fe6c3e9,
        0x6c3d46c3bf6c3aa6c3956c3806c36b6c3566c3416c32d6c3186c3036c2ef6c2d,
        0xa6c2c66c2b26c29d6c2896c2756c2616c24d6c2396c2256c2116c1fd6c1ea6c1,
        0xd66c1c26c1af6c19b6c1886c1756c1616c14e6c13b6c1286c1156c1026c0ef6c,
        0x0dc6c0c96c0b66c0a36c0916c07e6c06c6c0596c0476c0346c0226c0106bffd6,
        0xbfeb6bfd96bfc76bfb56bfa36bf916bf806bf6e6bf5c6bf4b6bf396bf276bf16,
        0x6bf056bef36bee26bed16bebf6beae6be9d6be8c6be7b6be6a6be596be496be3,
        0x86be276be176be066bdf56bde56bdd56bdc46bdb46bda46bd946bd836bd736bd,
        0x636bd536bd436bd346bd246bd146bd046bcf56bce56bcd56bcc66bcb76bca76b,
        0xc986bc896bc796bc6a6bc5b6bc4c6bc3d6bc2e6bc1f6bc106bc026bbf36bbe46,
        0xbbd66bbc76bbb96bbaa6bb9c6bb8d6bb7f6bb716bb636bb546bb466bb386bb2a,
        0x6bb1c6bb0f6bb016baf36bae56bad86baca6babc6baaf6baa26ba946ba876ba7,
        0xa6ba6c6ba5f6ba526ba456ba386ba2b6ba1e6ba116ba046b9f86b9eb6b9de6b9,
        0xd26b9c56b9b96b9ac6b9a06b9936b9876b97b6b96f6b9626b9566b94a6b93e6b,
        0x9326b9276b91b6b90f6b9036b8f86b8ec6b8e06b8d56b8ca6b8be6b8b36b8a76,
        0xb89c6b8916b8866b87b6b8706b8656b85a6b84f6b8446b8396b82f6b8246b819,
        0x6b80f6b8046b7fa6b7ef6b7e56b7db6b7d06b7c66b7bc6b7b26b7a86b79e6b79,
        0x46b78a6b7806b7766b76d6b7636b7596b7506b7466b73d6b7336b72a6b7216b7,
        0x176b70e6b7056b6fc6b6f36b6ea6b6e16b6d86b6cf6b6c66b6be6b6b56b6ac6b,
        0x6a46b69b6b6936b68a6b6826b67a6b6716b6696b6616b6596b6516b6496b6416,
        0xb6396b6316b6296b6216b61a6b6126b60b6b6036b5fb6b5f46b5ed6b5e56b5de,
        0x6b5d76b5d06b5c96b5c16b5ba6b5b46b5ad6b5a66b59f6b5986b5926b58b6b58,
        0x46b57e6b5776b5716b56a6b5646b55e6b5586b5526b54b6b5456b53f6b5396b5,
        0x346b52e6b5286b5226b51d6b5176b5116b50c6b5066b5016b4fc6b4f66b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c46b4c06b4bb6b4b66b4b26,
        0xb4ad6b4a96b4a56b4a06b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4786b4756b4716b46d6b46a6b4666b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4366b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 194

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
        checkHeight grid (reachTick 141 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 194 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 194 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 194 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 194 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 194 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 194 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P194
