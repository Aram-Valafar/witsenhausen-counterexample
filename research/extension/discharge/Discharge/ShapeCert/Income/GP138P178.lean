import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P178

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000747fe747fa747f1747e6747d8747c6747b17479a7477f74761747407471,
        0xc746f5746cb7469e7466f7463d74608745d1745967455a7451b744d974495744,
        0x4f74407743bd7437074321742d07427e7422a741d37417c74122740c77406a74,
        0x00b73fac73f4b73ee873e8573e2073dba73d5373cea73c8173c1773bac73b407,
        0x3ad373a66739f8739897391a738aa73839737c873756736e473672735ff7358c,
        0x73519734a573431733bd73348732d47325f731eb73176731017308c7301772fa,
        0x272f2d72eb872e4372dcf72d5a72ce572c7172bfc72b8872b1472aa072a2d729,
        0xb972946728d372860727ee7277c7270a7269872626725b572544724d47246372,
        0x3f37238472314722a572237721c87215a720ed7207f7201271fa671f3971ecd7,
        0x1e6271df771d8c71d2171cb771c4d71be471b7b71b1371aaa71a42719db71974,
        0x7190d718a771841717db7177671711716ad71649715e5715827151f714bd7145,
        0xa713f97139771336712d67127571215711b671157710f87109a7103c70fde70f,
        0x8170f2470ec770e6b70e0f70db470d5870cfe70ca370c4970bef70b9670b3d70,
        0xae470a8c70a34709dd709857092e708d8708827082c707d6707817072c706d77,
        0x06837062f705dc7058870535704e3704907043e703ed7039b7034a702fa702a9,
        0x7025970209701ba7016a7011c700cd7007f700316ffe36ff956ff486fefb6fea,
        0xf6fe636fe176fdcb6fd806fd346fcea6fc9f6fc556fc0b6fbc16fb786fb2e6fa,
        0xe56fa9d6fa546fa0c6f9c46f97d6f9356f8ee6f8a86f8616f81b6f7d56f78f6f,
        0x7496f7046f6bf6f67a6f6356f5f16f5ad6f5696f5266f4e26f49f6f45c6f41a6,
        0xf3d76f3956f3536f3116f2d06f28f6f24e6f20d6f1cc6f18c6f14c6f10c6f0cc,
        0x6f08d6f04d6f00e6efd06ef916ef536ef146eed66ee996ee5b6ee1e6ede16eda,
        0x46ed676ed2a6ecee6ecb26ec766ec3a6ebff6ebc36eb886eb4d6eb136ead86ea,
        0x9e6ea646ea2a6e9f06e9b66e97d6e9446e90b6e8d26e8996e8616e8286e7f06e,
        0x7b86e7806e7496e7116e6da6e6a36e66c6e6366e5ff6e5c96e5936e55d6e5276,
        0xe4f16e4bc6e4866e4516e41c6e3e76e3b36e37e6e34a6e3166e2e26e2ae6e27a,
        0x6e2466e2136e1e06e1ad6e17a6e1476e1156e0e26e0b06e07e6e04c6e01a6dfe,
        0x86dfb76df856df546df236def26dec16de916de606de306de006ddcf6dda06dd,
        0x706dd406dd116dce16dcb26dc836dc546dc256dbf76dbc86db9a6db6c6db3d6d,
        0xb0f6dae26dab46da866da596da2c6d9fe6d9d16d9a56d9786d94b6d91f6d8f26,
        0xd8c66d89a6d86e6d8426d8166d7eb6d7bf6d7946d7686d73d6d7126d6e76d6bd,
        0x6d6926d6676d63d6d6136d5e96d5bf6d5956d56b6d5416d5186d4ee6d4c56d49,
        0xc6d4726d44a6d4216d3f86d3cf6d3a76d37e6d3566d32e6d3066d2de6d2b66d2,
        0x8e6d2676d23f6d2186d1f06d1c96d1a26d17b6d1546d12d6d1076d0e06d0ba6d,
        0x0936d06d6d0476d0216cffb6cfd56cfb06cf8a6cf646cf3f6cf1a6cef56cecf6,
        0xceaa6ce866ce616ce3c6ce176cdf36cdcf6cdaa6cd866cd626cd3e6cd1a6ccf6,
        0x6ccd36ccaf6cc8b6cc686cc456cc216cbfe6cbdb6cbb86cb956cb736cb506cb2,
        0xd6cb0b6cae96cac66caa46ca826ca606ca3e6ca1c6c9fa6c9d96c9b76c9966c9,
        0x746c9536c9326c9116c8f06c8cf6c8ae6c88d6c86c6c84c6c82b6c80b6c7eb6c,
        0x7ca6c7aa6c78a6c76a6c74a6c72a6c70b6c6eb6c6cb6c6ac6c68d6c66d6c64e6,
        0xc62f6c6106c5f16c5d26c5b36c5946c5766c5576c5396c51a6c4fc6c4de6c4bf,
        0x6c4a16c4836c4656c4486c42a6c40c6c3ef6c3d16c3b46c3966c3796c35c6c33,
        0xf6c3216c3046c2e86c2cb6c2ae6c2916c2756c2586c23c6c21f6c2036c1e76c1,
        0xcb6c1af6c1936c1776c15b6c13f6c1236c1086c0ec6c0d16c0b56c09a6c07f6c,
        0x0646c0486c02d6c0126bff76bfdd6bfc26bfa76bf8d6bf726bf586bf3d6bf236,
        0xbf096beee6bed46beba6bea06be866be6d6be536be396be206be066bdec6bdd3,
        0x6bdba6bda06bd876bd6e6bd556bd3c6bd236bd0a6bcf16bcd96bcc06bca76bc8,
        0xf6bc766bc5e6bc466bc2d6bc156bbfd6bbe56bbcd6bbb56bb9d6bb856bb6e6bb,
        0x566bb3e6bb276bb0f6baf86bae16bac96bab26ba9b6ba846ba6d6ba566ba3f6b,
        0xa286ba116b9fb6b9e46b9cd6b9b76b9a06b98a6b9746b95d6b9476b9316b91b6,
        0xb9056b8ef6b8d96b8c36b8ae6b8986b8826b86d6b8576b8426b82c6b8176b802,
        0x6b7ec6b7d76b7c26b7ad6b7986b7836b76e6b75a6b7456b7306b71c6b7076b6f,
        0x36b6de6b6ca6b6b66b6a16b68d6b6796b6656b6516b63d6b6296b6156b6016b5,
        0xee6b5da6b5c66b5b36b59f6b58c6b5796b5656b5526b53f6b52c6b5196b5066b,
        0x4f36b4e06b4cd6b4ba6b4a76b4956b4826b4706b45d6b44b6b4386b4266b4146,
        0xb4016b3ef6b3dd6b3cb6b3b96b3a76b3956b3836b3726b3606b34e6b33d6b32b,
        0x6b31a6b3086b2f76b2e66b2d46b2c36b2b26b2a16b2906b27f6b26e6b25d6b24,
        0xc6b23c6b22b6b21a6b20a6b1f96b1e96b1d86b1c86b1b76b1a76b1976b1876b1,
        0x776b1676b1576b1476b1376b1276b1176b1086b0f86b0e86b0d96b0c96b0ba6b,
        0x0aa6b09b6b08c6b07c6b06d6b05e6b04f6b0406b0316b0226b0136b0056aff66,
        0xafe76afd86afca6afbb6afad6af9e6af906af826af736af656af576af496af3b,
        0x6af2d6af1f6af116af036aef56aee86aeda6aecc6aebf6aeb16aea46ae966ae8,
        0x96ae7c6ae6e6ae616ae546ae476ae3a6ae2d6ae206ae136ae066adf96aded6ad,
        0xe06add36adc76adba6adae6ada16ad956ad896ad7c6ad706ad646ad586ad4c6a,
        0xd406ad346ad286ad1c6ad106ad056acf96aced6ace26acd66accb6acbf6acb46,
        0xaca86ac9d6ac926ac876ac7c6ac716ac666ac5b6ac506ac456ac3a6ac2f6ac25,
        0x6ac1a6ac0f6ac056abfa6abf06abe66abdb6abd16abc76abbd6abb26aba86ab9,
        0xe6ab946ab8a6ab816ab776ab6d6ab636ab5a6ab506ab466ab3d6ab346ab2a6ab,
        0x216ab176ab0e6ab056aafc6aaf36aaea6aae16aad86aacf6aac66aabd6aab56a,
        0xaac6aaa36aa9b6aa926aa8a6aa826aa796aa716aa696aa606aa586aa506aa486,
        0xaa406aa386aa306aa296aa216aa196aa116aa0a6aa026a9fb6a9f36a9ec6a9e5,
        0x6a9dd6a9d66a9cf6a9c86a9c16a9ba6a9b36a9ac6a9a56a99e6a9976a9916a98,
        0xa6a9836a97d6a9766a9706a96a6a9636a95d6a9576a9516a94a6a9446a93e6a9,
        0x386a9336a92d6a9276a9216a91b6a9166a9106a90b6a9056a9006a8fa6a8f56a,
        0x8f06a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c36a8bf6a8ba6a8b56,
        0xa8b16a8ac6a8a86a8a36a89f6a89b6a8976a8936a88f6a88a6a8866a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85f6a85b6a8586a8556a85,
        0x26a84f6a84c6a8496a8466a8436a8406a83d6a83b6a8386a8366a8336a8316a8,
        0x2e6a82c6a82a6a8276a8256a8236a8216a81f6a81d6a81c6a81a6a8186a8166a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x747ff747fc747f5747ec747df747cf747bc747a57478c74770747507472e7470,
        0x8746e0746b5746877465674622745ec745b3745787453a744fa744b774472744,
        0x2b743e27439674348742f9742a774254741fe741a77414f740f4740987403a73,
        0xfdc73f7b73f1973eb673e5273ded73d8673d1e73cb673c4c73be173b7673b0a7,
        0x3a9d73a2f739c073951738e173871738007378f7371d736ab73638735c573552,
        0x734df7346b733f7733827330e7329973225731b07313b730c67305172fdc72f6,
        0x772ef272e7e72e0972d9472d1f72cab72c3772bc272b4e72ada72a67729f3729,
        0x807290d7289a72827727b572742726d17265f725ee7257d7250c7249b7242b72,
        0x3bb7234c722dd7226e721ff7219172123720b67204971fdc71f6f71f0371e977,
        0x1e2c71dc171d5671cec71c8271c1971baf71b4771ade71a7671a0f719a771940,
        0x718da718747180e717a971744716df7167b71617715b371550714ee7148b7142,
        0x9713c87136771306712a571245711e67118671127710c97106a7100d70faf70f,
        0x5270ef570e9970e3d70de170d8670d2b70cd070c7670c1c70bc370b6a70b1170,
        0xab870a6070a08709b17095a70903708ad7085670801707ab7075670702706ad7,
        0x065970605705b27055f7050c704b97046770415703c47037370322702d170281,
        0x70231701e17019270143700f4700a6700587000a6ffbc6ff6f6ff226fed56fe8,
        0x96fe3d6fdf16fda56fd5a6fd0f6fcc46fc7a6fc306fbe66fb9c6fb536fb0a6fa,
        0xc16fa786fa306f9e86f9a06f9596f9126f8cb6f8846f83e6f7f86f7b26f76c6f,
        0x7266f6e16f69c6f6586f6136f5cf6f58b6f5476f5046f4c16f47e6f43b6f3f86,
        0xf3b66f3746f3326f2f16f2af6f26e6f22d6f1ed6f1ac6f16c6f12c6f0ec6f0ac,
        0x6f06d6f02e6efef6efb06ef726ef336eef56eeb76ee7a6ee3c6edff6edc26ed8,
        0x56ed496ed0c6ecd06ec946ec586ec1d6ebe16eba66eb6b6eb306eaf56eabb6ea,
        0x816ea476ea0d6e9d36e99a6e9606e9276e8ee6e8b56e87d6e8446e80c6e7d46e,
        0x79c6e7656e72d6e6f66e6bf6e6886e6516e61a6e5e46e5ae6e5786e5426e50c6,
        0xe4d66e4a16e46c6e4376e4026e3cd6e3986e3646e3306e2fb6e2c86e2946e260,
        0x6e22d6e1f96e1c66e1936e1606e12e6e0fb6e0c96e0976e0656e0336e0016dfc,
        0xf6df9e6df6d6df3b6df0a6deda6dea96de786de486de186dde76ddb86dd886dd,
        0x586dd286dcf96dcca6dc9b6dc6c6dc3d6dc0e6dbdf6dbb16db836db546db266d,
        0xaf96dacb6da9d6da706da426da156d9e86d9bb6d98e6d9616d9356d9086d8dc6,
        0xd8b06d8846d8586d82c6d8006d7d56d7a96d77e6d7536d7286d6fd6d6d26d6a7,
        0x6d67d6d6526d6286d5fe6d5d46d5aa6d5806d5566d52c6d5036d4d96d4b06d48,
        0x76d45e6d4356d40c6d3e46d3bb6d3926d36a6d3426d31a6d2f26d2ca6d2a26d2,
        0x7a6d2536d22b6d2046d1dd6d1b66d18e6d1686d1416d11a6d0f36d0cd6d0a76d,
        0x0806d05a6d0346d00e6cfe86cfc26cf9d6cf776cf526cf2c6cf076cee26cebd6,
        0xce986ce736ce4e6ce2a6ce056cde16cdbc6cd986cd746cd506cd2c6cd086cce4,
        0x6ccc16cc9d6cc7a6cc566cc336cc106cbed6cbca6cba76cb846cb616cb3f6cb1,
        0xc6cafa6cad76cab56ca936ca716ca4f6ca2d6ca0b6c9ea6c9c86c9a66c9856c9,
        0x646c9426c9216c9006c8df6c8be6c89d6c87d6c85c6c83c6c81b6c7fb6c7da6c,
        0x7ba6c79a6c77a6c75a6c73a6c71b6c6fb6c6db6c6bc6c69c6c67d6c65e6c63e6,
        0xc61f6c6006c5e16c5c26c5a46c5856c5666c5486c5296c50b6c4ed6c4cf6c4b0,
        0x6c4926c4746c4576c4396c41b6c3fd6c3e06c3c26c3a56c3886c36a6c34d6c33,
        0x06c3136c2f66c2d96c2bc6c2a06c2836c2666c24a6c22e6c2116c1f56c1d96c1,
        0xbd6c1a16c1856c1696c14d6c1316c1166c0fa6c0de6c0c36c0a86c08c6c0716c,
        0x0566c03b6c0206c0056bfea6bfcf6bfb56bf9a6bf7f6bf656bf4a6bf306bf166,
        0xbefc6bee16bec76bead6be936be7a6be606be466be2c6be136bdf96bde06bdc6,
        0x6bdad6bd946bd7b6bd626bd486bd306bd176bcfe6bce56bccc6bcb46bc9b6bc8,
        0x36bc6a6bc526bc3a6bc216bc096bbf16bbd96bbc16bba96bb916bb796bb626bb,
        0x4a6bb336bb1b6bb046baec6bad56babe6baa66ba8f6ba786ba616ba4a6ba346b,
        0xa1d6ba066b9ef6b9d96b9c26b9ac6b9956b97f6b9696b9526b93c6b9266b9106,
        0xb8fa6b8e46b8ce6b8b86b8a36b88d6b8776b8626b84c6b8376b8226b80c6b7f7,
        0x6b7e26b7cd6b7b86b7a36b78e6b7796b7646b74f6b73b6b7266b7116b6fd6b6e,
        0x86b6d46b6c06b6ab6b6976b6836b66f6b65b6b6476b6336b61f6b60b6b5f86b5,
        0xe46b5d06b5bd6b5a96b5966b5826b56f6b55c6b5486b5356b5226b50f6b4fc6b,
        0x4e96b4d66b4c46b4b16b49e6b48b6b4796b4666b4546b4416b42f6b41d6b40b6,
        0xb3f86b3e66b3d46b3c26b3b06b39e6b38c6b37b6b3696b3576b3466b3346b322,
        0x6b3116b3006b2ee6b2dd6b2cc6b2bb6b2a96b2986b2876b2766b2666b2556b24,
        0x46b2336b2226b2126b2016b1f16b1e06b1d06b1c06b1af6b19f6b18f6b17f6b1,
        0x6f6b15f6b14f6b13f6b12f6b11f6b10f6b1006b0f06b0e06b0d16b0c16b0b26b,
        0x0a36b0936b0846b0756b0666b0576b0486b0396b02a6b01b6b00c6affd6afee6,
        0xafe06afd16afc36afb46afa66af976af896af7b6af6c6af5e6af506af426af34,
        0x6af266af186af0a6aefc6aeef6aee16aed36aec66aeb86aeaa6ae9d6ae906ae8,
        0x26ae756ae686ae5b6ae4d6ae406ae336ae266ae196ae0d6ae006adf36ade66ad,
        0xda6adcd6adc06adb46ada86ad9b6ad8f6ad826ad766ad6a6ad5e6ad526ad466a,
        0xd3a6ad2e6ad226ad166ad0a6acff6acf36ace76acdc6acd06acc56acba6acae6,
        0xaca36ac986ac8c6ac816ac766ac6b6ac606ac556ac4a6ac406ac356ac2a6ac1f,
        0x6ac156ac0a6ac006abf56abeb6abe06abd66abcc6abc26abb76abad6aba36ab9,
        0x96ab8f6ab856ab7c6ab726ab686ab5e6ab556ab4b6ab426ab386ab2f6ab256ab,
        0x1c6ab136ab0a6ab006aaf76aaee6aae56aadc6aad36aacb6aac26aab96aab06a,
        0xaa86aa9f6aa976aa8e6aa866aa7d6aa756aa6d6aa656aa5c6aa546aa4c6aa446,
        0xaa3c6aa346aa2d6aa256aa1d6aa156aa0e6aa066a9ff6a9f76a9f06a9e86a9e1,
        0x6a9da6a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a26a99b6a9946a98d6a98,
        0x76a9806a97a6a9736a96d6a9666a9606a95a6a9546a94d6a9476a9416a93b6a9,
        0x356a9306a92a6a9246a91e6a9196a9136a90d6a9086a9036a8fd6a8f86a8f36a,
        0x8ed6a8e86a8e36a8de6a8d96a8d46a8cf6a8ca6a8c66a8c16a8bc6a8b86a8b36,
        0xa8af6a8aa6a8a66a8a16a89d6a8996a8956a8916a88c6a8886a8856a8816a87d,
        0x6a8796a8756a8726a86e6a86a6a8676a8646a8606a85d6a85a6a8566a8536a85,
        0x06a84d6a84a6a8476a8446a8426a83f6a83c6a8396a8376a8346a8326a82f6a8,
        0x2d6a82b6a8296a8266a8246a8226a8206a81e6a81c6a81b6a8196a8176a8166a,
        0x8146a8126a8116a8106a80e6a80d6a80c6a80b6a8096a8086a8076a8066a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 178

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
        checkHeight grid (reachTick 138 178) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 178 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 138 178 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 138 178 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 178 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P178
