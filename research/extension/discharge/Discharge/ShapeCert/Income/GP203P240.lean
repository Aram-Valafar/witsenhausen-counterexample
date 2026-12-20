import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffc83ff183fdf83fc583fa483f7c83f4d83f1783edb83e9883e4f83e0,
        0x183dac83d5283cf283c8e83c2483bb783b4583ace83a54839d783956838d2838,
        0x4c837c383737836a98361983587834f48345f833c9833328329a832018316783,
        0x0cd8303282f9782efb82e6082dc482d2982c8d82bf282b5782abc82a22829888,
        0x28ee82855827bd827258268e825f782561824cc82437823a4823118227f821ed,
        0x8215d820cd8203f81fb181f2481e9781e0c81d8281cf881c7081be881b6181ad,
        0xb81a56819d28194f818cc8184b817ca8174b816cc8164e815d181554814d9814,
        0x5f813e58136c812f48127d81206811918111c810a88103580fc280f5180ee080,
        0xe7080e0180d9280d2480cb780c4b80bdf80b7480b0a80aa180a38809d0809688,
        0x09028089c80836807d18076d8070a806a780645805e38058280522804c280463,
        0x80405803a780349802ed8029080235801da8017f80125800cc800738001a7ffc,
        0x37ff6b7ff147febe7fe687fe137fdbe7fd6a7fd167fcc37fc707fc1e7fbcc7fb,
        0x7a7fb297fad97fa897fa397f9ea7f99b7f94d7f8ff7f8b27f8657f8187f7cc7f,
        0x7807f7357f6ea7f69f7f6557f60b7f5c27f5797f5307f4e87f4a07f4587f4117,
        0xf3ca7f3847f33e7f2f87f2b37f26e7f2297f1e57f1a17f15d7f11a7f0d77f094,
        0x7f0527f0107efce7ef8d7ef4c7ef0b7eecb7ee8a7ee4b7ee0b7edcc7ed8d7ed4,
        0xe7ed107ecd27ec947ec577ec1a7ebdd7eba07eb647eb287eaec7eab07ea757ea,
        0x3a7e9ff7e9c57e98b7e9517e9177e8de7e8a47e86b7e8337e7fa7e7c27e78a7e,
        0x7527e71b7e6e47e6ad7e6767e63f7e6097e5d37e59d7e5677e5327e4fd7e4c87,
        0xe4937e45f7e42a7e3f67e3c27e38f7e35b7e3287e2f57e2c27e2907e25d7e22b,
        0x7e1f97e1c77e1957e1647e1337e1027e0d17e0a07e0707e0407e00f7dfe07dfb,
        0x07df807df517df227def37dec47de957de677de397de0b7dddd7ddaf7dd817dd,
        0x547dd277dcfa7dccd7dca07dc737dc477dc1b7dbef7dbc37db977db6b7db407d,
        0xb157daea7dabf7da947da697da3f7da147d9ea7d9c07d9967d96c7d9437d9197,
        0xd8f07d8c77d89e7d8757d84c7d8247d7fb7d7d37d7ab7d7837d75b7d7337d70b,
        0x7d6e47d6bd7d6957d66e7d6477d6207d5fa7d5d37d5ad7d5877d5607d53a7d51,
        0x47d4ef7d4c97d4a47d47e7d4597d4347d40f7d3ea7d3c57d3a07d37c7d3577d3,
        0x337d30f7d2eb7d2c77d2a37d27f7d25c7d2387d2157d1f27d1cf7d1ab7d1897d,
        0x1667d1437d1217d0fe7d0dc7d0b97d0977d0757d0537d0327d0107cfee7cfcd7,
        0xcfab7cf8a7cf697cf487cf277cf067cee57cec57cea47ce847ce637ce437ce23,
        0x7ce037cde37cdc37cda37cd837cd647cd447cd257cd067cce77ccc77cca87cc8,
        0xa7cc6b7cc4c7cc2d7cc0f7cbf07cbd27cbb47cb967cb787cb5a7cb3c7cb1e7cb,
        0x007cae37cac57caa87ca8a7ca6d7ca507ca337ca167c9f97c9dc7c9bf7c9a27c,
        0x9867c9697c94d7c9317c9147c8f87c8dc7c8c07c8a47c8887c86d7c8517c8357,
        0xc81a7c7fe7c7e37c7c87c7ad7c7927c7767c75c7c7417c7267c70b7c6f07c6d6,
        0x7c6bb7c6a17c6877c66c7c6527c6387c61e7c6047c5ea7c5d07c5b77c59d7c58,
        0x37c56a7c5507c5377c51e7c5057c4eb7c4d27c4b97c4a07c4877c46f7c4567c4,
        0x3d7c4257c40c7c3f47c3db7c3c37c3ab7c3937c37a7c3627c34a7c3337c31b7c,
        0x3037c2eb7c2d47c2bc7c2a57c28d7c2767c25e7c2477c2307c2197c2027c1eb7,
        0xc1d47c1bd7c1a67c1907c1797c1627c14c7c1357c11f7c1097c0f27c0dc7c0c6,
        0x7c0b07c09a7c0847c06e7c0587c0427c02d7c0177c0017bfec7bfd67bfc17bfa,
        0xc7bf967bf817bf6c7bf577bf427bf2d7bf187bf037beee7bed97bec57beb07be,
        0x9b7be877be727be5e7be497be357be217be0d7bdf97bde47bdd07bdbc7bda97b,
        0xd957bd817bd6d7bd597bd467bd327bd1f7bd0b7bcf87bce47bcd17bcbe7bcab7,
        0xbc977bc847bc717bc5e7bc4b7bc387bc267bc137bc007bbed7bbdb7bbc87bbb6,
        0x7bba37bb917bb7f7bb6c7bb5a7bb487bb367bb247bb117baff7baee7badc7bac,
        0xa7bab87baa67ba957ba837ba717ba607ba4e7ba3d7ba2b7ba1a7ba097b9f87b9,
        0xe67b9d57b9c47b9b37b9a27b9917b9807b96f7b95f7b94e7b93d7b92c7b91c7b,
        0x90b7b8fb7b8ea7b8da7b8c97b8b97b8a97b8997b8887b8787b8687b8587b8487,
        0xb8387b8287b8187b8097b7f97b7e97b7da7b7ca7b7ba7b7ab7b79b7b78c7b77c,
        0x7b76d7b75e7b74f7b73f7b7307b7217b7127b7037b6f47b6e57b6d67b6c77b6b,
        0x87b6aa7b69b7b68c7b67e7b66f7b6607b6527b6447b6357b6277b6187b60a7b5,
        0xfc7b5ee7b5e07b5d17b5c37b5b57b5a77b5997b58c7b57e7b5707b5627b5547b,
        0x5477b5397b52c7b51e7b5107b5037b4f67b4e87b4db7b4ce7b4c07b4b37b4a67,
        0xb4997b48c7b47f7b4727b4657b4587b44b7b43e7b4317b4257b4187b40b7b3ff,
        0x7b3f27b3e57b3d97b3cc7b3c07b3b47b3a77b39b7b38f7b3837b3767b36a7b35,
        0xe7b3527b3467b33a7b32e7b3227b3167b30b7b2ff7b2f37b2e77b2dc7b2d07b2,
        0xc57b2b97b2ae7b2a27b2977b28b7b2807b2757b2697b25e7b2537b2487b23d7b,
        0x2327b2277b21c7b2117b2067b1fb7b1f07b1e57b1db7b1d07b1c57b1bb7b1b07,
        0xb1a67b19b7b1917b1867b17c7b1717b1677b15d7b1537b1487b13e7b1347b12a,
        0x7b1207b1167b10c7b1027b0f87b0ee7b0e57b0db7b0d17b0c77b0be7b0b47b0a,
        0xb7b0a17b0987b08e7b0857b07b7b0727b0697b05f7b0567b04d7b0447b03b7b0,
        0x327b0287b01f7b0167b00e7b0057affc7aff37afea7afe17afd97afd07afc77a,
        0xfbf7afb67afae7afa57af9d7af957af8c7af847af7c7af737af6b7af637af5b7,
        0xaf537af4b7af437af3b7af337af2b7af237af1b7af137af0b7af047aefc7aef4,
        0x7aeed7aee57aede7aed67aecf7aec77aec07aeb97aeb17aeaa7aea37ae9c7ae9,
        0x47ae8d7ae867ae7f7ae787ae717ae6a7ae637ae5d7ae567ae4f7ae487ae417ae,
        0x3b7ae347ae2e7ae277ae207ae1a7ae147ae0d7ae077ae007adfa7adf47adee7a,
        0xde77ade17addb7add57adcf7adc97adc37adbd7adb77adb27adac7ada67ada07,
        0xad9b7ad957ad8f7ad8a7ad847ad7f7ad797ad747ad6e7ad697ad647ad5e7ad59,
        0x7ad547ad4f7ad4a7ad457ad407ad3b7ad367ad317ad2c7ad277ad227ad1d7ad1,
        0x97ad147ad0f7ad0b7ad067ad017acfd7acf87acf47acf07aceb7ace77ace37ac,
        0xde7acda7acd67acd27acce7acca7acc67acc27acbe7acba7acb67acb27acaf7a,
        0xcab7aca77aca37aca07ac9c7ac997ac957ac927ac8e7ac8b7ac887ac847ac817,
        0xac7e7ac7b7ac777ac747ac717ac6e7ac6b7ac687ac657ac637ac607ac5d7ac5a,
        0x7ac577ac557ac527ac507ac4d7ac4b7ac487ac467ac437ac417ac3f7ac3c7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83ffe83ff783fe883fd283fb483f9083f6483f3283ef983eba83e7483e2883dd,
        0x683d7f83d2283cc083c5983bed83b7d83b0983a9183a1583996839148388f838,
        0x078377c836ef83661835d08353d834a9834148337d832e58324d831b38311983,
        0x07f82fe482f4982ead82e1282d7682cdb82c3f82ba482b0982a6f829d48293a8,
        0x28a18280882770826d982642825ac8251682481823ed8235a822c782236821a5,
        0x821158208681ff781f6a81edd81e5181dc781d3d81cb481c2c81ba481b1e81a9,
        0x881a14819908190d8188b8180a8178a8170b8168d8160f81592815168149c814,
        0x21813a881330812b881241811cb81156810e28106e80ffb80f8980f1880ea880,
        0xe3880dc980d5b80ced80c8180c1580baa80b3f80ad580a6c80a048099c809358,
        0x08ce80869808048079f8073b806d88067680614805b380552804f28049380434,
        0x803d6803788031b802be8026280207801ac80152800f88009f800467ffee7ff9,
        0x77ff407fee97fe937fe3e7fde97fd947fd407fcec7fc997fc477fbf57fba37fb,
        0x527fb017fab17fa617fa117f9c27f9747f9267f8d87f88b7f83e7f7f27f7a67f,
        0x75a7f70f7f6c47f67a7f6307f5e67f59d7f5547f50c7f4c47f47c7f4357f3ee7,
        0xf3a77f3617f31b7f2d57f2907f24b7f2077f1c37f17f7f13b7f0f87f0b57f073,
        0x7f0317efef7efad7ef6c7ef2b7eeeb7eeaa7ee6a7ee2b7edeb7edac7ed6e7ed2,
        0xf7ecf17ecb37ec757ec387ebfb7ebbe7eb827eb467eb0a7eace7ea937ea577ea,
        0x1d7e9e27e9a87e96e7e9347e8fa7e8c17e8887e84f7e8167e7de7e7a67e76e7e,
        0x7377e6ff7e6c87e6917e65b7e6247e5ee7e5b87e5827e54d7e5177e4e27e4ae7,
        0xe4797e4447e4107e3dc7e3a97e3757e3427e30e7e2dc7e2a97e2767e2447e212,
        0x7e1e07e1ae7e17d7e14b7e11a7e0e97e0b97e0887e0587e0277dff77dfc87df9,
        0x87df697df397df0a7dedb7dead7de7e7de507de227ddf47ddc67dd987dd6b7dd,
        0x3d7dd107dce37dcb67dc8a7dc5d7dc317dc057dbd97dbad7db817db567db2a7d,
        0xaff7dad47daa97da7e7da547da297d9ff7d9d57d9ab7d9817d9577d92e7d9057,
        0xd8db7d8b27d8897d8607d8387d80f7d7e77d7bf7d7977d76f7d7477d71f7d6f8,
        0x7d6d07d6a97d6827d65b7d6347d60d7d5e77d5c07d59a7d5737d54d7d5277d50,
        0x27d4dc7d4b67d4917d46b7d4467d4217d3fc7d3d77d3b37d38e7d36a7d3457d3,
        0x217d2fd7d2d97d2b57d2917d26e7d24a7d2277d2037d1e07d1bd7d19a7d1777d,
        0x1547d1327d10f7d0ed7d0cb7d0a87d0867d0647d0427d0217cfff7cfdd7cfbc7,
        0xcf9b7cf797cf587cf377cf167cef67ced57ceb47ce947ce737ce537ce337ce13,
        0x7cdf37cdd37cdb37cd937cd747cd547cd357cd157ccf67ccd77ccb87cc997cc7,
        0xa7cc5b7cc3d7cc1e7cc007cbe17cbc37cba57cb877cb697cb4b7cb2d7cb0f7ca,
        0xf17cad47cab67ca997ca7c7ca5e7ca417ca247ca077c9ea7c9ce7c9b17c9947c,
        0x9787c95b7c93f7c9237c9067c8ea7c8ce7c8b27c8967c87b7c85f7c8437c8287,
        0xc80c7c7f17c7d57c7ba7c79f7c7847c7697c74e7c7337c7187c6fe7c6e37c6c9,
        0x7c6ae7c6947c67a7c65f7c6457c62b7c6117c5f77c5dd7c5c47c5aa7c5907c57,
        0x77c55d7c5447c52a7c5117c4f87c4df7c4c67c4ad7c4947c47b7c4627c44a7c4,
        0x317c4187c4007c3e87c3cf7c3b77c39f7c3877c36e7c3567c33f7c3277c30f7c,
        0x2f77c2df7c2c87c2b07c2997c2817c26a7c2537c23c7c2247c20d7c1f67c1df7,
        0xc1c97c1b27c19b7c1847c16e7c1577c1417c12a7c1147c0fe7c0e77c0d17c0bb,
        0x7c0a57c08f7c0797c0637c04d7c0387c0227c00c7bff77bfe17bfcc7bfb67bfa,
        0x17bf8c7bf767bf617bf4c7bf377bf227bf0d7bef87bee47becf7beba7bea67be,
        0x917be7c7be687be547be3f7be2b7be177be037bdee7bdda7bdc67bdb27bd9f7b,
        0xd8b7bd777bd637bd507bd3c7bd287bd157bd017bcee7bcdb7bcc77bcb47bca17,
        0xbc8e7bc7b7bc687bc557bc427bc2f7bc1c7bc0a7bbf77bbe47bbd27bbbf7bbad,
        0x7bb9a7bb887bb757bb637bb517bb3f7bb2d7bb1b7bb087baf77bae57bad37bac,
        0x17baaf7ba9d7ba8c7ba7a7ba697ba577ba467ba347ba237ba117ba007b9ef7b9,
        0xde7b9cd7b9bc7b9ab7b99a7b9897b9787b9677b9567b9457b9357b9247b9147b,
        0x9037b8f37b8e27b8d27b8c17b8b17b8a17b8917b8807b8707b8607b8507b8407,
        0xb8307b8207b8117b8017b7f17b7e17b7d27b7c27b7b37b7a37b7947b7847b775,
        0x7b7657b7567b7477b7387b7297b7197b70a7b6fb7b6ec7b6de7b6cf7b6c07b6b,
        0x17b6a27b6947b6857b6767b6687b6597b64b7b63c7b62e7b6207b6117b6037b5,
        0xf57b5e77b5d87b5ca7b5bc7b5ae7b5a07b5927b5857b5777b5697b55b7b54e7b,
        0x5407b5327b5257b5177b50a7b4fc7b4ef7b4e27b4d47b4c77b4ba7b4ad7b49f7,
        0xb4927b4857b4787b46b7b45e7b4517b4447b4387b42b7b41e7b4117b4057b3f8,
        0x7b3ec7b3df7b3d37b3c67b3ba7b3ad7b3a17b3957b3897b37c7b3707b3647b35,
        0x87b34c7b3407b3347b3287b31c7b3107b3057b2f97b2ed7b2e27b2d67b2ca7b2,
        0xbf7b2b37b2a87b29c7b2917b2867b27a7b26f7b2647b2597b24d7b2427b2377b,
        0x22c7b2217b2167b20b7b2007b1f67b1eb7b1e07b1d57b1cb7b1c07b1b57b1ab7,
        0xb1a07b1967b18b7b1817b1777b16c7b1627b1587b14e7b1437b1397b12f7b125,
        0x7b11b7b1117b1077b0fd7b0f37b0ea7b0e07b0d67b0cc7b0c37b0b97b0af7b0a,
        0x67b09c7b0937b0897b0807b0777b06d7b0647b05b7b0517b0487b03f7b0367b0,
        0x2d7b0247b01b7b0127b0097b0007aff77afef7afe67afdd7afd47afcc7afc37a,
        0xfbb7afb27afaa7afa17af997af907af887af807af777af6f7af677af5f7af577,
        0xaf4f7af477af3f7af377af2f7af277af1f7af177af0f7af087af007aef87aef1,
        0x7aee97aee17aeda7aed27aecb7aec47aebc7aeb57aeae7aea67ae9f7ae987ae9,
        0x17ae8a7ae837ae7c7ae757ae6e7ae677ae607ae597ae527ae4c7ae457ae3e7ae,
        0x377ae317ae2a7ae247ae1d7ae177ae107ae0a7ae047adfd7adf77adf17adeb7a,
        0xde47adde7add87add27adcc7adc67adc07adba7adb47adaf7ada97ada37ad9d7,
        0xad987ad927ad8d7ad877ad817ad7c7ad767ad717ad6c7ad667ad617ad5c7ad57,
        0x7ad517ad4c7ad477ad427ad3d7ad387ad337ad2e7ad297ad257ad207ad1b7ad1,
        0x67ad127ad0d7ad087ad047acff7acfb7acf67acf27aced7ace97ace57ace17ac,
        0xdc7acd87acd47acd07accc7acc87acc47acc07acbc7acb87acb47acb07acad7a,
        0xca97aca57aca27ac9e7ac9b7ac977ac947ac907ac8d7ac897ac867ac837ac7f7,
        0xac7c7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5e7ac5c7ac59,
        0x7ac567ac547ac517ac4e7ac4c7ac497ac477ac447ac427ac407ac3d7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac237ac227ac,
        0x207ac1e7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac107ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 240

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
        checkHeight grid (reachTick 203 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P240
