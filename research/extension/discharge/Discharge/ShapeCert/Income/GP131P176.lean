import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P176

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000073ffe73ff673fea73fd973fc373fa873f8973f6573f3c73f0f73edd73ea,
        0x873e6d73e2f73dec73da673d5b73d0d73cbb73c6573c0c73bb073b5173aee73a,
        0x8873a20739b473946738d573862737ed73776736fc7368073603735837350273,
        0x480733fc73376732ef73267731de73154730c97303c72faf72f2272e9372e047,
        0x2d7472ce472c5472bc272b3172a9f72a0d7297b728e972857727c472732726a0,
        0x7260d7257b724e972457723c572333722a27221172180720ef7205f71fcf71f3,
        0xf71eb071e2171d9371d0571c7771bea71b5d71ad171a45719ba7192f718a5718,
        0x1b717927170971681715f971572714ec71466713e07135b712d771253711d071,
        0x14d710cb7104970fc970f4870ec870e4970dca70d4c70ccf70c5270bd570b5a7,
        0x0ade70a64709ea70970708f77087f708077079070719706a37062d705b870543,
        0x704cf7045c703e970377703057029470223701b370143700d4700656fff76ff8,
        0x96ff1c6feaf6fe436fdd86fd6c6fd026fc986fc2e6fbc56fb5c6faf46fa8c6fa,
        0x256f9be6f9586f8f26f88d6f8286f7c36f75f6f6fc6f6996f6366f5d46f5726f,
        0x5116f4b06f44f6f3ef6f38f6f3306f2d16f2736f2156f1b86f15a6f0fe6f0a16,
        0xf0456efea6ef8f6ef346eeda6ee806ee266edcd6ed746ed1c6ecc46ec6c6ec15,
        0x6ebbe6eb676eb116eabb6ea656ea106e9bb6e9676e9136e8bf6e86c6e8196e7c,
        0x66e7736e7216e6d06e67e6e62d6e5dc6e58c6e53c6e4ec6e49d6e44d6e3ff6e3,
        0xb06e3626e3146e2c66e2796e22c6e1df6e1936e1476e0fb6e0af6e0646e0196d,
        0xfce6df846df3a6def06dea76de5d6de146ddcc6dd836dd3b6dcf36dcac6dc646,
        0xdc1d6dbd66db906db496db036dabe6da786da336d9ee6d9a96d9646d9206d8dc,
        0x6d8986d8556d8116d7ce6d78c6d7496d7076d6c46d6836d6416d6006d5be6d57,
        0xd6d53d6d4fc6d4bc6d47c6d43c6d3fc6d3bd6d37e6d33f6d3006d2c26d2836d2,
        0x456d2076d1c96d18c6d14f6d1126d0d56d0986d05c6d01f6cfe36cfa86cf6c6c,
        0xf306cef56ceba6ce7f6ce456ce0a6cdd06cd966cd5c6cd226cce96ccaf6cc766,
        0xcc3d6cc056cbcc6cb946cb5b6cb236caeb6cab46ca7c6ca456ca0e6c9d76c9a0,
        0x6c9696c9336c8fc6c8c66c8906c85b6c8256c7f06c7ba6c7856c7506c71b6c6e,
        0x76c6b26c67e6c64a6c6166c5e26c5af6c57b6c5486c5156c4e26c4af6c47c6c4,
        0x496c4176c3e56c3b36c3816c34f6c31d6c2ec6c2ba6c2896c2586c2276c1f76c,
        0x1c66c1966c1656c1356c1056c0d56c0a56c0766c0466c0176bfe86bfb96bf8a6,
        0xbf5b6bf2c6befe6bed06bea16be736be456be176bdea6bdbc6bd8f6bd616bd34,
        0x6bd076bcda6bcae6bc816bc546bc286bbfc6bbd06bba46bb786bb4c6bb206baf,
        0x56baca6ba9e6ba736ba486ba1d6b9f26b9c86b99d6b9736b9496b91e6b8f46b8,
        0xca6b8a16b8776b84d6b8246b7fb6b7d16b7a86b77f6b7566b72e6b7056b6dc6b,
        0x6b46b68c6b6636b63b6b6136b5eb6b5c46b59c6b5746b54d6b5266b4fe6b4d76,
        0xb4b06b4896b4636b43c6b4156b3ef6b3c96b3a26b37c6b3566b3306b30a6b2e5,
        0x6b2bf6b2996b2746b24f6b2296b2046b1df6b1ba6b1956b1716b14c6b1286b10,
        0x36b0df6b0bb6b0966b0726b04e6b02b6b0076afe36afc06af9c6af796af566af,
        0x326af0f6aeec6aeca6aea76ae846ae616ae3f6ae1d6adfa6add86adb66ad946a,
        0xd726ad506ad2e6ad0c6aceb6acc96aca86ac876ac656ac446ac236ac026abe16,
        0xabc16aba06ab7f6ab5f6ab3e6ab1e6aafe6aadd6aabd6aa9d6aa7d6aa5e6aa3e,
        0x6aa1e6a9ff6a9df6a9c06a9a06a9816a9626a9436a9246a9056a8e66a8c76a8a,
        0x96a88a6a86b6a84d6a82f6a8106a7f26a7d46a7b66a7986a77a6a75d6a73f6a7,
        0x216a7046a6e66a6c96a6ab6a68e6a6716a6546a6376a61a6a5fd6a5e06a5c46a,
        0x5a76a58b6a56e6a5526a5366a5196a4fd6a4e16a4c56a4a96a48d6a4726a4566,
        0xa43a6a41f6a4036a3e86a3cc6a3b16a3966a37b6a3606a3456a32a6a30f6a2f4,
        0x6a2da6a2bf6a2a56a28a6a2706a2566a23b6a2216a2076a1ed6a1d36a1b96a19,
        0xf6a1866a16c6a1526a1396a11f6a1066a0ed6a0d36a0ba6a0a16a0886a06f6a0,
        0x566a03d6a0256a00c69ff369fdb69fc269faa69f9169f7969f6169f4969f3169,
        0xf1969f0169ee969ed169eb969ea269e8a69e7269e5b69e4369e2c69e1569dfe6,
        0x9de669dcf69db869da169d8b69d7469d5d69d4669d3069d1969d0269cec69cd6,
        0x69cbf69ca969c9369c7d69c6769c5169c3b69c2569c0f69bf969be469bce69bb,
        0x969ba369b8e69b7869b6369b4e69b3969b2469b0e69af969ae569ad069abb69a,
        0xa669a9169a7d69a6869a5469a3f69a2b69a1769a02699ee699da699c6699b269,
        0x99e6998a69976699636994f6993b699286991469901698ed698da698c7698b46,
        0x98a06988d6987a6986769854698426982f6981c69809697f7697e4697d2697bf,
        0x697ad6979a69788697766976469752697406972e6971c6970a696f8696e6696d,
        0x5696c3696b1696a06968f6967d6966c6965b6964969638696276961669605695,
        0xf4695e3695d2695c2695b1695a0695906957f6956f6955e6954e6953e6952d69,
        0x51d6950d694fd694ed694dd694cd694bd694ad6949e6948e6947e6946f6945f6,
        0x94506944069431694226941269403693f4693e5693d6693c7693b8693a96939b,
        0x6938c6937d6936f6936069352693436933569326693186930a692fc692ee692e,
        0x0692d2692c4692b6692a86929a6928c6927f692716926369256692496923b692,
        0x2e692216921369206691f9691ec691df691d2691c5691b8691ab6919f6919269,
        0x185691796916c6916069153691476913b6912f69122691166910a690fe690f26,
        0x90e6690da690cf690c3690b7690ac690a069094690896907e69072690676905c,
        0x69050690456903a6902f69024690196900e6900468ff968fee68fe368fd968fc,
        0xe68fc468fb968faf68fa568f9a68f9068f8668f7c68f7268f6868f5e68f5468f,
        0x4a68f4068f3768f2d68f2368f1a68f1068f0768efe68ef468eeb68ee268ed968,
        0xed068ec668ebd68eb568eac68ea368e9a68e9168e8968e8068e7768e6f68e666,
        0x8e5e68e5668e4d68e4568e3d68e3568e2d68e2568e1d68e1568e0d68e0568dfe,
        0x68df668dee68de768ddf68dd868dd168dc968dc268dbb68db468dac68da568d9,
        0xe68d9768d9168d8a68d8368d7c68d7668d6f68d6868d6268d5c68d5568d4f68d,
        0x4968d4268d3c68d3668d3068d2a68d2468d1e68d1968d1368d0d68d0768d0268,
        0xcfc68cf768cf268cec68ce768ce268cdc68cd768cd268ccd68cc868cc368cbf6,
        0x8cba68cb568cb168cac68ca768ca368c9f68c9a68c9668c9268c8d68c8968c85,
        0x68c8168c7d68c7968c7668c7268c6e68c6b68c6768c6368c6068c5d68c5968c5,
        0x668c5368c5068c4c68c4968c4668c4368c4168c3e68c3b68c3868c3668c3368c,
        0x3168c2e68c2c68c2a68c2768c2568c2368c2168c1f68c1d68c1b68c1968c1768,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0a68c0968c0868c0768c066,
        0x8c0568c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x73fff73ffa73ff073fe173fce73fb673f9973f7773f5173f2673ef673ec273e8,
        0xa73e4e73e0d73dc973d8073d3473ce473c9073c3973bde73b8073b1f73abb73a,
        0x54739ea7397d7390e7389c73827737b173739736be73641735c373543734c173,
        0x43e733b973333732ab73222731997310e7308272ff672f6872eda72e4b72dbc7,
        0x2d2c72c9c72c0b72b7972ae872a56729c472932728a07280d7277b726e972656,
        0x725c4725327249f7240d7237c722ea72259721c872137720a77201771f8771ef,
        0x771e6871dda71d4b71cbe71c3071ba371b1771a8b719ff71974718ea71860717,
        0xd67174d716c57163d715b57152f714a8714237139d7131971295712117118e71,
        0x10c7108a7100970f8870f0870e8970e0a70d8b70d0d70c9070c1470b9770b1c7,
        0x0aa170a27709ad70934708bb70843707cb70754706de70668705f27057e70509,
        0x7049670422703b07033e702cc7025b701eb7017b7010b7009c7002e6ffc06ff5,
        0x26fee66fe796fe0d6fda26fd376fccd6fc636fbf96fb906fb286fac06fa586f9,
        0xf16f98b6f9256f8bf6f85a6f7f56f7916f72d6f6ca6f6676f6056f5a36f5416f,
        0x4e06f47f6f41f6f3bf6f3606f3016f2a26f2446f1e66f1896f12c6f0cf6f0736,
        0xf0186efbc6ef616ef076eead6ee536edf96eda06ed486ecf06ec986ec406ebe9,
        0x6eb926eb3c6eae66ea906ea3b6e9e66e9916e93d6e8e96e8956e8426e7ef6e79,
        0xd6e74a6e6f86e6a76e6566e6056e5b46e5646e5146e4c46e4756e4266e3d76e3,
        0x896e33b6e2ed6e2a06e2526e2066e1b96e16d6e1216e0d56e08a6e03f6dff46d,
        0xfa96df5f6df156decb6de826de396ddf06dda76dd5f6dd176dccf6dc886dc416,
        0xdbfa6dbb36db6d6db266dae06da9b6da556da106d9cb6d9876d9426d8fe6d8ba,
        0x6d8766d8336d7f06d7ad6d76a6d7286d6e56d6a36d6626d6206d5df6d59e6d55,
        0xd6d51c6d4dc6d49c6d45c6d41c6d3dd6d39d6d35e6d31f6d2e16d2a26d2646d2,
        0x266d1e86d1ab6d16d6d1306d0f36d0b66d07a6d03e6d0016cfc56cf8a6cf4e6c,
        0xf136ced86ce9d6ce626ce276cded6cdb36cd796cd3f6cd056cccc6cc936cc5a6,
        0xcc216cbe86cbb06cb776cb3f6cb076cacf6ca986ca606ca296c9f26c9bb6c985,
        0x6c94e6c9186c8e16c8ab6c8756c8406c80a6c7d56c7a06c76b6c7366c7016c6c,
        0xd6c6986c6646c6306c5fc6c5c86c5956c5616c52e6c4fb6c4c86c4956c4636c4,
        0x306c3fe6c3cc6c39a6c3686c3366c3056c2d36c2a26c2716c2406c20f6c1de6c,
        0x1ae6c17d6c14d6c11d6c0ed6c0bd6c08e6c05e6c02f6bfff6bfd06bfa16bf726,
        0xbf446bf156bee76beb86be8a6be5c6be2e6be016bdd36bda56bd786bd4b6bd1e,
        0x6bcf16bcc46bc976bc6b6bc3e6bc126bbe66bbba6bb8e6bb626bb366bb0b6bad,
        0xf6bab46ba896ba5e6ba336ba086b9dd6b9b36b9886b95e6b9336b9096b8df6b8,
        0xb56b88c6b8626b8396b80f6b7e66b7bd6b7946b76b6b7426b7196b6f16b6c86b,
        0x6a06b6776b64f6b6276b5ff6b5d76b5b06b5886b5616b5396b5126b4eb6b4c46,
        0xb49d6b4766b44f6b4296b4026b3dc6b3b56b38f6b3696b3436b31d6b2f76b2d2,
        0x6b2ac6b2876b2616b23c6b2176b1f26b1cd6b1a86b1836b15e6b13a6b1156b0f,
        0x16b0cd6b0a96b0846b0606b03d6b0196aff56afd16afae6af8b6af676af446af,
        0x216aefe6aedb6aeb86ae956ae736ae506ae2e6ae0b6ade96adc76ada56ad836a,
        0xd616ad3f6ad1d6acfc6acda6acb96ac976ac766ac556ac346ac136abf26abd16,
        0xabb06ab906ab6f6ab4e6ab2e6ab0e6aaee6aacd6aaad6aa8d6aa6d6aa4e6aa2e,
        0x6aa0e6a9ef6a9cf6a9b06a9916a9716a9526a9336a9146a8f56a8d76a8b86a89,
        0x96a87b6a85c6a83e6a8206a8016a7e36a7c56a7a76a7896a76b6a74e6a7306a7,
        0x126a6f56a6d76a6ba6a69d6a6806a6636a6456a6296a60c6a5ef6a5d26a5b56a,
        0x5996a57c6a5606a5446a5276a50b6a4ef6a4d36a4b76a49b6a47f6a4646a4486,
        0xa42c6a4116a3f56a3da6a3bf6a3a46a3886a36d6a3526a3376a31d6a3026a2e7,
        0x6a2cc6a2b26a2976a27d6a2636a2486a22e6a2146a1fa6a1e06a1c66a1ac6a19,
        0x26a1796a15f6a1466a12c6a1136a0f96a0e06a0c76a0ae6a0956a07c6a0636a0,
        0x4a6a0316a0186a00069fe769fce69fb669f9e69f8569f6d69f5569f3d69f2569,
        0xf0d69ef569edd69ec569ead69e9669e7e69e6769e4f69e3869e2069e0969df26,
        0x9ddb69dc469dad69d9669d7f69d6869d5269d3b69d2469d0e69cf769ce169ccb,
        0x69cb469c9e69c8869c7269c5c69c4669c3069c1a69c0469bef69bd969bc369ba,
        0xe69b9869b8369b6e69b5869b4369b2e69b1969b0469aef69ada69ac569ab169a,
        0x9c69a8769a7369a5e69a4a69a3569a2169a0d699f8699e4699d0699bc699a869,
        0x994699806996d6995969945699326991e6990b698f7698e4698d0698bd698aa6,
        0x989769884698716985e6984b69838698256981369800697ed697db697c8697b6,
        0x697a4697916977f6976d6975b6974969737697256971369701696ef696de696c,
        0xc696ba696a9696976968669674696636965269641696306961e6960d695fd695,
        0xec695db695ca695b9695a9695986958769577695666955669546695356952569,
        0x51569505694f5694e5694d5694c5694b5694a569496694866947769467694576,
        0x944869439694296941a6940b693fc693ed693de693cf693c0693b1693a269393,
        0x693856937669367693596934a6933c6932e6931f6931169303692f5692e7692d,
        0x9692cb692bd692af692a16929369286692786926a6925d6924f6924269234692,
        0x276921a6920d69200691f2691e5691d8691cb691bf691b2691a5691986918c69,
        0x17f69173691666915a6914d6914169135691286911c6911069104690f8690ec6,
        0x90e0690d4690c9690bd690b1690a66909a6908f69083690786906c6906169056,
        0x6904b69040690356902a6901f690146900968ffe68ff368fe968fde68fd468fc,
        0x968fbf68fb468faa68fa068f9568f8b68f8168f7768f6d68f6368f5968f4f68f,
        0x4568f3c68f3268f2868f1f68f1568f0c68f0268ef968ef068ee668edd68ed468,
        0xecb68ec268eb968eb068ea768e9e68e9668e8d68e8468e7c68e7368e6b68e626,
        0x8e5a68e5268e4968e4168e3968e3168e2968e2168e1968e1168e0968e0268dfa,
        0x68df268deb68de368ddc68dd468dcd68dc668dbe68db768db068da968da268d9,
        0xb68d9468d8d68d8668d8068d7968d7268d6c68d6568d5f68d5868d5268d4c68d,
        0x4568d3f68d3968d3368d2d68d2768d2168d1b68d1668d1068d0a68d0568cff68,
        0xcfa68cf468cef68cea68ce468cdf68cda68cd568cd068ccb68cc668cc168cbc6,
        0x8cb868cb368cae68caa68ca568ca168c9c68c9868c9468c9068c8b68c8768c83,
        0x68c7f68c7b68c7868c7468c7068c6c68c6968c6568c6268c5e68c5b68c5868c5,
        0x468c5168c4e68c4b68c4868c4568c4268c3f68c3c68c3a68c3768c3468c3268c,
        0x2f68c2d68c2b68c2868c2668c2468c2268c2068c1e68c1c68c1a68c1868c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 176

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
        checkHeight grid (reachTick 131 176) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 176 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 176 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 176 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 176 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 176 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 176 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 176 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 176 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 176 :=
    (Slice.join 134591
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 176 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P176
