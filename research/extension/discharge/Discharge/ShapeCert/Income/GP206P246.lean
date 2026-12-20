import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857fa857e7857c88579d8576685724856d78567f8561c855b08553a854b,
        0xd85436853a88531385277851d68512f8508384fd284f1d84e6684daa84cec84c,
        0x2c84b6a84aa5849e084919848528478a846c2845fa8453284469843a2842db84,
        0x2148414f8408a83fc683f0383e4183d8083cc183c0283b4683a8a839d0839178,
        0x3860837aa836f68364383591834e18343383386832db8323183188830e18303c,
        0x82f9882ef582e5482db482d1682c7982bde82b4482aab82a148297e828e98285,
        0x6827c482733826a38261582588824fc82472823e882360822d982253821ce821,
        0x4b820c88204781fc781f4781ec981e4c81dcf81d5481cda81c6181be981b7181,
        0xafb81a8581a118199d8192b818b981848817d881768816fa8168c81620815b48,
        0x1548814de814748140c813a48133c812d6812708120a811a681142810df8107d,
        0x8101b80fba80f5a80efa80e9b80e3c80ddf80d8180d2580cc980c6d80c1380bb,
        0x980b5f80b0680aad80a55809fe809a780951808fb808a680851807fd807a9807,
        0x5680704806b1806608060f805be8056e8051e804cf8048080431803e38039680,
        0x349802fc802b08026480219801ce801848013a800f0800a78005e800157ffcd7,
        0xff867ff3e7fef77feb17fe6a7fe257fddf7fd9a7fd557fd117fccd7fc897fc46,
        0x7fc037fbc07fb7e7fb3c7fafb7fab97fa787fa387f9f77f9b77f9777f9387f8f,
        0x97f8ba7f87c7f83d7f8007f7c27f7857f7487f70b7f6cf7f6927f6577f61b7f5,
        0xe07f5a57f56a7f52f7f4f57f4bb7f4817f4487f40f7f3d67f39d7f3657f32d7f,
        0x2f57f2bd7f2867f24e7f2177f1e17f1aa7f1747f13e7f1087f0d37f09d7f0687,
        0xf0337efff7efca7ef967ef627ef2f7eefb7eec87ee957ee627ee2f7edfd7edca,
        0x7ed987ed667ed357ed037ecd27eca17ec707ec3f7ec0f7ebdf7ebaf7eb7f7eb4,
        0xf7eb207eaf07eac17ea927ea637ea357ea067e9d87e9aa7e97c7e94e7e9217e8,
        0xf47e8c67e8997e86d7e8407e8137e7e77e7bb7e78f7e7637e7377e70c7e6e17e,
        0x6b57e68a7e65f7e6357e60a7e5e07e5b67e58b7e5617e5387e50e7e4e57e4bb7,
        0xe4927e4697e4407e4177e3ef7e3c67e39e7e3767e34e7e3267e2fe7e2d77e2af,
        0x7e2887e2617e2397e2137e1ec7e1c57e19f7e1787e1527e12c7e1067e0e07e0b,
        0xa7e0957e06f7e04a7e0247dfff7dfda7dfb67df917df6c7df487df237deff7de,
        0xdb7deb77de937de6f7de4c7de287de057dde17ddbe7dd9b7dd787dd557dd337d,
        0xd107dced7dccb7dca97dc877dc657dc437dc217dbff7dbdd7dbbc7db9b7db797,
        0xdb587db377db167daf57dad47dab47da937da737da527da327da127d9f27d9d2,
        0x7d9b27d9927d9727d9537d9337d9147d8f57d8d67d8b77d8987d8797d85a7d83,
        0xb7d81d7d7fe7d7e07d7c17d7a37d7857d7677d7497d72b7d70d7d6f07d6d27d6,
        0xb47d6977d67a7d65c7d63f7d6227d6057d5e87d5cc7d5af7d5927d5767d5597d,
        0x53d7d5217d5047d4e87d4cc7d4b07d4947d4797d45d7d4417d4267d40a7d3ef7,
        0xd3d47d3b87d39d7d3827d3677d34c7d3317d3177d2fc7d2e17d2c77d2ac7d292,
        0x7d2787d25e7d2437d2297d20f7d1f57d1dc7d1c27d1a87d18f7d1757d15c7d14,
        0x27d1297d1107d0f67d0dd7d0c47d0ab7d0937d07a7d0617d0487d0307d0177cf,
        0xff7cfe67cfce7cfb67cf9e7cf857cf6d7cf557cf3e7cf267cf0e7cef67cedf7c,
        0xec77ceb07ce987ce817ce697ce527ce3b7ce247ce0d7cdf67cddf7cdc87cdb17,
        0xcd9b7cd847cd6d7cd577cd417cd2a7cd147ccfe7cce77ccd17ccbb7cca57cc8f,
        0x7cc797cc637cc4e7cc387cc227cc0d7cbf77cbe27cbcc7cbb77cba27cb8c7cb7,
        0x77cb627cb4d7cb387cb237cb0e7caf97cae57cad07cabb7caa77ca927ca7e7ca,
        0x697ca557ca417ca2c7ca187ca047c9f07c9dc7c9c87c9b47c9a07c98d7c9797c,
        0x9657c9527c93e7c92b7c9177c9047c8f07c8dd7c8ca7c8b77c8a37c8907c87d7,
        0xc86a7c8577c8457c8327c81f7c80c7c7fa7c7e77c7d57c7c27c7b07c79d7c78b,
        0x7c7797c7667c7547c7427c7307c71e7c70c7c6fa7c6e87c6d67c6c57c6b37c6a,
        0x17c6907c67e7c66d7c65b7c64a7c6387c6277c6167c6047c5f37c5e27c5d17c5,
        0xc07c5af7c59e7c58d7c57c7c56c7c55b7c54a7c53a7c5297c5187c5087c4f87c,
        0x4e77c4d77c4c67c4b67c4a67c4967c4867c4767c4667c4567c4467c4367c4267,
        0xc4167c4067c3f77c3e77c3d87c3c87c3b87c3a97c39a7c38a7c37b7c36c7c35c,
        0x7c34d7c33e7c32f7c3207c3117c3027c2f37c2e47c2d57c2c67c2b87c2a97c29,
        0xa7c28c7c27d7c26f7c2607c2527c2437c2357c2277c2187c20a7c1fc7c1ee7c1,
        0xe07c1d27c1c47c1b67c1a87c19a7c18c7c17e7c1717c1637c1557c1487c13a7c,
        0x12d7c11f7c1127c1047c0f77c0e97c0dc7c0cf7c0c27c0b57c0a77c09a7c08d7,
        0xc0807c0737c0677c05a7c04d7c0407c0337c0277c01a7c00d7c0017bff47bfe8,
        0x7bfdb7bfcf7bfc37bfb67bfaa7bf9e7bf917bf857bf797bf6d7bf617bf557bf4,
        0x97bf3d7bf317bf257bf1a7bf0e7bf027bef67beeb7bedf7bed47bec87bebd7be,
        0xb17bea67be9a7be8f7be847be797be6d7be627be577be4c7be417be367be2b7b,
        0xe207be157be0a7bdff7bdf57bdea7bddf7bdd47bdca7bdbf7bdb57bdaa7bda07,
        0xbd957bd8b7bd817bd767bd6c7bd627bd587bd4d7bd437bd397bd2f7bd257bd1b,
        0x7bd117bd077bcfe7bcf47bcea7bce07bcd67bccd7bcc37bcba7bcb07bca77bc9,
        0xd7bc947bc8a7bc817bc787bc6e7bc657bc5c7bc537bc4a7bc407bc377bc2e7bc,
        0x257bc1c7bc147bc0b7bc027bbf97bbf07bbe87bbdf7bbd67bbce7bbc57bbbd7b,
        0xbb47bbac7bba37bb9b7bb927bb8a7bb827bb7a7bb717bb697bb617bb597bb517,
        0xbb497bb417bb397bb317bb297bb227bb1a7bb127bb0a7bb037bafb7baf37baec,
        0x7bae47badd7bad57bace7bac77babf7bab87bab17baa97baa27ba9b7ba947ba8,
        0xd7ba867ba7f7ba787ba717ba6a7ba637ba5c7ba567ba4f7ba487ba427ba3b7ba,
        0x347ba2e7ba277ba217ba1a7ba147ba0d7ba077ba017b9fb7b9f47b9ee7b9e87b,
        0x9e27b9dc7b9d67b9d07b9ca7b9c47b9be7b9b87b9b27b9ad7b9a77b9a17b99b7,
        0xb9967b9907b98b7b9857b9807b97a7b9757b9707b96a7b9657b9607b95a7b955,
        0x7b9507b94b7b9467b9417b93c7b9377b9327b92d7b9287b9247b91f7b91a7b91,
        0x57b9117b90c7b9087b9037b8ff7b8fa7b8f67b8f17b8ed7b8e97b8e47b8e07b8,
        0xdc7b8d87b8d47b8d07b8cc7b8c87b8c47b8c07b8bc7b8b87b8b47b8b07b8ad7b,
        0x8a97b8a57b8a27b89e7b89a7b8977b8947b8907b88d7b8897b8867b8837b8807,
        0xb87c7b8797b8767b8737b8707b86d7b86a7b8677b8647b8617b85f7b85c7b859,
        0x7b8567b8547b8517b84f7b84c7b84a7b8477b8457b8427b8407b83e7b83c7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8267b8247b8227b8,
        0x217b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80d7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857fd857f0857d8857b38578185745856fd856aa8564d855e685575854fb8547,
        0x9853ef8535d852c58522685182850d88502a84f7784ec184e0784d4a84c8b84b,
        0xca84b0784a428497c848b5847ed847268465d84595844cd844058433e8427784,
        0x1b1840ec8402783f6383ea183de083d2083c6183ba483ae783a2d83973838bb8,
        0x38048374f8369c835ea835398348a833dc8333083285831dc831348308e82fe9,
        0x82f4682ea482e0482d6582cc782c2b82b9082af782a5f829c8829338289f8280,
        0xc8277b826eb8265c825ce82542824b78242d823a48231c82296822118218c821,
        0x09820878200681f8781f0881e8a81e0d81d9281d1781c9d81c2481bad81b3681,
        0xac081a4b819d781964818f18188081810817a081731816c381656815e98157e8,
        0x1513814a981440813d78137081309812a28123d811d88117481111810ae8104c,
        0x80fea80f8a80f2a80eca80e6b80e0d80db080d5380cf780c9b80c4080be580b8,
        0xc80b3280ad980a8180a2a809d38097c80926808d08087c80827807d380780807,
        0x2d806da8068980637805e68059680546804f6804a7804588040a803bd8036f80,
        0x322802d68028a8023f801f3801a98015f80115800cb80082800397fff17ffa97,
        0xff627ff1b7fed47fe8e7fe487fe027fdbd7fd787fd337fcef7fcab7fc687fc24,
        0x7fbe27fb9f7fb5d7fb1b7fada7fa997fa587fa177f9d77f9977f9587f9187f8d,
        0xa7f89b7f85d7f81e7f7e17f7a37f7667f7297f6ed7f6b07f6747f6397f5fd7f5,
        0xc27f5877f54c7f5127f4d87f49e7f4657f42b7f3f27f3b97f3817f3497f3117f,
        0x2d97f2a17f26a7f2337f1fc7f1c57f18f7f1597f1237f0ed7f0b87f0837f04e7,
        0xf0197efe57efb07ef7c7ef487ef157eee17eeae7ee7b7ee487ee167ede37edb1,
        0x7ed7f7ed4e7ed1c7eceb7ecb97ec887ec587ec277ebf77ebc77eb977eb677eb3,
        0x77eb087ead97eaaa7ea7b7ea4c7ea1d7e9ef7e9c17e9937e9657e9387e90a7e8,
        0xdd7e8b07e8837e8567e82a7e7fd7e7d17e7a57e7797e74d7e7227e6f67e6cb7e,
        0x6a07e6757e64a7e61f7e5f57e5cb7e5a07e5767e54d7e5237e4f97e4d07e4a77,
        0xe47e7e4557e42c7e4037e3db7e3b27e38a7e3627e33a7e3127e2ea7e2c37e29b,
        0x7e2747e24d7e2267e1ff7e1d87e1b27e18b7e1657e13f7e1197e0f37e0cd7e0a,
        0x77e0827e05c7e0377e0127dfed7dfc87dfa37df7e7df5a7df357df117deed7de,
        0xc97dea57de817de5d7de3a7de167ddf37ddd07ddad7dd8a7dd677dd447dd217d,
        0xcff7dcdc7dcba7dc987dc767dc547dc327dc107dbee7dbcd7dbab7db8a7db697,
        0xdb477db267db057dae57dac47daa37da837da627da427da227da027d9e27d9c2,
        0x7d9a27d9827d9637d9437d9247d9047d8e57d8c67d8a77d8887d8697d84a7d82,
        0xc7d80d7d7ef7d7d07d7b27d7947d7767d7587d73a7d71c7d6fe7d6e17d6c37d6,
        0xa67d6887d66b7d64e7d6317d6147d5f77d5da7d5bd7d5a17d5847d5677d54b7d,
        0x52f7d5127d4f67d4da7d4be7d4a27d4867d46b7d44f7d4337d4187d3fd7d3e17,
        0xd3c67d3ab7d3907d3757d35a7d33f7d3247d3097d2ef7d2d47d2ba7d29f7d285,
        0x7d26b7d2507d2367d21c7d2027d1e97d1cf7d1b57d19b7d1827d1687d14f7d13,
        0x67d11c7d1037d0ea7d0d17d0b87d09f7d0867d06d7d0557d03c7d0237d00b7cf,
        0xf37cfda7cfc27cfaa7cf927cf797cf617cf4a7cf327cf1a7cf027ceea7ced37c,
        0xebb7cea47ce8c7ce757ce5e7ce477ce307ce187ce017cdea7cdd47cdbd7cda67,
        0xcd8f7cd797cd627cd4c7cd357cd1f7cd097ccf27ccdc7ccc67ccb07cc9a7cc84,
        0x7cc6e7cc587cc437cc2d7cc177cc027cbec7cbd77cbc27cbac7cb977cb827cb6,
        0xd7cb587cb437cb2e7cb197cb047caef7cada7cac67cab17ca9d7ca887ca747ca,
        0x5f7ca4b7ca377ca227ca0e7c9fa7c9e67c9d27c9be7c9aa7c9977c9837c96f7c,
        0x95b7c9487c9347c9217c90d7c8fa7c8e77c8d37c8c07c8ad7c89a7c8877c8747,
        0xc8617c84e7c83b7c8287c8167c8037c7f07c7de7c7cb7c7b97c7a67c7947c782,
        0x7c7707c75d7c74b7c7397c7277c7157c7037c6f17c6df7c6ce7c6bc7c6aa7c69,
        0x87c6877c6757c6647c6527c6417c6307c61e7c60d7c5fc7c5eb7c5da7c5c97c5,
        0xb87c5a77c5967c5857c5747c5637c5537c5427c5317c5217c5107c5007c4ef7c,
        0x4df7c4cf7c4be7c4ae7c49e7c48e7c47e7c46e7c45e7c44e7c43e7c42e7c41e7,
        0xc40e7c3ff7c3ef7c3df7c3d07c3c07c3b17c3a17c3927c3837c3737c3647c355,
        0x7c3467c3367c3277c3187c3097c2fa7c2eb7c2dd7c2ce7c2bf7c2b07c2a27c29,
        0x37c2847c2767c2677c2597c24a7c23c7c22e7c2207c2117c2037c1f57c1e77c1,
        0xd97c1cb7c1bd7c1af7c1a17c1937c1857c1777c16a7c15c7c14e7c1417c1337c,
        0x1267c1187c10b7c0fd7c0f07c0e37c0d67c0c87c0bb7c0ae7c0a17c0947c0877,
        0xc07a7c06d7c0607c0537c0467c03a7c02d7c0207c0147c0077bffb7bfee7bfe2,
        0x7bfd57bfc97bfbc7bfb07bfa47bf987bf8b7bf7f7bf737bf677bf5b7bf4f7bf4,
        0x37bf377bf2b7bf207bf147bf087befc7bef17bee57bed97bece7bec27beb77be,
        0xab7bea07be957be897be7e7be737be687be5d7be517be467be3b7be307be257b,
        0xe1a7be107be057bdfa7bdef7bde57bdda7bdcf7bdc57bdba7bdaf7bda57bd9b7,
        0xbd907bd867bd7b7bd717bd677bd5d7bd527bd487bd3e7bd347bd2a7bd207bd16,
        0x7bd0c7bd027bcf97bcef7bce57bcdb7bcd27bcc87bcbe7bcb57bcab7bca27bc9,
        0x87bc8f7bc867bc7c7bc737bc6a7bc607bc577bc4e7bc457bc3c7bc337bc2a7bc,
        0x217bc187bc0f7bc067bbfd7bbf57bbec7bbe37bbdb7bbd27bbc97bbc17bbb87b,
        0xbb07bba77bb9f7bb977bb8e7bb867bb7e7bb767bb6d7bb657bb5d7bb557bb4d7,
        0xbb457bb3d7bb357bb2d7bb257bb1e7bb167bb0e7bb067baff7baf77baf07bae8,
        0x7bae17bad97bad27baca7bac37babc7bab47baad7baa67ba9f7ba987ba907ba8,
        0x97ba827ba7b7ba747ba6e7ba677ba607ba597ba527ba4c7ba457ba3e7ba387ba,
        0x317ba2a7ba247ba1d7ba177ba117ba0a7ba047b9fe7b9f77b9f17b9eb7b9e57b,
        0x9df7b9d97b9d37b9cd7b9c77b9c17b9bb7b9b57b9af7b9aa7b9a47b99e7b9997,
        0xb9937b98d7b9887b9827b97d7b9787b9727b96d7b9687b9627b95d7b9587b953,
        0x7b94e7b9487b9437b93e7b9397b9357b9307b92b7b9267b9217b91c7b9187b91,
        0x37b90e7b90a7b9057b9017b8fc7b8f87b8f37b8ef7b8eb7b8e67b8e27b8de7b8,
        0xda7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8ba7b8b67b8b27b8ae7b8ab7b,
        0x8a77b8a37b8a07b89c7b8997b8957b8927b88e7b88b7b8887b8847b8817b87e7,
        0xb87b7b8787b8757b8727b86f7b86c7b8697b8667b8637b8607b85d7b85b7b858,
        0x7b8557b8537b8507b84d7b84b7b8487b8467b8447b8417b83f7b83d7b83b7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b81a7b8187b8177b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 246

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
        checkHeight grid (reachTick 206 246) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P246
