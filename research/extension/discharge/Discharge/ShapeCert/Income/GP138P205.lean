import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3d77b35b7b2927b1817b02f7aeaa7acee7ab107a9127a6fb7a4d27a2a,
        0x07a06579e2579be5799a87976f7953e79312790ee78ed378cc378abb788bb786,
        0xc7784dc782fb7812377f5477d8e77bd277a2077874776d377537773a57721b77,
        0x09776f1b76da676c3776acf7696e76813766bd7656e76424762df761a0760667,
        0x5f3175e0175cd675baf75a8c7596e758547573e7562c7551f754147530e7520b,
        0x7510b7500f74f1674e2174d2e74c3f74b5274a69749827489e747bd746de7460,
        0x374529744527437e742ac741dc7410e7404373f7a73eb373dee73d2b73c6a73b,
        0xab73aee73a337397a738c27380c73759736a6735f67354773499733ee7334473,
        0x29b731f47314e730aa7300772f6672ec672e2872d8a72cee72c5472bba72b227,
        0x2a8b729f572961728ce7283b727aa7271a7268c725fe72571724e67245b723d2,
        0x72349722c27223b721b572131720ad7202a71fa871f2871ea771e2871daa71d2,
        0xd71cb071c3471bb971b3f71ac671a4d719d57195e718e871873717fe7178a717,
        0x17716a471632715c171551714e171472714047139671329712bc71250711e571,
        0x17b71111710a77103f70fd670f6f70f0870ea170e3c70dd670d7270d0d70caa7,
        0x0c4770be470b8270b2170ac070a5f70a00709a070941708e37088570827707ca,
        0x7076e70712706b67065b70601705a67054d704f37049b70442703ea703937033,
        0xc702e57028f70239701e37018e7013a700e5700917003e6ffeb6ff986ff466fe,
        0xf46fea26fe516fe006fdb06fd606fd106fcc16fc726fc236fbd56fb876fb396f,
        0xaec6fa9f6fa536fa066f9ba6f96f6f9236f8d86f88e6f8436f7f96f7b06f7666,
        0xf71d6f6d56f68c6f6446f5fc6f5b46f56d6f5266f4df6f4996f4536f40d6f3c8,
        0x6f3826f33d6f2f96f2b46f2706f22c6f1e86f1a56f1626f11f6f0dc6f09a6f05,
        0x86f0166efd56ef936ef526ef116eed16ee916ee506ee116edd16ed926ed536ed,
        0x146ecd56ec976ec586ec1a6ebdd6eb9f6eb626eb256eae86eaab6ea6f6ea336e,
        0x9f76e9bb6e9806e9446e9096e8ce6e8946e8596e81f6e7e56e7ab6e7726e7386,
        0xe6ff6e6c66e68d6e6546e61c6e5e46e5ac6e5746e53c6e5056e4cd6e4966e45f,
        0x6e4296e3f26e3bc6e3866e3506e31a6e2e46e2af6e2796e2446e20f6e1db6e1a,
        0x66e1726e13d6e1096e0d66e0a26e06e6e03b6e0086dfd56dfa26df6f6df3d6df,
        0x0a6ded86dea66de746de426de116dddf6ddae6dd7d6dd4c6dd1b6dceb6dcba6d,
        0xc8a6dc5a6dc2a6dbfa6dbca6db9b6db6b6db3c6db0d6dade6daaf6da806da526,
        0xda236d9f56d9c76d9996d96b6d93d6d9106d8e36d8b56d8886d85b6d82e6d802,
        0x6d7d56d7a96d77c6d7506d7246d6f86d6cc6d6a16d6756d64a6d61e6d5f36d5c,
        0x86d59d6d5736d5486d51e6d4f36d4c96d49f6d4756d44b6d4216d3f86d3ce6d3,
        0xa56d37c6d3526d3296d3006d2d86d2af6d2876d25e6d2366d20e6d1e66d1be6d,
        0x1966d16e6d1466d11f6d0f86d0d06d0a96d0826d05b6d0346d00e6cfe76cfc16,
        0xcf9a6cf746cf4e6cf286cf026cedc6ceb66ce916ce6b6ce466ce206cdfb6cdd6,
        0x6cdb16cd8c6cd676cd436cd1e6ccfa6ccd56ccb16cc8d6cc696cc456cc216cbf,
        0xd6cbda6cbb66cb936cb6f6cb4c6cb296cb066cae36cac06ca9d6ca7b6ca586ca,
        0x356ca136c9f16c9cf6c9ad6c98b6c9696c9476c9256c9036c8e26c8c06c89f6c,
        0x87e6c85d6c83c6c81b6c7fa6c7d96c7b86c7986c7776c7576c7366c7166c6f66,
        0xc6d66c6b66c6966c6766c6566c6376c6176c5f86c5d86c5b96c59a6c57a6c55b,
        0x6c53c6c51e6c4ff6c4e06c4c16c4a36c4846c4666c4486c42a6c40b6c3ed6c3c,
        0xf6c3b26c3946c3766c3586c33b6c31d6c3006c2e36c2c56c2a86c28b6c26e6c2,
        0x516c2356c2186c1fb6c1de6c1c26c1a66c1896c16d6c1516c1356c1186c0fc6c,
        0x0e16c0c56c0a96c08d6c0726c0566c03b6c01f6c0046bfe96bfce6bfb36bf986,
        0xbf7d6bf626bf476bf2c6bf126bef76bedd6bec26bea86be8e6be746be596be3f,
        0x6be256be0c6bdf26bdd86bdbe6bda56bd8b6bd726bd586bd3f6bd266bd0c6bcf,
        0x36bcda6bcc16bca86bc906bc776bc5e6bc456bc2d6bc146bbfc6bbe46bbcb6bb,
        0xb36bb9b6bb836bb6b6bb536bb3b6bb236bb0b6baf46badc6bac46baad6ba966b,
        0xa7e6ba676ba506ba396ba216ba0a6b9f46b9dd6b9c66b9af6b9986b9826b96b6,
        0xb9556b93e6b9286b9126b8fb6b8e56b8cf6b8b96b8a36b88d6b8776b8616b84c,
        0x6b8366b8206b80b6b7f56b7e06b7cb6b7b56b7a06b78b6b7766b7616b74c6b73,
        0x76b7226b70d6b6f86b6e46b6cf6b6bb6b6a66b6926b67d6b6696b6556b6416b6,
        0x2c6b6186b6046b5f06b5dd6b5c96b5b56b5a16b58e6b57a6b5676b5536b5406b,
        0x52c6b5196b5066b4f36b4e06b4cd6b4ba6b4a76b4946b4816b46e6b45c6b4496,
        0xb4366b4246b4116b3ff6b3ed6b3da6b3c86b3b66b3a46b3926b3806b36e6b35c,
        0x6b34a6b3386b3276b3156b3036b2f26b2e06b2cf6b2be6b2ac6b29b6b28a6b27,
        0x96b2686b2576b2466b2356b2246b2136b2026b1f26b1e16b1d16b1c06b1b06b1,
        0x9f6b18f6b17f6b16e6b15e6b14e6b13e6b12e6b11e6b10e6b0fe6b0ee6b0df6b,
        0x0cf6b0bf6b0b06b0a06b0916b0816b0726b0636b0546b0446b0356b0266b0176,
        0xb0086aff96afeb6afdc6afcd6afbe6afb06afa16af936af846af766af676af59,
        0x6af4b6af3d6af2e6af206af126af046aef66aee96aedb6aecd6aebf6aeb26aea,
        0x46ae966ae896ae7b6ae6e6ae616ae536ae466ae396ae2c6ae1f6ae126ae056ad,
        0xf86adeb6adde6add26adc56adb86adac6ad9f6ad936ad866ad7a6ad6e6ad616a,
        0xd556ad496ad3d6ad316ad256ad196ad0d6ad016acf56acea6acde6acd26acc76,
        0xacbb6acb06aca46ac996ac8e6ac836ac776ac6c6ac616ac566ac4b6ac406ac35,
        0x6ac2b6ac206ac156ac0a6ac006abf56abeb6abe06abd66abcc6abc16abb76aba,
        0xd6aba36ab996ab8f6ab856ab7b6ab716ab676ab5d6ab546ab4a6ab406ab376ab,
        0x2d6ab246ab1a6ab116ab086aaff6aaf56aaec6aae36aada6aad16aac86aabf6a,
        0xab76aaae6aaa56aa9d6aa946aa8b6aa836aa7b6aa726aa6a6aa626aa596aa516,
        0xaa496aa416aa396aa316aa296aa216aa1a6aa126aa0a6aa036a9fb6a9f46a9ec,
        0x6a9e56a9dd6a9d66a9cf6a9c86a9c06a9b96a9b26a9ab6a9a46a99e6a9976a99,
        0x06a9896a9836a97c6a9766a96f6a9696a9626a95c6a9566a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9266a9206a91a6a9146a90f6a9096a9046a8fe6a8f96a,
        0x8f46a8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bd6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a26a89d6a8996a8956a8916a88d6a8896a8856a881,
        0x6a87d6a8796a8756a8726a86e6a86a6a8676a8636a8606a85d6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3eb7b3997b2f67b2087b0d67af6a7adc97abfc7aa0d7a8027a5e27a3b47a17,
        0xd79f4079d0079ac1798877965279423791fb78fdc78dc778bbb789b7787bd785,
        0xce783e87820c7803877e6e77cae77af677947777a1776037746c772de7715776,
        0xfd776e5e76ced76b8176a1d768bf7676676614764c7763807623e7610275fca7,
        0x5e9875d6a75c4175b1c759fc758e0757c8756b4755a575499753907528b7518a,
        0x7508c74f9274e9b74da774cb674bc874add749f57490f7482d7474d746707459,
        0x5744bd743e7743147424374174740a873fde73f1673e5073d8c73cca73c0a73b,
        0x4c73a90739d67391d73867737b2736ff7364e7359e734f07344373398732ef73,
        0x247731a1730fc7305872fb672f1672e7772dd972d3c72ca172c0772b6e72ad67,
        0x2a40729ab7291772884727f372762726d372645725b77252b724a0724167238d,
        0x723057227e721f872173720ef7206b71fe971f6871ee771e6871de971d6b71ce,
        0xe71c7271bf771b7c71b0271a8971a117199a71923718ad71838717c471750716,
        0xdd7166b715fa7158971519714a97143b713cc7135f712f2712867121b711b071,
        0x145710dc710737100a70fa270f3b70ed470e6e70e0970da470d3f70cdc70c787,
        0x0c1570bb370b5170af070a9070a2f709d07097170912708b470856707f97079c,
        0x70740706e4706897062e705d37057970520704c77046e70416703be703677031,
        0x0702ba702647020e701b9701647010f700bb70068700146ffc16ff6f6ff1d6fe,
        0xcb6fe7a6fe296fdd86fd886fd386fce86fc996fc4a6fbfc6fbae6fb606fb136f,
        0xac56fa796fa2c6f9e06f9946f9496f8fe6f8b36f8696f81e6f7d56f78b6f7426,
        0xf6f96f6b06f6686f6206f5d86f5916f54a6f5036f4bc6f4766f4306f3ea6f3a5,
        0x6f3606f31b6f2d66f2926f24e6f20a6f1c76f1836f1406f0fe6f0bb6f0796f03,
        0x76eff56efb46ef736ef326eef16eeb16ee706ee306edf16edb16ed726ed336ec,
        0xf46ecb66ec776ec396ebfc6ebbe6eb816eb436eb066eaca6ea8d6ea516ea156e,
        0x9d96e99d6e9626e9276e8ec6e8b16e8776e83c6e8026e7c86e78e6e7556e71b6,
        0xe6e26e6a96e6716e6386e6006e5c86e5906e5586e5206e4e96e4b26e47b6e444,
        0x6e40d6e3d76e3a16e36a6e3356e2ff6e2c96e2946e25f6e22a6e1f56e1c06e18,
        0xc6e1586e1236e0ef6e0bc6e0886e0556e0216dfee6dfbb6df886df566df236de,
        0xf16debf6de8d6de5b6de2a6ddf86ddc76dd966dd656dd346dd036dcd26dca26d,
        0xc726dc426dc126dbe26dbb26db836db536db246daf56dac66da986da696da3b6,
        0xda0c6d9de6d9b06d9826d9546d9276d8f96d8cc6d89f6d8726d8456d8186d7eb,
        0x6d7bf6d7926d7666d73a6d70e6d6e26d6b66d68b6d65f6d6346d6096d5de6d5b,
        0x36d5886d55d6d5336d5086d4de6d4b46d48a6d4606d4366d40c6d3e36d3b96d3,
        0x906d3676d33e6d3156d2ec6d2c36d29b6d2726d24a6d2226d1fa6d1d26d1aa6d,
        0x1826d15a6d1336d10b6d0e46d0bd6d0966d06f6d0486d0216cffa6cfd46cfad6,
        0xcf876cf616cf3b6cf156ceef6cec96cea36ce7e6ce586ce336ce0e6cde96cdc4,
        0x6cd9f6cd7a6cd556cd306cd0c6cce86ccc36cc9f6cc7b6cc576cc336cc0f6cbe,
        0xb6cbc86cba46cb816cb5e6cb3a6cb176caf46cad16caaf6ca8c6ca696ca476ca,
        0x246ca026c9e06c9be6c99c6c97a6c9586c9366c9146c8f36c8d16c8b06c88e6c,
        0x86d6c84c6c82b6c80a6c7e96c7c96c7a86c7876c7676c7466c7266c7066c6e66,
        0xc6c66c6a66c6866c6666c6466c6276c6076c5e86c5c86c5a96c58a6c56b6c54c,
        0x6c52d6c50e6c4ef6c4d16c4b26c4946c4756c4576c4396c41b6c3fc6c3de6c3c,
        0x16c3a36c3856c3676c34a6c32c6c30f6c2f16c2d46c2b76c29a6c27d6c2606c2,
        0x436c2266c2096c1ed6c1d06c1b46c1976c17b6c15f6c1436c1266c10a6c0ef6c,
        0x0d36c0b76c09b6c0806c0646c0486c02d6c0126bff66bfdb6bfc06bfa56bf8a6,
        0xbf6f6bf556bf3a6bf1f6bf056beea6bed06beb56be9b6be816be676be4c6be32,
        0x6be186bdff6bde56bdcb6bdb16bd986bd7e6bd656bd4c6bd326bd196bd006bce,
        0x76bcce6bcb56bc9c6bc836bc6a6bc526bc396bc216bc086bbf06bbd76bbbf6bb,
        0xa76bb8f6bb776bb5f6bb476bb2f6bb176bb006bae86bad06bab96baa16ba8a6b,
        0xa736ba5b6ba446ba2d6ba166b9ff6b9e86b9d16b9ba6b9a46b98d6b9766b9606,
        0xb9496b9336b91d6b9066b8f06b8da6b8c46b8ae6b8986b8826b86c6b8566b841,
        0x6b82b6b8166b8006b7eb6b7d56b7c06b7ab6b7956b7806b76b6b7566b7416b72,
        0xc6b7186b7036b6ee6b6d96b6c56b6b06b69c6b6876b6736b65f6b64b6b6376b6,
        0x226b60e6b5fa6b5e76b5d36b5bf6b5ab6b5976b5846b5706b55d6b5496b5366b,
        0x5236b50f6b4fc6b4e96b4d66b4c36b4b06b49d6b48a6b4786b4656b4526b4406,
        0xb42d6b41b6b4086b3f66b3e36b3d16b3bf6b3ad6b39b6b3896b3776b3656b353,
        0x6b3416b3306b31e6b30c6b2fb6b2e96b2d86b2c66b2b56b2a46b2926b2816b27,
        0x06b25f6b24e6b23d6b22c6b21c6b20b6b1fa6b1e96b1d96b1c86b1b86b1a76b1,
        0x976b1876b1766b1666b1566b1466b1366b1266b1166b1066b0f66b0e76b0d76b,
        0x0c76b0b86b0a86b0996b0896b07a6b06a6b05b6b04c6b03d6b02e6b01f6b0106,
        0xb0016aff26afe36afd46afc66afb76afa86af9a6af8b6af7d6af6e6af606af52,
        0x6af446af356af276af196af0b6aefd6aeef6aee26aed46aec66aeb86aeab6ae9,
        0xd6ae906ae826ae756ae676ae5a6ae4d6ae406ae336ae256ae186ae0b6adfe6ad,
        0xf26ade56add86adcb6adbf6adb26ada56ad996ad8d6ad806ad746ad686ad5b6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad076acfb6acf06ace46acd86accd6acc16,
        0xacb66acaa6ac9f6ac936ac886ac7d6ac726ac676ac5c6ac516ac466ac3b6ac30,
        0x6ac256ac1a6ac106ac056abfa6abf06abe56abdb6abd16abc66abbc6abb26aba,
        0x86ab9e6ab946ab8a6ab806ab766ab6c6ab626ab586ab4f6ab456ab3b6ab326ab,
        0x296ab1f6ab166ab0c6ab036aafa6aaf16aae86aadf6aad66aacd6aac46aabb6a,
        0xab26aaaa6aaa16aa986aa906aa876aa7f6aa766aa6e6aa666aa5d6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1e6aa166aa0e6aa066a9ff6a9f76a9f06a9e8,
        0x6a9e16a9da6a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xd6a9866a97f6a9796a9726a96c6a9656a95f6a9596a9536a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9236a91d6a9176a9126a90c6a9066a9016a8fc6a8f66a,
        0x8f16a8ec6a8e76a8e16a8dc6a8d76a8d26a8cd6a8c96a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88b6a8876a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8186a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 205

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
        checkHeight grid (reachTick 138 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 205 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 205 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 205 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 205 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 205 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 205 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P205
