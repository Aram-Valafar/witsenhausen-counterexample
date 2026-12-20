import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7b17c6c87c5537c3657c1147be817bbad7b8bc7b5b47b2a17af8c7ac8,
        0x17a97f7a68a7a3a37a0d179e1079b64798c87963e793c77916378f0f78cca78a,
        0x95788717865a78451782557806677e8377cad77ae17792077769775bc7741977,
        0x27e770ed76f6376de276c6876af77698c76827766ca7657376422762d8761927,
        0x605375f1975de475cb475b8975a6375941758247570b755f6754e6753d9752d0,
        0x751cb750ca74fcb74ed174dda74ce674bf574b0774a1d74935748507476e7468,
        0xe745b2744d8744007432b7425874188740ba73fee73f2473e5d73d9873cd573c,
        0x1373b5473a97739dc739227386b737b5737017364f7359e734ef734427339673,
        0x2ec732437319c730f77305372fb072f0f72e6f72dd072d3372c9872bfd72b647,
        0x2acc72a35729a07290b72878727e672755726c672637725a97251d7249272407,
        0x7237e722f67226e721e872163720de7205b71fd871f5771ed671e5671dd771d5,
        0x971cdc71c6071be471b6971af071a76719fe71987719107189a71825717b0717,
        0x3d716ca71657715e671575715047149571426713b87134a712de712717120671,
        0x19b71130710c77105e70ff570f8d70f2670ebf70e5970df370d8e70d2a70cc67,
        0x0c6370c0070b9e70b3c70adb70a7a70a1a709ba7095b708fc7089e70840707e3,
        0x707867072a706ce7067370618705be705647050a704b17045870400703a87035,
        0x1702fa702a47024e701f8701a37014e700fa700a5700526ffff6ffac6ff596ff,
        0x076feb56fe646fe136fdc36fd726fd226fcd36fc846fc356fbe66fb986fb4b6f,
        0xafd6fab06fa636fa176f9cb6f97f6f9346f8e96f89e6f8536f8096f7bf6f7766,
        0xf72d6f6e46f69b6f6536f60b6f5c36f57c6f5356f4ee6f4a76f4616f41b6f3d5,
        0x6f3906f34b6f3066f2c26f27d6f2396f1f56f1b26f16f6f12c6f0e96f0a76f06,
        0x56f0236efe16efa06ef5e6ef1d6eedd6ee9c6ee5c6ee1c6eddd6ed9d6ed5e6ed,
        0x1f6ece06eca26ec646ec266ebe86ebaa6eb6d6eb306eaf36eab66ea7a6ea3d6e,
        0xa016e9c66e98a6e94f6e9136e8d86e89e6e8636e8296e7ef6e7b56e77b6e7426,
        0xe7086e6cf6e6966e65e6e6256e5ed6e5b56e57d6e5456e50d6e4d66e49f6e468,
        0x6e4316e3fb6e3c46e38e6e3586e3226e2ec6e2b76e2826e24c6e2176e1e36e1a,
        0xe6e17a6e1456e1116e0dd6e0aa6e0766e0436e00f6dfdc6dfa96df776df446df,
        0x126dedf6dead6de7b6de4a6de186dde66ddb56dd846dd536dd226dcf26dcc16d,
        0xc916dc606dc306dc006dbd16dba16db726db426db136dae46dab56da876da586,
        0xda2a6d9fb6d9cd6d99f6d9716d9446d9166d8e96d8bb6d88e6d8616d8346d807,
        0x6d7db6d7ae6d7826d7566d72a6d6fe6d6d26d6a66d67b6d64f6d6246d5f96d5c,
        0xe6d5a36d5786d54d6d5236d4f86d4ce6d4a46d47a6d4506d4266d3fd6d3d36d3,
        0xaa6d3806d3576d32e6d3056d2dd6d2b46d28b6d2636d23a6d2126d1ea6d1c26d,
        0x19a6d1736d14b6d1236d0fc6d0d56d0ae6d0866d0606d0396d0126cfeb6cfc56,
        0xcf9e6cf786cf526cf2c6cf066cee06ceba6ce956ce6f6ce4a6ce246cdff6cdda,
        0x6cdb56cd906cd6b6cd476cd226ccfe6ccd96ccb56cc916cc6d6cc496cc256cc0,
        0x16cbdd6cbba6cb966cb736cb506cb2c6cb096cae66cac36caa16ca7e6ca5b6ca,
        0x396ca176c9f46c9d26c9b06c98e6c96c6c94a6c9286c9076c8e56c8c46c8a26c,
        0x8816c8606c83f6c81e6c7fd6c7dc6c7bb6c79b6c77a6c75a6c7396c7196c6f96,
        0xc6d96c6b96c6996c6796c6596c6396c61a6c5fa6c5db6c5bc6c59c6c57d6c55e,
        0x6c53f6c5206c5026c4e36c4c46c4a66c4876c4696c44a6c42c6c40e6c3f06c3d,
        0x26c3b46c3966c3796c35b6c33d6c3206c3026c2e56c2c86c2ab6c28e6c2716c2,
        0x546c2376c21a6c1fd6c1e16c1c46c1a86c18b6c16f6c1536c1376c11b6c0ff6c,
        0x0e36c0c76c0ab6c0906c0746c0586c03d6c0226c0066bfeb6bfd06bfb56bf9a6,
        0xbf7f6bf646bf496bf2e6bf146bef96bedf6bec46beaa6be906be766be5b6be41,
        0x6be276be0d6bdf46bdda6bdc06bda66bd8d6bd736bd5a6bd416bd276bd0e6bcf,
        0x56bcdc6bcc36bcaa6bc916bc786bc606bc476bc2f6bc166bbfe6bbe56bbcd6bb,
        0xb56bb9d6bb846bb6c6bb546bb3d6bb256bb0d6baf56bade6bac66baaf6ba976b,
        0xa806ba686ba516ba3a6ba236ba0c6b9f56b9de6b9c76b9b06b99a6b9836b96d6,
        0xb9566b9406b9296b9136b8fd6b8e66b8d06b8ba6b8a46b88e6b8786b8636b84d,
        0x6b8376b8226b80c6b7f76b7e16b7cc6b7b76b7a16b78c6b7776b7626b74d6b73,
        0x86b7236b70e6b6fa6b6e56b6d06b6bc6b6a76b6936b67e6b66a6b6566b6426b6,
        0x2e6b61a6b6056b5f26b5de6b5ca6b5b66b5a26b58f6b57b6b5686b5546b5416b,
        0x52d6b51a6b5076b4f46b4e16b4ce6b4bb6b4a86b4956b4826b46f6b45c6b44a6,
        0xb4376b4256b4126b4006b3ed6b3db6b3c96b3b76b3a56b3936b3816b36f6b35d,
        0x6b34b6b3396b3286b3166b3046b2f36b2e16b2d06b2be6b2ad6b29c6b28b6b27,
        0xa6b2686b2576b2466b2366b2256b2146b2036b1f26b1e26b1d16b1c16b1b06b1,
        0xa06b1906b17f6b16f6b15f6b14f6b13f6b12f6b11f6b10f6b0ff6b0ef6b0df6b,
        0x0d06b0c06b0b06b0a16b0926b0826b0736b0636b0546b0456b0366b0276b0186,
        0xb0096affa6afeb6afdc6afce6afbf6afb06afa26af936af856af766af686af5a,
        0x6af4b6af3d6af2f6af216af136af056aef76aee96aedb6aecd6aec06aeb26aea,
        0x46ae976ae896ae7c6ae6f6ae616ae546ae476ae3a6ae2c6ae1f6ae126ae056ad,
        0xf86adec6addf6add26adc56adb96adac6ada06ad936ad876ad7a6ad6e6ad626a,
        0xd566ad496ad3d6ad316ad256ad196ad0d6ad026acf66acea6acde6acd36acc76,
        0xacbc6acb06aca56ac996ac8e6ac836ac786ac6d6ac616ac566ac4b6ac416ac36,
        0x6ac2b6ac206ac156ac0b6ac006abf56abeb6abe16abd66abcc6abc16abb76aba,
        0xd6aba36ab996ab8f6ab856ab7b6ab716ab676ab5d6ab546ab4a6ab406ab376ab,
        0x2d6ab246ab1b6ab116ab086aaff6aaf66aaec6aae36aada6aad16aac96aac06a,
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
        0x7c7d87c73c7c60b7c4587c2377bfc47bd0f7ba2c7b72f7b4217b10d7adfd7aaf,
        0x77a7fc7a50e7a23279f6979cb379a0f7977d794fd792907903478de778bab789,
        0x7f78761785517834f7815a77f7177d9577bc4779fe7784277690774e87734977,
        0x1b37702676ea176d2376bae76a3f768d8767777661d764c97637b76233760f17,
        0x5fb475e7d75d4b75c1d75af5759d1758b175796756807556d7545e753547524d,
        0x751497504a74f4d74e5474d5f74c6d74b7d74a91749a8748c2747de746fd7461,
        0xf745447446b74395742c1741ef741207405373f8973ec073dfa73d3673c7473b,
        0xb373af573a397397f738c67380f7375b736a7735f67354673498733ec7334173,
        0x297731f073149730a47300172f5f72ebf72e1f72d8272ce572c4a72bb072b187,
        0x2a80729ea72955728c17282f7279d7270d7267e725f072563724d77244c723c2,
        0x7233a722b27222b721a5721207209c7201971f9771f1671e9671e1771d9871d1,
        0xa71c9e71c2271ba771b2c71ab371a3a719c27194b718d57185f717ea71776717,
        0x03716907161e715ad7153c714cd7145d713ef7138171314712a77123b711d071,
        0x166710fb710927102970fc170f5970ef270e8c70e2670dc170d5c70cf870c947,
        0x0c3170bcf70b6d70b0b70aaa70a4a709ea7098a7092b708cd7086f70812707b5,
        0x70758706fc706a070645705eb7059170537704de704857042c703d47037d7032,
        0x6702cf7027970223701cd7017870124700cf7007c700286ffd56ff826ff306fe,
        0xde6fe8d6fe3c6fdeb6fd9a6fd4a6fcfb6fcab6fc5c6fc0e6fbbf6fb716fb246f,
        0xad76fa8a6fa3d6f9f16f9a56f9596f90e6f8c36f8786f82e6f7e46f79b6f7516,
        0xf7086f6bf6f6776f62f6f5e76f59f6f5586f5116f4ca6f4846f43e6f3f86f3b3,
        0x6f36d6f3286f2e46f29f6f25b6f2176f1d46f1906f14d6f10a6f0c86f0866f04,
        0x46f0026efc06ef7f6ef3e6eefd6eebd6ee7c6ee3c6edfc6edbd6ed7e6ed3e6ed,
        0x006ecc16ec836ec446ec076ebc96eb8b6eb4e6eb116ead46ea986ea5b6ea1f6e,
        0x9e36e9a86e96c6e9316e8f66e8bb6e8806e8466e80c6e7d26e7986e75e6e7256,
        0xe6ec6e6b36e67a6e6416e6096e5d16e5996e5616e5296e4f26e4bb6e4836e44d,
        0x6e4166e3df6e3a96e3736e33d6e3076e2d26e29c6e2676e2326e1fd6e1c86e19,
        0x46e15f6e12b6e0f76e0c36e0906e05c6e0296dff66dfc36df906df5d6df2b6de,
        0xf86dec66de946de626de316ddff6ddce6dd9d6dd6c6dd3b6dd0a6dcd96dca96d,
        0xc796dc486dc186dbe96dbb96db896db5a6db2b6dafc6dacd6da9e6da6f6da416,
        0xda126d9e46d9b66d9886d95a6d92d6d8ff6d8d26d8a56d8786d84b6d81e6d7f1,
        0x6d7c46d7986d76c6d7406d7146d6e86d6bc6d6906d6656d63a6d60e6d5e36d5b,
        0x86d58d6d5636d5386d50e6d4e36d4b96d48f6d4656d43b6d4116d3e86d3be6d3,
        0x956d36c6d3436d31a6d2f16d2c86d2a06d2776d24f6d2266d1fe6d1d66d1ae6d,
        0x1866d15f6d1376d1106d0e86d0c16d09a6d0736d04c6d0256cfff6cfd86cfb26,
        0xcf8b6cf656cf3f6cf196cef36cecd6cea76ce826ce5c6ce376ce126cded6cdc8,
        0x6cda36cd7e6cd596cd346cd106cceb6ccc76cca36cc7f6cc5b6cc376cc136cbe,
        0xf6cbcc6cba86cb856cb616cb3e6cb1b6caf86cad56cab26ca8f6ca6d6ca4a6ca,
        0x286ca056c9e36c9c16c99f6c97d6c95b6c9396c9176c8f66c8d46c8b36c8926c,
        0x8706c84f6c82e6c80d6c7ec6c7cc6c7ab6c78a6c76a6c7496c7296c7096c6e96,
        0xc6c96c6a96c6896c6696c6496c62a6c60a6c5eb6c5cb6c5ac6c58d6c56e6c54f,
        0x6c5306c5116c4f26c4d36c4b56c4966c4786c45a6c43b6c41d6c3ff6c3e16c3c,
        0x36c3a56c3876c36a6c34c6c32f6c3116c2f46c2d76c2b96c29c6c27f6c2626c2,
        0x456c2286c20c6c1ef6c1d36c1b66c19a6c17d6c1616c1456c1296c10d6c0f16c,
        0x0d56c0b96c09d6c0826c0666c04b6c02f6c0146bff96bfdd6bfc26bfa76bf8c6,
        0xbf716bf576bf3c6bf216bf076beec6bed26beb76be9d6be836be686be4e6be34,
        0x6be1a6be016bde76bdcd6bdb36bd9a6bd806bd676bd4d6bd346bd1b6bd026bce,
        0x96bcd06bcb76bc9e6bc856bc6c6bc536bc3b6bc226bc0a6bbf16bbd96bbc16bb,
        0xa96bb906bb786bb606bb486bb316bb196bb016bae96bad26baba6baa36ba8b6b,
        0xa746ba5d6ba466ba2f6ba176ba006b9ea6b9d36b9bc6b9a56b98e6b9786b9616,
        0xb94b6b9346b91e6b9086b8f26b8db6b8c56b8af6b8996b8836b86e6b8586b842,
        0x6b82c6b8176b8016b7ec6b7d66b7c16b7ac6b7976b7826b76c6b7576b7426b72,
        0xe6b7196b7046b6ef6b6db6b6c66b6b26b69d6b6896b6746b6606b64c6b6386b6,
        0x246b60f6b5fc6b5e86b5d46b5c06b5ac6b5996b5856b5716b55e6b54a6b5376b,
        0x5246b5106b4fd6b4ea6b4d76b4c46b4b16b49e6b48b6b4796b4666b4536b4416,
        0xb42e6b41b6b4096b3f76b3e46b3d26b3c06b3ae6b39c6b38a6b3786b3666b354,
        0x6b3426b3306b31f6b30d6b2fb6b2ea6b2d96b2c76b2b66b2a56b2936b2826b27,
        0x16b2606b24f6b23e6b22d6b21c6b20c6b1fb6b1ea6b1da6b1c96b1b96b1a86b1,
        0x986b1876b1776b1676b1576b1476b1376b1276b1176b1076b0f76b0e76b0d86b,
        0x0c86b0b86b0a96b0996b08a6b07a6b06b6b05c6b04d6b03d6b02e6b01f6b0106,
        0xb0016aff36afe46afd56afc66afb86afa96af9a6af8c6af7d6af6f6af616af52,
        0x6af446af366af286af1a6af0c6aefe6aef06aee26aed46aec76aeb96aeab6ae9,
        0xe6ae906ae836ae756ae686ae5b6ae4d6ae406ae336ae266ae196ae0c6adff6ad,
        0xf26ade56add86adcc6adbf6adb26ada66ad996ad8d6ad816ad746ad686ad5c6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad086acfc6acf06ace46acd96accd6acc16,
        0xacb66acab6ac9f6ac946ac896ac7d6ac726ac676ac5c6ac516ac466ac3b6ac30,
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

private def grid := tile 138 210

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
        checkHeight grid (reachTick 138 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 210 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 210 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P210
