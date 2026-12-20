import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P234

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000827fe827f7827ec827dc827c8827b082793827728274d82724826f6826c,
        0x582690826588261b825db825988255182507824ba8246a82418823c28236a823,
        0x0f822b382253821f28218e82129820c28205981fee81f8281f1581ea681e3681,
        0xdc581d5381cdf81c6b81bf681b8181b0b81a9481a1c819a58192c818b48183b8,
        0x17c281748816cf81655815dc81562814e88146f813f58137c813038128a81211,
        0x8119981121810a98103180fb980f4380ecc80e5680de080d6a80cf580c8180c0,
        0xd80b9980b2680ab380a41809cf8095e808ed8087d8080d8079e8072f806c1806,
        0x54805e78057a8050e804a380438803cd80364802fa8029280229801c28015b80,
        0x0f48008e800287ffc37ff5f7fefb7fe987fe357fdd37fd717fd107fcaf7fc4f7,
        0xfbef7fb907fb317fad37fa767fa187f9bc7f9607f9047f8a97f84e7f7f47f79a,
        0x7f7417f6e87f6907f6387f5e17f58a7f5347f4de7f4887f4337f3df7f38a7f33,
        0x77f2e37f2917f23e7f1ec7f19b7f1497f0f97f0a87f0597f0097efba7ef6b7ef,
        0x1d7eecf7ee827ee357ede87ed9c7ed507ed047ecb97ec6e7ec247ebda7eb907e,
        0xb477eafe7eab57ea6d7ea257e9dd7e9967e94f7e9097e8c27e87c7e8377e7f27,
        0xe7ad7e7687e7247e6e07e69d7e6597e6167e5d47e5917e54f7e50e7e4cc7e48b,
        0x7e44a7e40a7e3c97e3897e34a7e30a7e2cb7e28d7e24e7e2107e1d27e1947e15,
        0x77e11a7e0dd7e0a07e0647e0287dfec7dfb07df757df3a7deff7dec47de8a7de,
        0x507de167dddd7dda37dd6a7dd317dcf97dcc07dc887dc507dc197dbe17dbaa7d,
        0xb737db3c7db067dacf7da997da637da2e7d9f87d9c37d98e7d9597d9257d8f07,
        0xd8bc7d8887d8557d8217d7ee7d7ba7d7887d7557d7227d6f07d6be7d68c7d65a,
        0x7d6287d5f77d5c67d5957d5647d5337d5037d4d37d4a27d4737d4437d4137d3e,
        0x47d3b57d3867d3577d3287d2fa7d2cb7d29d7d26f7d2417d2147d1e67d1b97d1,
        0x8c7d15f7d1327d1057d0d97d0ac7d0807d0547d0287cffd7cfd17cfa67cf7a7c,
        0xf4f7cf247cef97cecf7cea47ce7a7ce507ce267cdfc7cdd27cda87cd7f7cd567,
        0xcd2c7cd037ccda7ccb27cc897cc617cc387cc107cbe87cbc07cb987cb717cb49,
        0x7cb227cafa7cad37caac7ca857ca5e7ca387ca117c9eb7c9c57c99f7c9797c95,
        0x37c92d7c9077c8e27c8bd7c8977c8727c84d7c8287c8037c7df7c7ba7c7967c7,
        0x727c74d7c7297c7057c6e27c6be7c69a7c6777c6537c6307c60d7c5ea7c5c77c,
        0x5a47c5817c55f7c53c7c51a7c4f87c4d57c4b37c4917c4707c44e7c42c7c40b7,
        0xc3e97c3c87c3a77c3857c3647c3437c3237c3027c2e17c2c17c2a07c2807c260,
        0x7c2407c2207c2007c1e07c1c07c1a07c1817c1617c1427c1237c1047c0e57c0c,
        0x67c0a77c0887c0697c04b7c02c7c00e7bfef7bfd17bfb37bf957bf777bf597bf,
        0x3b7bf1d7bf007bee27bec57bea77be8a7be6d7be507be337be167bdf97bddc7b,
        0xdbf7bda37bd867bd6a7bd4d7bd317bd157bcf97bcdd7bcc17bca57bc897bc6e7,
        0xbc527bc367bc1b7bbff7bbe47bbc97bbae7bb937bb787bb5d7bb427bb277bb0c,
        0x7baf27bad77babd7baa27ba887ba6e7ba547ba3a7ba207ba067b9ec7b9d27b9b,
        0x87b99f7b9857b96c7b9527b9397b91f7b9067b8ed7b8d47b8bb7b8a27b8897b8,
        0x707b8587b83f7b8267b80e7b7f57b7dd7b7c57b7ad7b7947b77c7b7647b74c7b,
        0x7347b71d7b7057b6ed7b6d57b6be7b6a67b68f7b6777b6607b6497b6327b61b7,
        0xb6047b5ed7b5d67b5bf7b5a87b5917b57b7b5647b54d7b5377b5217b50a7b4f4,
        0x7b4de7b4c77b4b17b49b7b4857b46f7b45a7b4447b42e7b4187b4037b3ed7b3d,
        0x87b3c27b3ad7b3977b3827b36d7b3587b3437b32e7b3197b3047b2ef7b2da7b2,
        0xc57b2b17b29c7b2887b2737b25f7b24a7b2367b2227b20d7b1f97b1e57b1d17b,
        0x1bd7b1a97b1957b1817b16d7b15a7b1467b1327b11f7b10b7b0f87b0e57b0d17,
        0xb0be7b0ab7b0977b0847b0717b05e7b04b7b0387b0257b0137b0007afed7afdb,
        0x7afc87afb57afa37af907af7e7af6c7af597af477af357af237af117aeff7aee,
        0xd7aedb7aec97aeb77aea57ae947ae827ae707ae5f7ae4d7ae3c7ae2a7ae197ae,
        0x087adf67ade57add47adc37adb27ada17ad907ad7f7ad6e7ad5d7ad4c7ad3b7a,
        0xd2b7ad1a7ad097acf97ace87acd87acc77acb77aca77ac967ac867ac767ac667,
        0xac567ac467ac367ac267ac167ac067abf67abe77abd77abc77abb87aba87ab98,
        0x7ab897ab7a7ab6a7ab5b7ab4b7ab3c7ab2d7ab1e7ab0f7ab007aaf17aae27aad,
        0x37aac47aab57aaa67aa977aa897aa7a7aa6b7aa5d7aa4e7aa407aa317aa237aa,
        0x157aa067a9f87a9ea7a9dc7a9cd7a9bf7a9b17a9a37a9957a9877a9797a96c7a,
        0x95e7a9507a9427a9357a9277a9197a90c7a8fe7a8f17a8e47a8d67a8c97a8bc7,
        0xa8ae7a8a17a8947a8877a87a7a86d7a8607a8537a8467a8397a82c7a81f7a813,
        0x7a8067a7f97a7ed7a7e07a7d47a7c77a7bb7a7ae7a7a27a7957a7897a77d7a77,
        0x17a7657a7587a74c7a7407a7347a7287a71c7a7117a7057a6f97a6ed7a6e17a6,
        0xd67a6ca7a6be7a6b37a6a77a69c7a6907a6857a67a7a66e7a6637a6587a64d7a,
        0x6427a6367a62b7a6207a6157a60a7a5ff7a5f57a5ea7a5df7a5d47a5c97a5bf7,
        0xa5b47a5a97a59f7a5947a58a7a57f7a5757a56b7a5607a5567a54c7a5427a537,
        0x7a52d7a5237a5197a50f7a5057a4fb7a4f17a4e77a4de7a4d47a4ca7a4c07a4b,
        0x77a4ad7a4a37a49a7a4907a4877a47d7a4747a46b7a4617a4587a44f7a4467a4,
        0x3c7a4337a42a7a4217a4187a40f7a4067a3fd7a3f47a3ec7a3e37a3da7a3d17a,
        0x3c97a3c07a3b77a3af7a3a67a39e7a3957a38d7a3857a37c7a3747a36c7a3647,
        0xa35b7a3537a34b7a3437a33b7a3337a32b7a3237a31b7a3137a30c7a3047a2fc,
        0x7a2f47a2ed7a2e57a2de7a2d67a2cf7a2c77a2c07a2b87a2b17a2aa7a2a27a29,
        0xb7a2947a28d7a2867a27f7a2787a2717a26a7a2637a25c7a2557a24e7a2477a2,
        0x417a23a7a2337a22d7a2267a2207a2197a2137a20c7a2067a1ff7a1f97a1f37a,
        0x1ed7a1e67a1e07a1da7a1d47a1ce7a1c87a1c27a1bc7a1b67a1b07a1aa7a1a57,
        0xa19f7a1997a1937a18e7a1887a1837a17d7a1787a1727a16d7a1677a1627a15d,
        0x7a1587a1527a14d7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1207a11,
        0xc7a1177a1127a10d7a1097a1047a1007a0fb7a0f77a0f27a0ee7a0e97a0e57a0,
        0xe17a0dd7a0d87a0d47a0d07a0cc7a0c87a0c47a0c07a0bc7a0b87a0b47a0b07a,
        0x0ad7a0a97a0a57a0a27a09e7a09a7a0977a0937a0907a08c7a0897a0867a0827,
        0xa07f7a07c7a0797a0767a0727a06f7a06c7a0697a0667a0647a0617a05e7a05b,
        0x7a0587a0567a0537a0507a04e7a04b7a0497a0467a0447a0427a03f7a03d7a03,
        0xb7a0397a0367a0347a0327a0307a02e7a02c7a02a7a0287a0277a0257a0237a0,
        0x217a0207a01e7a01c7a01b7a0197a0187a0167a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x827ff827fa827f1827e4827d2827bc827a1827828275f827388270d826de826a,
        0xb8267482639825fb825b9825748252c824e18249282441823ed823968233d822,
        0xe18228382222821c08215b820f58208d8202381fb881f4b81edd81e6e81dfd81,
        0xd8c81d1981ca581c3181bbc81b4681acf81a58819e081968818f081877817fe8,
        0x17858170b81692816188159f81525814ab81432813b98133f812c68124d811d5,
        0x8115c810e48106c80ff580f7e80f0780e9180e1b80da580d3080cbb80c4780bd,
        0x380b5f80aec80a7a80a088099680925808b580845807d580767806f88068a806,
        0x1d805b080544804d88046d80402803988032f802c68025d801f58018e8012780,
        0x0c18005b7fff67ff917ff2d7fec97fe667fe047fda27fd407fcdf7fc7f7fc1f7,
        0xfbbf7fb607fb027faa47fa477f9ea7f98e7f9327f8d67f87b7f8217f7c77f76e,
        0x7f7157f6bc7f6647f60c7f5b57f55f7f5097f4b37f45e7f4097f3b47f3607f30,
        0xd7f2ba7f2677f2157f1c37f1727f1217f0d07f0807f0317efe17ef937ef447ee,
        0xf67eea87ee5b7ee0e7edc27ed767ed2a7ecde7ec937ec497ebff7ebb57eb6b7e,
        0xb227ead97ea917ea497ea017e9ba7e9727e92c7e8e57e89f7e85a7e8147e7cf7,
        0xe78b7e7467e7027e6be7e67b7e6387e5f57e5b27e5707e52e7e4ed7e4ac7e46b,
        0x7e42a7e3e97e3a97e36a7e32a7e2eb7e2ac7e26d7e22f7e1f17e1b37e1757e13,
        0x87e0fb7e0be7e0827e0467e00a7dfce7df927df577df1c7dee27dea77de6d7de,
        0x337ddf97ddc07dd877dd4e7dd157dcdd7dca47dc6c7dc347dbfd7dbc67db8e7d,
        0xb587db217daeb7dab47da7e7da497da137d9de7d9a97d9747d93f7d90b7d8d67,
        0xd8a27d86e7d83b7d8077d7d47d7a17d76e7d73b7d7097d6d77d6a57d6737d641,
        0x7d6107d5de7d5ad7d57c7d54c7d51b7d4eb7d4ba7d48a7d45b7d42b7d3fc7d3c,
        0xc7d39d7d36e7d33f7d3117d2e27d2b47d2867d2587d22a7d1fd7d1d07d1a27d1,
        0x757d1487d11c7d0ef7d0c37d0967d06a7d03e7d0127cfe77cfbb7cf907cf657c,
        0xf3a7cf0f7cee47ceba7ce8f7ce657ce3b7ce117cde77cdbd7cd947cd6a7cd417,
        0xcd187ccef7ccc67cc9d7cc757cc4c7cc247cbfc7cbd47cbac7cb847cb5d7cb35,
        0x7cb0e7cae77cac07ca997ca727ca4b7ca257c9fe7c9d87c9b27c98c7c9667c94,
        0x07c91a7c8f57c8cf7c8aa7c8857c8607c83b7c8167c7f17c7cd7c7a87c7847c7,
        0x5f7c73b7c7177c6f37c6d07c6ac7c6887c6657c6427c61e7c5fb7c5d87c5b67c,
        0x5937c5707c54e7c52b7c5097c4e77c4c47c4a27c4807c45f7c43d7c41b7c3fa7,
        0xc3d87c3b77c3967c3757c3547c3337c3127c2f27c2d17c2b17c2907c2707c250,
        0x7c2307c2107c1f07c1d07c1b07c1917c1717c1527c1327c1137c0f47c0d57c0b,
        0x67c0977c0797c05a7c03b7c01d7bffe7bfe07bfc27bfa47bf867bf687bf4a7bf,
        0x2c7bf0f7bef17bed37beb67be997be7b7be5e7be417be247be077bdea7bdce7b,
        0xdb17bd957bd787bd5c7bd3f7bd237bd077bceb7bccf7bcb37bc977bc7b7bc607,
        0xbc447bc297bc0d7bbf27bbd77bbbb7bba07bb857bb6a7bb4f7bb357bb1a7baff,
        0x7bae57baca7bab07ba957ba7b7ba617ba477ba2d7ba137b9f97b9df7b9c57b9a,
        0xb7b9927b9787b95f7b9457b92c7b9137b8fa7b8e17b8c87b8af7b8967b87d7b8,
        0x647b84b7b8337b81a7b8027b7e97b7d17b7b97b7a07b7887b7707b7587b7407b,
        0x7287b7117b6f97b6e17b6ca7b6b27b69b7b6837b66c7b6557b63d7b6267b60f7,
        0xb5f87b5e17b5ca7b5b37b59d7b5867b56f7b5597b5427b52c7b5157b4ff7b4e9,
        0x7b4d37b4bc7b4a67b4907b47a7b4647b44f7b4397b4237b40d7b3f87b3e27b3c,
        0xd7b3b77b3a27b38d7b3787b3627b34d7b3387b3237b30e7b2f97b2e57b2d07b2,
        0xbb7b2a67b2927b27d7b2697b2547b2407b22c7b2177b2037b1ef7b1db7b1c77b,
        0x1b37b19f7b18b7b1777b1647b1507b13c7b1297b1157b1027b0ee7b0db7b0c87,
        0xb0b47b0a17b08e7b07b7b0687b0557b0427b02f7b01c7b0097aff77afe47afd1,
        0x7afbf7afac7af9a7af877af757af637af507af3e7af2c7af1a7af087aef67aee,
        0x47aed27aec07aeae7ae9c7ae8b7ae797ae677ae567ae447ae337ae227ae107ad,
        0xff7adee7addc7adcb7adba7ada97ad987ad877ad767ad657ad547ad447ad337a,
        0xd227ad127ad017acf17ace07acd07acbf7acaf7ac9f7ac8e7ac7e7ac6e7ac5e7,
        0xac4e7ac3e7ac2e7ac1e7ac0e7abfe7abee7abdf7abcf7abbf7abb07aba07ab91,
        0x7ab817ab727ab627ab537ab447ab357ab257ab167ab077aaf87aae97aada7aac,
        0xb7aabc7aaae7aa9f7aa907aa817aa737aa647aa567aa477aa397aa2a7aa1c7aa,
        0x0d7a9ff7a9f17a9e37a9d47a9c67a9b87a9aa7a99c7a98e7a9807a9737a9657a,
        0x9577a9497a93c7a92e7a9207a9137a9057a8f87a8ea7a8dd7a8d07a8c27a8b57,
        0xa8a87a89b7a88d7a8807a8737a8667a8597a84c7a83f7a8337a8267a8197a80c,
        0x7a8007a7f37a7e67a7da7a7cd7a7c17a7b47a7a87a79c7a78f7a7837a7777a76,
        0xb7a75f7a7527a7467a73a7a72e7a7227a7167a70b7a6ff7a6f37a6e77a6dc7a6,
        0xd07a6c47a6b97a6ad7a6a27a6967a68b7a67f7a6747a6697a65e7a6527a6477a,
        0x63c7a6317a6267a61b7a6107a6057a5fa7a5ef7a5e47a5da7a5cf7a5c47a5b97,
        0xa5af7a5a47a59a7a58f7a5857a57a7a5707a5657a55b7a5517a5477a53c7a532,
        0x7a5287a51e7a5147a50a7a5007a4f67a4ec7a4e27a4d97a4cf7a4c57a4bb7a4b,
        0x27a4a87a49f7a4957a48c7a4827a4797a46f7a4667a45d7a4537a44a7a4417a4,
        0x387a42f7a4267a41d7a4147a40b7a4027a3f97a3f07a3e77a3de7a3d67a3cd7a,
        0x3c47a3bc7a3b37a3ab7a3a27a39a7a3917a3897a3807a3787a3707a3687a35f7,
        0xa3577a34f7a3477a33f7a3377a32f7a3277a31f7a3177a3107a3087a3007a2f8,
        0x7a2f17a2e97a2e17a2da7a2d27a2cb7a2c37a2bc7a2b57a2ad7a2a67a29f7a29,
        0x87a2907a2897a2827a27b7a2747a26d7a2667a25f7a2587a2527a24b7a2447a2,
        0x3d7a2377a2307a2297a2237a21c7a2167a20f7a2097a2037a1fc7a1f67a1f07a,
        0x1e97a1e37a1dd7a1d77a1d17a1cb7a1c57a1bf7a1b97a1b37a1ad7a1a77a1a27,
        0xa19c7a1967a1917a18b7a1857a1807a17a7a1757a16f7a16a7a1657a15f7a15a,
        0x7a1557a1507a14b7a1457a1407a13b7a1367a1317a12c7a1287a1237a11e7a11,
        0x97a1147a1107a10b7a1067a1027a0fd7a0f97a0f47a0f07a0ec7a0e77a0e37a0,
        0xdf7a0da7a0d67a0d27a0ce7a0ca7a0c67a0c27a0be7a0ba7a0b67a0b27a0af7a,
        0x0ab7a0a77a0a37a0a07a09c7a0997a0957a0927a08e7a08b7a0877a0847a0817,
        0xa07e7a07a7a0777a0747a0717a06e7a06b7a0687a0657a0627a05f7a05d7a05a,
        0x7a0577a0547a0527a04f7a04d7a04a7a0487a0457a0437a0407a03e7a03c7a03,
        0xa7a0377a0357a0337a0317a02f7a02d7a02b7a0297a0277a0267a0247a0227a0,
        0x207a01f7a01d7a01c7a01a7a0197a0177a0167a0147a0137a0127a0117a00f7a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 234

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
        checkHeight grid (reachTick 200 234) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 234 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 234 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P234
