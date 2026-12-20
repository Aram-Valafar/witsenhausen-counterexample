import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P237

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000833fe833f7833eb833da833c5833ac8338d8336b8334483318832e9832b,
        0x58327e8324283203831c08317a83130830e3830928303f82fe982f9082f3482e,
        0xd582e7582e1282dad82d4582cdc82c7182c0582b9682b2782ab582a43829cf82,
        0x95b828e58286e827f78277f827068268d82613825988251d824a282427823ab8,
        0x232f822b382237821bb8213f820c38204781fcb81f5081ed481e5981dde81d63,
        0x81ce981c6f81bf581b7c81b0381a8a81a128199a81923818ad81836817c08174,
        0xb816d681662815ee8157b815088149681424813b381343812d381263811f5811,
        0x8681119810ab8103f80fd380f6780efd80e9280e2980dc080d5780cef80c8880,
        0xc2180bba80b5580aef80a8b80a27809c380960808fe8089c8083b807da8077a8,
        0x071a806bb8065c805fe805a080543804e78048a8042f803d4803798031f802c6,
        0x8026d80214801bc801648010d800b6800608000b7ffb57ff607ff0c7feb87fe6,
        0x57fe127fdbf7fd6d7fd1b7fcca7fc797fc297fbd97fb897fb3a7faeb7fa9d7fa,
        0x4f7fa017f9b47f9677f91b7f8cf7f8847f8387f7ee7f7a37f7597f70f7f6c67f,
        0x67d7f6357f5ec7f5a47f55d7f5167f4cf7f4887f4427f3fd7f3b77f3727f32d7,
        0xf2e97f2a57f2617f21d7f1da7f1977f1557f1137f0d17f08f7f04e7f00d7efcc,
        0x7ef8c7ef4c7ef0c7eecc7ee8d7ee4e7ee107edd17ed937ed557ed187ecdb7ec9,
        0xe7ec617ec257ebe87ebad7eb717eb367eafa7eac07ea857ea4b7ea107e9d77e9,
        0x9d7e9647e92b7e8f27e8b97e8817e8497e8117e7d97e7a27e76a7e7337e6fd7e,
        0x6c67e6907e65a7e6247e5ee7e5b97e5847e54f7e51a7e4e57e4b17e47d7e4497,
        0xe4157e3e27e3af7e37b7e3497e3167e2e37e2b17e27f7e24d7e21b7e1ea7e1b9,
        0x7e1877e1567e1267e0f57e0c57e0957e0657e0357e0057dfd67dfa67df777df4,
        0x87df1a7deeb7debd7de8e7de607de327de057ddd77ddaa7dd7d7dd507dd237dc,
        0xf67dcc97dc9d7dc717dc457dc197dbed7dbc17db967db6b7db407db157daea7d,
        0xabf7da957da6a7da407da167d9ec7d9c27d9997d96f7d9467d91d7d8f47d8cb7,
        0xd8a27d8797d8517d8287d8007d7d87d7b07d7887d7617d7397d7127d6eb7d6c3,
        0x7d69c7d6767d64f7d6287d6027d5db7d5b57d58f7d5697d5437d51e7d4f87d4d,
        0x37d4ad7d4887d4637d43e7d4197d3f47d3d07d3ab7d3877d3637d33e7d31a7d2,
        0xf77d2d37d2af7d28c7d2687d2457d2227d1fe7d1db7d1b97d1967d1737d1517d,
        0x12e7d10c7d0ea7d0c77d0a57d0837d0627d0407d01e7cffd7cfdc7cfba7cf997,
        0xcf787cf577cf367cf157cef57ced47ceb47ce937ce737ce537ce337ce137cdf3,
        0x7cdd37cdb47cd947cd757cd557cd367cd177ccf87ccd97ccba7cc9b7cc7c7cc5,
        0xd7cc3f7cc217cc027cbe47cbc67cba87cb8a7cb6c7cb4e7cb307cb127caf57ca,
        0xd77caba7ca9d7ca807ca627ca457ca287ca0c7c9ef7c9d27c9b67c9997c97d7c,
        0x9607c9447c9287c90c7c8f07c8d47c8b87c89c7c8807c8657c8497c82e7c8127,
        0xc7f77c7dc7c7c17c7a57c78b7c7707c7557c73a7c71f7c7057c6ea7c6d07c6b5,
        0x7c69b7c6817c6677c64d7c6337c6197c5ff7c5e57c5cb7c5b27c5987c57f7c56,
        0x57c54c7c5337c5197c5007c4e77c4ce7c4b57c49c7c4847c46b7c4527c43a7c4,
        0x217c4097c3f07c3d87c3c07c3a87c3907c3787c3607c3487c3307c3187c3017c,
        0x2e97c2d17c2ba7c2a27c28b7c2747c25d7c2457c22e7c2177c2007c1e97c1d37,
        0xc1bc7c1a57c18e7c1787c1617c14b7c1357c11e7c1087c0f27c0dc7c0c57c0af,
        0x7c0997c0847c06e7c0587c0427c02d7c0177c0017bfec7bfd77bfc17bfac7bf9,
        0x77bf817bf6c7bf577bf427bf2d7bf187bf047beef7beda7bec57beb17be9c7be,
        0x887be737be5f7be4b7be367be227be0e7bdfa7bde67bdd27bdbe7bdaa7bd967b,
        0xd837bd6f7bd5b7bd487bd347bd217bd0d7bcfa7bce77bcd37bcc07bcad7bc9a7,
        0xbc877bc747bc617bc4e7bc3b7bc287bc167bc037bbf07bbde7bbcb7bbb97bba6,
        0x7bb947bb827bb6f7bb5d7bb4b7bb397bb277bb157bb037baf17badf7bacd7bab,
        0xb7baaa7ba987ba867ba757ba637ba527ba407ba2f7ba1e7ba0d7b9fb7b9ea7b9,
        0xd97b9c87b9b77b9a67b9957b9847b9737b9637b9527b9417b9317b9207b90f7b,
        0x8ff7b8ee7b8de7b8ce7b8bd7b8ad7b89d7b88d7b87d7b86d7b85d7b84d7b83d7,
        0xb82d7b81d7b80d7b7fd7b7ee7b7de7b7cf7b7bf7b7af7b7a07b7917b7817b772,
        0x7b7637b7537b7447b7357b7267b7177b7087b6f97b6ea7b6db7b6cc7b6bd7b6a,
        0xf7b6a07b6917b6837b6747b6667b6577b6497b63a7b62c7b61e7b60f7b6017b5,
        0xf37b5e57b5d77b5c97b5bb7b5ad7b59f7b5917b5837b5757b5677b55a7b54c7b,
        0x53e7b5317b5237b5167b5087b4fb7b4ee7b4e07b4d37b4c67b4b97b4ab7b49e7,
        0xb4917b4847b4777b46a7b45d7b4507b4447b4377b42a7b41d7b4117b4047b3f8,
        0x7b3eb7b3df7b3d27b3c67b3b97b3ad7b3a17b3947b3887b37c7b3707b3647b35,
        0x87b34c7b3407b3347b3287b31c7b3107b3057b2f97b2ed7b2e17b2d67b2ca7b2,
        0xbf7b2b37b2a87b29c7b2917b2867b27a7b26f7b2647b2597b24e7b2437b2387b,
        0x22c7b2227b2177b20c7b2017b1f67b1eb7b1e07b1d67b1cb7b1c07b1b67b1ab7,
        0xb1a17b1967b18c7b1827b1777b16d7b1637b1587b14e7b1447b13a7b1307b126,
        0x7b11c7b1127b1087b0fe7b0f47b0ea7b0e17b0d77b0cd7b0c37b0ba7b0b07b0a,
        0x77b09d7b0947b08a7b0817b0787b06e7b0657b05c7b0537b0497b0407b0377b0,
        0x2e7b0257b01c7b0137b00a7b0017aff97aff07afe77afde7afd67afcd7afc47a,
        0xfbc7afb37afab7afa27af9a7af927af897af817af797af717af687af607af587,
        0xaf507af487af407af387af307af287af207af197af117af097af017aefa7aef2,
        0x7aeea7aee37aedb7aed47aecd7aec57aebe7aeb67aeaf7aea87aea17ae9a7ae9,
        0x27ae8b7ae847ae7d7ae767ae6f7ae687ae617ae5b7ae547ae4d7ae467ae407ae,
        0x397ae327ae2c7ae257ae1f7ae187ae127ae0c7ae057adff7adf97adf27adec7a,
        0xde67ade07adda7add47adce7adc87adc27adbc7adb67adb07adaa7ada57ad9f7,
        0xad997ad947ad8e7ad897ad837ad7e7ad787ad737ad6d7ad687ad637ad5d7ad58,
        0x7ad537ad4e7ad497ad447ad3f7ad3a7ad357ad307ad2b7ad267ad217ad1c7ad1,
        0x87ad137ad0e7ad0a7ad057ad017acfc7acf87acf37acef7aceb7ace67ace27ac,
        0xde7acda7acd57acd17accd7acc97acc57acc17acbd7acb97acb67acb27acae7a,
        0xcaa7aca77aca37ac9f7ac9c7ac987ac957ac917ac8e7ac8b7ac877ac847ac817,
        0xac7d7ac7a7ac777ac747ac717ac6e7ac6b7ac687ac657ac627ac5f7ac5d7ac5a,
        0x7ac577ac557ac527ac4f7ac4d7ac4a7ac487ac457ac437ac417ac3e7ac3c7ac3,
        0xa7ac387ac367ac347ac317ac2f7ac2d7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x833ff833fa833f1833e2833d0833b88339c8337c833578332e83301832cf8329,
        0xa8326083223831e28319d8315583109830ba830688301482fbc82f6282f0482e,
        0xa582e4382ddf82d7982d1082ca682c3b82bcd82b5e82aee82a7c82a098299582,
        0x920828aa82832827bb82742826c98264f825d58255a824df82464823e98236d8,
        0x22f182275821f98217d82101820858200981f8d81f1281e9681e1b81da081d26,
        0x81cac81c3281bb881b3f81ac681a4e819d68195f818e881871817fb817858171,
        0x08169c81628815b481541814cf8145d813ec8137b8130b8129b8122c811bd811,
        0x4f810e2810758100980f9d80f3280ec780e5d80df480d8b80d2380cbb80c5480,
        0xbed80b8780b2280abd80a59809f5809928092f808cd8086b8080a807aa8074a8,
        0x06ea8068b8062d805cf8057280515804b88045d80401803a68034c802f280299,
        0x80240801e88019080139800e28008b800357ffe07ff8b7ff367fee27fe8e7fe3,
        0xb7fde87fd967fd447fcf27fca17fc517fc017fbb17fb617fb127fac47fa767fa,
        0x287f9db7f98e7f9417f8f57f8a97f85e7f8137f7c87f77e7f7347f6eb7f6a27f,
        0x6597f6107f5c87f5817f5397f4f27f4ac7f4657f41f7f3da7f3947f3507f30b7,
        0xf2c77f2837f23f7f1fc7f1b97f1767f1347f0f27f0b07f06e7f02d7efec7efac,
        0x7ef6c7ef2c7eeec7eead7ee6e7ee2f7edf07edb27ed747ed377ecf97ecbc7ec7,
        0xf7ec437ec067ebca7eb8f7eb537eb187eadd7eaa27ea687ea2d7e9f47e9ba7e9,
        0x807e9477e90e7e8d57e89d7e8657e82d7e7f57e7bd7e7867e74f7e7187e6e17e,
        0x6ab7e6757e63f7e6097e5d47e59e7e5697e5347e5007e4cb7e4977e4637e42f7,
        0xe3fb7e3c87e3957e3627e32f7e2fd7e2ca7e2987e2667e2347e2037e1d17e1a0,
        0x7e16f7e13e7e10d7e0dd7e0ad7e07d7e04d7e01d7dfed7dfbe7df8f7df607df3,
        0x17df027ded47dea57de777de497de1c7ddee7ddc07dd937dd667dd397dd0c7dc,
        0xe07dcb37dc877dc5b7dc2f7dc037dbd77dbac7db807db557db2a7daff7dad47d,
        0xaaa7da7f7da557da2b7da017d9d77d9ad7d9847d95b7d9317d9087d8df7d8b67,
        0xd88e7d8657d83d7d8147d7ec7d7c47d79c7d7757d74d7d7267d6fe7d6d77d6b0,
        0x7d6897d6627d63c7d6157d5ef7d5c87d5a27d57c7d5567d5307d50b7d4e57d4c,
        0x07d49b7d4757d4507d42b7d4077d3e27d3bd7d3997d3757d3517d32c7d3087d2,
        0xe57d2c17d29d7d27a7d2567d2337d2107d1ed7d1ca7d1a77d1847d1627d13f7d,
        0x11d7d0fb7d0d87d0b67d0947d0737d0517d02f7d00e7cfec7cfcb7cfaa7cf897,
        0xcf687cf477cf267cf057cee47cec47cea47ce837ce637ce437ce237ce037cde3,
        0x7cdc37cda47cd847cd657cd467cd267cd077cce87ccc97ccaa7cc8b7cc6d7cc4,
        0xe7cc307cc117cbf37cbd57cbb77cb997cb7b7cb5d7cb3f7cb217cb047cae67ca,
        0xc97caab7ca8e7ca717ca547ca377ca1a7c9fd7c9e07c9c47c9a77c98b7c96e7c,
        0x9527c9367c91a7c8fe7c8e27c8c67c8aa7c88e7c8727c8577c83b7c8207c8057,
        0xc7e97c7ce7c7b37c7987c77d7c7627c7477c72d7c7127c6f77c6dd7c6c37c6a8,
        0x7c68e7c6747c65a7c6407c6267c60c7c5f27c5d87c5be7c5a57c58b7c5727c55,
        0x97c53f7c5267c50d7c4f47c4db7c4c27c4a97c4907c4777c45f7c4467c42d7c4,
        0x157c3fd7c3e47c3cc7c3b47c39c7c3847c36c7c3547c33c7c3247c30c7c2f57c,
        0x2dd7c2c67c2ae7c2977c27f7c2687c2517c23a7c2237c20c7c1f57c1de7c1c77,
        0xc1b07c19a7c1837c16d7c1567c1407c1297c1137c0fd7c0e77c0d17c0ba7c0a4,
        0x7c08f7c0797c0637c04d7c0377c0227c00c7bff77bfe17bfcc7bfb77bfa17bf8,
        0xc7bf777bf627bf4d7bf387bf237bf0e7bef97bee47bed07bebb7bea77be927be,
        0x7e7be697be557be417be2c7be187be047bdf07bddc7bdc87bdb47bda07bd8c7b,
        0xd797bd657bd517bd3e7bd2a7bd177bd047bcf07bcdd7bcca7bcb67bca37bc907,
        0xbc7d7bc6a7bc577bc447bc327bc1f7bc0c7bbfa7bbe77bbd47bbc27bbaf7bb9d,
        0x7bb8b7bb787bb667bb547bb427bb307bb1e7bb0c7bafa7bae87bad67bac47bab,
        0x37baa17ba8f7ba7e7ba6c7ba5b7ba497ba387ba267ba157ba047b9f37b9e27b9,
        0xd07b9bf7b9ae7b99d7b98d7b97c7b96b7b95a7b9497b9397b9287b9187b9077b,
        0x8f77b8e67b8d67b8c67b8b57b8a57b8957b8857b8757b8657b8557b8457b8357,
        0xb8257b8157b8057b7f67b7e67b7d67b7c77b7b77b7a87b7987b7897b77a7b76a,
        0x7b75b7b74c7b73d7b72d7b71e7b70f7b7007b6f17b6e27b6d47b6c57b6b67b6a,
        0x77b6997b68a7b67b7b66d7b65e7b6507b6417b6337b6257b6167b6087b5fa7b5,
        0xec7b5de7b5d07b5c27b5b47b5a67b5987b58a7b57c7b56e7b5617b5537b5457b,
        0x5387b52a7b51d7b50f7b5027b4f47b4e77b4da7b4cc7b4bf7b4b27b4a57b4987,
        0xb48b7b47e7b4717b4647b4577b44a7b43d7b4317b4247b4177b40a7b3fe7b3f1,
        0x7b3e57b3d87b3cc7b3bf7b3b37b3a77b39b7b38e7b3827b3767b36a7b35e7b35,
        0x27b3467b33a7b32e7b3227b3167b30a7b2ff7b2f37b2e77b2dc7b2d07b2c57b2,
        0xb97b2ae7b2a27b2977b28b7b2807b2757b26a7b25e7b2537b2487b23d7b2327b,
        0x2277b21c7b2117b2067b1fb7b1f17b1e67b1db7b1d07b1c67b1bb7b1b17b1a67,
        0xb19c7b1917b1877b17c7b1727b1687b15e7b1537b1497b13f7b1357b12b7b121,
        0x7b1177b10d7b1037b0f97b0ef7b0e57b0dc7b0d27b0c87b0bf7b0b57b0ab7b0a,
        0x27b0987b08f7b0867b07c7b0737b06a7b0607b0577b04e7b0457b03c7b0337b0,
        0x2a7b0217b0187b00f7b0067affd7aff47afeb7afe37afda7afd17afc97afc07a,
        0xfb87afaf7afa77af9e7af967af8d7af857af7d7af757af6c7af647af5c7af547,
        0xaf4c7af447af3c7af347af2c7af247af1c7af157af0d7af057aefe7aef67aeee,
        0x7aee77aedf7aed87aed07aec97aec17aeba7aeb37aeac7aea47ae9d7ae967ae8,
        0xf7ae887ae817ae7a7ae737ae6c7ae657ae5e7ae577ae507ae4a7ae437ae3c7ae,
        0x367ae2f7ae297ae227ae1c7ae157ae0f7ae087ae027adfc7adf57adef7ade97a,
        0xde37addd7add77add17adcb7adc57adbf7adb97adb37adad7ada87ada27ad9c7,
        0xad967ad917ad8b7ad867ad807ad7b7ad757ad707ad6b7ad657ad607ad5b7ad56,
        0x7ad507ad4b7ad467ad417ad3c7ad377ad327ad2d7ad287ad247ad1f7ad1a7ad1,
        0x57ad117ad0c7ad087ad037acfe7acfa7acf67acf17aced7ace87ace47ace07ac,
        0xdc7acd87acd37accf7accb7acc77acc37acbf7acbb7acb87acb47acb07acac7a,
        0xca87aca57aca17ac9e7ac9a7ac977ac937ac907ac8c7ac897ac867ac827ac7f7,
        0xac7c7ac797ac767ac737ac6f7ac6c7ac6a7ac677ac647ac617ac5e7ac5b7ac59,
        0x7ac567ac537ac517ac4e7ac4c7ac497ac477ac447ac427ac407ac3d7ac3b7ac3,
        0x97ac377ac357ac337ac307ac2e7ac2d7ac2b7ac297ac277ac257ac237ac227ac,
        0x207ac1e7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac107ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 237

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
        checkHeight grid (reachTick 203 237) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 237 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 237 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P237
