import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afdb7af6f7aebd7adcb7ac9e7ab417a9b27a8027a6317a4487a24a7a04,
        0x179e2e79c13799f6797da795bf793a97919778f8a78d8578b8978993787a5785,
        0xc0783e4782107804577e8277cc777b157796b777c97762f7749b773107718c77,
        0x00f76e9976d2976bbf76a5c76900767a9766577650b763c57628476148760117,
        0x5edf75db275c8975b6475a447592975811756fd755ed754e1753d9752d4751d2,
        0x750d474fda74ee274dee74cfd74c0f74b2474a3b749567487374793746b5745d,
        0xb745027442c7435874287741b8740eb7402173f5873e9273dce73d0c73c4b73b,
        0x8d73ad173a167395d738a7737f17373e7368c735dc7352e73481733d67332c73,
        0x284731dd731387309472ff272f5172eb172e1372d7672cda72c4072ba772b0f7,
        0x2a79729e37294f728bc7282a727997270a7267b725ee72561724d67244b723c2,
        0x7233a722b37222c721a7721227209f7201c71f9b71f1a71e9a71e1b71d9d71d2,
        0x071ca371c2871bad71b3371aba71a41719ca71953718dd71868717f37177f717,
        0x0c7169a71628715b771546714d771468713fa7138c7131f712b371247711dc71,
        0x171711077109e7103670fcd70f6670eff70e9970e3370dce70d6970d0570ca27,
        0x0c3f70bdc70b7a70b1970ab870a58709f8709997093a708db7087e70820707c3,
        0x707677070b706af70654705fa705a070546704ed704947043c703e47038c7033,
        0x5702df7028870233701dd7018870134700df7008c700386ffe56ff936ff406fe,
        0xee6fe9d6fe4c6fdfb6fdab6fd5b6fd0b6fcbc6fc6d6fc1e6fbd06fb826fb346f,
        0xae76fa9a6fa4e6fa016f9b66f96a6f91f6f8d46f8896f83f6f7f56f7ab6f7626,
        0xf7196f6d06f6886f6406f5f86f5b06f5696f5226f4db6f4956f44f6f4096f3c3,
        0x6f37e6f3396f2f56f2b06f26c6f2286f1e56f1a16f15e6f11b6f0d96f0966f05,
        0x46f0136efd16ef906ef4f6ef0e6eecd6ee8d6ee4d6ee0d6edce6ed8e6ed4f6ed,
        0x106ecd26ec936ec556ec176ebda6eb9c6eb5f6eb226eae56eaa86ea6c6ea306e,
        0x9f46e9b86e97d6e9416e9066e8cc6e8916e8566e81c6e7e26e7a86e76f6e7356,
        0xe6fc6e6c36e68a6e6526e6196e5e16e5a96e5716e5396e5026e4cb6e4946e45d,
        0x6e4266e3f06e3b96e3836e34d6e3176e2e26e2ac6e2776e2426e20d6e1d86e1a,
        0x46e16f6e13b6e1076e0d36e0a06e06c6e0396e0066dfd36dfa06df6d6df3a6df,
        0x086ded66dea46de726de406de0f6dddd6ddac6dd7b6dd4a6dd196dce96dcb86d,
        0xc886dc586dc286dbf86dbc86db996db696db3a6db0b6dadc6daad6da7e6da506,
        0xda226d9f36d9c56d9976d9696d93c6d90e6d8e16d8b46d8866d8596d82d6d800,
        0x6d7d36d7a76d77b6d74e6d7226d6f66d6cb6d69f6d6746d6486d61d6d5f26d5c,
        0x76d59c6d5716d5476d51c6d4f26d4c86d49d6d4736d44a6d4206d3f66d3cd6d3,
        0xa36d37a6d3516d3286d2ff6d2d66d2ae6d2856d25d6d2346d20c6d1e46d1bc6d,
        0x1946d16d6d1456d11e6d0f66d0cf6d0a86d0816d05a6d0336d00c6cfe66cfbf6,
        0xcf996cf736cf4d6cf266cf016cedb6ceb56ce8f6ce6a6ce446ce1f6cdfa6cdd5,
        0x6cdb06cd8b6cd666cd426cd1d6ccf96ccd46ccb06cc8c6cc686cc446cc206cbf,
        0xc6cbd96cbb56cb926cb6e6cb4b6cb286cb056cae26cabf6ca9c6ca7a6ca576ca,
        0x346ca126c9f06c9ce6c9ac6c98a6c9686c9466c9246c9026c8e16c8c06c89e6c,
        0x87d6c85c6c83b6c81a6c7f96c7d86c7b76c7976c7766c7566c7356c7156c6f56,
        0xc6d56c6b56c6956c6756c6556c6366c6166c5f76c5d76c5b86c5996c57a6c55b,
        0x6c53c6c51d6c4fe6c4df6c4c16c4a26c4846c4656c4476c4296c40b6c3ed6c3c,
        0xf6c3b16c3936c3756c3586c33a6c31d6c2ff6c2e26c2c56c2a86c28b6c26e6c2,
        0x516c2346c2176c1fa6c1de6c1c16c1a56c1886c16c6c1506c1346c1186c0fc6c,
        0x0e06c0c46c0a86c08d6c0716c0566c03a6c01f6c0046bfe86bfcd6bfb26bf976,
        0xbf7c6bf616bf476bf2c6bf116bef76bedc6bec26bea76be8d6be736be596be3f,
        0x6be256be0b6bdf16bdd76bdbe6bda46bd8b6bd716bd586bd3e6bd256bd0c6bcf,
        0x36bcda6bcc16bca86bc8f6bc766bc5e6bc456bc2c6bc146bbfb6bbe36bbcb6bb,
        0xb36bb9a6bb826bb6a6bb526bb3a6bb236bb0b6baf36badc6bac46baad6ba956b,
        0xa7e6ba676ba4f6ba386ba216ba0a6b9f36b9dc6b9c56b9af6b9986b9816b96b6,
        0xb9546b93e6b9276b9116b8fb6b8e56b8cf6b8b96b8a36b88d6b8776b8616b84b,
        0x6b8366b8206b80a6b7f56b7e06b7ca6b7b56b7a06b78b6b7756b7606b74b6b73,
        0x66b7226b70d6b6f86b6e36b6cf6b6ba6b6a66b6916b67d6b6696b6546b6406b6,
        0x2c6b6186b6046b5f06b5dc6b5c86b5b56b5a16b58d6b57a6b5666b5536b53f6b,
        0x52c6b5196b5066b4f26b4df6b4cc6b4b96b4a66b4936b4816b46e6b45b6b4496,
        0xb4366b4246b4116b3ff6b3ec6b3da6b3c86b3b66b3a46b3926b3806b36e6b35c,
        0x6b34a6b3386b3266b3156b3036b2f26b2e06b2cf6b2bd6b2ac6b29b6b28a6b27,
        0x96b2676b2566b2456b2356b2246b2136b2026b1f26b1e16b1d06b1c06b1af6b1,
        0x9f6b18f6b17e6b16e6b15e6b14e6b13e6b12e6b11e6b10e6b0fe6b0ee6b0df6b,
        0x0cf6b0bf6b0b06b0a06b0916b0816b0726b0636b0536b0446b0356b0266b0176,
        0xb0086aff96afea6afdc6afcd6afbe6afaf6afa16af926af846af766af676af59,
        0x6af4b6af3c6af2e6af206af126af046aef66aee86aedb6aecd6aebf6aeb16aea,
        0x46ae966ae896ae7b6ae6e6ae616ae536ae466ae396ae2c6ae1f6ae126ae056ad,
        0xf86adeb6adde6add26adc56adb86adac6ad9f6ad936ad866ad7a6ad6e6ad616a,
        0xd556ad496ad3d6ad316ad256ad196ad0d6ad016acf56acea6acde6acd26acc76,
        0xacbb6acb06aca46ac996ac8e6ac826ac776ac6c6ac616ac566ac4b6ac406ac35,
        0x6ac2a6ac206ac156ac0a6ac006abf56abeb6abe06abd66abcb6abc16abb76aba,
        0xd6aba36ab996ab8e6ab856ab7b6ab716ab676ab5d6ab536ab4a6ab406ab376ab,
        0x2d6ab246ab1a6ab116ab086aafe6aaf56aaec6aae36aada6aad16aac86aabf6a,
        0xab76aaae6aaa56aa9d6aa946aa8b6aa836aa7b6aa726aa6a6aa626aa596aa516,
        0xaa496aa416aa396aa316aa296aa216aa1a6aa126aa0a6aa036a9fb6a9f36a9ec,
        0x6a9e56a9dd6a9d66a9cf6a9c86a9c06a9b96a9b26a9ab6a9a46a99e6a9976a99,
        0x06a9896a9836a97c6a9756a96f6a9696a9626a95c6a9566a94f6a9496a9436a9,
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
        0x7afee7afa57af167ae437ad337abee7aa777a8d77a7167a5397a3457a14179f3,
        0x379d1c79b00798e3796c8794af7929c7908c78e8478c8378a8a78899786af784,
        0xcf782f77812877f6077da177beb77a3d77897776fa77563773d47724c770cb76,
        0xf5276ddf76c7276b0c769ac76853766fe765b07646776323761e5760ab75f777,
        0x5e4775d1c75bf675ad3759b57589b7578675674755667545c753557525275153,
        0x7505674f5d74e6774d7574c8574b9974aaf749c8748e47480274724746477456,
        0xe74496743c2742ef7421f741517408673fbc73ef573e3073d6c73cab73bec73b,
        0x2e73a73739b9739027384b73797736e57363473585734d77342b73380732d773,
        0x2307318a730e67304372fa172f0172e6272dc472d2872c8d72bf372b5b72ac47,
        0x2a2e729997290572873727e172751726c272634725a77251b72490724067237e,
        0x722f67226f721e972164720e07205d71fdb71f5a71eda71e5a71ddc71d5e71ce,
        0x171c6571bea71b7071af671a7d71a057198e71918718a27182d717b971745716,
        0xd371660715ef7157e7150e7149f71431713c371355712e97127c71211711a671,
        0x13c710d37106a7100170f9a70f3270ecc70e6670e0070d9b70d3770cd370c707,
        0x0c0d70bab70b4a70ae870a8870a28709c8709697090a708ac7084f707f270795,
        0x70739706dd7068270627705cd7057370519704c07046870410703b8703617030,
        0xa702b37025d70208701b37015e70109700b5700627000f6ffbc6ff696ff176fe,
        0xc66fe746fe236fdd36fd836fd336fce36fc946fc456fbf76fba96fb5b6fb0e6f,
        0xac16fa746fa276f9db6f9906f9446f8f96f8ae6f8646f81a6f7d06f7876f73d6,
        0xf6f46f6ac6f6646f61c6f5d46f58c6f5456f4ff6f4b86f4726f42c6f3e66f3a1,
        0x6f35c6f3176f2d26f28e6f24a6f2066f1c36f1806f13d6f0fa6f0b76f0756f03,
        0x36eff26efb06ef6f6ef2e6eeee6eead6ee6d6ee2d6eded6edae6ed6f6ed306ec,
        0xf16ecb26ec746ec366ebf86ebbb6eb7d6eb406eb036eac76ea8a6ea4e6ea126e,
        0x9d66e99a6e95f6e9246e8e96e8ae6e8746e8396e7ff6e7c56e78c6e7526e7196,
        0xe6e06e6a76e66e6e6356e5fd6e5c56e58d6e5556e51e6e4e66e4af6e4786e441,
        0x6e40b6e3d46e39e6e3686e3326e2fc6e2c76e2926e25c6e2276e1f36e1be6e18,
        0xa6e1556e1216e0ed6e0b96e0866e0526e01f6dfec6dfb96df866df546df216de,
        0xef6debd6de8b6de596de276ddf66ddc56dd946dd636dd326dd016dcd06dca06d,
        0xc706dc406dc106dbe06dbb06db816db526db226daf36dac46da966da676da396,
        0xda0a6d9dc6d9ae6d9806d9536d9256d8f76d8ca6d89d6d8706d8436d8166d7ea,
        0x6d7bd6d7916d7646d7386d70c6d6e16d6b56d6896d65e6d6336d6076d5dc6d5b,
        0x16d5876d55c6d5316d5076d4dd6d4b26d4886d45e6d4356d40b6d3e16d3b86d3,
        0x8f6d3666d33c6d3146d2eb6d2c26d2996d2716d2496d2206d1f86d1d06d1a86d,
        0x1816d1596d1316d10a6d0e36d0bb6d0946d06d6d0466d0206cff96cfd36cfac6,
        0xcf866cf606cf396cf136ceee6cec86cea26ce7d6ce576ce326ce0d6cde76cdc2,
        0x6cd9d6cd796cd546cd2f6cd0b6cce66ccc26cc9e6cc7a6cc566cc326cc0e6cbe,
        0xa6cbc76cba36cb806cb5d6cb396cb166caf36cad06caae6ca8b6ca686ca466ca,
        0x236ca016c9df6c9bd6c99b6c9796c9576c9356c9136c8f26c8d06c8af6c88e6c,
        0x86c6c84b6c82a6c8096c7e86c7c86c7a76c7866c7666c7466c7256c7056c6e56,
        0xc6c56c6a56c6856c6656c6466c6266c6066c5e76c5c86c5a86c5896c56a6c54b,
        0x6c52c6c50d6c4ef6c4d06c4b16c4936c4756c4566c4386c41a6c3fc6c3de6c3c,
        0x06c3a26c3846c3676c3496c32b6c30e6c2f16c2d36c2b66c2996c27c6c25f6c2,
        0x426c2256c2096c1ec6c1d06c1b36c1976c17a6c15e6c1426c1266c10a6c0ee6c,
        0x0d26c0b66c09b6c07f6c0636c0486c02c6c0116bff66bfdb6bfc06bfa56bf8a6,
        0xbf6f6bf546bf396bf1f6bf046bee96becf6beb56be9a6be806be666be4c6be32,
        0x6be186bdfe6bde46bdcb6bdb16bd976bd7e6bd646bd4b6bd326bd196bcff6bce,
        0x66bccd6bcb46bc9b6bc836bc6a6bc516bc396bc206bc086bbef6bbd76bbbf6bb,
        0xa66bb8e6bb766bb5e6bb466bb2f6bb176baff6bae76bad06bab86baa16ba896b,
        0xa726ba5b6ba446ba2d6ba166b9ff6b9e86b9d16b9ba6b9a36b98d6b9766b95f6,
        0xb9496b9336b91c6b9066b8f06b8da6b8c46b8ae6b8986b8826b86c6b8566b840,
        0x6b82b6b8156b8006b7ea6b7d56b7c06b7aa6b7956b7806b76b6b7566b7416b72,
        0xc6b7176b7026b6ee6b6d96b6c56b6b06b69c6b6876b6736b65f6b64a6b6366b6,
        0x226b60e6b5fa6b5e66b5d26b5bf6b5ab6b5976b5846b5706b55d6b5496b5366b,
        0x5226b50f6b4fc6b4e96b4d66b4c36b4b06b49d6b48a6b4776b4656b4526b43f6,
        0xb42d6b41a6b4086b3f56b3e36b3d16b3bf6b3ad6b39b6b3896b3776b3656b353,
        0x6b3416b32f6b31e6b30c6b2fa6b2e96b2d76b2c66b2b56b2a36b2926b2816b27,
        0x06b25f6b24e6b23d6b22c6b21b6b20b6b1fa6b1e96b1d96b1c86b1b86b1a76b1,
        0x976b1866b1766b1666b1566b1466b1366b1266b1166b1066b0f66b0e66b0d76b,
        0x0c76b0b76b0a86b0986b0896b07a6b06a6b05b6b04c6b03d6b02e6b01f6b0106,
        0xb0016aff26afe36afd46afc56afb76afa86af9a6af8b6af7d6af6e6af606af52,
        0x6af446af356af276af196af0b6aefd6aeef6aee16aed46aec66aeb86aeab6ae9,
        0xd6ae906ae826ae756ae676ae5a6ae4d6ae406ae326ae256ae186ae0b6adfe6ad,
        0xf26ade56add86adcb6adbf6adb26ada56ad996ad8c6ad806ad746ad676ad5b6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad076acfb6acef6ace46acd86accd6acc16,
        0xacb66acaa6ac9f6ac936ac886ac7d6ac726ac676ac5c6ac516ac466ac3b6ac30,
        0x6ac256ac1a6ac106ac056abfa6abf06abe56abdb6abd16abc66abbc6abb26aba,
        0x86ab9e6ab936ab896ab806ab766ab6c6ab626ab586ab4f6ab456ab3b6ab326ab,
        0x286ab1f6ab166ab0c6ab036aafa6aaf16aae86aadf6aad66aacd6aac46aabb6a,
        0xab26aaaa6aaa16aa986aa906aa876aa7f6aa766aa6e6aa666aa5d6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1d6aa166aa0e6aa066a9ff6a9f76a9f06a9e8,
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

private def grid := tile 138 204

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
        checkHeight grid (reachTick 138 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 204 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 204 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 204 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 204 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 204 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 204 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P204
