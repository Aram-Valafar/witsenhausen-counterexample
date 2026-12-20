import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078fee78fb978f6278ee978e5178d9c78cc978bde78adb789c3788977875,
        0xd78614784be7835c781f47808477f1077d9877c1b77a9e77921777a377624774,
        0xa87732e771b67704076ecd76d5e76bf276a8a76925767c67666876510763bc76,
        0x26b7612075fd775e9375d5375c1875ae0759ac7587c757517562875504753e37,
        0x52c6751ad7509774f8474e7574d6a74c6174b5c74a5a7495b7485f7476674670,
        0x7457d7448c7439f742b4741cb740e67400273f2273e4373d6873c8e73bb773ae,
        0x273a0f7393f73870737a4736da736127354b73487733c5733047324673189730,
        0xce7301572f5d72ea772df372d4072c8f72be072b3272a86729db729317288a72,
        0x7e37273e7269a725f872557724b7724197237c722e072245721ac721147207d7,
        0x1fe771f5271ebf71e2c71d9b71d0b71c7c71bee71b6171ad571a49719bf71936,
        0x718ae71827717a17171c716977161471591715107148f7140f71390713127129,
        0x4712187119c71121710a77102e70fb570f3d70ec670e5070dda70d6570cf170c,
        0x7d70c0b70b9870b2770ab670a46709d770968708fa7088c70820707b37074870,
        0x6dd70672706097059f70537704cf70467704007039a70334702cf7026a702067,
        0x01a370140700dd7007b700196ffb86ff586fef86fe986fe396fddb6fd7d6fd1f,
        0x6fcc26fc656fc096fbae6fb526faf76fa9d6fa436f9ea6f9916f9386f8e06f88,
        0x86f8316f7da6f7836f72d6f6d76f6826f62d6f5d86f5846f5306f4dd6f48a6f4,
        0x376f3e56f3936f3426f2f06f2a06f24f6f1ff6f1af6f1606f1116f0c26f0746f,
        0x0266efd86ef8b6ef3e6eef16eea56ee596ee0d6edc26ed776ed2c6ece26ec976,
        0xec4e6ec046ebbb6eb726eb296eae16ea996ea516ea0a6e9c36e97c6e9356e8ef,
        0x6e8a96e8636e81e6e7d86e7936e74f6e70a6e6c66e6826e63f6e5fc6e5b86e57,
        0x66e5336e4f16e4af6e46d6e42b6e3ea6e3a96e3686e3286e2e76e2a76e2676e2,
        0x286e1e86e1a96e16a6e12b6e0ed6e0af6e0716e0336dff56dfb86df7b6df3e6d,
        0xf016dec56de896de4d6de116ddd56dd9a6dd5f6dd246dce96dcae6dc746dc3a6,
        0xdc006dbc66db8c6db536db1a6dae16daa86da706da376d9ff6d9c76d98f6d958,
        0x6d9206d8e96d8b26d87b6d8446d80e6d7d76d7a16d76b6d7356d7006d6ca6d69,
        0x56d6606d62b6d5f66d5c26d58d6d5596d5256d4f16d4bd6d48a6d4576d4236d3,
        0xf06d3bd6d38b6d3586d3266d2f36d2c16d28f6d25e6d22c6d1fb6d1c96d1986d,
        0x1676d1366d1066d0d56d0a56d0746d0446d0146cfe56cfb56cf856cf566cf276,
        0xcef86cec96ce9a6ce6c6ce3d6ce0f6cde16cdb26cd856cd576cd296ccfc6ccce,
        0x6cca16cc746cc476cc1a6cbed6cbc16cb956cb686cb3c6cb106cae46cab86ca8,
        0xd6ca616ca366ca0b6c9e06c9b56c98a6c95f6c9346c90a6c8df6c8b56c88b6c8,
        0x616c8376c80d6c7e46c7ba6c7916c7686c73f6c7166c6ed6c6c46c69b6c6736c,
        0x64a6c6226c5fa6c5d26c5aa6c5826c55a6c5326c50b6c4e36c4bc6c4956c46e6,
        0xc4476c4206c3f96c3d36c3ac6c3866c35f6c3396c3136c2ed6c2c76c2a16c27c,
        0x6c2566c2316c20b6c1e66c1c16c19c6c1776c1526c12e6c1096c0e46c0c06c09,
        0xc6c0776c0536c02f6c00b6bfe86bfc46bfa06bf7d6bf596bf366bf136bef06be,
        0xcd6beaa6be876be646be426be1f6bdfd6bdda6bdb86bd966bd746bd526bd306b,
        0xd0e6bcec6bccb6bca96bc886bc676bc456bc246bc036bbe26bbc16bba06bb806,
        0xbb5f6bb3f6bb1e6bafe6bade6babd6ba9d6ba7d6ba5d6ba3e6ba1e6b9fe6b9df,
        0x6b9bf6b9a06b9816b9616b9426b9236b9046b8e56b8c76b8a86b8896b86b6b84,
        0xc6b82e6b8106b7f16b7d36b7b56b7976b7796b75c6b73e6b7206b7036b6e56b6,
        0xc86b6ab6b68d6b6706b6536b6366b6196b5fc6b5e06b5c36b5a66b58a6b56d6b,
        0x5516b5356b5196b4fc6b4e06b4c46b4a86b48d6b4716b4556b43a6b41e6b4036,
        0xb3e76b3cc6b3b16b3966b37b6b3606b3456b32a6b30f6b2f46b2da6b2bf6b2a5,
        0x6b28a6b2706b2566b23b6b2216b2076b1ed6b1d36b1b96b1a06b1866b16c6b15,
        0x36b1396b1206b1076b0ed6b0d46b0bb6b0a26b0896b0706b0576b03e6b0266b0,
        0x0d6aff56afdc6afc46afab6af936af7b6af636af4a6af326af1b6af036aeeb6a,
        0xed36aebb6aea46ae8c6ae756ae5d6ae466ae2f6ae176ae006ade96add26adbb6,
        0xada46ad8e6ad776ad606ad496ad336ad1c6ad066acf06acd96acc36acad6ac97,
        0x6ac816ac6b6ac556ac3f6ac296ac136abfe6abe86abd36abbd6aba86ab926ab7,
        0xd6ab686ab536ab3e6ab296ab146aaff6aaea6aad56aac06aaac6aa976aa836aa,
        0x6e6aa5a6aa456aa316aa1d6aa096a9f56a9e06a9cc6a9b96a9a56a9916a97d6a,
        0x9696a9566a9426a92f6a91b6a9086a8f56a8e16a8ce6a8bb6a8a86a8956a8826,
        0xa86f6a85c6a8496a8376a8246a8116a7ff6a7ec6a7da6a7c86a7b56a7a36a791,
        0x6a77f6a76d6a75b6a7496a7376a7256a7136a7016a6f06a6de6a6cd6a6bb6a6a,
        0xa6a6986a6876a6766a6646a6536a6426a6316a6206a60f6a5fe6a5ee6a5dd6a5,
        0xcc6a5bc6a5ab6a59a6a58a6a57a6a5696a5596a5496a5386a5286a5186a5086a,
        0x4f86a4e86a4d96a4c96a4b96a4a96a49a6a48a6a47b6a46b6a45c6a44c6a43d6,
        0xa42e6a41f6a4106a4016a3f26a3e36a3d46a3c56a3b66a3a76a3996a38a6a37c,
        0x6a36d6a35f6a3506a3426a3346a3256a3176a3096a2fb6a2ed6a2df6a2d16a2c,
        0x36a2b56a2a86a29a6a28c6a27f6a2716a2646a2566a2496a23c6a22f6a2216a2,
        0x146a2076a1fa6a1ed6a1e06a1d36a1c66a1ba6a1ad6a1a06a1946a1876a17b6a,
        0x16e6a1626a1566a1496a13d6a1316a1256a1196a10d6a1016a0f56a0e96a0dd6,
        0xa0d26a0c66a0ba6a0af6a0a36a0986a08d6a0816a0766a06b6a05f6a0546a049,
        0x6a03e6a0336a0286a01d6a0136a00869ffd69ff369fe869fdd69fd369fc969fb,
        0xe69fb469faa69f9f69f9569f8b69f8169f7769f6d69f6369f5969f5069f4669f,
        0x3c69f3369f2969f2069f1669f0d69f0369efa69ef169ee869edf69ed669ecc69,
        0xec469ebb69eb269ea969ea069e9869e8f69e8669e7e69e7569e6d69e6569e5c6,
        0x9e5469e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0c69e0469dfd69df5,
        0x69dee69de669ddf69dd769dd069dc969dc269dba69db369dac69da569d9e69d9,
        0x769d9169d8a69d8369d7c69d7669d6f69d6969d6269d5c69d5669d4f69d4969d,
        0x4369d3d69d3769d3169d2b69d2569d1f69d1a69d1469d0e69d0969d0369cfe69,
        0xcf869cf369ced69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbb6,
        0x9cb769cb269cae69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ff778fd478f8e78f2578e9d78df678d3278c5378b5c78a4e7892c787f9786b,
        0x7785677840b782a67813a77fc877e5277cd777b5b779dd77860776e177564773,
        0xe977270770f976f8576e1376ca676b3c769d67687476715765ba764647631276,
        0x1c47607a75f3475df275cb475b7b75a4575913757e5756bb7559575473753547,
        0x5238751217500d74efc74def74ce474bde74ada749da748dc747e2746ea745f6,
        0x7450474415743287423f741587407373f9173eb273dd573cfa73c2273b4c73a7,
        0x8739a6738d77380a7373e73675735ae734e97342573364732a4731e77312b730,
        0x7172fb872f0272e4c72d9972ce772c3772b8872adb72a3072986728dd7283672,
        0x790726ec72649725a77250772468723ca7232e72292721f872160720c8720327,
        0x1f9c71f0871e7571de471d5371cc371c3471ba771b1a71a8f71a047197b718f2,
        0x7186b717e47175e716d971655715d371550714cf7144f713cf71351712d37125,
        0x6711da7115e710e47106a70ff170f7970f0170e8b70e1570d9f70d2b70cb770c,
        0x4470bd170b6070aee70a7e70a0e7099f70931708c370856707e97077d7071270,
        0x6a77063d705d47056b705037049b70434703cd70367703027029d70238701d47,
        0x01717010e700ac7004a6ffe96ff886ff286fec86fe696fe0a6fdac6fd4e6fcf1,
        0x6fc946fc376fbdb6fb806fb256faca6fa706fa166f9bd6f9646f90c6f8b46f85,
        0xc6f8056f7ae6f7586f7026f6ac6f6576f6026f5ae6f55a6f5076f4b36f4616f4,
        0x0e6f3bc6f36a6f3196f2c86f2776f2276f1d76f1886f1386f0ea6f09b6f04d6e,
        0xfff6efb26ef646ef186eecb6ee7f6ee336ede76ed9c6ed516ed076ecbc6ec726,
        0xec296ebdf6eb966eb4e6eb056eabd6ea756ea2d6e9e66e99f6e9586e9126e8cc,
        0x6e8866e8406e7fb6e7b66e7716e72d6e6e86e6a46e6616e61d6e5da6e5976e55,
        0x46e5126e4d06e48e6e44c6e40b6e3c96e3886e3486e3076e2c76e2876e2476e2,
        0x086e1c96e18a6e14b6e10c6e0ce6e0906e0526e0146dfd76df996df5c6df206d,
        0xee36dea76de6b6de2f6ddf36ddb76dd7c6dd416dd066dccb6dc916dc576dc1d6,
        0xdbe36dba96db706db366dafd6dac46da8c6da536da1b6d9e36d9ab6d9736d93c,
        0x6d9046d8cd6d8966d8606d8296d7f26d7bc6d7866d7506d71b6d6e56d6b06d67,
        0xb6d6466d6116d5dc6d5a86d5736d53f6d50b6d4d76d4a46d4706d43d6d40a6d3,
        0xd76d3a46d3716d33f6d30c6d2da6d2a86d2766d2456d2136d1e26d1b16d1806d,
        0x14f6d11e6d0ed6d0bd6d08c6d05c6d02c6cffc6cfcd6cf9d6cf6e6cf3e6cf0f6,
        0xcee06ceb26ce836ce546ce266cdf86cdc96cd9c6cd6e6cd406cd126cce56ccb8,
        0x6cc8a6cc5d6cc316cc046cbd76cbab6cb7e6cb526cb266cafa6cace6caa36ca7,
        0x76ca4c6ca206c9f56c9ca6c99f6c9746c94a6c91f6c8f56c8ca6c8a06c8766c8,
        0x4c6c8226c7f96c7cf6c7a66c77c6c7536c72a6c7016c6d86c6af6c6876c65e6c,
        0x6366c60e6c5e66c5be6c5966c56e6c5466c51f6c4f76c4d06c4a86c4816c45a6,
        0xc4336c40d6c3e66c3bf6c3996c3736c34c6c3266c3006c2da6c2b46c28f6c269,
        0x6c2446c21e6c1f96c1d46c1af6c18a6c1656c1406c11b6c0f76c0d26c0ae6c08,
        0xa6c0656c0416c01d6bffa6bfd66bfb26bf8f6bf6b6bf486bf246bf016bede6be,
        0xbb6be986be766be536be306be0e6bdeb6bdc96bda76bd856bd636bd416bd1f6b,
        0xcfd6bcdc6bcba6bc996bc776bc566bc356bc146bbf36bbd26bbb16bb906bb6f6,
        0xbb4f6bb2e6bb0e6baee6bace6baad6ba8d6ba6d6ba4e6ba2e6ba0e6b9ef6b9cf,
        0x6b9b06b9906b9716b9526b9336b9146b8f56b8d66b8b76b8996b87a6b85c6b83,
        0xd6b81f6b8016b7e26b7c46b7a66b7886b76b6b74d6b72f6b7126b6f46b6d76b6,
        0xb96b69c6b67f6b6626b6456b6286b60b6b5ee6b5d16b5b56b5986b57c6b55f6b,
        0x5436b5276b50a6b4ee6b4d26b4b66b49b6b47f6b4636b4476b42c6b4106b3f56,
        0xb3da6b3be6b3a36b3886b36d6b3526b3376b31c6b3026b2e76b2cc6b2b26b297,
        0x6b27d6b2636b2486b22e6b2146b1fa6b1e06b1c66b1ad6b1936b1796b1606b14,
        0x66b12d6b1136b0fa6b0e16b0c86b0af6b0966b07d6b0646b04b6b0326b0196b0,
        0x016afe86afd06afb76af9f6af876af6f6af576af3e6af266af0f6aef76aedf6a,
        0xec76aeb06ae986ae806ae696ae526ae3a6ae236ae0c6adf56adde6adc76adb06,
        0xad996ad826ad6b6ad556ad3e6ad286ad116acfb6ace46acce6acb86aca26ac8c,
        0x6ac766ac606ac4a6ac346ac1e6ac096abf36abdd6abc86abb26ab9d6ab886ab7,
        0x26ab5d6ab486ab336ab1e6ab096aaf46aadf6aacb6aab66aaa16aa8d6aa786aa,
        0x646aa4f6aa3b6aa276aa136a9ff6a9eb6a9d66a9c36a9af6a99b6a9876a9736a,
        0x9606a94c6a9396a9256a9126a8fe6a8eb6a8d86a8c56a8b26a89e6a88b6a8796,
        0xa8666a8536a8406a82d6a81b6a8086a7f66a7e36a7d16a7be6a7ac6a79a6a788,
        0x6a7766a7646a7526a7406a72e6a71c6a70a6a6f96a6e76a6d56a6c46a6b26a6a,
        0x16a6906a67e6a66d6a65c6a64b6a63a6a6296a6186a6076a5f66a5e56a5d56a5,
        0xc46a5b36a5a36a5926a5826a5716a5616a5516a5416a5306a5206a5106a5006a,
        0x4f06a4e06a4d16a4c16a4b16a4a26a4926a4826a4736a4646a4546a4456a4366,
        0xa4266a4176a4086a3f96a3ea6a3db6a3cc6a3be6a3af6a3a06a3916a3836a374,
        0x6a3666a3576a3496a33b6a32c6a31e6a3106a3026a2f46a2e66a2d86a2ca6a2b,
        0xc6a2af6a2a16a2936a2866a2786a26b6a25d6a2506a2426a2356a2286a21b6a2,
        0x0e6a2016a1f46a1e76a1da6a1cd6a1c06a1b36a1a76a19a6a18e6a1816a1756a,
        0x1686a15c6a1506a1436a1376a12b6a11f6a1136a1076a0fb6a0ef6a0e36a0d86,
        0xa0cc6a0c06a0b56a0a96a09e6a0926a0876a07c6a0706a0656a05a6a04f6a044,
        0x6a0396a02e6a0236a0186a00d6a00369ff869fed69fe369fd869fce69fc369fb,
        0x969faf69fa569f9a69f9069f8669f7c69f7269f6869f5e69f5569f4b69f4169f,
        0x3769f2e69f2469f1b69f1169f0869eff69ef669eec69ee369eda69ed169ec869,
        0xebf69eb669ead69ea569e9c69e9369e8b69e8269e7a69e7169e6969e6069e586,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0869e0169df969df1,
        0x69dea69de269ddb69dd469dcc69dc569dbe69db769db069da969da269d9b69d9,
        0x469d8d69d8669d8069d7969d7369d6c69d6669d5f69d5969d5369d4c69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1c69d1769d1169d0b69d0669d0069cfb69,
        0xcf569cf069ceb69ce669ce069cdb69cd669cd169ccc69cc769cc369cbe69cb96,
        0x9cb469cb069cab69ca769ca269c9e69c9a69c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6369c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 196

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
        checkHeight grid (reachTick 135 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 196 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 196 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 196 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 196 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 196 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 196 :=
    (Slice.join 138687
        range430_0
        range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 135 196 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P196
