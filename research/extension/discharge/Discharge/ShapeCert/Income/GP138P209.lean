import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3bb7c2ee7c1a47bfec7bdd97bb857b8f17b63d7b36e7b0907adab7aac,
        0xb7a7f07a51d7a25679fa079cf779a61797d979561792fa790a578e5d78c24789,
        0xfa787df785d1783d0781dc77ff377e1777c4677a80778c47771177569773ca77,
        0x232770a576f1e76da076c2976aba76951767f07669476540763f0762a8761647,
        0x602675eee75dba75c8c75b6275a3d7591d75801756e9755d5754c6753ba752b2,
        0x751ae750ad74fb074eb674dbf74ccc74bdc74aef74a057491e74839747587467,
        0x97459d744c3743ec743177424574175740a873fdc73f1373e4c73d8773cc473c,
        0x0473b4573a88739cd739147385c737a7736f37364173591734e2734357338a73,
        0x2e07323773191730eb7304772fa572f0472e6472dc672d2972c8d72bf372b5a7,
        0x2ac272a2b72996729027286f727dd7274c726bd7262e725a17251572489723ff,
        0x72376722ee72267721e07215b720d77205371fd171f5071ecf71e4f71dd071d5,
        0x271cd571c5971bde71b6371ae971a70719f8719817190a718947181f717aa717,
        0x37716c471652715e07156f714ff7149071421713b371345712d97126c7120171,
        0x1967112c710c27105970ff070f8970f2170ebb70e5570def70d8a70d2670cc27,
        0x0c5f70bfc70b9970b3870ad770a7670a16709b670957708f87089a7083c707df,
        0x7078370726706cb7066f70614705ba7056070507704ae70455703fd703a57034,
        0xe702f7702a17024b701f5701a07014b700f6700a27004f6fffc6ffa96ff566ff,
        0x046feb36fe616fe106fdc06fd6f6fd206fcd06fc816fc326fbe46fb966fb486f,
        0xafb6faad6fa616fa146f9c86f97d6f9316f8e66f89b6f8516f8076f7bd6f7736,
        0xf72a6f6e16f6996f6516f6096f5c16f57a6f5326f4ec6f4a56f45f6f4196f3d3,
        0x6f38e6f3496f3046f2bf6f27b6f2376f1f36f1b06f16d6f12a6f0e76f0a56f06,
        0x36f0216efdf6ef9e6ef5d6ef1c6eedb6ee9b6ee5a6ee1b6eddb6ed9b6ed5c6ed,
        0x1d6ecdf6eca06ec626ec246ebe66eba86eb6b6eb2e6eaf16eab46ea786ea3c6e,
        0xa006e9c46e9886e94d6e9126e8d76e89c6e8626e8276e7ed6e7b36e77a6e7406,
        0xe7076e6ce6e6956e65c6e6246e5eb6e5b36e57b6e5446e50c6e4d56e49e6e467,
        0x6e4306e3f96e3c36e38d6e3576e3216e2eb6e2b66e2806e24b6e2166e1e16e1a,
        0xd6e1786e1446e1106e0dc6e0a86e0756e0416e00e6dfdb6dfa86df756df436df,
        0x106dede6deac6de7a6de486de176dde56ddb46dd836dd526dd216dcf06dcc06d,
        0xc906dc5f6dc2f6dbff6dbd06dba06db716db416db126dae36dab46da866da576,
        0xda296d9fa6d9cc6d99e6d9706d9436d9156d8e86d8ba6d88d6d8606d8336d806,
        0x6d7da6d7ad6d7816d7556d7296d6fd6d6d16d6a56d67a6d64e6d6236d5f86d5c,
        0xd6d5a26d5776d54d6d5226d4f86d4cd6d4a36d4796d44f6d4266d3fc6d3d26d3,
        0xa96d3806d3576d32e6d3056d2dc6d2b36d28b6d2626d23a6d2126d1e96d1c16d,
        0x19a6d1726d14a6d1236d0fb6d0d46d0ad6d0866d05f6d0386d0116cfeb6cfc46,
        0xcf9e6cf776cf516cf2b6cf056cedf6ceba6ce946ce6e6ce496ce246cdff6cdd9,
        0x6cdb46cd906cd6b6cd466cd216ccfd6ccd96ccb46cc906cc6c6cc486cc246cc0,
        0x06cbdd6cbb96cb966cb726cb4f6cb2c6cb096cae66cac36caa06ca7d6ca5b6ca,
        0x386ca166c9f46c9d16c9af6c98d6c96b6c94a6c9286c9066c8e56c8c36c8a26c,
        0x8816c85f6c83e6c81d6c7fc6c7dc6c7bb6c79a6c77a6c7596c7396c7196c6f86,
        0xc6d86c6b86c6986c6786c6596c6396c6196c5fa6c5db6c5bb6c59c6c57d6c55e,
        0x6c53f6c5206c5016c4e26c4c46c4a56c4876c4686c44a6c42c6c40e6c3f06c3d,
        0x26c3b46c3966c3786c35b6c33d6c3206c3026c2e56c2c86c2aa6c28d6c2706c2,
        0x536c2376c21a6c1fd6c1e06c1c46c1a76c18b6c16f6c1536c1366c11a6c0fe6c,
        0x0e26c0c76c0ab6c08f6c0746c0586c03d6c0216c0066bfeb6bfd06bfb46bf996,
        0xbf7e6bf646bf496bf2e6bf146bef96bede6bec46beaa6be8f6be756be5b6be41,
        0x6be276be0d6bdf36bdda6bdc06bda66bd8d6bd736bd5a6bd406bd276bd0e6bcf,
        0x56bcdc6bcc36bcaa6bc916bc786bc5f6bc476bc2e6bc166bbfd6bbe56bbcd6bb,
        0xb46bb9c6bb846bb6c6bb546bb3c6bb246bb0d6baf56badd6bac66baae6ba976b,
        0xa806ba686ba516ba3a6ba236ba0c6b9f56b9de6b9c76b9b06b99a6b9836b96c6,
        0xb9566b93f6b9296b9136b8fc6b8e66b8d06b8ba6b8a46b88e6b8786b8626b84d,
        0x6b8376b8216b80c6b7f66b7e16b7cc6b7b66b7a16b78c6b7776b7626b74d6b73,
        0x86b7236b70e6b6f96b6e56b6d06b6bc6b6a76b6936b67e6b66a6b6566b6426b6,
        0x2d6b6196b6056b5f16b5dd6b5ca6b5b66b5a26b58f6b57b6b5676b5546b5416b,
        0x52d6b51a6b5076b4f46b4e06b4cd6b4ba6b4a76b4956b4826b46f6b45c6b44a6,
        0xb4376b4256b4126b4006b3ed6b3db6b3c96b3b76b3a56b3936b3816b36f6b35d,
        0x6b34b6b3396b3276b3166b3046b2f36b2e16b2d06b2be6b2ad6b29c6b28b6b27,
        0x96b2686b2576b2466b2356b2256b2146b2036b1f26b1e26b1d16b1c16b1b06b1,
        0xa06b18f6b17f6b16f6b15f6b14f6b13f6b12f6b11f6b10f6b0ff6b0ef6b0df6b,
        0x0d06b0c06b0b06b0a16b0916b0826b0736b0636b0546b0456b0366b0276b0186,
        0xb0096affa6afeb6afdc6afcd6afbf6afb06afa26af936af856af766af686af59,
        0x6af4b6af3d6af2f6af216af136af056aef76aee96aedb6aecd6aec06aeb26aea,
        0x46ae976ae896ae7c6ae6e6ae616ae546ae476ae396ae2c6ae1f6ae126ae056ad,
        0xf86adec6addf6add26adc56adb96adac6ada06ad936ad876ad7a6ad6e6ad626a,
        0xd566ad496ad3d6ad316ad256ad196ad0d6ad026acf66acea6acde6acd36acc76,
        0xacbc6acb06aca56ac996ac8e6ac836ac786ac6d6ac616ac566ac4b6ac406ac36,
        0x6ac2b6ac206ac156ac0b6ac006abf56abeb6abe06abd66abcc6abc16abb76aba,
        0xd6aba36ab996ab8f6ab856ab7b6ab716ab676ab5d6ab546ab4a6ab406ab376ab,
        0x2d6ab246ab1b6ab116ab086aaff6aaf66aaec6aae36aada6aad16aac86aac06a,
        0xab76aaae6aaa56aa9d6aa946aa8c6aa836aa7b6aa726aa6a6aa626aa5a6aa516,
        0xaa496aa416aa396aa316aa296aa226aa1a6aa126aa0a6aa036a9fb6a9f46a9ec,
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
        0x7c3dd7c3537c2477c0c57bede7bca97ba347b78f7b4cd7b1f67af157ac327a95,
        0x57a67f7a3b27a0f479e4479ba5799177969779428791ca78f7c78d3c78b0b788,
        0xe8786d4784cd782d2780e477f0277d2c77b607799f777e87763a77497772fc77,
        0x16976fdf76e5d76ce276b7076a047689f76740765e8764967634b76204760c47,
        0x5f8875e5375d2275bf675acf759ac7588d757747565e7554c7543f753357522f,
        0x7512c7502d74f3274e3a74d4574c5374b6574a7974991748ab747c8746e87460,
        0xa7452f7445774381742ae741dd7410e7404173f7773eaf73de973d2573c6373b,
        0xa473ae673a2a73970738b8738017374d7369a735e9735397348b733df7333473,
        0x28b731e47313d7309972ff672f5472eb472e1572d7772cdb72c4072ba672b0e7,
        0x2a76729e07294c728b872826727947270472675725e77255a724cf72444723ba,
        0x72332722aa722237219d72119720957201271f9071f0f71e8f71e1071d9171d1,
        0x471c9771c1b71ba071b2671aad71a34719bc71945718cf71859717e471770716,
        0xfd7168b71619715a871537714c771458713ea7137c7130f712a271236711cb71,
        0x161710f77108d7102570fbc70f5570eee70e8770e2270dbc70d5870cf470c907,
        0x0c2d70bca70b6870b0770aa670a46709e67098670928708c97086b7080e707b1,
        0x70754706f87069d70642705e77058d70533704da7048170429703d1703797032,
        0x2702cc7027570220701ca7017570121700cc70079700256ffd26ff7f6ff2d6fe,
        0xdb6fe8a6fe396fde86fd986fd476fcf86fca86fc5a6fc0b6fbbd6fb6f6fb216f,
        0xad46fa876fa3a6f9ee6f9a26f9576f90c6f8c16f8766f82c6f7e26f7986f74f6,
        0xf7066f6bd6f6756f62d6f5e56f59d6f5566f50f6f4c86f4826f43c6f3f66f3b1,
        0x6f36b6f3266f2e26f29d6f2596f2156f1d26f18e6f14b6f1086f0c66f0846f04,
        0x26f0006efbe6ef7d6ef3c6eefb6eebb6ee7a6ee3a6edfb6edbb6ed7c6ed3d6ec,
        0xfe6ecbf6ec816ec436ec056ebc76eb8a6eb4d6eb106ead36ea966ea5a6ea1e6e,
        0x9e26e9a66e96b6e92f6e8f46e8ba6e87f6e8456e80a6e7d06e7966e75d6e7236,
        0xe6ea6e6b16e6796e6406e6086e5cf6e5976e55f6e5286e4f06e4b96e4826e44b,
        0x6e4156e3de6e3a86e3726e33c6e3066e2d06e29b6e2666e2316e1fc6e1c76e19,
        0x36e15e6e12a6e0f66e0c26e08f6e05b6e0286dff56dfc26df8f6df5c6df2a6de,
        0xf76dec56de936de616de306ddfe6ddcd6dd9b6dd6a6dd3a6dd096dcd86dca86d,
        0xc776dc476dc176dbe86dbb86db886db596db2a6dafb6dacc6da9d6da6e6da406,
        0xda116d9e36d9b56d9876d9596d92c6d8fe6d8d16d8a46d8776d84a6d81d6d7f0,
        0x6d7c46d7976d76b6d73f6d7136d6e76d6bb6d6906d6646d6396d60d6d5e26d5b,
        0x76d58d6d5626d5376d50d6d4e36d4b86d48e6d4646d43a6d4116d3e76d3be6d3,
        0x946d36b6d3426d3196d2f06d2c76d29f6d2766d24e6d2266d1fd6d1d56d1ae6d,
        0x1866d15e6d1366d10f6d0e86d0c06d0996d0726d04b6d0256cffe6cfd76cfb16,
        0xcf8b6cf646cf3e6cf186cef26cecd6cea76ce816ce5c6ce366ce116cdec6cdc7,
        0x6cda26cd7d6cd586cd346cd0f6cceb6ccc66cca26cc7e6cc5a6cc366cc126cbe,
        0xf6cbcb6cba76cb846cb616cb3d6cb1a6caf76cad46cab26ca8f6ca6c6ca4a6ca,
        0x276ca056c9e36c9c06c99e6c97c6c95a6c9396c9176c8f56c8d46c8b26c8916c,
        0x8706c84f6c82e6c80d6c7ec6c7cb6c7aa6c78a6c7696c7496c7296c7086c6e86,
        0xc6c86c6a86c6886c6696c6496c6296c60a6c5ea6c5cb6c5ac6c58c6c56d6c54e,
        0x6c52f6c5116c4f26c4d36c4b46c4966c4786c4596c43b6c41d6c3ff6c3e16c3c,
        0x36c3a56c3876c3696c34c6c32e6c3116c2f36c2d66c2b96c29c6c27f6c2626c2,
        0x456c2286c20b6c1ef6c1d26c1b66c1996c17d6c1616c1446c1286c10c6c0f06c,
        0x0d56c0b96c09d6c0816c0666c04a6c02f6c0146bff86bfdd6bfc26bfa76bf8c6,
        0xbf716bf566bf3b6bf216bf066beec6bed16beb76be9d6be826be686be4e6be34,
        0x6be1a6be006bde66bdcd6bdb36bd996bd806bd666bd4d6bd346bd1b6bd016bce,
        0x86bccf6bcb66bc9d6bc856bc6c6bc536bc3b6bc226bc0a6bbf16bbd96bbc16bb,
        0xa86bb906bb786bb606bb486bb306bb196bb016bae96bad26baba6baa36ba8b6b,
        0xa746ba5d6ba456ba2e6ba176ba006b9e96b9d26b9bc6b9a56b98e6b9786b9616,
        0xb94b6b9346b91e6b9086b8f16b8db6b8c56b8af6b8996b8836b86d6b8586b842,
        0x6b82c6b8176b8016b7ec6b7d66b7c16b7ac6b7966b7816b76c6b7576b7426b72,
        0xd6b7196b7046b6ef6b6da6b6c66b6b16b69d6b6886b6746b6606b64c6b6376b6,
        0x236b60f6b5fb6b5e76b5d46b5c06b5ac6b5986b5856b5716b55e6b54a6b5376b,
        0x5246b5106b4fd6b4ea6b4d76b4c46b4b16b49e6b48b6b4786b4666b4536b4406,
        0xb42e6b41b6b4096b3f76b3e46b3d26b3c06b3ae6b39c6b3896b3786b3666b354,
        0x6b3426b3306b31f6b30d6b2fb6b2ea6b2d86b2c76b2b66b2a46b2936b2826b27,
        0x16b2606b24f6b23e6b22d6b21c6b20b6b1fb6b1ea6b1d96b1c96b1b86b1a86b1,
        0x986b1876b1776b1676b1576b1476b1376b1276b1176b1076b0f76b0e76b0d76b,
        0x0c86b0b86b0a96b0996b08a6b07a6b06b6b05c6b04d6b03d6b02e6b01f6b0106,
        0xb0016aff26afe46afd56afc66afb76afa96af9a6af8c6af7d6af6f6af616af52,
        0x6af446af366af286af1a6af0c6aefe6aef06aee26aed46aec66aeb96aeab6ae9,
        0xe6ae906ae836ae756ae686ae5b6ae4d6ae406ae336ae266ae196ae0c6adff6ad,
        0xf26ade56add86adcc6adbf6adb26ada66ad996ad8d6ad806ad746ad686ad5c6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad076acfc6acf06ace46acd96accd6acc16,
        0xacb66acaa6ac9f6ac946ac886ac7d6ac726ac676ac5c6ac516ac466ac3b6ac30,
        0x6ac256ac1b6ac106ac056abfb6abf06abe66abdb6abd16abc76abbc6abb26aba,
        0x86ab9e6ab946ab8a6ab806ab766ab6c6ab626ab596ab4f6ab456ab3c6ab326ab,
        0x296ab1f6ab166ab0d6ab036aafa6aaf16aae86aadf6aad66aacd6aac46aabb6a,
        0xab26aaaa6aaa16aa986aa906aa876aa7f6aa776aa6e6aa666aa5e6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1e6aa166aa0e6aa076a9ff6a9f76a9f06a9e8,
        0x6a9e16a9da6a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xd6a9866a97f6a9796a9726a96c6a9666a95f6a9596a9536a94c6a9466a9406a9,
        0x3a6a9346a92e6a9296a9236a91d6a9176a9126a90c6a9076a9016a8fc6a8f66a,
        0x8f16a8ec6a8e76a8e16a8dc6a8d76a8d26a8cd6a8c96a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88b6a8876a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8436a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8186a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 209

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
        checkHeight grid (reachTick 138 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 209 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 209 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P209
