import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853f8853e0853b9853828533c852e985286852188519c851158508384fe,
        0x784f4184e9284ddb84d1e84c5a84b9184ac3849f084919848408476484685845,
        0xa5844c4843e1842fe8421b841378405483f7283e8f83daf83cce83bef83b1283,
        0xa358395a83881837a9836d3835ff8352c8345b8338c832bf831f48312b830638,
        0x2f9e82eda82e1982d5982c9b82bdf82b2582a6d829b6829028284f8279e826ef,
        0x8264182596824ec824438239d822f882254821b2821128207481fd681f3b81ea,
        0x181e0881d7181cdb81c4781bb481b2281a9281a0381975818e98185e817d4817,
        0x4b816c48163e815b981535814b281430813b081331812b281235811b98113e81,
        0x0c38104a80fd280f5b80ee580e6f80dfb80d8880d1580ca380c3280bc380b548,
        0x0ae580a7880a0b809a080935808cb80861807f9807918072a806c38065e805f9,
        0x8059580531804ce8046c8040b803aa8034a802eb8028c8022e801d0801738011,
        0x7800bb80060800067ffac7ff527fef97fea17fe4a7fdf27fd9c7fd467fcf07fc,
        0x9b7fc477fbf37fba07fb4d7fafa7faa87fa577fa067f9b67f9667f9167f8c77f,
        0x8787f82a7f7dc7f78f7f7427f6f67f6aa7f65e7f6137f5c87f57e7f5347f4eb7,
        0xf4a27f4597f4117f3c97f3817f33a7f2f37f2ad7f2677f2217f1dc7f1977f153,
        0x7f10e7f0ca7f0877f0447f0017efbe7ef7c7ef3a7eef97eeb87ee777ee367edf,
        0x67edb67ed767ed377ecf87ecb97ec7b7ec3d7ebff7ebc27eb857eb487eb0b7ea,
        0xcf7ea937ea577ea1b7e9e07e9a57e96a7e9307e8f67e8bc7e8827e8497e8107e,
        0x7d77e79e7e7667e72e7e6f67e6be7e6877e6507e6197e5e27e5ac7e5767e5407,
        0xe50a7e4d47e49f7e46a7e4357e4017e3cc7e3987e3647e3307e2fd7e2ca7e297,
        0x7e2647e2317e1ff7e1cc7e19a7e1687e1377e1057e0d47e0a37e0727e0427e01,
        0x17dfe17dfb17df817df517df227def27dec37de947de657de377de087ddda7dd,
        0xac7dd7e7dd507dd237dcf57dcc87dc9b7dc6e7dc427dc157dbe97dbbd7db917d,
        0xb657db397db0e7dae27dab77da8c7da617da367da0c7d9e17d9b77d98d7d9637,
        0xd9397d90f7d8e67d8bc7d8937d86a7d8417d8187d7f07d7c77d79f7d7777d74f,
        0x7d7277d6ff7d6d77d6b07d6887d6617d63a7d6137d5ec7d5c57d59f7d5787d55,
        0x27d52c7d5067d4e07d4ba7d4947d46f7d44a7d4247d3ff7d3da7d3b57d3907d3,
        0x6c7d3477d3237d2fe7d2da7d2b67d2927d26e7d24b7d2277d2047d1e07d1bd7d,
        0x19a7d1777d1547d1317d10e7d0ec7d0c97d0a77d0857d0637d0417d01f7cffd7,
        0xcfdb7cfba7cf987cf777cf567cf347cf137cef27ced27ceb17ce907ce707ce4f,
        0x7ce2f7ce0f7cdef7cdce7cdaf7cd8f7cd6f7cd4f7cd307cd107ccf17ccd27ccb,
        0x37cc947cc757cc567cc377cc187cbfa7cbdb7cbbd7cb9e7cb807cb627cb447cb,
        0x267cb087caeb7cacd7caaf7ca927ca747ca577ca3a7ca1d7ca007c9e37c9c67c,
        0x9a97c98c7c9707c9537c9377c91a7c8fe7c8e27c8c67c8aa7c88e7c8727c8567,
        0xc83a7c81f7c8037c7e87c7cc7c7b17c7967c77b7c7607c7457c72a7c70f7c6f4,
        0x7c6da7c6bf7c6a47c68a7c6707c6557c63b7c6217c6077c5ed7c5d37c5b97c5a,
        0x07c5867c56c7c5537c5397c5207c5077c4ed7c4d47c4bb7c4a27c4897c4707c4,
        0x577c43f7c4267c40d7c3f57c3dc7c3c47c3ac7c3937c37b7c3637c34b7c3337c,
        0x31b7c3037c2ec7c2d47c2bc7c2a57c28d7c2767c25e7c2477c2307c2197c2027,
        0xc1ea7c1d37c1bd7c1a67c18f7c1787c1627c14b7c1347c11e7c1087c0f17c0db,
        0x7c0c57c0af7c0997c0837c06d7c0577c0417c02b7c0157c0007bfea7bfd57bfb,
        0xf7bfaa7bf947bf7f7bf6a7bf557bf3f7bf2a7bf157bf007beec7bed77bec27be,
        0xad7be997be847be707be5b7be477be327be1e7be0a7bdf67bde17bdcd7bdb97b,
        0xda57bd927bd7e7bd6a7bd567bd427bd2f7bd1b7bd087bcf47bce17bcce7bcba7,
        0xbca77bc947bc817bc6e7bc5b7bc487bc357bc227bc0f7bbfc7bbea7bbd77bbc4,
        0x7bbb27bb9f7bb8d7bb7a7bb687bb567bb447bb317bb1f7bb0d7bafb7bae97bad,
        0x77bac57bab47baa27ba907ba7e7ba6d7ba5b7ba4a7ba387ba277ba157ba047b9,
        0xf37b9e27b9d07b9bf7b9ae7b99d7b98c7b97b7b96a7b95a7b9497b9387b9277b,
        0x9177b9067b8f67b8e57b8d57b8c47b8b47b8a47b8937b8837b8737b8637b8537,
        0xb8437b8337b8237b8137b8037b7f37b7e47b7d47b7c47b7b57b7a57b7967b786,
        0x7b7777b7677b7587b7497b73a7b72a7b71b7b70c7b6fd7b6ee7b6df7b6d07b6c,
        0x17b6b37b6a47b6957b6867b6787b6697b65b7b64c7b63e7b62f7b6217b6137b6,
        0x047b5f67b5e87b5da7b5cb7b5bd7b5af7b5a17b5937b5867b5787b56a7b55c7b,
        0x54e7b5417b5337b5257b5187b50a7b4fd7b4ef7b4e27b4d57b4c77b4ba7b4ad7,
        0xb4a07b4937b4867b4797b46c7b45f7b4527b4457b4387b42b7b41e7b4127b405,
        0x7b3f87b3ec7b3df7b3d37b3c67b3ba7b3ad7b3a17b3957b3897b37c7b3707b36,
        0x47b3587b34c7b3407b3347b3287b31c7b3107b3047b2f97b2ed7b2e17b2d57b2,
        0xca7b2be7b2b37b2a77b29c7b2907b2857b27a7b26e7b2637b2587b24d7b2427b,
        0x2377b22c7b2217b2167b20b7b2007b1f57b1ea7b1df7b1d57b1ca7b1bf7b1b57,
        0xb1aa7b19f7b1957b18a7b1807b1767b16b7b1617b1577b14d7b1427b1387b12e,
        0x7b1247b11a7b1107b1067b0fc7b0f27b0e87b0df7b0d57b0cb7b0c17b0b87b0a,
        0xe7b0a57b09b7b0927b0887b07f7b0757b06c7b0637b0597b0507b0477b03e7b0,
        0x357b02c7b0237b01a7b0117b0087afff7aff67afed7afe47afdc7afd37afca7a,
        0xfc27afb97afb17afa87afa07af977af8f7af867af7e7af767af6e7af657af5d7,
        0xaf557af4d7af457af3d7af357af2d7af257af1d7af167af0e7af067aefe7aef7,
        0x7aeef7aee77aee07aed87aed17aec97aec27aebb7aeb37aeac7aea57ae9e7ae9,
        0x67ae8f7ae887ae817ae7a7ae737ae6c7ae657ae5e7ae577ae517ae4a7ae437ae,
        0x3c7ae367ae2f7ae297ae227ae1c7ae157ae0f7ae087ae027adfc7adf57adef7a,
        0xde97ade37addd7add77add07adca7adc47adbf7adb97adb37adad7ada77ada17,
        0xad9c7ad967ad907ad8b7ad857ad807ad7a7ad757ad6f7ad6a7ad657ad5f7ad5a,
        0x7ad557ad507ad4b7ad467ad417ad3b7ad377ad327ad2d7ad287ad237ad1e7ad1,
        0x97ad157ad107ad0b7ad077ad027acfe7acf97acf57acf07acec7ace87ace37ac,
        0xdf7acdb7acd77acd37acce7acca7acc67acc27acbe7acbb7acb77acb37acaf7a,
        0xcab7aca87aca47aca07ac9d7ac997ac967ac927ac8f7ac8b7ac887ac857ac817,
        0xac7e7ac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5d7ac5a,
        0x7ac587ac557ac527ac507ac4d7ac4b7ac487ac467ac437ac417ac3f7ac3d7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853fc853ec853cc8539d8535f85312852b78524f851da85158850cb8503484f9,
        0x384ee984e3684d7c84cbb84bf584b2984a5884984848ac847d1846f484614845,
        0x34844528436f8428c841a8840c583fe283f0083e1e83d3e83c5e83b7f83aa283,
        0x9c7838ed838148373d8366883595834c3833f383325832598318f830c6830008,
        0x2f3b82e7982db882cf982c3d82b8182ac882a118295c828a8827f68274682698,
        0x825eb8254082497823f08234a822a58220382162820c38202581f8881eed81e5,
        0x481dbc81d2681c9181bfd81b6b81ada81a4a819bc8192f818a3818198178f817,
        0x0781681815fb81576814f381471813f081370812f181273811f78117b8110081,
        0x0878100e80f9680f1f80eaa80e3580dc180d4e80cdc80c6b80bfa80b8b80b1c8,
        0x0aae80a41809d58096a808ff808968082d807c58075d806f6806908062b805c7,
        0x80563805008049d8043b803da8037a8031a802bb8025d801ff801a180145800e,
        0x98008d800337ffd87ff7f7ff267fecd7fe757fe1e7fdc77fd717fd1b7fcc67fc,
        0x717fc1d7fbc97fb767fb237fad17fa807fa2e7f9de7f98d7f93e7f8ee7f89f7f,
        0x8517f8037f7b67f7697f71c7f6d07f6847f6397f5ee7f5a37f5597f50f7f4c67,
        0xf47d7f4357f3ed7f3a57f35e7f3177f2d07f28a7f2447f1ff7f1b97f1757f130,
        0x7f0ec7f0a97f0657f0227efe07ef9d7ef5b7ef1a7eed87ee977ee567ee167edd,
        0x67ed967ed577ed187ecd97ec9a7ec5c7ec1e7ebe07eba37eb667eb297eaed7ea,
        0xb17ea757ea397e9fe7e9c27e9887e94d7e9137e8d97e89f7e8657e82c7e7f37e,
        0x7ba7e7827e74a7e7127e6da7e6a37e66b7e6347e5fd7e5c77e5917e55b7e5257,
        0xe4ef7e4ba7e4857e4507e41b7e3e67e3b27e37e7e34a7e3177e2e37e2b07e27d,
        0x7e24a7e2187e1e57e1b37e1817e1507e11e7e0ed7e0bc7e08b7e05a7e0297dff,
        0x97dfc97df997df697df397df0a7dedb7deac7de7d7de4e7de207ddf17ddc37dd,
        0x957dd677dd3a7dd0c7dcdf7dcb27dc857dc587dc2b7dbff7dbd37dba77db7b7d,
        0xb4f7db237daf87dacd7daa17da767da4c7da217d9f67d9cc7d9a27d9787d94e7,
        0xd9247d8fb7d8d17d8a87d87f7d8567d82d7d8047d7db7d7b37d78b7d7637d73b,
        0x7d7137d6eb7d6c37d69c7d6757d64d7d6267d6007d5d97d5b27d58c7d5657d53,
        0xf7d5197d4f37d4cd7d4a77d4827d45c7d4377d4127d3ed7d3c87d3a37d37e7d3,
        0x597d3357d3107d2ec7d2c87d2a47d2807d25c7d2397d2157d1f27d1cf7d1ab7d,
        0x1887d1657d1427d1207d0fd7d0db7d0b87d0967d0747d0527d0307d00e7cfec7,
        0xcfca7cfa97cf887cf667cf457cf247cf037cee27cec17cea07ce807ce5f7ce3f,
        0x7ce1f7cdff7cdde7cdbe7cd9f7cd7f7cd5f7cd407cd207cd017cce17ccc27cca,
        0x37cc847cc657cc467cc287cc097cbea7cbcc7cbae7cb8f7cb717cb537cb357cb,
        0x177caf97cadc7cabe7caa17ca837ca667ca487ca2b7ca0e7c9f17c9d47c9b77c,
        0x99b7c97e7c9617c9457c9297c90c7c8f07c8d47c8b87c89c7c8807c8647c8487,
        0xc82d7c8117c7f67c7da7c7bf7c7a47c7887c76d7c7527c7377c71c7c7027c6e7,
        0x7c6cc7c6b27c6977c67d7c6637c6487c62e7c6147c5fa7c5e07c5c67c5ac7c59,
        0x37c5797c55f7c5467c52d7c5137c4fa7c4e17c4c87c4af7c4967c47d7c4647c4,
        0x4b7c4327c41a7c4017c3e97c3d07c3b87c3a07c3877c36f7c3577c33f7c3277c,
        0x30f7c2f77c2e07c2c87c2b07c2997c2817c26a7c2537c23b7c2247c20d7c1f67,
        0xc1df7c1c87c1b17c19a7c1847c16d7c1567c1407c1297c1137c0fc7c0e67c0d0,
        0x7c0ba7c0a47c08e7c0787c0627c04c7c0367c0207c00a7bff57bfdf7bfca7bfb,
        0x47bf9f7bf8a7bf747bf5f7bf4a7bf357bf207bf0b7bef67bee17becc7beb87be,
        0xa37be8e7be7a7be657be517be3c7be287be147be007bdec7bdd77bdc37bdaf7b,
        0xd9b7bd887bd747bd607bd4c7bd397bd257bd117bcfe7bceb7bcd77bcc47bcb17,
        0xbc9d7bc8a7bc777bc647bc517bc3e7bc2b7bc187bc067bbf37bbe07bbce7bbbb,
        0x7bba87bb967bb847bb717bb5f7bb4d7bb3a7bb287bb167bb047baf27bae07bac,
        0xe7babc7baab7ba997ba877ba767ba647ba527ba417ba2f7ba1e7ba0d7b9fb7b9,
        0xea7b9d97b9c87b9b77b9a67b9957b9847b9737b9627b9517b9407b9307b91f7b,
        0x90e7b8fe7b8ed7b8dd7b8cc7b8bc7b8ac7b89c7b88b7b87b7b86b7b85b7b84b7,
        0xb83b7b82b7b81b7b80b7b7fb7b7ec7b7dc7b7cc7b7bd7b7ad7b79d7b78e7b77f,
        0x7b76f7b7607b7517b7417b7327b7237b7147b7057b6f67b6e77b6d87b6c97b6b,
        0xa7b6ab7b69c7b68e7b67f7b6707b6627b6537b6457b6367b6287b61a7b60b7b5,
        0xfd7b5ef7b5e17b5d37b5c47b5b67b5a87b59a7b58c7b57f7b5717b5637b5557b,
        0x5487b53a7b52c7b51f7b5117b5047b4f67b4e97b4db7b4ce7b4c17b4b47b4a67,
        0xb4997b48c7b47f7b4727b4657b4587b44b7b43e7b4327b4257b4187b40b7b3ff,
        0x7b3f27b3e57b3d97b3cc7b3c07b3b47b3a77b39b7b38f7b3827b3767b36a7b35,
        0xe7b3527b3467b33a7b32e7b3227b3167b30a7b2fe7b2f37b2e77b2db7b2d07b2,
        0xc47b2b97b2ad7b2a27b2967b28b7b27f7b2747b2697b25e7b2527b2477b23c7b,
        0x2317b2267b21b7b2107b2057b1fa7b1ef7b1e57b1da7b1cf7b1c47b1ba7b1af7,
        0xb1a57b19a7b1907b1857b17b7b1707b1667b15c7b1527b1477b13d7b1337b129,
        0x7b11f7b1157b10b7b1017b0f77b0ed7b0e37b0da7b0d07b0c67b0bd7b0b37b0a,
        0x97b0a07b0967b08d7b0837b07a7b0717b0677b05e7b0557b04c7b0427b0397b0,
        0x307b0277b01e7b0157b00c7b0037affa7aff27afe97afe07afd77afcf7afc67a,
        0xfbd7afb57afac7afa47af9b7af937af8b7af827af7a7af727af6a7af617af597,
        0xaf517af497af417af397af317af297af217af197af127af0a7af027aefa7aef3,
        0x7aeeb7aee47aedc7aed57aecd7aec67aebe7aeb77aeb07aea87aea17ae9a7ae9,
        0x37ae8c7ae857ae7e7ae777ae707ae697ae627ae5b7ae547ae4d7ae467ae407ae,
        0x397ae327ae2c7ae257ae1f7ae187ae127ae0b7ae057adff7adf87adf27adec7a,
        0xde67ade07adda7add37adcd7adc77adc27adbc7adb67adb07adaa7ada47ad9f7,
        0xad997ad937ad8e7ad887ad837ad7d7ad787ad727ad6d7ad677ad627ad5d7ad58,
        0x7ad527ad4d7ad487ad437ad3e7ad397ad347ad2f7ad2a7ad257ad217ad1c7ad1,
        0x77ad127ad0e7ad097ad047ad007acfb7acf77acf37acee7acea7ace57ace17ac,
        0xdd7acd97acd57acd17accc7acc87acc47acc07acbd7acb97acb57acb17acad7a,
        0xca97aca67aca27ac9f7ac9b7ac977ac947ac907ac8d7ac8a7ac867ac837ac807,
        0xac7d7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5f7ac5c7ac59,
        0x7ac567ac547ac517ac4f7ac4c7ac4a7ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 245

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
        checkHeight grid (reachTick 203 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P245
