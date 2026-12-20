import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086fd886f6386ea386da086c6286af68695b867a3865d2863ed861fb8600,
        0x585e0b85c1185a1885826856398545585279850a484eda84d1b84b63849b5848,
        0x1084676844e48435b841da8406283ef383d8b83c2b83ad48398283838836f583,
        0x5b78348183351832268310182fe282ec882db382ca482b9982a9282991828938,
        0x279a826a5825b4824c7823de822f882216821378205c81f8481eaf81ddd81d0e,
        0x81c4281b7981ab3819ef8192e8186f817b3816fa816428158d814db8142a8137,
        0xc812d0812258117d810d78103380f9080ef080e5180db480d1880c7f80be780b,
        0x5080abb80a28809968090680877807ea8075e806d38064a805c28053b804b680,
        0x431803af8032d802ac8022d801af80132800b68003b7ffc17ff487fed17fe5a7,
        0xfde47fd6f7fcfc7fc897fc177fba67fb367fac77fa597f9eb7f97f7f9137f8a8,
        0x7f83e7f7d57f76c7f7057f69e7f6377f5d27f56d7f50a7f4a67f4447f3e27f38,
        0x17f3207f2c17f2627f2037f1a57f1487f0ec7f0907f0357efda7ef807ef267ee,
        0xcd7ee757ee1d7edc67ed6f7ed197ecc47ec6f7ec1a7ebc67eb737eb207eacd7e,
        0xa7b7ea2a7e9d97e9887e9387e8e97e89a7e84b7e7fd7e7af7e7627e7157e6c97,
        0xe67d7e6317e5e67e59c7e5517e5087e4be7e4757e42d7e3e47e39c7e3557e30e,
        0x7e2c77e2817e23b7e1f57e1b07e16b7e1277e0e37e09f7e05b7e0187dfd57df9,
        0x37df517df0f7dece7de8d7de4c7de0b7ddcb7dd8b7dd4c7dd0d7dcce7dc8f7dc,
        0x517dc137dbd57db987db5b7db1e7dae17daa57da697da2d7d9f27d9b77d97c7d,
        0x9417d9077d8cd7d8937d8597d8207d7e77d7ae7d7757d73d7d7057d6cd7d6967,
        0xd65e7d6277d5f17d5ba7d5847d54d7d5187d4e27d4ac7d4777d4427d40d7d3d9,
        0x7d3a57d3707d33d7d3097d2d57d2a27d26f7d23c7d20a7d1d77d1a57d1737d14,
        0x17d1107d0de7d0ad7d07c7d04b7d01b7cfea7cfba7cf8a7cf5a7cf2a7cefb7ce,
        0xcb7ce9c7ce6d7ce3f7ce107cde27cdb37cd857cd577cd2a7ccfc7cccf7cca27c,
        0xc757cc487cc1b7cbef7cbc27cb967cb6a7cb3e7cb137cae77cabc7ca917ca657,
        0xca3b7ca107c9e57c9bb7c9917c9667c93c7c9137c8e97c8bf7c8967c86d7c844,
        0x7c81b7c7f27c7c97c7a17c7787c7507c7287c7007c6d87c6b17c6897c6627c63,
        0xb7c6137c5ec7c5c67c59f7c5787c5527c52c7c5057c4df7c4b97c4937c46e7c4,
        0x487c4237c3fd7c3d87c3b37c38e7c3697c3457c3207c2fc7c2d77c2b37c28f7c,
        0x26b7c2477c2247c2007c1dc7c1b97c1967c1737c1507c12d7c10a7c0e77c0c57,
        0xc0a27c0807c05d7c03b7c0197bff77bfd57bfb47bf927bf717bf4f7bf2e7bf0d,
        0x7beec7becb7beaa7be897be687be487be277be077bde77bdc67bda67bd867bd6,
        0x77bd477bd277bd087bce87bcc97bca97bc8a7bc6b7bc4c7bc2d7bc0e7bbf07bb,
        0xd17bbb37bb947bb767bb577bb397bb1b7bafd7badf7bac27baa47ba867ba697b,
        0xa4b7ba2e7ba117b9f37b9d67b9b97b99c7b9807b9637b9467b92a7b90d7b8f17,
        0xb8d47b8b87b89c7b8807b8647b8487b82c7b8107b7f57b7d97b7be7b7a27b787,
        0x7b76c7b7507b7357b71a7b6ff7b6e57b6ca7b6af7b6947b67a7b65f7b6457b62,
        0xb7b6107b5f67b5dc7b5c27b5a87b58e7b5747b55b7b5417b5287b50e7b4f57b4,
        0xdb7b4c27b4a97b4907b4777b45e7b4457b42c7b4137b3fa7b3e27b3c97b3b17b,
        0x3987b3807b3677b34f7b3377b31f7b3077b2ef7b2d77b2bf7b2a87b2907b2787,
        0xb2617b2497b2327b21b7b2037b1ec7b1d57b1be7b1a77b1907b1797b1627b14b,
        0x7b1357b11e7b1077b0f17b0db7b0c47b0ae7b0987b0817b06b7b0557b03f7b02,
        0x97b0137affe7afe87afd27afbd7afa77af917af7c7af677af517af3c7af277af,
        0x127aefd7aee87aed37aebe7aea97ae947ae7f7ae6b7ae567ae417ae2d7ae187a,
        0xe047adf07addb7adc77adb37ad9f7ad8b7ad777ad637ad4f7ad3b7ad287ad147,
        0xad007aced7acd97acc67acb27ac9f7ac8b7ac787ac657ac527ac3f7ac2c7ac19,
        0x7ac067abf37abe07abcd7abbb7aba87ab957ab837ab707ab5e7ab4b7ab397ab2,
        0x77ab147ab027aaf07aade7aacc7aaba7aaa87aa967aa847aa727aa617aa4f7aa,
        0x3d7aa2c7aa1a7aa097a9f77a9e67a9d57a9c37a9b27a9a17a9907a97f7a96e7a,
        0x95d7a94c7a93b7a92a7a9197a9087a8f87a8e77a8d67a8c67a8b57a8a57a8957,
        0xa8847a8747a8647a8537a8437a8337a8237a8137a8037a7f37a7e37a7d37a7c4,
        0x7a7b47a7a47a7957a7857a7757a7667a7577a7477a7387a7287a7197a70a7a6f,
        0xb7a6ec7a6dd7a6cd7a6be7a6b07a6a17a6927a6837a6747a6657a6577a6487a6,
        0x3a7a62b7a61c7a60e7a6007a5f17a5e37a5d57a5c67a5b87a5aa7a59c7a58e7a,
        0x5807a5727a5647a5567a5487a53a7a52d7a51f7a5117a5047a4f67a4e97a4db7,
        0xa4ce7a4c07a4b37a4a67a4987a48b7a47e7a4717a4647a4577a44a7a43d7a430,
        0x7a4237a4167a4097a3fc7a3f07a3e37a3d67a3ca7a3bd7a3b17a3a47a3987a38,
        0xb7a37f7a3737a3667a35a7a34e7a3427a3367a32a7a31e7a3127a3067a2fa7a2,
        0xee7a2e27a2d67a2cb7a2bf7a2b37a2a87a29c7a2917a2857a27a7a26e7a2637a,
        0x2587a24c7a2417a2367a22b7a2207a2147a2097a1fe7a1f37a1e97a1de7a1d37,
        0xa1c87a1bd7a1b37a1a87a19d7a1937a1887a17e7a1737a1697a15e7a1547a14a,
        0x7a13f7a1357a12b7a1217a1177a10c7a1027a0f87a0ee7a0e47a0db7a0d17a0c,
        0x77a0bd7a0b37a0aa7a0a07a0967a08d7a0837a07a7a0707a0677a05e7a0547a0,
        0x4b7a0427a0397a02f7a0267a01d7a0147a00b7a00279ff979ff079fe779fde79,
        0xfd679fcd79fc479fbb79fb379faa79fa279f9979f9179f8879f8079f7779f6f7,
        0x9f6779f5f79f5679f4e79f4679f3e79f3679f2e79f2679f1e79f1679f0e79f06,
        0x79eff79ef779eef79ee779ee079ed879ed179ec979ec279eba79eb379eab79ea,
        0x479e9d79e9679e8e79e8779e8079e7979e7279e6b79e6479e5d79e5679e4f79e,
        0x4879e4179e3b79e3479e2d79e2779e2079e1a79e1379e0d79e0679e0079df979,
        0xdf379ded79de679de079dda79dd479dce79dc879dc279dbc79db679db079daa7,
        0x9da479d9e79d9979d9379d8d79d8879d8279d7d79d7779d7279d6c79d6779d61,
        0x79d5c79d5779d5279d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d1,
        0xf79d1a79d1679d1179d0c79d0879d0379cfe79cfa79cf579cf179cec79ce879c,
        0xe479cdf79cdb79cd779cd379ccf79cca79cc679cc279cbe79cba79cb779cb379,
        0xcaf79cab79ca779ca479ca079c9c79c9979c9579c9279c8e79c8b79c8779c847,
        0x9c8179c7e79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5a79c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86fec86f9d86f0286e2186cff86baa86a258687c866b6864db862ef860fc85f0,
        0x485d0985b0f8591a8572b85543853638518b84fbc84df784c3b84a89848df847,
        0x40845aa8441c842988411b83fa883e3d83cd983b7d83a28838db837948365483,
        0x51b833e7832ba831928307082f5482e3d82d2a82c1d82b1482a1082911828168,
        0x271f8262c8253d824528236a82286821a6820c981fef81f1981e4581d7581ca7,
        0x81bdd81b1581a508198e818ce81811817568169d815e78153481482813d28132,
        0x58127a811d18112a8108480fe180f3f80ea080e0280d6680ccb80c3280b9b80b,
        0x0580a71809df8094e808be80830807a3807188068e806058057e804f88047380,
        0x3f08036d802ec8026c801ee80170800f4800787fffe7ff847ff0c7fe957fe1f7,
        0xfdaa7fd357fcc27fc507fbde7fb6e7fafe7fa8f7fa227f9b57f9487f8dd7f873,
        0x7f8097f7a07f7387f6d17f66a7f6057f5a07f53b7f4d87f4757f4137f3b17f35,
        0x17f2f07f2917f2327f1d47f1777f11a7f0be7f0627f0077efad7ef537eefa7ee,
        0xa17ee497edf17ed9b7ed447ecee7ec997ec447ebf07eb9c7eb497eaf67eaa47e,
        0xa527ea017e9b17e9607e9117e8c17e8727e8247e7d67e7897e73c7e6ef7e6a37,
        0xe6577e60c7e5c17e5777e52c7e4e37e49a7e4517e4087e3c07e3797e3317e2ea,
        0x7e2a47e25e7e2187e1d37e18e7e1497e1057e0c17e07d7e03a7dff77dfb47df7,
        0x27df307deee7dead7de6c7de2c7ddeb7ddab7dd6c7dd2c7dced7dcae7dc707dc,
        0x327dbf47dbb67db797db3c7daff7dac37da877da4b7da0f7d9d47d9997d95e7d,
        0x9247d8ea7d8b07d8767d83c7d8037d7ca7d7927d7597d7217d6e97d6b17d67a7,
        0xd6437d60c7d5d57d59f7d5687d5327d4fd7d4c77d4927d45d7d4287d3f37d3bf,
        0x7d38a7d3567d3237d2ef7d2bc7d2897d2567d2237d1f07d1be7d18c7d15a7d12,
        0x87d0f77d0c67d0947d0647d0337d0027cfd27cfa27cf727cf427cf127cee37ce,
        0xb47ce857ce567ce277cdf97cdca7cd9c7cd6e7cd417cd137cce67ccb87cc8b7c,
        0xc5e7cc327cc057cbd97cbac7cb807cb547cb287cafd7cad17caa67ca7b7ca507,
        0xca257c9fb7c9d07c9a67c97b7c9517c9287c8fe7c8d47c8ab7c8817c8587c82f,
        0x7c8067c7de7c7b57c78d7c7647c73c7c7147c6ec7c6c57c69d7c6757c64e7c62,
        0x77c6007c5d97c5b27c58c7c5657c53f7c5187c4f27c4cc7c4a67c4817c45b7c4,
        0x357c4107c3eb7c3c67c3a17c37c7c3577c3327c30e7c2ea7c2c57c2a17c27d7c,
        0x2597c2357c2127c1ee7c1cb7c1a77c1847c1617c13e7c11b7c0f87c0d67c0b37,
        0xc0917c06f7c04c7c02a7c0087bfe67bfc57bfa37bf817bf607bf3f7bf1d7befc,
        0x7bedb7beba7be997be797be587be387be177bdf77bdd77bdb67bd967bd767bd5,
        0x77bd377bd177bcf87bcd87bcb97bc9a7bc7b7bc5c7bc3d7bc1e7bbff7bbe07bb,
        0xc27bba37bb857bb677bb487bb2a7bb0c7baee7bad07bab37ba957ba777ba5a7b,
        0xa3d7ba1f7ba027b9e57b9c87b9ab7b98e7b9717b9557b9387b91b7b8ff7b8e37,
        0xb8c67b8aa7b88e7b8727b8567b83a7b81e7b8037b7e77b7cb7b7b07b7957b779,
        0x7b75e7b7437b7287b70d7b6f27b6d77b6bc7b6a27b6877b66d7b6527b6387b61,
        0xd7b6037b5e97b5cf7b5b57b59b7b5817b5687b54e7b5347b51b7b5017b4e87b4,
        0xcf7b4b57b49c7b4837b46a7b4517b4387b41f7b4077b3ee7b3d57b3bd7b3a47b,
        0x38c7b3747b35b7b3437b32b7b3137b2fb7b2e37b2cb7b2b37b29c7b2847b26d7,
        0xb2557b23e7b2267b20f7b1f87b1e07b1c97b1b27b19b7b1847b16e7b1577b140,
        0x7b1297b1137b0fc7b0e67b0cf7b0b97b0a37b08d7b0767b0607b04a7b0347b01,
        0xe7b0097aff37afdd7afc77afb27af9c7af877af717af5c7af477af317af1c7af,
        0x077aef27aedd7aec87aeb37ae9e7ae8a7ae757ae607ae4c7ae377ae237ae0e7a,
        0xdfa7ade67add17adbd7ada97ad957ad817ad6d7ad597ad457ad317ad1e7ad0a7,
        0xacf67ace37accf7acbc7aca87ac957ac827ac6f7ac5b7ac487ac357ac227ac0f,
        0x7abfc7abe97abd77abc47abb17ab9f7ab8c7ab797ab677ab547ab427ab307ab1,
        0xd7ab0b7aaf97aae77aad57aac37aab17aa9f7aa8d7aa7b7aa6a7aa587aa467aa,
        0x357aa237aa117aa007a9ef7a9dd7a9cc7a9bb7a9a97a9987a9877a9767a9657a,
        0x9547a9437a9327a9227a9117a9007a8ef7a8df7a8ce7a8be7a8ad7a89d7a88c7,
        0xa87c7a86c7a85c7a84b7a83b7a82b7a81b7a80b7a7fb7a7eb7a7db7a7cc7a7bc,
        0x7a7ac7a79c7a78d7a77d7a76e7a75e7a74f7a73f7a7307a7217a7127a7027a6f,
        0x37a6e47a6d57a6c67a6b77a6a87a6997a68a7a67c7a66d7a65e7a64f7a6417a6,
        0x327a6247a6157a6077a5f87a5ea7a5dc7a5ce7a5bf7a5b17a5a37a5957a5877a,
        0x5797a56b7a55d7a54f7a5417a5347a5267a5187a50b7a4fd7a4ef7a4e27a4d47,
        0xa4c77a4ba7a4ac7a49f7a4927a4847a4777a46a7a45d7a4507a4437a4367a429,
        0x7a41c7a40f7a4037a3f67a3e97a3dd7a3d07a3c37a3b77a3aa7a39e7a3917a38,
        0x57a3797a36c7a3607a3547a3487a33c7a3307a3247a3187a30c7a3007a2f47a2,
        0xe87a2dc7a2d07a2c57a2b97a2ad7a2a27a2967a28b7a27f7a2747a2697a25d7a,
        0x2527a2477a23b7a2307a2257a21a7a20f7a2047a1f97a1ee7a1e37a1d87a1cd7,
        0xa1c37a1b87a1ad7a1a37a1987a18d7a1837a1787a16e7a1637a1597a14f7a144,
        0x7a13a7a1307a1267a11c7a1117a1077a0fd7a0f37a0e97a0e07a0d67a0cc7a0c,
        0x27a0b87a0af7a0a57a09b7a0927a0887a07f7a0757a06c7a0627a0597a0507a0,
        0x467a03d7a0347a02b7a0227a0197a00f7a00679ffe79ff579fec79fe379fda79,
        0xfd179fc979fc079fb779faf79fa679f9d79f9579f8c79f8479f7c79f7379f6b7,
        0x9f6379f5a79f5279f4a79f4279f3a79f3279f2a79f2279f1a79f1279f0a79f02,
        0x79efb79ef379eeb79ee479edc79ed479ecd79ec579ebe79eb679eaf79ea879ea,
        0x079e9979e9279e8b79e8479e7c79e7579e6e79e6779e6079e5979e5379e4c79e,
        0x4579e3e79e3779e3179e2a79e2379e1d79e1679e1079e0979e0379dfd79df679,
        0xdf079dea79de379ddd79dd779dd179dcb79dc579dbf79db979db379dad79da77,
        0x9da179d9c79d9679d9079d8b79d8579d7f79d7a79d7479d6f79d6979d6479d5f,
        0x79d5979d5479d4f79d4a79d4579d3f79d3a79d3579d3079d2b79d2779d2279d1,
        0xd79d1879d1379d0f79d0a79d0579d0179cfc79cf879cf379cef79cea79ce679c,
        0xe279cdd79cd979cd579cd179ccd79cc879cc479cc079cbc79cb979cb579cb179,
        0xcad79ca979ca579ca279c9e79c9b79c9779c9379c9079c8d79c8979c8679c827,
        0x9c7f79c7c79c7979c7679c7279c6f79c6c79c6979c6679c6379c6179c5e79c5b,
        0x79c5879c5579c5379c5079c4e79c4b79c4979c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 252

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
        checkHeight grid (reachTick 199 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P252
