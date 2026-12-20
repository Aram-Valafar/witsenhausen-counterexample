import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P232

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000081fff81ffa81ff381fe881fdb81fcb81fb881fa381f8a81f6f81f5181f3,
        0x181f0e81ee881ebf81e9581e6781e3881e0681dd181d9b81d6381d2881ceb81c,
        0xac81c6c81c2981be581b9f81b5781b0e81ac381a7781a29819da8198a8193881,
        0x8e6818928183d817e78179081738816df816858162b815d08157481518814bb8,
        0x145d813ff813a181342812e28128281222811c281161811008109f8103e80fdd,
        0x80f7b80f1a80eb880e5680df480d9280d3180ccf80c6d80c0c80baa80b4980ae,
        0x780a8680a25809c48096380903808a380842807e28078380723806c480665806,
        0x07805a88054a804ec8048f80431803d4803788031b802bf8026380208801ad80,
        0x152800f88009e800447ffeb7ff927ff397fee17fe897fe317fdda7fd837fd2c7,
        0xfcd67fc807fc2a7fbd57fb807fb2c7fad87fa847fa317f9de7f98b7f9397f8e7,
        0x7f8957f8447f7f37f7a27f7527f7027f6b37f6647f6157f5c67f5787f52a7f4d,
        0xd7f4907f4437f3f77f3ab7f35f7f3147f2c87f27e7f2337f1e97f1a07f1567f1,
        0x0d7f0c47f07c7f0347efec7efa47ef5d7ef167eed07ee897ee437edfe7edb87e,
        0xd737ed2f7ecea7eca67ec627ec1f7ebdb7eb987eb567eb137ead17ea8f7ea4e7,
        0xea0d7e9cc7e98b7e94b7e90a7e8ca7e88b7e84c7e80c7e7ce7e78f7e7517e713,
        0x7e6d57e6977e65a7e61d7e5e17e5a47e5687e52c7e4f07e4b57e4797e43e7e40,
        0x47e3c97e38f7e3557e31b7e2e17e2a87e26f7e2367e1fd7e1c57e18d7e1557e1,
        0x1d7e0e57e0ae7e0777e0407e0097dfd37df9d7df667df317defb7dec67de907d,
        0xe5b7de277ddf27ddbe7dd8a7dd567dd227dcee7dcbb7dc887dc557dc227dbef7,
        0xdbbd7db8b7db597db277daf57dac37da927da617da307d9ff7d9cf7d99e7d96e,
        0x7d93e7d90e7d8df7d8af7d8807d8517d8227d7f37d7c47d7967d7677d7397d70,
        0xb7d6dd7d6b07d6827d6557d6287d5fb7d5ce7d5a17d5747d5487d51c7d4f07d4,
        0xc47d4987d46c7d4417d4167d3ea7d3bf7d3957d36a7d33f7d3157d2eb7d2c07d,
        0x2967d26d7d2437d2197d1f07d1c77d19d7d1747d14c7d1237d0fa7d0d27d0a97,
        0xd0817d0597d0317d0097cfe27cfba7cf937cf6c7cf447cf1d7cef77ced07cea9,
        0x7ce837ce5c7ce367ce107cdea7cdc47cd9e7cd797cd537cd2e7cd087cce37ccb,
        0xe7cc997cc747cc507cc2b7cc077cbe27cbbe7cb9a7cb767cb527cb2e7cb0b7ca,
        0xe77cac47caa07ca7d7ca5a7ca377ca147c9f17c9cf7c9ac7c98a7c9677c9457c,
        0x9237c9017c8df7c8bd7c89c7c87a7c8587c8377c8167c7f47c7d37c7b27c7917,
        0xc7717c7507c72f7c70f7c6ee7c6ce7c6ae7c68e7c66e7c64e7c62e7c60e7c5ef,
        0x7c5cf7c5b07c5907c5717c5527c5337c5147c4f57c4d67c4b77c4997c47a7c45,
        0xc7c43d7c41f7c4017c3e37c3c57c3a77c3897c36b7c34e7c3307c3137c2f57c2,
        0xd87c2bb7c29e7c2817c2647c2477c22a7c20d7c1f17c1d47c1b87c19b7c17f7c,
        0x1637c1477c12a7c10e7c0f37c0d77c0bb7c09f7c0847c0687c04d7c0317c0167,
        0xbffb7bfe07bfc57bfaa7bf8f7bf747bf597bf3f7bf247bf0a7beef7bed57bebb,
        0x7bea07be867be6c7be527be387be1f7be057bdeb7bdd17bdb87bd9e7bd857bd6,
        0xc7bd527bd397bd207bd077bcee7bcd57bcbc7bca37bc8b7bc727bc5a7bc417bc,
        0x297bc107bbf87bbe07bbc77bbaf7bb977bb7f7bb687bb507bb387bb207bb097b,
        0xaf17bad97bac27baab7ba937ba7c7ba657ba4e7ba377ba207ba097b9f27b9db7,
        0xb9c47b9ae7b9977b9817b96a7b9547b93d7b9277b9117b8fb7b8e57b8ce7b8b8,
        0x7b8a37b88d7b8777b8617b84b7b8367b8207b80b7b7f57b7e07b7ca7b7b57b7a,
        0x07b78b7b7767b7617b74c7b7377b7227b70d7b6f87b6e47b6cf7b6ba7b6a67b6,
        0x917b67d7b6697b6547b6407b62c7b6187b6047b5f07b5dc7b5c87b5b47b5a07b,
        0x58c7b5797b5657b5517b53e7b52a7b5177b5037b4f07b4dd7b4ca7b4b67b4a37,
        0xb4907b47d7b46a7b4577b4457b4327b41f7b40c7b3fa7b3e77b3d57b3c27b3b0,
        0x7b39d7b38b7b3797b3677b3547b3427b3307b31e7b30c7b2fa7b2e87b2d77b2c,
        0x57b2b37b2a17b2907b27e7b26d7b25b7b24a7b2387b2277b2167b2057b1f37b1,
        0xe27b1d17b1c07b1af7b19e7b18d7b17c7b16c7b15b7b14a7b13a7b1297b1187b,
        0x1087b0f77b0e77b0d77b0c67b0b67b0a67b0967b0867b0757b0657b0557b0457,
        0xb0367b0267b0167b0067aff67afe77afd77afc87afb87afa97af997af8a7af7a,
        0x7af6b7af5c7af4d7af3d7af2e7af1f7af107af017aef27aee37aed47aec67aeb,
        0x77aea87ae997ae8b7ae7c7ae6e7ae5f7ae517ae427ae347ae257ae177ae097ad,
        0xfb7aded7adde7add07adc27adb47ada67ad987ad8b7ad7d7ad6f7ad617ad547a,
        0xd467ad387ad2b7ad1d7ad107ad027acf57ace87acda7accd7acc07acb37aca57,
        0xac987ac8b7ac7e7ac717ac647ac577ac4b7ac3e7ac317ac247ac187ac0b7abfe,
        0x7abf27abe57abd97abcc7abc07abb37aba77ab9b7ab8f7ab827ab767ab6a7ab5,
        0xe7ab527ab467ab3a7ab2e7ab227ab167ab0b7aaff7aaf37aae77aadc7aad07aa,
        0xc57aab97aaae7aaa27aa977aa8b7aa807aa757aa6a7aa5e7aa537aa487aa3d7a,
        0xa327aa277aa1c7aa117aa067a9fb7a9f17a9e67a9db7a9d07a9c67a9bb7a9b07,
        0xa9a67a99b7a9917a9877a97c7a9727a9687a95d7a9537a9497a93f7a9357a92b,
        0x7a9207a9167a90d7a9037a8f97a8ef7a8e57a8db7a8d27a8c87a8be7a8b57a8a,
        0xb7a8a27a8987a88f7a8857a87c7a8727a8697a8607a8577a84d7a8447a83b7a8,
        0x327a8297a8207a8177a80e7a8057a7fc7a7f47a7eb7a7e27a7d97a7d17a7c87a,
        0x7bf7a7b77a7ae7a7a67a79d7a7957a78d7a7847a77c7a7747a76c7a7637a75b7,
        0xa7537a74b7a7437a73b7a7337a72b7a7237a71c7a7147a70c7a7047a6fd7a6f5,
        0x7a6ed7a6e67a6de7a6d77a6cf7a6c87a6c07a6b97a6b27a6ab7a6a37a69c7a69,
        0x57a68e7a6877a6807a6797a6727a66b7a6647a65d7a6567a64f7a6497a6427a6,
        0x3b7a6357a62e7a6277a6217a61a7a6147a60e7a6077a6017a5fb7a5f47a5ee7a,
        0x5e87a5e27a5dc7a5d67a5d07a5ca7a5c47a5be7a5b87a5b27a5ac7a5a67a5a17,
        0xa59b7a5957a5907a58a7a5857a57f7a57a7a5747a56f7a5697a5647a55f7a55a,
        0x7a5547a54f7a54a7a5457a5407a53b7a5367a5317a52c7a5277a5227a51e7a51,
        0x97a5147a50f7a50b7a5067a5027a4fd7a4f97a4f47a4f07a4ec7a4e77a4e37a4,
        0xdf7a4da7a4d67a4d27a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b67a4b37a4af7a,
        0x4ab7a4a77a4a47a4a07a49c7a4997a4957a4927a48f7a48b7a4887a4847a4817,
        0xa47e7a47b7a4787a4757a4717a46e7a46b7a4687a4667a4637a4607a45d7a45a,
        0x7a4587a4557a4527a4507a44d7a44b7a4487a4467a4437a4417a43f7a43c7a43,
        0xa7a4387a4367a4347a4327a4307a42e7a42c7a42a7a4287a4267a4247a4237a4,
        0x217a41f7a41e7a41c7a41b7a4197a4187a4167a4157a4147a4127a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x81fff81ffc81ff681fee81fe281fd381fc281fae81f9781f7d81f6081f4181f1,
        0xf81efb81ed481eaa81e7e81e4f81e1f81dec81db681d7f81d4581d0981ccc81c,
        0x8c81c4a81c0781bc281b7b81b3381ae981a9d81a5081a02819b2819618190f81,
        0x8bc8186781812817bb817648170b816b281658815fd815a281546814e98148c8,
        0x142e813d08137181312812b281252811f28119181131810d08106f8100d80fac,
        0x80f4a80ee980e8780e2580dc380d6180d0080c9e80c3c80bdb80b7980b1880ab,
        0x780a55809f48099480933808d38087280812807b280753806f48069580636805,
        0xd7805798051b804bd8046080403803a680349802ed8029180236801da8017f80,
        0x125800cb80071800177ffbe7ff657ff0d7feb47fe5d7fe057fdae7fd577fd017,
        0xfcab7fc557fc007fbab7fb567fb027faae7fa5a7fa077f9b47f9627f90f7f8be,
        0x7f86c7f81b7f7ca7f77a7f72a7f6da7f68b7f63c7f5ed7f59f7f5517f5047f4b,
        0x67f4697f41d7f3d17f3857f3397f2ee7f2a37f2587f20e7f1c47f17b7f1317f0,
        0xe97f0a07f0587f0107efc87ef817ef3a7eef37eeac7ee667ee217eddb7ed967e,
        0xd517ed0c7ecc87ec847ec407ebfd7ebba7eb777eb347eaf27eab07ea6f7ea2d7,
        0xe9ec7e9ab7e96b7e92a7e8ea7e8ab7e86b7e82c7e7ed7e7ae7e7707e7327e6f4,
        0x7e6b67e6797e63c7e5ff7e5c27e5867e54a7e50e7e4d27e4977e45c7e4217e3e,
        0x67e3ac7e3727e3387e2fe7e2c47e28b7e2527e2197e1e17e1a97e1707e1397e1,
        0x017e0ca7e0927e05b7e0257dfee7dfb87df817df4c7df167dee07deab7de767d,
        0xe417de0c7ddd87dda47dd6f7dd3c7dd087dcd47dca17dc6e7dc3b7dc087dbd67,
        0xdba47db717db407db0e7dadc7daab7da7a7da497da187d9e77d9b77d9867d956,
        0x7d9267d8f67d8c77d8977d8687d8397d80a7d7db7d7ad7d77e7d7507d7227d6f,
        0x47d6c67d6997d66b7d63e7d6117d5e47d5b77d58b7d55e7d5327d5067d4da7d4,
        0xae7d4827d4577d42b7d4007d3d57d3aa7d37f7d3557d32a7d3007d2d57d2ab7d,
        0x2817d2587d22e7d2057d1db7d1b27d1897d1607d1377d10e7d0e67d0be7d0957,
        0xd06d7d0457d01d7cff67cfce7cfa77cf7f7cf587cf317cf0a7cee37cebc7ce96,
        0x7ce6f7ce497ce237cdfd7cdd77cdb17cd8b7cd667cd407cd1b7ccf67ccd17cca,
        0xc7cc877cc627cc3d7cc197cbf57cbd07cbac7cb887cb647cb407cb1d7caf97ca,
        0xd57cab27ca8f7ca6c7ca497ca267ca037c9e07c9bd7c99b7c9797c9567c9347c,
        0x9127c8f07c8ce7c8ac7c88b7c8697c8487c8267c8057c7e47c7c37c7a27c7817,
        0xc7607c7407c71f7c6ff7c6de7c6be7c69e7c67e7c65e7c63e7c61e7c5fe7c5df,
        0x7c5bf7c5a07c5817c5617c5427c5237c5047c4e57c4c77c4a87c4897c46b7c44,
        0xd7c42e7c4107c3f27c3d47c3b67c3987c37a7c35d7c33f7c3217c3047c2e77c2,
        0xc97c2ac7c28f7c2727c2557c2387c21c7c1ff7c1e27c1c67c1a97c18d7c1717c,
        0x1557c1387c11c7c1017c0e57c0c97c0ad7c0927c0767c05b7c03f7c0247c0097,
        0xbfed7bfd27bfb77bf9c7bf827bf677bf4c7bf327bf177befd7bee27bec87beae,
        0x7be937be797be5f7be457be2b7be127bdf87bdde7bdc57bdab7bd927bd787bd5,
        0xf7bd467bd2d7bd137bcfa7bce27bcc97bcb07bc977bc7e7bc667bc4d7bc357bc,
        0x1c7bc047bbec7bbd47bbbb7bba37bb8b7bb737bb5c7bb447bb2c7bb147bafd7b,
        0xae57bace7bab67ba9f7ba887ba717ba597ba427ba2b7ba147b9fd7b9e77b9d07,
        0xb9b97b9a27b98c7b9757b95f7b9497b9327b91c7b9067b8f07b8d97b8c37b8ad,
        0x7b8987b8827b86c7b8567b8417b82b7b8157b8007b7ea7b7d57b7c07b7ab7b79,
        0x57b7807b76b7b7567b7417b72c7b7177b7037b6ee7b6d97b6c57b6b07b69c7b6,
        0x877b6737b65e7b64a7b6367b6227b60e7b5fa7b5e67b5d27b5be7b5aa7b5967b,
        0x5827b56f7b55b7b5477b5347b5217b50d7b4fa7b4e67b4d37b4c07b4ad7b49a7,
        0xb4877b4747b4617b44e7b43b7b4287b4167b4037b3f07b3de7b3cb7b3b97b3a7,
        0x7b3947b3827b3707b35d7b34b7b3397b3277b3157b3037b2f17b2df7b2ce7b2b,
        0xc7b2aa7b2997b2877b2757b2647b2527b2417b2307b21e7b20d7b1fc7b1eb7b1,
        0xda7b1c97b1b87b1a77b1967b1857b1747b1637b1537b1427b1317b1217b1107b,
        0x1007b0ef7b0df7b0cf7b0be7b0ae7b09e7b08e7b07d7b06d7b05d7b04d7b03e7,
        0xb02e7b01e7b00e7affe7afef7afdf7afcf7afc07afb07afa17af917af827af73,
        0x7af637af547af457af367af277af187af097aefa7aeeb7aedc7aecd7aebe7aea,
        0xf7aea17ae927ae837ae757ae667ae587ae497ae3b7ae2d7ae1e7ae107ae027ad,
        0xf47ade57add77adc97adbb7adad7ad9f7ad927ad847ad767ad687ad5a7ad4d7a,
        0xd3f7ad327ad247ad167ad097acfc7acee7ace17acd47acc67acb97acac7ac9f7,
        0xac927ac857ac787ac6b7ac5e7ac517ac447ac377ac2b7ac1e7ac117ac057abf8,
        0x7abeb7abdf7abd27abc67abba7abad7aba17ab957ab897ab7c7ab707ab647ab5,
        0x87ab4c7ab407ab347ab287ab1c7ab117ab057aaf97aaed7aae27aad67aaca7aa,
        0xbf7aab37aaa87aa9d7aa917aa867aa7a7aa6f7aa647aa597aa4e7aa437aa387a,
        0xa2c7aa217aa177aa0c7aa017a9f67a9eb7a9e07a9d67a9cb7a9c07a9b67a9ab7,
        0xa9a17a9967a98c7a9817a9777a96d7a9627a9587a94e7a9447a93a7a9307a925,
        0x7a91b7a9127a9087a8fe7a8f47a8ea7a8e07a8d67a8cd7a8c37a8b97a8b07a8a,
        0x67a89d7a8937a88a7a8807a8777a86e7a8647a85b7a8527a8497a8407a8377a8,
        0x2e7a8247a81b7a8137a80a7a8017a7f87a7ef7a7e67a7de7a7d57a7cc7a7c47a,
        0x7bb7a7b37a7aa7a7a27a7997a7917a7897a7807a7787a7707a7687a75f7a7577,
        0xa74f7a7477a73f7a7377a72f7a7277a71f7a7187a7107a7087a7007a6f97a6f1,
        0x7a6ea7a6e27a6da7a6d37a6cc7a6c47a6bd7a6b57a6ae7a6a77a6a07a6987a69,
        0x17a68a7a6837a67c7a6757a66e7a6677a6607a65a7a6537a64c7a6457a63f7a6,
        0x387a6317a62b7a6247a61e7a6177a6117a60a7a6047a5fe7a5f77a5f17a5eb7a,
        0x5e57a5df7a5d97a5d37a5cd7a5c77a5c17a5bb7a5b57a5af7a5a97a5a37a59e7,
        0xa5987a5927a58d7a5877a5827a57c7a5777a5717a56c7a5677a5617a55c7a557,
        0x7a5527a54d7a5477a5427a53d7a5387a5337a52f7a52a7a5257a5207a51b7a51,
        0x77a5127a50d7a5097a5047a4ff7a4fb7a4f77a4f27a4ee7a4e97a4e57a4e17a4,
        0xdd7a4d87a4d47a4d07a4cc7a4c87a4c47a4c07a4bc7a4b87a4b47a4b17a4ad7a,
        0x4a97a4a57a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837a4807,
        0xa47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45c7a459,
        0x7a4567a4547a4517a44e7a44c7a4497a4477a4457a4427a4407a43e7a43b7a43,
        0x97a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4257a4247a4227a4,
        0x207a41f7a41d7a41b7a41a7a4187a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 232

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
        checkHeight grid (reachTick 201 232) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 232 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 232 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P232
