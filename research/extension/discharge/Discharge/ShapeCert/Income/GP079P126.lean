import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P126

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000677ff677fc677f7677f0677e8677dd677d0677c2677b26779f6778b6777,
        0x56775d67743677286770b676eb676cb676a8676846765d676366760c675e1675,
        0xb4675866755667524674f1674bc674866744f67415673db6739f673626732367,
        0x2e3672a16725f6721b671d56718f67147670ff670b56706a6701d66fd066f826,
        0x6f3366ee266e9166e3f66dec66d9866d4266ced66c9666c3f66be666b8d66b33,
        0x66ad966a7e66a22669c5669686690a668ac6684d667ed6678d6672c666cb6666,
        0x966607665a566541664de6647a66416663b16634c662e7662816621b661b5661,
        0x4e660e8660806601965fb265f4a65ee265e7a65e1165da965d4065cd765c6e65,
        0xc0565b9c65b3365ac965a60659f66598d65923658b96584f657e66577c657126,
        0x56a86563e655d56556b65501654976542d653c46535a652f1652876521e651b4,
        0x6514b650e2650796501064fa764f3e64ed564e6c64e0464d9b64d3364ccb64c6,
        0x364bfb64b9364b2c64ac464a5d649f66498f64928648c16485b647f46478e647,
        0x28646c26465c645f7645926452d644c864463643fe6439a64336642d26426e64,
        0x20a641a764143640e06407e6401b63fb963f5663ef463e9263e3163dcf63d6e6,
        0x3d0d63cad63c4c63bec63b8c63b2c63acc63a6c63a0d639ae6394f638f163892,
        0x63834637d6637786371b636bd6366063603635a76354a634ee6349263436633d,
        0xb6337f63324632c96326f63214631ba6316063106630ad6305362ffa62fa162f,
        0x4862ef062e9862e4062de862d9062d3962ce162c8b62c3462bdd62b8762b3162,
        0xadb62a8562a30629da6298562931628dc6288862833627df6278c62738626e56,
        0x26916263f625ec6259962547624f5624a36245162400623af6235d6230d622bc,
        0x6226c6221b621cb6217b6212c620dc6208d6203e61fef61fa061f5261f0461eb,
        0x661e6861e1a61dcd61d7f61d3261ce561c9961c4c61c0061bb461b6861b1c61a,
        0xd161a8561a3a619ef619a46195a6190f618c56187b61831617e86179e6175561,
        0x70c616c36167a61631615e9615a16155961511614c9614826143b613f3613ac6,
        0x13666131f612d9612926124c61206611c16117b61136610f0610ab6106761022,
        0x60fdd60f9960f5560f1160ecd60e8960e4660e0260dbf60d7c60d3960cf760cb,
        0x460c7260c2f60bed60bab60b6a60b2860ae760aa660a6460a24609e3609a2609,
        0x6260921608e1608a16086160822607e2607a36076460725606e6606a76066860,
        0x62a605ec605ad6057060532604f4604b6604796043c603ff603c260385603486,
        0x030c602cf60293602576021b601df601a4601686012d600f2600b66007c60041,
        0x600065ffcc5ff915ff575ff1d5fee35fea95fe6f5fe365fdfc5fdc35fd8a5fd5,
        0x15fd185fcdf5fca75fc6e5fc365fbfe5fbc65fb8e5fb565fb1e5fae75faaf5fa,
        0x785fa415fa0a5f9d35f99c5f9665f92f5f8f95f8c35f88d5f8575f8215f7eb5f,
        0x7b55f7805f74b5f7155f6e05f6ab5f6765f6425f60d5f5d95f5a45f5705f53c5,
        0xf5085f4d45f4a05f46d5f4395f4065f3d35f3a05f36d5f33a5f3075f2d45f2a2,
        0x5f26f5f23d5f20b5f1d95f1a75f1755f1435f1125f0e05f0af5f07e5f04c5f01,
        0xb5efeb5efba5ef895ef595ef285eef85eec85ee975ee675ee385ee085edd85ed,
        0xa95ed795ed4a5ed1b5ecec5ecbd5ec8e5ec5f5ec305ec025ebd35eba55eb775e,
        0xb495eb1b5eaed5eabf5ea915ea645ea365ea095e9dc5e9af5e9825e9555e9285,
        0xe8fb5e8ce5e8a25e8765e8495e81d5e7f15e7c55e7995e76d5e7425e7165e6eb,
        0x5e6bf5e6945e6695e63e5e6135e5e85e5bd5e5935e5685e53e5e5135e4e95e4b,
        0xf5e4955e46b5e4415e4175e3ee5e3c45e39b5e3715e3485e31f5e2f65e2cd5e2,
        0xa45e27b5e2535e22a5e2025e1d95e1b15e1895e1615e1395e1115e0e95e0c15e,
        0x09a5e0725e04b5e0245dffc5dfd55dfae5df875df605df3a5df135deed5dec65,
        0xdea05de795de535de2d5de075dde15ddbb5dd965dd705dd4b5dd255dd005dcdb,
        0x5dcb55dc905dc6b5dc475dc225dbfd5dbd85dbb45db8f5db6b5db475db235daf,
        0xf5dadb5dab75da935da6f5da4c5da285da055d9e15d9be5d99b5d9785d9555d9,
        0x325d90f5d8ec5d8ca5d8a75d8855d8625d8405d81e5d7fc5d7da5d7b85d7965d,
        0x7745d7525d7315d70f5d6ee5d6cd5d6ab5d68a5d6695d6485d6275d6065d5e65,
        0xd5c55d5a55d5845d5645d5435d5235d5035d4e35d4c35d4a35d4835d4645d444,
        0x5d4245d4055d3e65d3c65d3a75d3885d3695d34a5d32b5d30c5d2ee5d2cf5d2b,
        0x15d2925d2745d2555d2375d2195d1fb5d1dd5d1bf5d1a15d1845d1665d1495d1,
        0x2b5d10e5d0f05d0d35d0b65d0995d07c5d05f5d0425d0265d0095cfed5cfd05c,
        0xfb45cf975cf7b5cf5f5cf435cf275cf0b5ceef5ced35ceb85ce9c5ce815ce655,
        0xce4a5ce2f5ce135cdf85cddd5cdc25cda85cd8d5cd725cd575cd3d5cd225cd08,
        0x5ccee5ccd45ccb95cc9f5cc855cc6b5cc525cc385cc1e5cc055cbeb5cbd25cbb,
        0x85cb9f5cb865cb6d5cb545cb3b5cb225cb095caf05cad85cabf5caa75ca8e5ca,
        0x765ca5e5ca465ca2e5ca165c9fe5c9e65c9ce5c9b65c99f5c9875c9705c9585c,
        0x9415c92a5c9135c8fc5c8e55c8ce5c8b75c8a05c8895c8735c85c5c8465c8305,
        0xc8195c8035c7ed5c7d75c7c15c7ab5c7955c77f5c76a5c7545c73f5c7295c714,
        0x5c6ff5c6ea5c6d45c6bf5c6aa5c6965c6815c66c5c6575c6435c62e5c61a5c60,
        0x65c5f15c5dd5c5c95c5b55c5a15c58d5c5795c5665c5525c53e5c52b5c5185c5,
        0x045c4f15c4de5c4cb5c4b85c4a55c4925c47f5c46c5c45a5c4475c4355c4225c,
        0x4105c3fe5c3ec5c3da5c3c85c3b65c3a45c3925c3805c36f5c35d5c34c5c33a5,
        0xc3295c3185c3075c2f65c2e55c2d45c2c35c2b25c2a15c2915c2805c2705c25f,
        0x5c24f5c23f5c22f5c21f5c20f5c1ff5c1ef5c1df5c1d05c1c05c1b05c1a15c19,
        0x25c1825c1735c1645c1555c1465c1375c1285c11a5c10b5c0fc5c0ee5c0e05c0,
        0xd15c0c35c0b55c0a75c0995c08b5c07d5c06f5c0615c0545c0465c0395c02b5c,
        0x01e5c0115c0045bff75bfea5bfdd5bfd05bfc35bfb65bfaa5bf9d5bf915bf855,
        0xbf785bf6c5bf605bf545bf485bf3c5bf305bf255bf195bf0e5bf025bef75beeb,
        0x5bee05bed55beca5bebf5beb45bea95be9f5be945be895be7f5be745be6a5be6,
        0x05be565be4c5be425be385be2e5be245be1b5be115be075bdfe5bdf55bdeb5bd,
        0xe25bdd95bdd05bdc75bdbe5bdb65bdad5bda45bd9c5bd935bd8b5bd835bd7b5b,
        0xd735bd6b5bd635bd5b5bd535bd4b5bd445bd3c5bd355bd2d5bd265bd1f5bd185,
        0xbd115bd0a5bd035bcfd5bcf65bcef5bce95bce25bcdc5bcd65bcd05bcca5bcc4,
        0x5bcbe5bcb85bcb25bcad5bca75bca25bc9c5bc975bc925bc8d5bc885bc835bc7,
        0xe5bc795bc755bc705bc6c5bc675bc635bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x485bc445bc405bc3d5bc3a5bc375bc335bc305bc2d5bc2b5bc285bc255bc235b,
        0xc205bc1e5bc1b5bc195bc175bc155bc135bc115bc0f5bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x67800677fe677fa677f4677ec677e2677d7677c9677ba677a867795677806776,
        0x9677506773667719676fb676db676b967696676706764a67621675f7675cb675,
        0x9d6756e6753d6750b674d7674a16746a67432673f8673bd67380673426730367,
        0x2c2672806723d671f8671b26716b67123670da6708f6704466ff766fa966f5a6,
        0x6f0a66eba66e6866e1566dc166d6d66d1866cc166c6a66c1266bba66b6066b06,
        0x66aab66a50669f36699666939668db6687c6681d667bd6675c666fb6669a6663,
        0x8665d66657366510664ac66448663e36637f66319662b46624e661e866182661,
        0x1b660b46604d65fe565f7e65f1665eae65e4565ddd65d7465d0c65ca365c3a65,
        0xbd065b6765afe65a9465a2b659c165958658ee658846581a657b165747656dd6,
        0x567365609655a065536654cc65462653f96538f65325652bc65252651e96517f,
        0x65116650ad6504464fdb64f7264f0964ea164e3864dcf64d6764cff64c9764c2,
        0xf64bc764b5f64af864a9064a29649c26495b648f46488e64827647c16475b646,
        0xf56468f6462a645c46455f644fa6449564430643cc6436864304642a06423c64,
        0x1d86417564112640af6404c63fea63f8763f2563ec363e6263e0063d9f63d3e6,
        0x3cdd63c7c63c1c63bbc63b5b63afc63a9c63a3d639de6397f63920638c163863,
        0x63805637a763749636ec6368f63632635d5635796351c634c06346463408633a,
        0xd63352632f76329c63241631e76318d63133630d9630806302762fce62f7562f,
        0x1c62ec462e6c62e1462dbc62d6462d0d62cb662c5f62c0862bb262b5c62b0662,
        0xab062a5a62a05629b06295b62906628b26285d62809627b5627626270e626bb6,
        0x266862615625c3625706251e624cc6247a62429623d76238662335622e462294,
        0x62243621f3621a36215362104620b5620656201661fc861f7961f2b61edd61e8,
        0xf61e4161df361da661d5961d0c61cbf61c7261c2661bda61b8e61b4261af661a,
        0xab61a6061a15619ca6197f61935618ea618a0618566180c617c3617796173061,
        0x6e76169e616566160d615c56157d61535614ed614a66145e61417613d0613896,
        0x1342612fc612b56126f61229611e36119e6115861113610ce610896104461000,
        0x60fbb60f7760f3360eef60eab60e6760e2460de160d9e60d5b60d1860cd560c9,
        0x360c5060c0e60bcc60b8b60b4960b0760ac660a8560a4460a03609c260982609,
        0x4260901608c1608816084260802607c3607836074460705606c6606886064960,
        0x60b605cd6058e6055160513604d5604986045a6041d603e0603a3603676032a6,
        0x02ed602b16027560239601fd601c1601866014a6010f600d4600996005e60023,
        0x5ffe95ffae5ff745ff3a5ff005fec65fe8c5fe535fe195fde05fda75fd6d5fd3,
        0x55fcfc5fcc35fc8b5fc525fc1a5fbe25fbaa5fb725fb3a5fb035facb5fa945fa,
        0x5d5fa255f9ee5f9b85f9815f94a5f9145f8de5f8a85f8725f83c5f8065f7d05f,
        0x79b5f7655f7305f6fb5f6c65f6915f65c5f6275f5f35f5be5f58a5f5565f5225,
        0xf4ee5f4ba5f4875f4535f4205f3ec5f3b95f3865f3535f3205f2ed5f2bb5f288,
        0x5f2565f2245f1f25f1c05f18e5f15c5f12a5f0f95f0c75f0965f0655f0345f00,
        0x35efd25efa15ef715ef405ef105eee05eeaf5ee7f5ee4f5ee205edf05edc05ed,
        0x915ed625ed325ed035ecd45eca55ec765ec485ec195ebeb5ebbc5eb8e5eb605e,
        0xb325eb045ead65eaa85ea7b5ea4d5ea205e9f25e9c55e9985e96b5e93e5e9115,
        0xe8e55e8b85e88c5e85f5e8335e8075e7db5e7af5e7835e7575e72c5e7005e6d5,
        0x5e6aa5e67e5e6535e6285e5fd5e5d35e5a85e57d5e5535e5285e4fe5e4d45e4a,
        0xa5e4805e4565e42c5e4025e3d95e3af5e3865e35d5e3335e30a5e2e15e2b85e2,
        0x905e2675e23e5e2165e1ed5e1c55e19d5e1755e14d5e1255e0fd5e0d55e0ae5e,
        0x0865e05f5e0375e0105dfe95dfc25df9b5df745df4d5df265df005ded95deb35,
        0xde8d5de665de405de1a5ddf45ddce5dda95dd835dd5d5dd385dd135dced5dcc8,
        0x5dca35dc7e5dc595dc345dc0f5dbeb5dbc65dba25db7d5db595db355db115dae,
        0xd5dac95daa55da815da5d5da3a5da165d9f35d9d05d9ad5d9895d9665d9435d9,
        0x215d8fe5d8db5d8b85d8965d8745d8515d82f5d80d5d7eb5d7c95d7a75d7855d,
        0x7635d7425d7205d6ff5d6dd5d6bc5d69b5d67a5d6595d6385d6175d5f65d5d55,
        0xd5b55d5945d5745d5545d5335d5135d4f35d4d35d4b35d4935d4735d4545d434,
        0x5d4155d3f55d3d65d3b75d3985d3795d35a5d33b5d31c5d2fd5d2de5d2c05d2a,
        0x15d2835d2655d2465d2285d20a5d1ec5d1ce5d1b05d1935d1755d1575d13a5d1,
        0x1c5d0ff5d0e25d0c55d0a85d08b5d06e5d0515d0345d0175cffb5cfde5cfc25c,
        0xfa55cf895cf6d5cf515cf355cf195cefd5cee15cec65ceaa5ce8e5ce735ce585,
        0xce3c5ce215ce065cdeb5cdd05cdb55cd9a5cd7f5cd655cd4a5cd305cd155ccfb,
        0x5cce15ccc65ccac5cc925cc785cc5f5cc455cc2b5cc115cbf85cbde5cbc55cba,
        0xc5cb925cb795cb605cb475cb2e5cb165cafd5cae45cacc5cab35ca9b5ca825ca,
        0x6a5ca525ca3a5ca225ca0a5c9f25c9da5c9c25c9ab5c9935c97b5c9645c94d5c,
        0x9355c91e5c9075c8f05c8d95c8c25c8ac5c8955c87e5c8685c8515c83b5c8245,
        0xc80e5c7f85c7e25c7cc5c7b65c7a05c78a5c7755c75f5c74a5c7345c71f5c709,
        0x5c6f45c6df5c6ca5c6b55c6a05c68b5c6765c6625c64d5c6395c6245c6105c5f,
        0xb5c5e75c5d35c5bf5c5ab5c5975c5835c56f5c55c5c5485c5355c5215c50e5c4,
        0xfb5c4e75c4d45c4c15c4ae5c49b5c4885c4765c4635c4505c43e5c42c5c4195c,
        0x4075c3f55c3e35c3d15c3bf5c3ad5c39b5c3895c3775c3665c3545c3435c3325,
        0xc3205c30f5c2fe5c2ed5c2dc5c2cb5c2ba5c2aa5c2995c2885c2785c2685c257,
        0x5c2475c2375c2275c2175c2075c1f75c1e75c1d75c1c85c1b85c1a95c1995c18,
        0xa5c17b5c16c5c15d5c14e5c13f5c1305c1215c1125c1045c0f55c0e75c0d85c0,
        0xca5c0bc5c0ae5c0a05c0925c0845c0765c0685c05b5c04d5c03f5c0325c0255c,
        0x0175c00a5bffd5bff05bfe35bfd65bfca5bfbd5bfb05bfa45bf975bf8b5bf7e5,
        0xbf725bf665bf5a5bf4e5bf425bf365bf2b5bf1f5bf135bf085befc5bef15bee6,
        0x5bedb5bed05bec55beba5beaf5bea45be995be8f5be845be7a5be6f5be655be5,
        0xb5be515be475be3d5be335be295be1f5be165be0c5be035bdf95bdf05bde75bd,
        0xde5bdd55bdcc5bdc35bdba5bdb15bda95bda05bd985bd8f5bd875bd7f5bd775b,
        0xd6f5bd675bd5f5bd575bd4f5bd485bd405bd395bd315bd2a5bd235bd1c5bd155,
        0xbd0e5bd075bd005bcf95bcf35bcec5bce65bcdf5bcd95bcd35bccd5bcc75bcc1,
        0x5bcbb5bcb55bcb05bcaa5bca55bc9f5bc9a5bc955bc8f5bc8a5bc855bc815bc7,
        0xc5bc775bc735bc6e5bc6a5bc655bc615bc5d5bc595bc555bc515bc4d5bc495bc,
        0x465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc245bc215b,
        0xc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0f5bc0d5bc0b5bc0a5bc095,
        0xbc075bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 126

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
        checkHeight grid (reachTick 79 126) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 126 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 126 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 126 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 126 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 126 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P126
