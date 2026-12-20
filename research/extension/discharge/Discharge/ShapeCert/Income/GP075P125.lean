import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P125

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000673ff673fb673f6673ee673e3673d7673c8673b7673a46738f673776735,
        0xe673426732467303672e1672bd672976726e6724467218671e9671b967187671,
        0x536711d670e5670ac670706703366ff466fb466f7266f2e66ee966ea266e5a66,
        0xe1066dc566d7866d2a66cda66c8966c3766be466b8f66b3966ae266a8966a306,
        0x69d56697a6691d668bf6686166801667a06673f666dd6667966615665b16654b,
        0x664e56647e66416663ae66345662db66271662066619a6612f660c26605565fe,
        0x865f7a65f0c65e9d65e2e65dbf65d4f65cdf65c6e65bfe65b8d65b1b65aaa65a,
        0x38659c665954658e26586f657fc6578a65717656a365630655bd6554a654d665,
        0x462653ef6537b653086529465220651ad65139650c56505164fde64f6a64ef76,
        0x4e8364e1064d9c64d2964cb664c4364bd064b5d64aea64a7864a056499364920,
        0x648ae6483c647ca64759646e764676646046459364522644b264441643d16436,
        0x1642f16428164212641a264133640c46405563fe763f7863f0a63e9c63e2f63d,
        0xc163d5463ce763c7a63c0e63ba163b3563aca63a5e639f3639876391d638b263,
        0x847637dd637736370a636a063637635ce63565634fd634956342d633c56335e6,
        0x32f76329063229631c26315c630f6630916302b62fc662f6162efc62e9862e34,
        0x62dd062d6c62d0962ca662c4362be062b7e62b1c62aba62a58629f7629966293,
        0x5628d46287462814627b462754626f56269662637625d86257a6251c624be624,
        0x6062403623a562349622ec6228f62233621d76217c62120620c56206a6200f61,
        0xfb561f5b61f0161ea761e4d61df461d9b61d4261ce961c9161c3961be161b896,
        0x1b3261adb61a8461a2d619d7619806192a618d46187f61829617d46177f6172b,
        0x616d6616826162e615da6158661533614e06148d6143a613e86139561343612f,
        0x1612a06124e611fd611ac6115b6110b610ba6106a6101a60fcb60f7b60f2c60e,
        0xdd60e8e60e3f60df060da260d5460d0660cb860c6b60c1e60bd060b8360b3760,
        0xaea60a9e60a5260a06609ba6096f60923608d86088d60842607f8607ad607636,
        0x0719606cf606866063c605f3605aa6056160518604d0604886043f603f7603b0,
        0x6036860321602d9602926024b60205601be6017860132600ec600a6600606001,
        0xb5ffd55ff905ff4b5ff065fec25fe7d5fe395fdf55fdb15fd6d5fd2a5fce65fc,
        0xa35fc605fc1d5fbda5fb985fb555fb135fad15fa8f5fa4d5fa0b5f9ca5f9895f,
        0x9475f9065f8c65f8855f8445f8045f7c45f7845f7445f7045f6c55f6855f6465,
        0xf6075f5c85f5895f54a5f50c5f4ce5f48f5f4515f4145f3d65f3985f35b5f31d,
        0x5f2e05f2a35f2665f22a5f1ed5f1b15f1745f1385f0fc5f0c05f0855f0495f00,
        0xe5efd35ef975ef5c5ef225eee75eeac5ee725ee385edfe5edc45ed8a5ed505ed,
        0x165ecdd5eca45ec6a5ec315ebf85ebc05eb875eb4f5eb165eade5eaa65ea6e5e,
        0xa365e9fe5e9c75e98f5e9585e9215e8ea5e8b35e87c5e8455e80f5e7d85e7a25,
        0xe76c5e7365e7005e6ca5e6955e65f5e62a5e5f55e5c05e58b5e5565e5215e4ec,
        0x5e4b85e4835e44f5e41b5e3e75e3b35e37f5e34c5e3185e2e55e2b15e27e5e24,
        0xb5e2185e1e65e1b35e1805e14e5e11c5e0e95e0b75e0855e0535e0225dff05df,
        0xbf5df8d5df5c5df2b5defa5dec95de985de675de375de065ddd65dda65dd765d,
        0xd465dd165dce65dcb65dc875dc575dc285dbf95dbc95db9a5db6c5db3d5db0e5,
        0xdae05dab15da835da555da265d9f85d9cb5d99d5d96f5d9415d9145d8e75d8b9,
        0x5d88c5d85f5d8325d8055d7d95d7ac5d7805d7535d7275d6fb5d6cf5d6a35d67,
        0x75d64b5d61f5d5f45d5c85d59d5d5725d5465d51b5d4f05d4c65d49b5d4705d4,
        0x465d41b5d3f15d3c75d39d5d3735d3495d31f5d2f55d2cb5d2a25d2785d24f5d,
        0x2265d1fd5d1d45d1ab5d1825d1595d1315d1085d0e05d0b75d08f5d0675d03f5,
        0xd0175cfef5cfc75cfa05cf785cf515cf295cf025cedb5ceb45ce8d5ce665ce3f,
        0x5ce185cdf25cdcb5cda55cd7f5cd585cd325cd0c5cce65ccc05cc9b5cc755cc4,
        0xf5cc2a5cc055cbdf5cbba5cb955cb705cb4b5cb265cb025cadd5cab85ca945ca,
        0x705ca4b5ca275ca035c9df5c9bb5c9975c9745c9505c92d5c9095c8e65c8c35c,
        0x89f5c87c5c8595c8365c8145c7f15c7ce5c7ac5c7895c7675c7455c7225c7005,
        0xc6de5c6bc5c69b5c6795c6575c6365c6145c5f35c5d15c5b05c58f5c56e5c54d,
        0x5c52c5c50c5c4eb5c4ca5c4aa5c4895c4695c4495c4295c4095c3e95c3c95c3a,
        0x95c3895c3695c34a5c32a5c30b5c2ec5c2cd5c2ad5c28e5c26f5c2515c2325c2,
        0x135c1f55c1d65c1b85c1995c17b5c15d5c13f5c1215c1035c0e55c0c75c0a95c,
        0x08c5c06e5c0515c0345c0165bff95bfdc5bfbf5bfa25bf855bf695bf4c5bf2f5,
        0xbf135bef65beda5bebe5bea25be865be6a5be4e5be325be165bdfb5bddf5bdc3,
        0x5bda85bd8d5bd715bd565bd3b5bd205bd055bcea5bcd05bcb55bc9a5bc805bc6,
        0x65bc4b5bc315bc175bbfd5bbe35bbc95bbaf5bb955bb7c5bb625bb485bb2f5bb,
        0x165bafc5bae35baca5bab15ba985ba7f5ba665ba4e5ba355ba1d5ba045b9ec5b,
        0x9d35b9bb5b9a35b98b5b9735b95b5b9435b92c5b9145b8fd5b8e55b8ce5b8b65,
        0xb89f5b8885b8715b85a5b8435b82c5b8155b7ff5b7e85b7d25b7bb5b7a55b78f,
        0x5b7795b7625b74c5b7365b7215b70b5b6f55b6e05b6ca5b6b55b69f5b68a5b67,
        0x55b6605b64b5b6365b6215b60c5b5f75b5e25b5ce5b5b95b5a55b5915b57c5b5,
        0x685b5545b5405b52c5b5195b5055b4f15b4dd5b4ca5b4b75b4a35b4905b47d5b,
        0x46a5b4575b4445b4315b41e5b40b5b3f95b3e65b3d45b3c15b3af5b39d5b38b5,
        0xb3795b3675b3555b3435b3315b3205b30e5b2fd5b2eb5b2da5b2c95b2b75b2a6,
        0x5b2955b2845b2745b2635b2525b2425b2315b2215b2105b2005b1f05b1e05b1d,
        0x05b1c05b1b05b1a05b1905b1815b1715b1625b1535b1435b1345b1255b1165b1,
        0x075b0f85b0e95b0db5b0cc5b0bd5b0af5b0a15b0925b0845b0765b0685b05a5b,
        0x04c5b03e5b0315b0235b0155b0085affb5afed5afe05afd35afc65afb95afac5,
        0xaf9f5af925af865af795af6d5af605af545af485af3c5af305af245af185af0c,
        0x5af005aef55aee95aede5aed25aec75aebc5aeb15aea65ae9b5ae905ae855ae7,
        0xb5ae705ae655ae5b5ae515ae465ae3c5ae325ae285ae1e5ae145ae0b5ae015ad,
        0xf75adee5ade45addb5add25adc95adc05adb75adae5ada55ad9c5ad945ad8b5a,
        0xd835ad7a5ad725ad6a5ad625ad5a5ad525ad4a5ad425ad3b5ad335ad2c5ad245,
        0xad1d5ad165ad0f5ad085ad015acfa5acf35acec5ace65acdf5acd95acd35accc,
        0x5acc65acc05acba5acb45acaf5aca95aca35ac9e5ac985ac935ac8e5ac895ac8,
        0x45ac7f5ac7a5ac755ac705ac6c5ac675ac635ac5f5ac5b5ac565ac525ac4e5ac,
        0x4b5ac475ac435ac405ac3c5ac395ac365ac325ac2f5ac2c5ac2a5ac275ac245a,
        0xc215ac1f5ac1d5ac1a5ac185ac165ac145ac125ac105ac0e5ac0d5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x673ff673fd673f9673f2673e9673dd673d0673c0673ae6739a673836736a6735,
        0x06733367314672f2672cf672aa67282672596722e67200671d1671a06716d671,
        0x3867101670c86708e670526701466fd466f9366f5066f0c66ec666e7e66e3566,
        0xdea66d9e66d5166d0266cb266c6066c0d66bb966b6466b0d66ab566a5c66a026,
        0x69a76694b668ee6689066831667d1667706670e666ab66647665e36657e66518,
        0x664b16644a663e26637966310662a66623b661d066164660f86608c6601e65fb,
        0x165f4365ed465e6565df665d8765d1765ca665c3665bc565b5465ae365a71659,
        0xff6598d6591b658a865836657c365750656dd6566a655f665583655106549c65,
        0x429653b565341652ce6525a651e665173650ff6508b6501764fa464f3064ebd6,
        0x4e4964dd664d6364cef64c7c64c0964b9664b2364ab164a3e649cc64959648e7,
        0x64875648036479164720646ae6463d645cc6455b644ea6447964409643996432,
        0x9642b964249641da6416a640fb6408d6401e63faf63f4163ed363e6663df863d,
        0x8b63d1e63cb163c4463bd863b6b63aff63a9463a28639bd63952638e76387d63,
        0x812637a86373e636d56366c636036359a63531634c963461633f9633916332a6,
        0x32c36325c631f66318f63129630c36305e62ff962f9462f2f62eca62e6662e02,
        0x62d9e62d3b62cd762c7462c1162baf62b4d62aeb62a8962a27629c6629656290,
        0x4628a462844627e46278462724626c56266662607625a96254b624ed6248f624,
        0x31623d4623776231a622be6226162205621a96214e620f3620976203d61fe261,
        0xf8861f2d61ed461e7a61e2161dc761d6e61d1661cbd61c6561c0d61bb561b5e6,
        0x1b0661aaf61a5861a02619ab61955618ff618aa61854617ff617aa6175561700,
        0x616ac6165861604615b06155d61509614b66146461411613bf6136c6131a612c,
        0x96127761226611d56118461133610e3610926104260ff260fa360f5360f0460e,
        0xb560e6660e1860dc960d7b60d2d60cdf60c9260c4460bf760baa60b5d60b1060,
        0xac460a7860a2c609e06099460949608fe608b3608686081d607d3607886073e6,
        0x06f4606ab6066160618605ce605866053d604f4604ac604636041b603d46038c,
        0x60344602fd602b66026f60228601e16019b601556010f600c9600836003d5fff,
        0x85ffb35ff6e5ff295fee45fea05fe5b5fe175fdd35fd8f5fd4b5fd085fcc55fc,
        0x815fc3e5fbfc5fbb95fb765fb345faf25fab05fa6e5fa2c5f9eb5f9a95f9685f,
        0x9275f8e65f8a55f8655f8245f7e45f7a45f7645f7245f6e45f6a55f6665f6265,
        0xf5e75f5a95f56a5f52b5f4ed5f4af5f4705f4325f3f55f3b75f3795f33c5f2ff,
        0x5f2c25f2855f2485f20b5f1cf5f1935f1565f11a5f0de5f0a35f0675f02c5eff,
        0x05efb55ef7a5ef3f5ef045eeca5ee8f5ee555ee1b5ede05eda75ed6d5ed335ec,
        0xfa5ecc05ec875ec4e5ec155ebdc5eba35eb6b5eb325eafa5eac25ea8a5ea525e,
        0xa1a5e9e35e9ab5e9745e93c5e9055e8ce5e8975e8615e82a5e7f45e7bd5e7875,
        0xe7515e71b5e6e55e6b05e67a5e6455e60f5e5da5e5a55e5705e53b5e5075e4d2,
        0x5e49e5e4695e4355e4015e3cd5e3995e3655e3325e2fe5e2cb5e2985e2655e23,
        0x25e1ff5e1cc5e19a5e1675e1355e1025e0d05e09e5e06c5e03b5e0095dfd75df,
        0xa65df755df435df125dee15deb05de805de4f5de1e5ddee5ddbe5dd8e5dd5e5d,
        0xd2e5dcfe5dcce5dc9e5dc6f5dc3f5dc105dbe15dbb25db835db545db255daf75,
        0xdac85da9a5da6c5da3e5da0f5d9e15d9b45d9865d9585d92b5d8fd5d8d05d8a3,
        0x5d8765d8495d81c5d7ef5d7c25d7965d7695d73d5d7115d6e55d6b95d68d5d66,
        0x15d6355d6095d5de5d5b35d5875d55c5d5315d5065d4db5d4b05d4865d45b5d4,
        0x305d4065d3dc5d3b25d3885d35e5d3345d30a5d2e05d2b75d28d5d2645d23b5d,
        0x2115d1e85d1bf5d1965d16e5d1455d11c5d0f45d0cb5d0a35d07b5d0535d02b5,
        0xd0035cfdb5cfb35cf8c5cf645cf3d5cf165ceee5cec75cea05ce795ce525ce2c,
        0x5ce055cddf5cdb85cd925cd6b5cd455cd1f5ccf95ccd35ccae5cc885cc625cc3,
        0xd5cc175cbf25cbcd5cba85cb835cb5e5cb395cb145caef5cacb5caa65ca825ca,
        0x5d5ca395ca155c9f15c9cd5c9a95c9865c9625c93e5c91b5c8f75c8d45c8b15c,
        0x88e5c86b5c8485c8255c8025c7e05c7bd5c79a5c7785c7565c7335c7115c6ef5,
        0xc6cd5c6ab5c68a5c6685c6465c6255c6035c5e25c5c15c5a05c57f5c55e5c53d,
        0x5c51c5c4fb5c4db5c4ba5c49a5c4795c4595c4395c4195c3f95c3d95c3b95c39,
        0x95c3795c35a5c33a5c31b5c2fb5c2dc5c2bd5c29e5c27f5c2605c2415c2225c2,
        0x045c1e55c1c75c1a85c18a5c16c5c14e5c1305c1125c0f45c0d65c0b85c09b5c,
        0x07d5c0605c0425c0255c0085bfeb5bfce5bfb15bf945bf775bf5a5bf3e5bf215,
        0xbf055bee85becc5beb05be945be785be5c5be405be245be085bded5bdd15bdb6,
        0x5bd9a5bd7f5bd645bd495bd2e5bd135bcf85bcdd5bcc25bca85bc8d5bc735bc5,
        0x85bc3e5bc245bc0a5bbf05bbd65bbbc5bba25bb885bb6f5bb555bb3c5bb225bb,
        0x095baf05bad75babe5baa55ba8c5ba735ba5a5ba415ba295ba105b9f85b9e05b,
        0x9c75b9af5b9975b97f5b9675b94f5b9385b9205b9085b8f15b8d95b8c25b8ab5,
        0xb8945b87c5b8655b84e5b8385b8215b80a5b7f35b7dd5b7c65b7b05b79a5b784,
        0x5b76d5b7575b7415b72c5b7165b7005b6ea5b6d55b6bf5b6aa5b6955b67f5b66,
        0xa5b6555b6405b62b5b6165b6015b5ed5b5d85b5c45b5af5b59b5b5875b5725b5,
        0x5e5b54a5b5365b5225b50f5b4fb5b4e75b4d45b4c05b4ad5b49a5b4865b4735b,
        0x4605b44d5b43a5b4275b4155b4025b3ef5b3dd5b3cb5b3b85b3a65b3945b3825,
        0xb3705b35e5b34c5b33a5b3285b3175b3055b2f45b2e25b2d15b2c05b2af5b29e,
        0x5b28d5b27c5b26b5b25a5b24a5b2395b2295b2185b2085b1f85b1e85b1d85b1c,
        0x85b1b85b1a85b1985b1895b1795b16a5b15a5b14b5b13c5b12c5b11d5b10e5b0,
        0xff5b0f15b0e25b0d35b0c55b0b65b0a85b0995b08b5b07d5b06f5b0615b0535b,
        0x0455b0375b02a5b01c5b00f5b0015aff45afe75afd95afcc5afbf5afb25afa65,
        0xaf995af8c5af805af735af675af5a5af4e5af425af365af2a5af1e5af125af06,
        0x5aefb5aeef5aee45aed85aecd5aec25aeb65aeab5aea05ae955ae8b5ae805ae7,
        0x55ae6b5ae605ae565ae4b5ae415ae375ae2d5ae235ae195ae0f5ae065adfc5ad,
        0xf35ade95ade05add65adcd5adc45adbb5adb25ada95ada15ad985ad8f5ad875a,
        0xd7f5ad765ad6e5ad665ad5e5ad565ad4e5ad465ad3f5ad375ad2f5ad285ad215,
        0xad195ad125ad0b5ad045acfd5acf65acf05ace95ace35acdc5acd65accf5acc9,
        0x5acc35acbd5acb75acb15acac5aca65aca15ac9b5ac965ac915ac8b5ac865ac8,
        0x15ac7c5ac785ac735ac6e5ac6a5ac655ac615ac5d5ac585ac545ac505ac4d5ac,
        0x495ac455ac415ac3e5ac3b5ac375ac345ac315ac2e5ac2b5ac285ac255ac235a,
        0xc205ac1e5ac1b5ac195ac175ac155ac135ac115ac0f5ac0e5ac0c5ac0a5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 125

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
        checkHeight grid (reachTick 75 125) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 125 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 125 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 125 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P125
