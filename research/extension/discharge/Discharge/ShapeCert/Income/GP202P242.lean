import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847fa847e9847cd847a58477284735846ed8469c84641845dd8456f844f,
        0xa8447d843f88436c842db84243841a6841048405d83fb283f0483e5283d9d83c,
        0xe683c2c83b7183ab4839f58393683875837b5836f38363283570834ae833ed83,
        0x32c8326c831ac830ed8302e82f7182eb482df982d3e82c8582bcd82b1682a608,
        0x29ab828f88284682796826e6826388258c824e1824378238e822e7822428219d,
        0x820fa8205981fb981f1a81e7c81de081d4581cac81c1481b7d81ae781a53819b,
        0xf8192d8189d8180d8177f816f281666815dc81552814ca81443813bc81337812,
        0xb381231811af8112e810ae8102f80fb280f3580eb980e3f80dc580d4c80cd480,
        0xc5d80be780b7280afe80a8a80a18809a680935808c580856807e88077a8070d8,
        0x06a280636805cc80562804f9804918042a803c38035d802f8802938022f801cc,
        0x8016a80108800a6800467ffe67ff877ff287feca7fe6c7fe0f7fdb37fd587fcf,
        0xc7fca27fc487fbef7fb967fb3e7fae67fa8f7fa387f9e27f98c7f9377f8e37f8,
        0x8f7f83b7f7e87f7957f7437f6f27f6a17f6507f6007f5b07f5617f5127f4c47f,
        0x4767f4287f3db7f38e7f3427f2f67f2ab7f2607f2167f1cb7f1827f1387f0ef7,
        0xf0a77f05f7f0177efcf7ef887ef427eefb7eeb57ee707ee2a7ede67eda17ed5d,
        0x7ed197ecd67ec927ec507ec0d7ebcb7eb897eb487eb067eac67ea857ea457ea0,
        0x57e9c57e9867e9477e9087e8ca7e88c7e84e7e8107e7d37e7967e7597e71d7e6,
        0xe17e6a57e6697e62e7e5f37e5b87e57e7e5447e50a7e4d07e4967e45d7e4247e,
        0x3ec7e3b37e37b7e3437e30b7e2d47e29d7e2667e22f7e1f87e1c27e18c7e1567,
        0xe1207e0eb7e0b67e0817e04c7e0187dfe47dfaf7df7c7df487df157dee17deae,
        0x7de7c7de497de177dde47ddb27dd817dd4f7dd1e7dced7dcbc7dc8b7dc5a7dc2,
        0xa7dbfa7dbca7db9a7db6a7db3b7db0b7dadc7daad7da7f7da507da227d9f37d9,
        0xc57d9987d96a7d93c7d90f7d8e27d8b57d8887d85b7d82f7d8037d7d67d7aa7d,
        0x77e7d7537d7277d6fc7d6d17d6a67d67b7d6507d6257d5fb7d5d17d5a77d57d7,
        0xd5537d5297d5007d4d67d4ad7d4847d45b7d4327d40a7d3e17d3b97d3907d368,
        0x7d3407d3197d2f17d2c97d2a27d27b7d2547d22d7d2067d1df7d1b87d1927d16,
        0xc7d1457d11f7d0f97d0d47d0ae7d0887d0637d03e7d0187cff37cfce7cfaa7cf,
        0x857cf607cf3c7cf187cef37cecf7ceab7ce877ce647ce407ce1c7cdf97cdd67c,
        0xdb37cd907cd6d7cd4a7cd277cd047cce27ccc07cc9d7cc7b7cc597cc377cc157,
        0xcbf47cbd27cbb07cb8f7cb6e7cb4d7cb2b7cb0a7caea7cac97caa87ca887ca67,
        0x7ca477ca267ca067c9e67c9c67c9a67c9867c9677c9477c9287c9087c8e97c8c,
        0xa7c8ab7c88c7c86d7c84e7c82f7c8117c7f27c7d47c7b57c7977c7797c75b7c7,
        0x3d7c71f7c7017c6e37c6c67c6a87c68b7c66d7c6507c6337c6167c5f97c5dc7c,
        0x5bf7c5a27c5867c5697c54c7c5307c5147c4f77c4db7c4bf7c4a37c4877c46b7,
        0xc4507c4347c4187c3fd7c3e17c3c67c3ab7c3907c3747c3597c33e7c3247c309,
        0x7c2ee7c2d37c2b97c29e7c2847c26a7c24f7c2357c21b7c2017c1e77c1cd7c1b,
        0x37c19a7c1807c1667c14d7c1337c11a7c1017c0e87c0ce7c0b57c09c7c0837c0,
        0x6a7c0527c0397c0207c0087bfef7bfd77bfbe7bfa67bf8e7bf767bf5e7bf457b,
        0xf2e7bf167befe7bee67bece7beb77be9f7be887be707be597be427be2a7be137,
        0xbdfc7bde57bdce7bdb77bda07bd8a7bd737bd5c7bd467bd2f7bd197bd027bcec,
        0x7bcd67bcbf7bca97bc937bc7d7bc677bc517bc3b7bc267bc107bbfa7bbe57bbc,
        0xf7bbba7bba47bb8f7bb7a7bb647bb4f7bb3a7bb257bb107bafb7bae67bad27ba,
        0xbd7baa87ba937ba7f7ba6a7ba567ba417ba2d7ba197ba057b9f07b9dc7b9c87b,
        0x9b47b9a07b98c7b9787b9657b9517b93d7b92a7b9167b9037b8ef7b8dc7b8c87,
        0xb8b57b8a27b88f7b87b7b8687b8557b8427b82f7b81d7b80a7b7f77b7e47b7d2,
        0x7b7bf7b7ac7b79a7b7887b7757b7637b7517b73e7b72c7b71a7b7087b6f67b6e,
        0x47b6d27b6c07b6ae7b69c7b68b7b6797b6677b6567b6447b6337b6217b6107b5,
        0xff7b5ee7b5dc7b5cb7b5ba7b5a97b5987b5877b5767b5657b5547b5437b5337b,
        0x5227b5117b5017b4f07b4e07b4cf7b4bf7b4af7b49e7b48e7b47e7b46e7b45e7,
        0xb44e7b43d7b42e7b41e7b40e7b3fe7b3ee7b3de7b3cf7b3bf7b3af7b3a07b390,
        0x7b3817b3717b3627b3537b3447b3347b3257b3167b3077b2f87b2e97b2da7b2c,
        0xb7b2bc7b2ad7b29e7b2907b2817b2727b2647b2557b2477b2387b22a7b21b7b2,
        0x0d7b1ff7b1f17b1e27b1d47b1c67b1b87b1aa7b19c7b18e7b1807b1727b1647b,
        0x1577b1497b13b7b12e7b1207b1127b1057b0f77b0ea7b0dd7b0cf7b0c27b0b57,
        0xb0a87b09a7b08d7b0807b0737b0667b0597b04c7b03f7b0327b0267b0197b00c,
        0x7afff7aff37afe67afda7afcd7afc17afb47afa87af9c7af8f7af837af777af6,
        0xb7af5f7af527af467af3a7af2e7af227af177af0b7aeff7aef37aee77aedc7ae,
        0xd07aec47aeb97aead7aea27ae967ae8b7ae807ae747ae697ae5e7ae537ae477a,
        0xe3c7ae317ae267ae1b7ae107ae057adfa7adef7ade57adda7adcf7adc47adba7,
        0xadaf7ada57ad9a7ad907ad857ad7b7ad707ad667ad5c7ad517ad477ad3d7ad33,
        0x7ad297ad1f7ad157ad0b7ad017acf77aced7ace37acd97accf7acc67acbc7acb,
        0x27aca97ac9f7ac967ac8c7ac837ac797ac707ac677ac5d7ac547ac4b7ac427ac,
        0x397ac2f7ac267ac1d7ac147ac0b7ac037abfa7abf17abe87abdf7abd77abce7a,
        0xbc57abbd7abb47abab7aba37ab9b7ab927ab8a7ab817ab797ab717ab697ab607,
        0xab587ab507ab487ab407ab387ab307ab287ab207ab187ab117ab097ab017aaf9,
        0x7aaf27aaea7aae37aadb7aad37aacc7aac57aabd7aab67aaae7aaa77aaa07aa9,
        0x97aa927aa8a7aa837aa7c7aa757aa6e7aa677aa607aa5a7aa537aa4c7aa457aa,
        0x3f7aa387aa317aa2b7aa247aa1e7aa177aa117aa0a7aa047a9fd7a9f77a9f17a,
        0x9eb7a9e47a9de7a9d87a9d27a9cc7a9c67a9c07a9ba7a9b47a9af7a9a97a9a37,
        0xa99d7a9987a9927a98c7a9877a9817a97c7a9767a9717a96b7a9667a9617a95b,
        0x7a9567a9517a94c7a9477a9427a93d7a9387a9337a92e7a9297a9247a91f7a91,
        0xa7a9167a9117a90c7a9087a9037a8ff7a8fa7a8f67a8f17a8ed7a8e87a8e47a8,
        0xe07a8dc7a8d77a8d37a8cf7a8cb7a8c77a8c37a8bf7a8bb7a8b77a8b47a8b07a,
        0x8ac7a8a87a8a57a8a17a89d7a89a7a8967a8937a88f7a88c7a8897a8857a8827,
        0xa87f7a87b7a8787a8757a8727a86f7a86c7a8697a8667a8637a8607a85e7a85b,
        0x7a8587a8557a8537a8507a84e7a84b7a8497a8467a8447a8417a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847fd847f2847db847b98478b8475484711846c58466e8460f845a684534844b,
        0xb8443a843b2843238428e841f484154840b08400783f5a83eaa83df783d4183c,
        0x8883bce83b1283a5483995838d5838148375383692835d08350e8344d8338c83,
        0x2cb8320b8314c8308d82fcf82f1282e5682d9b82ce182c2882b7182aba82a058,
        0x29518289f827ed8273d8268f825e2825368248b823e28233a82294821ef8214b,
        0x820a98200881f6981ecb81e2e81d9281cf881c5f81bc881b3181a9c81a098197,
        0x6818e581855817c681738816ac81621815978150e81486813ff8137a812f5812,
        0x72811ef8116e810ee8106f80ff080f7380ef780e7c80e0180d8880d1080c9880,
        0xc2280bac80b3880ac480a51809df8096d808fd8088d8081f807b180744806d78,
        0x066c80601805978052e804c58045d803f6803908032a802c580261801fe8019b,
        0x80138800d780076800167ffb67ff577fef97fe9b7fe3e7fde17fd857fd2a7fcc,
        0xf7fc757fc1b7fbc27fb6a7fb127faba7fa637fa0d7f9b77f9627f90d7f8b97f8,
        0x657f8117f7bf7f76c7f71a7f6c97f6787f6287f5d87f5887f5397f4eb7f49c7f,
        0x44f7f4017f3b57f3687f31c7f2d17f2857f23b7f1f07f1a67f15d7f1147f0cb7,
        0xf0837f03b7eff37efac7ef657ef1e7eed87ee927ee4d7ee087edc37ed7f7ed3b,
        0x7ecf77ecb47ec717ec2e7ebec7ebaa7eb687eb277eae67eaa57ea657ea257e9e,
        0x57e9a67e9667e9277e8e97e8ab7e86d7e82f7e7f27e7b47e7787e73b7e6ff7e6,
        0xc37e6877e64c7e6117e5d67e59b7e5617e5277e4ed7e4b37e47a7e4417e4087e,
        0x3cf7e3977e35f7e3277e2ef7e2b87e2817e24a7e2137e1dd7e1a77e1717e13b7,
        0xe1067e0d07e09b7e0677e0327dffe7dfc97df967df627df2e7defb7dec87de95,
        0x7de627de307ddfe7ddcb7dd9a7dd687dd367dd057dcd47dca37dc727dc427dc1,
        0x27dbe27dbb27db827db527db237daf47dac57da967da677da397da0b7d9dc7d9,
        0xae7d9817d9537d9267d8f87d8cb7d89e7d8727d8457d8197d7ec7d7c07d7947d,
        0x7697d73d7d7127d6e67d6bb7d6907d6657d63b7d6107d5e67d5bc7d5927d5687,
        0xd53e7d5147d4eb7d4c27d4987d46f7d4477d41e7d3f57d3cd7d3a57d37c7d354,
        0x7d32d7d3057d2dd7d2b67d28e7d2677d2407d2197d1f27d1cc7d1a57d17f7d15,
        0x97d1327d10c7d0e77d0c17d09b7d0767d0507d02b7d0067cfe17cfbc7cf977cf,
        0x737cf4e7cf2a7cf057cee17cebd7ce997ce757ce527ce2e7ce0b7cde77cdc47c,
        0xda17cd7e7cd5b7cd387cd167ccf37ccd17ccae7cc8c7cc6a7cc487cc267cc047,
        0xcbe37cbc17cba07cb7e7cb5d7cb3c7cb1b7cafa7cad97cab87ca987ca777ca57,
        0x7ca377ca167c9f67c9d67c9b67c9967c9777c9577c9377c9187c8f97c8d97c8b,
        0xa7c89b7c87c7c85d7c83f7c8207c8017c7e37c7c47c7a67c7887c76a7c74c7c7,
        0x2e7c7107c6f27c6d57c6b77c6997c67c7c65f7c6417c6247c6077c5ea7c5cd7c,
        0x5b17c5947c5777c55b7c53e7c5227c5067c4e97c4cd7c4b17c4957c4797c45e7,
        0xc4427c4267c40b7c3ef7c3d47c3b87c39d7c3827c3677c34c7c3317c3167c2fb,
        0x7c2e17c2c67c2ac7c2917c2777c25c7c2427c2287c20e7c1f47c1da7c1c07c1a,
        0x67c18d7c1737c15a7c1407c1277c10d7c0f47c0db7c0c27c0a97c0907c0777c0,
        0x5e7c0457c02d7c0147bffb7bfe37bfcb7bfb27bf9a7bf827bf6a7bf527bf3a7b,
        0xf227bf0a7bef27beda7bec37beab7be937be7c7be657be4d7be367be1f7be087,
        0xbdf17bdda7bdc37bdac7bd957bd7e7bd687bd517bd3a7bd247bd0d7bcf77bce1,
        0x7bccb7bcb47bc9e7bc887bc727bc5c7bc467bc317bc1b7bc057bbf07bbda7bbc,
        0x57bbaf7bb9a7bb847bb6f7bb5a7bb457bb307bb1b7bb067baf17badc7bac77ba,
        0xb27ba9e7ba897ba757ba607ba4c7ba377ba237ba0f7b9fa7b9e67b9d27b9be7b,
        0x9aa7b9967b9827b96f7b95b7b9477b9337b9207b90c7b8f97b8e57b8d27b8bf7,
        0xb8ab7b8987b8857b8727b85f7b84c7b8397b8267b8137b8007b7ee7b7db7b7c8,
        0x7b7b67b7a37b7917b77e7b76c7b75a7b7477b7357b7237b7117b6ff7b6ed7b6d,
        0xb7b6c97b6b77b6a57b6947b6827b6707b65f7b64d7b63c7b62a7b6197b6077b5,
        0xf67b5e57b5d47b5c37b5b17b5a07b58f7b57e7b56e7b55d7b54c7b53b7b52a7b,
        0x51a7b5097b4f97b4e87b4d87b4c77b4b77b4a67b4967b4867b4767b4667b4567,
        0xb4457b4367b4267b4167b4067b3f67b3e67b3d77b3c77b3b77b3a87b3987b389,
        0x7b3797b36a7b35a7b34b7b33c7b32d7b31e7b30e7b2ff7b2f07b2e17b2d27b2c,
        0x37b2b57b2a67b2977b2887b27a7b26b7b25c7b24e7b23f7b2317b2237b2147b2,
        0x067b1f87b1e97b1db7b1cd7b1bf7b1b17b1a37b1957b1877b1797b16b7b15e7b,
        0x1507b1427b1347b1277b1197b10c7b0fe7b0f17b0e37b0d67b0c97b0bb7b0ae7,
        0xb0a17b0947b0877b07a7b06d7b0607b0537b0467b0397b02c7b01f7b0137b006,
        0x7aff97afed7afe07afd37afc77afbb7afae7afa27af957af897af7d7af717af6,
        0x57af587af4c7af407af347af287af1c7af117af057aef97aeed7aee27aed67ae,
        0xca7aebf7aeb37aea87ae9c7ae917ae857ae7a7ae6f7ae637ae587ae4d7ae427a,
        0xe377ae2c7ae217ae167ae0b7ae007adf57adea7addf7add47adca7adbf7adb47,
        0xadaa7ad9f7ad957ad8a7ad807ad757ad6b7ad617ad567ad4c7ad427ad387ad2e,
        0x7ad247ad1a7ad107ad067acfc7acf27ace87acde7acd47accb7acc17acb77aca,
        0xe7aca47ac9a7ac917ac877ac7e7ac757ac6b7ac627ac597ac4f7ac467ac3d7ac,
        0x347ac2b7ac227ac197ac107ac077abfe7abf57abec7abe47abdb7abd27abca7a,
        0xbc17abb87abb07aba77ab9f7ab967ab8e7ab867ab7d7ab757ab6d7ab647ab5c7,
        0xab547ab4c7ab447ab3c7ab347ab2c7ab247ab1c7ab147ab0d7ab057aafd7aaf6,
        0x7aaee7aae67aadf7aad77aad07aac87aac17aab97aab27aaab7aaa47aa9c7aa9,
        0x57aa8e7aa877aa807aa797aa727aa6b7aa647aa5d7aa567aa4f7aa497aa427aa,
        0x3b7aa357aa2e7aa277aa217aa1a7aa147aa0d7aa077aa017a9fa7a9f47a9ee7a,
        0x9e87a9e17a9db7a9d57a9cf7a9c97a9c37a9bd7a9b77a9b17a9ac7a9a67a9a07,
        0xa99a7a9957a98f7a9897a9847a97e7a9797a9737a96e7a9697a9637a95e7a959,
        0x7a9547a94e7a9497a9447a93f7a93a7a9357a9307a92b7a9267a9227a91d7a91,
        0x87a9137a90f7a90a7a9057a9017a8fc7a8f87a8f37a8ef7a8eb7a8e67a8e27a8,
        0xde7a8da7a8d57a8d17a8cd7a8c97a8c57a8c17a8bd7a8b97a8b57a8b27a8ae7a,
        0x8aa7a8a67a8a37a89f7a89c7a8987a8947a8917a88e7a88a7a8877a8847a8807,
        0xa87d7a87a7a8777a8747a8717a86d7a86b7a8687a8657a8627a85f7a85c7a859,
        0x7a8577a8547a8517a84f7a84c7a84a7a8477a8457a8437a8407a83e7a83c7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8257a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 242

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
        checkHeight grid (reachTick 202 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P242
