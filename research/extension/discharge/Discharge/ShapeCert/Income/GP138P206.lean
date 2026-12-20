import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7d17b7457b6617b52d7b3b27b2007b0147ae067abd77a9917a73a7a4d,
        0xd7a27a7a01579db279b5679900796b37946f792347900478de178bc8789b8787,
        0xb5785bd783ce781eb7801177e4277c7d77ac17790e77765775c37742a7729a77,
        0x11076f9076e1576ca276b36769d17687176718765c57647876331761ef760b27,
        0x5f7a75e4775d1a75bf075acc759ac7589075778756657555575449753417523d,
        0x7513c7503e74f4474e4d74d5974c6974b7b74a91749a9748c4747e2747037462,
        0x67454c744747439f742cc741fb7412d7406173f9773ed073e0a73d4673c8573b,
        0xc673b0873a4c73993738db7382473770736bd7360c7355d734af734037335973,
        0x2b07320873162730be7301a72f7972ed972e3a72d9c72d0072c6572bcb72b337,
        0x2a9c72a0672971728dd7284b727ba727297269a7260c72580724f472469723df,
        0x72357722cf72248721c27213d720ba7203771fb571f3471eb371e3471db671d3,
        0x871cbb71c3f71bc471b4a71ad071a58719e071969718f27187d7180871794717,
        0x20716ae7163c715cb7155a714ea7147b7140c7139e71331712c571259711ed71,
        0x18371119710af7104670fde70f7770f0f70ea970e4370dde70d7970d1570cb17,
        0x0c4e70beb70b8970b2870ac770a6670a06709a770948708e97088b7082e707d1,
        0x7077470718706bc7066170607705ac70553704f9704a070448703f0703987034,
        0x1702ea702947023e701e9701937013f700ea70097700436fff06ff9d6ff4b6fe,
        0xf96fea76fe566fe056fdb56fd656fd156fcc56fc766fc286fbd96fb8b6fb3e6f,
        0xaf06faa36fa576fa0a6f9be6f9736f9286f8dd6f8926f8486f7fd6f7b46f76a6,
        0xf7216f6d86f6906f6486f6006f5b86f5716f52a6f4e36f49d6f4576f4116f3cb,
        0x6f3866f3416f2fc6f2b76f2736f22f6f1ec6f1a86f1656f1226f0e06f09d6f05,
        0xb6f0196efd86ef966ef556ef146eed46ee946ee536ee146edd46ed956ed556ed,
        0x176ecd86ec996ec5b6ec1d6ebe06eba26eb656eb286eaeb6eaae6ea726ea366e,
        0x9fa6e9be6e9826e9476e90c6e8d16e8966e85c6e8226e7e86e7ae6e7746e73b6,
        0xe7016e6c86e68f6e6576e61e6e5e66e5ae6e5766e53e6e5076e4d06e4986e462,
        0x6e42b6e3f46e3be6e3886e3526e31c6e2e66e2b16e27b6e2466e2116e1dd6e1a,
        0x86e1746e13f6e10b6e0d86e0a46e0706e03d6e00a6dfd76dfa46df716df3e6df,
        0x0c6deda6dea86de766de446de136dde16ddb06dd7f6dd4e6dd1d6dcec6dcbc6d,
        0xc8c6dc5b6dc2b6dbfc6dbcc6db9c6db6d6db3e6db0e6dadf6dab16da826da536,
        0xda256d9f76d9c96d99b6d96d6d93f6d9116d8e46d8b76d88a6d85d6d8306d803,
        0x6d7d66d7aa6d77e6d7516d7256d6fa6d6ce6d6a26d6776d64b6d6206d5f56d5c,
        0xa6d59f6d5746d5496d51f6d4f56d4ca6d4a06d4766d44c6d4236d3f96d3cf6d3,
        0xa66d37d6d3546d32b6d3026d2d96d2b06d2886d25f6d2376d20f6d1e76d1bf6d,
        0x1976d16f6d1486d1206d0f96d0d16d0aa6d0836d05c6d0356d00f6cfe86cfc26,
        0xcf9b6cf756cf4f6cf296cf036cedd6ceb76ce926ce6c6ce476ce216cdfc6cdd7,
        0x6cdb26cd8d6cd686cd446cd1f6ccfb6ccd66ccb26cc8e6cc6a6cc466cc226cbf,
        0xe6cbdb6cbb76cb946cb706cb4d6cb2a6cb076cae46cac16ca9e6ca7b6ca596ca,
        0x366ca146c9f26c9cf6c9ad6c98b6c9696c9486c9266c9046c8e36c8c16c8a06c,
        0x87f6c85d6c83c6c81b6c7fb6c7da6c7b96c7986c7786c7576c7376c7176c6f76,
        0xc6d66c6b66c6976c6776c6576c6376c6186c5f86c5d96c5ba6c59a6c57b6c55c,
        0x6c53d6c51e6c5006c4e16c4c26c4a46c4856c4676c4486c42a6c40c6c3ee6c3d,
        0x06c3b26c3946c3776c3596c33c6c31e6c3016c2e36c2c66c2a96c28c6c26f6c2,
        0x526c2356c2186c1fc6c1df6c1c36c1a66c18a6c16d6c1516c1356c1196c0fd6c,
        0x0e16c0c56c0aa6c08e6c0726c0576c03b6c0206c0056bfe96bfce6bfb36bf986,
        0xbf7d6bf626bf486bf2d6bf126bef86bedd6bec36bea96be8e6be746be5a6be40,
        0x6be266be0c6bdf26bdd86bdbf6bda56bd8c6bd726bd596bd3f6bd266bd0d6bcf,
        0x46bcdb6bcc26bca96bc906bc776bc5e6bc466bc2d6bc156bbfc6bbe46bbcc6bb,
        0xb36bb9b6bb836bb6b6bb536bb3b6bb246bb0c6baf46badc6bac56baad6ba966b,
        0xa7f6ba676ba506ba396ba226ba0b6b9f46b9dd6b9c66b9af6b9996b9826b96c6,
        0xb9556b93f6b9286b9126b8fc6b8e56b8cf6b8b96b8a36b88d6b8786b8626b84c,
        0x6b8366b8216b80b6b7f66b7e06b7cb6b7b66b7a06b78b6b7766b7616b74c6b73,
        0x76b7226b70d6b6f96b6e46b6cf6b6bb6b6a66b6926b67e6b6696b6556b6416b6,
        0x2d6b6196b6056b5f16b5dd6b5c96b5b56b5a26b58e6b57a6b5676b5536b5406b,
        0x52d6b5196b5066b4f36b4e06b4cd6b4ba6b4a76b4946b4816b46e6b45c6b4496,
        0xb4376b4246b4126b3ff6b3ed6b3db6b3c86b3b66b3a46b3926b3806b36e6b35c,
        0x6b34a6b3396b3276b3156b3046b2f26b2e16b2cf6b2be6b2ad6b29b6b28a6b27,
        0x96b2686b2576b2466b2356b2246b2136b2036b1f26b1e16b1d16b1c06b1b06b1,
        0x9f6b18f6b17f6b16e6b15e6b14e6b13e6b12e6b11e6b10e6b0fe6b0ef6b0df6b,
        0x0cf6b0c06b0b06b0a06b0916b0826b0726b0636b0546b0456b0356b0266b0176,
        0xb0086affa6afeb6afdc6afcd6afbe6afb06afa16af936af846af766af676af59,
        0x6af4b6af3d6af2f6af206af126af046aef76aee96aedb6aecd6aebf6aeb26aea,
        0x46ae976ae896ae7c6ae6e6ae616ae546ae466ae396ae2c6ae1f6ae126ae056ad,
        0xf86adeb6addf6add26adc56adb86adac6ad9f6ad936ad866ad7a6ad6e6ad616a,
        0xd556ad496ad3d6ad316ad256ad196ad0d6ad016acf66acea6acde6acd36acc76,
        0xacbb6acb06aca56ac996ac8e6ac836ac776ac6c6ac616ac566ac4b6ac406ac35,
        0x6ac2b6ac206ac156ac0a6ac006abf56abeb6abe06abd66abcc6abc16abb76aba,
        0xd6aba36ab996ab8f6ab856ab7b6ab716ab676ab5d6ab546ab4a6ab406ab376ab,
        0x2d6ab246ab1a6ab116ab086aaff6aaf56aaec6aae36aada6aad16aac86aac06a,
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
        0x7b7e87b78b7b6d27b5c67b46d7b2d67b1067af097acea7aaaf7a8607a6067a3a,
        0x67a14279ede79c7e79a25797d47958c7934c7911778eee78cd078abc788b2786,
        0xb5784c2782d9780fb77f2677d5c77b9c779e57783777692774f477360771d377,
        0x04e76ed076d5a76bea76a817691f767c37666d7651d763d37628e7614f760147,
        0x5edf75daf75c8475b5d75a3b7591d75803756ed755dc754ce753c4752be751bb,
        0x750bc74fc074ec874dd374ce074bf174b0574a1c74936748537477274694745b,
        0x8744df74409743357426374194740c773ffc73f3373e6c73da873ce573c2573b,
        0x6673aaa739ef739367387f737ca7371673664735b47350673459733ae7330473,
        0x25b731b5731107306c72fc972f2872e8972deb72d4e72cb272c1872b7f72ae77,
        0x2a50729bb72927728947280272771726e272653725c672539724ae724247239b,
        0x723127228b7220572180720fb7207871ff571f7471ef371e7371df571d7771cf,
        0x971c7d71c0271b8771b0d71a9471a1c719a47192d718b771842717ce7175a716,
        0xe771675716037159271522714b271443713d571368712fb7128f71223711b871,
        0x14e710e47107b7101270faa70f4370edc70e7670e1070dab70d4770ce370c7f7,
        0x0c1c70bba70b5870af770a9670a36709d67097770918708ba7085c707ff707a2,
        0x70746706ea7068f70634705d97057f70526704cd704747041c703c47036d7031,
        0x6702bf7026970213701be7016970114700c07006d700196ffc66ff746ff226fe,
        0xd06fe7f6fe2e6fddd6fd8d6fd3d6fced6fc9e6fc4f6fc006fbb26fb646fb176f,
        0xaca6fa7d6fa316f9e46f9996f94d6f9026f8b76f86d6f8226f7d96f78f6f7466,
        0xf6fd6f6b46f66c6f6246f5dc6f5946f54d6f5066f4c06f47a6f4346f3ee6f3a8,
        0x6f3636f31e6f2da6f2956f2516f20d6f1ca6f1876f1446f1016f0be6f07c6f03,
        0xa6eff86efb76ef766ef356eef46eeb46ee736ee336edf46edb46ed756ed366ec,
        0xf76ecb96ec7a6ec3c6ebfe6ebc16eb836eb466eb096eacc6ea906ea546ea186e,
        0x9dc6e9a06e9656e9296e8ee6e8b46e8796e83f6e8056e7cb6e7916e7576e71e6,
        0xe6e56e6ac6e6736e63a6e6026e5ca6e5926e55a6e5236e4eb6e4b46e47d6e446,
        0x6e40f6e3d96e3a36e36d6e3376e3016e2cb6e2966e2616e22c6e1f76e1c26e18,
        0xe6e15a6e1256e0f16e0be6e08a6e0576e0236dff06dfbd6df8a6df586df256de,
        0xf36dec16de8f6de5d6de2b6ddfa6ddc96dd976dd666dd356dd056dcd46dca46d,
        0xc736dc436dc136dbe46dbb46db846db556db266daf76dac86da996da6b6da3c6,
        0xda0e6d9e06d9b26d9846d9566d9286d8fb6d8cd6d8a06d8736d8466d8196d7ed,
        0x6d7c06d7946d7686d73b6d70f6d6e46d6b86d68c6d6616d6356d60a6d5df6d5b,
        0x46d5896d55f6d5346d50a6d4df6d4b56d48b6d4616d4376d40e6d3e46d3bb6d3,
        0x916d3686d33f6d3166d2ed6d2c56d29c6d2736d24b6d2236d1fb6d1d36d1ab6d,
        0x1836d15b6d1346d10c6d0e56d0be6d0976d0706d0496d0226cffb6cfd56cfae6,
        0xcf886cf626cf3c6cf166cef06ceca6cea46ce7f6ce596ce346ce0f6cdea6cdc5,
        0x6cda06cd7b6cd566cd316cd0d6cce86ccc46cca06cc7c6cc586cc346cc106cbe,
        0xc6cbc96cba56cb826cb5f6cb3b6cb186caf56cad26caaf6ca8d6ca6a6ca486ca,
        0x256ca036c9e16c9be6c99c6c97a6c9596c9376c9156c8f36c8d26c8b16c88f6c,
        0x86e6c84d6c82c6c80b6c7ea6c7c96c7a96c7886c7686c7476c7276c7076c6e66,
        0xc6c66c6a66c6876c6676c6476c6286c6086c5e96c5c96c5aa6c58b6c56c6c54d,
        0x6c52e6c50f6c4f06c4d16c4b36c4946c4766c4586c4396c41b6c3fd6c3df6c3c,
        0x16c3a36c3866c3686c34a6c32d6c30f6c2f26c2d56c2b86c29a6c27d6c2606c2,
        0x446c2276c20a6c1ed6c1d16c1b46c1986c17c6c15f6c1436c1276c10b6c0ef6c,
        0x0d36c0b76c09c6c0806c0656c0496c02e6c0126bff76bfdc6bfc16bfa66bf8b6,
        0xbf706bf556bf3a6bf206bf056beeb6bed06beb66be9b6be816be676be4d6be33,
        0x6be196bdff6bde56bdcc6bdb26bd986bd7f6bd656bd4c6bd336bd196bd006bce,
        0x76bcce6bcb56bc9c6bc846bc6b6bc526bc3a6bc216bc096bbf06bbd86bbc06bb,
        0xa76bb8f6bb776bb5f6bb476bb2f6bb186bb006bae86bad16bab96baa26ba8a6b,
        0xa736ba5c6ba456ba2d6ba166b9ff6b9e86b9d26b9bb6b9a46b98d6b9776b9606,
        0xb94a6b9336b91d6b9076b8f16b8da6b8c46b8ae6b8986b8826b86d6b8576b841,
        0x6b82b6b8166b8006b7eb6b7d66b7c06b7ab6b7966b7816b76c6b7576b7426b72,
        0xd6b7186b7036b6ee6b6da6b6c56b6b16b69c6b6886b6736b65f6b64b6b6376b6,
        0x236b60f6b5fb6b5e76b5d36b5bf6b5ab6b5986b5846b5716b55d6b54a6b5366b,
        0x5236b5106b4fd6b4e96b4d66b4c36b4b06b49d6b48b6b4786b4656b4526b4406,
        0xb42d6b41b6b4086b3f66b3e46b3d16b3bf6b3ad6b39b6b3896b3776b3656b353,
        0x6b3416b3306b31e6b30c6b2fb6b2e96b2d86b2c76b2b56b2a46b2936b2826b27,
        0x06b25f6b24e6b23d6b22d6b21c6b20b6b1fa6b1ea6b1d96b1c86b1b86b1a86b1,
        0x976b1876b1776b1666b1566b1466b1366b1266b1166b1066b0f76b0e76b0d76b,
        0x0c76b0b86b0a86b0996b0896b07a6b06b6b05b6b04c6b03d6b02e6b01f6b0106,
        0xb0016aff26afe36afd46afc66afb76afa96af9a6af8b6af7d6af6f6af606af52,
        0x6af446af366af276af196af0b6aefd6aef06aee26aed46aec66aeb96aeab6ae9,
        0xd6ae906ae826ae756ae686ae5a6ae4d6ae406ae336ae266ae196ae0c6adff6ad,
        0xf26ade56add86adcb6adbf6adb26ada66ad996ad8d6ad806ad746ad686ad5b6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad076acfb6acf06ace46acd86accd6acc16,
        0xacb66acaa6ac9f6ac946ac886ac7d6ac726ac676ac5c6ac516ac466ac3b6ac30,
        0x6ac256ac1a6ac106ac056abfb6abf06abe66abdb6abd16abc66abbc6abb26aba,
        0x86ab9e6ab946ab8a6ab806ab766ab6c6ab626ab586ab4f6ab456ab3c6ab326ab,
        0x296ab1f6ab166ab0c6ab036aafa6aaf16aae86aadf6aad66aacd6aac46aabb6a,
        0xab26aaaa6aaa16aa986aa906aa876aa7f6aa766aa6e6aa666aa5e6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1e6aa166aa0e6aa066a9ff6a9f76a9f06a9e8,
        0x6a9e16a9da6a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xd6a9866a97f6a9796a9726a96c6a9656a95f6a9596a9536a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9236a91d6a9176a9126a90c6a9076a9016a8fc6a8f66a,
        0x8f16a8ec6a8e76a8e16a8dc6a8d76a8d26a8cd6a8c96a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88b6a8876a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8186a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 206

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
        checkHeight grid (reachTick 138 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 206 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 206 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 206 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 206 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 206 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 206 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P206
