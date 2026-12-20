import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086fe886fa286f2f86e9186dcb86ce486bda86ab78697b8682b866cb8656,
        0x0863ea8626d860ea85f6685de085c5c85ad885956857d985660854ea85379852,
        0x0e850a884f4784ded84c9784b47849fd848b98477a846418450d843de842b584,
        0x1918407283f5783e4183d3083c2483b1c83a18839188381d8372683632835428,
        0x34568336d83289831a7830c982fed82f1582e4182d6f82ca082bd482b0b82a44,
        0x82980828bf828008274482689825d28251d82469823b98230a8225d821b28210,
        0xa8206381fbe81f1b81e7a81ddb81d3e81ca281c0881b6f81ad881a43819af819,
        0x1d8188d817fd81770816e381658815cf81546814bf8143a813b581332812b081,
        0x22f811b081131810b48103880fbc80f4280ec980e5280ddb80d6580cf080c7c8,
        0x0c0980b9780b2680ab680a46809d88096a808fe8089280827807bd80754806eb,
        0x806838061d805b680551804ec8048880425803c380361803008029f80240801e,
        0x18018280124800c78006b8000f7ffb47ff597feff7fea67fe4d7fdf57fd9d7fd,
        0x467fcef7fc997fc447fbef7fb9b7fb477faf37faa17fa4e7f9fc7f9ab7f95a7f,
        0x90a7f8ba7f86b7f81c7f7cd7f77f7f7327f6e57f6987f64c7f6007f5b57f56a7,
        0xf5207f4d67f48c7f4437f3fa7f3b27f36a7f3227f2db7f2947f24d7f2077f1c1,
        0x7f17c7f1377f0f37f0ae7f06a7f0277efe47efa17ef5e7ef1c7eeda7ee997ee5,
        0x77ee177edd67ed967ed567ed167ecd77ec987ec5a7ec1b7ebdd7eb9f7eb627eb,
        0x257eae87eaab7ea6f7ea337e9f77e9bc7e9817e9467e90b7e8d17e8977e85d7e,
        0x8247e7ea7e7b17e7787e7407e7087e6d07e6987e6607e6297e5f27e5bb7e5857,
        0xe54f7e5187e4e37e4ad7e4787e4427e40e7e3d97e3a47e3707e33c7e3087e2d5,
        0x7e2a17e26e7e23b7e2097e1d67e1a47e1727e1407e10e7e0dc7e0ab7e07a7e04,
        0x97e0187dfe87dfb87df887df587df287def87dec97de9a7de6b7de3c7de0d7dd,
        0xdf7ddb17dd827dd557dd277dcf97dccc7dc9f7dc727dc457dc187dbec7dbbf7d,
        0xb937db677db3b7db0f7dae47dab87da8d7da627da377da0d7d9e27d9b77d98d7,
        0xd9637d9397d90f7d8e67d8bc7d8937d86a7d8407d8187d7ef7d7c67d79e7d775,
        0x7d74d7d7257d6fd7d6d57d6ae7d6867d65f7d6387d6117d5ea7d5c37d59c7d57,
        0x67d54f7d5297d5037d4dd7d4b77d4917d46b7d4467d4207d3fb7d3d67d3b17d3,
        0x8c7d3677d3437d31e7d2fa7d2d67d2b17d28d7d2697d2467d2227d1fe7d1db7d,
        0x1b87d1947d1717d14e7d12c7d1097d0e67d0c47d0a17d07f7d05d7d03b7d0197,
        0xcff77cfd57cfb37cf927cf707cf4f7cf2e7cf0d7ceec7cecb7ceaa7ce897ce69,
        0x7ce487ce287ce087cde77cdc77cda77cd877cd687cd487cd287cd097cce97ccc,
        0xa7ccab7cc8c7cc6d7cc4e7cc2f7cc107cbf27cbd37cbb57cb967cb787cb5a7cb,
        0x3c7cb1e7cb007cae27cac57caa77ca897ca6c7ca4f7ca317ca147c9f77c9da7c,
        0x9bd7c9a07c9847c9677c94a7c92e7c9127c8f57c8d97c8bd7c8a17c8857c8697,
        0xc84d7c8317c8167c7fa7c7df7c7c37c7a87c78d7c7727c7567c73b7c7207c706,
        0x7c6eb7c6d07c6b67c69b7c6817c6667c64c7c6327c6187c5fd7c5e37c5c97c5b,
        0x07c5967c57c7c5637c5497c5307c5167c4fd7c4e47c4ca7c4b17c4987c47f7c4,
        0x667c44d7c4357c41c7c4037c3eb7c3d27c3ba7c3a27c3897c3717c3597c3417c,
        0x3297c3117c2f97c2e17c2ca7c2b27c29b7c2837c26c7c2547c23d7c2267c20e7,
        0xc1f77c1e07c1c97c1b27c19c7c1857c16e7c1577c1417c12a7c1147c0fd7c0e7,
        0x7c0d17c0ba7c0a47c08e7c0787c0627c04c7c0367c0217c00b7bff57bfe07bfc,
        0xa7bfb57bf9f7bf8a7bf757bf5f7bf4a7bf357bf207bf0b7bef67bee17becc7be,
        0xb87bea37be8e7be7a7be657be517be3c7be287be147bdff7bdeb7bdd77bdc37b,
        0xdaf7bd9b7bd877bd737bd5f7bd4c7bd387bd247bd117bcfd7bcea7bcd77bcc37,
        0xbcb07bc9d7bc897bc767bc637bc507bc3d7bc2a7bc177bc057bbf27bbdf7bbcd,
        0x7bbba7bba77bb957bb827bb707bb5e7bb4b7bb397bb277bb157bb037baf17bad,
        0xf7bacd7babb7baa97ba987ba867ba747ba637ba517ba3f7ba2e7ba1d7ba0b7b9,
        0xfa7b9e97b9d77b9c67b9b57b9a47b9937b9827b9717b9607b94f7b93f7b92e7b,
        0x91d7b90d7b8fc7b8ec7b8db7b8cb7b8ba7b8aa7b89a7b8897b8797b8697b8597,
        0xb8497b8397b8297b8197b8097b7f97b7ea7b7da7b7ca7b7bb7b7ab7b79b7b78c,
        0x7b77c7b76d7b75e7b74e7b73f7b7307b7217b7127b7037b6f37b6e47b6d67b6c,
        0x77b6b87b6a97b69a7b68b7b67d7b66e7b6607b6517b6437b6347b6267b6177b6,
        0x097b5fb7b5ec7b5de7b5d07b5c27b5b47b5a67b5987b58a7b57c7b56e7b5617b,
        0x5537b5457b5377b52a7b51c7b50f7b5017b4f47b4e67b4d97b4cc7b4be7b4b17,
        0xb4a47b4977b48a7b47c7b46f7b4627b4557b4497b43c7b42f7b4227b4157b409,
        0x7b3fc7b3ef7b3e37b3d67b3ca7b3bd7b3b17b3a57b3987b38c7b3807b3747b36,
        0x77b35b7b34f7b3437b3377b32b7b31f7b3137b3087b2fc7b2f07b2e47b2d97b2,
        0xcd7b2c17b2b67b2aa7b29f7b2937b2887b27d7b2717b2667b25b7b2507b2447b,
        0x2397b22e7b2237b2187b20d7b2027b1f77b1ed7b1e27b1d77b1cc7b1c27b1b77,
        0xb1ac7b1a27b1977b18d7b1827b1787b16e7b1637b1597b14f7b1457b13a7b130,
        0x7b1267b11c7b1127b1087b0fe7b0f47b0ea7b0e17b0d77b0cd7b0c37b0ba7b0b,
        0x07b0a77b09d7b0947b08a7b0817b0777b06e7b0657b05b7b0527b0497b0407b0,
        0x377b02d7b0247b01b7b0127b0097b0017aff87afef7afe67afdd7afd57afcc7a,
        0xfc37afbb7afb27afaa7afa17af997af907af887af807af777af6f7af677af5f7,
        0xaf577af4e7af467af3e7af367af2e7af277af1f7af177af0f7af077af007aef8,
        0x7aef07aee97aee17aeda7aed27aecb7aec37aebc7aeb47aead7aea67ae9f7ae9,
        0x77ae907ae897ae827ae7b7ae747ae6d7ae667ae5f7ae587ae527ae4b7ae447ae,
        0x3d7ae377ae307ae297ae237ae1c7ae167ae107ae097ae037adfc7adf67adf07a,
        0xdea7ade47addd7add77add17adcb7adc57adbf7adb97adb37adae7ada87ada27,
        0xad9c7ad977ad917ad8b7ad867ad807ad7b7ad757ad707ad6b7ad657ad607ad5b,
        0x7ad567ad507ad4b7ad467ad417ad3c7ad377ad327ad2d7ad287ad237ad1f7ad1,
        0xa7ad157ad107ad0c7ad077ad037acfe7acfa7acf57acf17acec7ace87ace47ac,
        0xdf7acdb7acd77acd37accf7accb7acc77acc37acbf7acbb7acb77acb37acaf7a,
        0xcac7aca87aca47aca17ac9d7ac997ac967ac927ac8f7ac8c7ac887ac857ac827,
        0xac7e7ac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5d7ac5b,
        0x7ac587ac557ac537ac507ac4d7ac4b7ac487ac467ac447ac417ac3f7ac3d7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac257ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86ff486fc586f6886edf86e2d86d5686c5d86b4686a17868d18677986613864a,
        0x286329861a98602585ea085d1b85b9785a14858958571a855a28542f852c1851,
        0x5984ff684e9884d4084bed84aa08495984818846dc845a584474843488422184,
        0x10083fe383ecb83db783ca983b9f83a99839978389a837a0836ab835b9834cb8,
        0x33e1832fa83217831378305a82f8182eaa82dd782d0782c3982b6f82aa7829e1,
        0x8291f8285f827a1826e68262d82577824c28241082361822b3822078215e820b,
        0x68201081f6c81eca81e2a81d8c81cef81c5481bbb81b2381a8d819f981966818,
        0xd581845817b6817298169d816138158a815038147c813f781373812f18126f81,
        0x1ef81170810f28107580ffa80f7f80f0680e8d80e1680d9f80d2a80cb680c428,
        0x0bd080b5e80aee80a7e80a0f809a180934808c88085c807f2807888071f806b7,
        0x80650805e9805838051e804ba80457803f48039280330802cf8026f80210801b,
        0x180153800f6800998003d7ffe17ff867ff2c7fed27fe797fe217fdc97fd717fd,
        0x1a7fcc47fc6e7fc197fbc57fb707fb1d7faca7fa777fa257f9d47f9837f9327f,
        0x8e27f8927f8437f7f57f7a67f7597f70b7f6be7f6727f6267f5db7f58f7f5457,
        0xf4fb7f4b17f4677f41e7f3d67f38d7f3467f2fe7f2b77f2707f22a7f1e47f19f,
        0x7f15a7f1157f0d07f08c7f0487f0057efc27ef7f7ef3d7eefb7eeb97ee787ee3,
        0x77edf67edb67ed767ed367ecf77ecb87ec797ec3a7ebfc7ebbe7eb817eb437eb,
        0x067eaca7ea8d7ea517ea157e9da7e99e7e9637e9297e8ee7e8b47e87a7e8407e,
        0x8077e7ce7e7957e75c7e7247e6ec7e6b47e67c7e6457e60e7e5d77e5a07e56a7,
        0xe5337e4fd7e4c87e4927e45d7e4287e3f37e3bf7e38a7e3567e3227e2ef7e2bb,
        0x7e2887e2557e2227e1ef7e1bd7e18b7e1597e1277e0f57e0c47e0937e0627e03,
        0x17e0007dfd07dfa07df6f7df407df107dee17deb17de827de537de257ddf67dd,
        0xc87dd997dd6b7dd3e7dd107dce37dcb57dc887dc5b7dc2e7dc027dbd57dba97d,
        0xb7d7db517db257dafa7dace7daa37da787da4d7da227d9f77d9cd7d9a27d9787,
        0xd94e7d9247d8fa7d8d17d8a77d87e7d8557d82c7d8037d7da7d7b27d7897d761,
        0x7d7397d7117d6e97d6c17d69a7d6727d64b7d6247d5fd7d5d67d5af7d5897d56,
        0x27d53c7d5167d4f07d4ca7d4a47d47e7d4597d4337d40e7d3e97d3c47d39f7d3,
        0x7a7d3557d3307d30c7d2e87d2c37d29f7d27b7d2587d2347d2107d1ed7d1c97d,
        0x1a67d1837d1607d13d7d11a7d0f77d0d57d0b27d0907d06e7d04c7d02a7d0087,
        0xcfe67cfc47cfa37cf817cf607cf3e7cf1d7cefc7cedb7ceba7ce9a7ce797ce58,
        0x7ce387ce187cdf77cdd77cdb77cd977cd787cd587cd387cd197ccf97ccda7ccb,
        0xb7cc9b7cc7c7cc5d7cc3f7cc207cc017cbe27cbc47cba67cb877cb697cb4b7cb,
        0x2d7cb0f7caf17cad37cab67ca987ca7b7ca5d7ca407ca237ca067c9e97c9cc7c,
        0x9af7c9927c9757c9597c93c7c9207c9037c8e77c8cb7c8af7c8937c8777c85b7,
        0xc83f7c8247c8087c7ec7c7d17c7b67c79a7c77f7c7647c7497c72e7c7137c6f8,
        0x7c6de7c6c37c6a87c68e7c6737c6597c63f7c6257c60a7c5f07c5d67c5bd7c5a,
        0x37c5897c56f7c5567c53c7c5237c5097c4f07c4d77c4be7c4a57c48c7c4737c4,
        0x5a7c4417c4287c4107c3f77c3df7c3c67c3ae7c3967c37d7c3657c34d7c3357c,
        0x31d7c3057c2ed7c2d67c2be7c2a67c28f7c2777c2607c2497c2317c21a7c2037,
        0xc1ec7c1d57c1be7c1a77c1907c1797c1637c14c7c1357c11f7c1097c0f27c0dc,
        0x7c0c67c0af7c0997c0837c06d7c0577c0417c02c7c0167c0007bfeb7bfd57bfb,
        0xf7bfaa7bf957bf7f7bf6a7bf557bf407bf2b7bf167bf017beec7bed77bec27be,
        0xad7be997be847be6f7be5b7be467be327be1e7be0a7bdf57bde17bdcd7bdb97b,
        0xda57bd917bd7d7bd697bd567bd427bd2e7bd1b7bd077bcf47bce07bccd7bcba7,
        0xbca67bc937bc807bc6d7bc5a7bc477bc347bc217bc0e7bbfb7bbe97bbd67bbc3,
        0x7bbb17bb9e7bb8c7bb797bb677bb557bb427bb307bb1e7bb0c7bafa7bae87bad,
        0x67bac47bab27baa07ba8f7ba7d7ba6b7ba5a7ba487ba377ba257ba147ba037b9,
        0xf17b9e07b9cf7b9be7b9ad7b99c7b98b7b97a7b9697b9587b9477b9367b9267b,
        0x9157b9047b8f47b8e37b8d37b8c27b8b27b8a27b8927b8817b8717b8617b8517,
        0xb8417b8317b8217b8117b8017b7f17b7e27b7d27b7c27b7b37b7a37b7947b784,
        0x7b7757b7657b7567b7477b7387b7287b7197b70a7b6fb7b6ec7b6dd7b6ce7b6b,
        0xf7b6b07b6a27b6937b6847b6757b6677b6587b64a7b63b7b62d7b61e7b6107b6,
        0x027b5f47b5e57b5d77b5c97b5bb7b5ad7b59f7b5917b5837b5757b5677b55a7b,
        0x54c7b53e7b5317b5237b5157b5087b4fa7b4ed7b4e07b4d27b4c57b4b87b4aa7,
        0xb49d7b4907b4837b4767b4697b45c7b44f7b4427b4357b4287b41c7b40f7b402,
        0x7b3f67b3e97b3dd7b3d07b3c47b3b77b3ab7b39e7b3927b3867b37a7b36d7b36,
        0x17b3557b3497b33d7b3317b3257b3197b30d7b3027b2f67b2ea7b2de7b2d37b2,
        0xc77b2bc7b2b07b2a57b2997b28e7b2827b2777b26c7b2607b2557b24a7b23f7b,
        0x2347b2297b21e7b2137b2087b1fd7b1f27b1e77b1dc7b1d27b1c77b1bc7b1b27,
        0xb1a77b19d7b1927b1887b17d7b1737b1697b15e7b1547b14a7b1407b1357b12b,
        0x7b1217b1177b10d7b1037b0f97b0ef7b0e67b0dc7b0d27b0c87b0bf7b0b57b0a,
        0xb7b0a27b0987b08f7b0857b07c7b0737b0697b0607b0577b04d7b0447b03b7b0,
        0x327b0297b0207b0177b00e7b0057affc7aff37afea7afe27afd97afd07afc87a,
        0xfbf7afb67afae7afa57af9d7af957af8c7af847af7c7af737af6b7af637af5b7,
        0xaf537af4a7af427af3a7af327af2b7af237af1b7af137af0b7af037aefc7aef4,
        0x7aeec7aee57aedd7aed67aece7aec77aebf7aeb87aeb17aea97aea27ae9b7ae9,
        0x47ae8d7ae867ae7f7ae787ae717ae6a7ae637ae5c7ae557ae4e7ae477ae417ae,
        0x3a7ae337ae2d7ae267ae207ae197ae137ae0c7ae067ae007adf97adf37aded7a,
        0xde77ade07adda7add47adce7adc87adc27adbc7adb67adb17adab7ada57ad9f7,
        0xad9a7ad947ad8e7ad897ad837ad7e7ad787ad737ad6d7ad687ad637ad5d7ad58,
        0x7ad537ad4e7ad497ad447ad3f7ad397ad357ad307ad2b7ad267ad217ad1c7ad1,
        0x77ad137ad0e7ad097ad057ad007acfc7acf77acf37acef7acea7ace67ace27ac,
        0xdd7acd97acd57acd17accd7acc97acc57acc17acbd7acb97acb57acb17acad7a,
        0xcaa7aca67aca27ac9f7ac9b7ac987ac947ac917ac8d7ac8a7ac877ac837ac807,
        0xac7d7ac7a7ac767ac737ac707ac6d7ac6a7ac677ac647ac627ac5f7ac5c7ac59,
        0x7ac577ac547ac517ac4f7ac4c7ac4a7ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 252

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
        checkHeight grid (reachTick 203 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P252
