import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbe97bba57bb357ba9b7b9d97b8f67b7ee7b6ca7b58c7b4377b2cd7b15,
        0x57afd07ae3e7aca47ab067a9627a7be7a6177a4707a2ca7a12879f8879dea79c,
        0x5079abc7992b797a079618794977931b791a47903278ec778d5f78bfe78aa278,
        0x94b787f9786ac7856478421782e3781aa7807577f4477e1977cf177bce77aae7,
        0x79937787c77769776597754d77445773407723f771417704776f4f76e5b76d6a,
        0x76c7c76b9176aa8769c3768e0768007672376648765707649a763c7762f67622,
        0x77615a7609075fc875f0275e3f75d7d75cbd75bff75b4475a8a759d27591b758,
        0x67757b47570375654755a6754fa75450753a7753007525a751b6751137507274,
        0xfd274f3474e9674dfb74d6074cc774c2f74b9974b0374a6f749dc7494a748ba7,
        0x482a7479c7470f74683745f87456e744e57445d743d774351742cc74248741c5,
        0x74143740c27404273fc373f4573ec773e4b73dcf73d5473cda73c6173be973b7,
        0x273afb73a8573a107399c73928738b573843737d273761736f17368273613735,
        0xa573538734cc73460733f57338a73320732b77324e731e67317f73118730b273,
        0x04c72fe772f8372f1f72ebc72e5972df772d9572d3472cd372c7372c1472bb57,
        0x2b5672af872a9b72a3e729e2729867292a728cf728757281b727c1727687270f,
        0x726b77265f72608725b17255b72505724af7245a72405723b17235d72309722b,
        0x67226472211721c07216e7211d720cc7207c7202c71fdc71f8d71f3e71ef071e,
        0xa271e5471e0671db971d6d71d2071cd471c8971c3d71bf271ba871b5d71b1371,
        0xaca71a8071a37719ef719a67195e71916718cf7188871841717fa717b47176e7,
        0x1728716e37169e7165971614715d07158c7154971505714c27147f7143d713fa,
        0x713b87137771335712f4712b37127271232711f1711b17117271132710f3710b,
        0x4710757103770ff970fbb70f7d70f3f70f0270ec570e8870e4c70e0f70dd370d,
        0x9770d5b70d2070ce570caa70c6f70c3470bfa70bc070b8670b4c70b1370ad970,
        0xaa070a6770a2f709f6709be709867094e70916708df708a77087070839708037,
        0x07cc70796707607072a706f4706be70689706547061f705ea705b5705817054d,
        0x70518704e5704b17047d7044a70417703e3703b17037e7034b70319702e7702b,
        0x5702837025170220701ee701bd7018c7015b7012a700fa700c97009970069700,
        0x39700096ffda6ffaa6ff7b6ff4c6ff1d6feee6febf6fe906fe626fe346fe066f,
        0xdd86fdaa6fd7c6fd4f6fd216fcf46fcc76fc9a6fc6d6fc406fc146fbe76fbbb6,
        0xfb8f6fb636fb376fb0b6fae06fab46fa896fa5e6fa336fa086f9dd6f9b26f988,
        0x6f95d6f9336f9096f8df6f8b56f88b6f8626f8386f80f6f7e56f7bc6f7936f76,
        0xa6f7426f7196f6f06f6c86f6a06f6786f6506f6286f6006f5d86f5b16f5896f5,
        0x626f53b6f5136f4ec6f4c66f49f6f4786f4526f42b6f4056f3df6f3b96f3936f,
        0x36d6f3476f3216f2fc6f2d66f2b16f28c6f2676f2426f21d6f1f86f1d36f1af6,
        0xf18a6f1666f1426f11e6f0f96f0d66f0b26f08e6f06a6f0476f0236f0006efdd,
        0x6efba6ef976ef746ef516ef2e6ef0b6eee96eec66eea46ee826ee606ee3e6ee1,
        0xc6edfa6edd86edb66ed956ed736ed526ed316ed0f6ecee6eccd6ecac6ec8b6ec,
        0x6b6ec4a6ec296ec096ebe96ebc86eba86eb886eb686eb486eb286eb086eae96e,
        0xac96eaaa6ea8a6ea6b6ea4c6ea2d6ea0e6e9ef6e9d06e9b16e9926e9746e9556,
        0xe9376e9186e8fa6e8dc6e8be6e89f6e8826e8646e8466e8286e80a6e7ed6e7cf,
        0x6e7b26e7956e7786e75a6e73d6e7206e7036e6e76e6ca6e6ad6e6916e6746e65,
        0x86e63b6e61f6e6036e5e76e5cb6e5af6e5936e5776e55b6e5406e5246e5086e4,
        0xed6e4d26e4b66e49b6e4806e4656e44a6e42f6e4146e3fa6e3df6e3c46e3aa6e,
        0x38f6e3756e35b6e3406e3266e30c6e2f26e2d86e2be6e2a46e28b6e2716e2576,
        0xe23e6e2246e20b6e1f26e1d86e1bf6e1a66e18d6e1746e15b6e1426e1296e111,
        0x6e0f86e0e06e0c76e0af6e0966e07e6e0666e04e6e0366e01d6e0066dfee6dfd,
        0x66dfbe6dfa66df8f6df776df606df486df316df1a6df026deeb6ded46debd6de,
        0xa66de8f6de786de626de4b6de346de1e6de076ddf16ddda6ddc46ddae6dd986d,
        0xd816dd6b6dd556dd3f6dd2a6dd146dcfe6dce86dcd36dcbd6dca86dc926dc7d6,
        0xdc676dc526dc3d6dc286dc136dbfe6dbe96dbd46dbbf6dbaa6db966db816db6c,
        0x6db586db436db2f6db1b6db066daf26dade6daca6dab66daa26da8e6da7a6da6,
        0x66da526da3f6da2b6da176da046d9f06d9dd6d9ca6d9b66d9a36d9906d97d6d9,
        0x6a6d9576d9446d9316d91e6d90b6d8f96d8e66d8d36d8c16d8ae6d89c6d8896d,
        0x8776d8656d8536d8406d82e6d81c6d80a6d7f86d7e76d7d56d7c36d7b16d7a06,
        0xd78e6d77d6d76b6d75a6d7486d7376d7266d7146d7036d6f26d6e16d6d06d6bf,
        0x6d6ae6d69e6d68d6d67c6d66b6d65b6d64a6d63a6d6296d6196d6096d5f86d5e,
        0x86d5d86d5c86d5b86d5a86d5986d5886d5786d5686d5596d5496d5396d52a6d5,
        0x1a6d50b6d4fb6d4ec6d4dd6d4cd6d4be6d4af6d4a06d4916d4826d4736d4646d,
        0x4556d4466d4386d4296d41a6d40c6d3fd6d3ef6d3e06d3d26d3c46d3b56d3a76,
        0xd3996d38b6d37d6d36f6d3616d3536d3456d3376d32a6d31c6d30e6d3016d2f3,
        0x6d2e66d2d86d2cb6d2be6d2b06d2a36d2966d2896d27c6d26f6d2626d2556d24,
        0x86d23b6d22e6d2226d2156d2086d1fc6d1ef6d1e36d1d66d1ca6d1be6d1b16d1,
        0xa56d1996d18d6d1816d1756d1696d15d6d1516d1456d13a6d12e6d1226d1176d,
        0x10b6d1006d0f46d0e96d0dd6d0d26d0c76d0bc6d0b16d0a56d09a6d08f6d0846,
        0xd07a6d06f6d0646d0596d04e6d0446d0396d02f6d0246d01a6d00f6d0056cffb,
        0x6cff16cfe66cfdc6cfd26cfc86cfbe6cfb46cfaa6cfa06cf976cf8d6cf836cf7,
        0xa6cf706cf666cf5d6cf546cf4a6cf416cf386cf2e6cf256cf1c6cf136cf0a6cf,
        0x016cef86ceef6cee66cede6ced56cecc6cec46cebb6ceb26ceaa6cea26ce996c,
        0xe916ce896ce806ce786ce706ce686ce606ce586ce506ce486ce406ce396ce316,
        0xce296ce226ce1a6ce136ce0b6ce046cdfc6cdf56cdee6cde76cddf6cdd86cdd1,
        0x6cdca6cdc36cdbc6cdb66cdaf6cda86cda16cd9b6cd946cd8d6cd876cd816cd7,
        0xa6cd746cd6e6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd326cd,
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd056cd006ccfb6ccf66ccf06cceb6c,
        0xce66cce16ccdc6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbf57bbc77bb6d7bae87ba3a7b9677b8717b75b7b62a7b4e07b3807b20f7b09,
        0x07af047ad6f7abd27aa317a88d7a6e87a5417a39a7a1f77a05579eb679d1a79b,
        0x84799f179863796da79555793d77925d790e978f7b78e1178cad78b4e789f578,
        0x8a07875178606784c178381782457810e77fdb77ead77d8377c5e77b3d77a1f7,
        0x7906777f1776e0775d2774c8773c2772bf771bf770c376fca76ed476de276cf2,
        0x76c0676b1c76a35769517687076791766b5765db76504764307635e7628e761c,
        0x0760f57602c75f6575ea075ddd75d1d75c5e75ba175ae675a2d75976758c1758,
        0x0d7575b756ab755fd75550754a5753fb75353752ad7520875164750c27502274,
        0xf8274ee574e4874dad74d1374c7b74be474b4e74ab974a257499374902748727,
        0x47e374755746c97463d745b374529744a17441a743937430e7428a7420674184,
        0x74103740827400273f8473f0673e8973e0d73d9273d1773c9e73c2573bad73b3,
        0x673ac073a4a739d673962738ee7387c7380a7379973729736b97364a735dc735,
        0x6f73502734967342a733bf73355732eb732827321a731b27314b730e57307f73,
        0x01a72fb572f5172eed72e8a72e2872dc672d6472d0372ca372c4372be472b857,
        0x2b2772aca72a6c72a10729b372958728fd728a272847727ee727947273b726e3,
        0x7268b72633725dc7258672530724da724847242f723db7238772333722e07228,
        0xd7223a721e87219772145720f4720a4720547200471fb571f6671f1771ec971e,
        0x7b71e2d71de071d9371d4671cfa71cae71c6371c1871bcd71b8271b3871aee71,
        0xaa571a5c71a13719ca719827193a718f2718ab718647181d717d7717917174b7,
        0x1706716c07167b71637715f2715ae7156a71527714e4714a17145e7141b713d9,
        0x713977135671314712d3712927125271211711d1711927115271113710d47109,
        0x5710567101870fda70f9c70f5e70f2170ee370ea770e6a70e2d70df170db570d,
        0x7970d3e70d0270cc770c8c70c5270c1770bdd70ba370b6970b2f70af670abd70,
        0xa8470a4b70a12709da709a27096a70932708fa708c37088c708557081e707e77,
        0x07b17077b707457070f706d9706a47066e7063970604705d07059b7056770532,
        0x704fe704cb704977046370430703fd703ca70397703657033270300702ce7029,
        0xc7026a7023870207701d6701a4701737014370112700e1700b17008170051700,
        0x216fff16ffc26ff926ff636ff346ff056fed66fea86fe796fe4b6fe1d6fdef6f,
        0xdc16fd936fd656fd386fd0a6fcdd6fcb06fc836fc576fc2a6fbfd6fbd16fba56,
        0xfb796fb4d6fb216faf56faca6fa9f6fa736fa486fa1d6f9f26f9c86f99d6f973,
        0x6f9486f91e6f8f46f8ca6f8a06f8766f84d6f8236f7fa6f7d16f7a86f77f6f75,
        0x66f72d6f7056f6dc6f6b46f68c6f6646f63c6f6146f5ec6f5c46f59d6f5756f5,
        0x4e6f5276f5006f4d96f4b26f48b6f4656f43e6f4186f3f26f3cc6f3a66f3806f,
        0x35a6f3346f30f6f2e96f2c46f29e6f2796f2546f22f6f20a6f1e66f1c16f19d6,
        0xf1786f1546f1306f10c6f0e86f0c46f0a06f07c6f0596f0356f0126efee6efcb,
        0x6efa86ef856ef626ef3f6ef1d6eefa6eed86eeb56ee936ee716ee4f6ee2d6ee0,
        0xb6ede96edc76eda66ed846ed636ed416ed206ecff6ecde6ecbd6ec9c6ec7b6ec,
        0x5a6ec3a6ec196ebf96ebd86ebb86eb986eb786eb586eb386eb186eaf96ead96e,
        0xab96ea9a6ea7b6ea5b6ea3c6ea1d6e9fe6e9df6e9c06e9a26e9836e9646e9466,
        0xe9276e9096e8eb6e8cd6e8ae6e8906e8736e8556e8376e8196e7fc6e7de6e7c1,
        0x6e7a36e7866e7696e74c6e72f6e7126e6f56e6d86e6bc6e69f6e6826e6666e64,
        0x96e62d6e6116e5f56e5d96e5bd6e5a16e5856e5696e54d6e5326e5166e4fb6e4,
        0xdf6e4c46e4a96e48e6e4736e4586e43d6e4226e4076e3ec6e3d26e3b76e39c6e,
        0x3826e3686e34d6e3336e3196e2ff6e2e56e2cb6e2b16e2976e27e6e2646e24a6,
        0xe2316e2186e1fe6e1e56e1cc6e1b36e1996e1806e1676e14f6e1366e11d6e104,
        0x6e0ec6e0d36e0bb6e0a26e08a6e0726e05a6e0426e02a6e0126dffa6dfe26dfc,
        0xa6dfb26df9b6df836df6b6df546df3d6df256df0e6def76dee06dec96deb26de,
        0x9b6de846de6d6de566de406de296de126ddfc6dde66ddcf6ddb96dda36dd8d6d,
        0xd766dd606dd4a6dd356dd1f6dd096dcf36dcdd6dcc86dcb26dc9d6dc876dc726,
        0xdc5d6dc486dc326dc1d6dc086dbf36dbde6dbc96dbb56dba06db8b6db776db62,
        0x6db4e6db396db256db106dafc6dae86dad46dac06daac6da986da846da706da5,
        0xc6da486da356da216da0e6d9fa6d9e76d9d36d9c06d9ad6d9996d9866d9736d9,
        0x606d94d6d93a6d9276d9156d9026d8ef6d8dd6d8ca6d8b76d8a56d8936d8806d,
        0x86e6d85c6d84a6d8376d8256d8136d8016d7f06d7de6d7cc6d7ba6d7a86d7976,
        0xd7856d7746d7626d7516d7406d72e6d71d6d70c6d6fb6d6ea6d6d96d6c86d6b7,
        0x6d6a66d6956d6846d6746d6636d6536d6426d6326d6216d6116d6016d5f06d5e,
        0x06d5d06d5c06d5b06d5a06d5906d5806d5706d5606d5516d5416d5326d5226d5,
        0x126d5036d4f46d4e46d4d56d4c66d4b76d4a76d4986d4896d47a6d46b6d45d6d,
        0x44e6d43f6d4306d4226d4136d4046d3f66d3e86d3d96d3cb6d3bd6d3ae6d3a06,
        0xd3926d3846d3766d3686d35a6d34c6d33e6d3306d3236d3156d3076d2fa6d2ec,
        0x6d2df6d2d26d2c46d2b76d2aa6d29c6d28f6d2826d2756d2686d25b6d24e6d24,
        0x16d2356d2286d21b6d20f6d2026d1f56d1e96d1dd6d1d06d1c46d1b86d1ab6d1,
        0x9f6d1936d1876d17b6d16f6d1636d1576d14b6d13f6d1346d1286d11c6d1116d,
        0x1056d0fa6d0ee6d0e36d0d86d0cc6d0c16d0b66d0ab6d0a06d0956d08a6d07f6,
        0xd0746d0696d05f6d0546d0496d03f6d0346d0296d01f6d0156d00a6d0006cff6,
        0x6cfeb6cfe16cfd76cfcd6cfc36cfb96cfaf6cfa56cf9c6cf926cf886cf7e6cf7,
        0x56cf6b6cf626cf586cf4f6cf466cf3c6cf336cf2a6cf216cf186cf0e6cf056ce,
        0xfc6cef46ceeb6cee26ced96ced06cec86cebf6ceb76ceae6cea66ce9d6ce956c,
        0xe8d6ce846ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3c6ce356ce2d6,
        0xce256ce1e6ce166ce0f6ce076ce006cdf96cdf16cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdab6cda56cd9e6cd976cd916cd8a6cd846cd7d6cd7,
        0x76cd716cd6a6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd346cd2f6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 207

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
        checkHeight grid (reachTick 147 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 207 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 207 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 207 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 207 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 207 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 207 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P207
