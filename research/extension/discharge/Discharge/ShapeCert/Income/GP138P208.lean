import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfc37bf0f7bdeb7bc647ba897b86f7b6177b39d7b1067ae5c7aba77a8f,
        0x37a6407a3917a0ea79e5179bc279943796d17946c7921678fd078d9778b6b789,
        0x4d7873d78538783407815477f7377d9e77bd377a127785d776af7750b7737077,
        0x1dd7705376ed076d5576be176a7576910767b07665776505763b876271761307,
        0x5ff475ebd75d8b75c5e75b3675a13758f3757d9756c2755b0754a17539775290,
        0x7518c7508d74f9074e9774da274caf74bc074ad3749ea74904748207473f7466,
        0x174585744ac743d57430174230741607409373fc873eff73e3973d7473cb273b,
        0xf173b3373a77739bc739037384c73797736e37363273582734d3734267337b73,
        0x2d27322a73183730de7303a72f9872ef772e5872dba72d1d72c8172be772b4e7,
        0x2ab772a207298b728f772864727d372742726b372624725977250b72480723f6,
        0x7236d722e57225e721d872152720ce7204b71fc971f4771ec771e4771dc971d4,
        0xb71cce71c5271bd671b5c71ae271a69719f17197a719037188d71818717a4717,
        0x30716bd7164b715da71569714f97148a7141b713ad7133f712d371267711fb71,
        0x19071126710bd7105470feb70f8370f1c70eb670e4f70dea70d8570d2170cbd7,
        0x0c5a70bf770b9570b3370ad270a7170a11709b270953708f47089670838707db,
        0x7077e70722706c67066b70610705b67055c70503704aa70451703f9703a17034,
        0xa702f37029d70247701f17019c70147700f37009f7004b6fff86ffa56ff536ff,
        0x016feaf6fe5e6fe0d6fdbd6fd6c6fd1c6fccd6fc7e6fc2f6fbe16fb936fb456f,
        0xaf86faab6fa5e6fa116f9c56f97a6f92e6f8e36f8996f84e6f8046f7ba6f7716,
        0xf7286f6df6f6966f64e6f6066f5be6f5776f5306f4e96f4a36f45c6f4176f3d1,
        0x6f38c6f3466f3026f2bd6f2796f2356f1f16f1ae6f16b6f1286f0e56f0a36f06,
        0x06f01f6efdd6ef9c6ef5a6ef1a6eed96ee996ee586ee196edd96ed996ed5a6ed,
        0x1b6ecdd6ec9e6ec606ec226ebe46eba76eb696eb2c6eaef6eab36ea766ea3a6e,
        0x9fe6e9c26e9876e94b6e9106e8d56e89b6e8606e8266e7ec6e7b26e7786e73f6,
        0xe7056e6cc6e6936e65b6e6226e5ea6e5b26e57a6e5426e50b6e4d36e49c6e465,
        0x6e42e6e3f86e3c16e38b6e3556e31f6e2ea6e2b46e27f6e24a6e2156e1e06e1a,
        0xb6e1776e1436e10f6e0db6e0a76e0736e0406e00d6dfda6dfa76df746df426df,
        0x0f6dedd6deab6de796de476de166dde46ddb36dd826dd516dd206dcef6dcbf6d,
        0xc8e6dc5e6dc2e6dbfe6dbcf6db9f6db706db406db116dae26dab36da856da566,
        0xda286d9f96d9cb6d99d6d96f6d9426d9146d8e76d8b96d88c6d85f6d8326d805,
        0x6d7d96d7ac6d7806d7546d7286d6fc6d6d06d6a46d6796d64d6d6226d5f76d5c,
        0xc6d5a16d5766d54c6d5216d4f76d4cc6d4a26d4786d44e6d4256d3fb6d3d26d3,
        0xa86d37f6d3566d32d6d3046d2db6d2b26d28a6d2616d2396d2116d1e96d1c16d,
        0x1996d1716d1496d1226d0fb6d0d36d0ac6d0856d05e6d0376d0116cfea6cfc36,
        0xcf9d6cf776cf516cf2a6cf056cedf6ceb96ce936ce6e6ce486ce236cdfe6cdd9,
        0x6cdb46cd8f6cd6a6cd456cd216ccfc6ccd86ccb46cc8f6cc6b6cc476cc246cc0,
        0x06cbdc6cbb96cb956cb726cb4e6cb2b6cb086cae56cac26caa06ca7d6ca5a6ca,
        0x386ca156c9f36c9d16c9af6c98d6c96b6c9496c9276c9066c8e46c8c36c8a16c,
        0x8806c85f6c83e6c81d6c7fc6c7db6c7ba6c79a6c7796c7596c7386c7186c6f86,
        0xc6d86c6b86c6986c6786c6586c6396c6196c5f96c5da6c5bb6c59c6c57c6c55d,
        0x6c53e6c51f6c5016c4e26c4c36c4a56c4866c4686c44a6c42b6c40d6c3ef6c3d,
        0x16c3b36c3966c3786c35a6c33d6c31f6c3026c2e46c2c76c2aa6c28d6c2706c2,
        0x536c2366c2196c1fd6c1e06c1c46c1a76c18b6c16e6c1526c1366c11a6c0fe6c,
        0x0e26c0c66c0aa6c08f6c0736c0586c03c6c0216c0066bfea6bfcf6bfb46bf996,
        0xbf7e6bf636bf496bf2e6bf136bef96bede6bec46bea96be8f6be756be5b6be41,
        0x6be276be0d6bdf36bdd96bdc06bda66bd8c6bd736bd596bd406bd276bd0e6bcf,
        0x56bcdb6bcc26bcaa6bc916bc786bc5f6bc476bc2e6bc156bbfd6bbe56bbcc6bb,
        0xb46bb9c6bb846bb6c6bb546bb3c6bb246bb0c6baf56badd6bac66baae6ba976b,
        0xa7f6ba686ba516ba3a6ba226ba0b6b9f56b9de6b9c76b9b06b9996b9836b96c6,
        0xb9566b93f6b9296b9126b8fc6b8e66b8d06b8ba6b8a46b88e6b8786b8626b84d,
        0x6b8376b8216b80c6b7f66b7e16b7cb6b7b66b7a16b78c6b7776b7626b74d6b73,
        0x86b7236b70e6b6f96b6e56b6d06b6bb6b6a76b6926b67e6b66a6b6566b6416b6,
        0x2d6b6196b6056b5f16b5dd6b5c96b5b66b5a26b58e6b57b6b5676b5546b5406b,
        0x52d6b51a6b5076b4f36b4e06b4cd6b4ba6b4a76b4946b4826b46f6b45c6b44a6,
        0xb4376b4246b4126b4006b3ed6b3db6b3c96b3b76b3a46b3926b3806b36e6b35d,
        0x6b34b6b3396b3276b3166b3046b2f26b2e16b2d06b2be6b2ad6b29c6b28a6b27,
        0x96b2686b2576b2466b2356b2246b2146b2036b1f26b1e26b1d16b1c16b1b06b1,
        0xa06b18f6b17f6b16f6b15f6b14e6b13e6b12e6b11e6b10f6b0ff6b0ef6b0df6b,
        0x0cf6b0c06b0b06b0a16b0916b0826b0736b0636b0546b0456b0366b0276b0186,
        0xb0096affa6afeb6afdc6afcd6afbf6afb06afa16af936af846af766af686af59,
        0x6af4b6af3d6af2f6af216af136af056aef76aee96aedb6aecd6aec06aeb26aea,
        0x46ae976ae896ae7c6ae6e6ae616ae546ae476ae396ae2c6ae1f6ae126ae056ad,
        0xf86adeb6addf6add26adc56adb96adac6ada06ad936ad876ad7a6ad6e6ad626a,
        0xd556ad496ad3d6ad316ad256ad196ad0d6ad016acf66acea6acde6acd36acc76,
        0xacbc6acb06aca56ac996ac8e6ac836ac786ac6c6ac616ac566ac4b6ac406ac36,
        0x6ac2b6ac206ac156ac0b6ac006abf56abeb6abe06abd66abcc6abc16abb76aba,
        0xd6aba36ab996ab8f6ab856ab7b6ab716ab676ab5d6ab546ab4a6ab406ab376ab,
        0x2d6ab246ab1b6ab116ab086aaff6aaf66aaec6aae36aada6aad16aac86aac06a,
        0xab76aaae6aaa56aa9d6aa946aa8c6aa836aa7b6aa726aa6a6aa626aa596aa516,
        0xaa496aa416aa396aa316aa296aa216aa1a6aa126aa0a6aa036a9fb6a9f46a9ec,
        0x6a9e56a9dd6a9d66a9cf6a9c86a9c16a9b96a9b26a9ab6a9a56a99e6a9976a99,
        0x06a9896a9836a97c6a9766a96f6a9696a9626a95c6a9566a9506a9496a9436a9,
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
        0x7bfe17bf687be7c7bd257bb737b9777b73e7b4d47b24b7afaa7acfa7aa467a79,
        0x27a4e17a23679f9779d0379a7d79804795997933c790ee78eaf78c7c78a57788,
        0x407863678438782467806077e8577cb577af07793577783775da7743b772a477,
        0x11676f9076e1176c9976b2a769c17685e76702765ad7645d76313761cf760907,
        0x5f5775e2375cf475bc975aa375982758657574c75638755287541b753127520d,
        0x7510c7500e74f1374e1c74d2874c3774b4974a5e7497674891747af746cf745f,
        0x274518744407436b74298741c7740f97402d73f6373e9c73dd673d1373c5173b,
        0x9273ad473a197395f738a7737f17373d7368a735d97352a7347c733d17332673,
        0x27d731d6731307308c72fe972f4772ea772e0872d6b72ccf72c3472b9b72b027,
        0x2a6b729d572941728ae7281b7278a726fa7266b725de72551724c57243b723b1,
        0x72329722a17221a72195721107208c7200a71f8871f0771e8771e0871d8971d0,
        0xc71c8f71c1471b9971b1f71aa571a2d719b57193e718c871853717de7176a716,
        0xf77168471612715a171531714c171452713e471376713097129d71231711c671,
        0x15b710f1710887101f70fb770f5070ee970e8270e1d70db770d5370cef70c8b7,
        0x0c2870bc670b6470b0270aa270a41709e17098270923708c57086770809707ad,
        0x70750706f4706997063e705e3705897052f704d67047d70425703cd703767031,
        0xf702c8702727021c701c7701727011d700c970075700226ffcf6ff7c6ff2a6fe,
        0xd86fe876fe356fde56fd946fd446fcf56fca56fc566fc086fbba6fb6c6fb1e6f,
        0xad16fa846fa386f9eb6f9a06f9546f9096f8be6f8736f8296f7df6f7956f74c6,
        0xf7036f6ba6f6726f62a6f5e26f59b6f5536f50c6f4c66f4806f4396f3f46f3ae,
        0x6f3696f3246f2df6f29b6f2576f2136f1cf6f18c6f1496f1066f0c46f0816f03,
        0xf6effe6efbc6ef7b6ef3a6eef96eeb96ee786ee386edf96edb96ed7a6ed3b6ec,
        0xfc6ecbd6ec7f6ec416ec036ebc56eb886eb4b6eb0e6ead16ea946ea586ea1c6e,
        0x9e06e9a46e9696e92e6e8f36e8b86e87d6e8436e8096e7cf6e7956e75b6e7226,
        0xe6e96e6b06e6776e63e6e6066e5ce6e5966e55e6e5266e4ef6e4b86e4816e44a,
        0x6e4136e3dd6e3a66e3706e33a6e3046e2cf6e29a6e2646e22f6e1fa6e1c66e19,
        0x16e15d6e1296e0f56e0c16e08d6e05a6e0266dff36dfc06df8e6df5b6df286de,
        0xf66dec46de926de606de2e6ddfd6ddcb6dd9a6dd696dd386dd086dcd76dca76d,
        0xc766dc466dc166dbe66dbb76db876db586db296dafa6dacb6da9c6da6d6da3f6,
        0xda106d9e26d9b46d9866d9586d92b6d8fd6d8d06d8a36d8766d8496d81c6d7ef,
        0x6d7c36d7966d76a6d73e6d7126d6e66d6ba6d68f6d6636d6386d60d6d5e16d5b,
        0x66d58c6d5616d5366d50c6d4e26d4b76d48d6d4636d43a6d4106d3e66d3bd6d3,
        0x936d36a6d3416d3186d2ef6d2c76d29e6d2756d24d6d2256d1fd6d1d56d1ad6d,
        0x1856d15d6d1366d10e6d0e76d0c06d0996d0726d04b6d0246cffd6cfd76cfb06,
        0xcf8a6cf646cf3e6cf176cef26cecc6cea66ce816ce5b6ce366ce106cdeb6cdc6,
        0x6cda16cd7c6cd586cd336cd0f6ccea6ccc66cca26cc7d6cc596cc356cc126cbe,
        0xe6cbca6cba76cb836cb606cb3d6cb1a6caf76cad46cab16ca8e6ca6c6ca496ca,
        0x276ca046c9e26c9c06c99e6c97c6c95a6c9386c9166c8f56c8d36c8b26c8916c,
        0x86f6c84e6c82d6c80c6c7eb6c7cb6c7aa6c7896c7696c7486c7286c7086c6e86,
        0xc6c86c6a86c6886c6686c6486c6296c6096c5ea6c5ca6c5ab6c58c6c56d6c54e,
        0x6c52f6c5106c4f16c4d36c4b46c4956c4776c4596c43a6c41c6c3fe6c3e06c3c,
        0x26c3a46c3876c3696c34b6c32e6c3106c2f36c2d66c2b96c29b6c27e6c2616c2,
        0x456c2286c20b6c1ee6c1d26c1b56c1996c17d6c1606c1446c1286c10c6c0f06c,
        0x0d46c0b86c09d6c0816c0656c04a6c02f6c0136bff86bfdd6bfc26bfa76bf8c6,
        0xbf716bf566bf3b6bf206bf066beeb6bed16beb76be9c6be826be686be4e6be34,
        0x6be1a6be006bde66bdcc6bdb36bd996bd806bd666bd4d6bd336bd1a6bd016bce,
        0x86bccf6bcb66bc9d6bc846bc6c6bc536bc3a6bc226bc096bbf16bbd96bbc06bb,
        0xa86bb906bb786bb606bb486bb306bb186bb016bae96bad16baba6baa26ba8b6b,
        0xa746ba5c6ba456ba2e6ba176ba006b9e96b9d26b9bb6b9a56b98e6b9776b9616,
        0xb94a6b9346b91e6b9076b8f16b8db6b8c56b8af6b8996b8836b86d6b8576b842,
        0x6b82c6b8166b8016b7eb6b7d66b7c16b7ab6b7966b7816b76c6b7576b7426b72,
        0xd6b7186b7046b6ef6b6da6b6c66b6b16b69d6b6886b6746b6606b64b6b6376b6,
        0x236b60f6b5fb6b5e76b5d36b5c06b5ac6b5986b5856b5716b55e6b54a6b5376b,
        0x5236b5106b4fd6b4ea6b4d76b4c46b4b16b49e6b48b6b4786b4656b4536b4406,
        0xb42e6b41b6b4096b3f66b3e46b3d26b3c06b3ad6b39b6b3896b3776b3656b354,
        0x6b3426b3306b31e6b30d6b2fb6b2ea6b2d86b2c76b2b66b2a46b2936b2826b27,
        0x16b2606b24f6b23e6b22d6b21c6b20b6b1fb6b1ea6b1d96b1c96b1b86b1a86b1,
        0x976b1876b1776b1676b1576b1466b1366b1266b1166b1076b0f76b0e76b0d76b,
        0x0c86b0b86b0a96b0996b08a6b07a6b06b6b05c6b04c6b03d6b02e6b01f6b0106,
        0xb0016aff26afe36afd56afc66afb76afa96af9a6af8c6af7d6af6f6af616af52,
        0x6af446af366af286af1a6af0c6aefe6aef06aee26aed46aec66aeb96aeab6ae9,
        0xe6ae906ae836ae756ae686ae5a6ae4d6ae406ae336ae266ae196ae0c6adff6ad,
        0xf26ade56add86adcc6adbf6adb26ada66ad996ad8d6ad806ad746ad686ad5c6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad076acfc6acf06ace46acd86accd6acc16,
        0xacb66acaa6ac9f6ac946ac886ac7d6ac726ac676ac5c6ac516ac466ac3b6ac30,
        0x6ac256ac1b6ac106ac056abfb6abf06abe66abdb6abd16abc76abbc6abb26aba,
        0x86ab9e6ab946ab8a6ab806ab766ab6c6ab626ab596ab4f6ab456ab3c6ab326ab,
        0x296ab1f6ab166ab0d6ab036aafa6aaf16aae86aadf6aad66aacd6aac46aabb6a,
        0xab26aaaa6aaa16aa986aa906aa876aa7f6aa766aa6e6aa666aa5e6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1e6aa166aa0e6aa066a9ff6a9f76a9f06a9e8,
        0x6a9e16a9da6a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xd6a9866a97f6a9796a9726a96c6a9656a95f6a9596a9536a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9236a91d6a9176a9126a90c6a9076a9016a8fc6a8f66a,
        0x8f16a8ec6a8e76a8e16a8dc6a8d76a8d26a8cd6a8c96a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88b6a8876a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8436a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8186a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 208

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
        checkHeight grid (reachTick 138 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 208 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 208 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 208 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 208 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P208
