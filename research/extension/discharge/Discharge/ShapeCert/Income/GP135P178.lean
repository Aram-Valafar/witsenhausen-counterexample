import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P178

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000747fe747f7747ed747de747cb747b47479874779747557472e74703746d,
        0x4746a17466a7462f745f2745b07456c74524744d87448a74439743e47438d743,
        0x33742d67427774216741b17414b740e2740787400b73f9d73f2c73eba73e4773,
        0xdd173d5a73ce273c6873bed73b7273af473a76739f773977738f673874737f27,
        0x376f736eb73667735e27355d734d773451733cb73344732bd73236731af73128,
        0x730a07301972f9272f0a72e8372dfc72d7472ced72c6672be072b5972ad372a4,
        0xd729c772941728bc72837727b27272e726aa72626725a27251f7249d7241b723,
        0x997231872297722167219672116720977201871f9a71f1c71e9f71e2271da671,
        0xd2a71cae71c3371bb971b3f71ac571a4d719d47195c718e57186e717f7717817,
        0x170c7169771622715ae7153b714c871455713e371372713017129071220711b1,
        0x71142710d37106570ff770f8a70f1e70eb270e4670ddb70d7070d0670c9c70c3,
        0x370bca70b6270afa70a9270a2b709c57095f708f9708947082f707cb70767707,
        0x04706a17063e705dc7057b70519704b970458703f8703997033a702db7027d70,
        0x21f701c17016470107700ab7004f6fff46ff986ff3e6fee36fe896fe306fdd76,
        0xfd7e6fd256fccd6fc766fc1e6fbc76fb716fb1a6fac56fa6f6fa1a6f9c56f970,
        0x6f91c6f8c96f8756f8226f7cf6f77d6f72b6f6d96f6876f6366f5e66f5956f54,
        0x56f4f56f4a66f4566f4086f3b96f36b6f31d6f2cf6f2826f2356f1e86f19c6f1,
        0x4f6f1046f0b86f06d6f0226efd76ef8d6ef436eef96eeaf6ee666ee1d6edd46e,
        0xd8c6ed446ecfc6ecb46ec6d6ec266ebdf6eb986eb526eb0c6eac66ea816ea3b6,
        0xe9f66e9b16e96d6e9296e8e56e8a16e85d6e81a6e7d76e7946e7526e70f6e6cd,
        0x6e68b6e64a6e6086e5c76e5866e5466e5056e4c56e4856e4456e4066e3c66e38,
        0x76e3486e3096e2cb6e28d6e24f6e2116e1d36e1966e1596e11c6e0df6e0a26e0,
        0x666e02a6dfee6dfb26df766df3b6df006dec56de8a6de4f6de156dddb6dda16d,
        0xd676dd2d6dcf46dcbb6dc826dc496dc106dbd86db9f6db676db2f6daf86dac06,
        0xda896da516da1a6d9e36d9ad6d9766d9406d90a6d8d46d89e6d8686d8336d7fd,
        0x6d7c86d7936d75e6d72a6d6f56d6c16d68d6d6596d6256d5f16d5be6d58a6d55,
        0x76d5246d4f16d4be6d48c6d4596d4276d3f56d3c36d3916d3606d32e6d2fd6d2,
        0xcc6d29b6d26a6d2396d2086d1d86d1a86d1776d1476d1176d0e86d0b86d0896d,
        0x0596d02a6cffb6cfcc6cf9d6cf6f6cf406cf126cee46ceb66ce886ce5a6ce2c6,
        0xcdff6cdd16cda46cd776cd4a6cd1d6ccf06ccc46cc976cc6b6cc3f6cc136cbe7,
        0x6cbbb6cb8f6cb646cb386cb0d6cae26cab66ca8b6ca616ca366ca0b6c9e16c9b,
        0x66c98c6c9626c9386c90e6c8e46c8bb6c8916c8686c83f6c8156c7ec6c7c36c7,
        0x9b6c7726c7496c7216c6f86c6d06c6a86c6806c6586c6306c6096c5e16c5b96c,
        0x5926c56b6c5446c51d6c4f66c4cf6c4a86c4816c45b6c4356c40e6c3e86c3c26,
        0xc39c6c3766c3506c32b6c3056c2e06c2ba6c2956c2706c24b6c2266c2016c1dc,
        0x6c1b86c1936c16f6c14a6c1266c1026c0de6c0ba6c0966c0726c04f6c02b6c00,
        0x86bfe46bfc16bf9e6bf7b6bf586bf356bf126beef6becd6beaa6be886be656be,
        0x436be216bdff6bddd6bdbb6bd996bd786bd566bd346bd136bcf26bcd06bcaf6b,
        0xc8e6bc6d6bc4c6bc2c6bc0b6bbea6bbca6bba96bb896bb696bb486bb286bb086,
        0xbae86bac86baa96ba896ba696ba4a6ba2a6ba0b6b9ec6b9cd6b9ae6b98f6b970,
        0x6b9516b9326b9136b8f56b8d66b8b86b8996b87b6b85d6b83f6b8216b8036b7e,
        0x56b7c76b7aa6b78c6b76e6b7516b7346b7166b6f96b6dc6b6bf6b6a26b6856b6,
        0x686b64b6b62f6b6126b5f56b5d96b5bd6b5a06b5846b5686b54c6b5306b5146b,
        0x4f86b4dc6b4c06b4a56b4896b46e6b4526b4376b41c6b4016b3e56b3ca6b3af6,
        0xb3956b37a6b35f6b3446b32a6b30f6b2f56b2da6b2c06b2a66b28c6b2716b257,
        0x6b23d6b2246b20a6b1f06b1d66b1bd6b1a36b18a6b1706b1576b13e6b1246b10,
        0xb6b0f26b0d96b0c06b0a76b08f6b0766b05d6b0456b02c6b0146affb6afe36af,
        0xcb6afb36af9b6af836af6b6af536af3b6af236af0b6aef46aedc6aec56aead6a,
        0xe966ae7e6ae676ae506ae396ae226ae0b6adf46addd6adc66adaf6ad996ad826,
        0xad6c6ad556ad3f6ad286ad126acfc6ace66acd06acba6aca46ac8e6ac786ac62,
        0x6ac4c6ac376ac216ac0c6abf66abe16abcb6abb66aba16ab8c6ab776ab616ab4,
        0xd6ab386ab236ab0e6aaf96aae56aad06aabb6aaa76aa926aa7e6aa6a6aa566aa,
        0x416aa2d6aa196aa056a9f16a9dd6a9ca6a9b66a9a26a98e6a97b6a9676a9546a,
        0x9406a92d6a91a6a9076a8f36a8e06a8cd6a8ba6a8a76a8946a8826a86f6a85c6,
        0xa8496a8376a8246a8126a7ff6a7ed6a7db6a7c96a7b66a7a46a7926a7806a76e,
        0x6a75c6a74a6a7396a7276a7156a7046a6f26a6e16a6cf6a6be6a6ac6a69b6a68,
        0xa6a6796a6686a6576a6466a6356a6246a6136a6026a5f26a5e16a5d06a5c06a5,
        0xaf6a59f6a58f6a57e6a56e6a55e6a54e6a53e6a52d6a51e6a50e6a4fe6a4ee6a,
        0x4de6a4ce6a4bf6a4af6a4a06a4906a4816a4716a4626a4536a4446a4346a4256,
        0xa4166a4076a3f86a3ea6a3db6a3cc6a3bd6a3af6a3a06a3916a3836a3746a366,
        0x6a3586a3496a33b6a32d6a31f6a3116a3036a2f56a2e76a2d96a2cb6a2be6a2b,
        0x06a2a26a2956a2876a27a6a26c6a25f6a2526a2446a2376a22a6a21d6a2106a2,
        0x036a1f66a1e96a1dc6a1d06a1c36a1b66a1aa6a19d6a1916a1846a1786a16b6a,
        0x15f6a1536a1476a13b6a12f6a1226a1176a10b6a0ff6a0f36a0e76a0dc6a0d06,
        0xa0c46a0b96a0ad6a0a26a0966a08b6a0806a0756a0696a05e6a0536a0486a03d,
        0x6a0326a0286a01d6a0126a00769ffd69ff269fe869fdd69fd369fc869fbe69fb,
        0x469faa69fa069f9569f8b69f8169f7769f6e69f6469f5a69f5069f4769f3d69f,
        0x3369f2a69f2069f1769f0e69f0469efb69ef269ee969ee069ed769ece69ec569,
        0xebc69eb369eaa69ea269e9969e9069e8869e7f69e7769e6f69e6669e5e69e566,
        0x9e4e69e4669e3d69e3569e2e69e2669e1e69e1669e0e69e0769dff69df769df0,
        0x69de869de169dda69dd269dcb69dc469dbd69db669daf69da869da169d9a69d9,
        0x369d8c69d8669d7f69d7869d7269d6b69d6569d5f69d5869d5269d4c69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1c69d1769d1169d0b69d0669d0069cfb69,
        0xcf669cf069ceb69ce669ce169cdc69cd669cd269ccd69cc869cc369cbe69cb96,
        0x9cb569cb069cac69ca769ca369c9f69c9a69c9669c9269c8e69c8a69c8669c82,
        0x69c7e69c7a69c7669c7269c6f69c6b69c6869c6469c6169c5d69c5a69c5769c5,
        0x469c5069c4d69c4a69c4769c4469c4269c3f69c3c69c3969c3769c3469c3269c,
        0x2f69c2d69c2b69c2869c2669c2469c2269c2069c1e69c1c69c1a69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x747ff747fb747f2747e5747d4747bf747a674789747677474274718746eb746b,
        0xa746857464d74610745d17458e74548744fe744b1744617440e743b874360743,
        0x05742a774246741e37417e74117740ad7404173fd473f6473ef373e8073e0c73,
        0xd9673d1e73ca573c2b73baf73b3373ab573a36739b773936738b573833737b07,
        0x372c736a9736247359f7351a734947340d73387733007327a731f27316b730e4,
        0x7305d72fd572f4e72ec672e3f72db872d3172caa72c2372b9c72b1672a8f72a0,
        0x972984728fe72879727f472770726eb72667725e472561724de7245c723da723,
        0x58722d772256721d672156720d67205871fd971f5b71edd71e6071de471d6871,
        0xcec71c7171bf671b7c71b0271a8971a107199871920718a971832717bc717467,
        0x16d17165c715e871574715017148e7141c713aa71339712c871258711e871179,
        0x7110a7109c7102e70fc170f5470ee870e7c70e1070da570d3b70cd170c6770bf,
        0xe70b9670b2e70ac670a5f709f8709927092c708c770862707fd7079970735706,
        0xd2706707060d705ab7054a704e97048870428703c8703697030a702ac7024d70,
        0x1f07019270136700d97007d700216ffc66ff6b6ff116feb66fe5d6fe036fdaa6,
        0xfd526fcf96fca16fc4a6fbf36fb9c6fb456faef6fa9a6fa446f9ef6f99b6f946,
        0x6f8f26f89f6f84b6f7f86f7a66f7546f7026f6b06f65f6f60e6f5bd6f56d6f51,
        0xd6f4cd6f47e6f42f6f3e06f3926f3446f2f66f2a86f25b6f20e6f1c26f1756f1,
        0x296f0de6f0926f0476effc6efb26ef686ef1e6eed46ee8b6ee416edf96edb06e,
        0xd686ed206ecd86ec906ec496ec026ebbb6eb756eb2f6eae96eaa36ea5e6ea196,
        0xe9d46e98f6e94b6e9076e8c36e87f6e83c6e7f96e7b66e7736e7306e6ee6e6ac,
        0x6e66b6e6296e5e86e5a76e5666e5256e4e56e4a56e4656e4256e3e66e3a76e36,
        0x86e3296e2ea6e2ac6e26e6e2306e1f26e1b46e1776e13a6e0fd6e0c06e0846e0,
        0x486e00c6dfd06df946df596df1d6dee26dea76de6d6de326ddf86ddbe6dd846d,
        0xd4a6dd116dcd76dc9e6dc656dc2c6dbf46dbbb6db836db4b6db136dadc6daa46,
        0xda6d6da366d9ff6d9c86d9916d95b6d9256d8ef6d8b96d8836d84d6d8186d7e3,
        0x6d7ae6d7796d7446d70f6d6db6d6a76d6736d63f6d60b6d5d76d5a46d5716d53,
        0xe6d50b6d4d86d4a56d4736d4406d40e6d3dc6d3aa6d3786d3476d3156d2e46d2,
        0xb36d2826d2516d2216d1f06d1c06d18f6d15f6d12f6d1006d0d06d0a06d0716d,
        0x0426d0136cfe46cfb56cf866cf586cf296cefb6cecd6ce9f6ce716ce436ce166,
        0xcde86cdbb6cd8e6cd606cd346cd076ccda6ccae6cc816cc556cc296cbfd6cbd1,
        0x6cba56cb796cb4e6cb226caf76cacc6caa16ca766ca4b6ca216c9f66c9cc6c9a,
        0x16c9776c94d6c9236c8f96c8d06c8a66c87d6c8536c82a6c8016c7d86c7af6c7,
        0x866c75e6c7356c70d6c6e46c6bc6c6946c66c6c6446c61c6c5f56c5cd6c5a66c,
        0x57e6c5576c5306c5096c4e26c4bb6c4956c46e6c4486c4216c3fb6c3d56c3af6,
        0xc3896c3636c33e6c3186c2f26c2cd6c2a86c2836c25d6c2386c2136c1ef6c1ca,
        0x6c1a56c1816c15c6c1386c1146c0f06c0cc6c0a86c0846c0606c03d6c0196bff,
        0x66bfd36bfaf6bf8c6bf696bf466bf236bf016bede6bebb6be996be776be546be,
        0x326be106bdee6bdcc6bdaa6bd886bd676bd456bd246bd026bce16bcc06bc9f6b,
        0xc7e6bc5d6bc3c6bc1b6bbfa6bbda6bbb96bb996bb796bb586bb386bb186baf86,
        0xbad86bab96ba996ba796ba5a6ba3a6ba1b6b9fb6b9dc6b9bd6b99e6b97f6b960,
        0x6b9416b9236b9046b8e66b8c76b8a96b88a6b86c6b84e6b8306b8126b7f46b7d,
        0x66b7b86b79b6b77d6b7606b7426b7256b7086b6ea6b6cd6b6b06b6936b6766b6,
        0x5a6b63d6b6206b6046b5e76b5cb6b5ae6b5926b5766b55a6b53e6b5226b5066b,
        0x4ea6b4ce6b4b36b4976b47c6b4606b4456b4296b40e6b3f36b3d86b3bd6b3a26,
        0xb3876b36c6b3526b3376b31c6b3026b2e76b2cd6b2b36b2996b27e6b2646b24a,
        0x6b2306b2176b1fd6b1e36b1c96b1b06b1966b17d6b1646b14a6b1316b1186b0f,
        0xf6b0e66b0cd6b0b46b09b6b0826b06a6b0516b0386b0206b0086afef6afd76af,
        0xbf6afa76af8f6af776af5f6af476af2f6af176aeff6aee86aed06aeb96aea16a,
        0xe8a6ae736ae5c6ae446ae2d6ae166adff6ade86add26adbb6ada46ad8d6ad776,
        0xad606ad4a6ad346ad1d6ad076acf16acdb6acc56acaf6ac996ac836ac6d6ac57,
        0x6ac416ac2c6ac166ac016abeb6abd66abc16abab6ab966ab816ab6c6ab576ab4,
        0x26ab2d6ab186ab046aaef6aada6aac66aab16aa9d6aa886aa746aa606aa4b6aa,
        0x376aa236aa0f6a9fb6a9e76a9d36a9c06a9ac6a9986a9856a9716a95e6a94a6a,
        0x9376a9236a9106a8fd6a8ea6a8d76a8c46a8b16a89e6a88b6a8786a8656a8536,
        0xa8406a82e6a81b6a8096a7f66a7e46a7d26a7bf6a7ad6a79b6a7896a7776a765,
        0x6a7536a7426a7306a71e6a70c6a6fb6a6e96a6d86a6c66a6b56a6a46a6936a68,
        0x16a6706a65f6a64e6a63d6a62c6a61b6a60b6a5fa6a5e96a5d96a5c86a5b86a5,
        0xa76a5976a5866a5766a5666a5566a5466a5366a5256a5166a5066a4f66a4e66a,
        0x4d66a4c76a4b76a4a76a4986a4886a4796a46a6a45a6a44b6a43c6a42d6a41e6,
        0xa40f6a4006a3f16a3e26a3d36a3c56a3b66a3a76a3996a38a6a37c6a36d6a35f,
        0x6a3516a3426a3346a3266a3186a30a6a2fc6a2ee6a2e06a2d26a2c56a2b76a2a,
        0x96a29c6a28e6a2816a2736a2666a2586a24b6a23e6a2316a2246a2166a2096a1,
        0xfd6a1f06a1e36a1d66a1c96a1bd6a1b06a1a36a1976a18a6a17e6a1726a1656a,
        0x1596a14d6a1416a1356a1296a11d6a1116a1056a0f96a0ed6a0e16a0d66a0ca6,
        0xa0bf6a0b36a0a86a09c6a0916a0856a07a6a06f6a0646a0596a04e6a0436a038,
        0x6a02d6a0226a0176a00d6a00269ff769fed69fe269fd869fce69fc369fb969fa,
        0xf69fa569f9a69f9069f8669f7c69f7369f6969f5f69f5569f4b69f4269f3869f,
        0x2f69f2569f1c69f1269f0969f0069ef769eed69ee469edb69ed269ec969ec069,
        0xeb869eaf69ea669e9d69e9569e8c69e8469e7b69e7369e6a69e6269e5a69e526,
        0x9e4a69e4269e3969e3269e2a69e2269e1a69e1269e0a69e0369dfb69df469dec,
        0x69de569ddd69dd669dcf69dc869dc069db969db269dab69da469d9d69d9769d9,
        0x069d8969d8269d7c69d7569d6f69d6869d6269d5c69d5569d4f69d4969d4369d,
        0x3d69d3769d3169d2b69d2569d1f69d1969d1469d0e69d0969d0369cfe69cf869,
        0xcf369cee69ce869ce369cde69cd969cd469ccf69cca69cc569cc169cbc69cb76,
        0x9cb369cae69caa69ca569ca169c9c69c9869c9469c9069c8c69c8869c8469c80,
        0x69c7c69c7869c7469c7169c6d69c6969c6669c6269c5f69c5c69c5869c5569c5,
        0x269c4f69c4c69c4969c4669c4369c4069c3d69c3b69c3869c3669c3369c3169c,
        0x2e69c2c69c2a69c2769c2569c2369c2169c1f69c1d69c1b69c1969c1869c1669,
        0xc1469c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 178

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
        checkHeight grid (reachTick 135 178) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 178 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 178 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 178 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 178 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 178 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 178 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 178 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 178 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 178 :=
    (Slice.join 138687
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 178 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P178
