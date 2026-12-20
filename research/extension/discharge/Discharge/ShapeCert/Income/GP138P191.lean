import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bf977be377bbe77b8b77b4b77afd77aa177a39779c577945778b97782,
        0x477784776da776287756e774ac773e47731577240771667708876fa576ebe76d,
        0xd476ce876bf976b0876a15769207682b767357663e7654776450763597626276,
        0x16b7607675f8175e8c75d9975ca775bb675ac6759d7758eb757ff757157562c7,
        0x55457545f7537b75299751b8750d974ffc74f2074e4674d6e74c9874bc374af0,
        0x74a1f7494f74881747b5746ea746217455a74494743d07430e7424d7418e740d,
        0x07401473f5a73ea073de973d3373c7e73bcb73b1973a69739ba7390d73861737,
        0xb67370c73664735be7351873474733d17332f7328f731ef73151730b47301972,
        0xf7e72ee572e4d72db672d1f72c8b72bf772b6472ad272a41729b272923728957,
        0x28097277d726f272668725df72557724d07244a723c572341722bd7223b721b9,
        0x72138720b87203971fba71f3d71ec071e4471dc971d4e71cd471c5c71be371b6,
        0xc71af571a7f71a0a7199571921718ae7183b717ca71758716e87167871609715,
        0x9a7152c714bf71452713e67137a71310712a57123c711d37116a711027109b71,
        0x03470fcd70f6870f0370e9e70e3a70dd670d7370d1070cae70c4d70bec70b8b7,
        0x0b2b70acc70a6d70a0e709b070952708f5708997083c707e1707857072a706d0,
        0x706767061c705c37056a70512704ba704637040c703b57035f70309702b47025,
        0xf7020a701b6701627010f700bc70069700166ffc56ff736ff226fed16fe806fe,
        0x306fde06fd916fd426fcf36fca56fc576fc096fbbb6fb6e6fb226fad56fa896f,
        0xa3d6f9f26f9a76f95c6f9116f8c76f87d6f8346f7ea6f7a26f7596f7106f6c86,
        0xf6816f6396f5f26f5ab6f5646f51e6f4d86f4926f44d6f4076f3c26f37e6f339,
        0x6f2f56f2b16f26e6f22a6f1e76f1a46f1626f11f6f0dd6f09b6f05a6f0186efd,
        0x76ef966ef566ef166eed56ee966ee566ee166edd76ed986ed5a6ed1b6ecdd6ec,
        0x9f6ec616ec246ebe66eba96eb6c6eb2f6eaf36eab76ea7b6ea3f6ea036e9c86e,
        0x98d6e9526e9176e8dc6e8a26e8686e82e6e7f46e7bb6e7816e7486e70f6e6d66,
        0xe69e6e6656e62d6e5f56e5bd6e5866e54e6e5176e4e06e4a96e4736e43c6e406,
        0x6e3d06e39a6e3646e32e6e2f96e2c46e28f6e25a6e2256e1f16e1bc6e1886e15,
        0x46e1206e0ec6e0b96e0866e0526e01f6dfed6dfba6df876df556df236def16de,
        0xbf6de8d6de5c6de2a6ddf96ddc86dd976dd666dd356dd056dcd56dca46dc746d,
        0xc446dc156dbe56dbb66db866db576db286daf96dacb6da9c6da6e6da3f6da116,
        0xd9e36d9b56d9886d95a6d92d6d8ff6d8d26d8a56d8786d84c6d81f6d7f26d7c6,
        0x6d79a6d76e6d7426d7166d6ea6d6bf6d6936d6686d63d6d6126d5e76d5bc6d59,
        0x16d5676d53c6d5126d4e86d4be6d4946d46a6d4406d4176d3ed6d3c46d39b6d3,
        0x726d3496d3206d2f76d2cf6d2a66d27e6d2566d22d6d2056d1de6d1b66d18e6d,
        0x1676d13f6d1186d0f16d0c96d0a26d07c6d0556d02e6d0086cfe16cfbb6cf956,
        0xcf6e6cf486cf226cefd6ced76ceb16ce8c6ce676ce416ce1c6cdf76cdd26cdad,
        0x6cd886cd646cd3f6cd1b6ccf76ccd26ccae6cc8a6cc666cc426cc1f6cbfb6cbd,
        0x76cbb46cb916cb6d6cb4a6cb276cb046cae16cabf6ca9c6ca796ca576ca356ca,
        0x126c9f06c9ce6c9ac6c98a6c9686c9476c9256c9036c8e26c8c16c89f6c87e6c,
        0x85d6c83c6c81b6c7fa6c7da6c7b96c7996c7786c7586c7386c7176c6f76c6d76,
        0xc6b76c6986c6786c6586c6396c6196c5fa6c5da6c5bb6c59c6c57d6c55e6c53f,
        0x6c5206c5026c4e36c4c46c4a66c4886c4696c44b6c42d6c40f6c3f16c3d36c3b,
        0x56c3976c37a6c35c6c33f6c3216c3046c2e76c2ca6c2ac6c28f6c2726c2566c2,
        0x396c21c6c2006c1e36c1c76c1aa6c18e6c1726c1556c1396c11d6c1016c0e66c,
        0x0ca6c0ae6c0936c0776c05c6c0406c0256c00a6bfee6bfd36bfb86bf9d6bf826,
        0xbf686bf4d6bf326bf186befd6bee36bec86beae6be946be7a6be606be466be2c,
        0x6be126bdf86bdde6bdc56bdab6bd926bd786bd5f6bd466bd2c6bd136bcfa6bce,
        0x16bcc86bcaf6bc966bc7e6bc656bc4c6bc346bc1b6bc036bbeb6bbd26bbba6bb,
        0xa26bb8a6bb726bb5a6bb426bb2b6bb136bafb6bae46bacc6bab56ba9d6ba866b,
        0xa6f6ba576ba406ba296ba126b9fb6b9e46b9ce6b9b76b9a06b98a6b9736b95d6,
        0xb9466b9306b91a6b9036b8ed6b8d76b8c16b8ab6b8956b87f6b86a6b8546b83e,
        0x6b8296b8136b7fe6b7e86b7d36b7be6b7a86b7936b77e6b7696b7546b73f6b72,
        0xa6b7166b7016b6ec6b6d86b6c36b6af6b69a6b6866b6726b65d6b6496b6356b6,
        0x216b60d6b5f96b5e56b5d16b5be6b5aa6b5966b5836b56f6b55c6b5496b5356b,
        0x5226b50f6b4fc6b4e86b4d56b4c26b4b06b49d6b48a6b4776b4646b4526b43f6,
        0xb42d6b41a6b4086b3f66b3e36b3d16b3bf6b3ad6b39b6b3896b3776b3656b353,
        0x6b3416b3306b31e6b30c6b2fb6b2e96b2d86b2c76b2b56b2a46b2936b2826b27,
        0x16b2606b24f6b23e6b22d6b21c6b20b6b1fb6b1ea6b1da6b1c96b1b96b1a86b1,
        0x986b1886b1776b1676b1576b1476b1376b1276b1176b1076b0f76b0e86b0d86b,
        0x0c86b0b96b0a96b09a6b08a6b07b6b06c6b05d6b04d6b03e6b02f6b0206b0116,
        0xb0026aff36afe56afd66afc76afb96afaa6af9b6af8d6af7e6af706af626af54,
        0x6af456af376af296af1b6af0d6aeff6aef16aee36aed66aec86aeba6aead6ae9,
        0xf6ae926ae846ae776ae696ae5c6ae4f6ae426ae356ae276ae1a6ae0d6ae016ad,
        0xf46ade76adda6adcd6adc16adb46ada86ad9b6ad8f6ad826ad766ad6a6ad5d6a,
        0xd516ad456ad396ad2d6ad216ad156ad096acfe6acf26ace66acdb6accf6acc36,
        0xacb86acad6aca16ac966ac8b6ac7f6ac746ac696ac5e6ac536ac486ac3d6ac32,
        0x6ac286ac1d6ac126ac076abfd6abf26abe86abdd6abd36abc96abbf6abb46aba,
        0xa6aba06ab966ab8c6ab826ab786ab6e6ab656ab5b6ab516ab486ab3e6ab346ab,
        0x2b6ab226ab186ab0f6ab066aafc6aaf36aaea6aae16aad86aacf6aac66aabe6a,
        0xab56aaac6aaa36aa9b6aa926aa8a6aa816aa796aa706aa686aa606aa586aa506,
        0xaa486aa3f6aa386aa306aa286aa206aa186aa106aa096aa016a9fa6a9f26a9eb,
        0x6a9e36a9dc6a9d56a9cd6a9c66a9bf6a9b86a9b16a9aa6a9a36a99c6a9966a98,
        0xf6a9886a9826a97b6a9756a96e6a9686a9616a95b6a9556a94f6a9486a9426a9,
        0x3c6a9366a9306a92b6a9256a91f6a9196a9146a90e6a9096a9036a8fe6a8f86a,
        0x8f36a8ee6a8e86a8e36a8de6a8d96a8d46a8cf6a8ca6a8c66a8c16a8bc6a8b86,
        0xa8b36a8ae6a8aa6a8a66a8a16a89d6a8996a8946a8906a88c6a8886a8846a880,
        0x6a87c6a8796a8756a8716a86e6a86a6a8676a8636a8606a85c6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83b6a8396a8366a8346a8316a8,
        0x2f6a82c6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfc77bee77bd077ba577b6b77b2477acf77a6d779ff77985778ff7786e777d,
        0x37772f77681775ca7750d774477737c772aa771d2770f67701676f3176e4976d,
        0x5e76c7076b8076a8d7699a768a5767af766b9765c2764cb763d3762dd761e676,
        0x0f075ffa75f0675e1275d1f75c2e75b3d75a4e7596075874757897569f755b77,
        0x54d1753ec7530975228751487506a74f8d74eb374dda74d0374c2d74b5974a87,
        0x749b6748e87481a7474f74685745bd744f7744327436f742ad741ed7412f7407,
        0x273fb673efd73e4473d8d73cd873c2473b7273ac173a1173963738b67380b737,
        0x61736b8736117356a734c57342273380732df7323f731a0731037306672fcb72,
        0xf3172e9872e0172d6a72cd572c4072bad72b1b72a89729f97296a728dc7284f7,
        0x27c272737726ad726247259b725147248d7240772383722ff7227c721fa72178,
        0x720f87207871ff971f7b71efe71e8271e0671d8b71d1171c9871c1f71ba771b3,
        0x071aba71a44719cf7195b718e771875718027179171720716b071640715d1715,
        0x63714f5714887141c713b071345712da71270712077119e71136710ce7106771,
        0x00070f9a70f3570ed070e6c70e0870da470d4270cdf70c7e70c1c70bbc70b5b7,
        0x0afb70a9c70a3d709df7098170924708c77086a7080e707b370758706fd706a3,
        0x70649705f0705977053e704e67048f70437703e07038a70334702de702897023,
        0x4701e07018c70138700e570092700406ffed6ff9c6ff4a6fef96fea86fe586fe,
        0x086fdb96fd696fd1a6fccc6fc7e6fc306fbe26fb956fb486fafb6faaf6fa636f,
        0xa186f9cc6f9816f9376f8ec6f8a26f8596f80f6f7c66f77d6f7356f6ec6f6a46,
        0xf65d6f6156f5ce6f5886f5416f4fb6f4b56f46f6f42a6f3e56f3a06f35b6f317,
        0x6f2d36f28f6f24c6f2096f1c66f1836f1406f0fe6f0bc6f07a6f0396eff86efb,
        0x76ef766ef366eef56eeb56ee766ee366edf76edb86ed796ed3a6ecfc6ecbe6ec,
        0x806ec426ec056ebc86eb8b6eb4e6eb116ead56ea996ea5d6ea216e9e66e9aa6e,
        0x96f6e9346e8fa6e8bf6e8856e84b6e8116e7d76e79e6e7656e72c6e6f36e6ba6,
        0xe6826e6496e6116e5d96e5a26e56a6e5336e4fc6e4c56e48e6e4576e4216e3eb,
        0x6e3b56e37f6e3496e3146e2de6e2a96e2746e23f6e20b6e1d66e1a26e16e6e13,
        0xa6e1066e0d36e09f6e06c6e0396e0066dfd36dfa16df6e6df3c6df0a6ded86de,
        0xa66de746de436de116dde06ddaf6dd7e6dd4e6dd1d6dced6dcbc6dc8c6dc5c6d,
        0xc2d6dbfd6dbcd6db9e6db6f6db406db116dae26dab36da856da576da286d9fa6,
        0xd9cc6d99f6d9716d9436d9166d8e96d8bc6d88f6d8626d8356d8096d7dc6d7b0,
        0x6d7846d7586d72c6d7006d6d46d6a96d67e6d6526d6276d5fc6d5d16d5a76d57,
        0xc6d5526d5276d4fd6d4d36d4a96d47f6d4556d42c6d4026d3d96d3b06d3866d3,
        0x5d6d3346d30c6d2e36d2ba6d2926d26a6d2426d2196d1f26d1ca6d1a26d17a6d,
        0x1536d12b6d1046d0dd6d0b66d08f6d0686d0416d01b6cff46cfce6cfa86cf816,
        0xcf5b6cf356cf106ceea6cec46ce9f6ce796ce546ce2f6ce0a6cde56cdc06cd9b,
        0x6cd766cd526cd2d6cd096cce46ccc06cc9c6cc786cc546cc306cc0d6cbe96cbc,
        0x66cba26cb7f6cb5c6cb396cb166caf36cad06caad6ca8b6ca686ca466ca236ca,
        0x016c9df6c9bd6c99b6c9796c9576c9366c9146c8f36c8d16c8b06c88f6c86e6c,
        0x84d6c82c6c80b6c7ea6c7c96c7a96c7886c7686c7486c7276c7076c6e76c6c76,
        0xc6a76c6886c6686c6486c6296c6096c5ea6c5cb6c5ac6c58c6c56d6c54f6c530,
        0x6c5116c4f26c4d46c4b56c4976c4786c45a6c43c6c41e6c4006c3e26c3c46c3a,
        0x66c3896c36b6c34d6c3306c3136c2f56c2d86c2bb6c29e6c2816c2646c2476c2,
        0x2b6c20e6c1f16c1d56c1b86c19c6c1806c1646c1476c12b6c10f6c0f46c0d86c,
        0x0bc6c0a06c0856c0696c04e6c0326c0176bffc6bfe16bfc66bfab6bf906bf756,
        0xbf5a6bf406bf256bf0a6bef06bed66bebb6bea16be876be6d6be536be396be1f,
        0x6be056bdeb6bdd26bdb86bd9e6bd856bd6c6bd526bd396bd206bd076bcee6bcd,
        0x56bcbc6bca36bc8a6bc716bc596bc406bc286bc0f6bbf76bbdf6bbc66bbae6bb,
        0x966bb7e6bb666bb4e6bb366bb1f6bb076baef6bad86bac06baa96ba926ba7a6b,
        0xa636ba4c6ba356ba1e6ba076b9f06b9d96b9c26b9ac6b9956b97e6b9686b9516,
        0xb93b6b9256b90e6b8f86b8e26b8cc6b8b66b8a06b88a6b8746b85f6b8496b833,
        0x6b81e6b8086b7f36b7de6b7c86b7b36b79e6b7896b7746b75f6b74a6b7356b72,
        0x06b70b6b6f76b6e26b6cd6b6b96b6a46b6906b67c6b6686b6536b63f6b62b6b6,
        0x176b6036b5ef6b5db6b5c86b5b46b5a06b58d6b5796b5666b5526b53f6b52c6b,
        0x5186b5056b4f26b4df6b4cc6b4b96b4a66b4936b4806b46e6b45b6b4496b4366,
        0xb4236b4116b3ff6b3ec6b3da6b3c86b3b66b3a46b3926b3806b36e6b35c6b34a,
        0x6b3396b3276b3156b3046b2f26b2e16b2cf6b2be6b2ad6b29c6b28a6b2796b26,
        0x86b2576b2466b2356b2256b2146b2036b1f26b1e26b1d16b1c16b1b06b1a06b1,
        0x906b17f6b16f6b15f6b14f6b13f6b12f6b11f6b10f6b0ff6b0f06b0e06b0d06b,
        0x0c16b0b16b0a26b0926b0836b0736b0646b0556b0466b0376b0286b0196b00a6,
        0xaffb6afec6afdd6afce6afc06afb16afa36af946af866af776af696af5b6af4c,
        0x6af3e6af306af226af146af066aef86aeea6aedd6aecf6aec16aeb36aea66ae9,
        0x86ae8b6ae7d6ae706ae636ae556ae486ae3b6ae2e6ae216ae146ae076adfa6ad,
        0xed6ade06add46adc76adba6adae6ada16ad956ad896ad7c6ad706ad646ad576a,
        0xd4b6ad3f6ad336ad276ad1b6ad0f6ad046acf86acec6ace06acd56acc96acbe6,
        0xacb26aca76ac9b6ac906ac856ac7a6ac6f6ac646ac596ac4e6ac436ac386ac2d,
        0x6ac226ac176ac0d6ac026abf86abed6abe36abd86abce6abc46abb96abaf6aba,
        0x56ab9b6ab916ab876ab7d6ab736ab696ab606ab566ab4c6ab436ab396ab306ab,
        0x266ab1d6ab146ab0a6ab016aaf86aaef6aae66aadd6aad46aacb6aac26aab96a,
        0xab06aaa86aa9f6aa966aa8e6aa856aa7d6aa756aa6c6aa646aa5c6aa546aa4c6,
        0xaa436aa3b6aa346aa2c6aa246aa1c6aa146aa0d6aa056a9fd6a9f66a9ee6a9e7,
        0x6a9e06a9d86a9d16a9ca6a9c36a9bc6a9b56a9ae6a9a76a9a06a9996a9926a98,
        0xc6a9856a97e6a9786a9716a96b6a9646a95e6a9586a9526a94b6a9456a93f6a9,
        0x396a9336a92d6a9286a9226a91c6a9166a9116a90b6a9066a9006a8fb6a8f66a,
        0x8f06a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c36a8bf6a8ba6a8b56,
        0xa8b16a8ac6a8a86a8a36a89f6a89b6a8966a8926a88e6a88a6a8866a8826a87e,
        0x6a87b6a8776a8736a86f6a86c6a8686a8656a8616a85e6a85b6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8326a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 191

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
        checkHeight grid (reachTick 138 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 191 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 191 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 191 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 191 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 191 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 191 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P191
