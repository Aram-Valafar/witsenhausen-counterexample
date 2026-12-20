import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P142

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006b7fb6b7ed6b7d56b7b36b7886b7546b7166b6d06b6816b6296b5c96b56,
        0x16b4f16b4796b3f96b3736b2e66b2526b1b86b1186b0726afc86af176ae626ad,
        0xa86acea6ac286ab626aa986a9cb6a8fb6a8296a7536a67c6a5a16a4c66a3e86a,
        0x3086a2286a1456a06269f7d69e9869db269ccb69be469afd69a156992d698456,
        0x975d696756958d694a5693be692d7691f06910a6902568f4068e5c68d7868c96,
        0x68bb368ad2689f2689126883368755686786859c684c1683e76830d682356815,
        0xe6808867fb367ede67e0b67d3967c6867b9867ac9679fb6792f6786367798676,
        0xcf676066753f67478673b3672ee6722b67169670a766fe766f2866e6a66dad66,
        0xcf166c3666b7c66ac266a0a669536689d667e86673466681665ce6651d6646d6,
        0x63bd6630f66261661b5661096605e65fb465f0b65e6365dbc65d1565c7065bcb,
        0x65b2765a84659e265941658a06580065761656c36562665589654ee65453653b,
        0x96531f65287651ef65157650c16502b64f9664f0264e6f64ddc64d4a64cb864c,
        0x2864b9764b0864a79649eb6495e648d164845647ba6472f646a56461b6459364,
        0x50a64483643fc64375642f06426a641e664162640de6405b63fd963f5763ed66,
        0x3e5663dd663d5663cd763c5963bdb63b5e63ae163a65639e96396e638f363879,
        0x637ff637866370d636956361d635a66352f634b963443633ce63359632e56327,
        0x1631fe6318b63118630a66303462fc362f5362ee262e7262e0362d9462d2562c,
        0xb762c4a62bdc62b6f62b0362a9762a2b629c062955628eb6288162817627ae62,
        0x745626dc626746260c625a56253e624d7624716240b623a662340622dc622776,
        0x2213621af6214c620e9620866202461fc261f6061eff61e9e61e3d61ddd61d7d,
        0x61d1d61cbe61c5f61c0061ba261b4461ae661a8961a2c619cf6197261916618b,
        0xa6185f61804617a96174e616f36169961640615e66158d61534614db61483614,
        0x2b613d36137c61325612ce6127761221611ca611756111f610ca610756102060,
        0xfcb60f7760f2360ecf60e7c60e2960dd660d8360d3160cdf60c8d60c3b60be96,
        0x0b9860b4760af760aa660a5660a06609b66096760917608c86087a6082b607dd,
        0x6078f60741606f3606a6606596060c605bf6057260526604da6048e60443603f,
        0x7603ac6036160316602cc6028160237601ed601a46015a60111600c86007f600,
        0x365ffee5ffa65ff5e5ff165fece5fe875fe405fdf95fdb25fd6b5fd255fcde5f,
        0xc985fc535fc0d5fbc75fb825fb3d5faf85fab35fa6f5fa2b5f9e65f9a25f95f5,
        0xf91b5f8d85f8945f8515f80f5f7cc5f7895f7475f7055f6c35f6815f6405f5fe,
        0x5f5bd5f57c5f53b5f4fa5f4ba5f4795f4395f3f95f3b95f3795f33a5f2fa5f2b,
        0xb5f27c5f23d5f1fe5f1c05f1825f1435f1055f0c75f08a5f04c5f00f5efd15ef,
        0x945ef575ef1b5eede5eea15ee655ee295eded5edb15ed755ed3a5ecff5ecc35e,
        0xc885ec4d5ec135ebd85eb9d5eb635eb295eaef5eab55ea7b5ea425ea085e9cf5,
        0xe9965e95d5e9245e8eb5e8b35e87a5e8425e80a5e7d25e79a5e7625e72b5e6f3,
        0x5e6bc5e6855e64e5e6175e5e05e5aa5e5735e53d5e5075e4d15e49b5e4655e43,
        0x05e3fa5e3c55e38f5e35a5e3255e2f15e2bc5e2875e2535e21e5e1ea5e1b65e1,
        0x825e14f5e11b5e0e75e0b45e0815e04e5e01a5dfe85dfb55df825df505df1d5d,
        0xeeb5deb95de875de555de235ddf25ddc05dd8f5dd5d5dd2c5dcfb5dcca5dc995,
        0xdc695dc385dc085dbd85dba75db775db475db185dae85dab85da895da595da2a,
        0x5d9fb5d9cc5d99d5d96e5d9405d9115d8e35d8b45d8865d8585d82a5d7fc5d7c,
        0xf5d7a15d7745d7465d7195d6ec5d6bf5d6925d6655d6385d60c5d5df5d5b35d5,
        0x865d55a5d52e5d5025d4d65d4ab5d47f5d4535d4285d3fd5d3d25d3a75d37c5d,
        0x3515d3265d2fb5d2d15d2a65d27c5d2525d2285d1fe5d1d45d1aa5d1805d1575,
        0xd12d5d1045d0db5d0b15d0885d05f5d0375d00e5cfe55cfbd5cf945cf6c5cf44,
        0x5cf1b5cef35cecb5cea45ce7c5ce545ce2d5ce055cdde5cdb75cd905cd695cd4,
        0x25cd1b5ccf45cccd5cca75cc815cc5a5cc345cc0e5cbe85cbc25cb9c5cb765cb,
        0x515cb2b5cb065cae05cabb5ca965ca715ca4c5ca275ca025c9de5c9b95c9955c,
        0x9705c94c5c9285c9045c8e05c8bc5c8985c8745c8515c82d5c80a5c7e65c7c35,
        0xc7a05c77d5c75a5c7375c7145c6f25c6cf5c6ad5c68a5c6685c6465c6235c601,
        0x5c5e05c5be5c59c5c57a5c5595c5375c5165c4f55c4d35c4b25c4915c4705c44,
        0xf5c42f5c40e5c3ee5c3cd5c3ad5c38c5c36c5c34c5c32c5c30c5c2ec5c2cd5c2,
        0xad5c28d5c26e5c24e5c22f5c2105c1f15c1d25c1b35c1945c1755c1575c1385c,
        0x11a5c0fb5c0dd5c0bf5c0a05c0825c0645c0465c0295c00b5bfed5bfd05bfb25,
        0xbf955bf785bf5b5bf3e5bf215bf045bee75beca5bead5be915be745be585be3c,
        0x5be1f5be035bde75bdcb5bdaf5bd945bd785bd5c5bd415bd255bd0a5bcef5bcd,
        0x35bcb85bc9d5bc825bc685bc4d5bc325bc185bbfd5bbe35bbc85bbae5bb945bb,
        0x7a5bb605bb465bb2c5bb125baf95badf5bac65baac5ba935ba7a5ba615ba485b,
        0xa2f5ba165b9fd5b9e45b9cc5b9b35b99b5b9825b96a5b9525b93a5b9215b90a5,
        0xb8f25b8da5b8c25b8ab5b8935b87c5b8645b84d5b8365b81f5b8085b7f15b7da,
        0x5b7c35b7ac5b7965b77f5b7695b7525b73c5b7265b7105b6fa5b6e45b6ce5b6b,
        0x85b6a25b68d5b6775b6625b64c5b6375b6225b60d5b5f85b5e35b5ce5b5b95b5,
        0xa55b5905b57b5b5675b5535b53e5b52a5b5165b5025b4ee5b4da5b4c65b4b35b,
        0x49f5b48c5b4785b4655b4525b43e5b42b5b4185b4055b3f25b3e05b3cd5b3ba5,
        0xb3a85b3955b3835b3715b35f5b34d5b33b5b3295b3175b3055b2f35b2e25b2d0,
        0x5b2bf5b2ad5b29c5b28b5b27a5b2695b2585b2475b2365b2265b2155b2055b1f,
        0x45b1e45b1d45b1c35b1b35b1a35b1935b1835b1745b1645b1545b1455b1365b1,
        0x265b1175b1085b0f95b0ea5b0db5b0cc5b0bd5b0af5b0a05b0925b0835b0755b,
        0x0675b0595b04a5b03d5b02f5b0215b0135b0055aff85afea5afdd5afd05afc35,
        0xafb65afa85af9c5af8f5af825af755af695af5c5af505af435af375af2b5af1f,
        0x5af135af075aefb5aeef5aee45aed85aecd5aec15aeb65aeab5aea05ae955ae8,
        0xa5ae7f5ae745ae695ae5f5ae545ae4a5ae405ae355ae2b5ae215ae175ae0d5ae,
        0x035adfa5adf05ade65addd5add45adca5adc15adb85adaf5ada65ad9d5ad955a,
        0xd8c5ad835ad7b5ad735ad6a5ad625ad5a5ad525ad4a5ad425ad3a5ad335ad2b5,
        0xad245ad1c5ad155ad0e5ad075ad005acf95acf25aceb5ace55acde5acd85acd1,
        0x5accb5acc55acbf5acb95acb35acad5aca75aca25ac9c5ac975ac915ac8c5ac8,
        0x75ac825ac7d5ac785ac735ac6e5ac6a5ac655ac615ac5d5ac585ac545ac505ac,
        0x4c5ac495ac455ac415ac3e5ac3a5ac375ac345ac315ac2d5ac2b5ac285ac255a,
        0xc225ac205ac1d5ac1b5ac195ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5,
        0xac095ac075ac065ac055ac045ac035ac035ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6b7fe6b7f46b7e16b7c46b79d6b76e6b7356b6f36b6a86b6556b5f96b5956b52,
        0x96b4b56b4396b3b66b32c6b29c6b2056b1686b0c56b01d6af6f6aebc6ae056ad,
        0x496ac896abc46aafd6aa316a9636a8926a7be6a6e76a60e6a5336a4566a3786a,
        0x2976a1b66a0d369fef69f0a69e2569d3e69c5769b7069a88699a0698b8697d06,
        0x96e86960069519694316934a692636917d6909768fb268ece68dea68d0668c24,
        0x68b4268a6168981688a2687c3686e66860a6852e684536837a682a1681c9680f,
        0x26801d67f4867e7467da267cd067c0067b3067a6267995678c8677fd67733676,
        0x6a675a2674db67415673506728c671c9671086704766f8766ec966e0b66d4e66,
        0xc9366bd866b1f66a66669ae668f8668426678e666da6662766575664c5664156,
        0x6366662b86620b6615f660b36600965f5f65eb765e0f65d6865cc265c1d65b79,
        0x65ad565a3365991658f065850657b16571265674655d86553b654a0654066536,
        0xc652d36523a651a36510c6507664fe164f4c64eb864e2564d9364d0164c7064b,
        0xdf64b5064ac164a32649a5649176488b647ff64774646ea64660645d76454e64,
        0x4c66443f643b864332642ad64228641a4641206409d6401a63f9863f1763e966,
        0x3e1663d9663d1763c9863c1a63b9c63b1f63aa363a27639ab63930638b66383c,
        0x637c263749636d163659635e26356b634f46347e63409633946331f632ab6323,
        0x7631c463151630df6306d62ffc62f8b62f1a62eaa62e3b62dcb62d5d62cee62c,
        0x8062c1362ba662b3962acd62a61629f56298a62920628b66284c627e26277962,
        0x710626a862640625d9625716250b624a46243e623d8623736230e622a9622456,
        0x21e16217e6211a620b86205561ff361f9161f3061ece61e6e61e0d61dad61d4d,
        0x61cee61c8e61c3061bd161b7361b1561ab761a5a619fd619a161944618e86188,
        0xd61831617d66177b61721616c66166c61613615b96156061508614af61457613,
        0xff613a761350612f9612a26124c611f56119f6114a610f46109f6104a60ff660,
        0xfa160f4d60ef960ea660e5260dff60dac60d5a60d0860cb660c6460c1260bc16,
        0x0b7060b1f60ace60a7e60a2e609de6098e6093f608f0608a16085260804607b6,
        0x607686071a606cc6067f60632605e5605996054c60500604b4604686041d603d,
        0x2603876033c602f1602a76025c60212601c96017f60136600ec600a46005b600,
        0x125ffca5ff825ff3a5fef25feab5fe635fe1c5fdd55fd8e5fd485fd025fcbb5f,
        0xc755fc305fbea5fba55fb605fb1b5fad65fa915fa4d5fa085f9c45f9815f93d5,
        0xf8f95f8b65f8735f8305f7ed5f7ab5f7685f7265f6e45f6a25f6605f61f5f5dd,
        0x5f59c5f55b5f51a5f4da5f4995f4595f4195f3d95f3995f3595f31a5f2db5f29,
        0xc5f25d5f21e5f1df5f1a15f1625f1245f0e65f0a85f06b5f02d5eff05efb35ef,
        0x765ef395eefc5eec05ee835ee475ee0b5edcf5ed935ed585ed1c5ece15eca65e,
        0xc6b5ec305ebf55ebbb5eb805eb465eb0c5ead25ea985ea5f5ea255e9ec5e9b25,
        0xe9795e9405e9085e8cf5e8975e85e5e8265e7ee5e7b65e77e5e7475e70f5e6d8,
        0x5e6a15e66a5e6335e5fc5e5c55e58f5e5585e5225e4ec5e4b65e4805e44a5e41,
        0x55e3df5e3aa5e3755e3405e30b5e2d65e2a15e26d5e2395e2045e1d05e19c5e1,
        0x685e1355e1015e0ce5e09a5e0675e0345e0015dfce5df9b5df695df365df045d,
        0xed25dea05de6e5de3c5de0a5ddd95dda75dd765dd455dd145dce35dcb25dc815,
        0xdc515dc205dbf05dbbf5db8f5db5f5db2f5db005dad05daa05da715da425da13,
        0x5d9e45d9b55d9865d9575d9285d8fa5d8cc5d89d5d86f5d8415d8135d7e65d7b,
        0x85d78a5d75d5d72f5d7025d6d55d6a85d67b5d64e5d6225d5f55d5c95d59c5d5,
        0x705d5445d5185d4ec5d4c05d4955d4695d43e5d4125d3e75d3bc5d3915d3665d,
        0x33b5d3115d2e65d2bc5d2915d2675d23d5d2135d1e95d1bf5d1955d16b5d1425,
        0xd1195d0ef5d0c65d09d5d0745d04b5d0225cff95cfd15cfa85cf805cf585cf2f,
        0x5cf075cedf5ceb85ce905ce685ce405ce195cdf25cdca5cda35cd7c5cd555cd2,
        0xe5cd075cce15ccba5cc945cc6d5cc475cc215cbfb5cbd55cbaf5cb895cb635cb,
        0x3e5cb185caf35cace5caa85ca835ca5e5ca395ca155c9f05c9cb5c9a75c9825c,
        0x95e5c93a5c9165c8f25c8ce5c8aa5c8865c8625c83f5c81b5c7f85c7d55c7b15,
        0xc78e5c76b5c7485c7265c7035c6e05c6be5c69b5c6795c6575c6355c6125c5f0,
        0x5c5cf5c5ad5c58b5c5695c5485c5275c5055c4e45c4c35c4a25c4815c4605c43,
        0xf5c41e5c3fe5c3dd5c3bd5c39d5c37c5c35c5c33c5c31c5c2fc5c2dc5c2bd5c2,
        0x9d5c27e5c25e5c23f5c2205c2005c1e15c1c25c1a35c1855c1665c1475c1295c,
        0x10a5c0ec5c0ce5c0af5c0915c0735c0555c0385c01a5bffc5bfdf5bfc15bfa45,
        0xbf865bf695bf4c5bf2f5bf125bef55bed85bebc5be9f5be835be665be4a5be2e,
        0x5be115bdf55bdd95bdbd5bda15bd865bd6a5bd4f5bd335bd185bcfc5bce15bcc,
        0x65bcab5bc905bc755bc5a5bc3f5bc255bc0a5bbf05bbd55bbbb5bba15bb875bb,
        0x6d5bb535bb395bb1f5bb065baec5bad25bab95baa05ba865ba6d5ba545ba3b5b,
        0xa225ba095b9f15b9d85b9bf5b9a75b98e5b9765b95e5b9465b92e5b9165b8fe5,
        0xb8e65b8ce5b8b65b89f5b8875b8705b8595b8415b82a5b8135b7fc5b7e55b7ce,
        0x5b7b85b7a15b78a5b7745b75d5b7475b7315b71b5b7055b6ef5b6d95b6c35b6a,
        0xd5b6985b6825b66d5b6575b6425b62d5b6175b6025b5ed5b5d85b5c45b5af5b5,
        0x9a5b5865b5715b55d5b5485b5345b5205b50c5b4f85b4e45b4d05b4bd5b4a95b,
        0x4955b4825b46f5b45b5b4485b4355b4225b40f5b3fc5b3e95b3d65b3c45b3b15,
        0xb39f5b38c5b37a5b3685b3565b3445b3325b3205b30e5b2fc5b2ea5b2d95b2c7,
        0x5b2b65b2a55b2945b2825b2715b2605b24f5b23f5b22e5b21d5b20d5b1fc5b1e,
        0xc5b1dc5b1cb5b1bb5b1ab5b19b5b18b5b17c5b16c5b15c5b14d5b13d5b12e5b1,
        0x1f5b10f5b1005b0f15b0e25b0d35b0c55b0b65b0a75b0995b08a5b07c5b06e5b,
        0x0605b0525b0445b0365b0285b01a5b00c5afff5aff15afe45afd65afc95afbc5,
        0xafaf5afa25af955af885af7c5af6f5af625af565af4a5af3d5af315af255af19,
        0x5af0d5af015aef55aeea5aede5aed25aec75aebc5aeb05aea55ae9a5ae8f5ae8,
        0x45ae795ae6f5ae645ae5a5ae4f5ae455ae3a5ae305ae265ae1c5ae125ae085ad,
        0xfe5adf55adeb5ade25add85adcf5adc65adbd5adb45adab5ada25ad995ad905a,
        0xd885ad7f5ad775ad6e5ad665ad5e5ad565ad4e5ad465ad3e5ad375ad2f5ad275,
        0xad205ad195ad115ad0a5ad035acfc5acf55acef5ace85ace15acdb5acd45acce,
        0x5acc85acc25acbc5acb65acb05acaa5aca45ac9f5ac995ac945ac8f5ac895ac8,
        0x45ac7f5ac7a5ac765ac715ac6c5ac685ac635ac5f5ac5b5ac565ac525ac4e5ac,
        0x4a5ac475ac435ac3f5ac3c5ac395ac355ac325ac2f5ac2c5ac295ac265ac245a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 142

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
        checkHeight grid (reachTick 75 142) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 142 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 142 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 142 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P142
