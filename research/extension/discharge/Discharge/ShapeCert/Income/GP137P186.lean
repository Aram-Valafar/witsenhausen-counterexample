import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fc767ee767d8767b9767917676276729766e9766a176650765f97659,
        0xa76534764c776454763db7635b762d77624c761bd761297609175ff475f5375e,
        0xaf75e0875d5d75caf75bff75b4c75a97759e0759277586e757b1756f57563775,
        0x577754b8753f77533675275751b4750f27503074f6e74eac74deb74d2974c687,
        0x4ba874ae874a2874969748ab747ed7473074674745b8744fe744447438b742d3,
        0x7421c74165740b073ffc73f4873e9673de573d3573c8573bd773b2a73a7d739d,
        0x2739287387f737d7737307368a735e5735417349e733fc7335b732bb7321d731,
        0x7f730e27304672fab72f1172e7972de172d4a72cb472c1f72b8b72af872a6672,
        0x9d472944728b572826727987270c72680725f57256b724e172459723d17234b7,
        0x22c572240721bc72138720b57203471fb271f3271eb371e3471db671d3971cbc,
        0x71c4071bc571b4b71ad171a58719e071969718f27187b71806717917171d716a,
        0xa71637715c471553714e271472714027139371324712b671249711dc71170711,
        0x057109a7102f70fc670f5c70ef470e8c70e2470dbd70d5670cf070c8b70c2670,
        0xbc170b5d70afa70a9770a35709d37097170910708b070850707f070791707337,
        0x06d5706777061a705bd7056170505704a97044e703f47039a70340702e67028e,
        0x70235701dd701857012e700d7700817002b6ffd56ff806ff2b6fed66fe826fe2,
        0xe6fddb6fd886fd356fce36fc916fc3f6fbee6fb9d6fb4d6fafd6faad6fa5d6fa,
        0x0e6f9bf6f9716f9236f8d56f8876f83a6f7ed6f7a16f7556f7096f6bd6f6726f,
        0x6276f5dc6f5926f5486f4fe6f4b56f46c6f4236f3da6f3926f34a6f3036f2bb6,
        0xf2746f22d6f1e76f1a06f15a6f1156f0cf6f08a6f0456f0006efbc6ef786ef34,
        0x6eef06eead6ee6a6ee276ede46eda26ed606ed1e6ecdc6ec9b6ec5a6ec196ebd,
        0x86eb986eb586eb186ead86ea996ea5a6ea1b6e9dc6e99d6e95f6e9216e8e36e8,
        0xa56e8686e82b6e7ee6e7b16e7746e7386e6fc6e6c06e6846e6496e60d6e5d26e,
        0x5976e55d6e5226e4e86e4ae6e4746e43a6e4016e3c86e38e6e3566e31d6e2e46,
        0xe2ac6e2746e23c6e2046e1cd6e1956e15e6e1276e0f06e0ba6e0836e04d6e017,
        0x6dfe16dfab6df756df406df0b6ded66dea16de6c6de386de036ddcf6dd9b6dd6,
        0x76dd336dd006dccd6dc996dc666dc336dc016dbce6db9c6db6a6db376db066da,
        0xd46daa26da716da3f6da0e6d9dd6d9ac6d97c6d94b6d91b6d8eb6d8bb6d88b6d,
        0x85b6d82b6d7fc6d7cc6d79d6d76e6d73f6d7106d6e26d6b36d6856d6576d6296,
        0xd5fb6d5cd6d59f6d5726d5446d5176d4ea6d4bd6d4906d4636d4376d40a6d3de,
        0x6d3b26d3866d35a6d32e6d3036d2d76d2ac6d2806d2556d22a6d1ff6d1d56d1a,
        0xa6d17f6d1556d12b6d1016d0d76d0ad6d0836d0596d0306d0066cfdd6cfb46cf,
        0x8b6cf626cf396cf106cee86cebf6ce976ce6f6ce466ce1e6cdf76cdcf6cda76c,
        0xd806cd586cd316cd0a6cce26ccbb6cc956cc6e6cc476cc216cbfa6cbd46cbad6,
        0xcb876cb616cb3b6cb166caf06caca6caa56ca7f6ca5a6ca356ca106c9eb6c9c6,
        0x6c9a16c97d6c9586c9346c90f6c8eb6c8c76c8a36c87f6c85b6c8376c8136c7f,
        0x06c7cc6c7a96c7866c7636c7406c71d6c6fa6c6d76c6b46c6926c66f6c64d6c6,
        0x2a6c6086c5e66c5c46c5a26c5806c55e6c53d6c51b6c4fa6c4d86c4b76c4966c,
        0x4756c4546c4336c4126c3f16c3d16c3b06c38f6c36f6c34f6c32f6c30e6c2ee6,
        0xc2ce6c2af6c28f6c26f6c24f6c2306c2106c1f16c1d26c1b36c1946c1756c156,
        0x6c1376c1186c0f96c0db6c0bc6c09e6c07f6c0616c0436c0256c0076bfe96bfc,
        0xb6bfad6bf8f6bf726bf546bf376bf196befc6bedf6bec26bea56be886be6b6be,
        0x4e6be316be156bdf86bddb6bdbf6bda36bd866bd6a6bd4e6bd326bd166bcfa6b,
        0xcde6bcc36bca76bc8b6bc706bc546bc396bc1e6bc026bbe76bbcc6bbb16bb966,
        0xbb7b6bb616bb466bb2b6bb116baf66badc6bac16baa76ba8d6ba736ba596ba3f,
        0x6ba256ba0b6b9f16b9d76b9be6b9a46b98b6b9716b9586b93f6b9256b90c6b8f,
        0x36b8da6b8c16b8a86b8906b8776b85e6b8466b82d6b8156b7fc6b7e46b7cc6b7,
        0xb36b79b6b7836b76b6b7536b73b6b7246b70c6b6f46b6dd6b6c56b6ae6b6966b,
        0x67f6b6686b6516b63a6b6226b60b6b5f56b5de6b5c76b5b06b5996b5836b56c6,
        0xb5566b53f6b5296b5136b4fd6b4e66b4d06b4ba6b4a46b48e6b4796b4636b44d,
        0x6b4376b4226b40c6b3f76b3e16b3cc6b3b76b3a26b38d6b3776b3626b34d6b33,
        0x96b3246b30f6b2fa6b2e66b2d16b2bc6b2a86b2946b27f6b26b6b2576b2426b2,
        0x2e6b21a6b2066b1f26b1df6b1cb6b1b76b1a36b1906b17c6b1696b1556b1426b,
        0x12e6b11b6b1086b0f56b0e26b0cf6b0bc6b0a96b0966b0836b0706b05e6b04b6,
        0xb0386b0266b0136b0016afef6afdc6afca6afb86afa66af946af826af706af5e,
        0x6af4c6af3a6af296af176af066aef46aee36aed16aec06aeae6ae9d6ae8c6ae7,
        0xb6ae6a6ae596ae486ae376ae266ae156ae056adf46ade36add36adc26adb26ad,
        0xa16ad916ad816ad706ad606ad506ad406ad306ad206ad106ad006acf16ace16a,
        0xcd16acc16acb26aca26ac936ac846ac746ac656ac566ac466ac376ac286ac196,
        0xac0a6abfb6abec6abde6abcf6abc06abb26aba36ab946ab866ab786ab696ab5b,
        0x6ab4d6ab3e6ab306ab226ab146ab066aaf86aaea6aadd6aacf6aac16aab36aaa,
        0x66aa986aa8b6aa7d6aa706aa636aa556aa486aa3b6aa2e6aa216aa146aa076a9,
        0xfa6a9ed6a9e06a9d36a9c76a9ba6a9ad6a9a16a9946a9886a97c6a96f6a9636a,
        0x9576a94b6a93e6a9326a9266a91a6a90f6a9036a8f76a8eb6a8e06a8d46a8c86,
        0xa8bd6a8b16a8a66a89b6a88f6a8846a8796a86e6a8636a8576a84c6a8426a837,
        0x6a82c6a8216a8166a80c6a8016a7f66a7ec6a7e16a7d76a7cd6a7c26a7b86a7a,
        0xe6a7a46a79a6a7906a7866a77c6a7726a7686a75e6a7556a74b6a7416a7386a7,
        0x2e6a7256a71b6a7126a7096a7006a6f66a6ed6a6e46a6db6a6d26a6c96a6c06a,
        0x6b86a6af6a6a66a69d6a6956a68c6a6846a67b6a6736a66b6a6626a65a6a6526,
        0xa64a6a6426a63a6a6326a62a6a6226a61a6a6136a60b6a6036a5fc6a5f46a5ed,
        0x6a5e56a5de6a5d76a5cf6a5c86a5c16a5ba6a5b36a5ac6a5a56a59e6a5976a59,
        0x16a58a6a5836a57d6a5766a5706a5696a5636a55c6a5566a5506a54a6a5446a5,
        0x3e6a5386a5326a52c6a5266a5206a51a6a5156a50f6a50a6a5046a4ff6a4f96a,
        0x4f46a4ef6a4e96a4e46a4df6a4da6a4d56a4d06a4cb6a4c66a4c26a4bd6a4b86,
        0xa4b46a4af6a4ab6a4a66a4a26a49d6a4996a4956a4916a48d6a4896a4856a481,
        0x6a47d6a4796a4756a4726a46e6a46a6a4676a4636a4606a45d6a4596a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43e6a43c6a4396a4366a4346a4316a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fe767f5767e3767c9767a57677a7674676709766c57667876624765c97656,
        0x7764fe7648d764177639b76319762917620476172760dc7604275fa375f0175e,
        0x5b75db275d0675c5675ba575af175a3b75983758ca7580f7575275695755d775,
        0x5177545775396752d575214751527509074fce74f0c74e4b74d8974cc874c077,
        0x4b4774a87749c8749097484b7478e746d1746157455a744a0743e77432e74277,
        0x741c07410a7405673fa273eef73e3d73d8c73cdc73c2e73b8073ad373a287397,
        0xd738d37382b73783736dd7363773593734ef7344d733ab7330b7326c731cd731,
        0x307309472ff872f5e72ec572e2c72d9572cff72c6972bd572b4172aae72a1d72,
        0x98c728fc7286d727df72752726c57263a725b0725267249d724157238e723087,
        0x2282721fd7217a720f77207471ff371f7271ef271e7371df571d7771cfa71c7e,
        0x71c0371b8871b0e71a9571a1c719a47192d718b671841717cb71757716e37167,
        0x0715fd7158b7151a714aa7143a713ca7135b712ed7128071213711a67113a710,
        0xcf7106470ffa70f9170f2870ebf70e5870df070d8970d2370cbd70c5870bf370,
        0xb8f70b2c70ac870a6670a04709a270941708e07088070820707c170762707047,
        0x06a670648705eb7058f70533704d77047c70421703c77036d70313702ba70261,
        0x70209701b17015a70103700ac70056700006ffaa6ff556ff006feac6fe586fe0,
        0x56fdb16fd5f6fd0c6fcba6fc686fc176fbc66fb756fb256fad56fa856fa366f9,
        0xe76f9986f94a6f8fc6f8ae6f8616f8146f7c76f77b6f72f6f6e36f6986f64d6f,
        0x6026f5b76f56d6f5236f4da6f4906f4476f3ff6f3b66f36e6f3266f2df6f2976,
        0xf2506f20a6f1c36f17d6f1376f0f26f0ac6f0676f0236efde6ef9a6ef566ef12,
        0x6eecf6ee8b6ee486ee066edc36ed816ed3f6ecfd6ecbc6ec7a6ec396ebf96ebb,
        0x86eb786eb386eaf86eab86ea796ea3a6e9fb6e9bc6e97e6e9406e9026e8c46e8,
        0x876e8496e80c6e7cf6e7936e7566e71a6e6de6e6a26e6666e62b6e5f06e5b56e,
        0x57a6e53f6e5056e4cb6e4916e4576e41e6e3e46e3ab6e3726e3396e3016e2c86,
        0xe2906e2586e2206e1e86e1b16e17a6e1426e10c6e0d56e09e6e0686e0326dffc,
        0x6dfc66df906df5b6df256def06debb6de866de526de1d6dde96ddb56dd816dd4,
        0xd6dd1a6dce66dcb36dc806dc4d6dc1a6dbe76dbb56db836db506db1e6daed6da,
        0xbb6da896da586da276d9f66d9c56d9946d9636d9336d9036d8d36d8a36d8736d,
        0x8436d8136d7e46d7b56d7866d7576d7286d6f96d6ca6d69c6d66e6d6406d6126,
        0xd5e46d5b66d5886d55b6d52e6d5016d4d36d4a76d47a6d44d6d4216d3f46d3c8,
        0x6d39c6d3706d3446d3186d2ed6d2c16d2966d26b6d2406d2156d1ea6d1bf6d19,
        0x56d16a6d1406d1166d0ec6d0c26d0986d06e6d0446d01b6cff26cfc86cf9f6cf,
        0x766cf4d6cf256cefc6ced36ceab6ce836ce5b6ce326ce0a6cde36cdbb6cd936c,
        0xd6c6cd446cd1d6ccf66cccf6cca86cc816cc5a6cc346cc0d6cbe76cbc16cb9a6,
        0xcb746cb4e6cb286cb036cadd6cab86ca926ca6d6ca486ca226c9fd6c9d86c9b4,
        0x6c98f6c96a6c9466c9216c8fd6c8d96c8b56c8916c86d6c8496c8256c8026c7d,
        0xe6c7bb6c7976c7746c7516c72e6c70b6c6e86c6c66c6a36c6806c65e6c63c6c6,
        0x196c5f76c5d56c5b36c5916c56f6c54e6c52c6c50a6c4e96c4c86c4a66c4856c,
        0x4646c4436c4226c4026c3e16c3c06c3a06c37f6c35f6c33f6c31e6c2fe6c2de6,
        0xc2be6c29f6c27f6c25f6c2406c2206c2016c1e16c1c26c1a36c1846c1656c146,
        0x6c1276c1096c0ea6c0cb6c0ad6c08f6c0706c0526c0346c0166bff86bfda6bfb,
        0xc6bf9e6bf816bf636bf466bf286bf0b6beee6bed06beb36be966be796be5c6be,
        0x406be236be066bdea6bdcd6bdb16bd946bd786bd5c6bd406bd246bd086bcec6b,
        0xcd06bcb56bc996bc7d6bc626bc476bc2b6bc106bbf56bbda6bbbf6bba46bb896,
        0xbb6e6bb536bb386bb1e6bb036bae96bace6bab46ba9a6ba806ba666ba4c6ba32,
        0x6ba186b9fe6b9e46b9cb6b9b16b9976b97e6b9656b94b6b9326b9196b9006b8e,
        0x76b8ce6b8b56b89c6b8836b86a6b8526b8396b8216b8086b7f06b7d86b7c06b7,
        0xa76b78f6b7776b75f6b7476b7306b7186b7006b6e96b6d16b6ba6b6a26b68b6b,
        0x6736b65c6b6456b62e6b6176b6006b5e96b5d26b5bb6b5a56b58e6b5786b5616,
        0xb54b6b5346b51e6b5086b4f26b4db6b4c56b4af6b4996b4846b46e6b4586b442,
        0x6b42d6b4176b4026b3ec6b3d76b3c26b3ac6b3976b3826b36d6b3586b3436b32,
        0xe6b3196b3056b2f06b2db6b2c76b2b26b29e6b2896b2756b2616b24d6b2386b2,
        0x246b2106b1fc6b1e86b1d56b1c16b1ad6b1996b1866b1726b15f6b14b6b1386b,
        0x1256b1116b0fe6b0eb6b0d86b0c56b0b26b09f6b08c6b07a6b0676b0546b0426,
        0xb02f6b01d6b00a6aff86afe66afd36afc16afaf6af9d6af8b6af796af676af55,
        0x6af436af326af206af0e6aefd6aeeb6aeda6aec86aeb76aea66ae956ae836ae7,
        0x26ae616ae506ae3f6ae2e6ae1e6ae0d6adfc6adec6addb6adca6adba6ada96ad,
        0x996ad896ad796ad686ad586ad486ad386ad286ad186ad086acf86ace96acd96a,
        0xcc96acba6acaa6ac9b6ac8b6ac7c6ac6d6ac5d6ac4e6ac3f6ac306ac216ac126,
        0xac036abf46abe56abd66abc86abb96abaa6ab9c6ab8d6ab7f6ab706ab626ab54,
        0x6ab466ab376ab296ab1b6ab0d6aaff6aaf16aae36aad66aac86aaba6aaad6aa9,
        0xf6aa916aa846aa776aa696aa5c6aa4f6aa416aa346aa276aa1a6aa0d6aa006a9,
        0xf36a9e66a9da6a9cd6a9c06a9b46a9a76a99b6a98e6a9826a9756a9696a95d6a,
        0x9516a9456a9386a92c6a9206a9156a9096a8fd6a8f16a8e56a8da6a8ce6a8c36,
        0xa8b76a8ac6a8a06a8956a88a6a87e6a8736a8686a85d6a8526a8476a83c6a831,
        0x6a8266a81c6a8116a8066a7fc6a7f16a7e76a7dc6a7d26a7c86a7bd6a7b36a7a,
        0x96a79f6a7956a78b6a7816a7776a76d6a7636a7596a7506a7466a73d6a7336a7,
        0x2a6a7206a7176a70d6a7046a6fb6a6f26a6e96a6e06a6d76a6ce6a6c56a6bc6a,
        0x6b36a6aa6a6a26a6996a6916a6886a6806a6776a66f6a6676a65e6a6566a64e6,
        0xa6466a63e6a6366a62e6a6266a61e6a6166a60f6a6076a6006a5f86a5f06a5e9,
        0x6a5e26a5da6a5d36a5cc6a5c56a5be6a5b66a5af6a5a86a5a26a59b6a5946a58,
        0xd6a5876a5806a5796a5736a56c6a5666a5606a5596a5536a54d6a5476a5416a5,
        0x3b6a5356a52f6a5296a5236a51d6a5186a5126a50c6a5076a5016a4fc6a4f76a,
        0x4f16a4ec6a4e76a4e26a4dd6a4d86a4d36a4ce6a4c96a4c46a4bf6a4bb6a4b66,
        0xa4b16a4ad6a4a86a4a46a4a06a49b6a4976a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4776a4746a4706a46c6a4696a4656a4626a45e6a45b6a4586a4556a45,
        0x16a44e6a44b6a4486a4456a4436a4406a43d6a43a6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 186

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
        checkHeight grid (reachTick 137 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 186 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 186 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 186 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 186 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 186 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 186 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P186
