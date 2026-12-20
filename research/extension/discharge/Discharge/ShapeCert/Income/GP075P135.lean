import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P135

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000069bfd69bf669be869bd669bbf69ba269b8169b5a69b2f69afe69ac969a8,
        0xf69a5069a0d699c56997969928698d46987b6981e697bd69759696f069684696,
        0x15695a26952c694b369437693b869336692b26922a691a1691146908668ff668,
        0xf6368ecf68e3868da068d0668c6a68bcd68b2f68a8f689ee6894b688a8688036,
        0x875e686b76861068568684c0684166836c682c2682176816c680c06801467f68,
        0x67ebb67e0e67d6167cb467c0767b5a67aad67a0067953678a6677f96774c6769,
        0xf675f3675476749b673ef6734467299671ee671446709a66ff066f4766e9e66d,
        0xf566d4d66ca666bfe66b5866ab166a0b66966668c16681d66779666d66663366,
        0x591664ef6644e663ad6630d6626e661cf661306609265ff565f5865ebc65e216,
        0x5d8665ceb65c5165bb865b1f65a87659ef65958658c26582c65796657026566e,
        0x655da65547654b465423653916530065270651e165151650c36503564fa864f1,
        0xb64e8e64e0364d7764ced64c6364bd964b5064ac764a3f649b864931648ab648,
        0x256479f6471b64696646136458f6450c6448a644086438764306642866420664,
        0x187641086408a6400c63f8f63f1263e9663e1a63d9e63d2363ca963c2f63bb56,
        0x3b3c63ac463a4b639d46395c638e66386f637f9637846370f6369a63626635b2,
        0x6353f634cc63459633e763375633046329363223631b363143630d46306562ff,
        0x662f8862f1b62ead62e4062dd462d6862cfc62c9162c2662bbb62b5162ae762a,
        0x7e62a15629ac62943628db628746280c627a56273f626d9626736260d625a862,
        0x543624de6247a62416623b362350622ed6228a62228621c66216562103620a36,
        0x204261fe261f8261f2261ec361e6461e0561da761d4961ceb61c8d61c3061bd3,
        0x61b7761b1a61abe61a6361a07619ac61951618f76189c61842617e96178f6173,
        0x6616dd616856162c615d46157c61525614ce6147761420613ca613746131e612,
        0xc8612736121d611c96117461120610cc610786102460fd160f7e60f2b60ed860,
        0xe8660e3460de260d9060d3f60cee60c9d60c4c60bfc60bab60b5c60b0c60abc6,
        0x0a6d60a1e609cf6098160932608e46089660848607fb607ae6076160714606c7,
        0x6067b6062f605e3605976054c60500604b56046a60420603d56038b60341602f,
        0x7602ae602646021b601d26018960141600f8600b060068600205ffd85ff915ff,
        0x4a5ff035febc5fe755fe2f5fde95fda35fd5d5fd175fcd15fc8c5fc475fc025f,
        0xbbd5fb795fb345faf05faac5fa685fa255f9e15f99e5f95b5f9185f8d55f8925,
        0xf8505f80e5f7cc5f78a5f7485f7075f6c55f6845f6435f6025f5c15f5815f540,
        0x5f5005f4c05f4805f4415f4015f3c25f3835f3445f3055f2c65f2885f2495f20,
        0xb5f1cd5f18f5f1515f1145f0d65f0995f05c5f01f5efe25efa55ef695ef2d5ee,
        0xf05eeb45ee795ee3d5ee015edc65ed8b5ed4f5ed145ecda5ec9f5ec645ec2a5e,
        0xbf05ebb65eb7c5eb425eb085eacf5ea965ea5c5ea235e9ea5e9b15e9795e9405,
        0xe9085e8d05e8985e8605e8285e7f05e7b95e7815e74a5e7135e6dc5e6a55e66f,
        0x5e6385e6025e5cb5e5955e55f5e5295e4f35e4be5e4885e4535e41e5e3e95e3b,
        0x45e37f5e34a5e3155e2e15e2ad5e2795e2445e2115e1dd5e1a95e1765e1425e1,
        0x0f5e0dc5e0a95e0765e0435e0105dfde5dfab5df795df475df155dee35deb15d,
        0xe7f5de4e5de1c5ddeb5ddba5dd895dd585dd275dcf65dcc65dc955dc655dc355,
        0xdc045dbd45dba55db755db455db165dae65dab75da885da595da2a5d9fb5d9cc,
        0x5d99d5d96f5d9415d9125d8e45d8b65d8885d85a5d82d5d7ff5d7d25d7a45d77,
        0x75d74a5d71d5d6f05d6c35d6965d66a5d63d5d6115d5e55d5b85d58c5d5605d5,
        0x355d5095d4dd5d4b25d4865d45b5d4305d4055d3da5d3af5d3845d35a5d32f5d,
        0x3055d2da5d2b05d2865d25c5d2325d2085d1de5d1b55d18b5d1625d1395d10f5,
        0xd0e65d0bd5d0945d06c5d0435d01a5cff25cfca5cfa15cf795cf515cf295cf01,
        0x5ced95ceb25ce8a5ce635ce3b5ce145cded5cdc65cd9f5cd785cd515cd2b5cd0,
        0x45ccde5ccb75cc915cc6b5cc455cc1f5cbf95cbd35cbad5cb885cb625cb3d5cb,
        0x175caf25cacd5caa85ca835ca5e5ca3a5ca155c9f05c9cc5c9a85c9835c95f5c,
        0x93b5c9175c8f35c8cf5c8ac5c8885c8655c8415c81e5c7fb5c7d85c7b45c7925,
        0xc76f5c74c5c7295c7075c6e45c6c25c69f5c67d5c65b5c6395c6175c5f55c5d4,
        0x5c5b25c5905c56f5c54e5c52c5c50b5c4ea5c4c95c4a85c4875c4665c4465c42,
        0x55c4055c3e45c3c45c3a45c3845c3645c3445c3245c3045c2e45c2c55c2a55c2,
        0x865c2675c2475c2285c2095c1ea5c1cb5c1ac5c18e5c16f5c1515c1325c1145c,
        0x0f65c0d75c0b95c09b5c07d5c0605c0425c0245c0075bfe95bfcc5bfae5bf915,
        0xbf745bf575bf3a5bf1d5bf005bee45bec75beaa5be8e5be725be555be395be1d,
        0x5be015bde55bdc95bdae5bd925bd765bd5b5bd3f5bd245bd095bcee5bcd35bcb,
        0x85bc9d5bc825bc675bc4c5bc325bc175bbfd5bbe35bbc85bbae5bb945bb7a5bb,
        0x605bb475bb2d5bb135bafa5bae05bac75baae5ba945ba7b5ba625ba495ba305b,
        0xa175b9ff5b9e65b9ce5b9b55b99d5b9845b96c5b9545b93c5b9245b90c5b8f45,
        0xb8dd5b8c55b8ae5b8965b87f5b8675b8505b8395b8225b80b5b7f45b7dd5b7c7,
        0x5b7b05b79a5b7835b76d5b7565b7405b72a5b7145b6fe5b6e85b6d25b6bd5b6a,
        0x75b6915b67c5b6675b6515b63c5b6275b6125b5fd5b5e85b5d35b5be5b5aa5b5,
        0x955b5815b56c5b5585b5445b5305b51c5b5085b4f45b4e05b4cc5b4b95b4a55b,
        0x4925b47e5b46b5b4585b4455b4315b41e5b40c5b3f95b3e65b3d35b3c15b3ae5,
        0xb39c5b38a5b3775b3655b3535b3415b32f5b31d5b30c5b2fa5b2e85b2d75b2c6,
        0x5b2b45b2a35b2925b2815b2705b25f5b24e5b23d5b22d5b21c5b20c5b1fb5b1e,
        0xb5b1db5b1ca5b1ba5b1aa5b19b5b18b5b17b5b16b5b15c5b14c5b13d5b12e5b1,
        0x1e5b10f5b1005b0f15b0e25b0d35b0c55b0b65b0a75b0995b08b5b07c5b06e5b,
        0x0605b0525b0445b0365b0285b01b5b00d5afff5aff25afe45afd75afca5afbd5,
        0xafb05afa35af965af895af7d5af705af635af575af4b5af3e5af325af265af1a,
        0x5af0e5af025aef75aeeb5aedf5aed45aec85aebd5aeb25aea75ae9c5ae915ae8,
        0x65ae7b5ae705ae665ae5b5ae515ae465ae3c5ae325ae285ae1e5ae145ae0a5ae,
        0x005adf75aded5ade45adda5add15adc85adbf5adb55adad5ada45ad9b5ad925a,
        0xd8a5ad815ad795ad705ad685ad605ad585ad505ad485ad405ad395ad315ad295,
        0xad225ad1b5ad135ad0c5ad055acfe5acf75acf15acea5ace35acdd5acd65acd0,
        0x5acca5acc45acbe5acb85acb25acac5aca65aca15ac9b5ac965ac905ac8b5ac8,
        0x65ac815ac7c5ac775ac725ac6e5ac695ac655ac605ac5c5ac585ac545ac505ac,
        0x4c5ac485ac445ac415ac3d5ac3a5ac375ac335ac305ac2d5ac2a5ac275ac255a,
        0xc225ac1f5ac1d5ac1b5ac185ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5,
        0xac095ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x69bff69bf969bef69bdf69bca69bb069b9169b6d69b4469b1669ae369aac69a7,
        0x069a2f699e96999f69950698fe698a76984c697ed6978b69724696ba6964d695,
        0xdc69567694f069475693f769377692f46926e691e56915a690cd6903e68fac68,
        0xf1968e8368dec68d5368cb868c1c68b7e68ade68a3e6899c688f968855687b06,
        0x870a68664685bc685146846b683c1683176826c681c1681166806a67fbd67f11,
        0x67e6467db767d0a67c5d67bb067b0367a56679a9678fc6784f677a2676f56764,
        0x96759d674f16744567399672ee6724367199670ee6704566f9b66ef266e4966d,
        0xa166cf966c5266bab66b0466a5e669b9669146686f667cb6672766684665e266,
        0x5406649e663fe6635d662bd6621e6617f660e16604465fa765f0a65e6e65dd36,
        0x5d3865c9e65c0465b6b65ad365a3b659a46590d65877657e16574c656b765624,
        0x65590654fe6546b653da65349652b865228651996510a6507c64fee64f6164ed,
        0x464e4864dbd64d3264ca764c1e64b9464b0b64a83649fc64974648ee64868647,
        0xe26475d646d864654645d16454e644cb64449643c864347642c664246641c764,
        0x148640c96404b63fce63f5063ed463e5863ddc63d6163ce663c6c63bf263b796,
        0x3b0063a8763a0f6399863921638aa63834637be63749636d463660635ec63578,
        0x635056349263420633ae6333c632cb6325b631ea6317b6310b6309c6302d62fb,
        0xf62f5162ee462e7762e0a62d9e62d3262cc662c5b62bf062b8662b1c62ab262a,
        0x49629e0629776290f628a762840627d9627726270c626a662640625da6257562,
        0x511624ac62448623e5623816231e622bb62259621f76219562134620d3620726,
        0x201261fb261f5261ef261e9361e3461dd661d7761d1a61cbc61c5f61c0261ba5,
        0x61b4861aec61a9061a35619d96197e61924618c96186f61815617bc617636170,
        0xa616b16165861600615a861551614f9614a26144b613f56139f61348612f3612,
        0x9d61248611f36119e6114a610f5610a26104e60ffa60fa760f5460f0160eaf60,
        0xe5d60e0b60db960d6760d1660cc560c7460c2460bd460b8360b3460ae460a956,
        0x0a45609f7609a8609596090b608bd6086f60822607d4607876073a606ee606a1,
        0x6065560609605bd6057160526604db6049060445603fb603b0603666031c602d,
        0x26028960240601f6601ae601656011c600d46008c600445fffc5ffb55ff6d5ff,
        0x265fedf5fe995fe525fe0c5fdc65fd805fd3a5fcf45fcaf5fc6a5fc255fbe05f,
        0xb9b5fb565fb125face5fa8a5fa465fa035f9bf5f97c5f9395f8f65f8b45f8715,
        0xf82f5f7ed5f7ab5f7695f7275f6e65f6a55f6635f6225f5e25f5a15f5615f520,
        0x5f4e05f4a05f4615f4215f3e25f3a25f3635f3245f2e55f2a75f2685f22a5f1e,
        0xc5f1ae5f1705f1325f0f55f0b85f07a5f03d5f0005efc45ef875ef4b5ef0f5ee,
        0xd25ee965ee5b5ee1f5ede45eda85ed6d5ed325ecf75ecbc5ec825ec475ec0d5e,
        0xbd35eb995eb5f5eb255eaec5eab25ea795ea405ea075e9ce5e9955e95d5e9245,
        0xe8ec5e8b45e87c5e8445e80c5e7d55e79d5e7665e72f5e6f85e6c15e68a5e653,
        0x5e61d5e5e65e5b05e57a5e5445e50e5e4d95e4a35e46e5e4385e4035e3ce5e39,
        0x95e3645e3305e2fb5e2c75e2935e25e5e22a5e1f75e1c35e18f5e15c5e1285e0,
        0xf55e0c25e08f5e05c5e02a5dff75dfc45df925df605df2e5defc5deca5de985d,
        0xe675de355de045ddd25dda15dd705dd3f5dd0f5dcde5dcad5dc7d5dc4d5dc1c5,
        0xdbec5dbbc5db8d5db5d5db2d5dafe5dace5da9f5da705da415da125d9e35d9b5,
        0x5d9865d9585d9295d8fb5d8cd5d89f5d8715d8435d8165d7e85d7bb5d78e5d76,
        0x05d7335d7065d6d95d6ad5d6805d6535d6275d5fb5d5ce5d5a25d5765d54b5d5,
        0x1f5d4f35d4c85d49c5d4715d4455d41a5d3ef5d3c45d39a5d36f5d3445d31a5d,
        0x2ef5d2c55d29b5d2715d2475d21d5d1f35d1ca5d1a05d1775d14d5d1245d0fb5,
        0xd0d25d0a95d0805d0575d02f5d0065cfde5cfb55cf8d5cf655cf3d5cf155ceed,
        0x5cec65ce9e5ce765ce4f5ce285ce015cdd95cdb25cd8b5cd655cd3e5cd175ccf,
        0x15ccca5cca45cc7e5cc585cc325cc0c5cbe65cbc05cb9a5cb755cb4f5cb2a5cb,
        0x055cae05cabb5ca965ca715ca4c5ca275ca035c9de5c9ba5c9955c9715c94d5c,
        0x9295c9055c8e15c8be5c89a5c8765c8535c8305c80c5c7e95c7c65c7a35c7805,
        0xc75d5c73b5c7185c6f55c6d35c6b15c68e5c66c5c64a5c6285c6065c5e45c5c3,
        0x5c5a15c5805c55e5c53d5c51c5c4fa5c4d95c4b85c4985c4775c4565c4355c41,
        0x55c3f45c3d45c3b45c3945c3745c3545c3345c3145c2f45c2d55c2b55c2965c2,
        0x765c2575c2385c2195c1fa5c1db5c1bc5c19d5c17e5c1605c1415c1235c1055c,
        0x0e65c0c85c0aa5c08c5c06e5c0515c0335c0155bff85bfda5bfbd5bfa05bf835,
        0xbf655bf485bf2c5bf0f5bef25bed55beb95be9c5be805be645be475be2b5be0f,
        0x5bdf35bdd75bdbb5bda05bd845bd695bd4d5bd325bd165bcfb5bce05bcc55bca,
        0xa5bc8f5bc745bc5a5bc3f5bc255bc0a5bbf05bbd65bbbb5bba15bb875bb6d5bb,
        0x535bb3a5bb205bb065baed5bad45baba5baa15ba885ba6f5ba565ba3d5ba245b,
        0xa0b5b9f25b9da5b9c15b9a95b9915b9785b9605b9485b9305b9185b9005b8e95,
        0xb8d15b8b95b8a25b88a5b8735b85c5b8455b82e5b8175b8005b7e95b7d25b7bb,
        0x5b7a55b78e5b7785b7625b74b5b7355b71f5b7095b6f35b6dd5b6c75b6b25b69,
        0xc5b6875b6715b65c5b6475b6315b61c5b6075b5f25b5de5b5c95b5b45b5a05b5,
        0x8b5b5775b5625b54e5b53a5b5265b5125b4fe5b4ea5b4d65b4c25b4af5b49b5b,
        0x4885b4755b4615b44e5b43b5b4285b4155b4025b3ef5b3dd5b3ca5b3b85b3a55,
        0xb3935b3805b36e5b35c5b34a5b3385b3265b3155b3035b2f15b2e05b2ce5b2bd,
        0x5b2ac5b29a5b2895b2785b2675b2565b2465b2355b2245b2145b2035b1f35b1e,
        0x35b1d35b1c25b1b25b1a25b1935b1835b1735b1645b1545b1455b1355b1265b1,
        0x175b1085b0f95b0ea5b0db5b0cc5b0bd5b0af5b0a05b0925b0835b0755b0675b,
        0x0595b04b5b03d5b02f5b0215b0145b0065aff95afeb5afde5afd15afc35afb65,
        0xafa95af9c5af905af835af765af6a5af5d5af515af455af385af2c5af205af14,
        0x5af085aefc5aef15aee55aeda5aece5aec35aeb85aeac5aea15ae965ae8b5ae8,
        0x05ae765ae6b5ae605ae565ae4c5ae415ae375ae2d5ae235ae195ae0f5ae055ad,
        0xfb5adf25ade85addf5add65adcc5adc35adba5adb15ada85ad9f5ad975ad8e5a,
        0xd855ad7d5ad755ad6c5ad645ad5c5ad545ad4c5ad445ad3c5ad355ad2d5ad265,
        0xad1e5ad175ad105ad095ad025acfb5acf45aced5ace75ace05acda5acd35accd,
        0x5acc75acc15acbb5acb55acaf5aca95aca35ac9e5ac985ac935ac8e5ac895ac8,
        0x45ac7f5ac7a5ac755ac705ac6c5ac675ac635ac5e5ac5a5ac565ac525ac4e5ac,
        0x4a5ac465ac435ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac265ac235a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 135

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
        checkHeight grid (reachTick 75 135) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 135 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 135 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 135 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P135
