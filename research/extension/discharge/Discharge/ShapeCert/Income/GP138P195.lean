import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bf478bd178b9678b4478adc78a60789ce7892b78875787ae786d8785f,
        0x47850378407782ff781ef780d777fb877e9377d6877c3a77b09779d57789e777,
        0x667762e774f5773bc772837714b7701476edf76dab76c7976b4876a1b768ef76,
        0x7c57669f7657a76458763397621d7610375fec75ed875dc775cb875bad75aa37,
        0x599d75899757997569a7559f754a6753af752bc751cb750dc74ff074f0674e1f,
        0x74d3a74c5874b7774a9a749be748e47480d747387466574594744c5743f87432,
        0xe742647419e740d97401573f5473e9473dd773d1a73c6073ba773af073a3b739,
        0x87738d57382573776736c87361c73571734c8734217337a732d5732327319073,
        0x0ef7304f72fb172f1472e7872ddd72d4472cac72c1572b7f72aea72a57729c47,
        0x2933728a37281472785726f87266c725e172557724ce72446723bf72338722b3,
        0x7222f721ab72129720a77202671fa671f2771ea971e2b71dae71d3371cb871c3,
        0xd71bc471b4b71ad371a5c719e671970718fb7188771813717a17172e716bd716,
        0x4c715dc7156d714fe7149071422713b671349712de71273712087119f7113571,
        0x0cd7106570ffe70f9770f3070ecb70e6670e0170d9d70d3970cd670c7470c127,
        0x0bb070b4f70aef70a8f70a30709d17097270914708b77085a707fd707a170746,
        0x706ea7069070635705dc7058270529704d17047970421703ca703737031d702c,
        0x7702717021c701c7701737011f700cb70078700256ffd26ff806ff2f6fedd6fe,
        0x8c6fe3c6fdeb6fd9b6fd4c6fcfd6fcae6fc5f6fc116fbc36fb766fb296fadc6f,
        0xa906fa436f9f86f9ac6f9616f9166f8cc6f8816f8376f7ee6f7a46f75b6f7136,
        0xf6ca6f6826f63b6f5f36f5ac6f5656f51e6f4d86f4926f44c6f4066f3c16f37c,
        0x6f3386f2f36f2af6f26b6f2286f1e46f1a16f15e6f11c6f0d96f0976f0556f01,
        0x46efd36ef926ef516ef106eed06ee906ee506ee106edd16ed926ed536ed146ec,
        0xd66ec986ec5a6ec1c6ebdf6eba16eb646eb276eaeb6eaae6ea726ea366e9fa6e,
        0x9bf6e9836e9486e90d6e8d36e8986e85e6e8246e7ea6e7b06e7776e73e6e7046,
        0xe6cc6e6936e65a6e6226e5ea6e5b26e57a6e5436e50c6e4d46e49d6e4676e430,
        0x6e3fa6e3c36e38d6e3586e3226e2ec6e2b76e2826e24d6e2186e1e36e1af6e17,
        0xb6e1476e1136e0df6e0ab6e0786e0456e0126dfdf6dfac6df796df476df156de,
        0xe26deb06de7f6de4d6de1c6ddea6ddb96dd886dd576dd276dcf66dcc66dc956d,
        0xc656dc356dc066dbd66dba66db776db486db196daea6dabb6da8d6da5e6da306,
        0xda026d9d36d9a66d9786d94a6d91d6d8ef6d8c26d8956d8686d83b6d80f6d7e2,
        0x6d7b66d78a6d75d6d7316d7066d6da6d6ae6d6836d6576d62c6d6016d5d66d5a,
        0xb6d5816d5566d52c6d5016d4d76d4ad6d4836d4596d4306d4066d3dc6d3b36d3,
        0x8a6d3616d3386d30f6d2e66d2be6d2956d26d6d2446d21c6d1f46d1cc6d1a56d,
        0x17d6d1556d12e6d1066d0df6d0b86d0916d06a6d0436d01d6cff66cfd06cfa96,
        0xcf836cf5d6cf376cf116ceeb6cec56cea06ce7a6ce556ce306ce0b6cde56cdc1,
        0x6cd9c6cd776cd526cd2e6cd096cce56ccc16cc9d6cc786cc556cc316cc0d6cbe,
        0x96cbc66cba26cb7f6cb5c6cb396cb166caf36cad06caad6ca8a6ca686ca456ca,
        0x236ca016c9de6c9bc6c99a6c9786c9576c9356c9136c8f26c8d06c8af6c88e6c,
        0x86d6c84c6c82b6c80a6c7e96c7c86c7a86c7876c7676c7466c7266c7066c6e66,
        0xc6c66c6a66c6866c6666c6476c6276c6086c5e86c5c96c5aa6c58a6c56b6c54c,
        0x6c52e6c50f6c4f06c4d16c4b36c4946c4766c4586c43a6c41b6c3fd6c3df6c3c,
        0x26c3a46c3866c3686c34b6c32d6c3106c2f36c2d56c2b86c29b6c27e6c2616c2,
        0x446c2286c20b6c1ee6c1d26c1b56c1996c17d6c1616c1446c1286c10c6c0f06c,
        0x0d56c0b96c09d6c0826c0666c04b6c02f6c0146bff96bfde6bfc26bfa76bf8c6,
        0xbf726bf576bf3c6bf216bf076beec6bed26beb86be9d6be836be696be4f6be35,
        0x6be1b6be016bde86bdce6bdb46bd9b6bd816bd686bd4e6bd356bd1c6bd036bce,
        0xa6bcd16bcb86bc9f6bc866bc6d6bc556bc3c6bc246bc0b6bbf36bbdb6bbc26bb,
        0xaa6bb926bb7a6bb626bb4a6bb326bb1b6bb036baeb6bad46babc6baa56ba8d6b,
        0xa766ba5f6ba486ba306ba196ba026b9ec6b9d56b9be6b9a76b9916b97a6b9636,
        0xb94d6b9376b9206b90a6b8f46b8de6b8c86b8b26b89c6b8866b8706b85a6b845,
        0x6b82f6b8196b8046b7ee6b7d96b7c46b7ae6b7996b7846b76f6b75a6b7456b73,
        0x06b71b6b7076b6f26b6dd6b6c96b6b46b6a06b68b6b6776b6636b64f6b63b6b6,
        0x266b6126b5fe6b5eb6b5d76b5c36b5af6b59c6b5886b5746b5616b54e6b53a6b,
        0x5276b5146b5006b4ed6b4da6b4c76b4b46b4a16b48f6b47c6b4696b4566b4446,
        0xb4316b41f6b40c6b3fa6b3e86b3d56b3c36b3b16b39f6b38d6b37b6b3696b357,
        0x6b3466b3346b3226b3106b2ff6b2ed6b2dc6b2cb6b2b96b2a86b2976b2866b27,
        0x56b2636b2526b2426b2316b2206b20f6b1fe6b1ee6b1dd6b1cd6b1bc6b1ac6b1,
        0x9b6b18b6b17b6b16b6b15a6b14a6b13a6b12a6b11a6b10a6b0fb6b0eb6b0db6b,
        0x0cc6b0bc6b0ac6b09d6b08d6b07e6b06f6b0606b0506b0416b0326b0236b0146,
        0xb0056aff66afe76afd96afca6afbb6afad6af9e6af906af816af736af646af56,
        0x6af486af3a6af2c6af1e6af106af026aef46aee66aed86aeca6aebd6aeaf6aea,
        0x16ae946ae866ae796ae6c6ae5e6ae516ae446ae376ae2a6ae1d6ae106ae036ad,
        0xf66ade96addc6adcf6adc36adb66adaa6ad9d6ad916ad846ad786ad6c6ad5f6a,
        0xd536ad476ad3b6ad2f6ad236ad176ad0b6acff6acf46ace86acdc6acd16acc56,
        0xacba6acae6aca36ac976ac8c6ac816ac766ac6b6ac5f6ac546ac4a6ac3f6ac34,
        0x6ac296ac1e6ac136ac096abfe6abf46abe96abdf6abd46abca6abc06abb66aba,
        0xb6aba16ab976ab8d6ab836ab796ab706ab666ab5c6ab526ab496ab3f6ab366ab,
        0x2c6ab236ab196ab106ab076aafd6aaf46aaeb6aae26aad96aad06aac76aabe6a,
        0xab66aaad6aaa46aa9c6aa936aa8b6aa826aa7a6aa716aa696aa616aa596aa506,
        0xaa486aa406aa386aa306aa286aa216aa196aa116aa096aa026a9fa6a9f36a9eb,
        0x6a9e46a9dd6a9d56a9ce6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9966a98,
        0xf6a9896a9826a97c6a9756a96f6a9686a9626a95b6a9556a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a91f6a91a6a9146a90e6a9096a9036a8fe6a8f96a,
        0x8f36a8ee6a8e96a8e46a8df6a8d96a8d46a8d06a8cb6a8c66a8c16a8bc6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a16a89d6a8996a8956a8906a88c6a8886a8846a880,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85c6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfa78be278bb378b6d78b1078a9e78a177897c788cf7881178742786657857,
        0xb784847838278276781627804677f2477dfd77cd077ba077a6e7793877801776,
        0xc977590774577731e771e5770ae76f7876e4376d1176bdf76ab0769847685976,
        0x7317660b764e8763c8762aa7618f7607775f6175e4f75d3f75c3175b2775a1f7,
        0x591a75818757197561c755217542a7533575242751537506574f7a74e9274dac,
        0x74cc874be774b0874a2b7495074878747a2746ce745fc7452c7445e74392742c,
        0x8742017413b7407673fb473ef473e3573d7873cbd73c0373b4b73a95739e1739,
        0x2e7387c737cd7371e73672735c67351c73474733cd7332773283731e07313f73,
        0x09f7300072f6272ec672e2a72d9072cf872c6072bca72b3472aa072a0d7297b7,
        0x28eb7285b727cc7273f726b2726267259c725127248a724027237b722f572271,
        0x721ed7216a720e77206671fe671f6671ee871e6a71ded71d7071cf571c7a71c0,
        0x171b8771b0f71a9871a21719ab71935718c17184d717da71767716f671685716,
        0x14715a471535714c771459713ec7137f71313712a87123d711d37116a7110171,
        0x0997103170fca70f6370efd70e9870e3370dcf70d6b70d0870ca570c4370be17,
        0x0b8070b1f70abf70a5f70a00709a170943708e5708887082b707cf7077370718,
        0x706bd7066270608705af70556704fd704a57044d703f57039e70348702f17029,
        0xc70246701f17019d70148700f5700a17004e6fffc6ffa96ff576ff066feb56fe,
        0x646fe136fdc36fd746fd246fcd56fc876fc386fbea6fb9d6fb4f6fb026fab66f,
        0xa696fa1d6f9d26f9866f93b6f8f16f8a66f85c6f8136f7c96f7806f7376f6ef6,
        0xf6a66f65e6f6176f5cf6f5886f5416f4fb6f4b56f46f6f4296f3e46f39f6f35a,
        0x6f3156f2d16f28d6f2496f2066f1c36f1806f13d6f0fa6f0b86f0766f0356eff,
        0x36efb26ef716ef306eef06eeb06ee706ee306edf16edb16ed726ed346ecf56ec,
        0xb76ec796ec3b6ebfd6ebc06eb836eb466eb096eacc6ea906ea546ea186e9dd6e,
        0x9a16e9666e92b6e8f06e8b56e87b6e8416e8076e7cd6e7946e75a6e7216e6e86,
        0xe6af6e6776e63e6e6066e5ce6e5966e55f6e5276e4f06e4b96e4826e44b6e415,
        0x6e3de6e3a86e3726e33d6e3076e2d26e29c6e2676e2326e1fe6e1c96e1956e16,
        0x16e12d6e0f96e0c56e0926e05e6e02b6dff86dfc56df936df606df2e6defb6de,
        0xc96de986de666de346de036ddd26dda16dd706dd3f6dd0e6dcde6dcad6dc7d6d,
        0xc4d6dc1d6dbee6dbbe6db8f6db5f6db306db016dad26daa46da756da476da196,
        0xd9ea6d9bd6d98f6d9616d9336d9066d8d96d8ac6d87f6d8526d8256d7f86d7cc,
        0x6d7a06d7736d7476d71b6d6f06d6c46d6986d66d6d6426d6176d5ec6d5c16d59,
        0x66d56b6d5416d5166d4ec6d4c26d4986d46e6d4446d41b6d3f16d3c86d39e6d3,
        0x756d34c6d3236d2fb6d2d26d2a96d2816d2596d2306d2086d1e06d1b86d1916d,
        0x1696d1416d11a6d0f36d0cc6d0a56d07e6d0576d0306d0096cfe36cfbc6cf966,
        0xcf706cf4a6cf246cefe6ced86ceb36ce8d6ce686ce426ce1d6cdf86cdd36cdae,
        0x6cd896cd656cd406cd1b6ccf76ccd36ccaf6cc8a6cc666cc436cc1f6cbfb6cbd,
        0x86cbb46cb916cb6d6cb4a6cb276cb046cae16cabe6ca9c6ca796ca576ca346ca,
        0x126c9f06c9cd6c9ab6c9896c9686c9466c9246c9036c8e16c8c06c89e6c87d6c,
        0x85c6c83b6c81a6c7f96c7d86c7b86c7976c7776c7566c7366c7166c6f66c6d66,
        0xc6b66c6966c6766c6566c6376c6176c5f86c5d86c5b96c59a6c57b6c55c6c53d,
        0x6c51e6c4ff6c4e16c4c26c4a46c4856c4676c4496c42b6c40c6c3ee6c3d06c3b,
        0x36c3956c3776c35a6c33c6c31f6c3016c2e46c2c76c2aa6c28d6c2706c2536c2,
        0x366c2196c1fd6c1e06c1c46c1a76c18b6c16f6c1526c1366c11a6c0fe6c0e36c,
        0x0c76c0ab6c08f6c0746c0586c03d6c0226c0066bfeb6bfd06bfb56bf9a6bf7f6,
        0xbf646bf496bf2f6bf146befa6bedf6bec56beab6be906be766be5c6be426be28,
        0x6be0e6bdf46bddb6bdc16bda76bd8e6bd746bd5b6bd426bd286bd0f6bcf66bcd,
        0xd6bcc46bcab6bc936bc7a6bc616bc486bc306bc176bbff6bbe76bbce6bbb66bb,
        0x9e6bb866bb6e6bb566bb3e6bb266bb0f6baf76badf6bac86bab06ba996ba826b,
        0xa6a6ba536ba3c6ba256ba0e6b9f76b9e06b9c96b9b36b99c6b9856b96f6b9586,
        0xb9426b92b6b9156b8ff6b8e96b8d36b8bd6b8a76b8916b87b6b8656b84f6b83a,
        0x6b8246b80f6b7f96b7e46b7ce6b7b96b7a46b78f6b77a6b7656b7506b73b6b72,
        0x66b7116b6fc6b6e86b6d36b6bf6b6aa6b6966b6816b66d6b6596b6456b6316b6,
        0x1c6b6086b5f56b5e16b5cd6b5b96b5a56b5926b57e6b56b6b5576b5446b5306b,
        0x51d6b50a6b4f76b4e46b4d16b4be6b4ab6b4986b4856b4726b4606b44d6b43b6,
        0xb4286b4166b4036b3f16b3df6b3cc6b3ba6b3a86b3966b3846b3726b3606b34e,
        0x6b33d6b32b6b3196b3086b2f66b2e56b2d36b2c26b2b16b29f6b28e6b27d6b26,
        0xc6b25b6b24a6b2396b2286b2176b2076b1f66b1e56b1d56b1c46b1b46b1a36b1,
        0x936b1836b1736b1626b1526b1426b1326b1226b1126b1036b0f36b0e36b0d36b,
        0x0c46b0b46b0a56b0956b0866b0766b0676b0586b0496b03a6b02b6b01c6b00d6,
        0xaffe6afef6afe06afd16afc36afb46afa56af976af886af7a6af6c6af5d6af4f,
        0x6af416af336af256af176af096aefb6aeed6aedf6aed16aec36aeb66aea86ae9,
        0xb6ae8d6ae806ae726ae656ae586ae4a6ae3d6ae306ae236ae166ae096adfc6ad,
        0xef6ade36add66adc96adbc6adb06ada36ad976ad8a6ad7e6ad726ad656ad596a,
        0xd4d6ad416ad356ad296ad1d6ad116ad056acf96acee6ace26acd66accb6acbf6,
        0xacb46aca86ac9d6ac926ac866ac7b6ac706ac656ac5a6ac4f6ac446ac396ac2e,
        0x6ac246ac196ac0e6ac046abf96abee6abe46abda6abcf6abc56abbb6abb06aba,
        0x66ab9c6ab926ab886ab7e6ab746ab6b6ab616ab576ab4d6ab446ab3a6ab316ab,
        0x276ab1e6ab156ab0b6ab026aaf96aaf06aae76aade6aad56aacc6aac36aaba6a,
        0xab16aaa96aaa06aa976aa8f6aa866aa7e6aa756aa6d6aa656aa5d6aa546aa4c6,
        0xaa446aa3c6aa346aa2c6aa256aa1d6aa156aa0d6aa066a9fe6a9f76a9ef6a9e8,
        0x6a9e06a9d96a9d26a9ca6a9c36a9bc6a9b56a9ae6a9a76a9a06a99a6a9936a98,
        0xc6a9856a97f6a9786a9726a96b6a9656a95f6a9586a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9226a91c6a9176a9116a90c6a9066a9016a8fb6a8f66a,
        0x8f16a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c36a8bf6a8ba6a8b56,
        0xa8b16a8ac6a8a86a8a46a89f6a89b6a8976a8936a88e6a88a6a8866a8826a87f,
        0x6a87b6a8776a8736a8706a86c6a8686a8656a8616a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 195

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
        checkHeight grid (reachTick 138 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 195 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 195 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 195 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 195 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 195 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 195 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P195
