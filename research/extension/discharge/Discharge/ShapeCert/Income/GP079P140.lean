import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P140

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006affd6aff36afe36afcd6afb06af8e6af646af356af006aec56ae856ae3,
        0xe6adf26ada16ad4a6acee6ac8d6ac276abbc6ab4d6aad96aa616a9e56a9646a8,
        0xe06a8586a7cc6a73e6a6ab6a6166a57e6a4e36a4456a3a56a3026a25d6a1b66a,
        0x10d6a06269fb569f0669e5669da569cf269c3e69b8969ad369a1c69964698ab6,
        0x97f1697376967c695c169505694496938d692d169214691576909a68fdd68f21,
        0x68e6468da768cea68c2e68b7268ab6689fb6893f68884687ca68710686566859,
        0xd684e46842b68373682bc682056814f6809a67fe467f3067e7c67dc967d1667c,
        0x6467bb367b0267a52679a2678f46784667798676ec6764067594674ea6744067,
        0x397672ee672466719f670f96705366fae66f0a66e6666dc366d2166c8066bdf6,
        0x6b3f66a9f66a0166963668c6668296678d666f266657665bd665246648c663f4,
        0x6635d662c6662306619b661076607365fe065f4d65ebb65e2a65d9965d0a65c7,
        0xa65beb65b5d65ad065a43659b76592b658a0658166578c657036567a655f2655,
        0x6a654e46545d653d765352652ce6524a651c665143650c16503f64fbe64f3d64,
        0xebd64e3d64dbe64d3f64cc164c4464bc764b4a64ace64a52649d76495d648e36,
        0x4869647f0647786470064688646116459a64524644af64439643c564350642dc,
        0x64269641f66418464111640a06402f63fbe63f4e63ede63e6e63dff63d9163d2,
        0x363cb563c4763bda63b6e63b0263a9663a2b639c063955638eb6388163818637,
        0xaf63747636de636766360f635a863541634db634756340f633aa63345632e163,
        0x27c63219631b563152630ef6308d6302b62fc962f6862f0762ea662e4662de66,
        0x2d8662d2662cc762c6962c0a62bac62b4e62af162a9462a37629da6297e62922,
        0x628c66286b62810627b56275b62701626a76264e625f46259b62543624ea6249,
        0x26243b623e36238c62335622de6228862232621dc6218662131620dc62087620,
        0x3361fdf61f8b61f3761ee361e9061e3d61deb61d9861d4661cf461ca361c5161,
        0xc0061baf61b5e61b0e61abe61a6e61a1e619cf6198061931618e261893618456,
        0x17f7617a96175c6170f616c16167561628615dc6158f61543614f8614ac61461,
        0x61416613cb6138061336612ec612a2612586120e611c56117c61133610ea610a,
        0x2610596101160fc960f8260f3a60ef360eac60e6560e1e60dd860d9160d4b60d,
        0x0560cc060c7a60c3560bf060bab60b6660b2260add60a9960a5560a11609ce60,
        0x98a6094760904608c16087e6083c607fa607b76077560734606f2606b16066f6,
        0x062e605ed605ad6056c6052c604ec604ac6046c6042c603ed603ad6036e6032f,
        0x602f0602b26027360235601f7601b96017b6013d60100600c260085600486000,
        0xb5ffce5ff925ff555ff195fedd5fea15fe655fe2a5fdee5fdb35fd785fd3d5fd,
        0x025fcc75fc8d5fc535fc185fbde5fba45fb6b5fb315faf75fabe5fa855fa4c5f,
        0xa135f9da5f9a25f9695f9315f8f95f8c15f8895f8515f8195f7e25f7ab5f7745,
        0xf73c5f7065f6cf5f6985f6625f62b5f5f55f5bf5f5895f5535f51e5f4e85f4b3,
        0x5f47e5f4495f4145f3df5f3aa5f3755f3415f30d5f2d85f2a45f2715f23d5f20,
        0x95f1d65f1a25f16f5f13c5f1095f0d65f0a35f0705f03e5f00c5efd95efa75ef,
        0x755ef435ef115eee05eeae5ee7d5ee4c5ee1b5edea5edb95ed885ed575ed275e,
        0xcf65ecc65ec965ec665ec365ec065ebd65eba75eb775eb485eb195eaea5eabb5,
        0xea8c5ea5d5ea2f5ea005e9d25e9a35e9755e9475e9195e8eb5e8be5e8905e863,
        0x5e8355e8085e7db5e7ae5e7815e7545e7275e6fb5e6ce5e6a25e6765e6495e61,
        0xd5e5f15e5c65e59a5e56e5e5435e5185e4ec5e4c15e4965e46b5e4405e4155e3,
        0xeb5e3c05e3965e36c5e3415e3175e2ed5e2c35e29a5e2705e2465e21d5e1f45e,
        0x1ca5e1a15e1785e14f5e1265e0fe5e0d55e0ac5e0845e05c5e0335e00b5dfe35,
        0xdfbb5df935df6c5df445df1d5def55dece5dea75de805de585de325de0b5dde4,
        0x5ddbd5dd975dd705dd4a5dd245dcfe5dcd85dcb25dc8c5dc665dc405dc1b5dbf,
        0x55dbd05dbab5db865db615db3c5db175daf25dacd5daa95da845da605da3b5da,
        0x175d9f35d9cf5d9ab5d9875d9645d9405d91c5d8f95d8d55d8b25d88f5d86c5d,
        0x8495d8265d8035d7e05d7be5d79b5d7795d7575d7345d7125d6f05d6ce5d6ac5,
        0xd68a5d6695d6475d6255d6045d5e35d5c15d5a05d57f5d55e5d53d5d51c5d4fc,
        0x5d4db5d4ba5d49a5d47a5d4595d4395d4195d3f95d3d95d3b95d39a5d37a5d35,
        0xa5d33b5d31b5d2fc5d2dd5d2be5d29f5d2805d2615d2425d2235d2055d1e65d1,
        0xc85d1a95d18b5d16d5d14f5d1315d1135d0f55d0d75d0ba5d09c5d07f5d0615d,
        0x0445d0275d0095cfec5cfcf5cfb35cf965cf795cf5c5cf405cf235cf075ceeb5,
        0xcece5ceb25ce965ce7a5ce5e5ce435ce275ce0b5cdf05cdd45cdb95cd9e5cd82,
        0x5cd675cd4c5cd315cd165ccfc5cce15ccc65ccac5cc915cc775cc5d5cc425cc2,
        0x85cc0e5cbf45cbda5cbc15cba75cb8d5cb745cb5a5cb415cb275cb0e5caf55ca,
        0xdc5cac35caaa5ca915ca795ca605ca475ca2f5ca175c9fe5c9e65c9ce5c9b65c,
        0x99e5c9865c96e5c9565c93f5c9275c9105c8f85c8e15c8c95c8b25c89b5c8845,
        0xc86d5c8565c8405c8295c8125c7fc5c7e55c7cf5c7b95c7a25c78c5c7765c760,
        0x5c74a5c7355c71f5c7095c6f45c6de5c6c95c6b45c69e5c6895c6745c65f5c64,
        0xa5c6355c6215c60c5c5f75c5e35c5ce5c5ba5c5a65c5915c57d5c5695c5555c5,
        0x425c52e5c51a5c5065c4f35c4df5c4cc5c4b95c4a55c4925c47f5c46c5c4595c,
        0x4465c4345c4215c40e5c3fc5c3ea5c3d75c3c55c3b35c3a15c38f5c37d5c36b5,
        0xc3595c3475c3365c3245c3135c3015c2f05c2df5c2ce5c2bd5c2ac5c29b5c28a,
        0x5c2795c2695c2585c2475c2375c2275c2165c2065c1f65c1e65c1d65c1c65c1b,
        0x75c1a75c1975c1885c1785c1695c15a5c14b5c13b5c12c5c11d5c10f5c1005c0,
        0xf15c0e25c0d45c0c55c0b75c0a95c09a5c08c5c07e5c0705c0625c0555c0475c,
        0x0395c02c5c01e5c0115c0035bff65bfe95bfdc5bfcf5bfc25bfb55bfa85bf9c5,
        0xbf8f5bf835bf765bf6a5bf5e5bf515bf455bf395bf2d5bf225bf165bf0a5befe,
        0x5bef35bee85bedc5bed15bec65bebb5beb05bea55be9a5be8f5be845be7a5be6,
        0xf5be655be5b5be505be465be3c5be325be285be1e5be155be0b5be015bdf85bd,
        0xee5bde55bddc5bdd35bdca5bdc15bdb85bdaf5bda65bd9e5bd955bd8d5bd845b,
        0xd7c5bd745bd6c5bd645bd5c5bd545bd4c5bd445bd3d5bd355bd2e5bd265bd1f5,
        0xbd185bd115bd0a5bd035bcfc5bcf55bcef5bce85bce25bcdb5bcd55bccf5bcc9,
        0x5bcc35bcbd5bcb75bcb15bcab5bca65bca05bc9b5bc965bc905bc8b5bc865bc8,
        0x15bc7d5bc785bc735bc6e5bc6a5bc665bc615bc5d5bc595bc555bc515bc4d5bc,
        0x495bc465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc235b,
        0xc215bc1e5bc1c5bc1a5bc185bc155bc135bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6affe6aff86afeb6afd86afbe6af9f6af796af4d6af1b6aee36aea56ae616ae1,
        0x86adca6ad756ad1c6acbd6ac5a6abf16ab846ab136aa9d6aa236a9a46a9226a8,
        0x9c6a8126a7856a6f46a6606a5ca6a5306a4946a3f56a3536a2af6a2096a1616a,
        0x0b76a00b69f5d69eae69dfd69d4b69c9869be369b2e69a77699bf699076984e6,
        0x9794696d96961e69563694a7693eb6932e69272691b5690f86903c68f7f68ec2,
        0x68e0568d4868c8c68bd068b1468a586899c688e1688276876c686b2685f96854,
        0x068487683cf6831768260681aa680f46803f67f8a67ed667e2267d6f67cbd67c,
        0x0b67b5a67aaa679fa6794b6789c677ef6774267695675ea6753f67494673eb67,
        0x3426729a671f26714c670a66700066f5c66eb866e1466d7266cd066c2f66b8f6,
        0x6aef66a50669b26691466877667db6673f666a46660a66571664d866440663a8,
        0x663116627b661e666151660bd6602965f9665f0465e7365de265d5165cc265c3,
        0x365ba465b1665a89659fd65971658e56585b657d165747656be65636655ae655,
        0x27654a06541a65395653106528b6520865185651026508064ffe64f7d64efd64,
        0xe7d64dfd64d7e64d0064c8264c0564b8864b0c64a9064a156499a64920648a66,
        0x482d647b46473c646c46464c645d66455f644e964474643ff6438a64316642a3,
        0x6422f641bd6414a640d96406763ff663f8663f1663ea663e3763dc863d5a63ce,
        0xc63c7e63c1163ba463b3863acc63a60639f56398a63920638b66384d637e3637,
        0x7b63712636aa63643635db635746350e634a863442633dd6337863313632ae63,
        0x24b631e76318463121630be6305c62ffa62f9862f3762ed662e7662e1562db66,
        0x2d5662cf762c9862c3962bdb62b7d62b1f62ac262a6562a08629ac62950628f4,
        0x628996283e627e3627886272e626d46267a62621625c86256f62517624be6246,
        0x66240f623b7623606230a622b36225d62207621b16215c62107620b26205d620,
        0x0961fb561f6161f0d61eba61e6761e1461dc161d6f61d1d61ccb61c7a61c2961,
        0xbd861b8761b3661ae661a9661a46619f7619a76195861909618bb6186c6181e6,
        0x17d06178361735616e86169b6164e61602615b5615696151d614d2614866143b,
        0x613f0613a66135b61311612c76127d61233611ea611a0611576110e610c66107,
        0xd6103560fed60fa560f5e60f1660ecf60e8860e4160dfb60db460d6e60d2860c,
        0xe260c9d60c5760c1260bcd60b8860b4460aff60abb60a7760a33609ef609ac60,
        0x96960925608e2608a06085d6081b607d8607966075560713606d1606906064f6,
        0x060e605cd6058c6054c6050c604cc6048c6044c6040c603cd6038e6034f60310,
        0x602d1602926025460216601d86019a6015c6011e600e1600a4600666002a5ffe,
        0xd5ffb05ff745ff375fefb5febf5fe835fe485fe0c5fdd15fd965fd5a5fd205fc,
        0xe55fcaa5fc705fc355fbfb5fbc15fb875fb4e5fb145fadb5faa15fa685fa2f5f,
        0x9f75f9be5f9855f94d5f9155f8dd5f8a55f86d5f8355f7fe5f7c65f78f5f7585,
        0xf7215f6ea5f6b45f67d5f6475f6105f5da5f5a45f56e5f5395f5035f4ce5f498,
        0x5f4635f42e5f3f95f3c45f3905f35b5f3275f2f35f2be5f28a5f2575f2235f1e,
        0xf5f1bc5f1885f1555f1225f0ef5f0bc5f08a5f0575f0255eff25efc05ef8e5ef,
        0x5c5ef2a5eef95eec75ee965ee645ee335ee025edd15eda05ed705ed3f5ed0e5e,
        0xcde5ecae5ec7e5ec4e5ec1e5ebee5ebbf5eb8f5eb605eb305eb015ead25eaa35,
        0xea745ea465ea175e9e95e9ba5e98c5e95e5e9305e9025e8d45e8a75e8795e84c,
        0x5e81f5e7f15e7c45e7975e76a5e73e5e7115e6e45e6b85e68c5e6605e6335e60,
        0x75e5dc5e5b05e5845e5595e52d5e5025e4d75e4ac5e4815e4565e42b5e4005e3,
        0xd65e3ab5e3815e3575e32c5e3025e2d85e2af5e2855e25b5e2325e2085e1df5e,
        0x1b65e18d5e1645e13b5e1125e0e95e0c15e0985e0705e0485e01f5dff75dfcf5,
        0xdfa75df805df585df305df095dee25deba5de935de6c5de455de1e5ddf75ddd1,
        0x5ddaa5dd845dd5d5dd375dd115dceb5dcc55dc9f5dc795dc535dc2e5dc085dbe,
        0x35dbbd5db985db735db4e5db295db045dae05dabb5da965da725da4e5da295da,
        0x055d9e15d9bd5d9995d9755d9525d92e5d90b5d8e75d8c45d8a15d87d5d85a5d,
        0x8375d8155d7f25d7cf5d7ad5d78a5d7685d7455d7235d7015d6df5d6bd5d69b5,
        0xd6795d6585d6365d6155d5f35d5d25d5b15d5905d56f5d54e5d52d5d50c5d4eb,
        0x5d4cb5d4aa5d48a5d4695d4495d4295d4095d3e95d3c95d3a95d38a5d36a5d34,
        0xb5d32b5d30c5d2ec5d2cd5d2ae5d28f5d2705d2515d2335d2145d1f55d1d75d1,
        0xb95d19a5d17c5d15e5d1405d1225d1045d0e65d0c85d0ab5d08d5d0705d0535d,
        0x0355d0185cffb5cfde5cfc15cfa45cf875cf6b5cf4e5cf325cf155cef95cedd5,
        0xcec05cea45ce885ce6c5ce505ce355ce195cdfd5cde25cdc75cdab5cd905cd75,
        0x5cd5a5cd3f5cd245cd095ccee5ccd45ccb95cc9e5cc845cc6a5cc4f5cc355cc1,
        0xb5cc015cbe75cbcd5cbb45cb9a5cb805cb675cb4d5cb345cb1b5cb025cae95ca,
        0xd05cab75ca9e5ca855ca6c5ca545ca3b5ca235ca0a5c9f25c9da5c9c25c9aa5c,
        0x9925c97a5c9625c94a5c9335c91b5c9045c8ec5c8d55c8be5c8a75c8905c8795,
        0xc8625c84b5c8345c81e5c8075c7f15c7da5c7c45c7ae5c7975c7815c76b5c755,
        0x5c7405c72a5c7145c6fe5c6e95c6d45c6be5c6a95c6945c67f5c66a5c6555c64,
        0x05c62b5c6165c6025c5ed5c5d95c5c45c5b05c59c5c5875c5735c55f5c54b5c5,
        0x385c5245c5105c4fd5c4e95c4d65c4c25c4af5c49c5c4895c4765c4635c4505c,
        0x43d5c42a5c4185c4055c3f35c3e05c3ce5c3bc5c3aa5c3985c3865c3745c3625,
        0xc3505c33f5c32d5c31b5c30a5c2f95c2e75c2d65c2c55c2b45c2a35c2925c282,
        0x5c2715c2605c2505c23f5c22f5c21f5c20e5c1fe5c1ee5c1de5c1ce5c1bf5c1a,
        0xf5c19f5c1905c1805c1715c1615c1525c1435c1345c1255c1165c1075c0f85c0,
        0xea5c0db5c0cd5c0be5c0b05c0a25c0935c0855c0775c0695c05b5c04e5c0405c,
        0x0325c0255c0175c00a5bffd5bff05bfe25bfd55bfc85bfbc5bfaf5bfa25bf955,
        0xbf895bf7c5bf705bf645bf575bf4b5bf3f5bf335bf275bf1c5bf105bf045bef9,
        0x5beed5bee25bed75becb5bec05beb55beaa5be9f5be955be8a5be7f5be755be6,
        0xa5be605be555be4b5be415be375be2d5be235be195be105be065bdfd5bdf35bd,
        0xea5bde05bdd75bdce5bdc55bdbc5bdb35bdab5bda25bd995bd915bd885bd805b,
        0xd785bd705bd685bd605bd585bd505bd485bd405bd395bd315bd2a5bd235bd1b5,
        0xbd145bd0d5bd065bcff5bcf95bcf25bceb5bce55bcde5bcd85bcd25bccc5bcc6,
        0x5bcc05bcba5bcb45bcae5bca95bca35bc9e5bc985bc935bc8e5bc895bc845bc7,
        0xf5bc7a5bc755bc715bc6c5bc685bc635bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x475bc445bc405bc3d5bc3a5bc365bc335bc305bc2d5bc2a5bc275bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc145bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc065bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 140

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
        checkHeight grid (reachTick 79 140) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 140 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 140 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 140 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 140 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 140 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P140
