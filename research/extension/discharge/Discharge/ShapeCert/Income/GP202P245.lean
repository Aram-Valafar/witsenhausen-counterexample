import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853f7853dc853af8537085321852c385253851d68514b850b38500e84f5,
        0xf84ea684de484d1984c4884b7084a93849b0848c9847e0846f48460584514844,
        0x22843308423d8414a8405683f6483e7283d8283c9283ba483ab7839cc838e383,
        0x7fb8371683632835508347083393832b8831de831078303282f5f82e8f82dc08,
        0x2cf482c2a82b6282a9c829d982917828578279a826de826258256d824b782404,
        0x82352822a2821f4821488209d81ff481f4d81ea881e0481d6381cc281c2381b8,
        0x681aeb81a51819b8819218188b817f781764816d381643815b4815278149b814,
        0x1081386812fe81277811f18116d810e98106780fe680f6680ee680e6980dec80,
        0xd7080cf580c7b80c0380b8b80b1480a9e80a2a809b680943808d08085f807ef8,
        0x077f80711806a380636805ca8055f804f48048b80422803b980352802eb80285,
        0x80220801bc80158800f580093800317ffd07ff6f7ff107feb17fe527fdf57fd9,
        0x77fd3b7fcdf7fc847fc297fbcf7fb757fb1c7fac47fa6c7fa157f9be7f9687f9,
        0x127f8bd7f8687f8147f7c07f76d7f71b7f6c97f6777f6267f5d57f5857f5357f,
        0x4e67f4977f4497f3fb7f3ae7f3617f3147f2c87f27c7f2317f1e67f19c7f1527,
        0xf1087f0bf7f0767f02e7efe67ef9e7ef577ef107eec97ee837ee3d7edf87edb3,
        0x7ed6e7ed2a7ece67eca27ec5f7ec1c7ebd97eb977eb557eb137ead27ea917ea5,
        0x07ea107e9d07e9907e9517e9127e8d37e8957e8567e8187e7db7e79e7e7617e7,
        0x247e6e77e6ab7e66f7e6347e5f87e5bd7e5827e5487e50e7e4d47e49a7e4607e,
        0x4277e3ee7e3b67e37d7e3457e30d7e2d57e29e7e2667e22f7e1f97e1c27e18c7,
        0xe1567e1207e0ea7e0b57e0807e04b7e0167dfe27dfae7df7a7df467df127dedf,
        0x7deac7de797de467de137dde17ddaf7dd7d7dd4b7dd1a7dce87dcb77dc867dc5,
        0x67dc257dbf57dbc47db947db657db357db067dad67daa77da797da4a7da1b7d9,
        0xed7d9bf7d9917d9637d9357d9087d8db7d8ae7d8817d8547d8277d7fb7d7cf7d,
        0x7a27d7777d74b7d71f7d6f47d6c87d69d7d6727d6477d61d7d5f27d5c87d59e7,
        0xd5747d54a7d5207d4f67d4cd7d4a47d47a7d4517d4297d4007d3d77d3af7d387,
        0x7d35e7d3367d30f7d2e77d2bf7d2987d2707d2497d2227d1fb7d1d47d1ae7d18,
        0x77d1617d13b7d1157d0ef7d0c97d0a37d07d7d0587d0327d00d7cfe87cfc37cf,
        0x9e7cf7a7cf557cf307cf0c7cee87cec47cea07ce7c7ce587ce347ce117cded7c,
        0xdca7cda77cd847cd617cd3e7cd1b7ccf87ccd67ccb47cc917cc6f7cc4d7cc2b7,
        0xcc097cbe77cbc67cba47cb837cb617cb407cb1f7cafe7cadd7cabc7ca9c7ca7b,
        0x7ca5a7ca3a7ca1a7c9fa7c9d97c9b97c99a7c97a7c95a7c93a7c91b7c8fc7c8d,
        0xc7c8bd7c89e7c87f7c8607c8417c8227c8047c7e57c7c77c7a87c78a7c76c7c7,
        0x4e7c7307c7127c6f47c6d67c6b97c69b7c67e7c6607c6437c6267c6097c5ec7c,
        0x5cf7c5b27c5957c5787c55c7c53f7c5237c5077c4ea7c4ce7c4b27c4967c47a7,
        0xc45e7c4427c4277c40b7c3f07c3d47c3b97c39e7c3827c3677c34c7c3317c316,
        0x7c2fc7c2e17c2c67c2ac7c2917c2777c25c7c2427c2287c20e7c1f47c1da7c1c,
        0x07c1a67c18c7c1737c1597c1407c1267c10d7c0f47c0da7c0c17c0a87c08f7c0,
        0x767c05d7c0447c02c7c0137bffb7bfe27bfca7bfb17bf997bf817bf697bf507b,
        0xf387bf207bf097bef17bed97bec17beaa7be927be7b7be637be4c7be357be1d7,
        0xbe067bdef7bdd87bdc17bdaa7bd937bd7d7bd667bd4f7bd397bd227bd0c7bcf5,
        0x7bcdf7bcc97bcb37bc9c7bc867bc707bc5a7bc447bc2f7bc197bc037bbee7bbd,
        0x87bbc27bbad7bb987bb827bb6d7bb587bb437bb2d7bb187bb037baef7bada7ba,
        0xc57bab07ba9b7ba877ba727ba5e7ba497ba357ba217ba0c7b9f87b9e47b9d07b,
        0x9bc7b9a87b9947b9807b96c7b9587b9447b9317b91d7b90a7b8f67b8e37b8cf7,
        0xb8bc7b8a97b8957b8827b86f7b85c7b8497b8367b8237b8107b7fe7b7eb7b7d8,
        0x7b7c57b7b37b7a07b78e7b77b7b7697b7577b7447b7327b7207b70e7b6fc7b6e,
        0xa7b6d87b6c67b6b47b6a27b6917b67f7b66d7b65c7b64a7b6397b6277b6167b6,
        0x047b5f37b5e27b5d17b5bf7b5ae7b59d7b58c7b57b7b56a7b55a7b5497b5387b,
        0x5277b5177b5067b4f57b4e57b4d47b4c47b4b47b4a37b4937b4837b4727b4627,
        0xb4527b4427b4327b4227b4127b4027b3f37b3e37b3d37b3c47b3b47b3a47b395,
        0x7b3857b3767b3667b3577b3487b3397b3297b31a7b30b7b2fc7b2ed7b2de7b2c,
        0xf7b2c07b2b17b2a27b2947b2857b2767b2687b2597b24b7b23c7b22e7b21f7b2,
        0x117b2027b1f47b1e67b1d87b1ca7b1bc7b1ae7b19f7b1927b1847b1767b1687b,
        0x15a7b14c7b13f7b1317b1237b1167b1087b0fb7b0ed7b0e07b0d27b0c57b0b87,
        0xb0ab7b09d7b0907b0837b0767b0697b05c7b04f7b0427b0357b0297b01c7b00f,
        0x7b0027aff67afe97afdd7afd07afc47afb77afab7af9e7af927af867af797af6,
        0xd7af617af557af497af3d7af317af257af197af0d7af017aef67aeea7aede7ae,
        0xd27aec77aebb7aeb07aea47ae997ae8d7ae827ae777ae6b7ae607ae557ae4a7a,
        0xe3e7ae337ae287ae1d7ae127ae077adfc7adf17ade77addc7add17adc67adbc7,
        0xadb17ada67ad9c7ad917ad877ad7d7ad727ad687ad5d7ad537ad497ad3f7ad35,
        0x7ad2a7ad207ad167ad0c7ad027acf87acef7ace57acdb7acd17acc77acbe7acb,
        0x47acaa7aca17ac977ac8e7ac847ac7b7ac717ac687ac5f7ac567ac4c7ac437ac,
        0x3a7ac317ac287ac1f7ac167ac0d7ac047abfb7abf27abe97abe17abd87abcf7a,
        0xbc67abbe7abb57abad7aba47ab9c7ab937ab8b7ab837ab7a7ab727ab6a7ab627,
        0xab597ab517ab497ab417ab397ab317ab297ab217ab197ab127ab0a7ab027aafa,
        0x7aaf37aaeb7aae37aadc7aad47aacd7aac57aabe7aab77aaaf7aaa87aaa17aa9,
        0xa7aa927aa8b7aa847aa7d7aa767aa6f7aa687aa617aa5a7aa547aa4d7aa467aa,
        0x3f7aa397aa327aa2b7aa257aa1e7aa187aa117aa0b7aa047a9fe7a9f87a9f27a,
        0x9eb7a9e57a9df7a9d97a9d37a9cd7a9c77a9c17a9bb7a9b57a9af7a9a97a9a37,
        0xa99e7a9987a9927a98d7a9877a9827a97c7a9777a9717a96c7a9667a9617a95c,
        0x7a9577a9517a94c7a9477a9427a93d7a9387a9337a92e7a9297a9247a9207a91,
        0xb7a9167a9117a90d7a9087a9037a8ff7a8fa7a8f67a8f27a8ed7a8e97a8e47a8,
        0xe07a8dc7a8d87a8d47a8cf7a8cb7a8c77a8c37a8bf7a8bb7a8b87a8b47a8b07a,
        0x8ac7a8a87a8a57a8a17a89d7a89a7a8967a8937a88f7a88c7a8897a8857a8827,
        0xa87f7a87c7a8787a8757a8727a86f7a86c7a8697a8667a8637a8607a85e7a85b,
        0x7a8587a8557a8537a8507a84e7a84b7a8497a8467a8447a8417a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a8207a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853fb853e9853c58539085349852f28528b8521485190850fe8506084fb684f0,
        0x284e4584d7e84cb084bdb84b0084a208493c84854847698467b8458b8449a843,
        0xa8842b5841c2840cf83fdc83eea83df983d0983c1a83b2d83a41839578386e83,
        0x788836a3835c0834df83401833258324a831728309c82fc882ef682e2782d5a8,
        0x2c8e82bc582aff82a3a82977828b6827f88273b82681825c8825128245d823aa,
        0x822f98224a8219d820f28204881fa081efa81e5681db381d1281c7281bd481b3,
        0x881a9d81a048196c818d681841817ad8171b8168a815fb8156d814e081455813,
        0xcb81342812ba81234811af8112b810a88102680fa580f2680ea780e2a80dae80,
        0xd3280cb880c3f80bc780b4f80ad980a64809ef8097c809098089880827807b78,
        0x0748806da8066c806008059480529804bf80456803ed803868031e802b880253,
        0x801ee8018a80126800c480062800007ff9f7ff3f7fee07fe817fe237fdc67fd6,
        0x97fd0d7fcb17fc567fbfc7fba27fb487faf07fa987fa407f9e97f9937f93d7f8,
        0xe77f8927f83e7f7ea7f7977f7447f6f27f6a07f64e7f5fd7f5ad7f55d7f50e7f,
        0x4bf7f4707f4227f3d47f3877f33a7f2ee7f2a27f2577f20c7f1c17f1777f12d7,
        0xf0e37f09a7f0527f00a7efc27ef7a7ef337eeec7eea67ee607ee1b7edd57ed90,
        0x7ed4c7ed087ecc47ec807ec3d7ebfb7ebb87eb767eb347eaf37eab27ea717ea3,
        0x07e9f07e9b07e9717e9317e8f27e8b47e8757e8377e7fa7e7bc7e77f7e7427e7,
        0x067e6c97e68d7e6517e6167e5db7e5a07e5657e52b7e4f17e4b77e47d7e4447e,
        0x40b7e3d27e3997e3617e3297e2f17e2b97e2827e24b7e2147e1dd7e1a77e1717,
        0xe13b7e1057e0d07e09a7e0657e0317dffc7dfc87df947df607df2c7def87dec5,
        0x7de927de5f7de2d7ddfa7ddc87dd967dd647dd327dd017dcd07dc9f7dc6e7dc3,
        0xd7dc0d7dbdd7dbac7db7d7db4d7db1d7daee7dabf7da907da617da337da047d9,
        0xd67d9a87d97a7d94c7d91f7d8f17d8c47d8977d86a7d83e7d8117d7e57d7b97d,
        0x78c7d7617d7357d7097d6de7d6b37d6887d65d7d6327d6087d5dd7d5b37d5897,
        0xd55f7d5357d50b7d4e27d4b87d48f7d4667d43d7d4147d3ec7d3c37d39b7d372,
        0x7d34a7d3227d2fb7d2d37d2ab7d2847d25d7d2367d20f7d1e87d1c17d19b7d17,
        0x47d14e7d1287d1027d0dc7d0b67d0907d06b7d0457d0207cffb7cfd67cfb17cf,
        0x8c7cf677cf437cf1e7cefa7ced67ceb27ce8e7ce6a7ce467ce227cdff7cddc7c,
        0xdb87cd957cd727cd4f7cd2c7cd0a7cce77ccc57cca27cc807cc5e7cc3c7cc1a7,
        0xcbf87cbd77cbb57cb937cb727cb517cb307cb0f7caee7cacd7caac7ca8b7ca6b,
        0x7ca4a7ca2a7ca0a7c9ea7c9c97c9aa7c98a7c96a7c94a7c92b7c90b7c8ec7c8c,
        0xd7c8ad7c88e7c86f7c8517c8327c8137c7f47c7d67c7b87c7997c77b7c75d7c7,
        0x3f7c7217c7037c6e57c6c77c6aa7c68c7c66f7c6527c6347c6177c5fa7c5dd7c,
        0x5c07c5a37c5877c56a7c54e7c5317c5157c4f87c4dc7c4c07c4a47c4887c46c7,
        0xc4507c4357c4197c3fd7c3e27c3c77c3ab7c3907c3757c35a7c33f7c3247c309,
        0x7c2ee7c2d47c2b97c29e7c2847c26a7c24f7c2357c21b7c2017c1e77c1cd7c1b,
        0x37c1997c1807c1667c14c7c1337c11a7c1007c0e77c0ce7c0b57c09c7c0837c0,
        0x6a7c0517c0387c01f7c0077bfee7bfd67bfbd7bfa57bf8d7bf757bf5c7bf447b,
        0xf2c7bf147befd7bee57becd7beb57be9e7be867be6f7be577be407be297be127,
        0xbdfb7bde47bdcd7bdb67bd9f7bd887bd717bd5b7bd447bd2d7bd177bd007bcea,
        0x7bcd47bcbe7bca77bc917bc7b7bc657bc4f7bc3a7bc247bc0e7bbf87bbe37bbc,
        0xd7bbb87bba27bb8d7bb787bb627bb4d7bb387bb237bb0e7baf97bae47bacf7ba,
        0xba7baa67ba917ba7d7ba687ba537ba3f7ba2b7ba167ba027b9ee7b9da7b9c67b,
        0x9b27b99e7b98a7b9767b9627b94e7b93b7b9277b9137b9007b8ec7b8d97b8c67,
        0xb8b27b89f7b88c7b8797b8667b8537b8407b82d7b81a7b8077b7f47b7e17b7cf,
        0x7b7bc7b7aa7b7977b7857b7727b7607b74e7b73b7b7297b7177b7057b6f37b6e,
        0x17b6cf7b6bd7b6ab7b6997b6887b6767b6647b6537b6417b6307b61e7b60d7b5,
        0xfc7b5ea7b5d97b5c87b5b77b5a67b5957b5847b5737b5627b5517b5407b5307b,
        0x51f7b50e7b4fe7b4ed7b4dd7b4cc7b4bc7b4ab7b49b7b48b7b47b7b46a7b45a7,
        0xb44a7b43a7b42a7b41a7b40a7b3fb7b3eb7b3db7b3cb7b3bc7b3ac7b39d7b38d,
        0x7b37e7b36e7b35f7b34f7b3407b3317b3227b3137b3037b2f47b2e57b2d67b2c,
        0x87b2b97b2aa7b29b7b28c7b27e7b26f7b2607b2527b2437b2357b2267b2187b2,
        0x0a7b1fb7b1ed7b1df7b1d17b1c37b1b57b1a67b1997b18b7b17d7b16f7b1617b,
        0x1537b1457b1387b12a7b11d7b10f7b1017b0f47b0e77b0d97b0cc7b0bf7b0b17,
        0xb0a47b0977b08a7b07d7b0707b0637b0567b0497b03c7b02f7b0227b0157b009,
        0x7affc7afef7afe37afd67afca7afbd7afb17afa47af987af8c7af807af737af6,
        0x77af5b7af4f7af437af377af2b7af1f7af137af077aefb7aef07aee47aed87ae,
        0xcd7aec17aeb57aeaa7ae9e7ae937ae887ae7c7ae717ae667ae5a7ae4f7ae447a,
        0xe397ae2e7ae237ae187ae0d7ae027adf77adec7ade17add67adcc7adc17adb67,
        0xadac7ada17ad977ad8c7ad827ad777ad6d7ad637ad587ad4e7ad447ad3a7ad30,
        0x7ad257ad1b7ad117ad077acfd7acf37acea7ace07acd67accc7acc37acb97aca,
        0xf7aca67ac9c7ac937ac897ac807ac767ac6d7ac637ac5a7ac517ac487ac3f7ac,
        0x357ac2c7ac237ac1a7ac117ac087abff7abf77abee7abe57abdc7abd37abcb7a,
        0xbc27abba7abb17aba87aba07ab987ab8f7ab877ab7e7ab767ab6e7ab667ab5d7,
        0xab557ab4d7ab457ab3d7ab357ab2d7ab257ab1d7ab167ab0e7ab067aafe7aaf7,
        0x7aaef7aae77aae07aad87aad17aac97aac27aaba7aab37aaac7aaa47aa9d7aa9,
        0x67aa8f7aa887aa817aa7a7aa737aa6c7aa657aa5e7aa577aa507aa497aa437aa,
        0x3c7aa357aa2f7aa287aa217aa1b7aa147aa0e7aa087aa017a9fb7a9f57a9ee7a,
        0x9e87a9e27a9dc7a9d67a9d07a9ca7a9c47a9be7a9b87a9b27a9ac7a9a67a9a17,
        0xa99b7a9957a9907a98a7a9847a97f7a9797a9747a96f7a9697a9647a95f7a959,
        0x7a9547a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9227a91d7a91,
        0x87a9147a90f7a90a7a9067a9017a8fd7a8f87a8f47a8ef7a8eb7a8e77a8e27a8,
        0xde7a8da7a8d67a8d27a8cd7a8c97a8c57a8c17a8bd7a8ba7a8b67a8b27a8ae7a,
        0x8aa7a8a77a8a37a89f7a89c7a8987a8957a8917a88e7a88a7a8877a8847a8807,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a85a,
        0x7a8577a8547a8527a84f7a84c7a84a7a8477a8457a8437a8407a83e7a83c7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 245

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
        checkHeight grid (reachTick 202 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P245
