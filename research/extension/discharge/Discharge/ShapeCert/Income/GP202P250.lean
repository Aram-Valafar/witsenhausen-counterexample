import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867ec867b286751866cc86626865628647f8638586275861518601c85ed,
        0xb85d9085c3b85adf859808581d856b985555853f08528e8512e84fd184e7684d,
        0x1f84bcd84a7e84934847ee846ac845708443984305841d8840ae83f8983e6983,
        0xd4d83c3683b2383a148390983804837018360383508834128331f83230831448,
        0x305c82f7782e9582db782cdc82c0382b2e82a5c8298c828c0827f68272f8266a,
        0x825a8824e98242b82371822b8822028214e8209c81fed81f3f81e9381dea81d4,
        0x281c9c81bf981b5781ab681a188197b818e081847817af8171981684815f1815,
        0x5f814cf81440813b3813278129c812138118b811048107f80ffb80f7880ef680,
        0xe7580df680d7880cfb80c7f80c0480b8a80b1180a9980a22809ad80938808c48,
        0x0851807df8076e806fe8068f80620805b380546804da80470804058039c80333,
        0x802cc80265801ff8019980134800d08006d8000b7ffa97ff487fee77fe877fe2,
        0x87fdca7fd6c7fd0f7fcb27fc567fbfb7fba07fb467faed7fa947fa3b7f9e37f9,
        0x8c7f9367f8df7f88a7f8357f7e07f78c7f7397f6e67f6947f6427f5f07f59f7f,
        0x54f7f4ff7f4af7f4607f4127f3c47f3767f3297f2dc7f2907f2447f1f87f1ad7,
        0xf1637f1187f0cf7f0857f03c7eff47efac7ef647ef1c7eed57ee8f7ee487ee03,
        0x7edbd7ed787ed337ecef7ecab7ec677ec247ebe17eb9e7eb5b7eb197ead87ea9,
        0x67ea557ea157e9d47e9947e9557e9157e8d67e8977e8597e81b7e7dd7e79f7e7,
        0x627e7257e6e87e6ac7e66f7e6337e5f87e5bd7e5827e5477e50c7e4d27e4987e,
        0x45e7e4257e3ec7e3b37e37a7e3427e3097e2d27e29a7e2627e22b7e1f47e1be7,
        0xe1877e1517e11b7e0e57e0b07e07a7e0457e0107dfdc7dfa77df737df3f7df0b,
        0x7ded87dea57de717de3f7de0c7ddd97dda77dd757dd437dd127dce07dcaf7dc7,
        0xe7dc4d7dc1c7dbec7dbbc7db8b7db5c7db2c7dafc7dacd7da9e7da6f7da407da,
        0x117d9e37d9b57d9877d9597d92b7d8fe7d8d07d8a37d8767d8497d81c7d7f07d,
        0x7c47d7977d76b7d7407d7147d6e87d6bd7d6927d6677d63c7d6117d5e77d5bc7,
        0xd5927d5687d53e7d5147d4ea7d4c17d4977d46e7d4457d41c7d3f37d3cb7d3a2,
        0x7d37a7d3527d32a7d3027d2da7d2b27d28b7d2647d23c7d2157d1ee7d1c77d1a,
        0x17d17a7d1547d12d7d1077d0e17d0bb7d0967d0707d04a7d0257d0007cfdb7cf,
        0xb67cf917cf6c7cf477cf237cefe7ceda7ceb67ce927ce6e7ce4a7ce267ce037c,
        0xddf7cdbc7cd997cd767cd537cd307cd0d7ccea7ccc87cca57cc837cc617cc3f7,
        0xcc1d7cbfb7cbd97cbb87cb967cb757cb537cb327cb117caf07cacf7caae7ca8d,
        0x7ca6d7ca4c7ca2c7ca0b7c9eb7c9cb7c9ab7c98b7c96b7c94c7c92c7c90d7c8e,
        0xd7c8ce7c8af7c8907c8707c8527c8337c8147c7f57c7d77c7b87c79a7c77c7c7,
        0x5d7c73f7c7217c7037c6e67c6c87c6aa7c68d7c66f7c6527c6357c6177c5fa7c,
        0x5dd7c5c07c5a37c5877c56a7c54d7c5317c5147c4f87c4dc7c4c07c4a47c4887,
        0xc46c7c4507c4347c4187c3fd7c3e17c3c67c3aa7c38f7c3747c3597c33e7c323,
        0x7c3087c2ed7c2d27c2b87c29d7c2837c2687c24e7c2347c21a7c2007c1e57c1c,
        0xc7c1b27c1987c17e7c1647c14b7c1317c1187c0ff7c0e57c0cc7c0b37c09a7c0,
        0x817c0687c04f7c0367c01e7c0057bfec7bfd47bfbb7bfa37bf8b7bf737bf5a7b,
        0xf427bf2a7bf127befa7bee37becb7beb37be9c7be847be6d7be557be3e7be277,
        0xbe0f7bdf87bde17bdca7bdb37bd9c7bd857bd6f7bd587bd417bd2b7bd147bcfe,
        0x7bce87bcd17bcbb7bca57bc8f7bc797bc637bc4d7bc377bc217bc0b7bbf67bbe,
        0x07bbca7bbb57bb9f7bb8a7bb757bb5f7bb4a7bb357bb207bb0b7baf67bae17ba,
        0xcc7bab77baa37ba8e7ba797ba657ba507ba3c7ba287ba137b9ff7b9eb7b9d77b,
        0x9c37b9ae7b99a7b9877b9737b95f7b94b7b9377b9247b9107b8fd7b8e97b8d67,
        0xb8c27b8af7b89c7b8897b8757b8627b84f7b83c7b8297b8167b8047b7f17b7de,
        0x7b7cb7b7b97b7a67b7947b7817b76f7b75c7b74a7b7387b7267b7147b7017b6e,
        0xf7b6dd7b6cb7b6ba7b6a87b6967b6847b6737b6617b64f7b63e7b62c7b61b7b6,
        0x097b5f87b5e77b5d67b5c47b5b37b5a27b5917b5807b56f7b55e7b54d7b53d7b,
        0x52c7b51b7b50b7b4fa7b4e97b4d97b4c87b4b87b4a87b4977b4877b4777b4677,
        0xb4577b4477b4377b4277b4177b4077b3f77b3e77b3d77b3c87b3b87b3a87b399,
        0x7b3897b37a7b36a7b35b7b34c7b33c7b32d7b31e7b30f7b3007b2f17b2e27b2d,
        0x37b2c47b2b57b2a67b2977b2897b27a7b26b7b25d7b24e7b2407b2317b2237b2,
        0x147b2067b1f87b1e97b1db7b1cd7b1bf7b1b17b1a37b1957b1877b1797b16b7b,
        0x15d7b14f7b1427b1347b1267b1197b10b7b0fe7b0f07b0e37b0d57b0c87b0bb7,
        0xb0ae7b0a07b0937b0867b0797b06c7b05f7b0527b0457b0387b02b7b01e7b012,
        0x7b0057aff87afec7afdf7afd37afc67afba7afad7afa17af947af887af7c7af7,
        0x07af647af577af4b7af3f7af337af277af1b7af0f7af047aef87aeec7aee07ae,
        0xd57aec97aebd7aeb27aea67ae9b7ae8f7ae847ae797ae6d7ae627ae577ae4c7a,
        0xe407ae357ae2a7ae1f7ae147ae097adfe7adf37ade97adde7add37adc87adbe7,
        0xadb37ada87ad9e7ad937ad897ad7e7ad747ad697ad5f7ad557ad4b7ad407ad36,
        0x7ad2c7ad227ad187ad0e7ad047acfa7acf07ace67acdc7acd37acc97acbf7acb,
        0x57acac7aca27ac997ac8f7ac867ac7c7ac737ac6a7ac607ac577ac4e7ac447ac,
        0x3b7ac327ac297ac207ac177ac0e7ac057abfc7abf37abeb7abe27abd97abd07a,
        0xbc87abbf7abb67abae7aba57ab9d7ab947ab8c7ab847ab7b7ab737ab6b7ab637,
        0xab5a7ab527ab4a7ab427ab3a7ab327ab2a7ab227ab1a7ab137ab0b7ab037aafb,
        0x7aaf47aaec7aae47aadd7aad57aace7aac67aabf7aab87aab07aaa97aaa27aa9,
        0xa7aa937aa8c7aa857aa7e7aa777aa707aa697aa627aa5b7aa547aa4d7aa477aa,
        0x407aa397aa337aa2c7aa257aa1f7aa187aa127aa0b7aa057a9ff7a9f87a9f27a,
        0x9ec7a9e67a9df7a9d97a9d37a9cd7a9c77a9c17a9bb7a9b57a9b07a9aa7a9a47,
        0xa99e7a9997a9937a98d7a9887a9827a97d7a9777a9727a96c7a9677a9627a95c,
        0x7a9577a9527a94d7a9487a9427a93d7a9387a9337a92e7a92a7a9257a9207a91,
        0xb7a9167a9127a90d7a9087a9047a8ff7a8fb7a8f67a8f27a8ed7a8e97a8e57a8,
        0xe07a8dc7a8d87a8d47a8d07a8cc7a8c87a8c47a8c07a8bc7a8b87a8b47a8b07a,
        0x8ac7a8a97a8a57a8a17a89e7a89a7a8977a8937a8907a88c7a8897a8857a8827,
        0xa87f7a87c7a8797a8757a8727a86f7a86c7a8697a8667a8637a8617a85e7a85b,
        0x7a8587a8567a8537a8507a84e7a84b7a8497a8467a8447a8417a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a8207a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867f6867cf867818670e86678865c3864f086401862fb861e1860b485f7a85e3,
        0x385ce385b8a85a2d858cc8576985605854a08533c851dc8507d84f2184dc884c,
        0x7484b23849d78488f8474b8460c844d38439d8426d841418401a83ef783dd983,
        0xcc083bab83a9a8398d838858378183681835848348c83397832a6831b9830cf8,
        0x2fe882f0582e2582d4882c6f82b9882ac4829f3829258285a82792826cc82609,
        0x8254882489823cd823148225d821a8820f58204481f9581ee981e3e81d9681ce,
        0xf81c4a81ba781b0681a67819c98192d81893817fa81763816ce8163a815a7815,
        0x1781487813f98136c812e181257811cf81147810c18103c80fb980f3780eb580,
        0xe3580db780d3980cbc80c4180bc680b4d80ad580a5d809e780972808fe8088a8,
        0x0818807a680736806c680657805e98057c80510804a58043a803d080368802ff,
        0x8029880232801cc80167801028009f8003c7ffda7ff787ff177feb77fe587fdf,
        0x97fd9b7fd3d7fce07fc847fc287fbcd7fb737fb197fac07fa677fa0f7f9b87f9,
        0x617f90a7f8b57f85f7f80a7f7b67f7637f70f7f6bd7f66a7f6197f5c87f5777f,
        0x5277f4d77f4887f4397f3eb7f39d7f34f7f3027f2b67f26a7f21e7f1d37f1887,
        0xf13d7f0f37f0aa7f0617f0187efd07ef887ef407eef97eeb27ee6b7ee257ede0,
        0x7ed9a7ed557ed117eccd7ec897ec457ec027ebbf7eb7d7eb3a7eaf97eab77ea7,
        0x67ea357e9f57e9b47e9747e9357e8f67e8b77e8787e83a7e7fc7e7be7e7807e7,
        0x437e7067e6ca7e68d7e6517e6167e5da7e59f7e5647e5297e4ef7e4b57e47b7e,
        0x4427e4087e3cf7e3967e35e7e3267e2ed7e2b67e27e7e2477e2107e1d97e1a27,
        0xe16c7e1367e1007e0ca7e0957e0607e02b7dff67dfc27df8d7df597df257def2,
        0x7debe7de8b7de587de257ddf37ddc07dd8e7dd5c7dd2a7dcf97dcc77dc967dc6,
        0x57dc357dc047dbd47dba37db737db447db147dae57dab57da867da577da297d9,
        0xfa7d9cc7d99e7d9707d9427d9147d8e77d8ba7d88d7d8607d8337d8067d7da7d,
        0x7ae7d7817d7557d72a7d6fe7d6d37d6a77d67c7d6517d6267d5fc7d5d17d5a77,
        0xd57d7d5537d5297d4ff7d4d67d4ac7d4837d45a7d4317d4087d3df7d3b77d38e,
        0x7d3667d33e7d3167d2ee7d2c67d29f7d2777d2507d2297d2027d1db7d1b47d18,
        0xd7d1677d1417d11a7d0f47d0ce7d0a87d0837d05d7d0387d0127cfed7cfc87cf,
        0xa37cf7e7cf5a7cf357cf117ceec7cec87cea47ce807ce5c7ce387ce157cdf17c,
        0xdce7cdaa7cd877cd647cd417cd1e7ccfc7ccd97ccb77cc947cc727cc507cc2e7,
        0xcc0c7cbea7cbc87cba77cb857cb647cb437cb217cb007cadf7cabe7ca9e7ca7d,
        0x7ca5c7ca3c7ca1c7c9fb7c9db7c9bb7c99b7c97b7c95c7c93c7c91c7c8fd7c8d,
        0xd7c8be7c89f7c8807c8617c8427c8237c8057c7e67c7c77c7a97c78b7c76d7c7,
        0x4e7c7307c7127c6f47c6d77c6b97c69b7c67e7c6607c6437c6267c6097c5ec7c,
        0x5cf7c5b27c5957c5787c55c7c53f7c5237c5067c4ea7c4ce7c4b27c4967c47a7,
        0xc45e7c4427c4267c40b7c3ef7c3d47c3b87c39d7c3827c3667c34b7c3307c315,
        0x7c2fb7c2e07c2c57c2ab7c2907c2767c25b7c2417c2277c20d7c1f27c1d97c1b,
        0xf7c1a57c18b7c1717c1587c13e7c1257c10b7c0f27c0d97c0c07c0a67c08d7c0,
        0x747c05c7c0437c02a7c0117bff97bfe07bfc87bfaf7bf977bf7f7bf667bf4e7b,
        0xf367bf1e7bf067beef7bed77bebf7bea77be907be787be617be4a7be327be1b7,
        0xbe047bded7bdd67bdbf7bda87bd917bd7a7bd637bd4d7bd367bd207bd097bcf3,
        0x7bcdc7bcc67bcb07bc9a7bc847bc6e7bc587bc427bc2c7bc167bc007bbeb7bbd,
        0x57bbc07bbaa7bb957bb7f7bb6a7bb557bb407bb2b7bb167bb017baec7bad77ba,
        0xc27baad7ba987ba847ba6f7ba5b7ba467ba327ba1d7ba097b9f57b9e17b9cd7b,
        0x9b87b9a47b9917b97d7b9697b9557b9417b92e7b91a7b9067b8f37b8df7b8cc7,
        0xb8b97b8a57b8927b87f7b86c7b8597b8467b8337b8207b80d7b7fa7b7e77b7d5,
        0x7b7c27b7af7b79d7b78a7b7787b7667b7537b7417b72f7b71d7b70a7b6f87b6e,
        0x67b6d47b6c37b6b17b69f7b68d7b67b7b66a7b6587b6477b6357b6247b6127b6,
        0x017b5ef7b5de7b5cd7b5bc7b5ab7b59a7b5897b5787b5677b5567b5457b5347b,
        0x5247b5137b5027b4f27b4e17b4d17b4c07b4b07b4a07b48f7b47f7b46f7b45f7,
        0xb44f7b43f7b42f7b41f7b40f7b3ff7b3ef7b3df7b3cf7b3c07b3b07b3a17b391,
        0x7b3827b3727b3637b3537b3447b3357b3267b3167b3077b2f87b2e97b2da7b2c,
        0xb7b2bc7b2ad7b29f7b2907b2817b2737b2647b2557b2477b2387b22a7b21b7b2,
        0x0d7b1ff7b1f07b1e27b1d47b1c67b1b87b1aa7b19c7b18e7b1807b1727b1647b,
        0x1567b1497b13b7b12d7b1207b1127b1047b0f77b0ea7b0dc7b0cf7b0c17b0b47,
        0xb0a77b09a7b08d7b07f7b0727b0657b0587b04b7b03f7b0327b0257b0187b00b,
        0x7afff7aff27afe57afd97afcc7afc07afb37afa77af9b7af8e7af827af767af6,
        0xa7af5d7af517af457af397af2d7af217af157af0a7aefe7aef27aee67aeda7ae,
        0xcf7aec37aeb87aeac7aea17ae957ae8a7ae7e7ae737ae687ae5c7ae517ae467a,
        0xe3b7ae307ae257ae1a7ae0f7ae047adf97adee7ade37add87adce7adc37adb87,
        0xadae7ada37ad987ad8e7ad837ad797ad6f7ad647ad5a7ad507ad457ad3b7ad31,
        0x7ad277ad1d7ad137ad097acff7acf57aceb7ace17acd77acce7acc47acba7acb,
        0x17aca77ac9d7ac947ac8a7ac817ac787ac6e7ac657ac5c7ac527ac497ac407ac,
        0x377ac2e7ac257ac1c7ac137ac0a7ac017abf87abef7abe67abdd7abd57abcc7a,
        0xbc37abbb7abb27abaa7aba17ab997ab907ab887ab7f7ab777ab6f7ab677ab5e7,
        0xab567ab4e7ab467ab3e7ab367ab2e7ab267ab1e7ab167ab0f7ab077aaff7aaf7,
        0x7aaf07aae87aae17aad97aad17aaca7aac37aabb7aab47aaad7aaa57aa9e7aa9,
        0x77aa907aa887aa817aa7a7aa737aa6c7aa657aa5f7aa587aa517aa4a7aa437aa,
        0x3d7aa367aa2f7aa297aa227aa1c7aa157aa0f7aa087aa027a9fc7a9f57a9ef7a,
        0x9e97a9e37a9dc7a9d67a9d07a9ca7a9c47a9be7a9b87a9b37a9ad7a9a77a9a17,
        0xa99b7a9967a9907a98a7a9857a97f7a97a7a9747a96f7a96a7a9647a95f7a95a,
        0x7a9547a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9227a91d7a91,
        0x97a9147a90f7a90b7a9067a9017a8fd7a8f87a8f47a8f07a8eb7a8e77a8e37a8,
        0xde7a8da7a8d67a8d27a8ce7a8ca7a8c67a8c27a8be7a8ba7a8b67a8b27a8ae7a,
        0x8aa7a8a77a8a37a89f7a89c7a8987a8957a8917a88e7a88b7a8877a8847a8817,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a85a,
        0x7a8577a8547a8527a84f7a84c7a84a7a8477a8457a8437a8407a83e7a83c7a83,
        0xa7a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 250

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
        checkHeight grid (reachTick 202 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P250
