import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3f57a3d67a3a17a3587a2fb7a28d7a20a7a1777a0d47a02179f6079e9,
        0x379db979cd479be479aed799ee798e8797dc796ca795b47949c7938079261791,
        0x407901f78efd78dda78cb778b9478a72789527883278714785f6784db783c278,
        0x2ab781967808277f7177e6377d5777c4d77b4577a407793e7783e77740776457,
        0x754c774567736377271771837709676fac76ec576ddf76cfc76c1c76b3d76a61,
        0x76987768b0767da76707766357656676499763ce763047623d76178760b475ff,
        0x375f3375e7575db975cfe75c4675b8f75ad975a2575973758c37581475767756,
        0xbb7561175568754c17541b75376752d37523175191750f27505474fb874f1d74,
        0xe8374dea74d5374cbd74c2774b9474b0174a6f749df7494f748c174834747a87,
        0x471d746937460a74582744fb74475743ef7436b742e874266741e474164740e4,
        0x7406673fe873f6b73eef73e7373df973d7f73d0773c8e73c1773ba173b2b73ab,
        0x673a42739ce7395c738ea73878738087379873728736ba7364c735df73572735,
        0x067349b73431733c77335d732f47328c73225731be73158730f27308d7302872,
        0xfc472f6072efe72e9b72e3972dd872d7772d1772cb772c5872bf972b9b72b3d7,
        0x2ae072a8472a27729cc7297072916728bb7286172808727af72757726ff726a7,
        0x72650725f9725a37254d724f7724a27244e723fa723a672352722ff722ad7225,
        0xb72209721b77216672116720c5720757202671fd771f8871f3a71eeb71e9e71e,
        0x5071e0371db771d6a71d1e71cd371c8771c3c71bf271ba771b5d71b1471aca71,
        0xa8171a38719f0719a87196071919718d17188a71844717fe717b8717727172c7,
        0x16e7716a27165e7161a715d6715927154e7150b714c8714867144371401713bf,
        0x7137e7133d712fb712bb7127a7123a711fa711ba7117a7113b710fc710bd7107,
        0xf710407100270fc570f8770f4a70f0c70ecf70e9370e5670e1a70dde70da270d,
        0x6770d2b70cf070cb570c7b70c4070c0670bcc70b9270b5970b1f70ae670aad70,
        0xa7470a3c70a03709cb709937095b70924708ec708b57087e7084770811707da7,
        0x07a47076e7073870702706cd70698706627062e705f9705c4705907055c70528,
        0x704f4704c07048d7045970426703f3703c07038e7035b70329702f7702c57029,
        0x37026170230701fe701cd7019c7016b7013b7010a700da700aa700797004a700,
        0x1a6ffea6ffbb6ff8c6ff5c6ff2d6feff6fed06fea16fe736fe456fe176fde96f,
        0xdbb6fd8d6fd606fd326fd056fcd86fcab6fc7e6fc526fc256fbf96fbcd6fba06,
        0xfb746fb496fb1d6faf16fac66fa9b6fa6f6fa446fa1a6f9ef6f9c46f99a6f96f,
        0x6f9456f91b6f8f16f8c76f89d6f8746f84a6f8216f7f76f7ce6f7a56f77c6f75,
        0x46f72b6f7036f6da6f6b26f68a6f6626f63a6f6126f5ea6f5c36f59b6f5746f5,
        0x4d6f5266f4ff6f4d86f4b16f48a6f4646f43d6f4176f3f16f3cb6f3a56f37f6f,
        0x3596f3346f30e6f2e96f2c36f29e6f2796f2546f22f6f20a6f1e66f1c16f19d6,
        0xf1786f1546f1306f10c6f0e86f0c46f0a06f07d6f0596f0366f0126efef6efcc,
        0x6efa96ef866ef636ef406ef1e6eefb6eed96eeb66ee946ee726ee506ee2e6ee0,
        0xc6edea6edc96eda76ed856ed646ed436ed226ed006ecdf6ecbe6ec9e6ec7d6ec,
        0x5c6ec3c6ec1b6ebfb6ebda6ebba6eb9a6eb7a6eb5a6eb3a6eb1b6eafb6eadb6e,
        0xabc6ea9c6ea7d6ea5e6ea3f6ea206ea016e9e26e9c36e9a46e9856e9676e9486,
        0xe92a6e90c6e8ed6e8cf6e8b16e8936e8756e8586e83a6e81c6e7ff6e7e16e7c4,
        0x6e7a66e7896e76c6e74f6e7326e7156e6f86e6db6e6bf6e6a26e6866e6696e64,
        0xd6e6316e6146e5f86e5dc6e5c06e5a46e5886e56d6e5516e5356e51a6e4fe6e4,
        0xe36e4c86e4ac6e4916e4766e45b6e4406e4256e40b6e3f06e3d56e3bb6e3a06e,
        0x3866e36c6e3516e3376e31d6e3036e2e96e2cf6e2b56e29b6e2826e2686e24f6,
        0xe2356e21c6e2026e1e96e1d06e1b76e19e6e1856e16c6e1536e13a6e1216e109,
        0x6e0f06e0d86e0bf6e0a76e08e6e0766e05e6e0466e02e6e0166dffe6dfe66dfc,
        0xe6dfb76df9f6df876df706df586df416df2a6df136defb6dee46decd6deb66de,
        0x9f6de886de726de5b6de446de2e6de176de016ddea6ddd46ddbe6dda76dd916d,
        0xd7b6dd656dd4f6dd396dd236dd0e6dcf86dce26dccd6dcb76dca26dc8c6dc776,
        0xdc616dc4c6dc376dc226dc0d6dbf86dbe36dbce6dbb96dba56db906db7b6db67,
        0x6db526db3e6db296db156db016daed6dad96dac46dab06da9c6da896da756da6,
        0x16da4d6da3a6da266da126d9ff6d9eb6d9d86d9c56d9b16d99e6d98b6d9786d9,
        0x656d9526d93f6d92c6d9196d9076d8f46d8e16d8cf6d8bc6d8aa6d8976d8856d,
        0x8736d8616d84e6d83c6d82a6d8186d8066d7f46d7e36d7d16d7bf6d7ad6d79c6,
        0xd78a6d7796d7676d7566d7446d7336d7226d7116d7006d6ef6d6de6d6cd6d6bc,
        0x6d6ab6d69a6d6896d6796d6686d6576d6476d6366d6266d6166d6056d5f56d5e,
        0x56d5d56d5c56d5b56d5a56d5956d5856d5756d5656d5566d5466d5366d5276d5,
        0x176d5086d4f86d4e96d4da6d4ca6d4bb6d4ac6d49d6d48e6d47f6d4706d4616d,
        0x4526d4446d4356d4266d4186d4096d3fb6d3ec6d3de6d3cf6d3c16d3b36d3a56,
        0xd3976d3886d37a6d36c6d35f6d3516d3436d3356d3276d31a6d30c6d2fe6d2f1,
        0x6d2e36d2d66d2c96d2bb6d2ae6d2a16d2946d2876d27a6d26d6d2606d2536d24,
        0x66d2396d22c6d2206d2136d2066d1fa6d1ed6d1e16d1d46d1c86d1bc6d1b06d1,
        0xa36d1976d18b6d17f6d1736d1676d15b6d14f6d1446d1386d12c6d1216d1156d,
        0x1096d0fe6d0f36d0e76d0dc6d0d16d0c56d0ba6d0af6d0a46d0996d08e6d0836,
        0xd0786d06d6d0636d0586d04d6d0436d0386d02d6d0236d0196d00e6d0046cffa,
        0x6cfef6cfe56cfdb6cfd16cfc76cfbd6cfb36cfa96cf9f6cf966cf8c6cf826cf7,
        0x96cf6f6cf656cf5c6cf536cf496cf406cf376cf2d6cf246cf1b6cf126cf096cf,
        0x006cef76ceee6cee56cedd6ced46cecb6cec36ceba6ceb26cea96cea16ce986c,
        0xe906ce886ce806ce776ce6f6ce676ce5f6ce576ce4f6ce476ce406ce386ce306,
        0xce296ce216ce196ce126ce0a6ce036cdfc6cdf46cded6cde66cddf6cdd86cdd1,
        0x6cdca6cdc36cdbc6cdb56cdae6cda76cda16cd9a6cd946cd8d6cd876cd806cd7,
        0xa6cd736cd6d6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd316cd,
        0x2b6cd266cd206cd1b6cd156cd106cd0a6cd056cd006ccfa6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd26ccce6ccc96ccc46ccc06ccbb6ccb76ccb26ccae6,
        0xcca96cca56cca16cc9d6cc996cc956cc906cc8d6cc896cc856cc816cc7d6cc79,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5b6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc466cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3fb7a3e67a3bb7a37d7a3297a2c47a24b7a1c07a1257a07a79fc079ef979e2,
        0x579d4679c5b79b6879a6c7996a79861797527963e795277940d792ef791cf790,
        0xaf78f8d78e6a78d4778c2478b02789e1788c1787a278684785687844e7833578,
        0x21f7810b77ff977ee977ddc77cd177bc877ac2779be778bd777be776c2775c87,
        0x74d0773dc772e9771f97710c7702076f3876e5176d6d76c8b76bac76acf769f4,
        0x7691b76844767707669d765cd764ff7643376368762a0761da761157605375f9,
        0x275ed375e1675d5b75ca175bea75b3375a7f759cc7591b7586b757bd75711756,
        0x66755bc755147546d753c87532475282751e175141750a37500674f6a74ecf74,
        0xe3674d9e74d0774c7274bdd74b4a74ab874a2774997749087487a747ee747627,
        0x46d87464e745c57453e744b774432743ad74329742a774225741a474124740a5,
        0x7402773fa973f2d73eb173e3673dbc73d4373cca73c5373bdc73b6673af073a7,
        0xc73a087399573922738b173840737cf73760736f17368373615735a87353c734,
        0xd173466733fb7339273329732c073258731f17318b73125730bf7305a72ff672,
        0xf9272f2f72ecc72e6a72e0972da872d4772ce772c8872c2972bca72b6c72b0f7,
        0x2ab272a55729f97299e72943728e87288e72835727db727837272b726d37267b,
        0x72624725ce7257872522724cd7247872424723d07237c72329722d6722847223,
        0x2721e07218f7213e720ed7209d7204e71ffe71faf71f6171f1271ec471e7771e,
        0x2a71ddd71d9071d4471cf871cad71c6271c1771bcc71b8271b3871aef71aa671,
        0xa5d71a14719cc719847193c718f5718ae7186771821717da717957174f7170a7,
        0x16c5716807163c715f8715b4715707152d714ea714a77146471422713e07139f,
        0x7135d7131c712db7129a7125a7121a711da7119a7115b7111c710dd7109e7106,
        0x07102170fe370fa670f6870f2b70eee70eb170e7570e3870dfc70dc070d8570d,
        0x4970d0e70cd370c9870c5d70c2370be970baf70b7570b3c70b0270ac970a9070,
        0xa5870a1f709e7709af709777093f70908708d170899708637082c707f5707bf7,
        0x0789707537071d706e8706b27067d7064870613705de705aa70576705427050e,
        0x704da704a670473704407040c703da703a7703747034270310702de702ac7027,
        0xa7024870217701e6701b5701847015370122700f2700c2700917006270032700,
        0x026ffd36ffa36ff746ff456ff166fee76feb96fe8a6fe5c6fe2e6fe006fdd26f,
        0xda46fd776fd496fd1c6fcef6fcc26fc956fc686fc3b6fc0f6fbe36fbb66fb8a6,
        0xfb5f6fb336fb076fadc6fab06fa856fa5a6fa2f6fa046f9d96f9af6f9846f95a,
        0x6f9306f9066f8dc6f8b26f8886f85f6f8356f80c6f7e36f7ba6f7916f7686f73,
        0xf6f7176f6ee6f6c66f69e6f6766f64e6f6266f5fe6f5d76f5af6f5886f5606f5,
        0x396f5126f4eb6f4c46f49e6f4776f4516f42a6f4046f3de6f3b86f3926f36c6f,
        0x3466f3216f2fb6f2d66f2b16f28c6f2676f2426f21d6f1f86f1d36f1af6f18a6,
        0xf1666f1426f11e6f0fa6f0d66f0b26f08e6f06b6f0476f0246f0016efdd6efba,
        0x6ef976ef756ef526ef2f6ef0c6eeea6eec86eea56ee836ee616ee3f6ee1d6edf,
        0xb6edd96edb86ed966ed756ed536ed326ed116ecf06eccf6ecae6ec8d6ec6d6ec,
        0x4c6ec2b6ec0b6ebeb6ebca6ebaa6eb8a6eb6a6eb4a6eb2a6eb0b6eaeb6eacb6e,
        0xaac6ea8d6ea6d6ea4e6ea2f6ea106e9f16e9d26e9b36e9956e9766e9586e9396,
        0xe91b6e8fd6e8de6e8c06e8a26e8846e8676e8496e82b6e80d6e7f06e7d26e7b5,
        0x6e7986e77b6e75e6e7406e7246e7076e6ea6e6cd6e6b06e6946e6776e65b6e63,
        0xf6e6226e6066e5ea6e5ce6e5b26e5966e57a6e55f6e5436e5286e50c6e4f16e4,
        0xd56e4ba6e49f6e4846e4696e44e6e4336e4186e3fd6e3e36e3c86e3ae6e3936e,
        0x3796e35e6e3446e32a6e3106e2f66e2dc6e2c26e2a86e28f6e2756e25b6e2426,
        0xe2286e20f6e1f66e1dc6e1c36e1aa6e1916e1786e15f6e1466e12e6e1156e0fc,
        0x6e0e46e0cb6e0b36e09b6e0826e06a6e0526e03a6e0226e00a6dff26dfda6dfc,
        0x26dfab6df936df7c6df646df4d6df356df1e6df076def06ded96dec26deab6de,
        0x946de7d6de666de506de396de226de0c6ddf56dddf6ddc96ddb26dd9c6dd866d,
        0xd706dd5a6dd446dd2e6dd186dd036dced6dcd76dcc26dcac6dc976dc816dc6c6,
        0xdc576dc426dc2d6dc176dc026dbee6dbd96dbc46dbaf6db9a6db866db716db5d,
        0x6db486db346db1f6db0b6daf76dae36dacf6daba6daa66da936da7f6da6b6da5,
        0x76da436da306da1c6da096d9f56d9e26d9ce6d9bb6d9a86d9956d9826d96f6d9,
        0x5c6d9496d9366d9236d9106d8fd6d8eb6d8d86d8c66d8b36d8a16d88e6d87c6d,
        0x86a6d8576d8456d8336d8216d80f6d7fd6d7eb6d7da6d7c86d7b66d7a56d7936,
        0xd7816d7706d75e6d74d6d73c6d72b6d7196d7086d6f76d6e66d6d56d6c46d6b3,
        0x6d6a26d6926d6816d6706d6606d64f6d63f6d62e6d61e6d60d6d5fd6d5ed6d5d,
        0xd6d5cd6d5bd6d5ad6d59d6d58d6d57d6d56d6d55d6d54e6d53e6d52e6d51f6d5,
        0x0f6d5006d4f16d4e16d4d26d4c36d4b46d4a56d4966d4876d4786d4696d45a6d,
        0x44b6d43c6d42e6d41f6d4106d4026d3f36d3e56d3d76d3c86d3ba6d3ac6d39e6,
        0xd3906d3816d3736d3656d3586d34a6d33c6d32e6d3206d3136d3056d2f86d2ea,
        0x6d2dd6d2cf6d2c26d2b56d2a76d29a6d28d6d2806d2736d2666d2596d24c6d23,
        0xf6d2336d2266d2196d20d6d2006d1f46d1e76d1db6d1ce6d1c26d1b66d1a96d1,
        0x9d6d1916d1856d1796d16d6d1616d1556d14a6d13e6d1326d1266d11b6d10f6d,
        0x1046d0f86d0ed6d0e26d0d66d0cb6d0c06d0b56d0aa6d09e6d0936d0886d07e6,
        0xd0736d0686d05d6d0526d0486d03d6d0336d0286d01e6d0136d0096cfff6cff4,
        0x6cfea6cfe06cfd66cfcc6cfc26cfb86cfae6cfa46cf9a6cf916cf876cf7d6cf7,
        0x46cf6a6cf616cf576cf4e6cf456cf3b6cf326cf296cf206cf176cf0e6cf056ce,
        0xfc6cef36ceea6cee16ced86ced06cec76cebe6ceb66cead6cea56ce9d6ce946c,
        0xe8c6ce846ce7b6ce736ce6b6ce636ce5b6ce536ce4b6ce446ce3c6ce346ce2c6,
        0xce256ce1d6ce166ce0e6ce076cdff6cdf86cdf16cdea6cde26cddb6cdd46cdcd,
        0x6cdc66cdbf6cdb86cdb26cdab6cda46cd9d6cd976cd906cd8a6cd836cd7d6cd7,
        0x76cd706cd6a6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd346cd2e6cd,
        0x296cd236cd1d6cd186cd126cd0d6cd086cd026ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccb6ccc76ccc26ccbd6ccb96ccb46ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc976cc926cc8e6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc706cc6d6cc696cc666cc636cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 201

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
        checkHeight grid (reachTick 147 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 201 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 201 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 201 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 201 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 201 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 201 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P201
