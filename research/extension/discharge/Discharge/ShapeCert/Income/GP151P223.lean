import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P223

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007fb7d7fa037f7b47f4c17f15b7edbb7e9e87e6137e2417de7f7dad47d74,
        0xb7d3de7d08e7cd5c7ca4b7c7557c47d7c1be7bf177bc897ba137b7b07b5607b3,
        0x237b0f97aedf7acd57aad97a8ec7a70d7a53a7a3737a1b97a00879e6379cc879,
        0xb35799ad7982c796b479544793dd7927c7912278fce78e8278d3c78bfc78ac17,
        0x898d7885d787337860e784ee783d3782bc781a97809b77f9277e8c77d8a77c8c,
        0x77b9177a9a779a7778b7777ca776e0775fa7751677436773587727d771a5770d,
        0x076ffd76f2d76e5f76d9476ccb76c0476b4076a7d769bd768ff768437678a766,
        0xd27661c76568764b57640576356762a9761fe76155760ad7600675f6275ebf75,
        0xe1d75d7d75cde75c4175ba575b0b75a72759da75944758af7581b75789756f77,
        0x5667755d87554b754be75433753a87531f75297752107518a751057508174ffe,
        0x74f7c74efb74e7b74dfc74d7e74d0174c8474c0974b8e74b1574a9c74a24749a,
        0xd74936748c17484c747d874765746f27468174610745a074530744c274454743,
        0xe67437a7430e742a374238741ce74165740fd740957402d73fc773f6073efb73,
        0xe9673e3273dce73d6b73d0973ca773c4573be473b8473b2473ac573a6773a087,
        0x39ab7394e738f17389573839737de737847372a736d0736777361e735c67356e,
        0x73517734c07346a73414733be7336973315732c07326d73219731c6731747312,
        0x2730d07307f7302e72fdd72f8d72f3d72eee72e9f72e5072e0272db472d6672d,
        0x1972ccd72c8072c3472be872b9d72b5272b0772abd72a7372a29729e07299772,
        0x94e72906728be728767282e727e7727a07275a72714726ce7268872643725fe7,
        0x25b97257572531724ed724a97246672423723e07239e7235c7231a722d872297,
        0x7225672215721d5721947215472115720d572096720577201871fda71f9b71f5,
        0xd71f2071ee271ea571e6871e2b71dee71db271d7671d3a71cfe71cc371c8871c,
        0x4d71c1271bd771b9d71b6371b2971aef71ab671a7d71a4471a0b719d27199a71,
        0x9627192a718f2718ba718837184c71815717de717a8717717173b71705716cf7,
        0x169a716647162f715fa715c5715907155c71528714f3714c07148c7145871425,
        0x713f2713bf7138c7135971326712f4712c2712907125e7122c711fb711ca7119,
        0x8711677113771106710d5710a571075710457101570fe570fb670f8670f5770f,
        0x2870ef970eca70e9b70e6d70e3f70e1070de270db470d8770d5970d2c70cfe70,
        0xcd170ca470c7770c4b70c1e70bf270bc570b9970b6d70b4170b1670aea70abe7,
        0x0a9370a6870a3d70a12709e7709bc70992709687093d70913708e9708bf70895,
        0x7086c7084270819707f0707c77079e707757074c70723706fb706d3706aa7068,
        0x27065a706327060b705e3705bb705947056d705457051e704f8704d1704aa704,
        0x837045d7043770410703ea703c47039e70378703537032d70308702e2702bd70,
        0x298702737024e7022970204701e0701bb70197701737014e7012a70106700e37,
        0x00bf7009b7007870054700317000e6ffea6ffc76ffa46ff826ff5f6ff3c6ff1a,
        0x6fef76fed56feb36fe906fe6e6fe4c6fe2a6fe096fde76fdc56fda46fd836fd6,
        0x16fd406fd1f6fcfe6fcdd6fcbc6fc9b6fc7b6fc5a6fc3a6fc196fbf96fbd96fb,
        0xb96fb996fb796fb596fb396fb1a6fafa6fadb6fabb6fa9c6fa7d6fa5e6fa3f6f,
        0xa206fa016f9e26f9c36f9a56f9866f9686f94a6f92b6f90d6f8ef6f8d16f8b36,
        0xf8956f8776f85a6f83c6f81f6f8016f7e46f7c76f7a96f78c6f76f6f7526f735,
        0x6f7196f6fc6f6df6f6c36f6a66f68a6f66e6f6516f6356f6196f5fd6f5e16f5c,
        0x56f5aa6f58e6f5726f5576f53b6f5206f5046f4e96f4ce6f4b36f4986f47d6f4,
        0x626f4476f42d6f4126f3f76f3dd6f3c36f3a86f38e6f3746f35a6f33f6f3256f,
        0x30c6f2f26f2d86f2be6f2a56f28b6f2726f2586f23f6f2266f20c6f1f36f1da6,
        0xf1c16f1a86f18f6f1766f15e6f1456f12d6f1146f0fc6f0e36f0cb6f0b36f09a,
        0x6f0826f06a6f0526f03a6f0236f00b6eff36efdb6efc46efac6ef956ef7d6ef6,
        0x66ef4f6ef386ef216ef0a6eef36eedc6eec56eeae6ee976ee816ee6a6ee536ee,
        0x3d6ee276ee106edfa6ede46edcd6edb76eda16ed8b6ed756ed606ed4a6ed346e,
        0xd1e6ed096ecf36ecde6ecc86ecb36ec9e6ec896ec736ec5e6ec496ec346ec1f6,
        0xec0a6ebf66ebe16ebcc6ebb86eba36eb8e6eb7a6eb666eb516eb3d6eb296eb15,
        0x6eb016eaed6ead96eac56eab16ea9d6ea896ea766ea626ea4e6ea3b6ea276ea1,
        0x46ea016e9ed6e9da6e9c76e9b46e9a16e98e6e97b6e9686e9556e9436e9306e9,
        0x1d6e90b6e8f86e8e66e8d36e8c16e8af6e89c6e88a6e8786e8666e8546e8426e,
        0x8306e81e6e80c6e7fa6e7e96e7d76e7c66e7b46e7a36e7916e7806e76e6e75d6,
        0xe74c6e73b6e72a6e7196e7086e6f76e6e66e6d56e6c46e6b46e6a36e6926e682,
        0x6e6716e6616e6506e6406e6306e61f6e60f6e5ff6e5ef6e5df6e5cf6e5bf6e5a,
        0xf6e5a06e5906e5806e5706e5616e5516e5426e5326e5236e5146e5046e4f56e4,
        0xe66e4d76e4c86e4b96e4aa6e49b6e48c6e47d6e46e6e4606e4516e4426e4346e,
        0x4256e4176e4086e3fa6e3ec6e3dd6e3cf6e3c16e3b36e3a56e3976e3896e37b6,
        0xe36d6e35f6e3526e3446e3366e3296e31b6e30e6e3006e2f36e2e66e2d86e2cb,
        0x6e2be6e2b16e2a46e2976e28a6e27d6e2706e2636e2566e2496e23d6e2306e22,
        0x46e2176e20b6e1fe6e1f26e1e56e1d96e1cd6e1c16e1b56e1a86e19c6e1906e1,
        0x846e1796e16d6e1616e1556e14a6e13e6e1326e1276e11b6e1106e1046e0f96e,
        0x0ee6e0e36e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e0806e0756e06a6,
        0xe0606e0556e04a6e0406e0356e02b6e0216e0166e00c6e0026dff86dfee6dfe4,
        0x6dfda6dfd06dfc66dfbc6dfb26dfa86df9f6df956df8b6df826df786df6f6df6,
        0x56df5c6df536df496df406df376df2e6df256df1c6df136df0a6df016def86de,
        0xef6dee76dede6ded56decd6dec46debc6deb36deab6dea36de9a6de926de8a6d,
        0xe826de7a6de726de6a6de626de5a6de526de4a6de436de3b6de336de2c6de246,
        0xde1d6de156de0e6de066ddff6ddf86ddf16ddea6dde36dddb6ddd46ddce6ddc7,
        0x6ddc06ddb96ddb26ddac6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x26dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2b6dd,
        0x256dd1f6dd1a6dd156dd0f6dd0a6dd056dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd36dcce6dcc96dcc56dcc06dcbc6dcb76dcb36dcae6dcaa6,
        0xdca66dca26dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc666dc626dc5f6dc5c6dc596dc566dc526dc506dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc176dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7fbbe7fabe7f8d57f6317f3017ef7d7ebc27e7ed7e41a7e0517dc9b7d9027d58,
        0x87d22a7ceea7cbc97c8c77c5e17c3167c0637bdc97bb487b8db7b6827b43c7b2,
        0x097afe77add67abd37a9df7a7f97a6207a4547a2937a0de79f3379d9379bfc79,
        0xa6f798ea7976e795fa7948e7932a791cd7907678f2778ddd78c9a78b5d78a257,
        0x88f3787c7786a07857d7845f7834678232781217801577f0e77e0a77d0a77c0d,
        0x77b1577a1f7792e7783f777547766c77587774a5773c6772ea772117713a7706,
        0x676f9476ec576df976d2f76c6776ba176ade76a1d7695e768a1767e67672d766,
        0x76765c17650e7645d763ad762ff76253761a9761007605975fb475f1075e6e75,
        0xdcd75d2d75c8f75bf375b5875abe75a267598f758f975865757d275740756af7,
        0x5620755917550475478753ed75364752db75253751cd75147750c37503f74fbd,
        0x74f3b74ebb74e3b74dbd74d3f74cc274c4674bcb74b5174ad874a60749e87497,
        0x1748fb74886748127479e7472c746b974648745d874568744f97448b7441d743,
        0xb074344742d87426d742037419a74131740c87406173ffa73f9373f2e73ec873,
        0xe6473e0073d9d73d3a73cd773c7673c1573bb473b5473af573a9673a37739d97,
        0x397c7391f738c3738677380c737b173757736fd736a37364a735f27359a73543,
        0x734eb734957343f733e9733947333f732ea7329673243731f07319d7314b730f,
        0x9730a7730567300572fb572f6572f1572ec672e7772e2972ddb72d8d72d4072c,
        0xf372ca672c5a72c0e72bc272b7772b2c72ae272a9872a4e72a04729bb7297272,
        0x92a728e27289a728527280b727c47277d72737726f1726ab7266672620725dc7,
        0x2597725537250f724cb724887244572402723bf7237d7233b722f9722b872277,
        0x72236721f5721b47217472134720f5720b5720767203771ff971fba71f7c71f3,
        0xe71f0171ec371e8671e4971e0d71dd071d9471d5871d1c71ce171ca571c6a71c,
        0x2f71bf571bba71b8071b4671b0c71ad371a9971a6071a27719ef719b67197e71,
        0x9467190e718d67189f7186771830717fa717c37178c7175671720716ea716b47,
        0x167f7164a71614715df715ab71576715427150e714d9714a6714727143e7140b,
        0x713d8713a571372713407130d712db712a9712777124571214711e2711b17118,
        0x07114f7111e710ee710bd7108d7105d7102d70ffd70fcd70f9e70f6e70f3f70f,
        0x1070ee170eb370e8470e5670e2770df970dcb70d9e70d7070d4270d1570ce870,
        0xcbb70c8e70c6170c3470c0870bdb70baf70b8370b5770b2b70b0070ad470aa97,
        0x0a7d70a5270a27709fc709d2709a77097d7095270928708fe708d4708aa70881,
        0x708577082e70804707db707b27078970760707387070f706e7706be706967066,
        0xe706467061e705f7705cf705a87058070559705327050b704e4704bd70497704,
        0x707044a70423703fd703d7703b17038b70366703407031a702f5702d0702aa70,
        0x285702607023c70217701f2701ce701a970185701617013c70118700f4700d17,
        0x00ad7008970066700427001f6fffc6ffd96ffb66ff936ff706ff4d6ff2b6ff08,
        0x6fee66fec46fea16fe7f6fe5d6fe3b6fe1a6fdf86fdd66fdb56fd936fd726fd5,
        0x16fd306fd0e6fced6fccd6fcac6fc8b6fc6b6fc4a6fc2a6fc096fbe96fbc96fb,
        0xa96fb896fb696fb496fb2a6fb0a6faea6facb6faac6fa8c6fa6d6fa4e6fa2f6f,
        0xa106f9f26f9d36f9b46f9966f9776f9596f93a6f91c6f8fe6f8e06f8c26f8a46,
        0xf8866f8696f84b6f82d6f8106f7f36f7d56f7b86f79b6f77e6f7616f7446f727,
        0x6f70a6f6ee6f6d16f6b46f6986f67c6f65f6f6436f6276f60b6f5ef6f5d36f5b,
        0x76f59c6f5806f5646f5496f52d6f5126f4f76f4dc6f4c16f4a56f48a6f4706f4,
        0x556f43a6f41f6f4056f3ea6f3d06f3b56f39b6f3816f3676f34c6f3326f3196f,
        0x2ff6f2e56f2cb6f2b16f2986f27e6f2656f24b6f2326f2196f2006f1e76f1ce6,
        0xf1b56f19c6f1836f16a6f1516f1396f1206f1086f0ef6f0d76f0bf6f0a76f08e,
        0x6f0766f05e6f0466f02e6f0176efff6efe76efd06efb86efa16ef896ef726ef5,
        0xb6ef436ef2c6ef156eefe6eee76eed06eeb96eea36ee8c6ee756ee5f6ee486ee,
        0x326ee1b6ee056edef6edd96edc26edac6ed966ed806ed6b6ed556ed3f6ed296e,
        0xd146ecfe6ece96ecd36ecbe6eca86ec936ec7e6ec696ec546ec3f6ec2a6ec156,
        0xec006ebeb6ebd76ebc26ebad6eb996eb846eb706eb5b6eb476eb336eb1f6eb0b,
        0x6eaf76eae36eacf6eabb6eaa76ea936ea7f6ea6c6ea586ea456ea316ea1e6ea0,
        0xa6e9f76e9e46e9d16e9be6e9aa6e9976e9846e9726e95f6e94c6e9396e9276e9,
        0x146e9016e8ef6e8dc6e8ca6e8b86e8a56e8936e8816e86f6e85d6e84b6e8396e,
        0x8276e8156e8036e7f26e7e06e7ce6e7bd6e7ab6e79a6e7886e7776e7666e7556,
        0xe7436e7326e7216e7106e6ff6e6ee6e6dd6e6cd6e6bc6e6ab6e69b6e68a6e679,
        0x6e6696e6596e6486e6386e6286e6176e6076e5f76e5e76e5d76e5c76e5b76e5a,
        0x76e5986e5886e5786e5696e5596e5496e53a6e52b6e51b6e50c6e4fd6e4ed6e4,
        0xde6e4cf6e4c06e4b16e4a26e4936e4846e4766e4676e4586e44a6e43b6e42c6e,
        0x41e6e4106e4016e3f36e3e56e3d66e3c86e3ba6e3ac6e39e6e3906e3826e3746,
        0xe3666e3596e34b6e33d6e3306e3226e3146e3076e2fa6e2ec6e2df6e2d26e2c4,
        0x6e2b76e2aa6e29d6e2906e2836e2766e2696e25d6e2506e2436e2366e22a6e21,
        0xd6e2116e2046e1f86e1ec6e1df6e1d36e1c76e1bb6e1ae6e1a26e1966e18a6e1,
        0x7f6e1736e1676e15b6e14f6e1446e1386e12d6e1216e1166e10a6e0ff6e0f46e,
        0x0e86e0dd6e0d26e0c76e0bc6e0b16e0a66e09b6e0906e0856e07a6e0706e0656,
        0xe05a6e0506e0456e03b6e0306e0266e01c6e0116e0076dffd6dff36dfe96dfdf,
        0x6dfd56dfcb6dfc16dfb76dfad6dfa46df9a6df906df876df7d6df746df6a6df6,
        0x16df576df4e6df456df3c6df336df296df206df176df0e6df066defd6def46de,
        0xeb6dee26deda6ded16dec96dec06deb86deaf6dea76de9f6de966de8e6de866d,
        0xe7e6de766de6e6de666de5e6de566de4e6de466de3f6de376de2f6de286de206,
        0xde196de116de0a6de036ddfc6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb66ddaf6dda86dda26dd9b6dd956dd8e6dd886dd816dd7b6dd756dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3f6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0d6dd076dd026dcfd6dcf86dcf26dced6dce86dce36d,
        0xcdf6dcda6dcd56dcd06dccc6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca46dc9f6dc9b6dc976dc936dc8f6dc8b6dc886dc846dc806dc7c6dc796dc75,
        0x6dc726dc6e6dc6b6dc676dc646dc616dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 223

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
        checkHeight grid (reachTick 151 223) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 223 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 223 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 223 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 223 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P223
