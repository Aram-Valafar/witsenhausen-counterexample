import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843fc843ef843d9843bb843958436784330842f2842ad8425f8420b841b,
        0x184150840e88407b8400883f9083f1483e9283e0d83d8383cf683c6683bd283b,
        0x3b83aa283a0783969838ca8382983786836e38363e83599834f28344b833a483,
        0x2fd83255831ad831058305e82fb682f0f82e6882dc282d1d82c7782bd382b2f8,
        0x2a8c829e982948828a78280782768826ca8262d82591824f68245c823c38232a,
        0x82293821fd82168820d48204181faf81f1e81e8e81dff81d7181ce581c5981bc,
        0xe81b4481abc81a34819ad81928818a38181f8179c8171b8169a8161a8159b815,
        0x1d814a081424813a98132e812b58123c811c58114e810d88106380fef80f7b80,
        0xf0980e9780e2680db680d4680cd880c6a80bfd80b9180b2580aba80a50809e78,
        0x097e80917808af80849807e38077e80719806b680652805f08058e8052d804cc,
        0x8046c8040d803ae80350802f38029680239801de8018280128800ce800748001,
        0xb7ffc37ff6b7ff137febd7fe667fe107fdbb7fd667fd127fcbe7fc6b7fc187fb,
        0xc67fb747fb227fad27fa817fa317f9e17f9927f9447f8f57f8a87f85a7f80d7f,
        0x7c17f7757f7297f6de7f6937f6487f5fe7f5b57f56b7f5227f4da7f4927f44a7,
        0xf4037f3bc7f3757f32f7f2e97f2a37f25e7f2197f1d57f1917f14d7f1097f0c6,
        0x7f0837f0417efff7efbd7ef7b7ef3a7eef97eeb97ee787ee387edf97edb97ed7,
        0xa7ed3c7ecfd7ecbf7ec817ec447ec067ebc97eb8d7eb507eb147ead87ea9c7ea,
        0x617ea267e9eb7e9b17e9767e93c7e9037e8c97e8907e8577e81e7e7e57e7ad7e,
        0x7757e73d7e7067e6cf7e6987e6617e62a7e5f47e5be7e5887e5527e51d7e4e77,
        0xe4b27e47e7e4497e4157e3e17e3ad7e3797e3467e3127e2df7e2ac7e27a7e247,
        0x7e2157e1e37e1b17e17f7e14e7e11d7e0ec7e0bb7e08a7e05a7e0297dff97dfc,
        0x97df9a7df6a7df3b7df0c7dedd7deae7de7f7de517de227ddf47ddc67dd997dd,
        0x6b7dd3e7dd107dce37dcb67dc8a7dc5d7dc317dc057dbd87dbad7db817db557d,
        0xb2a7daff7dad37daa87da7e7da537da287d9fe7d9d47d9aa7d9807d9567d92d7,
        0xd9037d8da7d8b17d8887d85f7d8367d80e7d7e57d7bd7d7957d76d7d7457d71d,
        0x7d6f57d6ce7d6a77d6807d6587d6327d60b7d5e47d5be7d5977d5717d54b7d52,
        0x57d4ff7d4d97d4b37d48e7d4697d4437d41e7d3f97d3d47d3b07d38b7d3667d3,
        0x427d31e7d2fa7d2d67d2b27d28e7d26a7d2477d2237d2007d1dd7d1b97d1967d,
        0x1747d1517d12e7d10c7d0e97d0c77d0a57d0827d0607d03f7d01d7cffb7cfd97,
        0xcfb87cf977cf757cf547cf337cf127cef17ced17ceb07ce8f7ce6f7ce4f7ce2e,
        0x7ce0e7cdee7cdce7cdaf7cd8f7cd6f7cd507cd307cd117ccf27ccd27ccb37cc9,
        0x47cc767cc577cc387cc197cbfb7cbdd7cbbe7cba07cb827cb647cb467cb287cb,
        0x0a7caed7cacf7cab17ca947ca777ca597ca3c7ca1f7ca027c9e57c9c97c9ac7c,
        0x98f7c9737c9567c93a7c91d7c9017c8e57c8c97c8ad7c8917c8757c85a7c83e7,
        0xc8227c8077c7ec7c7d07c7b57c79a7c77f7c7647c7497c72e7c7137c6f97c6de,
        0x7c6c37c6a97c68f7c6747c65a7c6407c6267c60c7c5f27c5d87c5be7c5a47c58,
        0xb7c5717c5587c53e7c5257c50c7c4f37c4d97c4c07c4a77c48e7c4767c45d7c4,
        0x447c42c7c4137c3fa7c3e27c3ca7c3b17c3997c3817c3697c3517c3397c3217c,
        0x3097c2f27c2da7c2c27c2ab7c2937c27c7c2657c24d7c2367c21f7c2087c1f17,
        0xc1da7c1c37c1ac7c1957c17f7c1687c1527c13b7c1257c10e7c0f87c0e27c0cc,
        0x7c0b57c09f7c0897c0737c05e7c0487c0327c01c7c0077bff17bfdc7bfc67bfb,
        0x17bf9b7bf867bf717bf5c7bf477bf327bf1d7bf087bef37bede7bec97beb57be,
        0xa07be8b7be777be627be4e7be3a7be257be117bdfd7bde97bdd57bdc17bdad7b,
        0xd997bd857bd717bd5e7bd4a7bd367bd237bd0f7bcfc7bce97bcd57bcc27bcaf7,
        0xbc9c7bc887bc757bc627bc4f7bc3c7bc2a7bc177bc047bbf17bbdf7bbcc7bbba,
        0x7bba77bb957bb827bb707bb5e7bb4b7bb397bb277bb157bb037baf17badf7bac,
        0xd7babc7baaa7ba987ba867ba757ba637ba527ba407ba2f7ba1d7ba0c7b9fb7b9,
        0xea7b9d87b9c77b9b67b9a57b9947b9837b9737b9627b9517b9407b9307b91f7b,
        0x90e7b8fe7b8ed7b8dd7b8cc7b8bc7b8ac7b89c7b88b7b87b7b86b7b85b7b84b7,
        0xb83b7b82b7b81b7b80b7b7fc7b7ec7b7dc7b7cd7b7bd7b7ad7b79e7b78e7b77f,
        0x7b7707b7607b7517b7427b7337b7247b7147b7057b6f67b6e77b6d87b6ca7b6b,
        0xb7b6ac7b69d7b68f7b6807b6717b6637b6547b6467b6377b6297b61b7b60c7b5,
        0xfe7b5f07b5e27b5d47b5c67b5b77b5a97b59c7b58e7b5807b5727b5647b5567b,
        0x5497b53b7b52d7b5207b5127b5057b4f87b4ea7b4dd7b4cf7b4c27b4b57b4a87,
        0xb49b7b48e7b4807b4737b4677b45a7b44d7b4407b4337b4267b41a7b40d7b400,
        0x7b3f47b3e77b3db7b3ce7b3c27b3b57b3a97b39d7b3907b3847b3787b36c7b36,
        0x07b3547b3487b33c7b3307b3247b3187b30c7b3007b2f57b2e97b2dd7b2d27b2,
        0xc67b2ba7b2af7b2a37b2987b28d7b2817b2767b26b7b2607b2547b2497b23e7b,
        0x2337b2287b21d7b2127b2077b1fc7b1f17b1e77b1dc7b1d17b1c77b1bc7b1b17,
        0xb1a77b19c7b1927b1877b17d7b1737b1687b15e7b1547b14a7b13f7b1357b12b,
        0x7b1217b1177b10d7b1037b0f97b0ef7b0e67b0dc7b0d27b0c87b0bf7b0b57b0a,
        0xc7b0a27b0987b08f7b0867b07c7b0737b0697b0607b0577b04e7b0457b03b7b0,
        0x327b0297b0207b0177b00e7b0057affd7aff47afeb7afe27afda7afd17afc87a,
        0xfc07afb77afaf7afa67af9e7af957af8d7af857af7c7af747af6c7af647af5b7,
        0xaf537af4b7af437af3b7af337af2b7af237af1c7af147af0c7af047aefd7aef5,
        0x7aeed7aee67aede7aed77aecf7aec87aec07aeb97aeb27aeab7aea37ae9c7ae9,
        0x57ae8e7ae877ae807ae797ae727ae6b7ae647ae5d7ae567ae4f7ae497ae427ae,
        0x3b7ae357ae2e7ae277ae217ae1a7ae147ae0e7ae077ae017adfb7adf47adee7a,
        0xde87ade27addc7add67adcf7adc97adc47adbe7adb87adb27adac7ada67ada17,
        0xad9b7ad957ad907ad8a7ad847ad7f7ad797ad747ad6f7ad697ad647ad5f7ad59,
        0x7ad547ad4f7ad4a7ad457ad407ad3b7ad367ad317ad2c7ad277ad227ad1e7ad1,
        0x97ad147ad0f7ad0b7ad067ad027acfd7acf97acf47acf07aceb7ace77ace37ac,
        0xdf7acda7acd67acd27acce7acca7acc67acc27acbe7acba7acb67acb27acaf7a,
        0xcab7aca77aca47aca07ac9c7ac997ac957ac927ac8e7ac8b7ac887ac847ac817,
        0xac7e7ac7b7ac787ac747ac717ac6e7ac6b7ac687ac667ac637ac607ac5d7ac5a,
        0x7ac587ac557ac527ac507ac4d7ac4b7ac487ac467ac437ac417ac3f7ac3c7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843fe843f5843e4843ca843a88437e8434b84311842cf8428684235841de8418,
        0x08411c840b18404183fcc83f5283ed383e4f83dc783d3c83cad83c1b83b8683a,
        0xee83a54839b88391983879837d78373483690835eb835458349e833f78335083,
        0x2a88320183159830b18300982f6282ebb82e1582d6f82cc982c2582b8082add8,
        0x2a3a82998828f782857827b7827198267b825df82543824a88240f82376822de,
        0x82248821b28211e8208a81ff881f6681ed681e4681db881d2b81c9e81c1381b8,
        0x981b0081a78819f08196a818e581861817de8175b816da8165a815da8155c814,
        0xde81462813e68136b812f1812788120081189811138109d8102980fb580f4280,
        0xed080e5e80dee80d7e80d0f80ca180c3380bc780b5b80af080a8580a1c809b38,
        0x094a808e38087c80816807b08074b806e78068480621805bf8055d804fc8049c,
        0x8043d803dd8037f80321802c4802678020b801b080155800fa800a1800477ffe,
        0xf7ff977ff3f7fee87fe917fe3b7fde67fd917fd3c7fce87fc947fc417fbef7fb,
        0x9d7fb4b7fafa7faa97fa597fa097f9ba7f96b7f91c7f8ce7f8817f8347f7e77f,
        0x79b7f74f7f7037f6b87f66e7f6237f5d97f5907f5477f4fe7f4b67f46e7f4267,
        0xf3df7f3987f3527f30c7f2c67f2817f23c7f1f77f1b37f16f7f12b7f0e87f0a5,
        0x7f0627f0207efde7ef9c7ef5b7ef1a7eed97ee987ee587ee187edd97ed9a7ed5,
        0xb7ed1c7ecde7eca07ec627ec257ebe87ebab7eb6e7eb327eaf67eaba7ea7f7ea,
        0x437ea097e9ce7e9937e9597e91f7e8e67e8ac7e8737e83a7e8027e7c97e7917e,
        0x7597e7227e6ea7e6b37e67c7e6457e60f7e5d97e5a37e56d7e5377e5027e4cd7,
        0xe4987e4637e42f7e3fb7e3c77e3937e35f7e32c7e2f97e2c67e2937e2607e22e,
        0x7e1fc7e1ca7e1987e1677e1357e1047e0d37e0a27e0727e0427e0117dfe17dfb,
        0x27df827df527df237def47dec57de967de687de3a7de0b7dddd7ddb07dd827dd,
        0x547dd277dcfa7dccd7dca07dc737dc477dc1b7dbee7dbc27db977db6b7db3f7d,
        0xb147dae97dabe7da937da687da3e7da137d9e97d9bf7d9957d96b7d9417d9187,
        0xd8ef7d8c57d89c7d8737d84b7d8227d7f97d7d17d7a97d7817d7597d7317d709,
        0x7d6e27d6ba7d6937d66c7d6457d61e7d5f77d5d17d5aa7d5847d55e7d5387d51,
        0x27d4ec7d4c67d4a17d47b7d4567d4317d40c7d3e77d3c27d39d7d3797d3547d3,
        0x307d30c7d2e87d2c47d2a07d27c7d2587d2357d2117d1ee7d1cb7d1a87d1857d,
        0x1627d13f7d11d7d0fa7d0d87d0b67d0937d0717d04f7d02e7d00c7cfea7cfc97,
        0xcfa77cf867cf657cf447cf237cf027cee17cec07cea07ce7f7ce5f7ce3f7ce1e,
        0x7cdfe7cdde7cdbe7cd9f7cd7f7cd5f7cd407cd207cd017cce27ccc37cca47cc8,
        0x57cc667cc477cc297cc0a7cbec7cbcd7cbaf7cb917cb737cb557cb377cb197ca,
        0xfb7cade7cac07caa37ca857ca687ca4b7ca2e7ca117c9f47c9d77c9ba7c99e7c,
        0x9817c9647c9487c92c7c90f7c8f37c8d77c8bb7c89f7c8837c8687c84c7c8307,
        0xc8157c7f97c7de7c7c37c7a77c78c7c7717c7567c73b7c7217c7067c6eb7c6d1,
        0x7c6b67c69c7c6817c6677c64d7c6337c6197c5ff7c5e57c5cb7c5b17c5987c57,
        0xe7c5657c54b7c5327c5187c4ff7c4e67c4cd7c4b47c49b7c4827c4697c4517c4,
        0x387c41f7c4077c3ee7c3d67c3be7c3a57c38d7c3757c35d7c3457c32d7c3157c,
        0x2fd7c2e67c2ce7c2b77c29f7c2887c2707c2597c2427c22b7c2137c1fc7c1e57,
        0xc1ce7c1b87c1a17c18a7c1737c15d7c1467c1307c1197c1037c0ed7c0d77c0c0,
        0x7c0aa7c0947c07e7c0687c0537c03d7c0277c0117bffc7bfe67bfd17bfbb7bfa,
        0x67bf917bf7c7bf667bf517bf3c7bf277bf127befd7bee87bed47bebf7beaa7be,
        0x967be817be6d7be587be447be307be1b7be077bdf37bddf7bdcb7bdb77bda37b,
        0xd8f7bd7b7bd687bd547bd407bd2d7bd197bd067bcf27bcdf7bccc7bcb87bca57,
        0xbc927bc7f7bc6c7bc597bc467bc337bc207bc0d7bbfb7bbe87bbd57bbc37bbb0,
        0x7bb9e7bb8c7bb797bb677bb557bb427bb307bb1e7bb0c7bafa7bae87bad67bac,
        0x47bab37baa17ba8f7ba7e7ba6c7ba5a7ba497ba387ba267ba157ba037b9f27b9,
        0xe17b9d07b9bf7b9ae7b99d7b98c7b97b7b96a7b9597b9497b9387b9277b9177b,
        0x9067b8f67b8e57b8d57b8c47b8b47b8a47b8937b8837b8737b8637b8537b8437,
        0xb8337b8237b8137b8047b7f47b7e47b7d47b7c57b7b57b7a67b7967b7877b777,
        0x7b7687b7597b7497b73a7b72b7b71c7b70d7b6fe7b6ef7b6e07b6d17b6c27b6b,
        0x37b6a57b6967b6877b6797b66a7b65c7b64d7b63f7b6307b6227b6137b6057b5,
        0xf77b5e97b5db7b5cd7b5be7b5b07b5a37b5957b5877b5797b56b7b55d7b5507b,
        0x5427b5347b5277b5197b50c7b4fe7b4f17b4e37b4d67b4c97b4bc7b4ae7b4a17,
        0xb4947b4877b47a7b46d7b4607b4537b4467b4397b42d7b4207b4137b4077b3fa,
        0x7b3ed7b3e17b3d47b3c87b3bb7b3af7b3a37b3967b38a7b37e7b3727b3667b35,
        0xa7b34e7b3427b3367b32a7b31e7b3127b3067b2fa7b2ef7b2e37b2d77b2cc7b2,
        0xc07b2b57b2a97b29e7b2927b2877b27c7b2707b2657b25a7b24f7b2447b2397b,
        0x22d7b2227b2187b20d7b2027b1f77b1ec7b1e17b1d77b1cc7b1c17b1b77b1ac7,
        0xb1a17b1977b18d7b1827b1787b16d7b1637b1597b14f7b1447b13a7b1307b126,
        0x7b11c7b1127b1087b0fe7b0f47b0eb7b0e17b0d77b0cd7b0c47b0ba7b0b07b0a,
        0x77b09d7b0947b08a7b0817b0777b06e7b0657b05c7b0527b0497b0407b0377b0,
        0x2e7b0257b01c7b0137b00a7b0017aff87afef7afe77afde7afd57afcd7afc47a,
        0xfbb7afb37afaa7afa27af997af917af897af807af787af707af687af607af577,
        0xaf4f7af477af3f7af377af2f7af277af207af187af107af087af017aef97aef1,
        0x7aeea7aee27aedb7aed37aecc7aec47aebd7aeb57aeae7aea77aea07ae997ae9,
        0x17ae8a7ae837ae7c7ae757ae6e7ae677ae607ae5a7ae537ae4c7ae457ae3f7ae,
        0x387ae317ae2b7ae247ae1e7ae177ae117ae0a7ae047adfe7adf77adf17adeb7a,
        0xde57addf7add97add37adcc7adc77adc17adbb7adb57adaf7ada97ada37ad9e7,
        0xad987ad927ad8d7ad877ad827ad7c7ad777ad717ad6c7ad677ad617ad5c7ad57,
        0x7ad527ad4d7ad477ad427ad3d7ad387ad337ad2e7ad2a7ad257ad207ad1b7ad1,
        0x67ad127ad0d7ad097ad047acff7acfb7acf67acf27acee7ace97ace57ace17ac,
        0xdd7acd87acd47acd07accc7acc87acc47acc07acbc7acb87acb47acb17acad7a,
        0xca97aca57aca27ac9e7ac9b7ac977ac947ac907ac8d7ac897ac867ac837ac807,
        0xac7c7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5e7ac5c7ac59,
        0x7ac567ac547ac517ac4e7ac4c7ac497ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1e7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac107ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 241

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
        checkHeight grid (reachTick 203 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P241
