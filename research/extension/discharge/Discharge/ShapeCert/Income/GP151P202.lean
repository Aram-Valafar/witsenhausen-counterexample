import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7f87a7e07a7b87a7807a7387a6e37a67e7a60d7a58e7a5027a46a7a3c,
        0x87a31b7a2657a1a57a0dd7a00e79f3879e5c79d7a79c9479baa79abc799ca798,
        0xd6797df796e7795ed794f2793f6792f9791fd791007900478f0878e0d78d1378,
        0xc1978b2178a29789337883f7874c7865a7856a7847c78390782a5781bc780d57,
        0x7ff077f0c77e2b77d4b77c6e77b9277ab8779e07790a778357776377693775c4,
        0x774f77742c773637729c771d6771127705076f9076ed176e1476d5976c9f76be,
        0x776b3176a7c769c97691776867767b87670b76660765b57650d76465763bf763,
        0x1b76278761d6761357609675ff875f5c75ec075e2675d8d75cf575c5f75bca75,
        0xb3575aa275a1075980758f075861757d475747756bc75631755a87551f754987,
        0x54127538c75308752847520175180750ff7507f7500074f8274f0474e8874e0c,
        0x74d9274d1874c9e74c2674bae74b3874ac274a4c749d874964748f17487f7480,
        0xd7479c7472c746bd7464e745e074573745067449a7442e743c474359742f0742,
        0x877421f741b774150740e9740837401e73fb973f5573ef273e8f73e2c73dca73,
        0xd6973d0873ca873c4873be973b8a73b2c73ace73a7173a14739b87395c739017,
        0x38a67384c737f2737987373f736e77368f73637735e07358973533734dd73488,
        0x73433733de7338a73336732e3732907323e731ec7319a73149730f8730a77305,
        0x77300772fb872f6972f1a72ecb72e7e72e3072de372d9672d4972cfd72cb172c,
        0x6672c1a72bd072b8572b3b72af172aa872a5e72a16729cd729857293d728f572,
        0x8ae7286772820727da727947274e72708726c37267e7263a725f5725b17256d7,
        0x252a724e7724a4724617241f723dc7239b7235972318722d7722967225572215,
        0x721d5721957215672116720d7720987205a7201c71fde71fa071f6271f2571ee,
        0x871eab71e6e71e3271df671dba71d7e71d4271d0771ccc71c9171c5771c1c71b,
        0xe271ba871b6e71b3571afb71ac271a8971a5171a18719e0719a8719707193871,
        0x901718c9718927185b71825717ee717b8717827174c71716716e1716ab716767,
        0x16417160c715d8715a37156f7153b71507714d3714a07146c7143971406713d3,
        0x713a17136e7133c7130a712d8712a6712747124371211711e0711af7117e7114,
        0xe7111d710ed710bd7108c7105d7102d70ffd70fce70f9f70f7070f4170f1270e,
        0xe370eb570e8670e5870e2a70dfc70dce70da170d7370d4670d1970cec70cbf70,
        0xc9270c6570c3970c0d70be070bb470b8870b5d70b3170b0670ada70aaf70a847,
        0x0a5970a2e70a03709d9709ae709847095a7093070906708dc708b2708897085f,
        0x708367080d707e4707bb70792707697074170719706f0706c8706a0706787065,
        0x07062870601705d9705b27058b705647053d70516704ef704c8704a27047b704,
        0x557042f70409703e3703bd70397703727034c7032770301702dc702b77029270,
        0x26d7024870224701ff701db701b6701927016e7014a7012670102700de700bb7,
        0x009770074700507002d7000a6ffe76ffc46ffa16ff7e6ff5c6ff396ff176fef5,
        0x6fed26feb06fe8e6fe6c6fe4a6fe296fe076fde56fdc46fda26fd816fd606fd3,
        0xf6fd1e6fcfd6fcdc6fcbb6fc9b6fc7a6fc5a6fc396fc196fbf96fbd96fbb96fb,
        0x996fb796fb596fb3a6fb1a6fafb6fadb6fabc6fa9d6fa7e6fa5f6fa406fa216f,
        0xa026f9e36f9c56f9a66f9886f96a6f94b6f92d6f90f6f8f16f8d36f8b56f8976,
        0xf87a6f85c6f83f6f8216f8046f7e66f7c96f7ac6f78f6f7726f7556f7386f71c,
        0x6f6ff6f6e36f6c66f6aa6f68d6f6716f6556f6396f61d6f6016f5e56f5c96f5a,
        0xd6f5926f5766f55b6f53f6f5246f5096f4ee6f4d26f4b76f49c6f4826f4676f4,
        0x4c6f4316f4176f3fc6f3e26f3c76f3ad6f3936f3796f35f6f3456f32b6f3116f,
        0x2f76f2dd6f2c46f2aa6f2916f2776f25e6f2446f22b6f2126f1f96f1e06f1c76,
        0xf1ae6f1956f17c6f1646f14b6f1336f11a6f1026f0e96f0d16f0b96f0a16f089,
        0x6f0716f0596f0416f0296f0116effa6efe26efca6efb36ef9c6ef846ef6d6ef5,
        0x66ef3f6ef276ef106eef96eee36eecc6eeb56ee9e6ee886ee716ee5a6ee446ee,
        0x2e6ee176ee016edeb6edd56edbf6eda96ed936ed7d6ed676ed516ed3c6ed266e,
        0xd106ecfb6ece56ecd06ecbb6eca56ec906ec7b6ec666ec516ec3c6ec276ec126,
        0xebfd6ebe96ebd46ebbf6ebab6eb966eb826eb6e6eb596eb456eb316eb1d6eb09,
        0x6eaf56eae16eacd6eab96eaa56ea916ea7e6ea6a6ea576ea436ea306ea1c6ea0,
        0x96e9f66e9e26e9cf6e9bc6e9a96e9966e9836e9706e95e6e94b6e9386e9266e9,
        0x136e9006e8ee6e8dc6e8c96e8b76e8a56e8926e8806e86e6e85c6e84a6e8386e,
        0x8266e8156e8036e7f16e7e06e7ce6e7bc6e7ab6e79a6e7886e7776e7666e7546,
        0xe7436e7326e7216e7106e6ff6e6ee6e6de6e6cd6e6bc6e6ab6e69b6e68a6e67a,
        0x6e6696e6596e6496e6386e6286e6186e6086e5f86e5e86e5d86e5c86e5b86e5a,
        0x86e5986e5896e5796e5696e55a6e54a6e53b6e52b6e51c6e50d6e4fe6e4ee6e4,
        0xdf6e4d06e4c16e4b26e4a36e4946e4866e4776e4686e4596e44b6e43c6e42e6e,
        0x41f6e4116e4026e3f46e3e66e3d86e3c96e3bb6e3ad6e39f6e3916e3836e3766,
        0xe3686e35a6e34c6e33f6e3316e3246e3166e3096e2fb6e2ee6e2e16e2d36e2c6,
        0x6e2b96e2ac6e29f6e2926e2856e2786e26b6e25e6e2526e2456e2386e22c6e21,
        0xf6e2136e2066e1fa6e1ed6e1e16e1d56e1c96e1bd6e1b06e1a46e1986e18c6e1,
        0x816e1756e1696e15d6e1516e1466e13a6e12f6e1236e1186e10c6e1016e0f66e,
        0x0ea6e0df6e0d46e0c96e0be6e0b36e0a86e09d6e0926e0876e07d6e0726e0676,
        0xe05d6e0526e0476e03d6e0336e0286e01e6e0146e0096dfff6dff56dfeb6dfe1,
        0x6dfd76dfcd6dfc36dfb96dfb06dfa66df9c6df926df896df7f6df766df6c6df6,
        0x36df5a6df506df476df3e6df356df2c6df236df1a6df116df086deff6def66de,
        0xed6dee56dedc6ded36decb6dec26deba6deb26dea96dea16de996de906de886d,
        0xe806de786de706de686de606de586de516de496de416de396de326de2a6de236,
        0xde1b6de146de0c6de056ddfe6ddf76ddef6dde86dde16ddda6ddd36ddcc6ddc5,
        0x6ddbf6ddb86ddb16ddaa6dda46dd9d6dd976dd906dd8a6dd836dd7d6dd776dd7,
        0x16dd6a6dd646dd5e6dd586dd526dd4c6dd466dd416dd3b6dd356dd2f6dd2a6dd,
        0x246dd1f6dd196dd146dd0e6dd096dd046dcff6dcfa6dcf46dcef6dcea6dce56d,
        0xce06dcdc6dcd76dcd26dccd6dcc96dcc46dcc06dcbb6dcb76dcb26dcae6dcaa6,
        0xdca56dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc826dc7e6dc7a6dc77,
        0x6dc736dc6f6dc6c6dc696dc656dc626dc5f6dc5c6dc586dc556dc526dc4f6dc4,
        0xc6dc4a6dc476dc446dc416dc3f6dc3c6dc396dc376dc346dc326dc306dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7fc7a7ec7a7cc7a79c7a75c7a70e7a6b17a6467a5cd7a5487a4b67a4197a37,
        0x17a2c07a2047a1407a07579fa279eca79deb79d0779c1e79b3279a427994f798,
        0x5a79762796697956e79473793777927a7917e7908178f8578e8a78d8f78c9578,
        0xb9c78aa4789ad788b8787c4786d2785e2784f2784057831a7823078148780627,
        0x7f7d77e9b77dba77cdc77bff77b2477a4b779747789f777cc776fa7762b7755d,
        0x77491773c7772ff7723877173770b176fef76f3076e7276db676cfc76c4376b8,
        0xc76ad676a2276970768bf7680f76762766b57660a76561764b9764127636d762,
        0xc97622676185760e57604775fa975f0e75e7375dd975d4175caa75c1475b7f75,
        0xaeb75a59759c875937758a87581a7578d7570175676755ec75563754db754557,
        0x53cf7534a752c675243751c07513f750bf7503f74fc174f4374ec674e4a74dcf,
        0x74d5474cdb74c6274bea74b7374afc74a8774a127499e7492a748b874846747d,
        0x574764746f47468574617745a97453c744d074464743f97438e74324742bb742,
        0x53741eb741837411c740b67405173fec73f8773f2373ec073e5d73dfb73d9973,
        0xd3873cd873c7873c1873bb973b5b73afd73a9f73a42739e67398a7392e738d37,
        0x38797381e737c57376c73713736bb736637360c735b57355e73508734b37345d,
        0x73409733b4733607330d732ba7326773215731c37317173120730cf7307f7302,
        0xf72fdf72f9072f4172ef372ea472e5772e0972dbc72d6f72d2372cd772c8b72c,
        0x4072bf572baa72b6072b1672acc72a8372a3a729f1729a97296172919728d172,
        0x88a72843727fd727b7727717272b726e6726a17265c72617725d37258f7254c7,
        0x2508724c57248272440723fd723bb7237a72338722f7722b67227572235721f5,
        0x721b57217572136720f7720b8720797203b71ffd71fbf71f8171f4371f0671ec,
        0x971e8c71e5071e1471dd871d9c71d6071d2571cea71caf71c7471c3971bff71b,
        0xc571b8b71b5171b1871adf71aa671a6d71a34719fc719c47198c719547191c71,
        0x8e5718ae718777184071809717d37179d7176771731716fb716c6716917165c7,
        0x1627715f2715bd715897155571521714ed714b9714867145371420713ed713ba,
        0x713877135571323712f1712bf7128d7125b7122a711f9711c871197711667113,
        0x571105710d5710a471075710457101570fe670fb670f8770f5870f2970efa70e,
        0xcc70e9d70e6f70e4170e1370de570db770d8a70d5d70d2f70d0270cd570ca870,
        0xc7c70c4f70c2370bf770bca70b9e70b7370b4770b1b70af070ac570a9970a6e7,
        0x0a4370a19709ee709c3709997096f709457091b708f1708c77089e708747084b,
        0x70821707f8707cf707a77077e707557072d70704706dc706b47068c706647063,
        0xc70615705ed705c67059e70577705507052970502704dc704b57048f70468704,
        0x427041c703f6703d0703aa703847035f7033970314702ef702c9702a47027f70,
        0x25b7023670211701ed701c8701a4701807015c7013870114700f0700cc700a97,
        0x0085700627003f7001c6fff86ffd56ffb36ff906ff6d6ff4b6ff286ff066fee3,
        0x6fec16fe9f6fe7d6fe5b6fe396fe186fdf66fdd56fdb36fd926fd716fd4f6fd2,
        0xe6fd0d6fced6fccc6fcab6fc8b6fc6a6fc4a6fc296fc096fbe96fbc96fba96fb,
        0x896fb696fb4a6fb2a6fb0b6faeb6facc6faac6fa8d6fa6e6fa4f6fa306fa126f,
        0x9f36f9d46f9b66f9976f9796f95a6f93c6f91e6f9006f8e26f8c46f8a66f8896,
        0xf86b6f84d6f8306f8126f7f56f7d86f7bb6f79e6f7816f7646f7476f72a6f70d,
        0x6f6f16f6d46f6b86f69b6f67f6f6636f6476f62b6f60f6f5f36f5d76f5bb6f5a,
        0x06f5846f5686f54d6f5326f5166f4fb6f4e06f4c56f4aa6f48f6f4746f4596f4,
        0x3f6f4246f4096f3ef6f3d56f3ba6f3a06f3866f36c6f3526f3386f31e6f3046f,
        0x2ea6f2d06f2b76f29d6f2846f26a6f2516f2386f21f6f2056f1ec6f1d36f1ba6,
        0xf1a26f1896f1706f1576f13f6f1266f10e6f0f66f0dd6f0c56f0ad6f0956f07d,
        0x6f0656f04d6f0356f01d6f0056efee6efd66efbf6efa76ef906ef796ef616ef4,
        0xa6ef336ef1c6ef056eeee6eed76eec06eeaa6ee936ee7c6ee666ee4f6ee396ee,
        0x226ee0c6edf66ede06edca6edb46ed9e6ed886ed726ed5c6ed466ed316ed1b6e,
        0xd066ecf06ecdb6ecc56ecb06ec9b6ec866ec706ec5b6ec466ec316ec1d6ec086,
        0xebf36ebde6ebca6ebb56eba16eb8c6eb786eb636eb4f6eb3b6eb276eb136eaff,
        0x6eaeb6ead76eac36eaaf6ea9b6ea886ea746ea606ea4d6ea396ea266ea136e9f,
        0xf6e9ec6e9d96e9c66e9b36e9a06e98d6e97a6e9676e9546e9416e92f6e91c6e9,
        0x0a6e8f76e8e56e8d26e8c06e8ae6e89c6e8896e8776e8656e8536e8416e82f6e,
        0x81e6e80c6e7fa6e7e86e7d76e7c56e7b46e7a26e7916e7806e76e6e75d6e74c6,
        0xe73b6e72a6e7196e7086e6f76e6e66e6d56e6c46e6b46e6a36e6936e6826e672,
        0x6e6616e6516e6406e6306e6206e6106e6006e5f06e5e06e5d06e5c06e5b06e5a,
        0x06e5906e5816e5716e5626e5526e5436e5336e5246e5146e5056e4f66e4e76e4,
        0xd86e4c96e4ba6e4ab6e49c6e48d6e47e6e46f6e4616e4526e4436e4356e4266e,
        0x4186e40a6e3fb6e3ed6e3df6e3d16e3c26e3b46e3a66e3986e38a6e37d6e36f6,
        0xe3616e3536e3466e3386e32a6e31d6e30f6e3026e2f56e2e76e2da6e2cd6e2c0,
        0x6e2b26e2a56e2986e28b6e27e6e2726e2656e2586e24b6e23f6e2326e2256e21,
        0x96e20c6e2006e1f46e1e76e1db6e1cf6e1c36e1b76e1aa6e19e6e1926e1876e1,
        0x7b6e16f6e1636e1576e14c6e1406e1346e1296e11d6e1126e1076e0fb6e0f06e,
        0x0e56e0da6e0ce6e0c36e0b86e0ad6e0a26e0986e08d6e0826e0776e06c6e0626,
        0xe0576e04d6e0426e0386e02d6e0236e0196e00e6e0046dffa6dff06dfe66dfdc,
        0x6dfd26dfc86dfbe6dfb46dfab6dfa16df976df8e6df846df7b6df716df686df5,
        0xe6df556df4c6df436df396df306df276df1e6df156df0c6df036defb6def26de,
        0xe96dee06ded86decf6dec76debe6deb66dead6dea56de9d6de956de8c6de846d,
        0xe7c6de746de6c6de646de5c6de546de4d6de456de3d6de366de2e6de266de1f6,
        0xde176de106de096de016ddfa6ddf36ddec6dde56ddde6ddd76ddd06ddc96ddc2,
        0x6ddbb6ddb46ddae6dda76dda16dd9a6dd936dd8d6dd876dd806dd7a6dd746dd6,
        0xd6dd676dd616dd5b6dd556dd4f6dd496dd446dd3e6dd386dd326dd2d6dd276dd,
        0x216dd1c6dd176dd116dd0c6dd076dd016dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcd96dcd46dcd06dccb6dcc66dcc26dcbd6dcb96dcb46dcb06dcac6dca76,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc836dc806dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 202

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
        checkHeight grid (reachTick 151 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 202 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 202 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 202 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 202 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P202
