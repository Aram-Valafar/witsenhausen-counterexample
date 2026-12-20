import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP130P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ff975fe575fc475f9675f5b75f1575ec175e6375df975d8375d0375c7,
        0xa75be775b4b75aa6759fa759467588c757cb75704756387556775492753b8752,
        0xdb751fa751177503174f4974e5f74d7474c8874b9a74aac749bd748ce747de74,
        0x6ef74600745117442274334742477415a7406e73f8473e9a73db273cca73be47,
        0x3aff73a1b7393973858737797369b735be734e37340a733327325c73186730b3,
        0x72fe172f1172e4272d7572ca972bdf72b1672a4f72989728c572802727417268,
        0x2725c3725077244b72391722d9722227216c720b87200571f5371ea371df471d,
        0x4671c9a71bef71b4571a9d719f57194f718ab7180771765716c3716237158471,
        0x4e67144a713ae713147127a711e27114b710b47101f70f8b70ef870e6670dd57,
        0x0d4470cb570c2770b9a70b0d70a82709f77096d708e57085d707d670750706ca,
        0x70646705c370540704be7043d703bc7033d702be70240701c370146700ca7004,
        0xf6ffd56ff5c6fee36fe6b6fdf36fd7d6fd066fc916fc1c6fba86fb356fac26fa,
        0x506f9df6f96e6f8fe6f88e6f81f6f7b16f7436f6d66f66a6f5fe6f5926f5286f,
        0x4bd6f4546f3eb6f3826f31a6f2b36f24c6f1e56f17f6f11a6f0b56f0516efed6,
        0xef8a6ef276eec56ee636ee016eda16ed406ece06ec816ec226ebc36eb656eb08,
        0x6eaaa6ea4e6e9f16e9956e93a6e8df6e8846e82a6e7d16e7776e71e6e6c66e66,
        0xe6e6166e5bf6e5686e5116e4bb6e4656e4106e3bb6e3666e3126e2be6e26b6e2,
        0x186e1c56e1726e1206e0cf6e07d6e02c6dfdc6df8b6df3b6deec6de9c6de4d6d,
        0xdff6ddb06dd626dd156dcc76dc7a6dc2e6dbe16db956db496dafe6dab36da686,
        0xda1d6d9d36d9896d93f6d8f66d8ad6d8646d81b6d7d36d78b6d7436d6fc6d6b5,
        0x6d66e6d6276d5e16d59b6d5556d5106d4ca6d4856d4416d3fc6d3b86d3746d33,
        0x06d2ed6d2aa6d2676d2246d1e26d19f6d15d6d11c6d0da6d0996d0586d0176cf,
        0xd76cf966cf566cf166ced76ce976ce586ce196cdda6cd9c6cd5e6cd206cce26c,
        0xca46cc676cc296cbec6cbb06cb736cb376cafb6cabf6ca836ca476ca0c6c9d16,
        0xc9966c95b6c9216c8e66c8ac6c8726c8386c7ff6c7c66c78c6c7536c71b6c6e2,
        0x6c6aa6c6716c6396c6016c5ca6c5926c55b6c5246c4ed6c4b66c47f6c4496c41,
        0x36c3dd6c3a76c3716c33b6c3066c2d16c29c6c2676c2326c1fe6c1c96c1956c1,
        0x616c12d6c0f96c0c66c0926c05f6c02c6bff96bfc66bf946bf616bf2f6befd6b,
        0xecb6be996be686be366be056bdd36bda26bd716bd416bd106bce06bcaf6bc7f6,
        0xbc4f6bc1f6bbef6bbc06bb906bb616bb326bb036bad46baa56ba776ba486ba1a,
        0x6b9ec6b9be6b9906b9626b9346b9076b8d96b8ac6b87f6b8526b8256b7f86b7c,
        0xc6b79f6b7736b7476b71b6b6ef6b6c36b6976b66c6b6406b6156b5ea6b5bf6b5,
        0x946b5696b53e6b5146b4e96b4bf6b4956b46b6b4416b4176b3ed6b3c46b39a6b,
        0x3716b3476b31e6b2f56b2cc6b2a46b27b6b2526b22a6b2026b1d96b1b16b1896,
        0xb1616b13a6b1126b0ea6b0c36b09c6b0756b04d6b0266b0006afd96afb26af8c,
        0x6af656af3f6af196aef26aecc6aea66ae816ae5b6ae356ae106adea6adc56ada,
        0x06ad7b6ad566ad316ad0c6ace76acc36ac9e6ac7a6ac566ac326ac0d6abe96ab,
        0xc66aba26ab7e6ab5b6ab376ab146aaf06aacd6aaaa6aa876aa646aa416aa1e6a,
        0x9fc6a9d96a9b76a9956a9726a9506a92e6a90c6a8ea6a8c86a8a76a8856a8646,
        0xa8426a8216a7ff6a7de6a7bd6a79c6a77b6a75b6a73a6a7196a6f96a6d86a6b8,
        0x6a6986a6776a6576a6376a6176a5f86a5d86a5b86a5996a5796a55a6a53a6a51,
        0xb6a4fc6a4dd6a4be6a49f6a4806a4616a4436a4246a4066a3e76a3c96a3ab6a3,
        0x8c6a36e6a3506a3326a3156a2f76a2d96a2bc6a29e6a2816a2636a2466a2296a,
        0x20c6a1ef6a1d26a1b56a1986a17b6a15f6a1426a1266a1096a0ed6a0d16a0b46,
        0xa0986a07c6a0606a0446a0296a00d69ff169fd669fba69f9f69f8369f6869f4d,
        0x69f3269f1769efc69ee169ec669eab69e9169e7669e5b69e4169e2769e0c69df,
        0x269dd869dbe69da469d8a69d7069d5669d3c69d2369d0969cf069cd669cbd69c,
        0xa369c8a69c7169c5869c3f69c2669c0d69bf469bdb69bc369baa69b9169b7969,
        0xb6169b4869b3069b1869b0069ae869ad069ab869aa069a8869a7069a5969a416,
        0x9a2969a12699fb699e3699cc699b56999e699876997069959699426992b69914,
        0x698fe698e7698d0698ba698a46988d69877698616984b698356981f69809697f,
        0x3697dd697c7697b16979c69786697716975b69746697316971b69706696f1696,
        0xdc696c7696b26969d69688696746965f6964a69636696216960d695f8695e469,
        0x5d0695bc695a869594695806956c6955869544695306951c69509694f5694e26,
        0x94ce694bb694a869494694816946e6945b6944869435694226940f693fc693ea,
        0x693d7693c4693b26939f6938d6937b69368693566934469332693206930e692f,
        0xc692ea692d8692c6692b4692a369291692806926e6925d6924b6923a69229692,
        0x1869207691f6691e5691d4691c3691b2691a169190691806916f6915f6914e69,
        0x13e6912d6911d6910d690fc690ec690dc690cc690bc690ac6909d6908d6907d6,
        0x906d6905e6904e6903f6902f69020690106900168ff268fe368fd468fc568fb6,
        0x68fa768f9868f8968f7a68f6b68f5d68f4e68f4068f3168f2368f1468f0668ef,
        0x868eea68edb68ecd68ebf68eb168ea368e9668e8868e7a68e6c68e5f68e5168e,
        0x4468e3668e2968e1b68e0e68e0168df468de668dd968dcc68dbf68db268da668,
        0xd9968d8c68d7f68d7368d6668d5a68d4d68d4168d3468d2868d1c68d1068d036,
        0x8cf768ceb68cdf68cd368cc868cbc68cb068ca468c9968c8d68c8268c7668c6b,
        0x68c5f68c5468c4968c3e68c3368c2768c1c68c1268c0768bfc68bf168be668bd,
        0xc68bd168bc668bbc68bb168ba768b9d68b9268b8868b7e68b7468b6a68b6068b,
        0x5668b4c68b4268b3868b2e68b2568b1b68b1268b0868aff68af568aec68ae268,
        0xad968ad068ac768abe68ab568aac68aa368a9a68a9168a8968a8068a7768a6f6,
        0x8a6668a5e68a5568a4d68a4568a3d68a3468a2c68a2468a1c68a1468a0c68a05,
        0x689fd689f5689ed689e6689de689d7689cf689c8689c1689b9689b2689ab689a,
        0x46899d689966898f68988689816897b689746896d68967689606895a68953689,
        0x4d68947689406893a689346892e68928689226891c68916689116890b6890568,
        0x900688fa688f5688ef688ea688e5688df688da688d5688d0688cb688c6688c16,
        0x88bc688b8688b3688ae688aa688a5688a16889c68898688946888f6888b68887,
        0x688836887f6887b6887768873688706886c6886868865688616885e6885a6885,
        0x768854688516884d6884a6884768844688416883f6883c688396883668834688,
        0x316882f6882c6882a688286882668823688216881f6881d6881b6881a6881868,
        0x816688146881368811688106880e6880d6880c6880b688096880868807688066,
        0x8806688056880468803688036880268802688016880168801688006880068800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75ffd75fef75fd575fad75f7975f3875eeb75e9275e2e75dbe75d4375cbf75c3,
        0x075b9975af875a50759a0758e97582b757677569d755cf754fc7542475348752,
        0x6a75188750a474fbd74ed474de974cfd74c1074b2274a3474944748557476674,
        0x6767458774498743aa742bd741d0740e473ff873f0e73e2573d3d73c5673b717,
        0x3a8d739aa738c8737e8737097362c73550734767339d732c6731f07311c7304a,
        0x72f7872ea972ddb72d0e72c4372b7a72ab2729ec7292772863727a1726e17262,
        0x272565724a9723ee723357227d721c7721127205e71fac71efb71e4b71d9d71c,
        0xf071c4471b9a71af171a49719a2718fd71858717b57171471673715d37153571,
        0x498713fc71361712c77122e71196710ff7106970fd570f4170eae70e1d70d8c7,
        0x0cfc70c6e70be070b5370ac770a3c709b270929708a170819707937070d70688,
        0x7060470581704ff7047d703fc7037c702fd7027f7020170184701087008d7001,
        0x26ff986ff1f6fea76fe2f6fdb86fd416fccc6fc576fbe26fb6f6fafc6fa896fa,
        0x176f9a66f9366f8c66f8576f7e86f77a6f70d6f6a06f6346f5c86f55d6f4f26f,
        0x4886f41f6f3b66f34e6f2e66f27f6f2186f1b26f14d6f0e86f0836f01f6efbb6,
        0xef586eef66ee946ee326edd16ed706ed106ecb06ec516ebf26eb946eb366ead9,
        0x6ea7c6ea1f6e9c36e9686e90c6e8b26e8576e7fd6e7a46e74b6e6f26e69a6e64,
        0x26e5ea6e5936e53c6e4e66e4906e43b6e3e56e3916e33c6e2e86e2946e2416e1,
        0xee6e19c6e1496e0f76e0a66e0556e0046dfb36df636df136dec46de756de266d,
        0xdd76dd896dd3b6dcee6dca16dc546dc076dbbb6db6f6db236dad86da8d6da426,
        0xd9f86d9ae6d9646d91a6d8d16d8886d83f6d7f76d7af6d7676d7206d6d86d691,
        0x6d64b6d6046d5be6d5786d5326d4ed6d4a86d4636d41e6d3da6d3966d3526d30,
        0xf6d2cb6d2886d2456d2036d1c06d17e6d13c6d0fb6d0ba6d0786d0376cff76cf,
        0xb66cf766cf366cef66ceb76ce786ce396cdfa6cdbb6cd7d6cd3f6cd016ccc36c,
        0xc856cc486cc0b6cbce6cb916cb556cb196cadd6caa16ca656ca2a6c9ee6c9b36,
        0xc9786c93e6c9036c8c96c88f6c8556c81c6c7e26c7a96c7706c7376c6fe6c6c6,
        0x6c68d6c6556c61d6c5e56c5ae6c5766c53f6c5086c4d16c49b6c4646c42e6c3f,
        0x86c3c26c38c6c3566c3216c2eb6c2b66c2816c24d6c2186c1e36c1af6c17b6c1,
        0x476c1136c0e06c0ac6c0796c0466c0136bfe06bfad6bf7b6bf486bf166bee46b,
        0xeb26be806be4f6be1d6bdec6bdbb6bd8a6bd596bd286bcf86bcc76bc976bc676,
        0xbc376bc076bbd86bba86bb796bb496bb1a6baeb6babd6ba8e6ba5f6ba316ba03,
        0x6b9d56b9a76b9796b94b6b91d6b8f06b8c36b8956b8686b83c6b80f6b7e26b7b,
        0x66b7896b75d6b7316b7056b6d96b6ad6b6816b6566b62b6b5ff6b5d46b5a96b5,
        0x7e6b5546b5296b4fe6b4d46b4aa6b4806b4566b42c6b4026b3d86b3af6b3856b,
        0x35c6b3336b30a6b2e16b2b86b28f6b2676b23e6b2166b1ed6b1c56b19d6b1756,
        0xb14e6b1266b0fe6b0d76b0af6b0886b0616b03a6b0136afec6afc56af9f6af78,
        0x6af526af2c6af056aedf6aeb96ae946ae6e6ae486ae236adfd6add86adb26ad8,
        0xd6ad686ad436ad1f6acfa6acd56acb16ac8c6ac686ac446ac1f6abfb6abd86ab,
        0xb46ab906ab6c6ab496ab256ab026aadf6aabc6aa986aa766aa536aa306aa0d6a,
        0x9eb6a9c86a9a66a9836a9616a93f6a91d6a8fb6a8d96a8b76a8966a8746a8536,
        0xa8316a8106a7ef6a7ce6a7ad6a78c6a76b6a74a6a72a6a7096a6e86a6c86a6a8,
        0x6a6886a6676a6476a6276a6076a5e86a5c86a5a86a5896a5696a54a6a52b6a50,
        0xb6a4ec6a4cd6a4ae6a48f6a4716a4526a4336a4156a3f66a3d86a3ba6a39c6a3,
        0x7d6a35f6a3416a3246a3066a2e86a2ca6a2ad6a28f6a2726a2556a2376a21a6a,
        0x1fd6a1e06a1c36a1a66a18a6a16d6a1506a1346a1176a0fb6a0df6a0c26a0a66,
        0xa08a6a06e6a0526a0376a01b69fff69fe369fc869fac69f9169f7669f5b69f3f,
        0x69f2469f0969eee69ed369eb969e9e69e8369e6969e4e69e3469e1969dff69de,
        0x569dcb69db169d9769d7d69d6369d4969d2f69d1669cfc69ce369cc969cb069c,
        0x9769c7e69c6469c4b69c3269c1969c0169be869bcf69bb669b9e69b8569b6d69,
        0xb5469b3c69b2469b0c69af469adc69ac469aac69a9469a7c69a6469a4d69a356,
        0x9a1e69a06699ef699d8699c0699a9699926997b699646994d699366992069909,
        0x698f2698dc698c5698af69898698826986c69856698406982a69814697fe697e,
        0x8697d2697bc697a7697916977b69766697516973b6972669711696fc696e6696,
        0xd1696bc696a8696936967e6966969655696406962c6961769603695ee695da69,
        0x5c6695b26959e6958a69576695626954e6953a6952669513694ff694eb694d86,
        0x94c5694b16949e6948b6947869464694516943e6942b6941969406693f3693e0,
        0x693ce693bb693a96939669384693716935f6934d6933b693296931769305692f,
        0x3692e1692cf692bd692ac6929a69288692776926669254692436923269220692,
        0x0f691fe691ed691dc691cb691ba691a969199691886917769167691566914669,
        0x135691256911569105690f4690e4690d4690c4690b4690a46909569085690756,
        0x906569056690466903769027690186900968ffa68fea68fdb68fcc68fbd68fae,
        0x68f9f68f9068f8268f7368f6468f5668f4768f3868f2a68f1c68f0d68eff68ef,
        0x168ee368ed468ec668eb868eaa68e9c68e8f68e8168e7368e6568e5868e4a68e,
        0x3d68e2f68e2268e1568e0768dfa68ded68de068dd368dc668db968dac68d9f68,
        0xd9268d8668d7968d6c68d6068d5368d4768d3a68d2e68d2268d1668d0a68cfd6,
        0x8cf168ce568cd968cce68cc268cb668caa68c9f68c9368c8768c7c68c7068c65,
        0x68c5a68c4f68c4368c3868c2d68c2268c1768c0c68c0168bf668bec68be168bd,
        0x668bcc68bc168bb768bac68ba268b9768b8d68b8368b7968b6f68b6568b5b68b,
        0x5168b4768b3d68b3368b2a68b2068b1668b0d68b0368afa68af068ae768ade68,
        0xad568acc68ac268ab968ab068aa768a9f68a9668a8d68a8468a7c68a7368a6b6,
        0x8a6268a5a68a5168a4968a4168a3968a3068a2868a2068a1868a1068a0968a01,
        0x689f9689f1689ea689e2689db689d3689cc689c4689bd689b6689af689a8689a,
        0x068999689936898c689856897e68977689716896a689636895d6895768950689,
        0x4a689446893d68937689316892b689256891f68919689146890e689086890368,
        0x8fd688f8688f2688ed688e7688e2688dd688d8688d3688ce688c9688c4688bf6,
        0x88ba688b5688b1688ac688a7688a36889e6889a68896688916888d6888968885,
        0x688816887d6887968875688726886e6886a68867688636885f6885c688596885,
        0x5688526884f6884c688496884668843688406883d6883a688386883568833688,
        0x306882e6882b68829688276882568822688206881e6881c6881b688196881768,
        0x8156881468812688116880f6880e6880c6880b6880a688096880868807688066,
        0x8805688046880468803688026880268801688016880168800688006880068800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 130 184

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
        checkHeight grid (reachTick 130 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 130 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 130 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 130 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 130 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 130 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 130 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 130 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 130 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 130 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 130 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 130 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 130 184 132608 133567 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 130 184 133568 133631 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 130 184 :=
    (Slice.join 133567
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP130P184
