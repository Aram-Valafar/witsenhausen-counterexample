import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffe77ff777feb77fdb77fc677fac77f8e77f6c77f4577f1a77eeb77eb,
        0x877e8077e4577e0577dc277d7b77d3177ce377c9277c3d77be677b8b77b2d77a,
        0xcd77a6977a047799b77931778c477855777e477771776fc776857760d7759377,
        0x5187749c7741e7739f7731e7729d7721b7719877114770907700b76f8576efe7,
        0x6e7876df076d6976ce176c5976bd076b4876abf76a36769ae769257689c76813,
        0x7678b767027667a765f276569764e27645a763d37634c762c67623f761b97613,
        0x4760af7602a75fa675f2275e9e75e1b75d9975d1775c9575c1475b9375b1375a,
        0x9475a1475996759187589a7581d757a175725756a97562f755b47553a754c175,
        0x449753d175359752e27526c751f6751807510c750977502474fb174f3e74ecc7,
        0x4e5a74dea74d7974d0974c9a74c2b74bbd74b4f74ae274a7574a097499e74933,
        0x748c87485e747f57478c74723746bb74654745ed7458674520744bb74456743f,
        0x17438d74329742c67426474202741a07413f740de7407e7401e73fbe73f6073f,
        0x0173ea373e4573de873d8c73d2f73cd373c7873c1d73bc373b6873b0f73ab573,
        0xa5c73a04739ac73954738fd738a67384f737f9737a37374e736f9736a5736507,
        0x35fd735a97355673503734b17345f7340d733bc7336b7331b732ca7327b7322b,
        0x731dc7318d7313e730f0730a2730557300872fbb72f6e72f2272ed672e8b72e4,
        0x072df572daa72d6072d1672ccc72c8372c3a72bf172ba872b6072b1872ad172a,
        0x8972a42729fb729b57296f72929728e37289e7285972814727cf7278b7274772,
        0x704726c07267d7263a725f7725b57257372531724ef724ae7246d7242c723eb7,
        0x23ab7236a7232b722eb722ab7226c7222d721ee721b07217272134720f6720b8,
        0x7207b7203e7200171fc471f8871f4b71f0f71ed471e9871e5d71e2271de771da,
        0xc71d7171d3771cfd71cc371c8971c5071c1771bdd71ba571b6c71b3371afb71a,
        0xc371a8b71a5371a1c719e5719ad719767194071909718d37189d718677183171,
        0x7fb717c6717907175b71726716f2716bd716897165471620715ed715b9715857,
        0x15527151f714ec714b9714867145471421713ef713bd7138b7135a71328712f7,
        0x712c671295712647123371202711d2711a2711717114271112710e2710b37108,
        0x3710547102570ff670fc770f9970f6a70f3c70f0e70ee070eb270e8470e5670e,
        0x2970dfc70dce70da170d7570d4870d1b70cef70cc270c9670c6a70c3e70c1270,
        0xbe770bbb70b9070b6470b3970b0e70ae370ab870a8e70a6370a3970a0f709e57,
        0x09bb70991709677093d70914708eb708c1708987086f708467081d707f5707cc,
        0x707a47077c707537072b70703706dc706b47068c706657063e70616705ef705c,
        0x8705a17057a705547052d70507704e0704ba704947046e7044870422703fd703,
        0xd7703b27038c70367703427031d702f8702d3702ae7028a70265702417021d70,
        0x1f8701d4701b07018c701697014570121700fe700da700b770094700717004e7,
        0x002b700086ffe56ffc36ffa06ff7e6ff5b6ff396ff176fef56fed36feb16fe90,
        0x6fe6e6fe4c6fe2b6fe096fde86fdc76fda66fd856fd646fd436fd226fd026fce,
        0x16fcc16fca06fc806fc606fc406fc206fc006fbe06fbc06fba06fb816fb616fb,
        0x426fb236fb036fae46fac56faa66fa876fa686fa4a6fa2b6fa0c6f9ee6f9d06f,
        0x9b16f9936f9756f9576f9396f91b6f8fd6f8df6f8c26f8a46f8876f8696f84c6,
        0xf82f6f8116f7f46f7d76f7ba6f79d6f7816f7646f7476f72b6f70e6f6f26f6d6,
        0x6f6b96f69d6f6816f6656f6496f62d6f6116f5f66f5da6f5be6f5a36f5886f56,
        0xc6f5516f5366f51b6f5006f4e56f4ca6f4af6f4946f4796f45f6f4446f42a6f4,
        0x0f6f3f56f3db6f3c16f3a76f38d6f3736f3596f33f6f3256f30b6f2f26f2d86f,
        0x2bf6f2a56f28c6f2736f25a6f2406f2276f20e6f1f56f1dd6f1c46f1ab6f1926,
        0xf17a6f1616f1496f1306f1186f1006f0e86f0d06f0b76f0a06f0886f0706f058,
        0x6f0406f0296f0116eff96efe26efcb6efb36ef9c6ef856ef6e6ef566ef3f6ef2,
        0x96ef126eefb6eee46eecd6eeb76eea06ee8a6ee736ee5d6ee466ee306ee1a6ee,
        0x046edee6edd86edc26edac6ed966ed806ed6b6ed556ed3f6ed2a6ed146ecff6e,
        0xcea6ecd46ecbf6ecaa6ec956ec806ec6b6ec566ec416ec2c6ec186ec036ebee6,
        0xebda6ebc56ebb16eb9c6eb886eb746eb5f6eb4b6eb376eb236eb0f6eafb6eae7,
        0x6ead46eac06eaac6ea986ea856ea716ea5e6ea4b6ea376ea246ea116e9fd6e9e,
        0xa6e9d76e9c46e9b16e99e6e98c6e9796e9666e9536e9416e92e6e91c6e9096e8,
        0xf76e8e46e8d26e8c06e8ae6e89c6e88a6e8786e8666e8546e8426e8306e81e6e,
        0x80d6e7fb6e7e96e7d86e7c66e7b56e7a46e7926e7816e7706e75f6e74e6e73d6,
        0xe72c6e71b6e70a6e6f96e6e86e6d76e6c76e6b66e6a66e6956e6856e6746e664,
        0x6e6546e6436e6336e6236e6136e6036e5f36e5e36e5d36e5c36e5b46e5a46e59,
        0x46e5856e5756e5656e5566e5476e5376e5286e5196e5096e4fa6e4eb6e4dc6e4,
        0xcd6e4be6e4af6e4a06e4926e4836e4746e4666e4576e4486e43a6e42b6e41d6e,
        0x40f6e4006e3f26e3e46e3d66e3c86e3ba6e3ac6e39e6e3906e3826e3746e3676,
        0xe3596e34b6e33e6e3306e3236e3156e3086e2fb6e2ed6e2e06e2d36e2c66e2b9,
        0x6e2ac6e29f6e2926e2856e2786e26b6e25e6e2526e2456e2396e22c6e21f6e21,
        0x36e2076e1fa6e1ee6e1e26e1d66e1c96e1bd6e1b16e1a56e1996e18d6e1826e1,
        0x766e16a6e15e6e1536e1476e13b6e1306e1256e1196e10e6e1026e0f76e0ec6e,
        0x0e16e0d66e0cb6e0c06e0b56e0aa6e09f6e0946e0896e07f6e0746e0696e05f6,
        0xe0546e04a6e03f6e0356e02a6e0206e0166e00c6e0026dff76dfed6dfe36dfd9,
        0x6dfd06dfc66dfbc6dfb26dfa86df9f6df956df8c6df826df796df6f6df666df5,
        0xd6df536df4a6df416df386df2f6df266df1d6df146df0b6df026def96def16de,
        0xe86dedf6ded76dece6dec66debd6deb56deac6dea46de9c6de946de8c6de836d,
        0xe7b6de736de6b6de646de5c6de546de4c6de446de3d6de356de2e6de266de1f6,
        0xde176de106de096de016ddfa6ddf36ddec6dde56ddde6ddd76ddd06ddc96ddc2,
        0x6ddbb6ddb56ddae6dda76dda16dd9a6dd946dd8d6dd876dd816dd7a6dd746dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0c6dd076dd026dcfd6dcf86dcf36dcee6dce96dce46d,
        0xcdf6dcda6dcd56dcd16dccc6dcc76dcc36dcbe6dcba6dcb56dcb16dcad6dca86,
        0xdca46dca06dc9c6dc986dc946dc906dc8c6dc886dc846dc816dc7d6dc796dc76,
        0x6dc726dc6f6dc6b6dc686dc656dc616dc5e6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc466dc436dc416dc3e6dc3c6dc396dc376dc346dc326dc2f6dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc106dc0f6dc0e6dc0d6dc0b6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77fff77ffa77ff177fe377fd077fb977f9d77f7d77f5977f3077f0377ed177e9,
        0xc77e6277e2577de477d9f77d5677d0a77cba77c6777c1177bb877b5c77afd77a,
        0x9b77a36779cf77966778fa7788c7781c777aa77736776c077649775d07755577,
        0x4da7745c773de7735e772de7725c771d977156770d27704d76fc876f4176ebb7,
        0x6e3476dac76d2576c9d76c1476b8c76b0376a7a769f276969768e076857767cf,
        0x76746766be76635765ad765257649e764167638f7630976282761fc76176760f,
        0x17606c75fe875f6375ee075e5d75dda75d5775cd675c5475bd375b5375ad375a,
        0x54759d575957758d97585b757df75763756e77566c755f175577754fe7548575,
        0x40c753957531d752a775230751bb75146750d17505d74fea74f7774f0574e937,
        0x4e2274db174d4174cd174c6274bf474b8674b1874aac74a3f749d374968748fd,
        0x7489374829747c074757746ef7468774620745b974553744ed7448874423743b,
        0xf7435b742f87429574233741d17416f7410e740ae7404e73fee73f8f73f3073e,
        0xd273e7473e1773dba73d5d73d0173ca673c4a73bf073b9573b3b73ae273a8973,
        0xa30739d87398073928738d17387b73824737ce7377973724736cf7367a736267,
        0x35d37357f7352d734da7348873436733e57339473343732f2732a27325373203,
        0x731b47316673117730c97307c7302e72fe172f9572f4872efc72eb072e6572e1,
        0xa72dcf72d8572d3b72cf172ca772c5e72c1572bcc72b8472b3c72af472aad72a,
        0x6672a1f729d8729927294c72906728c07287b72836727f2727ad727697272572,
        0x6e27269e7265b72619725d6725947255272510724ce7248d7244c7240b723cb7,
        0x238a7234a7230b722cb7228c7224d7220e721cf721917215372115720d77209a,
        0x7205c7201f71fe371fa671f6a71f2d71ef271eb671e7a71e3f71e0471dc971d8,
        0xf71d5471d1a71ce071ca671c6d71c3371bfa71bc171b8871b5071b1771adf71a,
        0xa771a6f71a3871a00719c9719927195b71924718ee718b8718827184c7181671,
        0x7e0717ab71776717417170c716d7716a37166f7163a71606715d37159f7156c7,
        0x153871505714d2714a07146d7143b71408713d6713a471373713417130f712de,
        0x712ad7127c7124b7121b711ea711ba7118a711597112a710fa710ca7109b7106,
        0xc7103c7100d70fdf70fb070f8170f5370f2570ef770ec970e9b70e6d70e4070e,
        0x1270de570db870d8b70d5e70d3170d0570cd870cac70c8070c5470c2870bfc70,
        0xbd170ba570b7a70b4f70b2470af970ace70aa370a7970a4e70a24709fa709d07,
        0x09a67097c7095270929708ff708d6708ad708847085b7083270809707e1707b8,
        0x70790707687073f70717706f0706c8706a070679706517062a70603705dc705b,
        0x57058e70567705417051a704f4704cd704a7704817045b7043570410703ea703,
        0xc47039f7037a703547032f7030a702e6702c17029c70278702537022f7020a70,
        0x1e6701c27019e7017a70157701337010f700ec700c9700a5700827005f7003c7,
        0x00196fff76ffd46ffb16ff8f6ff6d6ff4a6ff286ff066fee46fec26fea06fe7f,
        0x6fe5d6fe3c6fe1a6fdf96fdd86fdb66fd956fd746fd536fd336fd126fcf16fcd,
        0x16fcb06fc906fc706fc506fc306fc106fbf06fbd06fbb06fb916fb716fb526fb,
        0x326fb136faf46fad56fab66fa976fa786fa596fa3a6fa1c6f9fd6f9df6f9c06f,
        0x9a26f9846f9666f9486f92a6f90c6f8ee6f8d06f8b36f8956f8786f85a6f83d6,
        0xf8206f8036f7e66f7c96f7ac6f78f6f7726f7566f7396f71c6f7006f6e46f6c7,
        0x6f6ab6f68f6f6736f6576f63b6f61f6f6046f5e86f5cc6f5b16f5956f57a6f55,
        0xf6f5436f5286f50d6f4f26f4d76f4bc6f4a16f4876f46c6f4526f4376f41d6f4,
        0x026f3e86f3ce6f3b46f39a6f3806f3666f34c6f3326f3186f2ff6f2e56f2cb6f,
        0x2b26f2996f27f6f2666f24d6f2346f21b6f2026f1e96f1d06f1b76f19f6f1866,
        0xf16e6f1556f13d6f1246f10c6f0f46f0dc6f0c46f0ab6f0946f07c6f0646f04c,
        0x6f0346f01d6f0056efee6efd66efbf6efa86ef906ef796ef626ef4b6ef346ef1,
        0xd6ef066eeef6eed96eec26eeab6ee956ee7e6ee686ee526ee3b6ee256ee0f6ed,
        0xf96ede36edcd6edb76eda16ed8b6ed756ed606ed4a6ed356ed1f6ed0a6ecf46e,
        0xcdf6ecca6ecb56ec9f6ec8a6ec756ec606ec4b6ec376ec226ec0d6ebf96ebe46,
        0xebcf6ebbb6eba66eb926eb7e6eb6a6eb556eb416eb2d6eb196eb056eaf16eadd,
        0x6eaca6eab66eaa26ea8f6ea7b6ea686ea546ea416ea2e6ea1a6ea076e9f46e9e,
        0x16e9ce6e9bb6e9a86e9956e9826e96f6e95d6e94a6e9376e9256e9126e9006e8,
        0xee6e8db6e8c96e8b76e8a56e8936e8816e86f6e85d6e84b6e8396e8276e8156e,
        0x8046e7f26e7e16e7cf6e7be6e7ac6e79b6e78a6e7786e7676e7566e7456e7346,
        0xe7236e7126e7016e6f16e6e06e6cf6e6be6e6ae6e69d6e68d6e67c6e66c6e65c,
        0x6e64b6e63b6e62b6e61b6e60b6e5fb6e5eb6e5db6e5cb6e5bb6e5ac6e59c6e58,
        0xc6e57d6e56d6e55e6e54e6e53f6e5306e5206e5116e5026e4f36e4e46e4d56e4,
        0xc66e4b76e4a86e4996e48a6e47c6e46d6e45e6e4506e4416e4336e4246e4166e,
        0x4086e3f96e3eb6e3dd6e3cf6e3c16e3b36e3a56e3976e3896e37b6e36d6e3606,
        0xe3526e3456e3376e3296e31c6e30f6e3016e2f46e2e76e2d96e2cc6e2bf6e2b2,
        0x6e2a56e2986e28b6e27e6e2726e2656e2586e24b6e23f6e2326e2266e2196e20,
        0xd6e2006e1f46e1e86e1dc6e1cf6e1c36e1b76e1ab6e19f6e1936e1876e17c6e1,
        0x706e1646e1586e14d6e1416e1366e12a6e11f6e1136e1086e0fd6e0f26e0e66e,
        0x0db6e0d06e0c56e0ba6e0af6e0a46e0996e08f6e0846e0796e06f6e0646e0596,
        0xe04f6e0446e03a6e0306e0256e01b6e0116e0076dffd6dff26dfe86dfde6dfd5,
        0x6dfcb6dfc16dfb76dfad6dfa46df9a6df906df876df7d6df746df6b6df616df5,
        0x86df4f6df466df3c6df336df2a6df216df186df0f6df076defe6def56deec6de,
        0xe46dedb6ded26deca6dec16deb96deb16dea86dea06de986de906de886de7f6d,
        0xe776de6f6de686de606de586de506de486de416de396de316de2a6de226de1b6,
        0xde146de0c6de056ddfe6ddf66ddef6dde86dde16ddda6ddd36ddcc6ddc66ddbf,
        0x6ddb86ddb16ddab6dda46dd9d6dd976dd916dd8a6dd846dd7d6dd776dd716dd6,
        0xb6dd656dd5f6dd596dd536dd4d6dd476dd416dd3b6dd366dd306dd2a6dd256dd,
        0x1f6dd1a6dd156dd0f6dd0a6dd056dcff6dcfa6dcf56dcf06dceb6dce66dce16d,
        0xcdc6dcd86dcd36dcce6dcca6dcc56dcc06dcbc6dcb76dcb36dcaf6dcaa6dca66,
        0xdca26dc9e6dc9a6dc966dc926dc8e6dc8a6dc866dc826dc7f6dc7b6dc776dc74,
        0x6dc706dc6d6dc6a6dc666dc636dc606dc5c6dc596dc566dc536dc506dc4d6dc4,
        0xa6dc486dc456dc426dc3f6dc3d6dc3a6dc386dc356dc336dc316dc2e6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1a6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0e6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc046dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 192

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
        checkHeight grid (reachTick 151 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 192 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 192 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 192 :=
    (Slice.join 155071
        range331_0
        range331_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P192
