import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787fc787f0787dc787c07879c787717873d78703786c17867878628785d,
        0x27857678513784a97843b783c77834d782cf7824c781c578139780aa7801677f,
        0x8077ee677e4977da977d0777c6277bbb77b1377a68779bc7790e7785f777b077,
        0x6ff7764d7759a774e77743477380772cc7721777163770ae76ffa76f4676e927,
        0x6dde76d2b76c7876bc576b1376a62769b17690176851767a3766f5766477659b,
        0x764ef764447639a762f176248761a1760fa7605475fb075f0c75e6975dc775d2,
        0x675c8575be675b4875aab75a0e75973758d97583f757a77570f75678755e3755,
        0x4e754ba75427753957530475273751e475156750c87503c74fb074f2574e9b74,
        0xe1274d8974d0274c7b74bf674b7174aed74a69749e774965748e474864747e57,
        0x4766746e97466c745ef74574744f97447f744067438d743157429e74228741b2,
        0x7413d740c97405573fe273f6f73efe73e8d73e1c73dad73d3d73ccf73c6173bf,
        0x473b8773b1b73ab073a45739db7397173908738a073838737d07376973703736,
        0x9e73638735d4735707350c734a973447733e57338373322732c2732627320273,
        0x1a373145730e7730897302c72fcf72f7372f1772ebc72e6172e0772dad72d547,
        0x2cfb72ca272c4a72bf272b9b72b4472aee72a9872a42729ed7299872943728ef,
        0x7289c72848727f5727a372751726ff726ae7265d7260c725bc7256c7251c724c,
        0xd7247e72430723e27239472347722f9722ad7226072214721c87217d72132720,
        0xe77209d720527200971fbf71f7671f2d71ee471e9c71e5471e0c71dc571d7e71,
        0xd3771cf171caa71c6471c1f71bd971b9471b4f71b0b71ac771a8371a3f719fc7,
        0x19b87197571933718f0718ae7186c7182b717ea717a87176871727716e7716a7,
        0x7166771627715e8715a97156a7152b714ed714af7147171433713f6713b87137,
        0xb7133f71302712c67128a7124e71212711d77119b7116071125710eb710b1710,
        0x767103c7100370fc970f9070f5770f1e70ee570eac70e7470e3c70e0470dcc70,
        0xd9570d5d70d2670cef70cb870c8270c4c70c1570bdf70ba970b7470b3e70b097,
        0x0ad470a9f70a6a70a3670a01709cd709997096570932708fe708cb7089770864,
        0x70832707ff707cc7079a707687073670704706d2706a1706707063e7060d705d,
        0xd705ac7057b7054b7051b704eb704bb7048b7045b7042c703fc703cd7039e703,
        0x6f7034170312702e4702b570287702597022b701fe701d0701a3701757014870,
        0x11b700ee700c270095700697003c700106ffe46ffb86ff8c6ff616ff356ff0a6,
        0xfedf6feb36fe886fe5e6fe336fe086fdde6fdb46fd896fd5f6fd356fd0c6fce2,
        0x6fcb86fc8f6fc656fc3c6fc136fbea6fbc16fb996fb706fb486fb1f6faf76fac,
        0xf6faa76fa7f6fa576fa306fa086f9e16f9b96f9926f96b6f9446f91d6f8f76f8,
        0xd06f8a96f8836f85d6f8376f8106f7eb6f7c56f79f6f7796f7546f72e6f7096f,
        0x6e46f6bf6f69a6f6756f6506f62c6f6076f5e26f5be6f59a6f5766f5526f52e6,
        0xf50a6f4e66f4c36f49f6f47c6f4586f4356f4126f3ef6f3cc6f3a96f3866f364,
        0x6f3416f31f6f2fc6f2da6f2b86f2966f2746f2526f2306f20e6f1ed6f1cb6f1a,
        0xa6f1896f1676f1466f1256f1046f0e36f0c36f0a26f0816f0616f0406f0206f0,
        0x006efe06efc06efa06ef806ef606ef406ef216ef016eee26eec26eea36ee846e,
        0xe656ee466ee276ee086ede96edcb6edac6ed8e6ed6f6ed516ed336ed146ecf66,
        0xecd86ecba6ec9d6ec7f6ec616ec446ec266ec096ebeb6ebce6ebb16eb946eb77,
        0x6eb5a6eb3d6eb206eb036eae76eaca6eaae6ea916ea756ea596ea3c6ea206ea0,
        0x46e9e86e9cc6e9b16e9956e9796e95e6e9426e9276e90c6e8f06e8d56e8ba6e8,
        0x9f6e8846e8696e84e6e8336e8196e7fe6e7e46e7c96e7af6e7946e77a6e7606e,
        0x7466e72c6e7126e6f86e6de6e6c56e6ab6e6916e6786e65e6e6456e62c6e6126,
        0xe5f96e5e06e5c76e5ae6e5956e57c6e5636e54b6e5326e51a6e5016e4e96e4d0,
        0x6e4b86e4a06e4886e46f6e4576e43f6e4286e4106e3f86e3e06e3c96e3b16e39,
        0xa6e3826e36b6e3536e33c6e3256e30e6e2f76e2e06e2c96e2b26e29b6e2856e2,
        0x6e6e2576e2416e22a6e2146e1fd6e1e76e1d16e1bb6e1a56e18f6e1796e1636e,
        0x14d6e1376e1216e10c6e0f66e0e16e0cb6e0b66e0a06e08b6e0766e0616e04c6,
        0xe0376e0226e00d6dff86dfe36dfce6dfb96dfa56df906df7c6df676df536df3f,
        0x6df2a6df166df026deee6deda6dec66deb26de9e6de8a6de766de636de4f6de3,
        0xc6de286de156de016ddee6dddb6ddc76ddb46dda16dd8e6dd7b6dd686dd556dd,
        0x426dd306dd1d6dd0a6dcf86dce56dcd36dcc06dcae6dc9b6dc896dc776dc656d,
        0xc536dc416dc2f6dc1d6dc0b6dbf96dbe76dbd66dbc46dbb26dba16db8f6db7e6,
        0xdb6c6db5b6db4a6db396db286db166db056daf46dae36dad36dac26dab16daa0,
        0x6da906da7f6da6e6da5e6da4d6da3d6da2d6da1c6da0c6d9fc6d9ec6d9dc6d9c,
        0xc6d9bc6d9ac6d99c6d98c6d97c6d96d6d95d6d94d6d93e6d92e6d91f6d90f6d9,
        0x006d8f16d8e26d8d26d8c36d8b46d8a56d8966d8876d8786d8696d85b6d84c6d,
        0x83d6d82f6d8206d8126d8036d7f56d7e66d7d86d7ca6d7bc6d7ae6d79f6d7916,
        0xd7836d7756d7686d75a6d74c6d73e6d7306d7236d7156d7086d6fa6d6ed6d6df,
        0x6d6d26d6c56d6b86d6aa6d69d6d6906d6836d6766d6696d65c6d6506d6436d63,
        0x66d6296d61d6d6106d6046d5f76d5eb6d5de6d5d26d5c66d5ba6d5ad6d5a16d5,
        0x956d5896d57d6d5716d5656d55a6d54e6d5426d5366d52b6d51f6d5146d5086d,
        0x4fd6d4f26d4e66d4db6d4d06d4c56d4b96d4ae6d4a36d4986d48d6d4836d4786,
        0xd46d6d4626d4586d44d6d4426d4386d42d6d4236d4196d40e6d4046d3fa6d3f0,
        0x6d3e56d3db6d3d16d3c76d3be6d3b46d3aa6d3a06d3966d38d6d3836d3796d37,
        0x06d3666d35d6d3546d34a6d3416d3386d32f6d3256d31c6d3136d30a6d3016d2,
        0xf96d2f06d2e76d2de6d2d66d2cd6d2c46d2bc6d2b36d2ab6d2a36d29a6d2926d,
        0x28a6d2816d2796d2716d2696d2616d2596d2516d24a6d2426d23a6d2326d22b6,
        0xd2236d21c6d2146d20d6d2056d1fe6d1f76d1f06d1e86d1e16d1da6d1d36d1cc,
        0x6d1c56d1be6d1b86d1b16d1aa6d1a36d19d6d1966d1906d1896d1836d17c6d17,
        0x66d1706d16a6d1636d15d6d1576d1516d14b6d1456d1406d13a6d1346d12e6d1,
        0x296d1236d11d6d1186d1136d10d6d1086d1026d0fd6d0f86d0f36d0ee6d0e96d,
        0x0e46d0df6d0da6d0d56d0d06d0cc6d0c76d0c26d0be6d0b96d0b56d0b06d0ac6,
        0xd0a86d0a46d09f6d09b6d0976d0936d08f6d08b6d0876d0836d0806d07c6d078,
        0x6d0756d0716d06e6d06a6d0676d0636d0606d05d6d05a6d0576d0546d0506d04,
        0xe6d04b6d0486d0456d0426d03f6d03d6d03a6d0386d0356d0336d0306d02e6d0,
        0x2c6d02a6d0286d0256d0236d0216d0206d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0076d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fe787f6787e6787ce787ae787867875778720786e27869d78650785fd785a,
        0x478544784de78472784007838a7830e7828d782087817f780f17806077fcb77f,
        0x3277e9777df977d5777cb477c0e77b6677abd77a1277965778b6778077775777,
        0x6a5775f3775407748d773d97732577271771bc771087705476f9f76eeb76e377,
        0x6d8476cd176c1e76b6c76aba76a0976958768a9767fa7674b7669d765f076544,
        0x76499763ee763457629c761f47614d760a77600275f5d75eba75e1775d7675cd,
        0x575c3675b9775af975a5c759c0759267588c757f37575b756c37562d75598755,
        0x0475470753de7534c752bb7522c7519d7510f7508274ff574f6a74ee074e5674,
        0xdcd74d4674cbf74c3874bb374b2e74aab74a28749a674924748a474824747a57,
        0x4727746aa7462d745b174536744bc74442743c974351742da74263741ed74177,
        0x741037408f7401b73fa873f3673ec573e5473de473d7573d0673c9873c2a73bb,
        0xd73b5173ae573a7a73a10739a67393c738d47386b738047379d73736736d0736,
        0x6b73606735a27353e734da7347873415733b473352732f27329173232731d273,
        0x17473115730b87305a72ffd72fa172f4572eea72e8f72e3472dda72d8072d277,
        0x2cce72c7672c1e72bc672b6f72b1972ac272a6d72a17729c27296d72919728c5,
        0x728727281f727cc7277a72728726d67268572634725e47259472544724f5724a,
        0x67245772409723bb7236d72320722d3722867223a721ee721a3721577210c720,
        0xc2720777202d71fe471f9a71f5171f0971ec071e7871e3071de971da171d5a71,
        0xd1471ccd71c8771c4171bfc71bb771b7271b2d71ae971aa571a6171a1d719da7,
        0x19977195471912718cf7188d7184c7180a717c9717887174771707716c771687,
        0x7164771607715c8715897154a7150c714ce714907145271414713d77139a7135,
        0xd71320712e4712a87126c71230711f4711b97117e7114371108710ce71093710,
        0x597101f70fe670fac70f7370f3a70f0170ec970e9070e5870e2070de870db070,
        0xd7970d4270d0b70cd470c9d70c6770c3070bfa70bc470b8f70b5970b2470aee7,
        0x0ab970a8570a5070a1b709e7709b37097f7094b70918708e4708b17087e7084b,
        0x70818707e6707b3707817074f7071d706eb706ba706887065770626705f5705c,
        0x470593705637053370503704d3704a3704737044370414703e5703b670387703,
        0x5870329702fb702cc7029e702707024270214701e7701b97018c7015f7013270,
        0x105700d8700ab7007f70052700266fffa6ffce6ffa26ff766ff4b6ff1f6fef46,
        0xfec96fe9e6fe736fe486fe1e6fdf36fdc96fd9e6fd746fd4a6fd206fcf76fccd,
        0x6fca36fc7a6fc516fc286fbff6fbd66fbad6fb846fb5c6fb336fb0b6fae36fab,
        0xb6fa936fa6b6fa436fa1c6f9f46f9cd6f9a66f97f6f9586f9316f90a6f8e36f8,
        0xbd6f8966f8706f84a6f8246f7fe6f7d86f7b26f78c6f7676f7416f71c6f6f66f,
        0x6d16f6ac6f6876f6636f63e6f6196f5f56f5d06f5ac6f5886f5646f5406f51c6,
        0xf4f86f4d46f4b16f48d6f46a6f4476f4236f4006f3dd6f3ba6f3986f3756f352,
        0x6f3306f30d6f2eb6f2c96f2a76f2856f2636f2416f21f6f1fe6f1dc6f1bb6f19,
        0x96f1786f1576f1366f1156f0f46f0d36f0b26f0926f0716f0516f0306f0106ef,
        0xf06efd06efb06ef906ef706ef506ef316ef116eef16eed26eeb36ee946ee746e,
        0xe556ee366ee176edf96edda6edbb6ed9d6ed7e6ed606ed426ed236ed056ece76,
        0xecc96ecab6ec8e6ec706ec526ec356ec176ebfa6ebdd6ebbf6eba26eb856eb68,
        0x6eb4b6eb2e6eb126eaf56ead86eabc6ea9f6ea836ea676ea4a6ea2e6ea126e9f,
        0x66e9da6e9bf6e9a36e9876e96c6e9506e9356e9196e8fe6e8e36e8c76e8ac6e8,
        0x916e8766e85c6e8416e8266e80b6e7f16e7d66e7bc6e7a26e7876e76d6e7536e,
        0x7396e71f6e7056e6eb6e6d16e6b86e69e6e6846e66b6e6526e6386e61f6e6066,
        0xe5ed6e5d36e5ba6e5a16e5896e5706e5576e53e6e5266e50d6e4f56e4dc6e4c4,
        0x6e4ac6e4946e47b6e4636e44b6e4336e41c6e4046e3ec6e3d46e3bd6e3a56e38,
        0xe6e3766e35f6e3486e3316e3196e3026e2eb6e2d46e2bd6e2a76e2906e2796e2,
        0x636e24c6e2356e21f6e2096e1f26e1dc6e1c66e1b06e19a6e1846e16e6e1586e,
        0x1426e12c6e1176e1016e0eb6e0d66e0c06e0ab6e0966e0806e06b6e0566e0416,
        0xe02c6e0176e0026dfed6dfd96dfc46dfaf6df9b6df866df726df5d6df496df34,
        0x6df206df0c6def86dee46ded06debc6dea86de946de806de6d6de596de456de3,
        0x26de1e6de0b6ddf86dde46ddd16ddbe6ddab6dd986dd846dd726dd5f6dd4c6dd,
        0x396dd266dd146dd016dcee6dcdc6dcc96dcb76dca56dc926dc806dc6e6dc5c6d,
        0xc4a6dc386dc266dc146dc026dbf06dbde6dbcd6dbbb6dbaa6db986db876db756,
        0xdb646db536db416db306db1f6db0e6dafd6daec6dadb6daca6dab96daa96da98,
        0x6da876da776da666da566da456da356da246da146da046d9f46d9e46d9d46d9c,
        0x46d9b46d9a46d9946d9846d9746d9656d9556d9466d9366d9276d9176d9086d8,
        0xf86d8e96d8da6d8cb6d8bc6d8ad6d89e6d88f6d8806d8716d8626d8536d8456d,
        0x8366d8276d8196d80a6d7fc6d7ee6d7df6d7d16d7c36d7b56d7a66d7986d78a6,
        0xd77c6d76e6d7616d7536d7456d7376d72a6d71c6d70e6d7016d6f46d6e66d6d9,
        0x6d6cb6d6be6d6b16d6a46d6976d68a6d67d6d6706d6636d6566d6496d63c6d63,
        0x06d6236d6166d60a6d5fd6d5f16d5e56d5d86d5cc6d5c06d5b46d5a76d59b6d5,
        0x8f6d5836d5776d56b6d5606d5546d5486d53c6d5316d5256d51a6d50e6d5036d,
        0x4f76d4ec6d4e16d4d56d4ca6d4bf6d4b46d4a96d49e6d4936d4886d47d6d4726,
        0xd4686d45d6d4526d4486d43d6d4336d4286d41e6d4136d4096d3ff6d3f56d3eb,
        0x6d3e06d3d66d3cc6d3c26d3b96d3af6d3a56d39b6d3916d3886d37e6d3756d36,
        0xb6d3626d3586d34f6d3466d33c6d3336d32a6d3216d3186d30f6d3066d2fd6d2,
        0xf46d2eb6d2e36d2da6d2d16d2c96d2c06d2b86d2af6d2a76d29e6d2966d28e6d,
        0x2866d27d6d2756d26d6d2656d25d6d2556d24e6d2466d23e6d2366d22f6d2276,
        0xd21f6d2186d2106d2096d2026d1fa6d1f36d1ec6d1e56d1de6d1d76d1d06d1c9,
        0x6d1c26d1bb6d1b46d1ad6d1a76d1a06d1996d1936d18c6d1866d1806d1796d17,
        0x36d16d6d1676d1606d15a6d1546d14e6d1486d1426d13d6d1376d1316d12b6d1,
        0x266d1206d11b6d1156d1106d10a6d1056d1006d0fb6d0f56d0f06d0eb6d0e66d,
        0x0e16d0dc6d0d86d0d36d0ce6d0c96d0c56d0c06d0bc6d0b76d0b36d0ae6d0aa6,
        0xd0a66d0a16d09d6d0996d0956d0916d08d6d0896d0856d0826d07e6d07a6d076,
        0x6d0736d06f6d06c6d0686d0656d0626d05f6d05b6d0586d0556d0526d04f6d04,
        0xc6d0496d0466d0446d0416d03e6d03c6d0396d0376d0346d0326d02f6d02d6d0,
        0x2b6d0296d0276d0246d0226d0216d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0116d0106d00f6d00d6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 194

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
        checkHeight grid (reachTick 148 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 194 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 194 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 194 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 194 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 194 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 194 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P194
