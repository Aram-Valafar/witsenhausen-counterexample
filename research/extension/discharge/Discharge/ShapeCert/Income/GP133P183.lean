import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfb75bee75bd775bb875b8f75b5f75b2575ae475a9b75a49759ef7598,
        0xf75928758b975843757c875746756bf75633755a17550a7546f753d07532c752,
        0x85751db7512d7507d74fc974f1374e5b74da174ce574c2874b6974aa9749e774,
        0x925748627479e746da74615745507448b743c6743007423c74177740b273fed7,
        0x3f2a73e6673da373ce173c1f73b5e73a9e739de7392073862737a5736e97362d,
        0x73573734ba734017334a73293731de731297307672fc472f1272e6272db372d0,
        0x472c5772bab72b0072a56729ad729057285e727b87271472670725cd7252b724,
        0x8b723eb7234d722af7221272177720dc7204271faa71f1271e7b71de671d5171,
        0xcbd71c2a71b9871b0771a76719e771959718cb7183f717b3717287169e716157,
        0x158c715057147e713f871373712ef7126b711e971167710e67106570fe670f67,
        0x70ee970e6b70def70d7370cf770c7d70c0370b8a70b1270a9a70a23709ad7093,
        0x7708c27084d707da70767706f47068270611705a070530704c170452703e4703,
        0x777030a7029d70231701c67015b700f1700877001e6ffb66ff4e6fee66fe7f6f,
        0xe196fdb36fd4e6fce96fc856fc216fbbd6fb5a6faf86fa966fa356f9d46f9736,
        0xf9136f8b46f8556f7f66f7986f73a6f6dd6f6806f6246f5c86f56c6f5116f4b7,
        0x6f45c6f4036f3a96f3506f2f86f29f6f2486f1f06f1996f1436f0ec6f0966f04,
        0x16efec6ef976ef436eeef6ee9b6ee486edf56eda36ed516ecff6ecad6ec5c6ec,
        0x0b6ebbb6eb6b6eb1b6eacc6ea7d6ea2e6e9e06e9926e9446e8f66e8a96e85c6e,
        0x8106e7c46e7786e72c6e6e16e6966e64b6e6016e5b76e56d6e5246e4db6e4926,
        0xe4496e4016e3b96e3716e32a6e2e26e29b6e2556e20e6e1c86e1826e13d6e0f8,
        0x6e0b36e06e6e0296dfe56dfa16df5d6df1a6ded66de936de516de0e6ddcc6dd8,
        0xa6dd486dd076dcc56dc846dc446dc036dbc36db836db436db036dac46da846da,
        0x456da076d9c86d98a6d94c6d90e6d8d06d8936d8566d8196d7dc6d79f6d7636d,
        0x7276d6eb6d6af6d6736d6386d5fd6d5c26d5876d54d6d5136d4d86d49e6d4656,
        0xd42b6d3f26d3b96d3806d3476d30e6d2d66d29e6d2666d22e6d1f66d1bf6d187,
        0x6d1506d1196d0e36d0ac6d0766d03f6d0096cfd36cf9e6cf686cf336cefe6cec,
        0x96ce946ce5f6ce2b6cdf66cdc26cd8e6cd5a6cd276ccf36ccc06cc8d6cc5a6cc,
        0x276cbf46cbc16cb8f6cb5d6cb2b6caf96cac76ca956ca646ca336ca016c9d06c,
        0x9a06c96f6c93e6c90e6c8de6c8ae6c87e6c84e6c81e6c7ef6c7bf6c7906c7616,
        0xc7326c7036c6d46c6a66c6776c6496c61b6c5ed6c5bf6c5916c5646c5366c509,
        0x6c4dc6c4af6c4826c4556c4286c3fc6c3d06c3a36c3776c34b6c31f6c2f46c2c,
        0x86c29c6c2716c2466c21b6c1f06c1c56c19a6c1706c1456c11b6c0f06c0c66c0,
        0x9c6c0726c0496c01f6bff66bfcc6bfa36bf7a6bf516bf286beff6bed66beae6b,
        0xe856be5d6be346be0c6bde46bdbc6bd956bd6d6bd456bd1e6bcf76bccf6bca86,
        0xbc816bc5a6bc346bc0d6bbe66bbc06bb996bb736bb4d6bb276bb016badb6bab5,
        0x6ba906ba6a6ba456ba206b9fa6b9d56b9b06b98b6b9666b9426b91d6b8f96b8d,
        0x46b8b06b88c6b8686b8446b8206b7fc6b7d86b7b56b7916b76e6b74a6b7276b7,
        0x046b6e16b6be6b69b6b6796b6566b6336b6116b5ef6b5cc6b5aa6b5886b5666b,
        0x5446b5226b5016b4df6b4bd6b49c6b47b6b4596b4386b4176b3f66b3d56b3b46,
        0xb3946b3736b3526b3326b3126b2f16b2d16b2b16b2916b2716b2516b2326b212,
        0x6b1f26b1d36b1b36b1946b1756b1566b1366b1176b0f96b0da6b0bb6b09c6b07,
        0xe6b05f6b0416b0226b0046afe66afc86afaa6af8c6af6e6af506af336af156ae,
        0xf86aeda6aebd6ae9f6ae826ae656ae486ae2b6ae0e6adf16add56adb86ad9b6a,
        0xd7f6ad636ad466ad2a6ad0e6acf26acd66acba6ac9e6ac826ac666ac4a6ac2f6,
        0xac136abf86abdd6abc16aba66ab8b6ab706ab556ab3a6ab1f6ab046aaea6aacf,
        0x6aab46aa9a6aa7f6aa656aa4b6aa316aa176a9fd6a9e36a9c96a9af6a9956a97,
        0xb6a9626a9486a92f6a9156a8fc6a8e36a8c96a8b06a8976a87e6a8656a84d6a8,
        0x346a81b6a8026a7ea6a7d16a7b96a7a06a7886a7706a7586a7406a7286a7106a,
        0x6f86a6e06a6c86a6b06a6996a6816a66a6a6526a63b6a6246a60c6a5f56a5de6,
        0xa5c76a5b06a5996a5826a56c6a5556a53e6a5286a5116a4fb6a4e46a4ce6a4b8,
        0x6a4a26a48c6a4756a45f6a44a6a4346a41e6a4086a3f26a3dd6a3c76a3b26a39,
        0xc6a3876a3726a35c6a3476a3326a31d6a3086a2f36a2de6a2ca6a2b56a2a06a2,
        0x8b6a2776a2626a24e6a23a6a2256a2116a1fd6a1e96a1d56a1c16a1ad6a1996a,
        0x1856a1716a15e6a14a6a1366a1236a10f6a0fc6a0e96a0d56a0c26a0af6a09c6,
        0xa0896a0766a0636a0506a03d6a02b6a0186a00569ff369fe069fce69fbb69fa9,
        0x69f9769f8569f7269f6069f4e69f3c69f2a69f1969f0769ef569ee369ed269ec,
        0x069eaf69e9d69e8c69e7a69e6969e5869e4769e3669e2569e1469e0369df269d,
        0xe169dd069dbf69daf69d9e69d8e69d7d69d6d69d5c69d4c69d3c69d2c69d1c69,
        0xd0b69cfb69ceb69cdc69ccc69cbc69cac69c9c69c8d69c7d69c6e69c5e69c4f6,
        0x9c4069c3069c2169c1269c0369bf469be569bd669bc769bb869ba969b9a69b8c,
        0x69b7d69b6f69b6069b5269b4369b3569b2769b1869b0a69afc69aee69ae069ad,
        0x269ac469ab669aa869a9b69a8d69a7f69a7269a6469a5769a4969a3c69a2f69a,
        0x2169a1469a07699fa699ed699e0699d3699c6699ba699ad699a0699936998769,
        0x97a6996e6996169955699496993c6993069924699186990c69900698f4698e86,
        0x98dc698d1698c5698b9698ae698a2698976988b6988069874698696985e69853,
        0x698486983d69832698276981c6981169806697fb697f1697e6697dc697d1697c,
        0x7697bc697b2697a76979d69793697896977f697756976b69761697576974d697,
        0x446973a69730697276971d697146970a69701696f7696ee696e5696dc696d369,
        0x6ca696c1696b8696af696a66969d696956968c696836967b696726966a696626,
        0x96596965169649696416963869630696286962069619696116960969601695fa,
        0x695f2695ea695e3695dc695d4695cd695c6695be695b7695b0695a9695a26959,
        0xb695946958d695876958069579695736956c695666955f69559695526954c695,
        0x46695406953a695346952e69528695226951c69516695116950b695056950069,
        0x4fa694f5694f0694ea694e5694e0694db694d6694d1694cc694c7694c2694bd6,
        0x94b8694b4694af694ab694a6694a26949d6949969495694906948c6948869484,
        0x694806947c6947869475694716946d6946a69466694636945f6945c694586945,
        0x5694526944f6944c694496944669443694406943d6943b694386943569433694,
        0x306942e6942b69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941269411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bfe75bf575be375bc875ba475b7775b4275b0575abf75a7275a1c759bf7595,
        0xb758f07587e75805757877570375679755e975555754bc7541f7537e752d8752,
        0x3075184750d57502274f6e74eb774dfe74d4374c8674bc874b0874a477498674,
        0x8c3748007473b74677745b2744ed74428743637429e741d9741147404f73f8b7,
        0x3ec773e0473d4273c8073bbe73afe73a3e7397f738c073803737467368b735d0,
        0x735167345d733a5732ee7323873183730cf7301c72f6a72eba72e0a72d5b72ca,
        0xd72c0172b5572aab72a0172959728b17280b72766726c17261e7257c724db724,
        0x3b7239c722fd72260721c4721297208f71ff671f5e71ec671e3071d9b71d0771,
        0xc7371be171b4f71abe71a2f719a07191271885717f87176d716e371659715d07,
        0x1548714c17143b713b571331712ad7122a711a771126710a57102570fa670f27,
        0x70eaa70e2d70db070d3570cba70c4070bc670b4e70ad670a5e709e870972708f,
        0xc7088770813707a07072d706bb70649705d970568704f97048a7041b703ad703,
        0x40702d370267701fb7019070126700bc700536ffea6ff826ff1a6feb36fe4c6f,
        0xde66fd806fd1b6fcb76fc536fbef6fb8c6fb296fac76fa656fa046f9a46f9436,
        0xf8e46f8846f8256f7c76f7696f70c6f6af6f6526f5f66f59a6f53f6f4e46f489,
        0x6f42f6f3d66f37d6f3246f2cb6f2736f21c6f1c56f16e6f1176f0c16f06c6f01,
        0x66efc26ef6d6ef196eec56ee726ee1f6edcc6ed7a6ed286ecd66ec856ec346eb,
        0xe36eb936eb436eaf36eaa46ea556ea076e9b86e96b6e91d6e8d06e8836e8366e,
        0x7ea6e79e6e7526e7076e6bb6e6716e6266e5dc6e5926e5486e4ff6e4b66e46d6,
        0xe4256e3dd6e3956e34d6e3066e2bf6e2786e2326e1eb6e1a56e1606e11a6e0d5,
        0x6e0906e04b6e0076dfc36df7f6df3b6def86deb56de726de2f6dded6ddab6dd6,
        0x96dd276dce66dca56dc646dc236dbe36dba36db636db236dae36daa46da656da,
        0x266d9e76d9a96d96b6d92d6d8ef6d8b16d8746d8376d7fa6d7bd6d7816d7456d,
        0x7096d6cd6d6916d6566d61b6d5e06d5a56d56a6d5306d4f56d4bb6d4826d4486,
        0xd40e6d3d56d39c6d3636d32b6d2f26d2ba6d2826d24a6d2126d1da6d1a36d16c,
        0x6d1356d0fe6d0c76d0916d05a6d0246cfee6cfb96cf836cf4e6cf186cee36cea,
        0xe6ce796ce456ce106cddc6cda86cd746cd406cd0d6ccd96cca66cc736cc406cc,
        0x0d6cbdb6cba86cb766cb446cb126cae06caae6ca7d6ca4b6ca1a6c9e96c9b86c,
        0x9876c9576c9266c8f66c8c66c8966c8666c8366c8066c7d76c7a76c7786c7496,
        0xc71a6c6ec6c6bd6c68f6c6606c6326c6046c5d66c5a86c57b6c54d6c5206c4f2,
        0x6c4c56c4986c46c6c43f6c4126c3e66c3b96c38d6c3616c3356c3096c2de6c2b,
        0x26c2876c25c6c2306c2056c1da6c1b06c1856c15a6c1306c1066c0db6c0b16c0,
        0x876c05e6c0346c00a6bfe16bfb76bf8e6bf656bf3c6bf136beea6bec26be996b,
        0xe716be496be206bdf86bdd06bda96bd816bd596bd326bd0a6bce36bcbc6bc956,
        0xbc6e6bc476bc206bbf96bbd36bbad6bb866bb606bb3a6bb146baee6bac86baa3,
        0x6ba7d6ba586ba326ba0d6b9e86b9c36b99e6b9796b9546b92f6b90b6b8e66b8c,
        0x26b89e6b87a6b8566b8326b80e6b7ea6b7c66b7a36b77f6b75c6b7396b7166b6,
        0xf36b6d06b6ad6b68a6b6676b6456b6226b6006b5dd6b5bb6b5996b5776b5556b,
        0x5336b5116b4f06b4ce6b4ad6b48b6b46a6b4496b4286b4076b3e66b3c56b3a46,
        0xb3836b3636b3426b3226b3026b2e16b2c16b2a16b2816b2616b2416b2226b202,
        0x6b1e26b1c36b1a46b1846b1656b1466b1276b1086b0e96b0ca6b0ac6b08d6b06,
        0xe6b0506b0326b0136aff56afd76afb96af9b6af7d6af5f6af426af246af066ae,
        0xe96aecb6aeae6ae916ae746ae576ae3a6ae1d6ae006ade36adc66adaa6ad8d6a,
        0xd716ad546ad386ad1c6ad006ace46acc86acac6ac906ac746ac586ac3d6ac216,
        0xac066abea6abcf6abb46ab986ab7d6ab626ab476ab2c6ab126aaf76aadc6aac2,
        0x6aaa76aa8d6aa726aa586aa3e6aa246aa0a6a9f06a9d66a9bc6a9a26a9886a96,
        0xf6a9556a93b6a9226a9096a8ef6a8d66a8bd6a8a46a88b6a8726a8596a8406a8,
        0x276a80f6a7f66a7de6a7c56a7ad6a7946a77c6a7646a74c6a7346a71c6a7046a,
        0x6ec6a6d46a6bc6a6a56a68d6a6766a65e6a6476a62f6a6186a6016a5ea6a5d36,
        0xa5bc6a5a56a58e6a5776a5606a54a6a5336a51c6a5066a4f06a4d96a4c36a4ad,
        0x6a4976a4806a46a6a4546a43f6a4296a4136a3fd6a3e86a3d26a3bc6a3a76a39,
        0x26a37c6a3676a3526a33d6a3286a3136a2fe6a2e96a2d46a2bf6a2aa6a2966a2,
        0x816a26d6a2586a2446a22f6a21b6a2076a1f36a1df6a1cb6a1b76a1a36a18f6a,
        0x17b6a1676a1546a1406a12d6a1196a1066a0f26a0df6a0cc6a0b96a0a56a0926,
        0xa07f6a06c6a05a6a0476a0346a0216a00f69ffc69fe969fd769fc569fb269fa0,
        0x69f8e69f7b69f6969f5769f4569f3369f2169f1069efe69eec69eda69ec969eb,
        0x769ea669e9469e8369e7269e6169e4f69e3e69e2d69e1c69e0b69dfa69de969d,
        0xd969dc869db769da769d9669d8569d7569d6569d5469d4469d3469d2469d1469,
        0xd0369cf369ce469cd469cc469cb469ca469c9569c8569c7669c6669c5769c476,
        0x9c3869c2969c1969c0a69bfb69bec69bdd69bce69bbf69bb169ba269b9369b84,
        0x69b7669b6769b5969b4a69b3c69b2e69b1f69b1169b0369af569ae769ad969ac,
        0xb69abd69aaf69aa269a9469a8669a7969a6b69a5e69a5069a4369a3569a2869a,
        0x1b69a0e69a01699f4699e7699da699cd699c0699b3699a66999a6998d6998169,
        0x974699686995b6994f69943699366992a6991e6991269906698fa698ee698e26,
        0x98d6698cb698bf698b3698a86989c69891698856987a6986f69864698586984d,
        0x69842698376982c69821698166980b69801697f6697eb697e1697d6697cc697c,
        0x1697b7697ad697a2697986978e697846977a69770697666975c6975269748697,
        0x3f697356972b69722697186970f69705696fc696f3696ea696e0696d7696ce69,
        0x6c5696bc696b3696ab696a26969969690696886967f696776966e696666965d6,
        0x96556964d696456963d696346962c696246961d696156960d69605695fd695f6,
        0x695ee695e7695df695d8695d0695c9695c2695bb695b4695ad695a56959f6959,
        0x8695916958a695836957d695766956f69569695626955c695566954f69549695,
        0x436953d69537695316952b695256951f69519695136950e6950869503694fd69,
        0x4f8694f2694ed694e8694e2694dd694d8694d3694ce694c9694c4694c0694bb6,
        0x94b6694b1694ad694a8694a46949f6949b69497694936948e6948a6948669482,
        0x6947e6947a69477694736946f6946b6946869464694616945d6945a694576945,
        0x4694506944d6944a6944769444694416943f6943c69439694376943469432694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941669,
        0x4156941369412694106940f6940d6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 183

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
        checkHeight grid (reachTick 133 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 133 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 133 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 183 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 183 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 183 :=
    (Slice.join 136639
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 183 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 183 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 183 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P183
