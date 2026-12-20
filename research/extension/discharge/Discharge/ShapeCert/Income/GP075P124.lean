import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P124

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000066fff66ffc66ff766fef66fe666fda66fcd66fbd66fab66f9866f8266f6,
        0xa66f5066f3566f1766ef766ed666eb266e8d66e6666e3d66e1266de566db766d,
        0x8666d5466d2166ceb66cb466c7c66c4166c0666bc866b8966b4966b0766ac466,
        0xa7f66a39669f1669a86695e66913668c66687866829667d86678766734666e06,
        0x668c66636665df665876652e664d46647a6641e663c26636466306662a766248,
        0x661e76618666124660c26605f65ffb65f9665f3165ecc65e6665dff65d9865d3,
        0x065cc865c6065bf765b8d65b2365ab965a4f659e4659786590d658a165835657,
        0xc86575c656ef6568265614655a765539654cb6545d653ef6538065312652a365,
        0x234651c665157650e8650796500a64f9b64f2b64ebc64e4d64dde64d6f64cff6,
        0x4c9064c2164bb264b4364ad464a65649f66498764918648a96483b647cc6475e,
        0x646f06468164613645a564537644c96445c643ee6438164314642a76423a641c,
        0xd64160640f4640886401b63fb063f4463ed863e6d63e0263d9663d2c63cc163c,
        0x5663bec63b8263b1863aae63a45639dc639736390a638a163839637d06376863,
        0x7006369963632635ca63563634fd6349663430633ca63364632fe63299632346,
        0x31cf6316a63106630a26303e62fda62f7662f1362eb062e4d62deb62d8862d26,
        0x62cc462c6262c0162ba062b3f62ade62a7e62a1d629bd6295d628fe6289f6284,
        0x0627e16278262724626c5626686260a625ac6254f624f26249562439623dd623,
        0x8162325622c96226e62213621b86215d62103620a86204e61ff561f9b61f4261,
        0xee961e9061e3761ddf61d8761d2f61cd761c7f61c2861bd161b7a61b2461acd6,
        0x1a7761a21619cb6197661920618cb6187761822617cd6177961725616d16167e,
        0x6162a615d76158461532614df6148d6143b613e96139761346612f4612a36125,
        0x361202611b26116161111610c1610726102260fd360f8460f3560ee760e9860e,
        0x4a60dfc60dae60d6160d1360cc660c7960c2c60bdf60b9360b4760afb60aaf60,
        0xa6360a18609cc6098160936608eb608a1608576080c607c2607796072f606e56,
        0x069c606536060a605c26057960531604e8604a06045960411603ca603826033b,
        0x602f4602ad6026760221601da601946014e60109600c36007e600395fff35ffa,
        0xf5ff6a5ff255fee15fe9d5fe595fe155fdd15fd8e5fd4a5fd075fcc45fc815fc,
        0x3f5fbfc5fbba5fb785fb365faf45fab25fa705fa2f5f9ee5f9ad5f96c5f92b5f,
        0x8ea5f8aa5f8695f8295f7e95f7a95f76a5f72a5f6eb5f6ac5f66c5f62e5f5ef5,
        0xf5b05f5725f5335f4f55f4b75f4795f43c5f3fe5f3c05f3835f3465f3095f2cc,
        0x5f28f5f2535f2175f1da5f19e5f1625f1265f0eb5f0af5f0745f0385effd5efc,
        0x25ef875ef4d5ef125eed85ee9d5ee635ee295edef5edb55ed7c5ed425ed095ec,
        0xd05ec975ec5e5ec255ebec5ebb45eb7b5eb435eb0b5ead35ea9b5ea635ea2c5e,
        0x9f45e9bd5e9865e94f5e9185e8e15e8aa5e8735e83d5e8075e7d05e79a5e7645,
        0xe72f5e6f95e6c35e68e5e6595e6235e5ee5e5b95e5855e5505e51b5e4e75e4b3,
        0x5e47e5e44a5e4165e3e35e3af5e37b5e3485e3145e2e15e2ae5e27b5e2485e21,
        0x55e1e35e1b05e17e5e14c5e1195e0e75e0b55e0845e0525e0205dfef5dfbd5df,
        0x8c5df5b5df2a5def95dec85de985de675de375de065ddd65dda65dd765dd465d,
        0xd175dce75dcb75dc885dc595dc295dbfa5dbcb5db9c5db6e5db3f5db115dae25,
        0xdab45da865da575da295d9fc5d9ce5d9a05d9725d9455d9185d8ea5d8bd5d890,
        0x5d8635d8365d80a5d7dd5d7b15d7845d7585d72c5d7005d6d45d6a85d67c5d65,
        0x05d6255d5f95d5ce5d5a35d5775d54c5d5215d4f75d4cc5d4a15d4775d44c5d4,
        0x225d3f85d3cd5d3a35d3795d3505d3265d2fc5d2d35d2a95d2805d2575d22e5d,
        0x2045d1dc5d1b35d18a5d1615d1395d1105d0e85d0c05d0975d06f5d0475d0205,
        0xcff85cfd05cfa95cf815cf5a5cf325cf0b5cee45cebd5ce965ce6f5ce495ce22,
        0x5cdfb5cdd55cdaf5cd885cd625cd3c5cd165ccf05cccb5cca55cc7f5cc5a5cc3,
        0x45cc0f5cbea5cbc55cba05cb7b5cb565cb315cb0c5cae85cac35ca9f5ca7b5ca,
        0x565ca325ca0e5c9ea5c9c65c9a35c97f5c95b5c9385c9155c8f15c8ce5c8ab5c,
        0x8885c8655c8425c81f5c7fd5c7da5c7b85c7955c7735c7515c72e5c70c5c6ea5,
        0xc6c95c6a75c6855c6635c6425c6215c5ff5c5de5c5bd5c59c5c57b5c55a5c539,
        0x5c5185c4f85c4d75c4b65c4965c4765c4565c4355c4155c3f55c3d65c3b65c39,
        0x65c3765c3575c3385c3185c2f95c2da5c2bb5c29c5c27d5c25e5c23f5c2205c2,
        0x025c1e35c1c55c1a75c1885c16a5c14c5c12e5c1105c0f25c0d55c0b75c0995c,
        0x07c5c05f5c0415c0245c0075bfea5bfcd5bfb05bf935bf765bf5a5bf3d5bf215,
        0xbf045bee85becc5beb05be935be785be5c5be405be245be085bded5bdd15bdb6,
        0x5bd9b5bd7f5bd645bd495bd2e5bd135bcf85bcde5bcc35bca85bc8e5bc745bc5,
        0x95bc3f5bc255bc0b5bbf15bbd75bbbd5bba35bb895bb705bb565bb3d5bb245bb,
        0x0a5baf15bad85babf5baa65ba8d5ba745ba5c5ba435ba2b5ba125b9fa5b9e15b,
        0x9c95b9b15b9995b9815b9695b9515b93a5b9225b90a5b8f35b8dc5b8c45b8ad5,
        0xb8965b87f5b8685b8515b83a5b8235b80d5b7f65b7df5b7c95b7b35b79c5b786,
        0x5b7705b75a5b7445b72e5b7185b7035b6ed5b6d85b6c25b6ad5b6975b6825b66,
        0xd5b6585b6435b62e5b6195b6055b5f05b5db5b5c75b5b25b59e5b58a5b5765b5,
        0x625b54e5b53a5b5265b5125b4fe5b4eb5b4d75b4c45b4b05b49d5b48a5b4775b,
        0x4645b4515b43e5b42b5b4185b4065b3f35b3e15b3ce5b3bc5b3aa5b3975b3855,
        0xb3735b3615b3505b33e5b32c5b31b5b3095b2f85b2e65b2d55b2c45b2b35b2a2,
        0x5b2915b2805b26f5b25e5b24e5b23d5b22d5b21c5b20c5b1fc5b1ec5b1dc5b1c,
        0xc5b1bc5b1ac5b19c5b18d5b17d5b16d5b15e5b14f5b1405b1305b1215b1125b1,
        0x035b0f55b0e65b0d75b0c95b0ba5b0ac5b09d5b08f5b0815b0735b0655b0575b,
        0x0495b03b5b02e5b0205b0125b0055aff85afea5afdd5afd05afc35afb65afa95,
        0xaf9d5af905af835af775af6a5af5e5af525af465af3a5af2e5af225af165af0a,
        0x5aefe5aef35aee75aedc5aed05aec55aeba5aeaf5aea45ae995ae8e5ae835ae7,
        0x95ae6e5ae645ae595ae4f5ae455ae3b5ae315ae275ae1d5ae135ae095ae005ad,
        0xf65aded5ade35adda5add15adc85adbe5adb65adad5ada45ad9b5ad935ad8a5a,
        0xd825ad795ad715ad695ad615ad595ad515ad495ad415ad3a5ad325ad2b5ad235,
        0xad1c5ad155ad0e5ad075ad005acf95acf25acec5ace55acdf5acd85acd25accc,
        0x5acc65acc05acba5acb45acae5aca85aca35ac9d5ac985ac935ac8e5ac885ac8,
        0x35ac7e5ac7a5ac755ac705ac6c5ac675ac635ac5e5ac5a5ac565ac525ac4e5ac,
        0x4a5ac475ac435ac405ac3c5ac395ac355ac325ac2f5ac2c5ac295ac275ac245a,
        0xc215ac1f5ac1c5ac1a5ac185ac165ac145ac125ac105ac0e5ac0d5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x66fff66ffd66ff966ff366fea66fe066fd366fc566fb466fa166f8d66f7666f5,
        0xd66f4266f2666f0766ee666ec466ea066e7966e5166e2766dfb66dce66d9e66d,
        0x6d66d3b66d0666cd066c9866c5f66c2466be766ba966b6966b2866ae566aa166,
        0xa5c66a15669cd6698366938668ec6689f6685066800667b06675d6670a666b66,
        0x66616660a665b36655b66501664a76644c663f06639366335662d76627766217,
        0x661b766155660f3660906602d65fc965f6465eff65e9965e3265dcb65d6465cf,
        0xc65c9465c2b65bc265b5865aee65a8465a19659ae65942658d76586b657fe657,
        0x9265725656b86564b655dd65570655026549465426653b765349652da6526c65,
        0x1fd6518e6511f650b06504164fd264f6364ef464e8464e1564da664d3764cc86,
        0x4c5864be964b7a64b0b64a9c64a2d649be6494f648e164872648036479564727,
        0x646b86464a645dc6456e645006449364425643b86434a642dd64270642036419,
        0x76412a640be6405163fe563f7a63f0e63ea263e3763dcc63d6163cf663c8c63c,
        0x2163bb763b4d63ae363a7a63a10639a76393e638d56386d638046379c6373463,
        0x6cd63665635fe6359763530634c963463633fd6339763331632cc63266632016,
        0x319d63138630d4630706300c62fa862f4562ee162e7e62e1c62db962d5762cf5,
        0x62c9362c3262bd062b6f62b0e62aae62a4d629ed6298d6292e628ce6286f6281,
        0x0627b162753626f46269662639625db6257e62521624c4624676240b623ae623,
        0x53622f76229b62240621e56218a62130620d56207b6202161fc861f6e61f1561,
        0xebc61e6361e0b61db361d5b61d0361cab61c5461bfc61ba661b4f61af861aa26,
        0x1a4c619f6619a06194b618f6618a16184c617f8617a36174f616fb616a861654,
        0x61601615ae6155b61508614b66146461412613c06136e6131d612cc6127b6122,
        0xa611da6118961139610e96109a6104a60ffb60fac60f5d60f0e60ebf60e7160e,
        0x2360dd560d8760d3a60ced60c9f60c5260c0660bb960b6d60b2160ad560a8960,
        0xa3d609f2609a76095c60911608c66087c60831607e76079d607546070a606c16,
        0x06786062f605e66059d605556050c604c46047d60435603ed603a66035f60318,
        0x602d16028a60244601fd601b7601716012b600e6600a06005b600165ffd15ff8,
        0xc5ff485ff035febf5fe7b5fe375fdf35fdb05fd6c5fd295fce65fca35fc605fc,
        0x1d5fbdb5fb995fb575fb155fad35fa915fa505fa0e5f9cd5f98c5f94b5f90a5f,
        0x8ca5f88a5f8495f8095f7c95f78a5f74a5f70a5f6cb5f68c5f64d5f60e5f5cf5,
        0xf5915f5525f5145f4d65f4985f45a5f41d5f3df5f3a25f3655f3285f2eb5f2ae,
        0x5f2715f2355f1f85f1bc5f1805f1445f1085f0cd5f0915f0565f01b5efe05efa,
        0x55ef6a5ef2f5eef55eeba5ee805ee465ee0c5edd25ed995ed5f5ed265ecec5ec,
        0xb35ec7a5ec415ec095ebd05eb975eb5f5eb275eaef5eab75ea7f5ea475ea105e,
        0x9d85e9a15e96a5e9335e8fc5e8c55e88f5e8585e8225e7ec5e7b55e77f5e74a5,
        0xe7145e6de5e6a95e6735e63e5e6095e5d45e59f5e56a5e5365e5015e4cd5e498,
        0x5e4645e4305e3fc5e3c95e3955e3615e32e5e2fb5e2c85e2955e2625e22f5e1f,
        0xc5e1c95e1975e1655e1325e1005e0ce5e09c5e06b5e0395e0085dfd65dfa55df,
        0x745df435df125dee15deb05de805de4f5de1f5ddee5ddbe5dd8e5dd5e5dd2e5d,
        0xcff5dccf5dca05dc705dc415dc125dbe35dbb45db855db565db285daf95dacb5,
        0xda9d5da6e5da405da125d9e55d9b75d9895d95c5d92e5d9015d8d45d8a75d87a,
        0x5d84d5d8205d7f35d7c75d79a5d76e5d7425d7165d6ea5d6be5d6925d6665d63,
        0xb5d60f5d5e45d5b85d58d5d5625d5375d50c5d4e15d4b75d48c5d4615d4375d4,
        0x0d5d3e35d3b85d38e5d3655d33b5d3115d2e75d2be5d2955d26b5d2425d2195d,
        0x1f05d1c75d19e5d1765d14d5d1245d0fc5d0d45d0ac5d0835d05b5d0335d00c5,
        0xcfe45cfbc5cf955cf6d5cf465cf1f5cef85ced15ceaa5ce835ce5c5ce355ce0f,
        0x5cde85cdc25cd9b5cd755cd4f5cd295cd035ccdd5ccb85cc925cc6c5cc475cc2,
        0x25cbfc5cbd75cbb25cb8d5cb685cb435cb1f5cafa5cad65cab15ca8d5ca685ca,
        0x445ca205c9fc5c9d85c9b55c9915c96d5c94a5c9265c9035c8e05c8bc5c8995c,
        0x8765c8545c8315c80e5c7eb5c7c95c7a65c7845c7625c7405c71d5c6fb5c6da5,
        0xc6b85c6965c6745c6535c6315c6105c5ef5c5cd5c5ac5c58b5c56a5c5495c529,
        0x5c5085c4e75c4c75c4a65c4865c4665c4465c4255c4055c3e65c3c65c3a65c38,
        0x65c3675c3475c3285c3095c2e95c2ca5c2ab5c28c5c26d5c24e5c2305c2115c1,
        0xf35c1d45c1b65c1975c1795c15b5c13d5c11f5c1015c0e45c0c65c0a85c08b5c,
        0x06d5c0505c0335c0155bff85bfdb5bfbe5bfa15bf855bf685bf4b5bf2f5bf125,
        0xbef65beda5bebe5bea25be855be6a5be4e5be325be165bdfb5bddf5bdc45bda8,
        0x5bd8d5bd725bd575bd3c5bd215bd065bceb5bcd05bcb65bc9b5bc815bc665bc4,
        0xc5bc325bc185bbfe5bbe45bbca5bbb05bb965bb7d5bb635bb4a5bb305bb175ba,
        0xfe5bae55bacc5bab35ba9a5ba815ba685ba4f5ba375ba1e5ba065b9ee5b9d55b,
        0x9bd5b9a55b98d5b9755b95d5b9465b92e5b9165b8ff5b8e75b8d05b8b95b8a15,
        0xb88a5b8735b85c5b8455b82f5b8185b8015b7eb5b7d45b7be5b7a85b7915b77b,
        0x5b7655b74f5b7395b7235b70e5b6f85b6e25b6cd5b6b75b6a25b68d5b6785b66,
        0x35b64e5b6395b6245b60f5b5fa5b5e65b5d15b5bd5b5a85b5945b5805b56c5b5,
        0x585b5445b5305b51c5b5085b4f45b4e15b4cd5b4ba5b4a75b4935b4805b46d5b,
        0x45a5b4475b4345b4225b40f5b3fc5b3ea5b3d75b3c55b3b35b3a05b38e5b37c5,
        0xb36a5b3585b3475b3355b3235b3125b3005b2ef5b2de5b2cc5b2bb5b2aa5b299,
        0x5b2885b2775b2675b2565b2455b2355b2245b2145b2045b1f45b1e45b1d45b1c,
        0x45b1b45b1a45b1945b1855b1755b1665b1565b1475b1385b1295b11a5b10b5b0,
        0xfc5b0ed5b0de5b0d05b0c15b0b35b0a45b0965b0885b07a5b06c5b05e5b0505b,
        0x0425b0345b0275b0195b00c5affe5aff15afe45afd75afca5afbd5afb05afa35,
        0xaf965af8a5af7d5af715af645af585af4c5af405af345af285af1c5af105af04,
        0x5aef95aeed5aee15aed65aecb5aec05aeb45aea95ae9e5ae945ae895ae7e5ae7,
        0x35ae695ae5f5ae545ae4a5ae405ae365ae2c5ae225ae185ae0e5ae045adfb5ad,
        0xf15ade85adde5add55adcc5adc35adba5adb15ada85ada05ad975ad8e5ad865a,
        0xd7e5ad755ad6d5ad655ad5d5ad555ad4d5ad455ad3e5ad365ad2f5ad275ad205,
        0xad195ad115ad0a5ad035acfd5acf65acef5ace85ace25acdc5acd55accf5acc9,
        0x5acc35acbd5acb75acb15acab5aca65aca05ac9b5ac955ac905ac8b5ac865ac8,
        0x15ac7c5ac775ac735ac6e5ac695ac655ac615ac5c5ac585ac545ac505ac4c5ac,
        0x495ac455ac415ac3e5ac3a5ac375ac345ac315ac2e5ac2b5ac285ac255ac235a,
        0xc205ac1e5ac1b5ac195ac175ac155ac135ac115ac0f5ac0e5ac0c5ac0a5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 124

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
        checkHeight grid (reachTick 75 124) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 124 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 124 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 124 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P124
