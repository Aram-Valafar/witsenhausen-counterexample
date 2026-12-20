import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P217

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e3ab7e2b07e1207df117dc9e7d9e97d6f57d3e97d0ca7cda47ca807c76,
        0xb7c4627c1697be817bbb07b8f27b6497b3b47b1307aec17ac667aa1a7a7df7a5,
        0xb47a39a7a18d79f8f79d9d79bb9799e17981679655794a0792f37915178fb978,
        0xe2978ca378b24789ad7883e786d7785767841c782c97817c7803577ef477db97,
        0x7c8377b5277a2777901777df776c2775aa77496773867727a771727706e76f6e,
        0x76e7176d7876c8376b9176aa2769b6768cd767e87670576625765487646e7639,
        0x6762c1761ee7611e7605075f8575ebc75df575d3175c6e75bae75af075a34759,
        0x79758c17580b75756756a3755f27554375496753ea7534075297751f07514b75,
        0x0a77500574f6474ec574e2774d8a74cef74c5574bbc74b2574a8f749fa749677,
        0x48d574844747b474725746987460b74580744f67446d743e57435e742d874252,
        0x741cf7414c740c97404873fc873f4973ecb73e4d73dd173d5573cda73c6073be,
        0x773b6f73af873a8173a0b7399673922738ae7383b737c973758736e873678736,
        0x097359a7352d734c073453733e77337c73312732a87323f731d77316f7310873,
        0x0a17303b72fd672f7172f0d72ea972e4672de472d8272d2072cbf72c5f72bff7,
        0x2ba072b4172ae372a8572a28729cb7296f72913728b87285d72803727a972750,
        0x726f77269f72647725ef7259872542724ec7249672440723ec7239772343722e,
        0xf7229c72249721f7721a57215372102720b1720617201171fc171f7271f2371e,
        0xd471e8671e3871deb71d9d71d5171d0471cb871c6c71c2171bd671b8b71b4171,
        0xaf771aad71a6371a1a719d27198971941718f9718b27186a71824717dd717977,
        0x17517170b716c5716807163b715f7715b37156f7152b714e8714a4714627141f,
        0x713dd7139b7135971317712d6712957125471214711d4711947115471114710d,
        0x571096710577101970fdb70f9d70f5f70f2170ee470ea770e6a70e2e70df170d,
        0xb570d7970d3d70d0270cc770c8c70c5170c1670bdc70ba270b6870b2e70af570,
        0xabb70a8270a4970a11709d8709a07096870930708f8708c17088a708537081c7,
        0x07e5707ae70778707427070c706d6706a17066b7063670601705cd7059870563,
        0x7052f704fb704c770493704607042d703f9703c670393703617032e702fc702c,
        0xa70298702667023470203701d1701a07016f7013e7010d700dd700ad7007c700,
        0x4c7001c6ffed6ffbd6ff8e6ff5e6ff2f6ff006fed16fea36fe746fe466fe176f,
        0xde96fdbb6fd8e6fd606fd326fd056fcd86fcab6fc7e6fc516fc246fbf86fbcb6,
        0xfb9f6fb736fb476fb1b6faf06fac46fa996fa6d6fa426fa176f9ec6f9c26f997,
        0x6f96c6f9426f9186f8ee6f8c46f89a6f8706f8476f81d6f7f46f7ca6f7a16f77,
        0x86f7506f7276f6fe6f6d66f6ad6f6856f65d6f6356f60d6f5e56f5be6f5966f5,
        0x6f6f5476f5206f4f96f4d26f4ab6f4856f45e6f4386f4116f3eb6f3c56f39f6f,
        0x3796f3536f32d6f3086f2e26f2bd6f2976f2726f24d6f2286f2036f1df6f1ba6,
        0xf1956f1716f14d6f1286f1046f0e06f0bc6f0996f0756f0516f02e6f00a6efe7,
        0x6efc46efa16ef7e6ef5b6ef386ef156eef36eed06eeae6ee8c6ee696ee476ee2,
        0x56ee036ede26edc06ed9e6ed7d6ed5b6ed3a6ed196ecf76ecd66ecb56ec946ec,
        0x746ec536ec326ec126ebf16ebd16ebb16eb916eb716eb516eb316eb116eaf16e,
        0xad26eab26ea936ea736ea546ea356ea166e9f76e9d86e9b96e99a6e97b6e95d6,
        0xe93e6e9206e9016e8e36e8c56e8a76e8896e86b6e84d6e82f6e8126e7f46e7d7,
        0x6e7b96e79c6e77f6e7616e7446e7276e70a6e6ed6e6d16e6b46e6976e67b6e65,
        0xe6e6426e6266e6096e5ed6e5d16e5b56e5996e57d6e5626e5466e52a6e50f6e4,
        0xf36e4d86e4bd6e4a16e4866e46b6e4506e4356e41a6e3ff6e3e56e3ca6e3af6e,
        0x3956e37b6e3606e3466e32c6e3126e2f86e2de6e2c46e2aa6e2906e2766e25d6,
        0xe2436e22a6e2106e1f76e1dd6e1c46e1ab6e1926e1796e1606e1476e12e6e116,
        0x6e0fd6e0e46e0cc6e0b46e09b6e0836e06b6e0526e03a6e0226e00a6dff26dfd,
        0xa6dfc36dfab6df936df7c6df646df4d6df356df1e6df076def06ded96dec16de,
        0xaa6de946de7d6de666de4f6de386de226de0b6ddf56ddde6ddc86ddb26dd9c6d,
        0xd856dd6f6dd596dd436dd2d6dd186dd026dcec6dcd66dcc16dcab6dc966dc806,
        0xdc6b6dc566dc416dc2b6dc166dc016dbec6dbd76dbc36dbae6db996db846db70,
        0x6db5b6db476db326db1e6db0a6daf56dae16dacd6dab96daa56da916da7d6da6,
        0x96da556da426da2e6da1a6da076d9f36d9e06d9cd6d9b96d9a66d9936d9806d9,
        0x6d6d95a6d9476d9346d9216d90e6d8fb6d8e96d8d66d8c36d8b16d89e6d88c6d,
        0x87a6d8676d8556d8436d8316d81f6d80d6d7fb6d7e96d7d76d7c56d7b46d7a26,
        0xd7916d77f6d76d6d75c6d74b6d7396d7286d7176d7066d6f56d6e36d6d26d6c2,
        0x6d6b16d6a06d68f6d67e6d66e6d65d6d64c6d63c6d62c6d61b6d60b6d5fa6d5e,
        0xa6d5da6d5ca6d5ba6d5aa6d59a6d58a6d57a6d56a6d55b6d54b6d53b6d52c6d5,
        0x1c6d50d6d4fd6d4ee6d4de6d4cf6d4c06d4b16d4a26d4936d4846d4756d4666d,
        0x4576d4486d4396d42b6d41c6d40d6d3ff6d3f06d3e26d3d46d3c56d3b76d3a96,
        0xd39b6d38c6d37e6d3706d3626d3546d3476d3396d32b6d31d6d3106d3026d2f5,
        0x6d2e76d2da6d2cc6d2bf6d2b26d2a46d2976d28a6d27d6d2706d2636d2566d24,
        0x96d23c6d22f6d2236d2166d2096d1fd6d1f06d1e46d1d76d1cb6d1bf6d1b26d1,
        0xa66d19a6d18e6d1826d1766d16a6d15e6d1526d1466d13b6d12f6d1236d1186d,
        0x10c6d1016d0f56d0ea6d0de6d0d36d0c86d0bd6d0b16d0a66d09b6d0906d0856,
        0xd07a6d0706d0656d05a6d04f6d0456d03a6d0306d0256d01b6d0106d0066cffc,
        0x6cff16cfe76cfdd6cfd36cfc96cfbf6cfb56cfab6cfa16cf976cf8e6cf846cf7,
        0xa6cf716cf676cf5e6cf546cf4b6cf416cf386cf2f6cf266cf1d6cf146cf0b6cf,
        0x026cef96cef06cee76cede6ced56cecd6cec46cebb6ceb36ceaa6cea26ce9a6c,
        0xe916ce896ce816ce796ce706ce686ce606ce586ce506ce496ce416ce396ce316,
        0xce2a6ce226ce1a6ce136ce0b6ce046cdfd6cdf56cdee6cde76cde06cdd96cdd2,
        0x6cdcb6cdc46cdbd6cdb66cdaf6cda86cda26cd9b6cd946cd8e6cd876cd816cd7,
        0xa6cd746cd6e6cd686cd616cd5b6cd556cd4f6cd496cd436cd3d6cd386cd326cd,
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd056cd006ccfb6ccf66ccf16cceb6c,
        0xce66cce16ccdd6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb36ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7e3d57e32c7e1e57e0147ddd17db3c7d8667d5657d24f7cf2c7cc087c8ec7c5d,
        0xd7c2dc7bfec7bd107ba497b7967b4f87b26c7aff37ad8e7ab3b7a8f77a6c57a4,
        0xa27a28f7a08a79e9279ca879aca798f87973279577793c67921f7908278eee78,
        0xd6378be178a66788f37878878624784c77837178221780d777f9377e5577d1c7,
        0x7be977abc779937786f7774f776357751e7740c772ff771f5770ef76fed76eef,
        0x76df476cfd76c0976b1876a2b769417685a7677576694765b6764da764017632,
        0xb7625776186760b775fea75f2075e5875d9275ccf75c0e75b4e75a91759d6759,
        0x1d75865757b0756fc7564a7559a754ec7543f75395752eb752437519d750f975,
        0x05674fb474f1474e7574dd874d3c74ca274c0874b7074ada74a45749b07491e7,
        0x488c747fc7476c746de74651745c57453b744b174428743a17431a7429574210,
        0x7418d7410a740897400873f8873f0a73e8c73e0f73d9373d1773c9d73c2473ba,
        0xb73b3373abc73a46739d07395c738e873875738027379173720736b073640735,
        0xd173563734f6734897341d733b273347732dd732747320b731a37313b730d473,
        0x06e7300872fa372f3f72edb72e7772e1572db272d5172cf072c8f72c2f72bcf7,
        0x2b7072b1272ab472a57729fa7299d72941728e67288b72830727d67277d72724,
        0x726cb726737261b725c47256d72517724c17246b72416723c17236d72319722c,
        0x67227372220721ce7217c7212b720da720897203971fe971f9971f4a71efb71e,
        0xad71e5f71e1171dc471d7771d2a71cde71c9271c4771bfb71bb071b6671b1c71,
        0xad271a8871a3f719f6719ad719657191d718d57188e7184771800717ba717747,
        0x172e716e8716a37165e71619715d5715917154d71509714c67148371440713fe,
        0x713bc7137a71338712f7712b57127571234711f4711b37117471134710f5710b,
        0x6710777103870ffa70fbc70f7e70f4070f0370ec570e8970e4c70e0f70dd370d,
        0x9770d5b70d2070ce470ca970c6e70c3470bf970bbf70b8570b4b70b1170ad870,
        0xa9f70a6670a2d709f4709bc709847094c70914708dd708a57086e70837708007,
        0x07ca707937075d70727706f1706bc70686706517061c705e7705b27057e70549,
        0x70515704e1704ad7047a7044670413703e0703ad7037a7034770315702e3702b,
        0x17027f7024d7021b701ea701b9701887015770126700f5700c57009470064700,
        0x34700046ffd56ffa56ff766ff476ff186fee96feba6fe8b6fe5d6fe2f6fe006f,
        0xdd26fda46fd776fd496fd1c6fcee6fcc16fc946fc676fc3b6fc0e6fbe26fbb56,
        0xfb896fb5d6fb316fb056fada6faae6fa836fa586fa2d6fa026f9d76f9ac6f982,
        0x6f9576f92d6f9036f8d96f8af6f8856f85b6f8326f8086f7df6f7b66f78d6f76,
        0x46f73b6f7136f6ea6f6c26f6996f6716f6496f6216f5f96f5d16f5aa6f5826f5,
        0x5b6f5346f50d6f4e66f4bf6f4986f4716f44b6f4246f3fe6f3d86f3b26f38c6f,
        0x3666f3406f31a6f2f56f2cf6f2aa6f2856f2606f23b6f2166f1f16f1cc6f1a86,
        0xf1836f15f6f13b6f1166f0f26f0ce6f0ab6f0876f0636f0406f01c6eff96efd6,
        0x6efb26ef8f6ef6c6ef4a6ef276ef046eee26eebf6ee9d6ee7b6ee586ee366ee1,
        0x46edf26edd16edaf6ed8d6ed6c6ed4a6ed296ed086ece76ecc66eca56ec846ec,
        0x636ec436ec226ec026ebe16ebc16eba16eb816eb616eb416eb216eb016eae16e,
        0xac26eaa26ea836ea646ea446ea256ea066e9e76e9c86e9a96e98b6e96c6e94d6,
        0xe92f6e9116e8f26e8d46e8b66e8986e87a6e85c6e83e6e8216e8036e7e56e7c8,
        0x6e7ab6e78d6e7706e7536e7366e7196e6fc6e6df6e6c26e6a66e6896e66d6e65,
        0x06e6346e6186e5fb6e5df6e5c36e5a76e58b6e56f6e5546e5386e51d6e5016e4,
        0xe66e4ca6e4af6e4946e4796e45e6e4436e4286e40d6e3f26e3d76e3bd6e3a26e,
        0x3886e36d6e3536e3396e31f6e3056e2eb6e2d16e2b76e29d6e2836e2696e2506,
        0xe2366e21d6e2036e1ea6e1d16e1b86e19f6e1866e16d6e1546e13b6e1226e109,
        0x6e0f16e0d86e0c06e0a76e08f6e0776e05e6e0466e02e6e0166dffe6dfe66dfc,
        0xf6dfb76df9f6df886df706df586df416df2a6df126defb6dee46decd6deb66de,
        0x9f6de886de716de5b6de446de2d6de176de006ddea6ddd36ddbd6dda76dd916d,
        0xd7a6dd646dd4e6dd386dd236dd0d6dcf76dce16dccc6dcb66dca16dc8b6dc766,
        0xdc606dc4b6dc366dc216dc0c6dbf76dbe26dbcd6dbb86dba36db8f6db7a6db65,
        0x6db516db3c6db286db146daff6daeb6dad76dac36daaf6da9b6da876da736da5,
        0xf6da4c6da386da246da116d9fd6d9ea6d9d66d9c36d9b06d99c6d9896d9766d9,
        0x636d9506d93d6d92a6d9176d9056d8f26d8df6d8cd6d8ba6d8a86d8956d8836d,
        0x8716d85e6d84c6d83a6d8286d8166d8046d7f26d7e06d7ce6d7bd6d7ab6d7996,
        0xd7886d7766d7656d7536d7426d7316d71f6d70e6d6fd6d6ec6d6db6d6ca6d6b9,
        0x6d6a86d6976d6876d6766d6656d6556d6446d6346d6236d6136d6036d5f26d5e,
        0x26d5d26d5c26d5b26d5a26d5926d5826d5726d5626d5536d5436d5336d5246d5,
        0x146d5056d4f56d4e66d4d76d4c86d4b86d4a96d49a6d48b6d47c6d46d6d45e6d,
        0x44f6d4416d4326d4236d4156d4066d3f86d3e96d3db6d3cc6d3be6d3b06d3a26,
        0xd3936d3856d3776d3696d35b6d34e6d3406d3326d3246d3176d3096d2fb6d2ee,
        0x6d2e06d2d36d2c66d2b86d2ab6d29e6d2916d2836d2766d2696d25c6d2506d24,
        0x36d2366d2296d21c6d2106d2036d1f76d1ea6d1de6d1d16d1c56d1b96d1ac6d1,
        0xa06d1946d1886d17c6d1706d1646d1586d14c6d1406d1356d1296d11d6d1126d,
        0x1066d0fb6d0ef6d0e46d0d96d0cd6d0c26d0b76d0ac6d0a16d0966d08b6d0806,
        0xd0756d06a6d05f6d0556d04a6d03f6d0356d02a6d0206d0156d00b6d0016cff6,
        0x6cfec6cfe26cfd86cfce6cfc46cfba6cfb06cfa66cf9c6cf926cf896cf7f6cf7,
        0x56cf6c6cf626cf596cf506cf466cf3d6cf346cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ceda6ced16cec86cec06ceb76ceaf6cea66ce9e6ce956c,
        0xe8d6ce856ce7d6ce756ce6c6ce646ce5c6ce546ce4d6ce456ce3d6ce356ce2d6,
        0xce266ce1e6ce176ce0f6ce086ce006cdf96cdf26cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdac6cda56cd9e6cd986cd916cd8b6cd846cd7e6cd7,
        0x76cd716cd6b6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd246cd1e6cd186cd136cd0e6cd086cd036ccfe6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7c6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 217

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
        checkHeight grid (reachTick 147 217) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 217 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 217 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 217 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 217 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 217 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 217 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 217 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P217
