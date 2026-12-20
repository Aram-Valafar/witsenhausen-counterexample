import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777f7777de777b3777787772c776d277667775ef77568774d4774327738,
        0x6772cf7720d771417706e76f9276eaf76dc676cd676be176ae9769ec768eb767,
        0xe7766e2765da764d0763c5762b9761ad760a175f9475e8975d7c75c7175b6775,
        0xa5d759557584e757487564475542754417534175243751487504e74f5674e5f7,
        0x4d6b74c7974b8974a9a749ae748c4747db746f5746117452e7444e7436f74293,
        0x741b8740e07400973f3473e6173d9073cc173bf473b2873a5e73996738d07380,
        0xb7374873687735c7735097344d73392732d9732227316c730b77300472f5372e,
        0xa372df472d4772c9b72bf072b4772a9f729f972954728b07280e7276c726cc72,
        0x62d72590724f472458723be723257228e721f772161720cd7203a71fa771f167,
        0x1e8671df671d6871cdb71c4f71bc471b3971ab071a28719a071919718947180f,
        0x7178b717087168671605715847150471486714087138a7130e71292712177119,
        0xd71124710ab7103370fbc70f4670ed070e5b70de770d7370d0070c8e70c1c70b,
        0xab70b3b70acc70a5d709ee7098070913708a77083b707d070765706fb7069170,
        0x628705c070558704f17048a70424703bf7035a702f5702917022e701cb701687,
        0x0106700a5700446ffe36ff836ff246fec56fe676fe086fdab6fd4e6fcf16fc95,
        0x6fc396fbde6fb836fb296facf6fa756fa1c6f9c36f96b6f9136f8bc6f8656f80,
        0xe6f7b86f7626f70c6f6b76f6636f60f6f5bb6f5676f5146f4c16f46f6f41d6f3,
        0xcb6f37a6f3296f2d86f2886f2386f1e96f1996f14b6f0fc6f0ae6f0606f0136e,
        0xfc56ef796ef2c6eee06ee946ee486edfd6edb26ed686ed1d6ecd36ec8a6ec406,
        0xebf76ebae6eb666eb1d6ead56ea8e6ea476e9ff6e9b96e9726e92c6e8e66e8a0,
        0x6e85b6e8166e7d16e78c6e7486e7046e6c06e67c6e6396e5f66e5b36e5716e52,
        0xe6e4ec6e4ab6e4696e4286e3e76e3a66e3656e3256e2e56e2a56e2666e2266e1,
        0xe76e1a86e1696e12b6e0ed6e0af6e0716e0336dff66dfb96df7c6df3f6df036d,
        0xec76de8a6de4f6de136ddd86dd9c6dd616dd276dcec6dcb26dc776dc3d6dc046,
        0xdbca6db916db576db1e6dae66daad6da756da3c6da046d9cc6d9956d95d6d926,
        0x6d8ef6d8b86d8816d84b6d8146d7de6d7a86d7726d73d6d7076d6d26d69d6d66,
        0x86d6336d5fe6d5ca6d5966d5616d52d6d4fa6d4c66d4936d45f6d42c6d3f96d3,
        0xc76d3946d3616d32f6d2fd6d2cb6d2996d2676d2366d2056d1d36d1a26d1716d,
        0x1416d1106d0e06d0af6d07f6d04f6d01f6cff06cfc06cf916cf616cf326cf036,
        0xced46cea66ce776ce496ce1a6cdec6cdbe6cd916cd636cd356cd086ccda6ccad,
        0x6cc806cc536cc276cbfa6cbce6cba16cb756cb496cb1d6caf16cac56ca9a6ca6,
        0xe6ca436ca186c9ed6c9c26c9976c96c6c9426c9176c8ed6c8c36c8996c86f6c8,
        0x456c81b6c7f26c7c86c79f6c7766c74c6c7236c6fb6c6d26c6a96c6816c6586c,
        0x6306c6086c5e06c5b86c5906c5686c5416c5196c4f26c4cb6c4a36c47c6c4556,
        0xc42f6c4086c3e16c3bb6c3946c36e6c3486c3226c2fc6c2d66c2b06c28b6c265,
        0x6c2406c21a6c1f56c1d06c1ab6c1866c1616c13d6c1186c0f46c0cf6c0ab6c08,
        0x76c0636c03f6c01b6bff76bfd36bfb06bf8c6bf696bf456bf226beff6bedc6be,
        0xb96be966be746be516be2f6be0c6bdea6bdc76bda56bd836bd616bd3f6bd1e6b,
        0xcfc6bcda6bcb96bc976bc766bc556bc346bc136bbf26bbd16bbb06bb8f6bb6f6,
        0xbb4e6bb2e6bb0e6baed6bacd6baad6ba8d6ba6d6ba4d6ba2e6ba0e6b9ee6b9cf,
        0x6b9b06b9906b9716b9526b9336b9146b8f56b8d66b8b86b8996b87b6b85c6b83,
        0xe6b81f6b8016b7e36b7c56b7a76b7896b76b6b74e6b7306b7136b6f56b6d86b6,
        0xba6b69d6b6806b6636b6466b6296b60c6b5ef6b5d36b5b66b59a6b57d6b5616b,
        0x5446b5286b50c6b4f06b4d46b4b86b49c6b4816b4656b4496b42e6b4126b3f76,
        0xb3dc6b3c06b3a56b38a6b36f6b3546b3396b31f6b3046b2e96b2cf6b2b46b29a,
        0x6b27f6b2656b24b6b2316b2176b1fd6b1e36b1c96b1af6b1956b17c6b1626b14,
        0x96b12f6b1166b0fd6b0e36b0ca6b0b16b0986b07f6b0676b04e6b0356b01c6b0,
        0x046afeb6afd36afba6afa26af8a6af726af5a6af426af2a6af126aefa6aee26a,
        0xeca6aeb36ae9b6ae846ae6c6ae556ae3e6ae266ae0f6adf86ade16adca6adb36,
        0xad9c6ad866ad6f6ad586ad426ad2b6ad156acfe6ace86acd26acbb6aca56ac8f,
        0x6ac796ac636ac4d6ac386ac226ac0c6abf76abe16abcc6abb66aba16ab8b6ab7,
        0x66ab616ab4c6ab376ab226ab0d6aaf86aae36aacf6aaba6aaa56aa916aa7c6aa,
        0x686aa536aa3f6aa2b6aa176aa036a9ee6a9da6a9c76a9b36a99f6a98b6a9776a,
        0x9646a9506a93d6a9296a9166a9026a8ef6a8dc6a8c96a8b66a8a36a8906a87d6,
        0xa86a6a8576a8446a8326a81f6a80c6a7fa6a7e76a7d56a7c36a7b06a79e6a78c,
        0x6a77a6a7686a7566a7446a7326a7206a70e6a6fd6a6eb6a6da6a6c86a6b76a6a,
        0x56a6946a6836a6716a6606a64f6a63e6a62d6a61c6a60b6a5fa6a5e96a5d96a5,
        0xc86a5b76a5a76a5966a5866a5766a5656a5556a5456a5356a5256a5156a5056a,
        0x4f56a4e56a4d56a4c56a4b56a4a66a4966a4876a4776a4686a4586a4496a43a6,
        0xa42b6a41b6a40c6a3fd6a3ee6a3df6a3d16a3c26a3b36a3a46a3966a3876a378,
        0x6a36a6a35c6a34d6a33f6a3316a3226a3146a3066a2f86a2ea6a2dc6a2ce6a2c,
        0x16a2b36a2a56a2976a28a6a27c6a26f6a2616a2546a2476a2396a22c6a21f6a2,
        0x126a2056a1f86a1eb6a1de6a1d16a1c46a1b76a1ab6a19e6a1926a1856a1796a,
        0x16c6a1606a1546a1476a13b6a12f6a1236a1176a10b6a0ff6a0f36a0e76a0dc6,
        0xa0d06a0c46a0b96a0ad6a0a26a0966a08b6a07f6a0746a0696a05e6a0536a048,
        0x6a03d6a0326a0276a01c6a0116a00669ffc69ff169fe669fdc69fd269fc769fb,
        0xd69fb269fa869f9e69f9469f8a69f8069f7669f6c69f6269f5869f4e69f4569f,
        0x3b69f3169f2869f1e69f1569f0c69f0269ef969ef069ee769edd69ed469ecb69,
        0xec269eba69eb169ea869e9f69e9769e8e69e8569e7d69e7469e6c69e6469e5b6,
        0x9e5369e4b69e4369e3b69e3369e2b69e2369e1b69e1369e0b69e0469dfc69df4,
        0x69ded69de569dde69dd769dcf69dc869dc169dba69db369dac69da569d9e69d9,
        0x769d9069d8969d8369d7c69d7569d6f69d6869d6269d5b69d5569d4f69d4969d,
        0x4369d3c69d3669d3069d2b69d2569d1f69d1969d1369d0e69d0869d0369cfd69,
        0xcf869cf269ced69ce869ce369cde69cd869cd369cce69cca69cc569cc069cbb6,
        0x9cb669cb269cad69ca969ca469ca069c9c69c9769c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7369c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fc777eb777c87779577752776ff7769c7762b775ab7751d77483773dc7732,
        0xa7726e771a7770d776fff76f2076e3a76d4d76c5b76b6476a697696a76868767,
        0x647665d765547644a7633e76232761267601a75f0e75e0175cf675beb75ae175,
        0x9d8758d1757ca756c5755c2754c0753c0752c1751c5750ca74fd174eda74de47,
        0x4cf174c0074b1174a23749387484f74767746827459f744be743de7430174225,
        0x7414c7407473f9e73eca73df873d2873c5a73b8d73ac3739fa739327386d737a,
        0x9736e77362773568734ab733ef733357327d731c6731117305d72fab72efa72e,
        0x4b72d9d72cf072c4572b9b72af372a4c729a6729027285f727bd7271c7267d72,
        0x5de72541724a67240b72371722d972242721ac721177208371ff071f5e71ece7,
        0x1e3e71daf71d2171c9571c0971b7e71af471a6c719e47195d718d671851717cd,
        0x71749716c771645715c471544714c571446713c97134c712d071255711da7116,
        0x0710e77106f70ff870f8170f0b70e9570e2170dad70d3a70cc770c5570be470b,
        0x7370b0370a9470a25709b77094a708dd70871708057079a70730706c67065d70,
        0x5f47058c70525704be70457703f17038c70327702c37025f701fc70199701377,
        0x00d570074700146ffb36ff546fef46fe966fe376fdda6fd7c6fd1f6fcc36fc67,
        0x6fc0b6fbb06fb566fafc6faa26fa486f9f06f9976f93f6f8e76f8906f8396f7e,
        0x36f78d6f7376f6e26f68d6f6396f5e46f5916f53d6f4eb6f4986f4466f3f46f3,
        0xa26f3516f3016f2b06f2606f2106f1c16f1726f1236f0d56f0876f0396efec6e,
        0xf9f6ef526ef066eeba6ee6e6ee236edd86ed8d6ed426ecf86ecae6ec656ec1b6,
        0xebd36eb8a6eb416eaf96eab26ea6a6ea236e9dc6e9956e94f6e9096e8c36e87d,
        0x6e8386e7f36e7ae6e76a6e7266e6e26e69e6e65b6e6186e5d56e5926e5506e50,
        0xd6e4cb6e48a6e4486e4076e3c66e3866e3456e3056e2c56e2856e2466e2076e1,
        0xc86e1896e14a6e10c6e0ce6e0906e0526e0156dfd76df9a6df5e6df216dee56d,
        0xea86de6d6de316ddf56ddba6dd7f6dd446dd096dccf6dc946dc5a6dc206dbe76,
        0xdbad6db746db3b6db026dac96da916da586da206d9e86d9b16d9796d9426d90a,
        0x6d8d36d89d6d8666d82f6d7f96d7c36d78d6d7576d7226d6ec6d6b76d6826d64,
        0xd6d6196d5e46d5b06d57b6d5476d5146d4e06d4ac6d4796d4466d4136d3e06d3,
        0xad6d37b6d3486d3166d2e46d2b26d2806d24f6d21d6d1ec6d1bb6d18a6d1596d,
        0x1286d0f86d0c76d0976d0676d0376d0076cfd86cfa86cf796cf4a6cf1b6ceec6,
        0xcebd6ce8e6ce606ce326ce036cdd56cda76cd7a6cd4c6cd1e6ccf16ccc46cc97,
        0x6cc6a6cc3d6cc106cbe46cbb76cb8b6cb5f6cb336cb076cadb6cab06ca846ca5,
        0x96ca2d6ca026c9d76c9ac6c9826c9576c92c6c9026c8d86c8ae6c8846c85a6c8,
        0x306c8066c7dd6c7b36c78a6c7616c7386c70f6c6e66c6be6c6956c66c6c6446c,
        0x61c6c5f46c5cc6c5a46c57c6c5546c52d6c5056c4de6c4b76c4906c4696c4426,
        0xc41b6c3f56c3ce6c3a86c3816c35b6c3356c30f6c2e96c2c36c29e6c2786c252,
        0x6c22d6c2086c1e36c1be6c1996c1746c14f6c12a6c1066c0e16c0bd6c0996c07,
        0x56c0516c02d6c0096bfe56bfc16bf9e6bf7a6bf576bf346bf116beee6becb6be,
        0xa86be856be626be406be1d6bdfb6bdd96bdb66bd946bd726bd506bd2f6bd0d6b,
        0xceb6bcca6bca86bc876bc656bc446bc236bc026bbe16bbc06bba06bb7f6bb5f6,
        0xbb3e6bb1e6bafd6badd6babd6ba9d6ba7d6ba5d6ba3e6ba1e6b9fe6b9df6b9bf,
        0x6b9a06b9816b9626b9426b9236b9056b8e66b8c76b8a86b88a6b86b6b84d6b82,
        0xf6b8106b7f26b7d46b7b66b7986b77a6b75d6b73f6b7216b7046b6e66b6c96b6,
        0xac6b68f6b6716b6546b6376b61b6b5fe6b5e16b5c46b5a86b58b6b56f6b5536b,
        0x5366b51a6b4fe6b4e26b4c66b4aa6b48e6b4736b4576b43b6b4206b4056b3e96,
        0xb3ce6b3b36b3986b37d6b3626b3476b32c6b3116b2f66b2dc6b2c16b2a76b28c,
        0x6b2726b2586b23e6b2246b20a6b1f06b1d66b1bc6b1a26b1896b16f6b1556b13,
        0xc6b1236b1096b0f06b0d76b0be6b0a56b08c6b0736b05a6b0416b0296b0106af,
        0xf76afdf6afc76afae6af966af7e6af666af4e6af366af1e6af066aeee6aed66a,
        0xebf6aea76ae8f6ae786ae616ae496ae326ae1b6ae046aded6add66adbf6ada86,
        0xad916ad7a6ad636ad4d6ad366ad206ad096acf36acdd6acc76acb06ac9a6ac84,
        0x6ac6e6ac586ac436ac2d6ac176ac016abec6abd66abc16abab6ab966ab816ab6,
        0xc6ab576ab416ab2c6ab176ab036aaee6aad96aac46aab06aa9b6aa866aa726aa,
        0x5e6aa496aa356aa216aa0d6a9f86a9e46a9d06a9bd6a9a96a9956a9816a96d6a,
        0x95a6a9466a9336a91f6a90c6a8f96a8e56a8d26a8bf6a8ac6a8996a8866a8736,
        0xa8606a84e6a83b6a8286a8166a8036a7f16a7de6a7cc6a7b96a7a76a7956a783,
        0x6a7716a75f6a74d6a73b6a7296a7176a7066a6f46a6e26a6d16a6bf6a6ae6a69,
        0xc6a68b6a67a6a6696a6586a6466a6356a6246a6146a6036a5f26a5e16a5d06a5,
        0xc06a5af6a59f6a58e6a57e6a56d6a55d6a54d6a53d6a52d6a51d6a50d6a4fd6a,
        0x4ed6a4dd6a4cd6a4bd6a4ae6a49e6a48e6a47f6a46f6a4606a4516a4416a4326,
        0xa4236a4146a4056a3f66a3e76a3d86a3c96a3ba6a3ac6a39d6a38e6a3806a371,
        0x6a3636a3546a3466a3386a32a6a31b6a30d6a2ff6a2f16a2e36a2d56a2c76a2b,
        0xa6a2ac6a29e6a2916a2836a2756a2686a25b6a24d6a2406a2336a2256a2186a2,
        0x0b6a1fe6a1f16a1e46a1d76a1cb6a1be6a1b16a1a46a1986a18b6a17f6a1726a,
        0x1666a15a6a14d6a1416a1356a1296a11d6a1116a1056a0f96a0ed6a0e16a0d66,
        0xa0ca6a0be6a0b36a0a76a09c6a0906a0856a07a6a06f6a0636a0586a04d6a042,
        0x6a0376a02c6a0216a0166a00c6a00169ff669fec69fe169fd769fcc69fc269fb,
        0x869fad69fa369f9969f8f69f8569f7b69f7169f6769f5d69f5369f4a69f4069f,
        0x3669f2d69f2369f1a69f1069f0769efe69ef469eeb69ee269ed969ed069ec769,
        0xebe69eb569eac69ea469e9b69e9269e8a69e8169e7969e7069e6869e5f69e576,
        0x9e4f69e4769e3f69e3769e2f69e2769e1f69e1769e0f69e0869e0069df869df1,
        0x69de969de269dda69dd369dcc69dc469dbd69db669daf69da869da169d9a69d9,
        0x369d8d69d8669d7f69d7969d7269d6c69d6569d5f69d5869d5269d4c69d4669d,
        0x4069d3969d3369d2e69d2869d2269d1c69d1669d1169d0b69d0569d0069cfa69,
        0xcf569cf069cea69ce569ce069cdb69cd669cd169ccc69cc769cc269cbe69cb96,
        0x9cb469cb069cab69ca769ca269c9e69c9969c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7569c7269c6e69c6a69c6769c6369c6069c5c69c5969c5669c5,
        0x369c5069c4d69c4969c4769c4469c4169c3e69c3b69c3969c3669c3369c3169c,
        0x2f69c2c69c2a69c2869c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 190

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
        checkHeight grid (reachTick 135 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 190 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 190 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 190 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 190 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 190 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 190 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P190
