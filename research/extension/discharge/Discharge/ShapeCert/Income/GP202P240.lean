import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffc83fef83fda83fbc83f9783f6a83f3483ef783eb383e6783e1483db,
        0xc83d5c83cf683c8b83c1a83ba483b2983aaa83a268399e8391383885837f3837,
        0x5e836c78362e83592834f483455833b58331383270831cc831278308282fdc82,
        0xf3682e9082de982d4282c9c82bf682b5082aaa82a0582960828bc82819827758,
        0x26d38263182591824f182452823b38231682279821de82143820aa8201181f79,
        0x81ee381e4d81db881d2481c9281c0081b6f81ae081a51819c481937818ac8182,
        0x1817978170f81687816018157b814f781473813f08136f812ee8126e811ef811,
        0x71810f48107880ffd80f8380f0980e9080e1980da280d2c80cb780c4380bcf80,
        0xb5c80aeb80a7a80a098099a8092b808bd80850807e4807788070d806a38063a8,
        0x05d180569805018049b80435803d08036b80307802a480241801df8017e8011d,
        0x800bd8005d7fffe7ffa07ff427fee57fe897fe2d7fdd17fd777fd1c7fcc37fc6,
        0x97fc117fbb97fb617fb0a7fab47fa5e7fa087f9b37f95f7f90b7f8b77f8647f8,
        0x127f7c07f76e7f71d7f6cc7f67c7f62c7f5dd7f58e7f5407f4f27f4a47f4577f,
        0x40a7f3be7f3727f3277f2db7f2917f2477f1fd7f1b37f16a7f1217f0d97f0917,
        0xf04a7f0027efbb7ef757ef2f7eee97eea47ee5f7ee1a7edd67ed927ed4e7ed0b,
        0x7ecc87ec857ec427ec007ebbf7eb7d7eb3c7eafc7eabb7ea7b7ea3b7e9fc7e9b,
        0xc7e97d7e93f7e9007e8c27e8857e8477e80a7e7cd7e7907e7547e7187e6dc7e6,
        0xa17e6657e62a7e5f07e5b57e57b7e5417e5077e4ce7e4957e45c7e4237e3ea7e,
        0x3b27e37a7e3437e30b7e2d47e29d7e2667e2307e1f97e1c37e18d7e1587e1227,
        0xe0ed7e0b87e0837e04f7e01b7dfe67dfb37df7f7df4c7df187dee57deb27de80,
        0x7de4d7de1b7dde97ddb77dd867dd547dd237dcf27dcc17dc917dc607dc307dc0,
        0x07dbd07dba07db717db417db127dae37dab47da867da577da297d9fb7d9cd7d9,
        0x9f7d9727d9447d9177d8ea7d8bd7d8907d8647d8377d80b7d7df7d7b37d7877d,
        0x75c7d7307d7057d6da7d6af7d6847d65a7d62f7d6057d5db7d5b07d5877d55d7,
        0xd5337d50a7d4e07d4b77d48e7d4657d43d7d4147d3ec7d3c37d39b7d3737d34b,
        0x7d3237d2fc7d2d47d2ad7d2867d25f7d2387d2117d1ea7d1c47d19d7d1777d15,
        0x17d12b7d1057d0df7d0ba7d0947d06f7d0497d0247cfff7cfda7cfb67cf917cf,
        0x6c7cf487cf247ceff7cedb7ceb77ce947ce707ce4c7ce297ce067cde27cdbf7c,
        0xd9c7cd797cd567cd347cd117ccef7cccc7ccaa7cc887cc667cc447cc227cc007,
        0xcbdf7cbbd7cb9c7cb7b7cb5a7cb387cb177caf77cad67cab57ca957ca747ca54,
        0x7ca347ca137c9f37c9d37c9b37c9947c9747c9547c9357c9167c8f67c8d77c8b,
        0x87c8997c87a7c85b7c83d7c81e7c7ff7c7e17c7c37c7a47c7867c7687c74a7c7,
        0x2c7c70f7c6f17c6d37c6b67c6987c67b7c65e7c6407c6237c6067c5e97c5cc7c,
        0x5b07c5937c5767c55a7c53e7c5217c5057c4e97c4cd7c4b17c4957c4797c45d7,
        0xc4427c4267c40a7c3ef7c3d47c3b87c39d7c3827c3677c34c7c3317c3167c2fc,
        0x7c2e17c2c67c2ac7c2927c2777c25d7c2437c2297c20f7c1f57c1db7c1c17c1a,
        0x77c18e7c1747c15a7c1417c1287c10e7c0f57c0dc7c0c37c0aa7c0917c0787c0,
        0x5f7c0467c02e7c0157bffd7bfe47bfcc7bfb37bf9b7bf837bf6b7bf537bf3b7b,
        0xf237bf0b7bef37bedc7bec47bead7be957be7e7be667be4f7be387be217be097,
        0xbdf27bddb7bdc47bdae7bd977bd807bd697bd537bd3c7bd267bd0f7bcf97bce3,
        0x7bccd7bcb67bca07bc8a7bc747bc5e7bc497bc337bc1d7bc077bbf27bbdc7bbc,
        0x77bbb17bb9c7bb877bb717bb5c7bb477bb327bb1d7bb087baf37bade7baca7ba,
        0xb57baa07ba8c7ba777ba637ba4e7ba3a7ba267ba117b9fd7b9e97b9d57b9c17b,
        0x9ad7b9997b9857b9717b95e7b94a7b9367b9237b90f7b8fc7b8e87b8d57b8c27,
        0xb8ae7b89b7b8887b8757b8627b84f7b83c7b8297b8167b8037b7f17b7de7b7cb,
        0x7b7b97b7a67b7947b7817b76f7b75d7b74b7b7387b7267b7147b7027b6f07b6d,
        0xe7b6cc7b6ba7b6a97b6977b6857b6737b6627b6507b63f7b62d7b61c7b60b7b5,
        0xf97b5e87b5d77b5c67b5b57b5a47b5937b5827b5717b5607b54f7b53e7b52e7b,
        0x51d7b50c7b4fc7b4eb7b4db7b4cb7b4ba7b4aa7b49a7b4897b4797b4697b4597,
        0xb4497b4397b4297b4197b4097b3f97b3ea7b3da7b3ca7b3bb7b3ab7b39c7b38c,
        0x7b37d7b36d7b35e7b34f7b33f7b3307b3217b3127b3037b2f47b2e57b2d67b2c,
        0x77b2b87b2a97b29b7b28c7b27d7b26f7b2607b2517b2437b2357b2267b2187b2,
        0x097b1fb7b1ed7b1df7b1d17b1c37b1b47b1a67b1997b18b7b17d7b16f7b1617b,
        0x1537b1467b1387b12a7b11d7b10f7b1027b0f47b0e77b0da7b0cc7b0bf7b0b27,
        0xb0a47b0977b08a7b07d7b0707b0637b0567b0497b03c7b0307b0237b0167b009,
        0x7affd7aff07afe47afd77afcb7afbe7afb27afa57af997af8d7af807af747af6,
        0x87af5c7af507af447af387af2c7af207af147af087aefc7aef17aee57aed97ae,
        0xce7aec27aeb77aeab7aea07ae947ae897ae7d7ae727ae677ae5c7ae507ae457a,
        0xe3a7ae2f7ae247ae197ae0e7ae037adf87aded7ade37add87adcd7adc27adb87,
        0xadad7ada37ad987ad8e7ad837ad797ad6e7ad647ad5a7ad507ad457ad3b7ad31,
        0x7ad277ad1d7ad137ad097acff7acf57aceb7ace17acd87acce7acc47acba7acb,
        0x17aca77ac9e7ac947ac8b7ac817ac787ac6f7ac657ac5c7ac537ac497ac407ac,
        0x377ac2e7ac257ac1c7ac137ac0a7ac017abf87abf07abe77abde7abd57abcd7a,
        0xbc47abbb7abb37abaa7aba27ab997ab917ab897ab807ab787ab707ab677ab5f7,
        0xab577ab4f7ab477ab3f7ab377ab2f7ab277ab1f7ab177ab107ab087ab007aaf8,
        0x7aaf17aae97aae27aada7aad37aacb7aac47aabc7aab57aaae7aaa67aa9f7aa9,
        0x87aa917aa8a7aa837aa7c7aa757aa6e7aa677aa607aa597aa527aa4b7aa457aa,
        0x3e7aa377aa317aa2a7aa237aa1d7aa167aa107aa0a7aa037a9fd7a9f77a9f07a,
        0x9ea7a9e47a9de7a9d87a9d27a9cc7a9c67a9c07a9ba7a9b47a9ae7a9a87a9a27,
        0xa99d7a9977a9917a98c7a9867a9817a97b7a9767a9707a96b7a9667a9607a95b,
        0x7a9567a9517a94b7a9467a9417a93c7a9377a9327a92d7a9287a9247a91f7a91,
        0xa7a9157a9117a90c7a9077a9037a8fe7a8fa7a8f57a8f17a8ed7a8e87a8e47a8,
        0xe07a8db7a8d77a8d37a8cf7a8cb7a8c77a8c37a8bf7a8bb7a8b77a8b37a8b07a,
        0x8ac7a8a87a8a47a8a17a89d7a89a7a8967a8937a88f7a88c7a8887a8857a8827,
        0xa87e7a87b7a8787a8757a8727a86f7a86c7a8697a8667a8637a8607a85d7a85b,
        0x7a8587a8557a8537a8507a84d7a84b7a8487a8467a8447a8417a83f7a83d7a83,
        0xa7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83ffe83ff583fe483fcb83faa83f8083f4f83f1583ed583e8d83e3e83de883d8,
        0xc83d2983cc083c5283bdf83b6683ae983a68839e283959838cc8383b837a8837,
        0x128367a835df83543834a48340483363832c18321d83179830d48302e82f8882,
        0xee282e3c82d9582cef82c4882ba282afd82a57829b28290e8286a827c6827248,
        0x2682825e182540824a18240282364822c78222b82190820f68205d81fc581f2e,
        0x81e9781e0281d6e81cdb81c4981bb781b2781a9881a0a8197d818f181866817d,
        0xc81753816cb81644815be81539814b581431813af8132e812ae8122e811b0811,
        0x32810b68103a80fbf80f4680ecd80e5480ddd80d6780cf180c7c80c0980b9680,
        0xb2380ab280a41809d180962808f4808878081a807ae80742806d88066e806058,
        0x059d80535804ce80468804028039d80339802d58027280210801ae8014d800ed,
        0x8008d8002e7ffcf7ff717ff147feb77fe5b7fdff7fda47fd497fcef7fc967fc3,
        0xd7fbe57fb8d7fb367fadf7fa897fa337f9de7f9897f9357f8e17f88e7f83b7f7,
        0xe97f7977f7457f6f47f6a47f6547f6057f5b57f5677f5197f4cb7f47d7f4307f,
        0x3e47f3987f34c7f3017f2b67f26c7f2227f1d87f18f7f1467f0fd7f0b57f06d7,
        0xf0267efdf7ef987ef527ef0c7eec67ee817ee3c7edf87edb47ed707ed2c7ece9,
        0x7eca67ec647ec217ebe07eb9e7eb5d7eb1c7eadb7ea9b7ea5b7ea1b7e9dc7e99,
        0xd7e95e7e91f7e8e17e8a37e8667e8287e7eb7e7af7e7727e7367e6fa7e6be7e6,
        0x837e6487e60d7e5d27e5987e55e7e5247e4ea7e4b17e4787e43f7e4077e3ce7e,
        0x3967e35e7e3277e2ef7e2b87e2817e24b7e2147e1de7e1a87e1727e13d7e1087,
        0xe0d37e09e7e0697e0357e0007dfcd7df997df657df327deff7decc7de997de67,
        0x7de347de027ddd07dd9e7dd6d7dd3c7dd0a7dcda7dca97dc787dc487dc187dbe,
        0x87dbb87db887db597db2a7dafb7dacc7da9d7da6e7da407da127d9e47d9b67d9,
        0x887d95b7d92e7d9007d8d37d8a77d87a7d84e7d8217d7f57d7c97d79d7d7727d,
        0x7467d71b7d6ef7d6c47d69a7d66f7d6447d61a7d5f07d5c57d59b7d5727d5487,
        0xd51e7d4f57d4cc7d4a37d47a7d4517d4287d4007d3d77d3af7d3877d35f7d337,
        0x7d3107d2e87d2c17d2997d2727d24b7d2247d1fe7d1d77d1b17d18a7d1647d13,
        0xe7d1187d0f27d0cc7d0a77d0817d05c7d0377d0127cfed7cfc87cfa37cf7f7cf,
        0x5a7cf367cf127ceed7cec97cea67ce827ce5e7ce3b7ce177cdf47cdd17cdae7c,
        0xd8b7cd687cd457cd227cd007ccdd7ccbb7cc997cc777cc557cc337cc117cbf07,
        0xcbce7cbad7cb8b7cb6a7cb497cb287cb077cae67cac57caa57ca847ca647ca44,
        0x7ca237ca037c9e37c9c37c9a47c9847c9647c9457c9257c9067c8e77c8c87c8a,
        0x97c88a7c86b7c84c7c82d7c80f7c7f07c7d27c7b47c7957c7777c7597c73b7c7,
        0x1d7c7007c6e27c6c47c6a77c68a7c66c7c64f7c6327c6157c5f87c5db7c5be7c,
        0x5a17c5857c5687c54c7c52f7c5137c4f77c4db7c4bf7c4a37c4877c46b7c44f7,
        0xc4347c4187c3fd7c3e17c3c67c3ab7c3907c3757c35a7c33f7c3247c3097c2ee,
        0x7c2d47c2b97c29f7c2847c26a7c2507c2367c21c7c2027c1e87c1ce7c1b47c19,
        0xa7c1817c1677c14e7c1347c11b7c1027c0e87c0cf7c0b67c09d7c0847c06c7c0,
        0x537c03a7c0217c0097bff07bfd87bfc07bfa77bf8f7bf777bf5f7bf477bf2f7b,
        0xf177beff7bee87bed07beb87bea17be897be727be5b7be437be2c7be157bdfe7,
        0xbde77bdd07bdb97bda27bd8b7bd757bd5e7bd487bd317bd1b7bd047bcee7bcd8,
        0x7bcc27bcab7bc957bc7f7bc697bc547bc3e7bc287bc127bbfd7bbe77bbd27bbb,
        0xc7bba77bb917bb7c7bb677bb527bb3d7bb287bb137bafe7bae97bad47babf7ba,
        0xab7ba967ba817ba6d7ba587ba447ba307ba1b7ba077b9f37b9df7b9cb7b9b77b,
        0x9a37b98f7b97b7b9677b9547b9407b92c7b9197b9057b8f27b8df7b8cb7b8b87,
        0xb8a57b8917b87e7b86b7b8587b8457b8327b8207b80d7b7fa7b7e77b7d57b7c2,
        0x7b7b07b79d7b78b7b7787b7667b7547b7417b72f7b71d7b70b7b6f97b6e77b6d,
        0x57b6c37b6b17b6a07b68e7b67c7b66b7b6597b6487b6367b6257b6137b6027b5,
        0xf17b5e07b5ce7b5bd7b5ac7b59b7b58a7b5797b5687b5587b5477b5367b5257b,
        0x5157b5047b4f47b4e37b4d37b4c27b4b27b4a27b4917b4817b4717b4617b4517,
        0xb4417b4317b4217b4117b4017b3f27b3e27b3d27b3c27b3b37b3a37b3947b384,
        0x7b3757b3667b3567b3477b3387b3297b3197b30a7b2fb7b2ec7b2dd7b2ce7b2c,
        0x07b2b17b2a27b2937b2857b2767b2677b2597b24a7b23c7b22d7b21f7b2117b2,
        0x027b1f47b1e67b1d87b1ca7b1bc7b1ad7b1a07b1927b1847b1767b1687b15a7b,
        0x14c7b13f7b1317b1247b1167b1087b0fb7b0ee7b0e07b0d37b0c67b0b87b0ab7,
        0xb09e7b0917b0847b0777b06a7b05d7b0507b0437b0367b0297b01c7b0107b003,
        0x7aff67afea7afdd7afd17afc47afb87afab7af9f7af937af877af7a7af6e7af6,
        0x27af567af4a7af3e7af327af267af1a7af0e7af027aef77aeeb7aedf7aed47ae,
        0xc87aebc7aeb17aea57ae9a7ae8e7ae837ae787ae6c7ae617ae567ae4b7ae407a,
        0xe357ae2a7ae1f7ae147ae097adfe7adf37ade87addd7add37adc87adbd7adb37,
        0xada87ad9d7ad937ad887ad7e7ad747ad697ad5f7ad557ad4a7ad407ad367ad2c,
        0x7ad227ad187ad0e7ad047acfa7acf07ace67acdd7acd37acc97acbf7acb67aca,
        0xc7aca27ac997ac8f7ac867ac7d7ac737ac6a7ac617ac577ac4e7ac457ac3c7ac,
        0x337ac2a7ac217ac187ac0f7ac067abfd7abf47abeb7abe27abda7abd17abc87a,
        0xbc07abb77abaf7aba67ab9e7ab957ab8d7ab847ab7c7ab747ab6c7ab637ab5b7,
        0xab537ab4b7ab437ab3b7ab337ab2b7ab237ab1b7ab137ab0c7ab047aafc7aaf5,
        0x7aaed7aae57aade7aad67aacf7aac77aac07aab97aab17aaaa7aaa37aa9c7aa9,
        0x47aa8d7aa867aa7f7aa787aa717aa6a7aa637aa5c7aa557aa4f7aa487aa417aa,
        0x3a7aa347aa2d7aa277aa207aa1a7aa137aa0d7aa067aa007a9fa7a9f37a9ed7a,
        0x9e77a9e17a9db7a9d57a9cf7a9c97a9c37a9bd7a9b77a9b17a9ab7a9a57a9a07,
        0xa99a7a9947a98f7a9897a9837a97e7a9787a9737a96e7a9687a9637a95e7a958,
        0x7a9537a94e7a9497a9447a93f7a93a7a9357a9307a92b7a9267a9217a91c7a91,
        0x87a9137a90e7a90a7a9057a9017a8fc7a8f87a8f37a8ef7a8ea7a8e67a8e27a8,
        0xde7a8d97a8d57a8d17a8cd7a8c97a8c57a8c17a8bd7a8b97a8b57a8b17a8ae7a,
        0x8aa7a8a67a8a37a89f7a89b7a8987a8947a8917a88d7a88a7a8877a8837a8807,
        0xa87d7a87a7a8777a8737a8707a86d7a86a7a8677a8657a8627a85f7a85c7a859,
        0x7a8577a8547a8517a84f7a84c7a84a7a8477a8457a8427a8407a83e7a83c7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8257a8247a8227a8,
        0x207a81f7a81d7a81b7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 240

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
        checkHeight grid (reachTick 202 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P240
