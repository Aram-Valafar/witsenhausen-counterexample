import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797fb797ec797d4797b2797877975279714796ce7967f79628795c87956,
        0x1794f27947c793ff7937c792f379265791d0791377909978ff778f5078ea678d,
        0xf878d4778c9378bdd78b2478a69789ac788ee7882e7876d786aa785e77852378,
        0x45f7839a782d5782107814a7808577fc077efc77e3777d7377cb077bed77b2a7,
        0x7a69779a8778e8778297776b776ad775f1775357747b773c277309772527719c,
        0x770e77703376f8076ece76e1e76d6e76cc076c1376b6776abc76a127696a768c,
        0x27681c76777766d3766307658e764ee7644e763b07631376277761db76141760,
        0xa87601175f7a75ee475e4f75dbb75d2975c9775c0675b7775ae875a5a759cd75,
        0x941758b77582d757a47571b756947560e755897550475480753fe7537c752fb7,
        0x527a751fb7517c750ff750827500674f8a74f1074e9674e1d74da474d2d74cb6,
        0x74c4074bcb74b5674ae274a6f749fc7498a74919748a974839747ca7475b746e,
        0xd7468074614745a87453c744d274468743fe743957432d742c57425e741f8741,
        0x927412c740c77406373fff73f9c73f3a73ed873e7673e1573db473d5473cf573,
        0xc9673c3773bd973b7c73b1f73ac273a6673a0a739af73954738fa738a0738477,
        0x37ee737967373e736e67368f73639735e27358c73537734e27348d73439733e5,
        0x733927333f732ec7329a73248731f7731a67315573105730b5730667301672fc,
        0x772f7972f2b72edd72e9072e4372df672daa72d5e72d1272cc672c7b72c3172b,
        0xe672b9c72b5372b0972ac072a7772a2f729e77299f7295772910728c97288372,
        0x83c727f6727b07276b72726726e17269c7265872614725d07258d72549725077,
        0x24c4724817243f723fd723bc7237a72339722f9722b87227872238721f8721b8,
        0x721797213a720fb720bc7207e720407200271fc471f8771f4a71f0d71ed071e9,
        0x471e5871e1c71de071da471d6971d2e71cf371cb871c7e71c4371c0971bd071b,
        0x9671b5d71b2371aea71ab171a7971a4171a08719d071999719617192a718f271,
        0x8bb718857184e71818717e1717ab71776717407170a716d5716a07166b716367,
        0x1602715cd715997156571531714fe714ca714977146471431713fe713cb71399,
        0x713677133571303712d17129f7126e7123c7120b711da711aa71179711487111,
        0x8710e8710b871088710587102970ff970fca70f9b70f6c70f3d70f0f70ee070e,
        0xb270e8470e5670e2870dfa70dcc70d9f70d7270d4570d1770ceb70cbe70c9170,
        0xc6570c3870c0c70be070bb470b8870b5d70b3170b0670adb70ab070a8570a5a7,
        0x0a2f70a05709da709b0709867095b7093270908708de708b57088b7086270839,
        0x70810707e7707be707957076d707447071c706f4706cb706a47067c706547062,
        0xc70605705dd705b67058f70568705417051a704f4704cd704a7704807045a704,
        0x347040e703e8703c27039d70377703527032c70307702e2702bd702987027370,
        0x24e7022a70205701e1701bd7019870174701507012c70109700e5700c17009e7,
        0x007b7005770034700116ffee6ffcb6ffa86ff866ff636ff416ff1e6fefc6feda,
        0x6feb86fe966fe746fe526fe306fe0f6fded6fdcc6fdab6fd896fd686fd476fd2,
        0x66fd056fce56fcc46fca36fc836fc626fc426fc226fc026fbe26fbc26fba26fb,
        0x826fb626fb436fb236fb046fae56fac56faa66fa876fa686fa496fa2a6fa0c6f,
        0x9ed6f9ce6f9b06f9916f9736f9556f9376f9196f8fb6f8dd6f8bf6f8a16f8846,
        0xf8666f8486f82b6f80e6f7f06f7d36f7b66f7996f77c6f75f6f7436f7266f709,
        0x6f6ed6f6d06f6b46f6986f67b6f65f6f6436f6276f60b6f5ef6f5d46f5b86f59,
        0xc6f5816f5656f54a6f52f6f5136f4f86f4dd6f4c26f4a76f48c6f4716f4576f4,
        0x3c6f4226f4076f3ed6f3d26f3b86f39e6f3846f36a6f3506f3366f31c6f3026f,
        0x2e86f2cf6f2b56f29b6f2826f2696f24f6f2366f21d6f2046f1eb6f1d26f1b96,
        0xf1a06f1886f16f6f1566f13e6f1256f10d6f0f56f0dc6f0c46f0ac6f0946f07c,
        0x6f0646f04c6f0346f01c6f0056efed6efd66efbe6efa76ef8f6ef786ef616ef4,
        0xa6ef336ef1c6ef056eeee6eed76eec06eeaa6ee936ee7c6ee666ee4f6ee396ee,
        0x236ee0c6edf66ede06edca6edb46ed9e6ed886ed726ed5d6ed476ed316ed1c6e,
        0xd066ecf16ecdb6ecc66ecb16ec9c6ec866ec716ec5c6ec476ec326ec1e6ec096,
        0xebf46ebdf6ebcb6ebb66eba26eb8d6eb796eb656eb506eb3c6eb286eb146eb00,
        0x6eaec6ead86eac46eab06ea9d6ea896ea756ea626ea4e6ea3b6ea276ea146ea0,
        0x16e9ee6e9db6e9c76e9b46e9a16e98e6e97c6e9696e9566e9436e9316e91e6e9,
        0x0c6e8f96e8e76e8d46e8c26e8b06e89e6e88b6e8796e8676e8556e8436e8316e,
        0x8206e80e6e7fc6e7eb6e7d96e7c76e7b66e7a56e7936e7826e7716e75f6e74e6,
        0xe73d6e72c6e71b6e70a6e6f96e6e86e6d86e6c76e6b66e6a66e6956e6846e674,
        0x6e6646e6536e6436e6336e6226e6126e6026e5f26e5e26e5d26e5c26e5b36e5a,
        0x36e5936e5836e5746e5646e5556e5456e5366e5266e5176e5086e4f96e4ea6e4,
        0xda6e4cb6e4bc6e4ad6e49f6e4906e4816e4726e4646e4556e4466e4386e4296e,
        0x41b6e40c6e3fe6e3f06e3e26e3d36e3c56e3b76e3a96e39b6e38d6e37f6e3726,
        0xe3646e3566e3496e33b6e32d6e3206e3126e3056e2f86e2ea6e2dd6e2d06e2c3,
        0x6e2b56e2a86e29b6e28e6e2816e2756e2686e25b6e24e6e2426e2356e2286e21,
        0xc6e20f6e2036e1f76e1ea6e1de6e1d26e1c66e1ba6e1ae6e1a26e1966e18a6e1,
        0x7e6e1726e1666e15a6e14f6e1436e1386e12c6e1216e1156e10a6e0fe6e0f36e,
        0x0e86e0dd6e0d26e0c66e0bb6e0b06e0a56e09b6e0906e0856e07a6e0706e0656,
        0xe05a6e0506e0456e03b6e0306e0266e01c6e0126e0076dffd6dff36dfe96dfdf,
        0x6dfd56dfcb6dfc16dfb76dfae6dfa46df9a6df916df876df7e6df746df6b6df6,
        0x16df586df4f6df466df3c6df336df2a6df216df186df0f6df066defe6def56de,
        0xec6dee36dedb6ded26deca6dec16deb96deb06dea86dea06de976de8f6de876d,
        0xe7f6de776de6f6de676de5f6de576de4f6de486de406de386de316de296de226,
        0xde1a6de136de0b6de046ddfd6ddf66ddee6dde76dde06ddd96ddd26ddcb6ddc5,
        0x6ddbe6ddb76ddb06ddaa6dda36dd9c6dd966dd8f6dd896dd836dd7c6dd766dd7,
        0x06dd6a6dd646dd5e6dd586dd526dd4c6dd466dd406dd3a6dd356dd2f6dd296dd,
        0x246dd1e6dd196dd136dd0e6dd096dd036dcfe6dcf96dcf46dcef6dcea6dce56d,
        0xce06dcdb6dcd66dcd26dccd6dcc86dcc46dcbf6dcbb6dcb66dcb26dcae6dca96,
        0xdca56dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc816dc7e6dc7a6dc76,
        0x6dc736dc6f6dc6c6dc686dc656dc626dc5f6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc476dc446dc416dc3e6dc3c6dc396dc376dc346dc326dc306dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc106dc0f6dc0e6dc0d6dc0b6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fe797f4797e0797c37979c7976c79733796f1796a679653795f8795947952,
        0x9794b77943e793be79338792ac7921a79183790e77904778fa378efa78e4e78d,
        0x9f78ced78c3778b8078ac678a0a7894c7888d787cd7870b7864878585784c178,
        0x3fc7833778272781ac780e77802277f5d77e9977dd577d1177c4e77b8b77ac97,
        0x7a087794877888777c97770b7764f77593774d87741e77365772ad771f777141,
        0x7708c76fd976f2776e7676dc676d1776c6976bbc76b1176a67769be769167686,
        0xf767c97672576681765df7653e7649e763ff76361762c4762297618e760f5760,
        0x5c75fc575f2f75e9975e0575d7275ce075c4e75bbe75b2f75aa175a137598775,
        0x8fc75871757e87575f756d875651755cb75546754c27543f753bc7533b752ba7,
        0x523a751bb7513d750c07504374fc874f4d74ed274e5974de074d6874cf174c7b,
        0x74c0574b9074b1c74aa874a35749c374952748e174871748017479274724746b,
        0x77464a745de74572745077449d74433743ca74361742f9742927422b741c5741,
        0x5f740fa740957403173fce73f6b73f0873ea773e4573de473d8473d2473cc573,
        0xc6673c0873baa73b4d73af073a9473a38739dd7398273927738cd738747381b7,
        0x37c27376a73712736bb736647360d735b7735627350c734b8734637340f733bc,
        0x7336873316732c37327173220731ce7317e7312d730dd7308d7303e72fef72fa,
        0x072f5272f0472eb672e6972e1c72dd072d8372d3872cec72ca172c5672c0b72b,
        0xc172b7772b2e72ae572a9c72a5372a0b729c37297b72934728ed728a67285f72,
        0x819727d37278e7274872703726bf7267a72636725f2725ae7256b72528724e57,
        0x24a3724607241e723dd7239b7235a72319722d8722987225872218721d872199,
        0x721597211a720dc7209d7205f7202171fe371fa671f6871f2b71eef71eb271e7,
        0x671e3a71dfe71dc271d8771d4b71d1071cd571c9b71c6071c2671bec71bb371b,
        0x7971b4071b0771ace71a9571a5d71a24719ec719b47197d719457190e718d771,
        0x8a07186971833717fc717c6717907175b71725716f0716bb71686716517161c7,
        0x15e8715b37157f7154b71518714e4714b17147d7144a71417713e5713b271380,
        0x7134e7131c712ea712b8712867125571224711f3711c27119171161711307110,
        0x0710d0710a071070710417101170fe270fb370f8470f5570f2670ef770ec970e,
        0x9b70e6d70e3f70e1170de370db670d8870d5b70d2e70d0170cd470ca870c7b70,
        0xc4f70c2270bf670bca70b9e70b7370b4770b1c70af070ac570a9a70a6f70a447,
        0x0a1a709ef709c57099b70970709467091d708f3708c9708a0708767084d70824,
        0x707fb707d2707a970781707587073070708706df706b77069070668706407061,
        0x9705f1705ca705a37057c705557052e70507704e0704ba704937046d70447704,
        0x21703fb703d5703af7038a703647033f7031a702f4702cf702aa702857026170,
        0x23c70217701f3701cf701aa70186701627013e7011b700f7700d3700b07008c7,
        0x00697004670023700006ffdd6ffba6ff976ff756ff526ff306ff0d6feeb6fec9,
        0x6fea76fe856fe636fe416fe206fdfe6fddd6fdbb6fd9a6fd796fd586fd376fd1,
        0x66fcf56fcd46fcb46fc936fc736fc526fc326fc126fbf26fbd26fbb26fb926fb,
        0x726fb536fb336fb146faf46fad56fab66fa976fa776fa596fa3a6fa1b6f9fc6f,
        0x9de6f9bf6f9a16f9826f9646f9466f9286f90a6f8ec6f8ce6f8b06f8926f8756,
        0xf8576f83a6f81c6f7ff6f7e26f7c56f7a86f78b6f76e6f7516f7346f7186f6fb,
        0x6f6de6f6c26f6a66f6896f66d6f6516f6356f6196f5fd6f5e16f5c66f5aa6f58,
        0xf6f5736f5586f53c6f5216f5066f4eb6f4d06f4b56f49a6f47f6f4646f4496f4,
        0x2f6f4146f3fa6f3df6f3c56f3ab6f3916f3776f35c6f3436f3296f30f6f2f56f,
        0x2db6f2c26f2a86f28f6f2756f25c6f2436f22a6f2106f1f76f1de6f1c66f1ad6,
        0xf1946f17b6f1636f14a6f1316f1196f1016f0e86f0d06f0b86f0a06f0886f070,
        0x6f0586f0406f0286f0116eff96efe16efca6efb26ef9b6ef846ef6d6ef556ef3,
        0xe6ef276ef106eef96eee26eecc6eeb56ee9e6ee886ee716ee5b6ee446ee2e6ee,
        0x186ee016edeb6edd56edbf6eda96ed936ed7d6ed676ed526ed3c6ed266ed116e,
        0xcfb6ece66ecd16ecbb6eca66ec916ec7c6ec676ec526ec3d6ec286ec136ebfe6,
        0xebea6ebd56ebc06ebac6eb976eb836eb6f6eb5a6eb466eb326eb1e6eb0a6eaf6,
        0x6eae26eace6eaba6eaa66ea936ea7f6ea6c6ea586ea456ea316ea1e6ea0b6e9f,
        0x76e9e46e9d16e9be6e9ab6e9986e9856e9726e95f6e94d6e93a6e9276e9156e9,
        0x026e8f06e8dd6e8cb6e8b96e8a76e8946e8826e8706e85e6e84c6e83a6e8296e,
        0x8176e8056e7f36e7e26e7d06e7bf6e7ad6e79c6e78a6e7796e7686e7576e7466,
        0xe7356e7246e7136e7026e6f16e6e06e6cf6e6bf6e6ae6e69d6e68d6e67c6e66c,
        0x6e65b6e64b6e63b6e62b6e61a6e60a6e5fa6e5ea6e5da6e5ca6e5bb6e5ab6e59,
        0xb6e58b6e57c6e56c6e55c6e54d6e53e6e52e6e51f6e5106e5006e4f16e4e26e4,
        0xd36e4c46e4b56e4a66e4976e4886e47a6e46b6e45c6e44e6e43f6e4316e4226e,
        0x4146e4056e3f76e3e96e3db6e3cc6e3be6e3b06e3a26e3946e3866e3796e36b6,
        0xe35d6e34f6e3426e3346e3276e3196e30c6e2fe6e2f16e2e46e2d66e2c96e2bc,
        0x6e2af6e2a26e2956e2886e27b6e26e6e2616e2556e2486e23b6e22f6e2226e21,
        0x66e2096e1fd6e1f16e1e46e1d86e1cc6e1c06e1b46e1a86e19c6e1906e1846e1,
        0x786e16c6e1606e1556e1496e13d6e1326e1266e11b6e10f6e1046e0f96e0ed6e,
        0x0e26e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e0806e0756e06a6e0606,
        0xe0556e04b6e0406e0366e02b6e0216e0176e00c6e0026dff86dfee6dfe46dfda,
        0x6dfd06dfc66dfbc6dfb36dfa96df9f6df966df8c6df826df796df6f6df666df5,
        0xd6df536df4a6df416df386df2f6df266df1d6df146df0b6df026def96def06de,
        0xe86dedf6ded66dece6dec56debd6deb46deac6dea46de9b6de936de8b6de836d,
        0xe7b6de736de6b6de636de5b6de536de4c6de446de3c6de346de2d6de256de1e6,
        0xde166de0f6de086de006ddf96ddf26ddeb6dde46dddd6ddd66ddcf6ddc86ddc1,
        0x6ddba6ddb46ddad6dda66dda06dd996dd936dd8c6dd866dd806dd796dd736dd6,
        0xd6dd676dd616dd5b6dd556dd4f6dd496dd436dd3d6dd376dd326dd2c6dd266dd,
        0x216dd1b6dd166dd116dd0b6dd066dd016dcfc6dcf66dcf16dcec6dce76dce26d,
        0xcde6dcd96dcd46dccf6dccb6dcc66dcc16dcbd6dcb86dcb46dcb06dcab6dca76,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc836dc7f6dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc636dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc426dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 198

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
        checkHeight grid (reachTick 151 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 198 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 198 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 198 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 198 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P198
