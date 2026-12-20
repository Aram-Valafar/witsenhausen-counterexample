import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fd783f5783e8783d6783be783a278380783597832e782fd782c87828,
        0xe782507820d781c67817b7812b780d8780817802777fc877f6777f0277e9a77e,
        0x2f77dc277d5177cde77c6877bf077b7677afa77a7c779fc7797a778f77787277,
        0x7ec77765776dc77652775c77753b774af77421773937730477275771e5771557,
        0x70c57703476fa376f1276e8076def76d5e76ccc76c3b76baa76b1976a88769f7,
        0x76967768d676846767b776728766997660a7657c764ee76461763d576348762b,
        0xc76231761a67611c760927600975f8175ef975e7175dea75d6475cde75c5975b,
        0xd575b5175ace75a4b759c975948758c775847757c775748756ca7564c755cf75,
        0x553754d77545c753e175367752ee75275751fd751867510f750997502374fae7,
        0x4f3a74ec674e5274de074d6e74cfc74c8b74c1b74bab74b3c74acd74a5f749f2,
        0x7498574919748ad74842747d77476d747037469a74632745c974562744fb7449,
        0x57442f743c974364743007429c74239741d67417374111740b07404f73fee73f,
        0x8e73f2f73ed073e7173e1373db573d5873cfb73c9f73c4373be773b8c73b3173,
        0xad773a7d73a24739cb739737391b738c37386c73815737be7376873713736bd7,
        0x366873614735c07356c73519734c67347373421733cf7337d7332c732db7328b,
        0x7323b731eb7319c7314d730fe730b0730627301472fc772f7a72f2d72ee172e9,
        0x572e4972dfe72db372d6872d1e72cd372c8a72c4072bf772bae72b6672b1d72a,
        0xd572a8e72a46729ff729b8729727292c728e6728a07285b72815727d17278c72,
        0x74872704726c07267c72639725f6725b4725717252f724ed724ab7246a724297,
        0x23e8723a77236772327722e7722a77226872229721ea721ab7216d7212e720f0,
        0x720b2720757203871ffb71fbe71f8171f4571f0871ecc71e9171e5571e1a71dd,
        0xf71da471d6971d2f71cf471cba71c8071c4771c0d71bd471b9b71b6271b2a71a,
        0xf171ab971a8171a4971a11719da719a37196c71935718fe718c8718917185b71,
        0x825717f0717ba717857174f7171a716e6716b17167c7164871614715e0715ac7,
        0x15797154571512714df714ac714797144671414713e2713b07137e7134c7131a,
        0x712e9712b8712877125671225711f4711c471193711637113371103710d3710a,
        0x471074710457101670fe770fb870f8a70f5b70f2d70eff70ed070ea370e7570e,
        0x4770e1a70dec70dbf70d9270d6570d3870d0b70cdf70cb370c8670c5a70c2e70,
        0xc0270bd770bab70b8070b5470b2970afe70ad370aa870a7e70a5370a29709fe7,
        0x09d4709aa70980709577092d70903708da708b1708887085e708367080d707e4,
        0x707bc707937076b707437071b706f3706cb706a37067b706547062d70605705d,
        0xe705b77059070569705437051c704f6704cf704a9704837045d7043770411703,
        0xec703c6703a17037b70356703317030c702e7702c27029d70279702547023070,
        0x20b701e7701c37019f7017b701577013470110700ec700c9700a6700837005f7,
        0x003c700196fff76ffd46ffb16ff8f6ff6c6ff4a6ff286ff066fee46fec26fea0,
        0x6fe7e6fe5d6fe3b6fe196fdf86fdd76fdb66fd956fd746fd536fd326fd116fcf,
        0x06fcd06fcaf6fc8f6fc6f6fc4e6fc2e6fc0e6fbee6fbcf6fbaf6fb8f6fb706fb,
        0x506fb316fb116faf26fad36fab46fa956fa766fa576fa386fa1a6f9fb6f9dd6f,
        0x9be6f9a06f9826f9646f9466f9286f90a6f8ec6f8ce6f8b16f8936f8766f8586,
        0xf83b6f81e6f8006f7e36f7c66f7a96f78c6f7706f7536f7366f71a6f6fd6f6e1,
        0x6f6c56f6a86f68c6f6706f6546f6386f61c6f6016f5e56f5c96f5ae6f5926f57,
        0x76f55b6f5406f5256f50a6f4ef6f4d46f4b96f49e6f4846f4696f44e6f4346f4,
        0x196f3ff6f3e56f3ca6f3b06f3966f37c6f3626f3486f32e6f3156f2fb6f2e16f,
        0x2c86f2ae6f2956f27c6f2626f2496f2306f2176f1fe6f1e56f1cc6f1b46f19b6,
        0xf1826f16a6f1516f1396f1206f1086f0f06f0d86f0c06f0a86f0906f0786f060,
        0x6f0486f0306f0196f0016efea6efd26efbb6efa36ef8c6ef756ef5e6ef476ef3,
        0x06ef196ef026eeeb6eed56eebe6eea76ee916ee7a6ee646ee4d6ee376ee216ee,
        0x0b6edf56edde6edc96edb36ed9d6ed876ed716ed5b6ed466ed306ed1b6ed056e,
        0xcf06ecdb6ecc56ecb06ec9b6ec866ec716ec5c6ec476ec326ec1d6ec096ebf46,
        0xebdf6ebcb6ebb66eba26eb8e6eb796eb656eb516eb3d6eb296eb156eb016eaed,
        0x6ead96eac56eab16ea9e6ea8a6ea776ea636ea506ea3c6ea296ea166ea026e9e,
        0xf6e9dc6e9c96e9b66e9a36e9906e97e6e96b6e9586e9456e9336e9206e90e6e8,
        0xfb6e8e96e8d76e8c46e8b26e8a06e88e6e87c6e86a6e8586e8466e8346e8236e,
        0x8116e7ff6e7ee6e7dc6e7ca6e7b96e7a86e7966e7856e7746e7636e7526e7406,
        0xe72f6e71e6e70e6e6fd6e6ec6e6db6e6ca6e6ba6e6a96e6996e6886e6786e667,
        0x6e6576e6476e6376e6266e6166e6066e5f66e5e66e5d66e5c76e5b76e5a76e59,
        0x76e5886e5786e5696e5596e54a6e53a6e52b6e51c6e50c6e4fd6e4ee6e4df6e4,
        0xd06e4c16e4b26e4a36e4946e4866e4776e4686e45a6e44b6e43d6e42e6e4206e,
        0x4116e4036e3f56e3e76e3d86e3ca6e3bc6e3ae6e3a06e3926e3856e3776e3696,
        0xe35b6e34e6e3406e3336e3256e3186e30a6e2fd6e2f06e2e26e2d56e2c86e2bb,
        0x6e2ae6e2a16e2946e2876e27a6e26d6e2606e2546e2476e23b6e22e6e2216e21,
        0x56e2096e1fc6e1f06e1e46e1d76e1cb6e1bf6e1b36e1a76e19b6e18f6e1836e1,
        0x786e16c6e1606e1546e1496e13d6e1326e1266e11b6e10f6e1046e0f96e0ee6e,
        0x0e26e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08b6e0806e0756e06b6e0606,
        0xe0556e04b6e0416e0366e02c6e0216e0176e00d6e0036dff96dfef6dfe56dfdb,
        0x6dfd16dfc76dfbd6dfb36dfaa6dfa06df966df8d6df836df7a6df706df676df5,
        0xe6df546df4b6df426df396df306df276df1e6df156df0c6df036defa6def16de,
        0xe96dee06ded86decf6dec76debe6deb66dead6dea56de9d6de956de8c6de846d,
        0xe7c6de746de6c6de646de5c6de556de4d6de456de3d6de366de2e6de276de1f6,
        0xde186de106de096de026ddfb6ddf36ddec6dde56ddde6ddd76ddd06ddc96ddc3,
        0x6ddbc6ddb56ddae6dda86dda16dd9b6dd946dd8e6dd876dd816dd7b6dd756dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3f6dd396dd336dd2e6dd286dd,
        0x226dd1d6dd186dd126dd0d6dd086dd026dcfd6dcf86dcf36dcee6dce96dce46d,
        0xcdf6dcda6dcd56dcd16dccc6dcc76dcc36dcbe6dcba6dcb56dcb16dcad6dca96,
        0xdca46dca06dc9c6dc986dc946dc906dc8c6dc886dc846dc816dc7d6dc796dc76,
        0x6dc726dc6f6dc6b6dc686dc656dc616dc5e6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc466dc446dc416dc3e6dc3c6dc396dc376dc346dc326dc2f6dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc106dc0f6dc0e6dc0d6dc0b6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783ff783f9783ef783df783ca783b0783917836c7834378315782e2782ab7826,
        0xf7822f781e9781a07815378102780ad7805477ff777f9877f3577ece77e6577d,
        0xf877d8977d1777ca377c2c77bb377b3877abb77a3c779bb77938778b47782f77,
        0x7a877720776967760c77581774f577468773da7734b772bc7722d7719d7710d7,
        0x707c76feb76f5a76ec976e3776da676d1576c8376bf276b6176ad076a3f769af,
        0x7691e7688e767fe7676f766e076651765c376535764a87641b7638e763027627,
        0x7761ec76161760d77604e75fc575f3d75eb575e2e75da775d2175c9c75c1775b,
        0x9375b0f75a8c75a0a7598875907758877580775788757097568b7560e7559175,
        0x515754997541e753a47532a752b275239751c17514a750d47505e74fe874f747,
        0x4eff74e8c74e1974da774d3574cc474c5374be374b7374b0574a9674a28749bb,
        0x7494f748e3748777480c747a274738746ce74666745fd745967452e744c87446,
        0x1743fc7439774332742ce7426a74207741a474142740e07407f7401e73fbe73f,
        0x5e73eff73ea073e4273de473d8673d2973ccd73c7173c1573bb973b5f73b0473,
        0xaaa73a51739f87399f73947738ef7389773840737e9737937373d736e8736937,
        0x363e735ea7359673542734ef7349c7344a733f8733a67335573304732b373263,
        0x73213731c37317473125730d7730897303b72fed72fa072f5372f0772ebb72e6,
        0xf72e2372dd872d8d72d4372cf872cae72c6572c1b72bd272b8a72b4172af972a,
        0xb172a6a72a23729dc729957294f72909728c37287d72838727f3727ae7276a72,
        0x726726e27269e7265b72618725d572592725507250e724cc7248b72449724087,
        0x23c8723877234772307722c7722887224872209721ca7218c7214d7210f720d1,
        0x72094720567201971fdc71f9f71f6371f2671eea71eae71e7371e3771dfc71dc,
        0x171d8671d4c71d1171cd771c9d71c6471c2a71bf171bb871b7f71b4671b0d71a,
        0xd571a9d71a6571a2d719f6719be719877195071919718e3718ac718767184071,
        0x80a717d57179f7176a7173571700716cb71697716627162e715fa715c6715927,
        0x155f7152b714f8714c571492714607142d713fb713c971397713657133371302,
        0x712d07129f7126e7123d7120c711dc711ab7117b7114b7111b710eb710bc7108,
        0xc7105d7102e70fff70fd070fa170f7270f4470f1670ee770eb970e8c70e5e70e,
        0x3070e0370dd670da870d7b70d4e70d2270cf570cc970c9c70c7070c4470c1870,
        0xbec70bc170b9570b6a70b3f70b1470ae970abe70a9370a6870a3e70a14709e97,
        0x09bf709957096b7094270918708ef708c57089c708737084a70821707f8707d0,
        0x707a77077f707577072f70707706df706b77068f706687064070619705f2705c,
        0xb705a47057d705567052f70509704e3704bc70496704707044a70424703fe703,
        0xd9703b37038e70369703437031e702f9702d4702b07028b70266702427021d70,
        0x1f9701d5701b17018d701697014570122700fe700db700b770094700717004e7,
        0x002b700086ffe56ffc36ffa06ff7e6ff5b6ff396ff176fef56fed36feb16fe8f,
        0x6fe6d6fe4c6fe2a6fe096fde76fdc66fda56fd846fd636fd426fd216fd016fce,
        0x06fcc06fc9f6fc7f6fc5f6fc3e6fc1e6fbfe6fbde6fbbf6fb9f6fb7f6fb606fb,
        0x406fb216fb026fae36fac36faa46fa856fa676fa486fa296fa0b6f9ec6f9ce6f,
        0x9af6f9916f9736f9556f9376f9196f8fb6f8dd6f8bf6f8a26f8846f8676f8496,
        0xf82c6f80f6f7f26f7d56f7b86f79b6f77e6f7616f7456f7286f70c6f6ef6f6d3,
        0x6f6b66f69a6f67e6f6626f6466f62a6f60e6f5f36f5d76f5bb6f5a06f5856f56,
        0x96f54e6f5336f5176f4fc6f4e16f4c76f4ac6f4916f4766f45c6f4416f4266f4,
        0x0c6f3f26f3d76f3bd6f3a36f3896f36f6f3556f33b6f3226f3086f2ee6f2d56f,
        0x2bb6f2a26f2886f26f6f2566f23d6f2246f20b6f1f26f1d96f1c06f1a76f18f6,
        0xf1766f15d6f1456f12d6f1146f0fc6f0e46f0cc6f0b46f09c6f0846f06c6f054,
        0x6f03c6f0256f00d6eff56efde6efc66efaf6ef986ef816ef696ef526ef3b6ef2,
        0x46ef0d6eef76eee06eec96eeb36ee9c6ee856ee6f6ee596ee426ee2c6ee166ee,
        0x006edea6edd36edbe6eda86ed926ed7c6ed666ed516ed3b6ed266ed106ecfb6e,
        0xce56ecd06ecbb6eca66ec906ec7b6ec666ec526ec3d6ec286ec136ebfe6ebea6,
        0xebd56ebc16ebac6eb986eb836eb6f6eb5b6eb476eb336eb1f6eb0b6eaf76eae3,
        0x6eacf6eabb6eaa86ea946ea806ea6d6ea596ea466ea336ea1f6ea0c6e9f96e9e,
        0x66e9d36e9c06e9ad6e99a6e9876e9746e9616e94f6e93c6e92a6e9176e9056e8,
        0xf26e8e06e8ce6e8bb6e8a96e8976e8856e8736e8616e84f6e83d6e82b6e81a6e,
        0x8086e7f66e7e56e7d36e7c26e7b06e79f6e78e6e77c6e76b6e75a6e7496e7386,
        0xe7276e7166e7056e6f46e6e46e6d36e6c26e6b26e6a16e6906e6806e6706e65f,
        0x6e64f6e63f6e62f6e61e6e60e6e5fe6e5ee6e5de6e5cf6e5bf6e5af6e59f6e59,
        0x06e5806e5706e5616e5516e5426e5336e5236e5146e5056e4f66e4e76e4d86e4,
        0xc96e4ba6e4ab6e49c6e48d6e47e6e4706e4616e4526e4446e4356e4276e4196e,
        0x40a6e3fc6e3ee6e3e06e3d16e3c36e3b56e3a76e3996e38c6e37e6e3706e3626,
        0xe3556e3476e3396e32c6e31e6e3116e3046e2f66e2e96e2dc6e2cf6e2c16e2b4,
        0x6e2a76e29a6e28d6e2806e2746e2676e25a6e24d6e2416e2346e2286e21b6e20,
        0xf6e2026e1f66e1ea6e1de6e1d16e1c56e1b96e1ad6e1a16e1956e1896e17d6e1,
        0x726e1666e15a6e14f6e1436e1376e12c6e1206e1156e10a6e0fe6e0f36e0e86e,
        0x0dd6e0d26e0c76e0bc6e0b16e0a66e09b6e0906e0856e07b6e0706e0656e05b6,
        0xe0506e0466e03b6e0316e0276e01c6e0126e0086dffe6dff46dfea6dfe06dfd6,
        0x6dfcc6dfc26dfb86dfae6dfa56df9b6df926df886df7f6df756df6c6df626df5,
        0x96df506df476df3d6df346df2b6df226df196df106df076deff6def66deed6de,
        0xe46dedc6ded36decb6dec26deba6deb16dea96dea16de996de906de886de806d,
        0xe786de706de686de606de596de516de496de416de3a6de326de2b6de236de1c6,
        0xde146de0d6de066ddfe6ddf76ddf06dde96dde26dddb6ddd46ddcd6ddc66ddbf,
        0x6ddb86ddb26ddab6dda56dd9e6dd976dd916dd8b6dd846dd7e6dd786dd716dd6,
        0xb6dd656dd5f6dd596dd536dd4d6dd476dd426dd3c6dd366dd306dd2b6dd256dd,
        0x206dd1a6dd156dd0f6dd0a6dd056dd006dcfb6dcf56dcf06dceb6dce66dce26d,
        0xcdd6dcd86dcd36dcce6dcca6dcc56dcc16dcbc6dcb86dcb36dcaf6dcab6dca66,
        0xdca26dc9e6dc9a6dc966dc926dc8e6dc8a6dc866dc836dc7f6dc7b6dc786dc74,
        0x6dc716dc6d6dc6a6dc666dc636dc606dc5d6dc596dc566dc536dc506dc4d6dc4,
        0xa6dc486dc456dc426dc406dc3d6dc3a6dc386dc356dc336dc316dc2e6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1a6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0e6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc046dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 193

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
        checkHeight grid (reachTick 151 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 193 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 193 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 193 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 193 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P193
