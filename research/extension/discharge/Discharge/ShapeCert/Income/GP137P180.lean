import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P180

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074ffe74ff774fec74fdc74fc874fb074f9474f7374f4e74f2574ef874ec,
        0x774e9274e5974e1c74ddc74d9874d5174d0674cb874c6774c1274bbb74b6074b,
        0x0374aa474a41749dc749747490b7489f74831747c17474f746db74665745ee74,
        0x575744fb74480744037438474305742857420374181740fe7407a73ff573f6f7,
        0x3ee973e6373ddc73d5473ccc73c4473bbb73b3273aa973a20739967390d73883,
        0x737fa73770736e67365d735d37354a734c173438733af733277329e732167318,
        0xe731077308072ff972f7272eec72e6672de172d5c72cd772c5372bcf72b4c72a,
        0xc972a47729c572943728c272841727c172742726c372644725c672548724cb72,
        0x44f723d272357722dc72261721e77216e720f57207c7200471f8d71f1671ea07,
        0x1e2a71db471d4071ccb71c5871be471b7171aff71a8e71a1c719ac7193b718cc,
        0x7185d717ee7178071712716a571638715cc71560714f57148b71420713b77134,
        0xd712e57127c71215711ad71146710e07107a7101470faf70f4b70ee770e8370e,
        0x2070dbd70d5b70cf970c9770c3670bd670b7570b1670ab670a57709f97099b70,
        0x93d708e07088370827707cb7076f70714706b97065f70605705ab70552704f97,
        0x04a070448703f07039970342702eb702957023f701ea7019470140700eb70097,
        0x700436fff06ff9d6ff4a6fef86fea56fe546fe026fdb16fd616fd106fcc06fc7,
        0x06fc216fbd26fb836fb356fae66fa996fa4b6f9fe6f9b16f9646f9186f8cc6f8,
        0x806f8356f7ea6f79f6f7546f70a6f6c06f6766f62d6f5e46f59b6f5536f50a6f,
        0x4c26f47b6f4336f3ec6f3a56f35e6f3186f2d26f28c6f2466f2016f1bc6f1776,
        0xf1336f0ee6f0aa6f0666f0236efdf6ef9c6ef5a6ef176eed56ee936ee516ee0f,
        0x6edce6ed8c6ed4c6ed0b6ecca6ec8a6ec4a6ec0a6ebcb6eb8b6eb4c6eb0d6eac,
        0xf6ea906ea526ea146e9d66e9996e95b6e91e6e8e16e8a46e8686e82c6e7ef6e7,
        0xb46e7786e73c6e7016e6c66e68b6e6506e6166e5db6e5a16e5676e52e6e4f46e,
        0x4bb6e4826e4496e4106e3d76e39f6e3676e32f6e2f76e2bf6e2886e2506e2196,
        0xe1e26e1ab6e1756e13e6e1086e0d26e09c6e0666e0316dffb6dfc66df916df5c,
        0x6df286def36debf6de8a6de566de236ddef6ddbb6dd886dd556dd226dcef6dcb,
        0xc6dc896dc576dc256dbf26dbc06db8f6db5d6db2b6dafa6dac96da986da676da,
        0x366da066d9d56d9a56d9756d9446d9156d8e56d8b56d8866d8576d8276d7f86d,
        0x7c96d79b6d76c6d73e6d70f6d6e16d6b36d6856d6576d62a6d5fc6d5cf6d5a26,
        0xd5746d5476d51b6d4ee6d4c16d4956d4696d43c6d4106d3e46d3b96d38d6d361,
        0x6d3366d30b6d2df6d2b46d2896d25f6d2346d2096d1df6d1b56d18a6d1606d13,
        0x66d10d6d0e36d0b96d0906d0666d03d6d0146cfeb6cfc26cf996cf716cf486cf,
        0x206cef76cecf6cea76ce7f6ce576ce2f6ce086cde06cdb96cd926cd6a6cd436c,
        0xd1c6ccf56cccf6cca86cc816cc5b6cc356cc0e6cbe86cbc26cb9c6cb776cb516,
        0xcb2b6cb066cae06cabb6ca966ca716ca4c6ca276ca026c9dd6c9b96c9946c970,
        0x6c94c6c9286c9036c8df6c8bc6c8986c8746c8506c82d6c80a6c7e66c7c36c7a,
        0x06c77d6c75a6c7376c7146c6f26c6cf6c6ad6c68b6c6686c6466c6246c6026c5,
        0xe06c5be6c59d6c57b6c5596c5386c5176c4f56c4d46c4b36c4926c4716c4506c,
        0x4306c40f6c3ef6c3ce6c3ae6c38d6c36d6c34d6c32d6c30d6c2ed6c2ce6c2ae6,
        0xc28e6c26f6c24f6c2306c2116c1f26c1d26c1b36c1946c1766c1576c1386c11a,
        0x6c0fb6c0dd6c0be6c0a06c0826c0646c0466c0286c00a6bfec6bfce6bfb16bf9,
        0x36bf766bf586bf3b6bf1e6bf016bee46bec76beaa6be8d6be706be536be376be,
        0x1a6bdfe6bde16bdc56bda96bd8d6bd716bd556bd396bd1d6bd016bce56bcca6b,
        0xcae6bc936bc776bc5c6bc416bc256bc0a6bbef6bbd46bbb96bb9f6bb846bb696,
        0xbb4f6bb346bb1a6baff6bae56bacb6bab16ba966ba7c6ba626ba496ba2f6ba15,
        0x6b9fb6b9e26b9c86b9af6b9956b97c6b9636b9496b9306b9176b8fe6b8e56b8c,
        0xd6b8b46b89b6b8826b86a6b8516b8396b8206b8086b7f06b7d86b7c06b7a86b7,
        0x906b7786b7606b7486b7306b7196b7016b6ea6b6d26b6bb6b6a46b68c6b6756b,
        0x65e6b6476b6306b6196b6026b5eb6b5d56b5be6b5a76b5916b57a6b5646b54e6,
        0xb5376b5216b50b6b4f56b4df6b4c96b4b36b49d6b4876b4716b45c6b4466b431,
        0x6b41b6b4066b3f06b3db6b3c66b3b16b39c6b3876b3726b35d6b3486b3336b31,
        0xe6b30a6b2f56b2e06b2cc6b2b86b2a36b28f6b27b6b2666b2526b23e6b22a6b2,
        0x166b2026b1ee6b1db6b1c76b1b36b1a06b18c6b1796b1656b1526b13f6b12b6b,
        0x1186b1056b0f26b0df6b0cc6b0b96b0a66b0936b0816b06e6b05c6b0496b0366,
        0xb0246b0126afff6afed6afdb6afc96afb76afa56af936af816af6f6af5d6af4b,
        0x6af3a6af286af166af056aef36aee26aed16aebf6aeae6ae9d6ae8c6ae7b6ae6,
        0xa6ae596ae486ae376ae266ae166ae056adf46ade46add36adc36adb26ada26ad,
        0x926ad816ad716ad616ad516ad416ad316ad216ad116ad026acf26ace26acd36a,
        0xcc36acb36aca46ac956ac856ac766ac676ac576ac486ac396ac2a6ac1b6ac0c6,
        0xabfd6abef6abe06abd16abc36abb46aba56ab976ab896ab7a6ab6c6ab5e6ab4f,
        0x6ab416ab336ab256ab176ab096aafb6aaed6aae06aad26aac46aab66aaa96aa9,
        0xb6aa8e6aa806aa736aa666aa596aa4b6aa3e6aa316aa246aa176aa0a6a9fd6a9,
        0xf06a9e46a9d76a9ca6a9be6a9b16a9a56a9986a98c6a97f6a9736a9676a95b6a,
        0x94f6a9426a9366a92a6a91f6a9136a9076a8fb6a8ef6a8e46a8d86a8cc6a8c16,
        0xa8b66a8aa6a89f6a8946a8886a87d6a8726a8676a85c6a8516a8466a83b6a830,
        0x6a8256a81b6a8106a8056a7fb6a7f06a7e66a7dc6a7d16a7c76a7bd6a7b36a7a,
        0x86a79e6a7946a78a6a7806a7776a76d6a7636a7596a7506a7466a73c6a7336a7,
        0x296a7206a7176a70d6a7046a6fb6a6f26a6e96a6e06a6d76a6ce6a6c56a6bc6a,
        0x6b46a6ab6a6a26a69a6a6916a6896a6806a6786a66f6a6676a65f6a6576a64f6,
        0xa6466a63e6a6376a62f6a6276a61f6a6176a6106a6086a6006a5f96a5f16a5ea,
        0x6a5e26a5db6a5d46a5cd6a5c66a5be6a5b76a5b06a5a96a5a36a59c6a5956a58,
        0xe6a5886a5816a57a6a5746a56d6a5676a5616a55a6a5546a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f36a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c16a4bc6a4b76,
        0xa4b36a4ae6a4aa6a4a56a4a16a49d6a4986a4946a4906a48c6a4886a4846a480,
        0x6a47c6a4786a4756a4716a46d6a46a6a4666a4636a4606a45c6a4596a4566a45,
        0x36a44f6a44c6a4496a4466a4446a4416a43e6a43b6a4396a4366a4346a4316a4,
        0x2f6a42c6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4106a40f6a40e6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74fff74ffa74ff274fe474fd274fbc74fa274f8374f6174f3a74f0f74ee074ea,
        0xd74e7674e3b74dfc74dba74d7574d2b74cdf74c8f74c3c74be774b8e74b3274a,
        0xd374a7274a0e749a87493f748d574868747f97478874715746a07462a745b274,
        0x538744bd74441743c374345742c574244741c27413f740bb7403773fb273f2c7,
        0x3ea673e1f73d9873d1073c8873bff73b7673aed73a64739db73951738c87383e,
        0x737b57372b736a1736187358e735057347c733f37336b732e27325a731d27314,
        0xa730c37303c72fb572f2f72ea972e2372d9e72d1972c9572c1172b8d72b0a72a,
        0x8872a057298472902728827280172781727027268372605725877250a7248d72,
        0x41072394723197229e72224721aa72131720b87204071fc871f5171edb71e647,
        0x1def71d7a71d0571c9171c1e71bab71b3871ac671a55719e4719737190371894,
        0x71825717b771749716db7166f71602715967152b714c071455713eb713827131,
        0x9712b071248711e17117a71113710ad7104770fe270f7d70f1970eb570e5170d,
        0xee70d8c70d2970cc870c6770c0670ba570b4570ae670a8770a28709ca7096c70,
        0x90e708b170855707f97079d70741706e67068c70631705d87057e70525704cc7,
        0x04747041c703c57036d70316702c07026a70214701bf7016a70115700c17006d,
        0x700196ffc66ff736ff216fece6fe7d6fe2b6fdda6fd896fd386fce86fc986fc4,
        0x96fbf96fbaa6fb5c6fb0d6fabf6fa726fa246f9d76f98b6f93e6f8f26f8a66f8,
        0x5a6f80f6f7c46f77a6f72f6f6e56f69b6f6526f6086f5bf6f5776f52e6f4e66f,
        0x49e6f4576f40f6f3c86f3826f33b6f2f56f2af6f2696f2246f1de6f19a6f1556,
        0xf1106f0cc6f0886f0456f0016efbe6ef7b6ef386eef66eeb46ee726ee306edee,
        0x6edad6ed6c6ed2b6eceb6ecaa6ec6a6ec2a6ebeb6ebab6eb6c6eb2d6eaee6eab,
        0x06ea716ea336e9f56e9b76e97a6e93d6e9006e8c36e8866e84a6e80d6e7d16e7,
        0x966e75a6e71f6e6e36e6a86e66e6e6336e5f96e5be6e5846e54a6e5116e4d76e,
        0x49e6e4656e42c6e3f46e3bb6e3836e34b6e3136e2db6e2a36e26c6e2356e1fe6,
        0xe1c76e1906e15a6e1236e0ed6e0b76e0816e04c6e0166dfe16dfac6df776df42,
        0x6df0d6ded96dea56de706de3c6de096ddd56dda26dd6e6dd3b6dd086dcd56dca,
        0x36dc706dc3e6dc0b6dbd96dba86db766db446db136dae16dab06da7f6da4e6da,
        0x1e6d9ed6d9bd6d98d6d95c6d92d6d8fd6d8cd6d89e6d86e6d83f6d8106d7e16d,
        0x7b26d7836d7556d7266d6f86d6ca6d69c6d66e6d6406d6136d5e56d5b86d58b6,
        0xd55e6d5316d5046d4d86d4ab6d47f6d4526d4266d3fa6d3ce6d3a36d3776d34c,
        0x6d3206d2f56d2ca6d29f6d2746d2496d21f6d1f46d1ca6d19f6d1756d14b6d12,
        0x16d0f86d0ce6d0a46d07b6d0526d0296cfff6cfd76cfae6cf856cf5c6cf346cf,
        0x0b6cee36cebb6ce936ce6b6ce436ce1c6cdf46cdcd6cda56cd7e6cd576cd306c,
        0xd096cce26ccbb6cc956cc6e6cc486cc216cbfb6cbd56cbaf6cb896cb646cb3e6,
        0xcb186caf36cace6caa86ca836ca5e6ca396ca146c9f06c9cb6c9a76c9826c95e,
        0x6c93a6c9156c8f16c8cd6c8aa6c8866c8626c83f6c81b6c7f86c7d56c7b26c78,
        0xe6c76b6c7496c7266c7036c6e16c6be6c69c6c6796c6576c6356c6136c5f16c5,
        0xcf6c5ad6c58c6c56a6c5496c5276c5066c4e56c4c46c4a36c4826c4616c4406c,
        0x41f6c3ff6c3de6c3be6c39e6c37d6c35d6c33d6c31d6c2fd6c2dd6c2be6c29e6,
        0xc27e6c25f6c2406c2206c2016c1e26c1c36c1a46c1856c1666c1486c1296c10a,
        0x6c0ec6c0cd6c0af6c0916c0736c0556c0376c0196bffb6bfdd6bfc06bfa26bf8,
        0x46bf676bf4a6bf2c6bf0f6bef26bed56beb86be9b6be7e6be626be456be286be,
        0x0c6bdf06bdd36bdb76bd9b6bd7f6bd636bd476bd2b6bd0f6bcf36bcd86bcbc6b,
        0xca06bc856bc6a6bc4e6bc336bc186bbfd6bbe26bbc76bbac6bb916bb776bb5c6,
        0xbb416bb276bb0c6baf26bad86babe6baa36ba896ba6f6ba556ba3c6ba226ba08,
        0x6b9ee6b9d56b9bb6b9a26b9896b96f6b9566b93d6b9246b90b6b8f26b8d96b8c,
        0x06b8a76b88f6b8766b85e6b8456b82d6b8146b7fc6b7e46b7cc6b7b46b79c6b7,
        0x846b76c6b7546b73c6b7256b70d6b6f56b6de6b6c76b6af6b6986b6816b66a6b,
        0x6526b63b6b6246b60e6b5f76b5e06b5c96b5b36b59c6b5866b56f6b5596b5426,
        0xb52c6b5166b5006b4ea6b4d46b4be6b4a86b4926b47c6b4676b4516b43b6b426,
        0x6b4106b3fb6b3e66b3d16b3bb6b3a66b3916b37c6b3676b3526b33d6b3296b31,
        0x46b2ff6b2eb6b2d66b2c26b2ad6b2996b2856b2706b25c6b2486b2346b2206b2,
        0x0c6b1f86b1e56b1d16b1bd6b1aa6b1966b1826b16f6b15c6b1486b1356b1226b,
        0x10f6b0fb6b0e86b0d56b0c36b0b06b09d6b08a6b0776b0656b0526b0406b02d6,
        0xb01b6b0086aff66afe46afd26afc06afae6af9c6af8a6af786af666af546af42,
        0x6af316af1f6af0e6aefc6aeeb6aed96aec86aeb76aea66ae946ae836ae726ae6,
        0x16ae506ae3f6ae2f6ae1e6ae0d6adfd6adec6addb6adcb6adbb6adaa6ad9a6ad,
        0x8a6ad796ad696ad596ad496ad396ad296ad196ad096acfa6acea6acda6accb6a,
        0xcbb6acac6ac9c6ac8d6ac7e6ac6e6ac5f6ac506ac416ac326ac236ac146ac056,
        0xabf66abe76abd96abca6abbb6abad6ab9e6ab906ab816ab736ab656ab566ab48,
        0x6ab3a6ab2c6ab1e6ab106ab026aaf46aae66aad96aacb6aabd6aab06aaa26aa9,
        0x56aa876aa7a6aa6c6aa5f6aa526aa456aa386aa2b6aa1e6aa116aa046a9f76a9,
        0xea6a9dd6a9d16a9c46a9b76a9ab6a99e6a9926a9866a9796a96d6a9616a9556a,
        0x9486a93c6a9306a9246a9196a90d6a9016a8f56a8e96a8de6a8d26a8c76a8bb6,
        0xa8b06a8a46a8996a88e6a8836a8786a86c6a8616a8566a84b6a8406a8366a82b,
        0x6a8206a8156a80b6a8006a7f66a7eb6a7e16a7d66a7cc6a7c26a7b86a7ad6a7a,
        0x36a7996a78f6a7856a77b6a7726a7686a75e6a7546a74b6a7416a7386a72e6a7,
        0x256a71b6a7126a7096a7006a6f66a6ed6a6e46a6db6a6d26a6ca6a6c16a6b86a,
        0x6af6a6a66a69e6a6956a68d6a6846a67c6a6746a66b6a6636a65b6a6536a64b6,
        0xa6426a63a6a6336a62b6a6236a61b6a6136a60c6a6046a5fd6a5f56a5ee6a5e6,
        0x6a5df6a5d86a5d06a5c96a5c26a5bb6a5b46a5ad6a5a66a59f6a5986a5926a58,
        0xb6a5846a57e6a5776a5716a56a6a5646a55e6a5576a5516a54b6a5456a53f6a5,
        0x396a5336a52d6a5276a5216a51c6a5166a5106a50b6a5056a5006a4fb6a4f56a,
        0x4f06a4eb6a4e66a4e06a4db6a4d66a4d16a4cd6a4c86a4c36a4be6a4ba6a4b56,
        0xa4b06a4ac6a4a76a4a36a49f6a49a6a4966a4926a48e6a48a6a4866a4826a47e,
        0x6a47a6a4776a4736a46f6a46c6a4686a4656a4616a45e6a45b6a4576a4546a45,
        0x16a44e6a44b6a4486a4456a4426a43f6a43d6a43a6a4376a4356a4326a4306a4,
        0x2e6a42b6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4176a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4086a4076a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 180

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
        checkHeight grid (reachTick 137 180) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 180 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 137 180 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 180 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 180 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 137 180 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 180 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 180 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 180 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 180 :=
    (Slice.join 140735
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 180 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 180 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P180
