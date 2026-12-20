import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086be286b8a86af886a338693d86820866db8657a8640086270860d185f2,
        0x985d7985bc385a0a858548569e854ed8533f8519684ff484e5884cc384b33849,
        0xac8482c846b284540843d4842708411383fbd83e6c83d2483be083aa38396c83,
        0x83a8370f835e9834c8833ac83296831848307682f6e82e6a82d6a82c6f82b778,
        0x2a8482995828a9827c1826dc825fb8251d824438236b82297821c6820f88202c,
        0x81f6481e9e81dda81d1a81c5b81ba081ae681a2f8197b818c8818188176a816b,
        0xe816138156b814c5814218137f812de8123f811a2811078106d80fd580f3f80e,
        0xaa80e1780d8580cf580c6680bd880b4c80ac280a38809b08092a808a48082080,
        0x79d8071b8069b8061b8059d80520804a480429803af80336802bf80248801d28,
        0x015d800e980077800057ff947ff247feb47fe467fdd97fd6c7fd007fc957fc2b,
        0x7fbc27fb5a7faf27fa8b7fa257f9bf7f95b7f8f77f8947f8317f7cf7f76e7f70,
        0xe7f6ae7f64f7f5f07f5927f5357f4d97f47d7f4217f3c77f36d7f3137f2ba7f2,
        0x627f20a7f1b37f15c7f1067f0b07f05b7f0077efb37ef607ef0d7eeba7ee687e,
        0xe177edc67ed757ed257ecd67ec877ec387ebea7eb9c7eb4f7eb027eab67ea6a7,
        0xea1e7e9d37e9897e93e7e8f57e8ab7e8627e81a7e7d17e78a7e7427e6fb7e6b4,
        0x7e66e7e6287e5e37e59d7e5597e5147e4d07e48c7e4497e4067e3c37e3807e33,
        0xe7e2fd7e2bb7e27a7e2397e1f97e1b97e1797e13a7e0fa7e0bc7e07d7e03f7e0,
        0x017dfc37df867df497df0c7decf7de937de577de1b7dde07dda57dd6a7dd2f7d,
        0xcf57dcbb7dc817dc487dc0e7dbd57db9d7db647db2c7daf47dabc7da857da4d7,
        0xda167d9df7d9a97d9737d93c7d9077d8d17d89c7d8667d8317d7fd7d7c87d794,
        0x7d7607d72c7d6f87d6c57d6927d65f7d62c7d5f97d5c77d5957d5637d5317d50,
        0x07d4ce7d49d7d46c7d43b7d40b7d3da7d3aa7d37a7d34a7d31b7d2eb7d2bc7d2,
        0x8d7d25e7d22f7d2017d1d37d1a47d1767d1497d11b7d0ee7d0c07d0937d0667d,
        0x0397d00d7cfe07cfb47cf887cf5c7cf307cf047ced97ceae7ce837ce587ce2d7,
        0xce027cdd77cdad7cd837cd597cd2f7cd057ccdb7ccb27cc897cc607cc367cc0e,
        0x7cbe57cbbc7cb947cb6b7cb437cb1b7caf37cacc7caa47ca7d7ca557ca2e7ca0,
        0x77c9e07c9b97c9937c96c7c9467c91f7c8f97c8d37c8ad7c8887c8627c83c7c8,
        0x177c7f27c7cd7c7a87c7837c75e7c7397c7157c6f07c6cc7c6a87c6847c6607c,
        0x63c7c6197c5f57c5d27c5ae7c58b7c5687c5457c5227c4ff7c4dd7c4ba7c4987,
        0xc4757c4537c4317c40f7c3ed7c3cb7c3aa7c3887c3677c3457c3247c3037c2e2,
        0x7c2c17c2a07c27f7c25f7c23e7c21e7c1fe7c1dd7c1bd7c19d7c17d7c15e7c13,
        0xe7c11e7c0ff7c0df7c0c07c0a17c0827c0627c0447c0257c0067bfe77bfc97bf,
        0xaa7bf8c7bf6e7bf4f7bf317bf137bef57bed77beba7be9c7be7e7be617be447b,
        0xe267be097bdec7bdcf7bdb27bd957bd787bd5c7bd3f7bd227bd067bcea7bccd7,
        0xbcb17bc957bc797bc5d7bc417bc267bc0a7bbee7bbd37bbb77bb9c7bb817bb65,
        0x7bb4a7bb2f7bb147baf97bade7bac47baa97ba8e7ba747ba5a7ba3f7ba257ba0,
        0xb7b9f17b9d77b9bd7b9a37b9897b96f7b9557b93c7b9227b9097b8ef7b8d67b8,
        0xbd7b8a47b88b7b8727b8597b8407b8277b80e7b7f67b7dd7b7c47b7ac7b7947b,
        0x77b7b7637b74b7b7337b71b7b7037b6eb7b6d37b6bb7b6a47b68c7b6747b65d7,
        0xb6457b62e7b6177b6007b5e87b5d17b5ba7b5a37b58c7b5757b55f7b5487b531,
        0x7b51b7b5047b4ee7b4d77b4c17b4ab7b4957b47e7b4687b4527b43c7b4267b41,
        0x17b3fb7b3e57b3d07b3ba7b3a47b38f7b37a7b3647b34f7b33a7b3257b30f7b2,
        0xfa7b2e57b2d07b2bc7b2a77b2927b27d7b2697b2547b2407b22b7b2177b2027b,
        0x1ee7b1da7b1c67b1b27b19d7b1897b1767b1627b14e7b13a7b1267b1137b0ff7,
        0xb0eb7b0d87b0c47b0b17b09e7b08a7b0777b0647b0517b03e7b02b7b0187b005,
        0x7aff27afdf7afcd7afba7afa77af957af827af707af5d7af4b7af397af267af1,
        0x47af027aef07aede7aecc7aeba7aea87ae967ae847ae727ae617ae4f7ae3d7ae,
        0x2c7ae1a7ae097adf87ade67add57adc47adb27ada17ad907ad7f7ad6e7ad5d7a,
        0xd4c7ad3b7ad2b7ad1a7ad097acf87ace87acd77acc77acb67aca67ac967ac857,
        0xac757ac657ac547ac447ac347ac247ac147ac047abf47abe57abd57abc57abb5,
        0x7aba67ab967ab867ab777ab677ab587ab497ab397ab2a7ab1b7ab0c7aafc7aae,
        0xd7aade7aacf7aac07aab17aaa27aa947aa857aa767aa677aa597aa4a7aa3c7aa,
        0x2d7aa1f7aa107aa027a9f37a9e57a9d77a9c97a9ba7a9ac7a99e7a9907a9827a,
        0x9747a9667a9587a94b7a93d7a92f7a9217a9147a9067a8f97a8eb7a8de7a8d07,
        0xa8c37a8b67a8a87a89b7a88e7a8817a8737a8667a8597a84c7a83f7a8327a826,
        0x7a8197a80c7a7ff7a7f27a7e67a7d97a7cd7a7c07a7b47a7a77a79b7a78e7a78,
        0x27a7767a7697a75d7a7517a7457a7397a72d7a7217a7157a7097a6fd7a6f17a6,
        0xe57a6da7a6ce7a6c27a6b77a6ab7a6a07a6947a6897a67d7a6727a6667a65b7a,
        0x6507a6457a6397a62e7a6237a6187a60d7a6027a5f77a5ec7a5e17a5d67a5cc7,
        0xa5c17a5b67a5ac7a5a17a5967a58c7a5817a5777a56c7a5627a5587a54d7a543,
        0x7a5397a52f7a5247a51a7a5107a5067a4fc7a4f27a4e87a4de7a4d57a4cb7a4c,
        0x17a4b77a4ae7a4a47a49a7a4917a4877a47e7a4747a46b7a4627a4587a44f7a4,
        0x467a43c7a4337a42a7a4217a4187a40f7a4067a3fd7a3f47a3eb7a3e27a3da7a,
        0x3d17a3c87a3c07a3b77a3ae7a3a67a39d7a3957a38c7a3847a37c7a3737a36b7,
        0xa3637a35a7a3527a34a7a3427a33a7a3327a32a7a3227a31a7a3127a30a7a303,
        0x7a2fb7a2f37a2eb7a2e47a2dc7a2d57a2cd7a2c67a2be7a2b77a2af7a2a87a2a,
        0x17a29a7a2927a28b7a2847a27d7a2767a26f7a2687a2617a25a7a2537a24c7a2,
        0x457a23f7a2387a2317a22b7a2247a21d7a2177a2107a20a7a2047a1fd7a1f77a,
        0x1f17a1ea7a1e47a1de7a1d87a1d27a1cc7a1c67a1c07a1ba7a1b47a1ae7a1a87,
        0xa1a27a19c7a1977a1917a18b7a1867a1807a17b7a1757a1707a16a7a1657a160,
        0x7a15a7a1557a1507a14b7a1467a1407a13b7a1367a1317a12c7a1287a1237a11,
        0xe7a1197a1147a1107a10b7a1067a1027a0fd7a0f97a0f47a0f07a0eb7a0e77a0,
        0xe37a0de7a0da7a0d67a0d27a0ce7a0ca7a0c57a0c17a0bd7a0ba7a0b67a0b27a,
        0x0ae7a0aa7a0a77a0a37a09f7a09c7a0987a0947a0917a08e7a08a7a0877a0837,
        0xa0807a07d7a07a7a0777a0737a0707a06d7a06a7a0677a0647a0627a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0457a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0337a0307a02e7a02d7a02b7a0297a0277a0257a0237a0,
        0x227a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bf186bb686b4186a95869b7868ad8677c86628864ba863358619d85ffa85e4,
        0xd85c9a85ae38592b85775855c28541385267850c284f2384d8a84bf884a6d848,
        0xe98476c845f78448884320841bf8406683f1383dc683c8083b3f83a06838d183,
        0x7a38367a83557834388331f8320b830fc82ff182eeb82de982cec82bf282afd8,
        0x2a0b8291e828348274e8266b8258b824af823d6823018222e8215e8209181fc7,
        0x81f0081e3b81d7981cba81bfd81b4281a8a819d48192181870817c0817138166,
        0x8815bf8151881473813cf8132e8128e811f081154810ba8102180f8a80ef480e,
        0x6080dce80d3c80cad80c1f80b9280b0780a7d809f48096d808e780862807de80,
        0x75c806db8065b805dc8055e804e280466803ec80373802fa802838020d801978,
        0x0123800b08003d7ffcc7ff5c7feec7fe7d7fe0f7fda27fd367fccb7fc607fbf7,
        0x7fb8e7fb267fabe7fa587f9f27f98d7f9297f8c57f8627f8007f79e7f73e7f6d,
        0xe7f67e7f61f7f5c17f5647f5077f4ab7f44f7f3f47f39a7f3407f2e77f28e7f2,
        0x367f1de7f1877f1317f0db7f0867f0317efdd7ef897ef367eee37ee917ee3f7e,
        0xdee7ed9d7ed4d7ecfd7ecae7ec5f7ec117ebc37eb767eb287eadc7ea907ea447,
        0xe9f97e9ae7e9637e9197e8d07e8877e83e7e7f57e7ad7e7667e71e7e6d87e691,
        0x7e64b7e6057e5c07e57b7e5367e4f27e4ae7e46a7e4277e3e47e3a27e35f7e31,
        0xd7e2dc7e29b7e25a7e2197e1d97e1997e1597e11a7e0db7e09c7e05e7e0207df,
        0xe27dfa47df677df2a7deed7deb17de757de397ddfe7ddc27dd877dd4d7dd127d,
        0xcd87dc9e7dc647dc2b7dbf27dbb97db807db487db107dad87daa07da697da327,
        0xd9fb7d9c47d98e7d9577d9227d8ec7d8b67d8817d84c7d8177d7e27d7ae7d77a,
        0x7d7467d7127d6df7d6ab7d6787d6457d6137d5e07d5ae7d57c7d54a7d5187d4e,
        0x77d4b67d4857d4547d4237d3f37d3c27d3927d3627d3337d3037d2d47d2a57d2,
        0x767d2477d2187d1ea7d1bb7d18d7d15f7d1327d1047d0d77d0aa7d07d7d0507d,
        0x0237cff67cfca7cf9e7cf727cf467cf1a7ceef7cec37ce987ce6d7ce427ce177,
        0xcded7cdc27cd987cd6e7cd447cd1a7ccf07ccc77cc9d7cc747cc4b7cc227cbf9,
        0x7cbd17cba87cb807cb577cb2f7cb077cadf7cab87ca907ca697ca427ca1a7c9f,
        0x37c9cd7c9a67c97f7c9597c9327c90c7c8e67c8c07c89a7c8757c84f7c82a7c8,
        0x047c7df7c7ba7c7957c7707c74c7c7277c7037c6de7c6ba7c6967c6727c64e7c,
        0x62a7c6077c5e37c5c07c59d7c5797c5567c5337c5117c4ee7c4cb7c4a97c4867,
        0xc4647c4427c4207c3fe7c3dc7c3bb7c3997c3777c3567c3357c3147c2f27c2d1,
        0x7c2b17c2907c26f7c24f7c22e7c20e7c1ed7c1cd7c1ad7c18d7c16d7c14e7c12,
        0xe7c10e7c0ef7c0d07c0b07c0917c0727c0537c0347c0157bff77bfd87bfb97bf,
        0x9b7bf7d7bf5e7bf407bf227bf047bee67bec97beab7be8d7be707be527be357b,
        0xe187bdfb7bddd7bdc07bda47bd877bd6a7bd4d7bd317bd147bcf87bcdc7bcbf7,
        0xbca37bc877bc6b7bc4f7bc337bc187bbfc7bbe07bbc57bbaa7bb8e7bb737bb58,
        0x7bb3d7bb227bb077baec7bad17bab67ba9c7ba817ba677ba4c7ba327ba187b9f,
        0xe7b9e47b9ca7b9b07b9967b97c7b9627b9497b92f7b9167b8fc7b8e37b8c97b8,
        0xb07b8977b87e7b8657b84c7b8337b81b7b8027b7e97b7d17b7b87b7a07b7877b,
        0x76f7b7577b73f7b7277b70f7b6f77b6df7b6c77b6af7b6987b6807b6697b6517,
        0xb63a7b6227b60b7b5f47b5dd7b5c67b5af7b5987b5817b56a7b5537b53d7b526,
        0x7b5107b4f97b4e37b4cc7b4b67b4a07b48a7b4737b45d7b4477b4317b41c7b40,
        0x67b3f07b3da7b3c57b3af7b39a7b3847b36f7b35a7b3447b32f7b31a7b3057b2,
        0xf07b2db7b2c67b2b17b29c7b2887b2737b25e7b24a7b2357b2217b20d7b1f87b,
        0x1e47b1d07b1bc7b1a87b1937b17f7b16c7b1587b1447b1307b11c7b1097b0f57,
        0xb0e27b0ce7b0bb7b0a77b0947b0817b06e7b05a7b0477b0347b0217b00e7affc,
        0x7afe97afd67afc37afb17af9e7af8b7af797af667af547af427af2f7af1d7af0,
        0xb7aef97aee77aed57aec37aeb17ae9f7ae8d7ae7b7ae6a7ae587ae467ae357ae,
        0x237ae127ae007adef7adde7adcc7adbb7adaa7ad997ad887ad777ad667ad557a,
        0xd447ad337ad227ad117ad017acf07ace07accf7acbf7acae7ac9e7ac8d7ac7d7,
        0xac6d7ac5d7ac4c7ac3c7ac2c7ac1c7ac0c7abfc7abec7abdd7abcd7abbd7abad,
        0x7ab9e7ab8e7ab7f7ab6f7ab607ab507ab417ab327ab227ab137ab047aaf57aae,
        0x67aad77aac87aab97aaaa7aa9b7aa8c7aa7d7aa6f7aa607aa517aa437aa347aa,
        0x267aa177aa097a9fb7a9ec7a9de7a9d07a9c27a9b37a9a57a9977a9897a97b7a,
        0x96d7a95f7a9527a9447a9367a9287a91b7a90d7a8ff7a8f27a8e47a8d77a8ca7,
        0xa8bc7a8af7a8a27a8947a8877a87a7a86d7a8607a8537a8467a8397a82c7a81f,
        0x7a8127a8067a7f97a7ec7a7df7a7d37a7c67a7ba7a7ad7a7a17a7957a7887a77,
        0xc7a7707a7637a7577a74b7a73f7a7337a7277a71b7a70f7a7037a6f77a6eb7a6,
        0xe07a6d47a6c87a6bc7a6b17a6a57a69a7a68e7a6837a6777a66c7a6617a6557a,
        0x64a7a63f7a6347a6297a61e7a6137a6087a5fd7a5f27a5e77a5dc7a5d17a5c67,
        0xa5bc7a5b17a5a67a59c7a5917a5877a57c7a5727a5677a55d7a5527a5487a53e,
        0x7a5347a52a7a51f7a5157a50b7a5017a4f77a4ed7a4e37a4da7a4d07a4c67a4b,
        0xc7a4b37a4a97a49f7a4967a48c7a4837a4797a4707a4667a45d7a4547a44a7a4,
        0x417a4387a42f7a4267a41d7a4147a40a7a4027a3f97a3f07a3e77a3de7a3d57a,
        0x3cd7a3c47a3bb7a3b37a3aa7a3a17a3997a3917a3887a3807a3777a36f7a3677,
        0xa35f7a3567a34e7a3467a33e7a3367a32e7a3267a31e7a3167a30e7a3077a2ff,
        0x7a2f77a2ef7a2e87a2e07a2d87a2d17a2c97a2c27a2bb7a2b37a2ac7a2a47a29,
        0xd7a2967a28f7a2887a2807a2797a2727a26b7a2647a25d7a2577a2507a2497a2,
        0x427a23b7a2357a22e7a2277a2217a21a7a2147a20d7a2077a2007a1fa7a1f47a,
        0x1ed7a1e77a1e17a1db7a1d57a1cf7a1c97a1c37a1bd7a1b77a1b17a1ab7a1a57,
        0xa19f7a19a7a1947a18e7a1897a1837a17d7a1787a1737a16d7a1687a1627a15d,
        0x7a1587a1527a14d7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1207a11,
        0xb7a1177a1127a10d7a1097a1047a0ff7a0fb7a0f67a0f27a0ed7a0e97a0e57a0,
        0xe07a0dc7a0d87a0d47a0d07a0cc7a0c77a0c37a0bf7a0bc7a0b87a0b47a0b07a,
        0x0ac7a0a87a0a57a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07f7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05b,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0327a02f7a02d7a02c7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0047a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 251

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
        checkHeight grid (reachTick 200 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P251
