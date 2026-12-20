import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863ef863bd8636a862f886268861bf860f98601f85f2f85e2d85d1b85bf,
        0xd85ad4859a08586585725855e0854998535085205850bb84f7384e2b84ce584b,
        0xa184a6184924847ea846b3845808445184326841ff840dd83fbd83ea283d8c83,
        0xc7883b6a83a5f83957838548375583659835618346c8337b8328d831a3830bc8,
        0x2fd882ef782e1a82d3f82c6882b9382ac1829f2829268285c82795826d18260f,
        0x8254f82492823d78231f82268821b4821028205281fa581ef981e4f81da781d0,
        0x181c5d81bba81b1a81a7b819de81942818a88181081779816e481651815bf815,
        0x2e8149f8141181385812fa81270811e781160810da8105680fd280f5080ecf80,
        0xe4f80dd180d5380cd780c5b80be180b6880aef80a7880a028098d80918808a58,
        0x0833807c180751806e18067280604805978052b804c080455803eb803828031a,
        0x802b38024c801e6801818011d800b9800567fff47ff937ff327fed27fe727fe1,
        0x37fdb57fd587fcfb7fc9e7fc437fbe87fb8d7fb337fada7fa817fa297f9d27f9,
        0x7b7f9247f8ce7f8797f8247f7d07f77c7f7297f6d67f6847f6327f5e17f5907f,
        0x5407f4f07f4a17f4527f4037f3b57f3687f31b7f2ce7f2827f2367f1eb7f1a07,
        0xf1567f10c7f0c27f0797f0307efe77ef9f7ef587ef107eec97ee837ee3d7edf7,
        0x7edb27ed6d7ed287ece47eca07ec5c7ec197ebd67eb937eb517eb0f7eace7ea8,
        0xc7ea4b7ea0b7e9cb7e98b7e94b7e90c7e8cd7e88e7e8507e8117e7d47e7967e7,
        0x597e71c7e6df7e6a37e6677e62b7e5ef7e5b47e5797e53f7e5047e4ca7e4907e,
        0x4567e41d7e3e47e3ab7e3727e33a7e3027e2ca7e2927e25b7e2247e1ed7e1b67,
        0xe1807e14a7e1147e0de7e0a97e0747e03f7e00a7dfd57dfa17df6d7df397df05,
        0x7ded27de9e7de6b7de387de067ddd37dda17dd6f7dd3d7dd0c7dcda7dca97dc7,
        0x87dc477dc177dbe67dbb67db867db567db267daf77dac87da987da6a7da3b7da,
        0x0c7d9de7d9b07d9827d9547d9267d8f97d8cb7d89e7d8717d8447d8187d7eb7d,
        0x7bf7d7937d7677d73b7d70f7d6e47d6b87d68d7d6627d6377d60d7d5e27d5b87,
        0xd58e7d5637d53a7d5107d4e67d4bd7d4937d46a7d4417d4187d3ef7d3c77d39e,
        0x7d3767d34e7d3267d2fe7d2d67d2af7d2877d2607d2397d2117d1eb7d1c47d19,
        0xd7d1777d1507d12a7d1047d0de7d0b87d0927d06c7d0477d0227cffc7cfd77cf,
        0xb27cf8d7cf697cf447cf207cefb7ced77ceb37ce8f7ce6b7ce477ce237ce007c,
        0xddc7cdb97cd967cd737cd507cd2d7cd0a7cce87ccc57cca37cc807cc5e7cc3c7,
        0xcc1a7cbf87cbd67cbb57cb937cb727cb507cb2f7cb0e7caed7cacc7caab7ca8b,
        0x7ca6a7ca4a7ca297ca097c9e97c9c97c9a97c9897c9697c9497c92a7c90a7c8e,
        0xb7c8cb7c8ac7c88d7c86e7c84f7c8307c8127c7f37c7d47c7b67c7987c7797c7,
        0x5b7c73d7c71f7c7017c6e37c6c67c6a87c68b7c66d7c6507c6327c6157c5f87c,
        0x5db7c5be7c5a17c5857c5687c54b7c52f7c5127c4f67c4da7c4be7c4a27c4867,
        0xc46a7c44e7c4327c4167c3fb7c3df7c3c47c3a97c38d7c3727c3577c33c7c321,
        0x7c3067c2eb7c2d17c2b67c29c7c2817c2677c24c7c2327c2187c1fe7c1e47c1c,
        0xa7c1b07c1967c17c7c1637c1497c1307c1167c0fd7c0e47c0cb7c0b17c0987c0,
        0x7f7c0667c04e7c0357c01c7c0037bfeb7bfd27bfba7bfa27bf897bf717bf597b,
        0xf417bf297bf117bef97bee17beca7beb27be9a7be837be6b7be547be3d7be257,
        0xbe0e7bdf77bde07bdc97bdb27bd9b7bd847bd6d7bd577bd407bd2a7bd137bcfd,
        0x7bce67bcd07bcba7bca47bc8d7bc777bc617bc4c7bc367bc207bc0a7bbf47bbd,
        0xf7bbc97bbb47bb9e7bb897bb747bb5e7bb497bb347bb1f7bb0a7baf57bae07ba,
        0xcb7bab67baa27ba8d7ba787ba647ba4f7ba3b7ba277ba127b9fe7b9ea7b9d67b,
        0x9c27b9ae7b99a7b9867b9727b95e7b94a7b9367b9237b90f7b8fc7b8e87b8d57,
        0xb8c17b8ae7b89b7b8887b8747b8617b84e7b83b7b8287b8167b8037b7f07b7dd,
        0x7b7cb7b7b87b7a57b7937b7807b76e7b75c7b7497b7377b7257b7137b7017b6e,
        0xf7b6dd7b6cb7b6b97b6a77b6957b6837b6727b6607b64f7b63d7b62c7b61a7b6,
        0x097b5f77b5e67b5d57b5c47b5b37b5a17b5907b57f7b56f7b55e7b54d7b53c7b,
        0x52b7b51b7b50a7b4f97b4e97b4d87b4c87b4b77b4a77b4977b4867b4767b4667,
        0xb4567b4467b4367b4267b4167b4067b3f67b3e67b3d77b3c77b3b77b3a87b398,
        0x7b3897b3797b36a7b35a7b34b7b33c7b32d7b31d7b30e7b2ff7b2f07b2e17b2d,
        0x27b2c37b2b47b2a67b2977b2887b2797b26b7b25c7b24e7b23f7b2317b2227b2,
        0x147b2057b1f77b1e97b1db7b1cc7b1be7b1b07b1a27b1947b1867b1787b16b7b,
        0x15d7b14f7b1417b1347b1267b1187b10b7b0fd7b0f07b0e27b0d57b0c87b0ba7,
        0xb0ad7b0a07b0937b0867b0797b06b7b05e7b0527b0457b0387b02b7b01e7b011,
        0x7b0057aff87afeb7afdf7afd27afc67afb97afad7afa07af947af887af7c7af6,
        0xf7af637af577af4b7af3f7af337af277af1b7af0f7af037aef77aeec7aee07ae,
        0xd47aec97aebd7aeb17aea67ae9a7ae8f7ae847ae787ae6d7ae627ae567ae4b7a,
        0xe407ae357ae2a7ae1f7ae147ae097adfe7adf37ade87addd7add37adc87adbd7,
        0xadb37ada87ad9d7ad937ad887ad7e7ad747ad697ad5f7ad557ad4a7ad407ad36,
        0x7ad2c7ad227ad187ad0e7ad047acfa7acf07ace67acdc7acd27acc97acbf7acb,
        0x57acac7aca27ac987ac8f7ac867ac7c7ac737ac697ac607ac577ac4d7ac447ac,
        0x3b7ac327ac297ac207ac177ac0e7ac057abfc7abf37abea7abe27abd97abd07a,
        0xbc77abbf7abb67abae7aba57ab9d7ab947ab8c7ab837ab7b7ab737ab6b7ab627,
        0xab5a7ab527ab4a7ab427ab3a7ab327ab2a7ab227ab1a7ab127ab0b7ab037aafb,
        0x7aaf37aaec7aae47aadd7aad57aace7aac67aabf7aab77aab07aaa97aaa17aa9,
        0xa7aa937aa8c7aa857aa7e7aa777aa707aa697aa627aa5b7aa547aa4d7aa477aa,
        0x407aa397aa327aa2c7aa257aa1f7aa187aa127aa0b7aa057a9ff7a9f87a9f27a,
        0x9ec7a9e67a9df7a9d97a9d37a9cd7a9c77a9c17a9bb7a9b57a9b07a9aa7a9a47,
        0xa99e7a9987a9937a98d7a9887a9827a97d7a9777a9727a96c7a9677a9627a95c,
        0x7a9577a9527a94d7a9477a9427a93d7a9387a9337a92e7a92a7a9257a9207a91,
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
        0x863f8863d68639386331862b0862138615b8608b85fa685ead85da385c8b85b6,
        0x785a3885900857c3856808553a853f2852a88515e8501584ecd84d8684c4184a,
        0xff849c0848858474c84617844e7843ba842918416c8404b83f2e83e1583d0183,
        0xbf083ae3839da838d4837d3836d6835dc834e5833f283303832178312e830498,
        0x2f6782e8882dac82cd382bfd82b2982a598298b828c0827f8827328266f825ae,
        0x824f0824348237a822c38220e8215b820aa81ffb81f4e81ea381dfa81d5381ca,
        0xe81c0b81b6a81aca81a2c81990818f58185c817c48172f8169a8160781576814,
        0xe681458813cb8133f812b48122b811a48111d810988101480f9180f0f80e8f80,
        0xe1080d9280d1580c9980c1e80ba480b2b80ab380a3d809c780952808de8086c8,
        0x07fa8078980719806a98063b805ce80561804f58048a80420803b78034e802e6,
        0x8027f80219801b48014f800eb80088800257ffc37ff627ff027fea27fe437fde,
        0x47fd867fd297fccc7fc707fc157fbba7fb607fb067faae7fa557f9fd7f9a67f9,
        0x4f7f8f97f8a37f84e7f7fa7f7a67f7527f6ff7f6ad7f65b7f6097f5b87f5687f,
        0x5187f4c87f4797f42a7f3dc7f38e7f3417f2f47f2a87f25c7f2107f1c57f17b7,
        0xf1307f0e77f09d7f0547f00b7efc37ef7b7ef347eeed7eea67ee607ee1a7edd4,
        0x7ed8f7ed4a7ed067ecc27ec7e7ec3a7ebf77ebb57eb727eb307eaee7eaad7ea6,
        0xc7ea2b7e9eb7e9ab7e96b7e92b7e8ec7e8ad7e86f7e8307e7f27e7b57e7777e7,
        0x3a7e6fe7e6c17e6857e6497e60d7e5d27e5977e55c7e5217e4e77e4ad7e4737e,
        0x43a7e4007e3c77e38f7e3567e31e7e2e67e2ae7e2777e2407e2097e1d27e19b7,
        0xe1657e12f7e0f97e0c37e08e7e0597e0247dfef7dfbb7df877df537df1f7deeb,
        0x7deb87de857de527de1f7ddec7ddba7dd887dd567dd247dcf37dcc27dc907dc6,
        0x07dc2f7dbfe7dbce7db9e7db6e7db3e7db0f7dadf7dab07da817da527da237d9,
        0xf57d9c77d9997d96b7d93d7d90f7d8e27d8b57d8887d85b7d82e7d8017d7d57d,
        0x7a97d77d7d7517d7257d6f97d6ce7d6a37d6787d64d7d6227d5f77d5cd7d5a37,
        0xd5787d54e7d5257d4fb7d4d17d4a87d47f7d4567d42d7d4047d3db7d3b37d38a,
        0x7d3627d33a7d3127d2ea7d2c27d29b7d2737d24c7d2257d1fe7d1d77d1b07d18,
        0xa7d1637d13d7d1177d0f17d0cb7d0a57d07f7d05a7d0347d00f7cfea7cfc57cf,
        0xa07cf7b7cf567cf327cf0d7cee97cec57cea17ce7d7ce597ce357ce127cdee7c,
        0xdcb7cda77cd847cd617cd3e7cd1c7ccf97ccd67ccb47cc917cc6f7cc4d7cc2b7,
        0xcc097cbe77cbc67cba47cb827cb617cb407cb1f7cafe7cadd7cabc7ca9b7ca7a,
        0x7ca5a7ca397ca197c9f97c9d97c9b97c9997c9797c9597c9397c91a7c8fa7c8d,
        0xb7c8bc7c89d7c87e7c85f7c8407c8217c8027c7e47c7c57c7a77c7887c76a7c7,
        0x4c7c72e7c7107c6f27c6d57c6b77c6997c67c7c65e7c6417c6247c6077c5ea7c,
        0x5cd7c5b07c5937c5767c55a7c53d7c5217c5047c4e87c4cc7c4b07c4947c4787,
        0xc45c7c4407c4247c4097c3ed7c3d27c3b67c39b7c3807c3657c34a7c32f7c314,
        0x7c2f97c2de7c2c37c2a97c28e7c2747c25a7c23f7c2257c20b7c1f17c1d77c1b,
        0xd7c1a37c1897c1707c1567c13d7c1237c10a7c0f07c0d77c0be7c0a57c08c7c0,
        0x737c05a7c0417c0287c0107bff77bfdf7bfc67bfae7bf957bf7d7bf657bf4d7b,
        0xf357bf1d7bf057beed7bed57bebe7bea67be8e7be777be607be487be317be1a7,
        0xbe027bdeb7bdd47bdbd7bda67bd907bd797bd627bd4b7bd357bd1e7bd087bcf2,
        0x7bcdb7bcc57bcaf7bc997bc827bc6c7bc567bc417bc2b7bc157bbff7bbea7bbd,
        0x47bbbe7bba97bb947bb7e7bb697bb547bb3f7bb297bb147baff7baeb7bad67ba,
        0xc17baac7ba977ba837ba6e7ba5a7ba457ba317ba1c7ba087b9f47b9e07b9cc7b,
        0x9b87b9a47b9907b97c7b9687b9547b9407b92d7b9197b9057b8f27b8de7b8cb7,
        0xb8b87b8a47b8917b87e7b86b7b8587b8457b8327b81f7b80c7b7f97b7e77b7d4,
        0x7b7c17b7af7b79c7b78a7b7777b7657b7527b7407b72e7b71c7b70a7b6f87b6e,
        0x67b6d47b6c27b6b07b69e7b68c7b67b7b6697b6577b6467b6347b6237b6117b6,
        0x007b5ef7b5dd7b5cc7b5bb7b5aa7b5997b5887b5777b5667b5557b5447b5347b,
        0x5237b5127b5027b4f17b4e17b4d07b4c07b4af7b49f7b48f7b47e7b46e7b45e7,
        0xb44e7b43e7b42e7b41e7b40e7b3fe7b3ee7b3df7b3cf7b3bf7b3b07b3a07b390,
        0x7b3817b3727b3627b3537b3437b3347b3257b3167b3077b2f87b2e97b2da7b2c,
        0xb7b2bc7b2ad7b29e7b28f7b2817b2727b2637b2557b2467b2387b2297b21b7b2,
        0x0d7b1fe7b1f07b1e27b1d47b1c57b1b77b1a97b19b7b18d7b17f7b1727b1647b,
        0x1567b1487b13a7b12d7b11f7b1127b1047b0f77b0e97b0dc7b0ce7b0c17b0b47,
        0xb0a77b0997b08c7b07f7b0727b0657b0587b04b7b03e7b0317b0247b0187b00b,
        0x7affe7aff27afe57afd87afcc7afbf7afb37afa77af9a7af8e7af827af757af6,
        0x97af5d7af517af457af397af2d7af217af157af097aefd7aef27aee67aeda7ae,
        0xce7aec37aeb77aeac7aea07ae957ae897ae7e7ae737ae677ae5c7ae517ae467a,
        0xe3b7ae2f7ae247ae197ae0e7ae037adf97adee7ade37add87adcd7adc37adb87,
        0xadad7ada37ad987ad8e7ad837ad797ad6e7ad647ad5a7ad4f7ad457ad3b7ad31,
        0x7ad277ad1d7ad137ad097acff7acf57aceb7ace17acd77acce7acc47acba7acb,
        0x07aca77ac9d7ac947ac8a7ac817ac777ac6e7ac657ac5b7ac527ac497ac407ac,
        0x377ac2d7ac247ac1b7ac127ac097ac007abf87abef7abe67abdd7abd47abcc7a,
        0xbc37abbb7abb27aba97aba17ab987ab907ab887ab7f7ab777ab6f7ab667ab5e7,
        0xab567ab4e7ab467ab3e7ab367ab2e7ab267ab1e7ab167ab0e7ab077aaff7aaf7,
        0x7aaf07aae87aae07aad97aad17aaca7aac27aabb7aab47aaac7aaa57aa9e7aa9,
        0x77aa907aa887aa817aa7a7aa737aa6c7aa657aa5e7aa587aa517aa4a7aa437aa,
        0x3c7aa367aa2f7aa297aa227aa1b7aa157aa0f7aa087aa027a9fb7a9f57a9ef7a,
        0x9e97a9e27a9dc7a9d67a9d07a9ca7a9c47a9be7a9b87a9b27a9ad7a9a77a9a17,
        0xa99b7a9967a9907a98a7a9857a97f7a97a7a9747a96f7a96a7a9647a95f7a95a,
        0x7a9547a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9227a91d7a91,
        0x97a9147a90f7a90b7a9067a9017a8fd7a8f87a8f47a8f07a8eb7a8e77a8e37a8,
        0xde7a8da7a8d67a8d27a8ce7a8ca7a8c67a8c27a8be7a8ba7a8b67a8b27a8ae7a,
        0x8aa7a8a77a8a37a89f7a89c7a8987a8957a8917a88e7a88a7a8877a8847a8817,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a85a,
        0x7a8577a8547a8527a84f7a84c7a84a7a8477a8457a8437a8407a83e7a83c7a83,
        0xa7a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 249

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
        checkHeight grid (reachTick 202 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P249
