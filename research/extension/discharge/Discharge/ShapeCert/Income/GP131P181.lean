import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fc753ef753d9753bb753957536775330752f2752ab7525e75208751a,
        0xc75149750df7506f74ff974f7d74efb74e7474de874d5774cc274c2974b8b74a,
        0xea74a467499e748f37484574795746e37462e74578744c0744067434b7428f74,
        0x1d1741137405473f9473ed473e1373d5273c9173bd073b0e73a4d7398c738cb7,
        0x380a7374a7368b735cb7350c7344e73390732d3732177315c730a172fe772f2e,
        0x72e7572dbe72d0772c5272b9d72ae972a3672984728d37282372774726c67261,
        0x97256d724c2724177236e722c67221f72179720d47203071f8d71eeb71e4971d,
        0xa971d0a71c6c71bcf71b3371a97719fd71964718cb718347179d717077167371,
        0x5df7154c714ba7142971399713097127b711ee71161710d57104a70fc070f367,
        0x0eae70e2670d9f70d1970c9470c0f70b8c70b0970a8670a05709847090470885,
        0x70807707897070c7069070614705997051f704a67042d703b57033d702c67025,
        0x0701db70166700f27007e7000b6ff996ff276feb66fe466fdd66fd666fcf86fc,
        0x8a6fc1c6fbaf6fb436fad76fa6c6fa016f9976f92d6f8c46f85c6f7f46f78c6f,
        0x7256f6bf6f6596f5f36f58e6f52a6f4c66f4636f4006f39d6f33b6f2da6f2796,
        0xf2186f1b86f1586f0f96f09a6f03c6efde6ef816ef246eec76ee6b6ee0f6edb4,
        0x6ed596ecff6eca56ec4b6ebf26eb996eb416eae96ea916ea3a6e9e36e98d6e93,
        0x76e8e16e88c6e8376e7e26e78e6e73a6e6e76e6936e6416e5ee6e59c6e54b6e4,
        0xf96e4a86e4576e4076e3b76e3676e3186e2c96e27a6e22c6e1de6e1906e1436e,
        0x0f66e0a96e05c6e0106dfc46df796df2e6dee36de986de4e6de046ddba6dd706,
        0xdd276dcde6dc966dc4d6dc056dbbd6db766db2f6dae86daa16da5a6da146d9ce,
        0x6d9896d9436d8fe6d8b96d8756d8316d7ec6d7a96d7656d7226d6df6d69c6d65,
        0x96d6176d5d56d5936d5516d5106d4cf6d48e6d44d6d40d6d3cc6d38c6d34d6d3,
        0x0d6d2ce6d28f6d2506d2116d1d36d1956d1576d1196d0db6d09e6d0616d0246c,
        0xfe76cfab6cf6e6cf326cef66cebb6ce7f6ce446ce096cdce6cd936cd596cd1f6,
        0xcce46ccab6cc716cc376cbfe6cbc56cb8c6cb536cb1b6cae26caaa6ca726ca3a,
        0x6ca036c9cb6c9946c95d6c9266c8ef6c8b86c8826c84c6c8166c7e06c7aa6c77,
        0x56c73f6c70a6c6d56c6a06c66c6c6376c6036c5cf6c59b6c5676c5336c4ff6c4,
        0xcc6c4996c4666c4336c4006c3ce6c39b6c3696c3376c3056c2d36c2a16c2706c,
        0x23e6c20d6c1dc6c1ab6c17b6c14a6c1196c0e96c0b96c0896c0596c0296bffa6,
        0xbfca6bf9b6bf6c6bf3d6bf0e6bedf6beb16be826be546be266bdf86bdca6bd9c,
        0x6bd6e6bd416bd136bce66bcb96bc8c6bc5f6bc326bc066bbd96bbad6bb816bb5,
        0x56bb296bafd6bad16baa66ba7a6ba4f6ba246b9f96b9ce6b9a36b9786b94e6b9,
        0x236b8f96b8cf6b8a56b87b6b8516b8276b7fd6b7d46b7ab6b7816b7586b72f6b,
        0x7066b6dd6b6b56b68c6b6646b63b6b6136b5eb6b5c36b59b6b5736b54c6b5246,
        0xb4fd6b4d56b4ae6b4876b4606b4396b4126b3ec6b3c56b39f6b3786b3526b32c,
        0x6b3066b2e06b2ba6b2946b26f6b2496b2246b1ff6b1d96b1b46b18f6b16a6b14,
        0x56b1216b0fc6b0d86b0b36b08f6b06b6b0476b0236afff6afdb6afb76af946af,
        0x706af4d6af296af066aee36aec06ae9d6ae7a6ae576ae356ae126adf06adcd6a,
        0xdab6ad896ad676ad456ad236ad016acdf6acbe6ac9c6ac7b6ac596ac386ac176,
        0xabf66abd56abb46ab936ab726ab526ab316ab116aaf06aad06aab06aa906aa70,
        0x6aa506aa306aa106a9f06a9d16a9b16a9926a9726a9536a9346a9156a8f66a8d,
        0x76a8b86a8996a87b6a85c6a83d6a81f6a8016a7e26a7c46a7a66a7886a76a6a7,
        0x4c6a72e6a7116a6f36a6d66a6b86a69b6a67d6a6606a6436a6266a6096a5ec6a,
        0x5cf6a5b26a5966a5796a55d6a5406a5246a5076a4eb6a4cf6a4b36a4976a47b6,
        0xa45f6a4446a4286a40c6a3f16a3d56a3ba6a39f6a3836a3686a34d6a3326a317,
        0x6a2fc6a2e16a2c76a2ac6a2916a2776a25d6a2426a2286a20e6a1f46a1d96a1b,
        0xf6a1a66a18c6a1726a1586a13f6a1256a10b6a0f26a0d96a0bf6a0a66a08d6a0,
        0x746a05b6a0426a0296a01069ff869fdf69fc669fae69f9569f7d69f6569f4c69,
        0xf3469f1c69f0469eec69ed469ebc69ea569e8d69e7569e5e69e4669e2f69e176,
        0x9e0069de969dd269dba69da369d8c69d7569d5f69d4869d3169d1a69d0469ced,
        0x69cd769cc069caa69c9469c7e69c6869c5169c3b69c2669c1069bfa69be469bc,
        0xe69bb969ba369b8e69b7869b6369b4e69b3869b2369b0e69af969ae469acf69a,
        0xba69aa569a9169a7c69a6769a5369a3e69a2a69a1669a01699ed699d9699c569,
        0x9b16999d6998969975699616994d6993a6992669912698ff698eb698d8698c56,
        0x98b16989e6988b6987869865698526983f6982c6981969807697f4697e1697cf,
        0x697bc697aa697976978569773697616974f6973c6972a6971869707696f5696e,
        0x3696d1696c0696ae6969c6968b69679696686965769645696346962369612696,
        0x01695f0695df695ce695bd695ad6959c6958b6957b6956a6955a695496953969,
        0x5296951969508694f8694e8694d8694c8694b8694a969499694896947a6946a6,
        0x945a6944b6943b6942c6941d6940e693fe693ef693e0693d1693c2693b3693a4,
        0x693966938769378693696935b6934c6933e6932f693216931369305692f6692e,
        0x8692da692cc692be692b0692a26929569287692796926b6925e6925069243692,
        0x36692286921b6920e69200691f3691e6691d9691cc691bf691b2691a66919969,
        0x18c6918069173691666915a6914e6914169135691296911d6911069104690f86,
        0x90ec690e0690d5690c9690bd690b1690a66909a6908e69083690786906c69061,
        0x690566904a6903f69034690296901e690136900868ffe68ff368fe868fde68fd,
        0x368fc868fbe68fb368fa968f9f68f9568f8a68f8068f7668f6c68f6268f5868f,
        0x4e68f4468f3b68f3168f2768f1e68f1468f0b68f0168ef868eef68ee568edc68,
        0xed368eca68ec168eb868eaf68ea668e9d68e9468e8c68e8368e7a68e7268e696,
        0x8e6168e5968e5068e4868e4068e3868e3068e2768e1f68e1868e1068e0868e00,
        0x68df868df168de968de268dda68dd368dcb68dc468dbd68db668dae68da768da,
        0x068d9968d9268d8c68d8568d7e68d7768d7168d6a68d6468d5d68d5768d5068d,
        0x4a68d4468d3e68d3868d3268d2c68d2668d2068d1a68d1468d0e68d0968d0368,
        0xcfe68cf868cf368ced68ce868ce368cde68cd868cd368cce68cc968cc468cc06,
        0x8cbb68cb668cb168cad68ca868ca468c9f68c9b68c9768c9268c8e68c8a68c86,
        0x68c8268c7e68c7a68c7668c7268c6f68c6b68c6768c6468c6068c5d68c5a68c5,
        0x668c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3368c,
        0x3168c2e68c2c68c2a68c2768c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753fe753f5753e4753ca753a87537e7534b75311752ce7528475233751da7517,
        0xb75114750a77503474fba74f3c74eb774e2e74d9f74d0c74c7574bda74b3a74a,
        0x97749f1749487489c747ed7473b74688745d37451b74462743a8742ec7422f74,
        0x172740b373ff373f3373e7373db273cf173c3073b6e73aad739ec7392b7386a7,
        0x37aa736ea7362a7356b734ad733ef7333173275731b9730fe7304372f8a72ed1,
        0x72e1972d6272cac72bf772b4272a8f729dd7292b7287b727cb7271c7266f725c,
        0x2725177246c723c27231a72272721cc721267208271fde71f3b71e9a71df971d,
        0x5971cbb71c1d71b8071ae571a4a719b0719177187f717e871752716bd7162971,
        0x5957150371471713e171351712c271234711a77111b7108f7100570f7b70ef27,
        0x0e6a70de270d5c70cd670c5170bcd70b4a70ac770a45709c470944708c570846,
        0x707c87074a706ce70652705d77055c704e270469703f170379703027028b7021,
        0x5701a07012c700b8700456ffd26ff606feee6fe7e6fe0e6fd9e6fd2f6fcc16fc,
        0x536fbe56fb796fb0d6faa16fa366f9cc6f9626f8f96f8906f8276f7c06f7586f,
        0x6f26f68c6f6266f5c16f55c6f4f86f4946f4316f3ce6f36c6f30a6f2a96f2486,
        0xf1e86f1886f1296f0ca6f06b6f00d6efaf6ef526eef56ee996ee3d6ede26ed87,
        0x6ed2c6ecd26ec786ec1f6ebc66eb6d6eb156eabd6ea666ea0f6e9b86e9626e90,
        0xc6e8b66e8616e80c6e7b86e7646e7106e6bd6e66a6e6176e5c56e5736e5226e4,
        0xd16e4806e42f6e3df6e38f6e3406e2f06e2a26e2536e2056e1b76e1696e11c6e,
        0x0cf6e0836e0366dfea6df9f6df536df086debd6de736de286dddf6dd956dd4c6,
        0xdd036dcba6dc716dc296dbe16db996db526db0b6dac46da7e6da376d9f16d9ac,
        0x6d9666d9216d8dc6d8976d8536d80e6d7ca6d7876d7436d7006d6bd6d67a6d63,
        0x86d5f66d5b46d5726d5316d4ef6d4ae6d46d6d42d6d3ed6d3ac6d36d6d32d6d2,
        0xed6d2ae6d26f6d2316d1f26d1b46d1766d1386d0fa6d0bd6d07f6d0426d0056c,
        0xfc96cf8c6cf506cf146ced96ce9d6ce626ce266cdeb6cdb16cd766cd3c6cd016,
        0xccc76cc8e6cc546cc1b6cbe16cba86cb706cb376cafe6cac66ca8e6ca566ca1e,
        0x6c9e76c9af6c9786c9416c90a6c8d46c89d6c8676c8316c7fb6c7c56c78f6c75,
        0xa6c7256c6f06c6bb6c6866c6516c61d6c5e96c5b56c5816c54d6c5196c4e66c4,
        0xb26c47f6c44c6c4196c3e76c3b46c3826c3506c31e6c2ec6c2ba6c2896c2576c,
        0x2266c1f56c1c46c1936c1626c1326c1016c0d16c0a16c0716c0416c0126bfe26,
        0xbfb36bf836bf546bf256bef76bec86be996be6b6be3d6be0f6bde16bdb36bd85,
        0x6bd576bd2a6bcfd6bccf6bca26bc766bc496bc1c6bbf06bbc36bb976bb6b6bb3,
        0xf6bb136bae76babb6ba906ba656ba396ba0e6b9e36b9b86b98e6b9636b9386b9,
        0x0e6b8e46b8ba6b8906b8666b83c6b8126b7e96b7bf6b7966b76d6b7446b71b6b,
        0x6f26b6c96b6a06b6786b6506b6276b5ff6b5d76b5af6b5876b5606b5386b5106,
        0xb4e96b4c26b49b6b4746b44d6b4266b3ff6b3d86b3b26b38b6b3656b33f6b319,
        0x6b2f36b2cd6b2a76b2826b25c6b2376b2116b1ec6b1c76b1a26b17d6b1586b13,
        0x36b10e6b0ea6b0c56b0a16b07d6b0596b0356b0116afed6afc96afa56af826af,
        0x5e6af3b6af186aef56aed16aeae6ae8c6ae696ae466ae236ae016addf6adbc6a,
        0xd9a6ad786ad566ad346ad126acf06accf6acad6ac8b6ac6a6ac496ac276ac066,
        0xabe56abc46aba36ab836ab626ab416ab216ab006aae06aac06aaa06aa806aa60,
        0x6aa406aa206aa006a9e06a9c16a9a16a9826a9636a9436a9246a9056a8e66a8c,
        0x76a8a96a88a6a86b6a84d6a82e6a8106a7f16a7d36a7b56a7976a7796a75b6a7,
        0x3d6a7206a7026a6e46a6c76a6a96a68c6a66f6a6526a6346a6176a5fa6a5de6a,
        0x5c16a5a46a5876a56b6a54e6a5326a5166a4f96a4dd6a4c16a4a56a4896a46d6,
        0xa4516a4366a41a6a3fe6a3e36a3c86a3ac6a3916a3766a35b6a3406a3256a30a,
        0x6a2ef6a2d46a2b96a29f6a2846a26a6a24f6a2356a21b6a2016a1e76a1cc6a1b,
        0x36a1996a17f6a1656a14b6a1326a1186a0ff6a0e56a0cc6a0b36a09a6a0806a0,
        0x676a04e6a0366a01d6a00469feb69fd369fba69fa269f8969f7169f5969f4069,
        0xf2869f1069ef869ee069ec869eb069e9969e8169e6969e5269e3a69e2369e0c6,
        0x9df469ddd69dc669daf69d9869d8169d6a69d5369d3c69d2669d0f69cf969ce2,
        0x69ccc69cb569c9f69c8969c7369c5d69c4669c3169c1b69c0569bef69bd969bc,
        0x469bae69b9869b8369b6e69b5869b4369b2e69b1969b0469aef69ada69ac569a,
        0xb069a9b69a8669a7269a5d69a4969a3469a2069a0b699f7699e3699cf699bb69,
        0x9a7699936997f6996b6995769943699306991c69909698f5698e2698ce698bb6,
        0x98a869895698816986e6985b69848698366982369810697fd697eb697d8697c5,
        0x697b3697a16978e6977c6976a6975869745697336972169710696fe696ec696d,
        0xa696c8696b7696a56969469682696716965f6964e6963d6962c6961b6960a695,
        0xf9695e8695d7695c6695b5695a46959469583695736956269552695416953169,
        0x5216951169500694f0694e0694d0694c0694b1694a1694916948169472694626,
        0x94536944369434694246941569406693f7693e8693d9693ca693bb693ac6939d,
        0x6938e6937f6937169362693546934569337693286931a6930c692fd692ef692e,
        0x1692d3692c5692b7692a96929b6928e692806927269265692576924a6923c692,
        0x2f692226921469207691fa691ed691e0691d3691c6691b9691ac6919f6919369,
        0x186691796916d6916069154691476913b6912f69123691166910a690fe690f26,
        0x90e6690da690cf690c3690b7690ab690a069094690896907d69072690676905b,
        0x69050690456903a6902f69024690196900e6900368ff868fee68fe368fd868fc,
        0xe68fc368fb968fae68fa468f9a68f8f68f8568f7b68f7168f6768f5d68f5368f,
        0x4968f4068f3668f2c68f2268f1968f0f68f0668efd68ef368eea68ee168ed768,
        0xece68ec568ebc68eb368eaa68ea268e9968e9068e8768e7f68e7668e6e68e656,
        0x8e5d68e5468e4c68e4468e3c68e3468e2b68e2368e1c68e1468e0c68e0468dfc,
        0x68df568ded68de568dde68dd668dcf68dc868dc068db968db268dab68da468d9,
        0xd68d9668d8f68d8868d8168d7b68d7468d6d68d6768d6068d5a68d5468d4d68d,
        0x4768d4168d3b68d3568d2f68d2968d2368d1d68d1768d1168d0c68d0668d0068,
        0xcfb68cf568cf068ceb68ce568ce068cdb68cd668cd168ccc68cc768cc268cbd6,
        0x8cb868cb468caf68caa68ca668ca168c9d68c9968c9468c9068c8c68c8868c84,
        0x68c8068c7c68c7868c7468c7168c6d68c6968c6668c6268c5f68c5b68c5868c5,
        0x568c5168c4e68c4b68c4868c4568c4268c3f68c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1868c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 181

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
        checkHeight grid (reachTick 131 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 181 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 181 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 181 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 181 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 181 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 181 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 181 :=
    (Slice.join 134591
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 181 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 181 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 181 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 181 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P181
