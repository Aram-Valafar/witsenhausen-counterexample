import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbca7bb2c7ba2a7b8cf7b7267b5427b3227b0e07ae7e7ac077a9817a6f,
        0x97a46e7a1e479f5e79ce379a707980a795ae7935d7911a78ee578cbb78a9d788,
        0x8b786877848d7829f780bb77ee377d1577b5277998777e877640774a17730b77,
        0x17d76ff776e7876d0176b9176a28768c57676976613764c37637876234760f47,
        0x5fbb75e8675d5675c2b75b04759e2758c5757ab7569675585754787536e75269,
        0x751667506874f6d74e7574d8074c8e74ba074ab4749cc748e674803747237464,
        0x57456a74492743bc742e874217741487407c73fb173ee973e2373d5f73c9d73b,
        0xdd73b1f73a63739a9738f07383973785736d27362073571734c2734167336b73,
        0x2c27321a73174730cf7302b72f8972ee972e4a72dac72d0f72c7472bda72b417,
        0x2aaa72a147297f728eb72858727c772737726a7726197258c7250072475723eb,
        0x72362722da72254721ce72149720c57204271fbf71f3e71ebe71e3e71dc071d4,
        0x271cc571c4971bce71b5371ada71a61719e971972718fb71886718117179c717,
        0x29716b671644715d371562714f27148371414713a671339712cc71260711f571,
        0x18a71120710b67104d70fe570f7d70f1670eb070e4a70de470d7f70d1b70cb77,
        0x0c5470bf170b8f70b2e70acd70a6c70a0c709ac7094d708ef7089170833707d6,
        0x7077a7071d706c2706677060c705b270558704fe704a57044d703f57039d7034,
        0x6702ef7029970243701ed7019870143700ef7009b700476fff46ffa26ff4f6fe,
        0xfd6feac6fe5a6fe096fdb96fd696fd196fcc96fc7a6fc2c6fbdd6fb8f6fb426f,
        0xaf46faa76fa5b6fa0e6f9c26f9776f92b6f8e06f8956f84b6f8016f7b76f76e6,
        0xf7256f6dc6f6936f64b6f6036f5bb6f5746f52d6f4e66f4a06f45a6f4146f3ce,
        0x6f3896f3446f2ff6f2ba6f2766f2326f1ef6f1ab6f1686f1256f0e26f0a06f05,
        0xe6f01c6efdb6ef996ef586ef176eed76ee966ee566ee166edd76ed976ed586ed,
        0x196ecda6ec9c6ec5e6ec206ebe26eba46eb676eb2a6eaed6eab16ea746ea386e,
        0x9fc6e9c06e9856e9496e90e6e8d36e8996e85e6e8246e7ea6e7b06e7766e73d6,
        0xe7036e6ca6e6916e6596e6206e5e86e5b06e5786e5406e5096e4d26e49a6e463,
        0x6e42d6e3f66e3c06e38a6e3546e31e6e2e86e2b36e27d6e2486e2136e1de6e1a,
        0xa6e1756e1416e10d6e0d96e0a66e0726e03f6e00b6dfd86dfa56df736df406df,
        0x0e6dedc6dea96de786de466de146dde36ddb16dd806dd4f6dd1f6dcee6dcbd6d,
        0xc8d6dc5d6dc2d6dbfd6dbcd6db9e6db6e6db3f6db106dae16dab26da836da556,
        0xda266d9f86d9ca6d99c6d96e6d9406d9136d8e56d8b86d88b6d85e6d8316d804,
        0x6d7d86d7ab6d77f6d7536d7276d6fb6d6cf6d6a36d6786d64c6d6216d5f66d5c,
        0xb6d5a06d5756d54b6d5206d4f66d4cb6d4a16d4776d44d6d4246d3fa6d3d16d3,
        0xa76d37e6d3556d32c6d3036d2da6d2b16d2896d2606d2386d2106d1e86d1c06d,
        0x1986d1706d1496d1216d0fa6d0d26d0ab6d0846d05d6d0366d0106cfe96cfc36,
        0xcf9c6cf766cf506cf2a6cf046cede6ceb86ce936ce6d6ce486ce226cdfd6cdd8,
        0x6cdb36cd8e6cd696cd456cd206ccfc6ccd76ccb36cc8f6cc6b6cc476cc236cbf,
        0xf6cbdb6cbb86cb946cb716cb4e6cb2b6cb086cae56cac26ca9f6ca7c6ca5a6ca,
        0x376ca156c9f26c9d06c9ae6c98c6c96a6c9486c9276c9056c8e36c8c26c8a16c,
        0x87f6c85e6c83d6c81c6c7fb6c7da6c7ba6c7996c7786c7586c7386c7176c6f76,
        0xc6d76c6b76c6976c6776c6586c6386c6186c5f96c5da6c5ba6c59b6c57c6c55d,
        0x6c53e6c51f6c5006c4e16c4c36c4a46c4866c4676c4496c42b6c40d6c3ef6c3d,
        0x16c3b36c3956c3776c35a6c33c6c31f6c3016c2e46c2c76c2a96c28c6c26f6c2,
        0x526c2366c2196c1fc6c1e06c1c36c1a76c18a6c16e6c1526c1366c11a6c0fe6c,
        0x0e26c0c66c0aa6c08e6c0736c0576c03c6c0206c0056bfea6bfcf6bfb46bf996,
        0xbf7e6bf636bf486bf2d6bf136bef86bede6bec36bea96be8f6be756be5a6be40,
        0x6be266be0c6bdf36bdd96bdbf6bda66bd8c6bd736bd596bd406bd266bd0d6bcf,
        0x46bcdb6bcc26bca96bc906bc786bc5f6bc466bc2e6bc156bbfd6bbe46bbcc6bb,
        0xb46bb9c6bb846bb6c6bb546bb3c6bb246bb0c6baf46badd6bac56baae6ba966b,
        0xa7f6ba686ba506ba396ba226ba0b6b9f46b9dd6b9c66b9b06b9996b9826b96c6,
        0xb9556b93f6b9286b9126b8fc6b8e66b8d06b8ba6b8a46b88e6b8786b8626b84c,
        0x6b8376b8216b80b6b7f66b7e16b7cb6b7b66b7a16b78b6b7766b7616b74c6b73,
        0x76b7236b70e6b6f96b6e46b6d06b6bb6b6a76b6926b67e6b66a6b6556b6416b6,
        0x2d6b6196b6056b5f16b5dd6b5c96b5b66b5a26b58e6b57b6b5676b5546b5406b,
        0x52d6b51a6b5066b4f36b4e06b4cd6b4ba6b4a76b4946b4816b46f6b45c6b4496,
        0xb4376b4246b4126b3ff6b3ed6b3db6b3c96b3b66b3a46b3926b3806b36e6b35c,
        0x6b34b6b3396b3276b3156b3046b2f26b2e16b2cf6b2be6b2ad6b29b6b28a6b27,
        0x96b2686b2576b2466b2356b2246b2146b2036b1f26b1e16b1d16b1c06b1b06b1,
        0xa06b18f6b17f6b16f6b15e6b14e6b13e6b12e6b11e6b10e6b0ff6b0ef6b0df6b,
        0x0cf6b0c06b0b06b0a16b0916b0826b0726b0636b0546b0456b0366b0276b0186,
        0xb0096affa6afeb6afdc6afcd6afbf6afb06afa16af936af846af766af686af59,
        0x6af4b6af3d6af2f6af216af136af056aef76aee96aedb6aecd6aebf6aeb26aea,
        0x46ae976ae896ae7c6ae6e6ae616ae546ae466ae396ae2c6ae1f6ae126ae056ad,
        0xf86adeb6addf6add26adc56adb96adac6ad9f6ad936ad876ad7a6ad6e6ad626a,
        0xd556ad496ad3d6ad316ad256ad196ad0d6ad016acf66acea6acde6acd36acc76,
        0xacbc6acb06aca56ac996ac8e6ac836ac786ac6c6ac616ac566ac4b6ac406ac35,
        0x6ac2b6ac206ac156ac0b6ac006abf56abeb6abe06abd66abcc6abc16abb76aba,
        0xd6aba36ab996ab8f6ab856ab7b6ab716ab676ab5d6ab546ab4a6ab406ab376ab,
        0x2d6ab246ab1b6ab116ab086aaff6aaf56aaec6aae36aada6aad16aac86aac06a,
        0xab76aaae6aaa56aa9d6aa946aa8c6aa836aa7b6aa726aa6a6aa626aa596aa516,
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
        0x7bbe57bb7b7baaa7b97b7b7f77b6307b42e7b1fc7afa97ad3c7aabe7a8377a5a,
        0xd7a3227a09b79e1b79ba479937796d7794807923778ffb78dcc78ba878990787,
        0x857858678392781aa77fcc77df977c3177a72778bd777117756e773d47724277,
        0x0b876f3676dbb76c4776ada7697576815766bc765697641c762d576193760567,
        0x5f1f75ded75cbf75b9675a727595275837757207560d754fe753f2752eb751e7,
        0x750e674fe974ef074df974d0674c1674b2974a3f749587487474792746b3745d,
        0x7744fd74426743517427f741af740e17401673f4d73e8573dc073cfd73c3c73b,
        0x7d73ac073a057394c73894737df7372b73678735c8735197346c733c07331673,
        0x26d731c6731217307d72fda72f3972e9972dfa72d5d72cc172c2772b8d72af57,
        0x2a5f729c972935728a17280f7277e726ef72660725d272546724ba72430723a7,
        0x7231e72297722107218b72106720837200071f7f71efe71e7e71dff71d8171d0,
        0x371c8771c0b71b9071b1671a9d71a25719ad71936718c07184b717d671762716,
        0xef7167d7160b7159a7152a714ba7144b713dd7136f71302712967122a711bf71,
        0x155710eb710827101970fb170f4a70ee370e7d70e1770db270d4d70ce970c867,
        0x0c2370bc070b5e70afd70a9c70a3c709dc7097d7091e708c07086270805707a8,
        0x7074b706ef7069470639705df705857052b704d27047970421703c9703717031,
        0xa702c47026e70218701c37016e70119700c5700717001e6ffcb6ff786ff266fe,
        0xd46fe836fe326fde16fd916fd416fcf16fca26fc536fc046fbb66fb686fb1b6f,
        0xace6fa816fa346f9e86f99c6f9516f9066f8bb6f8706f8266f7dc6f7926f7496,
        0xf7006f6b76f66f6f6276f5df6f5986f5516f50a6f4c36f47d6f4376f3f16f3ab,
        0x6f3666f3216f2dd6f2986f2546f2106f1cd6f18a6f1476f1046f0c16f07f6f03,
        0xd6effb6efba6ef796ef386eef76eeb66ee766ee366edf66edb76ed786ed396ec,
        0xfa6ecbb6ec7d6ec3f6ec016ebc36eb866eb496eb0c6eacf6ea926ea566ea1a6e,
        0x9de6e9a26e9676e92c6e8f16e8b66e87b6e8416e8076e7cd6e7936e7596e7206,
        0xe6e76e6ae6e6756e63d6e6046e5cc6e5946e55c6e5256e4ed6e4b66e47f6e448,
        0x6e4116e3db6e3a56e36f6e3396e3036e2cd6e2986e2636e22e6e1f96e1c46e19,
        0x06e15b6e1276e0f36e0bf6e08c6e0586e0256dff26dfbf6df8c6df596df276de,
        0xf56dec26de906de5f6de2d6ddfb6ddca6dd996dd686dd376dd066dcd66dca56d,
        0xc756dc456dc156dbe56dbb56db866db576db276daf86dac96da9b6da6c6da3d6,
        0xda0f6d9e16d9b36d9856d9576d92a6d8fc6d8cf6d8a26d8746d8476d81b6d7ee,
        0x6d7c16d7956d7696d73d6d7116d6e56d6b96d68e6d6626d6376d60b6d5e06d5b,
        0x56d58b6d5606d5356d50b6d4e16d4b66d48c6d4626d4396d40f6d3e56d3bc6d3,
        0x936d3696d3406d3176d2ee6d2c66d29d6d2756d24c6d2246d1fc6d1d46d1ac6d,
        0x1846d15c6d1356d10d6d0e66d0bf6d0986d0716d04a6d0236cffc6cfd66cfaf6,
        0xcf896cf636cf3d6cf176cef16cecb6cea56ce806ce5a6ce356ce106cdea6cdc5,
        0x6cda16cd7c6cd576cd326cd0e6cce96ccc56cca16cc7d6cc596cc356cc116cbe,
        0xd6cbca6cba66cb836cb5f6cb3c6cb196caf66cad36cab06ca8e6ca6b6ca486ca,
        0x266ca046c9e16c9bf6c99d6c97b6c9596c9376c9166c8f46c8d36c8b16c8906c,
        0x86f6c84e6c82d6c80c6c7eb6c7ca6c7a96c7896c7686c7486c7286c7076c6e76,
        0xc6c76c6a76c6876c6676c6486c6286c6096c5e96c5ca6c5ab6c58b6c56c6c54d,
        0x6c52e6c50f6c4f16c4d26c4b36c4956c4776c4586c43a6c41c6c3fe6c3e06c3c,
        0x26c3a46c3866c3686c34b6c32d6c3106c2f36c2d56c2b86c29b6c27e6c2616c2,
        0x446c2276c20b6c1ee6c1d16c1b56c1986c17c6c1606c1446c1286c10c6c0f06c,
        0x0d46c0b86c09c6c0816c0656c04a6c02e6c0136bff86bfdc6bfc16bfa66bf8b6,
        0xbf706bf556bf3b6bf206bf056beeb6bed16beb66be9c6be826be676be4d6be33,
        0x6be196be006bde66bdcc6bdb26bd996bd7f6bd666bd4c6bd336bd1a6bd016bce,
        0x86bccf6bcb66bc9d6bc846bc6b6bc536bc3a6bc216bc096bbf16bbd86bbc06bb,
        0xa86bb906bb786bb606bb486bb306bb186bb006bae96bad16bab96baa26ba8b6b,
        0xa736ba5c6ba456ba2e6ba176ba006b9e96b9d26b9bb6b9a46b98e6b9776b9616,
        0xb94a6b9346b91d6b9076b8f16b8db6b8c56b8af6b8996b8836b86d6b8576b841,
        0x6b82c6b8166b8016b7eb6b7d66b7c16b7ab6b7966b7816b76c6b7576b7426b72,
        0xd6b7186b7036b6ef6b6da6b6c56b6b16b69c6b6886b6746b65f6b64b6b6376b6,
        0x236b60f6b5fb6b5e76b5d36b5bf6b5ac6b5986b5846b5716b55d6b54a6b5376b,
        0x5236b5106b4fd6b4ea6b4d76b4c46b4b16b49e6b48b6b4786b4656b4536b4406,
        0xb42d6b41b6b4096b3f66b3e46b3d26b3bf6b3ad6b39b6b3896b3776b3656b353,
        0x6b3426b3306b31e6b30d6b2fb6b2ea6b2d86b2c76b2b56b2a46b2936b2826b27,
        0x16b2606b24f6b23e6b22d6b21c6b20b6b1fa6b1ea6b1d96b1c96b1b86b1a86b1,
        0x976b1876b1776b1676b1566b1466b1366b1266b1166b1066b0f76b0e76b0d76b,
        0x0c86b0b86b0a86b0996b0896b07a6b06b6b05c6b04c6b03d6b02e6b01f6b0106,
        0xb0016aff26afe36afd56afc66afb76afa96af9a6af8c6af7d6af6f6af606af52,
        0x6af446af366af286af1a6af0c6aefe6aef06aee26aed46aec66aeb96aeab6ae9,
        0xd6ae906ae826ae756ae686ae5a6ae4d6ae406ae336ae266ae196ae0c6adff6ad,
        0xf26ade56add86adcc6adbf6adb26ada66ad996ad8d6ad806ad746ad686ad5b6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad076acfc6acf06ace46acd86accd6acc16,
        0xacb66acaa6ac9f6ac946ac886ac7d6ac726ac676ac5c6ac516ac466ac3b6ac30,
        0x6ac256ac1b6ac106ac056abfb6abf06abe66abdb6abd16abc66abbc6abb26aba,
        0x86ab9e6ab946ab8a6ab806ab766ab6c6ab626ab586ab4f6ab456ab3c6ab326ab,
        0x296ab1f6ab166ab0d6ab036aafa6aaf16aae86aadf6aad66aacd6aac46aabb6a,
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

private def grid := tile 138 207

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
        checkHeight grid (reachTick 138 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 207 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 207 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 207 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 207 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 207 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P207
