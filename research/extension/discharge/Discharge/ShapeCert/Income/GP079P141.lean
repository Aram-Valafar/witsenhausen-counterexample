import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P141

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006b3fc6b3f26b3e06b3c86b3a96b3836b3566b3236b2e96b2a96b2626b21,
        0x66b1c36b16a6b10c6b0a86b03e6afd06af5c6aee46ae666ade56ad5e6acd46ac,
        0x456abb36ab1d6aa836a9e66a9466a8a36a7fd6a7546a6a96a5fb6a54c6a49a6a,
        0x3e66a3306a2786a1bf6a1046a04969f8c69ecd69e0e69d4e69c8d69bcb69b086,
        0x9a4569981698be697f96973569670695ab694e6694206935b69296691d16910d,
        0x6904868f8468ec068dfc68d3968c7668bb368af168a306896e688ae687ee6872,
        0xe6866f685b1684f3684366837a682be68203681486808f67fd667f1d67e6667d,
        0xaf67cf967c4467b8f67adb67a2867976678c46781367763676b4676056755867,
        0x4aa673fe67353672a8671fe67155670ad6700566f5e66eb866e1366d6e66cca6,
        0x6c2766b8566ae466a43669a36690366865667c76672a6668d665f266557664bd,
        0x664236638a662f26625b661c46612e660996600465f7065edd65e4a65db865d2,
        0x765c9665c0665b7765ae865a5a659cd65940658b4658286579d6571365689656,
        0x0065578654f065469653e26535c652d665252651cd65149650c66504464fc164,
        0xf4064ebf64e3f64dbf64d3f64cc164c4264bc564b4764acb64a4f649d3649586,
        0x48dd64863647e964770646f86468064608645916451a644a46442e643b964344,
        0x642d06425c641e86417564103640916401f63fae63f3e63ecd63e5d63dee63d7,
        0xf63d1063ca263c3563bc763b5a63aee63a8263a16639ab63940638d66386c638,
        0x026379963730636c76365f635f86359063529634c36345d633f7633916332c63,
        0x2c763263631ff6319b63138630d5630726301062fae62f4c62eeb62e8a62e2a6,
        0x2dc962d6a62d0a62cab62c4c62bed62b8f62b3162ad362a7662a19629bc62960,
        0x62904628a86284d627f2627976273c626e2626886262e625d56257c62523624c,
        0xb624736241b623c36236c62315622be6226862211621bb6216662110620bb620,
        0x666201261fbe61f6961f1661ec261e6f61e1c61dc961d7761d2461cd261c8161,
        0xc2f61bde61b8d61b3c61aec61a9c61a4c619fc619ad6195d6190e618c0618716,
        0x1823617d56178761739616ec6169f6165261605615b96156c61520614d561489,
        0x6143e613f3613a86135d61313612c86127e61235611eb611a2611586110f610c,
        0x76107e6103660fee60fa660f5e60f1760ecf60e8860e4160dfb60db460d6e60d,
        0x2860ce260c9c60c5760c1160bcc60b8760b4260afe60aba60a7560a31609ee60,
        0x9aa6096760923608e06089d6085b60818607d6607946075260710606ce6068d6,
        0x064c6060b605ca605896054960508604c8604886044860409603c96038a6034b,
        0x6030c602cd6028e6025060211601d360195601576011a600dc6009f600626002,
        0x55ffe85ffab5ff6f5ff325fef65feba5fe7e5fe425fe075fdcb5fd905fd555fd,
        0x1a5fcdf5fca45fc6a5fc305fbf55fbbb5fb815fb485fb0e5fad55fa9b5fa625f,
        0xa295f9f05f9b75f97f5f9465f90e5f8d65f89e5f8665f82e5f7f75f7bf5f7885,
        0xf7515f71a5f6e35f6ac5f6765f63f5f6095f5d35f59d5f5675f5315f4fc5f4c6,
        0x5f4915f45c5f4265f3f25f3bd5f3885f3535f31f5f2eb5f2b75f2835f24f5f21,
        0xb5f1e75f1b45f1805f14d5f11a5f0e75f0b45f0825f04f5f01c5efea5efb85ef,
        0x865ef545ef225eef05eebf5ee8d5ee5c5ee2b5edfa5edc95ed985ed675ed365e,
        0xd065ecd65eca55ec755ec455ec155ebe55ebb65eb865eb575eb285eaf85eac95,
        0xea9a5ea6c5ea3d5ea0e5e9e05e9b15e9835e9555e9275e8f95e8cb5e89e5e870,
        0x5e8435e8155e7e85e7bb5e78e5e7615e7345e7085e6db5e6af5e6825e6565e62,
        0xa5e5fe5e5d25e5a65e57b5e54f5e5245e4f85e4cd5e4a25e4775e44c5e4215e3,
        0xf75e3cc5e3a25e3775e34d5e3235e2f95e2cf5e2a55e27b5e2525e2285e1ff5e,
        0x1d55e1ac5e1835e15a5e1315e1085e0e05e0b75e08e5e0665e03e5e0165dfee5,
        0xdfc65df9e5df765df4e5df275deff5ded85deb05de895de625de3b5de145ddee,
        0x5ddc75dda05dd7a5dd535dd2d5dd075dce15dcbb5dc955dc6f5dc495dc245dbf,
        0xe5dbd95dbb45db8e5db695db445db1f5dafa5dad65dab15da8d5da685da445da,
        0x1f5d9fb5d9d75d9b35d98f5d96c5d9485d9245d9015d8dd5d8ba5d8975d8745d,
        0x8515d82e5d80b5d7e85d7c55d7a35d7805d75e5d73c5d7195d6f75d6d55d6b35,
        0xd6915d6705d64e5d62c5d60b5d5e95d5c85d5a75d5865d5655d5445d5235d502,
        0x5d4e25d4c15d4a05d4805d4605d4405d41f5d3ff5d3df5d3bf5d3a05d3805d36,
        0x05d3415d3215d3025d2e35d2c45d2a55d2865d2675d2485d2295d20a5d1ec5d1,
        0xcd5d1af5d1915d1725d1545d1365d1185d0fa5d0dd5d0bf5d0a15d0845d0665d,
        0x0495d02c5d00f5cff15cfd45cfb85cf9b5cf7e5cf615cf455cf285cf0c5ceef5,
        0xced35ceb75ce9b5ce7f5ce635ce475ce2b5ce105cdf45cdd95cdbd5cda25cd87,
        0x5cd6c5cd515cd365cd1b5cd005cce55ccca5ccb05cc955cc7b5cc615cc465cc2,
        0xc5cc125cbf85cbde5cbc45cbab5cb915cb775cb5e5cb455cb2b5cb125caf95ca,
        0xe05cac75caae5ca955ca7c5ca645ca4b5ca325ca1a5ca025c9e95c9d15c9b95c,
        0x9a15c9895c9715c95a5c9425c92a5c9135c8fb5c8e45c8cd5c8b55c89e5c8875,
        0xc8705c8595c8435c82c5c8155c7ff5c7e85c7d25c7bc5c7a55c78f5c7795c763,
        0x5c74d5c7375c7225c70c5c6f65c6e15c6cb5c6b65c6a15c68c5c6775c6625c64,
        0xd5c6385c6235c60e5c5fa5c5e55c5d15c5bc5c5a85c5945c5805c56c5c5585c5,
        0x445c5305c51c5c5095c4f55c4e15c4ce5c4bb5c4a75c4945c4815c46e5c45b5c,
        0x4485c4365c4235c4105c3fe5c3eb5c3d95c3c75c3b55c3a25c3905c37e5c36d5,
        0xc35b5c3495c3375c3265c3145c3035c2f25c2e05c2cf5c2be5c2ad5c29c5c28b,
        0x5c27b5c26a5c2595c2495c2385c2285c2185c2085c1f85c1e85c1d85c1c85c1b,
        0x85c1a85c1995c1895c17a5c16a5c15b5c14c5c13d5c12e5c11f5c1105c1015c0,
        0xf25c0e45c0d55c0c65c0b85c0aa5c09c5c08d5c07f5c0715c0635c0565c0485c,
        0x03a5c02d5c01f5c0125c0045bff75bfea5bfdd5bfd05bfc35bfb65bfa95bf9d5,
        0xbf905bf835bf775bf6b5bf5e5bf525bf465bf3a5bf2e5bf225bf165bf0b5beff,
        0x5bef45bee85bedd5bed25bec65bebb5beb05bea55be9a5be905be855be7a5be7,
        0x05be655be5b5be515be475be3d5be335be295be1f5be155be0b5be025bdf85bd,
        0xef5bde65bddc5bdd35bdca5bdc15bdb85bdaf5bda75bd9e5bd955bd8d5bd855b,
        0xd7c5bd745bd6c5bd645bd5c5bd545bd4c5bd445bd3d5bd355bd2e5bd275bd1f5,
        0xbd185bd115bd0a5bd035bcfc5bcf65bcef5bce85bce25bcdc5bcd55bccf5bcc9,
        0x5bcc35bcbd5bcb75bcb15bcac5bca65bca15bc9b5bc965bc915bc8b5bc865bc8,
        0x15bc7d5bc785bc735bc6f5bc6a5bc665bc615bc5d5bc595bc555bc515bc4d5bc,
        0x495bc465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc235b,
        0xc215bc1e5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6b3fe6b3f76b3e96b3d46b3b86b3966b36c6b33c6b3066b2c96b2856b23c6b1e,
        0xc6b1966b13b6b0da6b0736b0076af966af206aea56ae256ada16ad196ac8c6ab,
        0xfc6ab686aad06aa356a9966a8f46a8506a7a86a6ff6a6526a5a36a4f26a43f6a,
        0x38a6a2d46a21b6a1616a0a669fea69f2c69e6d69dad69ced69c2b69b6969aa66,
        0x99e36991f6985b69796696d26960d6954869483693be692f9692346916f690aa,
        0x68fe668f2168e5e68d9a68cd768c1468b5268a90689cf6890e6884d6878e686c,
        0xe686106855268494683d86831c68260681a5680eb6803267f7967ec167e0a67d,
        0x5467c9e67be967b3567a81679ce6791c6786b677bb6770b6765c675ae6750167,
        0x454673a8672fd67253671a9671016705966fb166f0b66e6566dc066d1c66c796,
        0x6bd666b3466a93669f366953668b46681666778666db6663f665a46650966470,
        0x663d66633e662a66620f66179660e36604e65fba65f2665e9365e0165d6f65cd,
        0xe65c4e65bbe65b2f65aa165a1365986658fa6586e657e365758656ce65645655,
        0xbc65534654ac654256539f65319652946520f6518b65108650856500264f8164,
        0xeff64e7f64dfe64d7f64d0064c8164c0364b8664b0964a8c64a11649956491a6,
        0x48a064826647ad64734646bb64644645cc64555644df64469643f36437e6430a,
        0x6429664222641af6413c640ca6405863fe763f7663f0563e9563e2663db663d4,
        0x863cd963c6b63bfe63b9163b2463ab863a4c639e1639766390b638a163837637,
        0xcd63764636fc636936362b635c46355d634f6634906342a633c46335f632fa63,
        0x29563231631cd6316963106630a46304162fdf62f7d62f1c62ebb62e5a62dfa6,
        0x2d9962d3a62cda62c7b62c1c62bbe62b6062b0262aa562a48629eb6298e62932,
        0x628d66287a6281f627c4627696270f626b56265b62602625a962550624f76249,
        0xf62447623ef6239762340622e9622936223c621e6621916213b620e662091620,
        0x3c61fe861f9361f4061eec61e9861e4561df261da061d4e61cfb61caa61c5861,
        0xc0761bb661b6561b1461ac461a7461a24619d46198561936618e7618986184a6,
        0x17fc617ae6176061712616c5616786162b615df6159361546614fb614af61463,
        0x61418613cd6138261338612ed612a36125961210611c66117d61134610eb610a,
        0x26105a6101260fca60f8260f3a60ef360eac60e6560e1e60dd760d9160d4b60d,
        0x0560cbf60c7960c3460bef60baa60b6560b2060adc60a9760a5360a0f609cc60,
        0x9886094560902608bf6087c60839607f7607b56077360731606ef606ae6066c6,
        0x062b605ea605a96056960528604e8604a86046860428603e9603a96036a6032b,
        0x602ec602ad6026f60230601f2601b46017660138600fb600bd60080600436000,
        0x65ffc95ff8d5ff505ff145fed85fe9c5fe605fe245fde95fdae5fd725fd375fc,
        0xfc5fcc25fc875fc4d5fc125fbd85fb9e5fb645fb2b5faf15fab85fa7f5fa465f,
        0xa0d5f9d45f99b5f9635f92a5f8f25f8ba5f8825f84a5f8135f7db5f7a45f76d5,
        0xf7355f6ff5f6c85f6915f65b5f6245f5ee5f5b85f5825f54c5f5165f4e15f4ab,
        0x5f4765f4415f40c5f3d75f3a25f36e5f3395f3055f2d15f29d5f2695f2355f20,
        0x15f1ce5f19a5f1675f1345f1015f0ce5f09b5f0685f0365f0035efd15ef9f5ef,
        0x6d5ef3b5ef095eed75eea65ee755ee435ee125ede15edb05ed7f5ed4f5ed1e5e,
        0xcee5ecbd5ec8d5ec5d5ec2d5ebfd5ebce5eb9e5eb6f5eb3f5eb105eae15eab25,
        0xea835ea545ea265e9f75e9c95e99a5e96c5e93e5e9105e8e25e8b45e8875e859,
        0x5e82c5e7ff5e7d25e7a45e7785e74b5e71e5e6f15e6c55e6995e66c5e6405e61,
        0x45e5e85e5bc5e5915e5655e5395e50e5e4e35e4b85e48d5e4625e4375e40c5e3,
        0xe15e3b75e38c5e3625e3385e30e5e2e45e2ba5e2905e2665e23d5e2135e1ea5e,
        0x1c15e1985e16e5e1465e11d5e0f45e0cb5e0a35e07a5e0525e02a5e0025dfda5,
        0xdfb25df8a5df625df3a5df135deeb5dec45de9d5de765de4f5de285de015ddda,
        0x5ddb45dd8d5dd675dd405dd1a5dcf45dcce5dca85dc825dc5c5dc375dc115dbe,
        0xc5dbc65dba15db7c5db575db325db0d5dae85dac35da9f5da7a5da565da325da,
        0x0d5d9e95d9c55d9a15d97d5d95a5d9365d9125d8ef5d8cc5d8a85d8855d8625d,
        0x83f5d81c5d7f95d7d75d7b45d7915d76f5d74d5d72a5d7085d6e65d6c45d6a25,
        0xd6805d65f5d63d5d61c5d5fa5d5d95d5b85d5965d5755d5545d5335d5135d4f2,
        0x5d4d15d4b15d4905d4705d4505d42f5d40f5d3ef5d3cf5d3b05d3905d3705d35,
        0x15d3315d3125d2f25d2d35d2b45d2955d2765d2575d2385d21a5d1fb5d1dd5d1,
        0xbe5d1a05d1825d1635d1455d1275d1095d0ec5d0ce5d0b05d0935d0755d0585d,
        0x03a5d01d5d0005cfe35cfc65cfa95cf8c5cf705cf535cf365cf1a5cefe5cee15,
        0xcec55cea95ce8d5ce715ce555ce395ce1e5ce025cde65cdcb5cdb05cd945cd79,
        0x5cd5e5cd435cd285cd0d5ccf25ccd85ccbd5cca35cc885cc6e5cc545cc395cc1,
        0xf5cc055cbeb5cbd15cbb85cb9e5cb845cb6b5cb515cb385cb1f5cb055caec5ca,
        0xd35caba5caa15ca895ca705ca575ca3f5ca265ca0e5c9f65c9dd5c9c55c9ad5c,
        0x9955c97d5c9655c94e5c9365c91e5c9075c8f05c8d85c8c15c8aa5c8935c87c5,
        0xc8655c84e5c8375c8215c80a5c7f35c7dd5c7c75c7b05c79a5c7845c76e5c758,
        0x5c7425c72c5c7175c7015c6ec5c6d65c6c15c6ab5c6965c6815c66c5c6575c64,
        0x25c62d5c6195c6045c5ef5c5db5c5c65c5b25c59e5c58a5c5765c5625c54e5c5,
        0x3a5c5265c5125c4ff5c4eb5c4d85c4c45c4b15c49e5c48b5c4785c4655c4525c,
        0x43f5c42c5c41a5c4075c3f55c3e25c3d05c3be5c3ab5c3995c3875c3755c3645,
        0xc3525c3405c32f5c31d5c30c5c2fa5c2e95c2d85c2c75c2b65c2a55c2945c283,
        0x5c2725c2625c2515c2415c2305c2205c2105c2005c1f05c1e05c1d05c1c05c1b,
        0x05c1a05c1915c1815c1725c1635c1535c1445c1355c1265c1175c1085c0fa5c0,
        0xeb5c0dc5c0ce5c0bf5c0b15c0a35c0945c0865c0785c06a5c05c5c04f5c0415c,
        0x0335c0265c0185c00b5bffe5bff05bfe35bfd65bfc95bfbc5bfb05bfa35bf965,
        0xbf8a5bf7d5bf715bf645bf585bf4c5bf405bf345bf285bf1c5bf115bf055bef9,
        0x5beee5bee35bed75becc5bec15beb65beab5bea05be955be8a5be805be755be6,
        0xb5be605be565be4c5be425be385be2e5be245be1a5be105be075bdfd5bdf45bd,
        0xea5bde15bdd85bdcf5bdc65bdbd5bdb45bdab5bda25bd9a5bd915bd895bd805b,
        0xd785bd705bd685bd605bd585bd505bd485bd415bd395bd325bd2a5bd235bd1c5,
        0xbd155bd0e5bd075bd005bcf95bcf25bcec5bce55bcdf5bcd85bcd25bccc5bcc6,
        0x5bcc05bcba5bcb45bcae5bca95bca35bc9e5bc985bc935bc8e5bc895bc845bc7,
        0xf5bc7a5bc765bc715bc6c5bc685bc645bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x485bc445bc405bc3d5bc3a5bc365bc335bc305bc2d5bc2a5bc275bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc065bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 141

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
        checkHeight grid (reachTick 79 141) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 141 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 141 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 141 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 141 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 141 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P141
