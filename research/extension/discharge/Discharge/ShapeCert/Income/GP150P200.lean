import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ff979fe479fc279f9279f5479f0b79eb479e5179de379d6979ce579c5,
        0x779bc079b1f79a76799c57990e798507978b796c1795f27951f794487936d792,
        0x8f791ae790cb78fe678eff78e1778d2e78c4478b5a78a6f7898478899787af78,
        0x6c4785db784f27840a783227823c781577807377f9077eaf77dcf77cf077c137,
        0x7b3777a5d77984778ad777d777704776317756077491773c4772f87722e77165,
        0x7709e76fd976f1576e5376d9376cd476c1676b5b76aa0769e8769317687b767c,
        0x77671476663765b37650576458763ac7630276259761b27610c7606775fc475f,
        0x2275e8175de275d4375ca675c0a75b7075ad675a3e759a7759117587c757e875,
        0x756756c475634755a57551675489753fd75372752e77525e751d67514f750c87,
        0x504374fbf74f3b74eb974e3774db674d3674cb774c3974bbb74b3f74ac374a48,
        0x749ce74955748dc74865747ee74778747027468d74619745a674534744c27445,
        0x1743e074371743027429374226741b97414c740e1740757400b73fa173f3873e,
        0xcf73e6773e0073d9973d3373ccd73c6873c0473ba073b3c73ad973a7773a1573,
        0x9b473954738f37389473835737d6737787371a736bd7366173604735a97354e7,
        0x34f3734997343f733e57338d73334732dc732857322e731d7731817312b730d5,
        0x730817302c72fd872f8472f3172ede72e8b72e3972de772d9672d4572cf572ca,
        0x472c5572c0572bb672b6772b1972acb72a7d72a30729e3729967294a728fe728,
        0xb3728677281c727d2727887273e726f4726ab7266272619725d1725897254172,
        0x4fa724b37246c72425723df72399723547230e722c97228572240721fc721b87,
        0x217472131720ee720ab720697202671fe471fa371f6171f2071edf71e9e71e5e,
        0x71e1e71dde71d9e71d5f71d2071ce171ca271c6471c2571be771baa71b6c71b2,
        0xf71af271ab571a7971a3c71a00719c4719897194d71912718d77189c71862718,
        0x27717ed717b37177a7174071707716ce716957165c71624715ec715b47157c71,
        0x5447150d714d67149f7146871431713fb713c47138e7135871323712ed712b87,
        0x12837124e71219711e4711b07117c7114871114710e0710ac710797104671013,
        0x70fe070fad70f7b70f4970f1670ee470eb370e8170e5070e1e70ded70dbc70d8,
        0xb70d5b70d2a70cfa70cc970c9970c6a70c3a70c0a70bdb70bac70b7c70b4d70b,
        0x1f70af070ac170a9370a6570a3770a09709db709ae709807095370925708f870,
        0x8cc7089f708727084670819707ed707c170795707697073e70712706e7706bb7,
        0x0690706657063a70610705e5705bb70590705667053c70512704e8704be70495,
        0x7046b7044270419703f0703c77039e703757034d70324702fc702d4702ac7028,
        0x47025c702347020c701e5701be701967016f7014870121700fa700d4700ad700,
        0x87700607003a700146ffee6ffc86ffa26ff7c6ff576ff316ff0c6fee76fec26f,
        0xe9d6fe786fe536fe2e6fe096fde56fdc16fd9c6fd786fd546fd306fd0c6fce86,
        0xfcc56fca16fc7e6fc5a6fc376fc146fbf16fbce6fbab6fb886fb656fb436fb20,
        0x6fafe6fadc6faba6fa976fa756fa546fa326fa106f9ee6f9cd6f9ab6f98a6f96,
        0x96f9486f9276f9066f8e56f8c46f8a36f8836f8626f8426f8226f8016f7e16f7,
        0xc16f7a16f7816f7626f7426f7226f7036f6e36f6c46f6a56f6856f6666f6476f,
        0x6286f60a6f5eb6f5cc6f5ae6f58f6f5716f5526f5346f5166f4f86f4da6f4bc6,
        0xf49e6f4816f4636f4456f4286f40a6f3ed6f3d06f3b36f3966f3796f35c6f33f,
        0x6f3226f3056f2e96f2cc6f2b06f2936f2776f25b6f23f6f2226f2066f1eb6f1c,
        0xf6f1b36f1976f17c6f1606f1456f1296f10e6f0f36f0d86f0bc6f0a16f0876f0,
        0x6c6f0516f0366f01c6f0016efe66efcc6efb26ef976ef7d6ef636ef496ef2f6e,
        0xf156eefb6eee16eec86eeae6ee956ee7b6ee626ee486ee2f6ee166edfd6ede36,
        0xedca6edb26ed996ed806ed676ed4e6ed366ed1d6ed056ecec6ecd46ecbc6eca4,
        0x6ec8c6ec746ec5c6ec446ec2c6ec146ebfc6ebe56ebcd6ebb56eb9e6eb876eb6,
        0xf6eb586eb416eb2a6eb136eafc6eae56eace6eab76eaa06ea896ea736ea5c6ea,
        0x466ea2f6ea196ea036e9ec6e9d66e9c06e9aa6e9946e97e6e9686e9536e93d6e,
        0x9276e9116e8fc6e8e66e8d16e8bc6e8a66e8916e87c6e8676e8526e83d6e8286,
        0xe8136e7fe6e7e96e7d46e7c06e7ab6e7976e7826e76e6e7596e7456e7316e71d,
        0x6e7096e6f56e6e16e6cd6e6b96e6a56e6916e67d6e66a6e6566e6436e62f6e61,
        0xc6e6086e5f56e5e26e5cf6e5bc6e5a86e5956e5836e5706e55d6e54a6e5376e5,
        0x256e5126e4ff6e4ed6e4da6e4c86e4b66e4a36e4916e47f6e46d6e45b6e4496e,
        0x4376e4256e4136e4016e3f06e3de6e3cc6e3bb6e3a96e3986e3866e3756e3646,
        0xe3536e3416e3306e31f6e30e6e2fd6e2ec6e2db6e2cb6e2ba6e2a96e2996e288,
        0x6e2776e2676e2576e2466e2366e2266e2156e2056e1f56e1e56e1d56e1c56e1b,
        0x56e1a56e1966e1866e1766e1676e1576e1476e1386e1296e1196e10a6e0fb6e0,
        0xeb6e0dc6e0cd6e0be6e0af6e0a06e0916e0826e0746e0656e0566e0476e0396e,
        0x02a6e01c6e00d6dfff6dff16dfe26dfd46dfc66dfb86dfaa6df9c6df8e6df806,
        0xdf726df646df566df496df3b6df2d6df206df126df056def76deea6dedd6decf,
        0x6dec26deb56dea86de9b6de8e6de816de746de676de5a6de4e6de416de346de2,
        0x86de1b6de0e6de026ddf66dde96dddd6ddd16ddc46ddb86ddac6dda06dd946dd,
        0x886dd7c6dd706dd656dd596dd4d6dd416dd366dd2a6dd1f6dd136dd086dcfc6d,
        0xcf16dce66dcdb6dcd06dcc46dcb96dcae6dca36dc986dc8e6dc836dc786dc6d6,
        0xdc636dc586dc4d6dc436dc386dc2e6dc246dc196dc0f6dc056dbfb6dbf06dbe6,
        0x6dbdc6dbd26dbc86dbbe6dbb56dbab6dba16db976db8e6db846db7b6db716db6,
        0x86db5e6db556db4c6db426db396db306db276db1e6db156db0c6db036dafa6da,
        0xf26dae96dae06dad76dacf6dac66dabe6dab56daad6daa56da9c6da946da8c6d,
        0xa846da7c6da736da6b6da646da5c6da546da4c6da446da3c6da356da2d6da266,
        0xda1e6da176da0f6da086da016d9f96d9f26d9eb6d9e46d9dd6d9d66d9cf6d9c8,
        0x6d9c16d9ba6d9b36d9ad6d9a66d99f6d9996d9926d98c6d9866d97f6d9796d97,
        0x36d96c6d9666d9606d95a6d9546d94e6d9486d9426d93d6d9376d9316d92b6d9,
        0x266d9206d91b6d9156d9106d90b6d9056d9006d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d36d8ce6d8ca6d8c56d8c16d8bc6d8b86d8b36d8af6d8aa6,
        0xd8a66d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87e6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8626d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ffd79fef79fd379faa79f7379f2f79edf79e8279e1a79da679d2779c9e79c0,
        0xb79b6f79aca79a1d79969798ae797ed797257965979588794b3793da792fd792,
        0x1e7913c7905878f7278e8a78da278cb878bce78ae4789f97890e788237873978,
        0x64f785667847d78395782ae781c9780e47800177f1f77e3e77d5f77c8177ba47,
        0x7ac9779f077918778427776d7769a775c8774f87742a7735d77292771c977101,
        0x7703b76f7776eb476df276d3376c7576bb876afd76a447698c768d5768207676,
        0xd766bb7660a7655b764ae7640276357762ad762057615f760b97601575f7375e,
        0xd175e3175d9275cf475c5875bbd75b2375a8a759f27595c758c6758327579f75,
        0x70d7567c755ec7555d754cf75443753b77532c752a37521a751927510b750867,
        0x500174f7d74efa74e7774df674d7674cf674c7874bfa74b7d74b0174a8574a0b,
        0x7499174918748a074829747b27473d746c874653745e07456d744fb744897441,
        0x8743a874339742ca7425c741ef7418274116740ab7404073fd673f6c73f0373e,
        0x9b73e3373dcc73d6673d0073c9b73c3673bd273b6e73b0b73aa873a46739e573,
        0x98473923738c37386473805737a773749736ec7368f73632735d67357b735207,
        0x34c67346c73412733b97336073308732b07325973202731ac7315673100730ab,
        0x730567300272fae72f5a72f0772eb572e6272e1072dbf72d6e72d1d72ccc72c7,
        0xc72c2d72bdd72b8e72b4072af272aa472a5672a09729bd7297072924728d8728,
        0x8d72842727f7727ad7276372719726cf726867263d725f5725ad725657251d72,
        0x4d67248f7244872402723bc7237672331722ec722a7722627221e721da721967,
        0x21537210f720cc7208a720477200571fc371f8271f4171eff71ebf71e7e71e3e,
        0x71dfe71dbe71d7e71d3f71d0071cc171c8371c4471c0671bc971b8b71b4e71b1,
        0x071ad471a9771a5a71a1e719e2719a77196b71930718f5718ba7187f71845718,
        0x0a717d0717977175d71724716ea716b2716797164071608715d0715987156071,
        0x529714f1714ba714837144c71416713df713a9713737133d71308712d27129d7,
        0x126871233711ff711ca71196711627112e710fa710c671093710607102c70ffa,
        0x70fc770f9470f6270f3070efd70ecc70e9a70e6870e3770e0670dd570da470d7,
        0x370d4270d1270ce270cb170c8170c5270c2270bf270bc370b9470b6570b3670b,
        0x0770ad970aaa70a7c70a4e70a20709f2709c470997709697093c7090f708e270,
        0x8b5708887085c7082f70803707d7707ab7077f7075370728706fc706d1706a67,
        0x067b7065070625705fa705d0705a57057b7055170527704fd704d3704aa70480,
        0x704577042e70404703db703b27038a703617033970310702e8702c0702987027,
        0x07024870220701f9701d1701aa701837015c701357010e700e7700c07009a700,
        0x737004d70027700016ffdb6ffb56ff8f6ff6a6ff446ff1f6fef96fed46feaf6f,
        0xe8a6fe656fe406fe1c6fdf76fdd36fdae6fd8a6fd666fd426fd1e6fcfa6fcd66,
        0xfcb36fc8f6fc6c6fc496fc256fc026fbdf6fbbc6fb996fb776fb546fb326fb0f,
        0x6faed6facb6faa86fa866fa646fa436fa216f9ff6f9de6f9bc6f99b6f9796f95,
        0x86f9376f9166f8f56f8d46f8b46f8936f8736f8526f8326f8116f7f16f7d16f7,
        0xb16f7916f7716f7526f7326f7126f6f36f6d46f6b46f6956f6766f6576f6386f,
        0x6196f5fa6f5dc6f5bd6f59e6f5806f5626f5436f5256f5076f4e96f4cb6f4ad6,
        0xf48f6f4726f4546f4376f4196f3fc6f3de6f3c16f3a46f3876f36a6f34d6f330,
        0x6f3146f2f76f2da6f2be6f2a16f2856f2696f24d6f2316f2146f1f96f1dd6f1c,
        0x16f1a56f1896f16e6f1526f1376f11c6f1006f0e56f0ca6f0af6f0946f0796f0,
        0x5e6f0446f0296f00e6eff46efd96efbf6efa56ef8a6ef706ef566ef3c6ef226e,
        0xf086eeee6eed56eebb6eea16ee886ee6e6ee556ee3c6ee226ee096edf06edd76,
        0xedbe6eda56ed8c6ed736ed5b6ed426ed2a6ed116ecf96ece06ecc86ecb06ec98,
        0x6ec806ec686ec506ec386ec206ec086ebf06ebd96ebc16ebaa6eb926eb7b6eb6,
        0x46eb4c6eb356eb1e6eb076eaf06ead96eac26eaac6ea956ea7e6ea686ea516ea,
        0x3b6ea246ea0e6e9f86e9e16e9cb6e9b56e99f6e9896e9736e95d6e9486e9326e,
        0x91c6e9076e8f16e8dc6e8c66e8b16e89c6e8866e8716e85c6e8476e8326e81d6,
        0xe8086e7f46e7df6e7ca6e7b66e7a16e78c6e7786e7646e74f6e73b6e7276e713,
        0x6e6ff6e6eb6e6d76e6c36e6af6e69b6e6876e6746e6606e64c6e6396e6256e61,
        0x26e5ff6e5ec6e5d86e5c56e5b26e59f6e58c6e5796e5666e5536e5416e52e6e5,
        0x1b6e5096e4f66e4e46e4d16e4bf6e4ad6e49a6e4886e4766e4646e4526e4406e,
        0x42e6e41c6e40a6e3f96e3e76e3d56e3c46e3b26e3a16e38f6e37e6e36c6e35b6,
        0xe34a6e3396e3286e3176e3066e2f56e2e46e2d36e2c26e2b26e2a16e2906e280,
        0x6e26f6e25f6e24e6e23e6e22e6e21d6e20d6e1fd6e1ed6e1dd6e1cd6e1bd6e1a,
        0xd6e19d6e18e6e17e6e16e6e15f6e14f6e1406e1306e1216e1116e1026e0f36e0,
        0xe46e0d56e0c66e0b76e0a86e0996e08a6e07b6e06c6e05d6e04f6e0406e0326e,
        0x0236e0156e0066dff86dfea6dfdb6dfcd6dfbf6dfb16dfa36df956df876df796,
        0xdf6b6df5d6df4f6df426df346df276df196df0c6defe6def16dee36ded66dec9,
        0x6debc6deae6dea16de946de876de7a6de6e6de616de546de476de3a6de2e6de2,
        0x16de156de086ddfc6ddef6dde36ddd76ddcb6ddbe6ddb26dda66dd9a6dd8e6dd,
        0x826dd766dd6a6dd5f6dd536dd476dd3c6dd306dd246dd196dd0e6dd026dcf76d,
        0xcec6dce06dcd56dcca6dcbf6dcb46dca96dc9e6dc936dc886dc7d6dc736dc686,
        0xdc5d6dc536dc486dc3e6dc336dc296dc1e6dc146dc0a6dc006dbf56dbeb6dbe1,
        0x6dbd76dbcd6dbc36dbba6dbb06dba66db9c6db936db896db7f6db766db6c6db6,
        0x36db5a6db506db476db3e6db356db2c6db236db1a6db116db086daff6daf66da,
        0xed6dae46dadc6dad36dacb6dac26daba6dab16daa96daa06da986da906da886d,
        0xa806da776da6f6da676da606da586da506da486da406da396da316da296da226,
        0xda1a6da136da0c6da046d9fd6d9f66d9ef6d9e76d9e06d9d96d9d26d9cb6d9c4,
        0x6d9be6d9b76d9b06d9a96d9a36d99c6d9966d98f6d9896d9826d97c6d9766d96,
        0xf6d9696d9636d95d6d9576d9516d94b6d9456d93f6d93a6d9346d92e6d9296d9,
        0x236d91e6d9186d9136d90d6d9086d9036d8fd6d8f86d8f36d8ee6d8e96d8e46d,
        0x8df6d8da6d8d66d8d16d8cc6d8c76d8c36d8be6d8ba6d8b56d8b16d8ad6d8a86,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8806d87d6d8796d875,
        0x6d8726d86e6d86b6d8676d8646d8616d85e6d85a6d8576d8546d8516d84e6d84,
        0xb6d8486d8466d8436d8406d83e6d83b6d8386d8366d8346d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 200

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
        checkHeight grid (reachTick 150 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 200 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 200 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 200 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 200 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P200
