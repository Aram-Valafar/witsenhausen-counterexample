import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P122

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000667ff667fc667f8667f2667ea667e0667d4667c7667b8667a7667946678,
        0x06676a66752667396671e66701666e3666c3666a16667e6665a666336660b665,
        0xe2665b76658b6655d6652d664fc664ca66497664626642c663f4663bb6638166,
        0x34566308662ca6628b6624a66209661c6661826613d660f7660b0660686601e6,
        0x5fd465f8965f3d65ef065ea265e5365e0365db265d6165d0e65cbb65c6765c13,
        0x65bbd65b6765b1165ab965a6165a08659af65955658fa6589f65843657e76578,
        0xa6572d656cf6567165613655b365554654f46549465433653d2653706530f652,
        0xad6524a651e76518465121650be6505a64ff664f9264f2d64ec864e6464dff64,
        0xd9964d3464cce64c6964c0364b9d64b3764ad164a6b64a046499e64938648d16,
        0x486b648046479d64737646d064669646026459c64535644ce64467644016439a,
        0x64333642cd64266642006419964133640cd640666400063f9a63f3463ece63e6,
        0x863e0263d9d63d3763cd263c6c63c0763ba263b3d63ad863a7363a0f639aa639,
        0x46638e26387e6381a637b663752636ef6368b63628635c563562635006349d63,
        0x43b633d86337663314632b363251631f06318f6312e630cd6306c6300c62fab6,
        0x2f4b62eeb62e8b62e2c62dcd62d6d62d0e62cb062c5162bf362b9462b3662ad8,
        0x62a7b62a1d629c06296362906628a96284d627f16279562739626dd626816262,
        0x6625cb6257062515624bb6246162407623ad62353622fa622a062247621ee621,
        0x966213d620e56208d6203561fdd61f8661f2f61ed861e8161e2a61dd461d7d61,
        0xd2761cd161c7c61c2661bd161b7c61b2761ad261a7e61a2a619d6619826192e6,
        0x18db6188761834617e16178f6173c616ea6169861646615f4615a36155161500,
        0x614af6145f6140e613be6136d6131d612ce6127e6122f611e06119061142610f,
        0x3610a5610566100860fba60f6d60f1f60ed260e8560e3860deb60d9e60d5260d,
        0x0660cba60c6e60c2260bd760b8b60b4060af560aaa60a6060a15609cb6098160,
        0x937608ed608a46085b60811607c86078060737606ee606a66065e60616605ce6,
        0x05876053f604f8604b16046a60423603dc60396603506030a602c46027e60238,
        0x601f3601ae6016860124600df6009a60056600115ffcd5ff895ff455ff025feb,
        0xe5fe7b5fe385fdf55fdb25fd6f5fd2d5fcea5fca85fc665fc245fbe25fba15fb,
        0x5f5fb1e5fadd5fa9c5fa5b5fa1a5f9da5f99a5f9595f9195f8d95f89a5f85a5f,
        0x81a5f7db5f79c5f75d5f71e5f6df5f6a15f6625f6245f5e65f5a85f56a5f52c5,
        0xf4ef5f4b15f4745f4375f3fa5f3bd5f3805f3445f3075f2cb5f28f5f2535f217,
        0x5f1db5f1a05f1645f1295f0ee5f0b35f0785f03d5f0025efc85ef8e5ef535ef1,
        0x95eedf5eea55ee6c5ee325edf95edbf5ed865ed4d5ed145ecdc5eca35ec6b5ec,
        0x325ebfa5ebc25eb8a5eb525eb1a5eae35eaab5ea745ea3d5ea065e9cf5e9985e,
        0x9615e92a5e8f45e8be5e8885e8515e81b5e7e65e7b05e77a5e7455e7105e6da5,
        0xe6a55e6705e63b5e6075e5d25e59e5e5695e5355e5015e4cd5e4995e4655e432,
        0x5e3fe5e3cb5e3975e3645e3315e2fe5e2cb5e2995e2665e2345e2015e1cf5e19,
        0xd5e16b5e1395e1075e0d65e0a45e0735e0415e0105dfdf5dfae5df7d5df4c5df,
        0x1c5deeb5debb5de8a5de5a5de2a5ddfa5ddca5dd9b5dd6b5dd3b5dd0c5dcdd5d,
        0xcad5dc7e5dc4f5dc205dbf25dbc35db945db665db385db095dadb5daad5da7f5,
        0xda525da245d9f65d9c95d99b5d96e5d9415d9145d8e75d8ba5d88d5d8615d834,
        0x5d8085d7db5d7af5d7835d7575d72b5d6ff5d6d35d6a85d67c5d6515d6255d5f,
        0xa5d5cf5d5a45d5795d54e5d5245d4f95d4cf5d4a45d47a5d4505d4255d3fb5d3,
        0xd25d3a85d37e5d3545d32b5d3015d2d85d2af5d2865d25d5d2345d20b5d1e25d,
        0x1ba5d1915d1695d1405d1185d0f05d0c85d0a05d0785d0505d0285d0015cfd95,
        0xcfb25cf8b5cf635cf3c5cf155ceee5cec85cea15ce7a5ce545ce2d5ce075cde1,
        0x5cdba5cd945cd6e5cd485cd235ccfd5ccd75ccb25cc8c5cc675cc425cc1d5cbf,
        0x75cbd25cbae5cb895cb645cb3f5cb1b5caf75cad25caae5ca8a5ca665ca425ca,
        0x1e5c9fa5c9d65c9b35c98f5c96c5c9485c9255c9025c8df5c8bc5c8995c8765c,
        0x8535c8315c80e5c7ec5c7c95c7a75c7855c7635c7415c71f5c6fd5c6db5c6b95,
        0xc6985c6765c6555c6345c6125c5f15c5d05c5af5c58e5c56d5c54d5c52c5c50b,
        0x5c4eb5c4cb5c4aa5c48a5c46a5c44a5c42a5c40a5c3ea5c3cb5c3ab5c38c5c36,
        0xc5c34d5c32d5c30e5c2ef5c2d05c2b15c2925c2745c2555c2365c2185c1f95c1,
        0xdb5c1bd5c19f5c1815c1635c1455c1275c1095c0eb5c0ce5c0b05c0935c0755c,
        0x0585c03b5c01e5c0015bfe45bfc75bfaa5bf8e5bf715bf555bf385bf1c5bf005,
        0xbee35bec75beab5be8f5be735be585be3c5be205be055bde95bdce5bdb35bd98,
        0x5bd7c5bd615bd465bd2c5bd115bcf65bcdc5bcc15bca65bc8c5bc725bc585bc3,
        0xd5bc235bc095bbf05bbd65bbbc5bba25bb895bb6f5bb565bb3d5bb235bb0a5ba,
        0xf15bad85babf5baa65ba8d5ba755ba5c5ba445ba2b5ba135b9fb5b9e25b9ca5b,
        0x9b25b99a5b9825b96b5b9535b93b5b9245b90c5b8f55b8dd5b8c65b8af5b8985,
        0xb8815b86a5b8535b83c5b8265b80f5b7f95b7e25b7cc5b7b65b79f5b7895b773,
        0x5b75d5b7475b7325b71c5b7065b6f15b6db5b6c65b6b15b69b5b6865b6715b65,
        0xc5b6475b6325b61e5b6095b5f45b5e05b5cb5b5b75b5a35b58e5b57a5b5665b5,
        0x525b53e5b52b5b5175b5035b4f05b4dc5b4c95b4b55b4a25b48f5b47c5b4695b,
        0x4565b4435b4305b41e5b40b5b3f95b3e65b3d45b3c25b3af5b39d5b38b5b3795,
        0xb3675b3565b3445b3325b3215b30f5b2fe5b2ec5b2db5b2ca5b2b95b2a85b297,
        0x5b2865b2755b2655b2545b2445b2335b2235b2135b2025b1f25b1e25b1d25b1c,
        0x25b1b35b1a35b1935b1845b1745b1655b1565b1465b1375b1285b1195b10a5b0,
        0xfb5b0ed5b0de5b0d05b0c15b0b35b0a45b0965b0885b07a5b06c5b05e5b0505b,
        0x0425b0355b0275b01a5b00c5afff5aff15afe45afd75afca5afbd5afb05afa45,
        0xaf975af8a5af7e5af715af655af595af4d5af405af345af295af1d5af115af05,
        0x5aefa5aeee5aee35aed75aecc5aec15aeb65aeab5aea05ae955ae8a5ae805ae7,
        0x55ae6a5ae605ae565ae4b5ae415ae375ae2d5ae235ae195ae105ae065adfc5ad,
        0xf35adea5ade05add75adce5adc55adbc5adb35adaa5ada15ad995ad905ad885a,
        0xd7f5ad775ad6f5ad675ad5f5ad575ad4f5ad475ad405ad385ad305ad295ad225,
        0xad1a5ad135ad0c5ad055acfe5acf85acf15acea5ace45acdd5acd75acd15accb,
        0x5acc55acbf5acb95acb35acad5aca75aca25ac9c5ac975ac925ac8d5ac885ac8,
        0x35ac7e5ac795ac745ac705ac6b5ac675ac625ac5e5ac5a5ac565ac525ac4e5ac,
        0x4a5ac465ac435ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac265ac245a,
        0xc215ac1f5ac1c5ac1a5ac185ac165ac145ac125ac105ac0e5ac0d5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x66800667fe667fa667f5667ee667e5667da667cd667bf667af6679e6678a6677,
        0x56675e667466672b66710666f2666d3666b2666906666c666466661f665f7665,
        0xcc665a1665746654566515664e3664b16647c6644766410663d76639e6636366,
        0x326662e9662aa6626a66229661e7661a46615f6611a660d36608c6604365ff96,
        0x5fae65f6365f1665ec965e7a65e2b65dda65d8965d3765ce565c9165c3d65be8,
        0x65b9265b3c65ae565a8d65a35659db6598265928658cd6587165815657b96575,
        0xc656fe656a065642655e36558465524654c46546365402653a16533f652dd652,
        0x7b65219651b665153650ef6508c6502864fc464f5f64efb64e9664e3164dcc64,
        0xd6764d0164c9c64c3664bd064b6a64b0464a9e64a37649d16496b649046489e6,
        0x4837647d06476a647036469c64636645cf64568645016449b64434643cd64367,
        0x643006429a64233641cc6416664100640996403363fcd63f6763f0163e9b63e3,
        0x563dd063d6a63d0463c9f63c3a63bd563b6f63b0b63aa663a41639dc63978639,
        0x14638b06384c637e86378463720636bd6365a635f76359463531634ce6346c63,
        0x409633a763345632e46328263220631bf6315e630fd6309c6303c62fdb62f7b6,
        0x2f1b62ebb62e5c62dfc62d9d62d3e62cdf62c8062c2262bc362b6562b0762aa9,
        0x62a4c629ef6299162934628d86287b6281f627c2627666270b626af62654625f,
        0x96259e62543624e86248e62434623da6238062326622cd622746221b621c2621,
        0x6962111620b9620616200961fb261f5a61f0361eac61e5561dff61da861d5261,
        0xcfc61ca661c5161bfc61ba661b5161afd61aa861a5461a00619ac61958619046,
        0x18b16185e6180b617b86176561713616c16166f6161d615cb6157a61529614d8,
        0x6148761436613e66139561345612f6612a66125661207611b8611696111a610c,
        0xc6107d6102f60fe160f9360f4660ef860eab60e5e60e1160dc560d7860d2c60c,
        0xe060c9460c4860bfc60bb160b6660b1b60ad060a8560a3b609f0609a66095c60,
        0x912608c96087f60836607ed607a46075b60713606ca606826063a605f2605aa6,
        0x05636051b604d46048d6044660400603b9603736032d602e7602a16025b60216,
        0x601d06018b6014660101600bc60078600335ffef5ffab5ff675ff245fee05fe9,
        0xd5fe595fe165fdd35fd915fd4e5fd0c5fcc95fc875fc455fc035fbc25fb805fb,
        0x3f5fafd5fabc5fa7c5fa3b5f9fa5f9ba5f9795f9395f8f95f8b95f87a5f83a5f,
        0x7fb5f7bc5f77c5f73d5f6ff5f6c05f6825f6435f6055f5c75f5895f54b5f50e5,
        0xf4d05f4935f4555f4185f3db5f39f5f3625f3265f2e95f2ad5f2715f2355f1f9,
        0x5f1bd5f1825f1475f10b5f0d05f0955f05a5f0205efe55efab5ef705ef365eef,
        0xc5eec25ee895ee4f5ee155eddc5eda35ed6a5ed315ecf85ecbf5ec875ec4e5ec,
        0x165ebde5eba65eb6e5eb365eafe5eac75ea905ea585ea215e9ea5e9b35e97c5e,
        0x9465e90f5e8d95e8a35e86c5e8365e8015e7cb5e7955e7605e72a5e6f55e6c05,
        0xe68b5e6565e6215e5ec5e5b85e5835e54f5e51b5e4e75e4b35e47f5e44b5e418,
        0x5e3e45e3b15e37e5e34b5e3185e2e55e2b25e27f5e24d5e21a5e1e85e1b65e18,
        0x45e1525e1205e0ee5e0bd5e08b5e05a5e0295dff85dfc65df965df655df345df,
        0x035ded35dea35de725de425de125dde25ddb25dd835dd535dd245dcf45dcc55d,
        0xc965dc675dc385dc095dbda5dbac5db7d5db4f5db215daf25dac45da965da685,
        0xda3b5da0d5d9df5d9b25d9855d9575d92a5d8fd5d8d05d8a45d8775d84a5d81e,
        0x5d7f15d7c55d7995d76d5d7415d7155d6e95d6be5d6925d6665d63b5d6105d5e,
        0x55d5ba5d58f5d5645d5395d50e5d4e45d4b95d48f5d4655d43b5d4105d3e65d3,
        0xbd5d3935d3695d3405d3165d2ed5d2c35d29a5d2715d2485d21f5d1f75d1ce5d,
        0x1a55d17d5d1545d12c5d1045d0dc5d0b45d08c5d0645d03c5d0155cfed5cfc65,
        0xcf9e5cf775cf505cf295cf025cedb5ceb45ce8d5ce675ce405ce1a5cdf45cdcd,
        0x5cda75cd815cd5b5cd355cd105ccea5ccc45cc9f5cc7a5cc545cc2f5cc0a5cbe,
        0x55cbc05cb9b5cb765cb525cb2d5cb095cae45cac05ca9c5ca785ca545ca305ca,
        0x0c5c9e85c9c45c9a15c97d5c95a5c9375c9135c8f05c8cd5c8aa5c8875c8655c,
        0x8425c81f5c7fd5c7da5c7b85c7965c7745c7525c7305c70e5c6ec5c6ca5c6a95,
        0xc6875c6665c6445c6235c6025c5e15c5c05c59f5c57e5c55d5c53c5c51c5c4fb,
        0x5c4db5c4ba5c49a5c47a5c45a5c43a5c41a5c3fa5c3db5c3bb5c39b5c37c5c35,
        0xc5c33d5c31e5c2ff5c2e05c2c15c2a25c2835c2645c2465c2275c2095c1ea5c1,
        0xcc5c1ae5c1905c1725c1545c1365c1185c0fa5c0dd5c0bf5c0a25c0845c0675c,
        0x04a5c02c5c00f5bff25bfd65bfb95bf9c5bf7f5bf635bf465bf2a5bf0e5bef15,
        0xbed55beb95be9d5be815be665be4a5be2e5be135bdf75bddc5bdc05bda55bd8a,
        0x5bd6f5bd545bd395bd1e5bd035bce95bcce5bcb45bc995bc7f5bc655bc4b5bc3,
        0x05bc165bbfc5bbe35bbc95bbaf5bb965bb7c5bb635bb495bb305bb175bafe5ba,
        0xe45bacc5bab35ba9a5ba815ba685ba505ba375ba1f5ba075b9ee5b9d65b9be5b,
        0x9a65b98e5b9765b95f5b9475b92f5b9185b9005b8e95b8d25b8bb5b8a45b88c5,
        0xb8765b85f5b8485b8315b81a5b8045b7ed5b7d75b7c15b7ab5b7945b77e5b768,
        0x5b7525b73d5b7275b7115b6fb5b6e65b6d15b6bb5b6a65b6915b67c5b6675b65,
        0x25b63d5b6285b6135b5ff5b5ea5b5d55b5c15b5ad5b5995b5845b5705b55c5b5,
        0x485b5355b5215b50d5b4f95b4e65b4d25b4bf5b4ac5b4995b4865b4725b4605b,
        0x44d5b43a5b4275b4145b4025b3ef5b3dd5b3cb5b3b85b3a65b3945b3825b3705,
        0xb35e5b34d5b33b5b3295b3185b3065b2f55b2e45b2d35b2c15b2b05b29f5b28f,
        0x5b27e5b26d5b25c5b24c5b23b5b22b5b21b5b20a5b1fa5b1ea5b1da5b1ca5b1b,
        0xb5b1ab5b19b5b18c5b17c5b16d5b15d5b14e5b13f5b1305b1215b1125b1035b0,
        0xf45b0e55b0d75b0c85b0ba5b0ab5b09d5b08f5b0815b0735b0655b0575b0495b,
        0x03b5b02e5b0205b0135b0055aff85afeb5afde5afd15afc45afb75afaa5af9d5,
        0xaf915af845af785af6b5af5f5af535af475af3a5af2f5af235af175af0b5aeff,
        0x5aef45aee85aedd5aed25aec65aebb5aeb05aea55ae9a5ae905ae855ae7a5ae7,
        0x05ae655ae5b5ae515ae465ae3c5ae325ae285ae1e5ae155ae0b5ae015adf85ad,
        0xee5ade55addc5add25adc95adc05adb75adae5ada65ad9d5ad945ad8c5ad845a,
        0xd7b5ad735ad6b5ad635ad5b5ad535ad4b5ad435ad3c5ad345ad2d5ad255ad1e5,
        0xad175ad105ad095ad025acfb5acf45acee5ace75ace15acda5acd45acce5acc8,
        0x5acc25acbc5acb65acb05acaa5aca55ac9f5ac9a5ac945ac8f5ac8a5ac855ac8,
        0x05ac7b5ac775ac725ac6d5ac695ac645ac605ac5c5ac585ac545ac505ac4c5ac,
        0x485ac445ac415ac3d5ac3a5ac375ac345ac315ac2e5ac2b5ac285ac255ac225a,
        0xc205ac1d5ac1b5ac195ac175ac155ac135ac115ac0f5ac0d5ac0c5ac0a5ac095,
        0xac085ac075ac055ac045ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 122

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
        checkHeight grid (reachTick 75 122) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 122 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 122 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 122 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P122
