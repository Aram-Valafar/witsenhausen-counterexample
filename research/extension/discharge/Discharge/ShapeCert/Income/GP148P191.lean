import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfd77bf577be777bd377bba77b9c77b7877b4f77b2177aee77ab577a7,
        0x877a36779f0779a57795577901778aa7784e777ee7778b77724776ba7764c775,
        0xdc77568774f277479773fe77380773007727e771f977174770eb7706276fd776,
        0xf4b76ebd76e2f76d9f76d0e76c7c76bea76b5676ac276a2e76999769047686e7,
        0x67d876741766ab766147657e764e776450763ba763237628d761f776161760cc,
        0x7603675fa175f0d75e7875de475d5175cbe75c2c75b9975b0875a77759e67595,
        0x7758c775838757aa7571c7568f7560375577754ec75461753d87534e752c6752,
        0x3e751b675130750a97502474f9f74f1b74e9874e1574d9374d1174c9174c1174,
        0xb9174b1274a9474a177499a7491e748a274827747ad74733746ba74642745ca7,
        0x4553744dd74467743f27437d743097429674223741b17413f740ce7405e73fee,
        0x73f7f73f1073ea273e3473dc773d5b73cef73c8473c1973baf73b4573adc73a7,
        0x473a0c739a47393d738d7738717380b737a673742736de7367b73618735b5735,
        0x53734f27349173431733d17337173312732b373255731f77319a7313d730e173,
        0x0857302a72fce72f7472f1a72ec072e6772e0e72db572d5d72d0572cae72c577,
        0x2c0172bab72b5572b0072aab72a5672a02729ae7295b72908728b57286372811,
        0x727bf7276e7271d726cd7267d7262d725de7258f72540724f2724a3724567240,
        0x8723bb7236f72322722d67228a7223f721f4721a97215f72114720ca72081720,
        0x3871fef71fa671f5e71f1671ece71e8671e3f71df871db271d6b71d2571cdf71,
        0xc9a71c5571c1071bcb71b8771b4371aff71abb71a7871a35719f2719af7196d7,
        0x192b718e9718a87186771826717e5717a47176471724716e4716a47166571626,
        0x715e7715a97156a7152c714ee714b07147371436713f9713bc7137f713437130,
        0x7712cb7128f7125471218711dd711a3711687112d710f3710b97107f71046710,
        0x0c70fd370f9a70f6170f2970ef070eb870e8070e4870e1170dd970da270d6b70,
        0xd3470cfd70cc770c9170c5b70c2570bef70bb970b8470b4f70b1a70ae570ab07,
        0x0a7c70a4770a13709df709ab709787094470911708de708ab708787084570813,
        0x707e1707af7077d7074b70719706e8706b6706857065470623705f3705c27059,
        0x2705617053170501704d2704a2704737044370414703e5703b67038770359703,
        0x2a702fc702ce702a0702727024470217701e9701bc7018f70162701357010870,
        0x0dc700af70083700577002b6ffff6ffd36ffa76ff7c6ff506ff256fefa6fecf6,
        0xfea46fe796fe4f6fe246fdfa6fdd06fda56fd7b6fd526fd286fcfe6fcd56fcab,
        0x6fc826fc596fc306fc076fbde6fbb66fb8d6fb656fb3d6fb146faec6fac46fa9,
        0xd6fa756fa4d6fa266f9fe6f9d76f9b06f9896f9626f93b6f9156f8ee6f8c86f8,
        0xa16f87b6f8556f82f6f8096f7e36f7be6f7986f7726f74d6f7286f7036f6de6f,
        0x6b96f6946f66f6f64b6f6266f6026f5dd6f5b96f5956f5716f54d6f5296f5056,
        0xf4e26f4be6f49b6f4786f4546f4316f40e6f3eb6f3c96f3a66f3836f3616f33e,
        0x6f31c6f2fa6f2d76f2b56f2936f2726f2506f22e6f20d6f1eb6f1ca6f1a86f18,
        0x76f1666f1456f1246f1036f0e26f0c26f0a16f0816f0606f0406f0206f0006ef,
        0xe06efc06efa06ef806ef606ef416ef216ef026eee26eec36eea46ee856ee666e,
        0xe476ee286ee096edeb6edcc6edae6ed8f6ed716ed536ed346ed166ecf86ecda6,
        0xecbc6ec9f6ec816ec636ec466ec286ec0b6ebee6ebd16ebb36eb966eb796eb5d,
        0x6eb406eb236eb066eaea6eacd6eab16ea956ea786ea5c6ea406ea246ea086e9e,
        0xc6e9d06e9b56e9996e97d6e9626e9466e92b6e9106e8f56e8d96e8be6e8a36e8,
        0x886e86e6e8536e8386e81d6e8036e7e86e7ce6e7b46e7996e77f6e7656e74b6e,
        0x7316e7176e6fd6e6e46e6ca6e6b06e6976e67d6e6646e64a6e6316e6186e5ff6,
        0xe5e66e5cd6e5b46e59b6e5826e5696e5516e5386e5206e5076e4ef6e4d66e4be,
        0x6e4a66e48e6e4766e45e6e4466e42e6e4166e3fe6e3e76e3cf6e3b86e3a06e38,
        0x96e3716e35a6e3436e32c6e3156e2fe6e2e76e2d06e2b96e2a26e28c6e2756e2,
        0x5e6e2486e2316e21b6e2056e1ee6e1d86e1c26e1ac6e1966e1806e16a6e1546e,
        0x13f6e1296e1136e0fe6e0e86e0d36e0bd6e0a86e0936e07e6e0686e0536e03e6,
        0xe0296e0146dfff6dfeb6dfd66dfc16dfad6df986df846df6f6df5b6df476df32,
        0x6df1e6df0a6def66dee26dece6deba6dea66de926de7f6de6b6de576de446de3,
        0x06de1d6de096ddf66dde36ddd06ddbc6dda96dd966dd836dd706dd5d6dd4b6dd,
        0x386dd256dd136dd006dced6dcdb6dcc96dcb66dca46dc926dc7f6dc6d6dc5b6d,
        0xc496dc376dc256dc136dc026dbf06dbde6dbcc6dbbb6dba96db986db866db756,
        0xdb646db526db416db306db1f6db0e6dafd6daec6dadb6daca6dab96daa96da98,
        0x6da876da776da666da566da466da356da256da156da046d9f46d9e46d9d46d9c,
        0x46d9b46d9a46d9956d9856d9756d9656d9566d9466d9376d9276d9186d9096d8,
        0xf96d8ea6d8db6d8cc6d8bd6d8ae6d89f6d8906d8816d8726d8636d8556d8466d,
        0x8376d8296d81a6d80c6d7fd6d7ef6d7e16d7d26d7c46d7b66d7a86d79a6d78c6,
        0xd77e6d7706d7626d7546d7476d7396d72b6d71e6d7106d7036d6f56d6e86d6da,
        0x6d6cd6d6c06d6b36d6a66d6986d68b6d67e6d6716d6656d6586d64b6d63e6d63,
        0x26d6256d6186d60c6d5ff6d5f36d5e76d5da6d5ce6d5c26d5b56d5a96d59d6d5,
        0x916d5856d5796d56d6d5626d5566d54a6d53e6d5336d5276d51c6d5106d5056d,
        0x4f96d4ee6d4e36d4d76d4cc6d4c16d4b66d4ab6d4a06d4956d48a6d47f6d4756,
        0xd46a6d45f6d4556d44a6d43f6d4356d42a6d4206d4166d40b6d4016d3f76d3ed,
        0x6d3e36d3d96d3cf6d3c56d3bb6d3b16d3a76d39d6d3946d38a6d3816d3776d36,
        0xd6d3646d35b6d3516d3486d33f6d3366d32c6d3236d31a6d3116d3086d2ff6d2,
        0xf76d2ee6d2e56d2dc6d2d46d2cb6d2c26d2ba6d2b16d2a96d2a16d2986d2906d,
        0x2886d2806d2786d2706d2686d2606d2586d2506d2486d2406d2396d2316d2296,
        0xd2226d21a6d2136d20b6d2046d1fd6d1f56d1ee6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1b06d1a96d1a26d19c6d1956d18f6d1886d1826d17b6d17,
        0x56d16f6d1696d1626d15c6d1566d1506d14a6d1456d13f6d1396d1336d12d6d1,
        0x286d1226d11d6d1176d1126d10c6d1076d1026d0fd6d0f76d0f26d0ed6d0e86d,
        0x0e36d0de6d0d96d0d56d0d06d0cb6d0c66d0c26d0bd6d0b96d0b46d0b06d0ac6,
        0xd0a76d0a36d09f6d09b6d0976d0936d08f6d08b6d0876d0836d07f6d07c6d078,
        0x6d0746d0716d06d6d06a6d0666d0636d0606d05d6d0596d0566d0536d0506d04,
        0xd6d04a6d0486d0456d0426d03f6d03d6d03a6d0386d0356d0336d0306d02e6d0,
        0x2c6d02a6d0276d0256d0236d0216d01f6d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0076d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bff77bf977bee77bdd77bc777bab77b8a77b6477b3877b0777ad177a9777a5,
        0x777a13779ca7797d7792b778d57787c7781e777bc77757776ef7768377614775,
        0xa27752d774b57743b773be7733f772be7723b771b67712f770a67701c76f9176,
        0xf0476e7676de676d5676cc576c3376ba076b0c76a78769e37694e768b8768227,
        0x678c766f67665f765c9765327649b764057636e762d876242761ac7611676081,
        0x75feb75f5775ec275e2e75d9a75d0775c7475be275b5075abf75a2e7599e7590,
        0xf7587f757f175763756d675649755bd75531754a67541c753937530a75281751,
        0xfa75173750ec7506674fe174f5d74ed974e5674dd474d5274cd174c5074bd174,
        0xb5174ad374a55749d87495b748e074864747ea74770746f77467e746067458e7,
        0x4518744a27442c743b774343742cf7425c741e97417874106740967402573fb6,
        0x73f4773ed973e6b73dfe73d9173d2573cb973c4e73be473b7a73b1173aa873a3,
        0xf739d8739717390a738a47383e737d97377473710736ac73649735e673584735,
        0x23734c17346173400733a173341732e27328473226731c97316c7310f730b373,
        0x05772ffc72fa172f4772eed72e9372e3a72de172d8972d3172cda72c8272c2c7,
        0x2bd672b8072b2a72ad572a8072a2c729d87298472931728de7288c7283a727e8,
        0x7279772746726f5726a57265572605725b67256772519724ca7247d7242f723e,
        0x27239572348722fc722b07226572219721ce7218472139720ef720a67205c720,
        0x1371fca71f8271f3a71ef271eaa71e6371e1c71dd571d8e71d4871d0271cbd71,
        0xc7771c3271bed71ba971b6571b2171add71a9971a5671a13719d17198e7194c7,
        0x190a718c9718877184671805717c4717847174471704716c4716857164671607,
        0x715c8715897154b7150d714cf714927145471417713da7139e7136171325712e,
        0x9712ad7127171236711fb711c0711857114b71110710d67109c710637102970f,
        0xf070fb770f7e70f4570f0d70ed470e9c70e6470e2d70df570dbe70d8770d5070,
        0xd1970ce270cac70c7670c4070c0a70bd470b9f70b6970b3470aff70aca70a967,
        0x0a6170a2d709f9709c5709927095e7092b708f7708c4708917085f7082c707fa,
        0x707c870796707647073270700706cf7069e7066d7063c7060b705da705aa7057,
        0xa7054970519704ea704ba7048a7045b7042c703fd703ce7039f7037070342703,
        0x13702e5702b7702897025b7022e70200701d3701a6701787014b7011f700f270,
        0x0c5700997006d70041700156ffe96ffbd6ff916ff666ff3b6ff0f6fee46feb96,
        0xfe8f6fe646fe396fe0f6fde56fdbb6fd906fd676fd3d6fd136fce96fcc06fc97,
        0x6fc6e6fc456fc1c6fbf36fbca6fba16fb796fb516fb286fb006fad86fab06fa8,
        0x96fa616fa3a6fa126f9eb6f9c46f99d6f9766f94f6f9286f9016f8db6f8b46f8,
        0x8e6f8686f8426f81c6f7f66f7d06f7ab6f7856f7606f73a6f7156f6f06f6cb6f,
        0x6a66f6816f65d6f6386f6146f5ef6f5cb6f5a76f5836f55f6f53b6f5176f4f46,
        0xf4d06f4ad6f4896f4666f4436f4206f3fd6f3da6f3b76f3946f3726f34f6f32d,
        0x6f30b6f2e96f2c66f2a46f2826f2616f23f6f21d6f1fc6f1da6f1b96f1986f17,
        0x76f1556f1346f1146f0f36f0d26f0b16f0916f0706f0506f0306f0106eff06ef,
        0xd06efb06ef906ef706ef506ef316ef116eef26eed36eeb46ee946ee756ee566e,
        0xe376ee196edfa6eddb6edbd6ed9e6ed806ed626ed436ed256ed076ece96eccb6,
        0xecae6ec906ec726ec556ec376ec1a6ebfc6ebdf6ebc26eba56eb886eb6b6eb4e,
        0x6eb316eb156eaf86eadc6eabf6eaa36ea866ea6a6ea4e6ea326ea166e9fa6e9d,
        0xe6e9c26e9a76e98b6e9706e9546e9396e91d6e9026e8e76e8cc6e8b16e8966e8,
        0x7b6e8606e8456e82b6e8106e7f66e7db6e7c16e7a76e78c6e7726e7586e73e6e,
        0x7246e70a6e6f06e6d76e6bd6e6a36e68a6e6716e6576e63e6e6256e60b6e5f26,
        0xe5d96e5c06e5a76e58f6e5766e55d6e5446e52c6e5136e4fb6e4e36e4ca6e4b2,
        0x6e49a6e4826e46a6e4526e43a6e4226e40a6e3f36e3db6e3c36e3ac6e3946e37,
        0xd6e3666e34f6e3376e3206e3096e2f26e2db6e2c46e2ae6e2976e2806e26a6e2,
        0x536e23d6e2266e2106e1fa6e1e36e1cd6e1b76e1a16e18b6e1756e15f6e1496e,
        0x1346e11e6e1086e0f36e0dd6e0c86e0b36e09d6e0886e0736e05e6e0496e0346,
        0xe01f6e00a6dff56dfe06dfcc6dfb76dfa26df8e6df796df656df516df3c6df28,
        0x6df146df006deec6ded86dec46deb06de9c6de886de756de616de4d6de3a6de2,
        0x66de136de006ddec6ddd96ddc66ddb36dda06dd8d6dd7a6dd676dd546dd416dd,
        0x2f6dd1c6dd096dcf76dce46dcd26dcbf6dcad6dc9b6dc886dc766dc646dc526d,
        0xc406dc2e6dc1c6dc0a6dbf96dbe76dbd56dbc46dbb26dba16db8f6db7e6db6c6,
        0xdb5b6db4a6db396db286db166db056daf46dae46dad36dac26dab16daa06da90,
        0x6da7f6da6f6da5e6da4e6da3d6da2d6da1d6da0d6d9fc6d9ec6d9dc6d9cc6d9b,
        0xc6d9ac6d99d6d98d6d97d6d96d6d95e6d94e6d93f6d92f6d9206d9106d9016d8,
        0xf26d8e26d8d36d8c46d8b56d8a66d8976d8886d8796d86b6d85c6d84d6d83f6d,
        0x8306d8216d8136d8046d7f66d7e86d7d96d7cb6d7bd6d7af6d7a16d7936d7856,
        0xd7776d7696d75b6d74d6d7406d7326d7246d7176d7096d6fc6d6ee6d6e16d6d4,
        0x6d6c66d6b96d6ac6d69f6d6926d6856d6786d66b6d65e6d6516d6456d6386d62,
        0xb6d61f6d6126d6066d5f96d5ed6d5e06d5d46d5c86d5bc6d5af6d5a36d5976d5,
        0x8b6d57f6d5736d5686d55c6d5506d5446d5396d52d6d5216d5166d50a6d4ff6d,
        0x4f46d4e86d4dd6d4d26d4c76d4bc6d4b16d4a66d49b6d4906d4856d47a6d46f6,
        0xd4656d45a6d44f6d4456d43a6d4306d4256d41b6d4116d4066d3fc6d3f26d3e8,
        0x6d3de6d3d46d3ca6d3c06d3b66d3ac6d3a26d3996d38f6d3856d37c6d3726d36,
        0x96d35f6d3566d34d6d3436d33a6d3316d3286d31f6d3166d30d6d3046d2fb6d2,
        0xf26d2e96d2e16d2d86d2cf6d2c76d2be6d2b66d2ad6d2a56d29d6d2946d28c6d,
        0x2846d27c6d2746d26c6d2646d25c6d2546d24c6d2446d23c6d2356d22d6d2266,
        0xd21e6d2176d20f6d2086d2006d1f96d1f26d1eb6d1e46d1dc6d1d56d1ce6d1c7,
        0x6d1c16d1ba6d1b36d1ac6d1a66d19f6d1986d1926d18b6d1856d17f6d1786d17,
        0x26d16c6d1666d15f6d1596d1536d14d6d1476d1426d13c6d1366d1306d12b6d1,
        0x256d11f6d11a6d1146d10f6d10a6d1046d0ff6d0fa6d0f56d0f06d0eb6d0e66d,
        0x0e16d0dc6d0d76d0d26d0cd6d0c96d0c46d0c06d0bb6d0b76d0b26d0ae6d0a96,
        0xd0a56d0a16d09d6d0996d0956d0916d08d6d0896d0856d0816d07d6d07a6d076,
        0x6d0736d06f6d06c6d0686d0656d0626d05e6d05b6d0586d0556d0526d04f6d04,
        0xc6d0496d0466d0436d0416d03e6d03b6d0396d0366d0346d0326d02f6d02d6d0,
        0x2b6d0296d0266d0246d0226d0206d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0116d0106d00f6d00d6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 191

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
        checkHeight grid (reachTick 148 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 191 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 191 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 191 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 191 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 191 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 191 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P191
