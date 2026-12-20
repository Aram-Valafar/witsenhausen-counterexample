import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bf877be077bb877b8077b3977ae477a8077a0f77990779047786c777c,
        0xa7771c77665775a4774db7740a7733377254771707708776f9a76ea876db276c,
        0xb976bbf76ac1769c2768c1767bf766bd765ba764b7763b4762b1761af760ad75,
        0xfab75eab75dac75cae75bb175ab6759bc758c3757cc756d7755e3754f1754017,
        0x5312752267513b7505274f6b74e8674da374cc174be274b0474a287494e74876,
        0x747a0746cb745f974528744597438c742c0741f67412e7406873fa473ee173e1,
        0xf73d6073ca273be573b2a73a71739b9739037384e7379b736ea736397358a734,
        0xdd7343173386732dd732357318e730e97304572fa272f0172e6172dc272d2472,
        0xc8772bec72b5272ab972a217298a728f472860727cc7273a726a872618725887,
        0x24fa7246d723e072355722cb72241721b972131720aa7202471fa071f1c71e98,
        0x71e1671d9571d1471c9571c1671b9871b1a71a9e71a22719a77192d718b47183,
        0xb717c37174c716d671660715eb7157771503714907141e713ac7133b712cb712,
        0x5c711ed7117e71111710a47103770fcb70f6070ef570e8b70e2270db970d5170,
        0xce970c8270c1b70bb570b5070aeb70a8670a22709bf7095c708fa70898708377,
        0x07d67077670716706b770658705f97059b7053e704e17048570428703cd70372,
        0x70317702bd702637020a701b17015870100700a8700516fffa6ffa46ff4e6fef,
        0x86fea36fe4e6fdf96fda56fd526fcfe6fcab6fc596fc076fbb56fb636fb126fa,
        0xc16fa716fa216f9d16f9826f9336f8e46f8966f8486f7fb6f7ad6f7606f7146f,
        0x6c76f67b6f6306f5e46f5996f54f6f5046f4ba6f4706f4276f3de6f3956f34c6,
        0xf3046f2bc6f2746f22d6f1e66f19f6f1586f1126f0cc6f0866f0416effc6efb7,
        0x6ef726ef2e6eeea6eea66ee626ee1f6eddc6ed996ed576ed146ecd26ec906ec4,
        0xf6ec0e6ebcd6eb8c6eb4b6eb0b6eacb6ea8b6ea4b6ea0c6e9cd6e98e6e94f6e9,
        0x116e8d36e8956e8576e8196e7dc6e79f6e7626e7256e6e96e6ad6e6716e6356e,
        0x5f96e5be6e5836e5486e50d6e4d36e4986e45e6e4246e3eb6e3b16e3786e33f6,
        0xe3066e2cd6e2946e25c6e2246e1ec6e1b46e17c6e1456e10e6e0d76e0a06e069,
        0x6e0336dffd6dfc66df916df5b6df256def06debb6de856de516de1c6dde76ddb,
        0x36dd7f6dd4b6dd176dce36dcb06dc7c6dc496dc166dbe36dbb16db7e6db4c6db,
        0x1a6dae76dab66da846da526da216d9f06d9be6d98e6d95d6d92c6d8fc6d8cb6d,
        0x89b6d86b6d83b6d80b6d7dc6d7ac6d77d6d74e6d71f6d6f06d6c16d6936d6646,
        0xd6366d6086d5da6d5ac6d57e6d5516d5236d4f66d4c96d49c6d46f6d4426d415,
        0x6d3e96d3bc6d3906d3646d3386d30c6d2e16d2b56d2896d25e6d2336d2086d1d,
        0xd6d1b26d1876d15d6d1326d1086d0de6d0b46d08a6d0606d0366d00d6cfe36cf,
        0xba6cf916cf686cf3f6cf166ceed6cec46ce9c6ce746ce4b6ce236cdfb6cdd36c,
        0xdab6cd846cd5c6cd356cd0d6cce66ccbf6cc986cc716cc4a6cc236cbfd6cbd66,
        0xcbb06cb8a6cb646cb3d6cb186caf26cacc6caa66ca816ca5b6ca366ca116c9ec,
        0x6c9c76c9a26c97d6c9596c9346c9106c8eb6c8c76c8a36c87f6c85b6c8376c81,
        0x36c7ef6c7cc6c7a86c7856c7626c73f6c71b6c6f96c6d66c6b36c6906c66e6c6,
        0x4b6c6296c6066c5e46c5c26c5a06c57e6c55c6c53a6c5196c4f76c4d66c4b46c,
        0x4936c4726c4516c4306c40f6c3ee6c3cd6c3ad6c38c6c36c6c34b6c32b6c30b6,
        0xc2eb6c2cb6c2ab6c28b6c26b6c24b6c22c6c20c6c1ed6c1cd6c1ae6c18f6c170,
        0x6c1516c1326c1136c0f46c0d66c0b76c0996c07a6c05c6c03e6c0206c0016bfe,
        0x36bfc66bfa86bf8a6bf6c6bf4f6bf316bf146bef66bed96bebc6be9f6be826be,
        0x656be486be2b6be0e6bdf26bdd56bdb96bd9c6bd806bd646bd476bd2b6bd0f6b,
        0xcf36bcd86bcbc6bca06bc846bc696bc4d6bc326bc176bbfb6bbe06bbc56bbaa6,
        0xbb8f6bb746bb596bb3e6bb246bb096baef6bad46baba6ba9f6ba856ba6b6ba51,
        0x6ba376ba1d6ba036b9e96b9d06b9b66b99c6b9836b9696b9506b9376b91d6b90,
        0x46b8eb6b8d26b8b96b8a06b8876b86f6b8566b83d6b8256b80c6b7f46b7db6b7,
        0xc36b7ab6b7936b77b6b7636b74b6b7336b71b6b7036b6ec6b6d46b6bd6b6a56b,
        0x68e6b6766b65f6b6486b6316b61a6b6036b5ec6b5d56b5be6b5a76b5906b57a6,
        0xb5636b54d6b5366b5206b50a6b4f36b4dd6b4c76b4b16b49b6b4856b46f6b45a,
        0x6b4446b42e6b4196b4036b3ee6b3d86b3c36b3ae6b3986b3836b36e6b3596b34,
        0x46b32f6b31a6b3056b2f16b2dc6b2c76b2b36b29e6b28a6b2766b2616b24d6b2,
        0x396b2256b2116b1fd6b1e96b1d56b1c16b1ad6b19a6b1866b1726b15f6b14b6b,
        0x1386b1256b1116b0fe6b0eb6b0d86b0c56b0b26b09f6b08c6b0796b0676b0546,
        0xb0416b02f6b01c6b00a6aff76afe56afd36afc16afae6af9c6af8a6af786af66,
        0x6af546af436af316af1f6af0d6aefc6aeea6aed96aec76aeb66aea56ae946ae8,
        0x26ae716ae606ae4f6ae3e6ae2d6ae1c6ae0c6adfb6adea6adda6adc96adb96ad,
        0xa86ad986ad876ad776ad676ad576ad476ad366ad266ad176ad076acf76ace76a,
        0xcd76acc86acb86aca86ac996ac896ac7a6ac6b6ac5b6ac4c6ac3d6ac2e6ac1f6,
        0xac106ac016abf26abe36abd46abc66abb76aba86ab9a6ab8b6ab7d6ab6e6ab60,
        0x6ab526ab436ab356ab276ab196ab0b6aafd6aaef6aae16aad36aac66aab86aaa,
        0xa6aa9d6aa8f6aa826aa746aa676aa5a6aa4c6aa3f6aa326aa256aa186aa0b6a9,
        0xfe6a9f16a9e46a9d76a9cb6a9be6a9b16a9a56a9986a98c6a97f6a9736a9676a,
        0x95a6a94e6a9426a9366a92a6a91e6a9126a9066a8fa6a8ef6a8e36a8d76a8cc6,
        0xa8c06a8b46a8a96a89e6a8926a8876a87c6a8716a8656a85a6a84f6a8446a839,
        0x6a82f6a8246a8196a80e6a8046a7f96a7ef6a7e46a7da6a7cf6a7c56a7bb6a7b,
        0x06a7a66a79c6a7926a7886a77e6a7746a76a6a7616a7576a74d6a7436a73a6a7,
        0x306a7276a71d6a7146a70b6a7026a6f86a6ef6a6e66a6dd6a6d46a6cb6a6c26a,
        0x6b96a6b16a6a86a69f6a6976a68e6a6856a67d6a6756a66c6a6646a65c6a6546,
        0xa64b6a6436a63b6a6336a62b6a6246a61c6a6146a60c6a6056a5fd6a5f56a5ee,
        0x6a5e76a5df6a5d86a5d16a5c96a5c26a5bb6a5b46a5ad6a5a66a59f6a5986a59,
        0x26a58b6a5846a57e6a5776a5706a56a6a5646a55d6a5576a5516a54b6a5446a5,
        0x3e6a5386a5326a52d6a5276a5216a51b6a5156a5106a50a6a5056a4ff6a4fa6a,
        0x4f56a4ef6a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c26a4bd6a4b96,
        0xa4b46a4b06a4ab6a4a76a4a26a49e6a49a6a4956a4916a48d6a4896a4856a481,
        0x6a47d6a4796a4766a4726a46e6a46b6a4676a4646a4606a45d6a45a6a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfc77bec77bcc77b9c77b5d77b0f77ab277a47779cf7794a778b87781a7777,
        0x2776c0776047753f774727739e772c3771e1770fb7700f76f2076e2c76d3576c,
        0x3b76b3f76a41769417683f7673d7663b7653876435763327622f7612d7602b75,
        0xf2a75e2b75d2c75c2e75b3275a387593f75847757517565c7556975478753897,
        0x529b751b0750c674fde74ef874e1474d3174c5174b7274a96749bb748e27480a,
        0x747357466274590744c0743f2743257425b74192740cb7400573f4273e7f73db,
        0xf73d0073c4373b8773acd73a157395e738a8737f47374273691735e173533734,
        0x87733db7333173289731e17313b7309772ff472f5172eb172e1172d7372cd572,
        0xc3972b9f72b0572a6c729d57293f728aa7281672782726f172660725d0725417,
        0x24b3724267239a7230f72286721fd72174720ed7206771fe271f5d71eda71e57,
        0x71dd571d5471cd471c5571bd671b5971adc71a60719e47196a718f071877717f,
        0xf71787717117169b71625715b17153d714c971457713e5713747130371293712,
        0x24711b571147710da7106d7100170f9570f2b70ec070e5770ded70d8570d1d70,
        0xcb570c4e70be870b8270b1d70ab870a54709f17098e7092b708c970867708067,
        0x07a670746706e67068770628705ca7056d7050f704b370456703fb7039f70344,
        0x702ea7029070236701dd701847012c700d47007d700256ffcf6ff796ff236fec,
        0xd6fe786fe246fdcf6fd7b6fd286fcd56fc826fc306fbde6fb8c6fb3b6faea6fa,
        0x996fa496f9f96f9aa6f95a6f90c6f8bd6f86f6f8216f7d46f7876f73a6f6ed6f,
        0x6a16f6556f60a6f5bf6f5746f5296f4df6f4956f44c6f4026f3b96f3706f3286,
        0xf2e06f2986f2506f2096f1c26f17b6f1356f0ef6f0a96f0636f01e6efd96ef94,
        0x6ef506ef0c6eec86ee846ee406edfd6edba6ed786ed356ecf36ecb16ec706ec2,
        0xe6ebed6ebac6eb6b6eb2b6eaeb6eaab6ea6b6ea2c6e9ec6e9ad6e96f6e9306e8,
        0xf26e8b46e8766e8386e7fb6e7be6e7816e7446e7076e6cb6e68f6e6536e6176e,
        0x5dc6e5a06e5656e52b6e4f06e4b56e47b6e4416e4076e3ce6e3946e35b6e3226,
        0xe2e96e2b16e2786e2406e2086e1d06e1986e1616e1296e0f26e0bb6e0856e04e,
        0x6e0186dfe16dfab6df766df406df0a6ded56dea06de6b6de366de026ddcd6dd9,
        0x96dd656dd316dcfd6dcc96dc966dc636dc306dbfd6dbca6db976db656db336db,
        0x006dacf6da9d6da6b6da3a6da086d9d76d9a66d9756d9446d9146d8e36d8b36d,
        0x8836d8536d8236d7f46d7c46d7956d7656d7366d7076d6d96d6aa6d67b6d64d6,
        0xd61f6d5f16d5c36d5956d5676d53a6d50c6d4df6d4b26d4856d4586d42c6d3ff,
        0x6d3d36d3a66d37a6d34e6d3226d2f66d2cb6d29f6d2746d2496d21d6d1f26d1c,
        0x76d19d6d1726d1486d11d6d0f36d0c96d09f6d0756d04b6d0226cff86cfcf6cf,
        0xa56cf7c6cf536cf2a6cf016ced96ceb06ce886ce5f6ce376ce0f6cde76cdbf6c,
        0xd976cd706cd486cd216ccfa6ccd26ccab6cc846cc5d6cc376cc106cbea6cbc36,
        0xcb9d6cb776cb506cb2a6cb056cadf6cab96ca946ca6e6ca496ca246c9fe6c9d9,
        0x6c9b46c9906c96b6c9466c9226c8fd6c8d96c8b56c8916c86d6c8496c8256c80,
        0x16c7de6c7ba6c7976c7736c7506c72d6c70a6c6e76c6c46c6a16c67f6c65c6c6,
        0x3a6c6176c5f56c5d36c5b16c58f6c56d6c54b6c52a6c5086c4e76c4c56c4a46c,
        0x4836c4616c4406c41f6c3fe6c3de6c3bd6c39c6c37c6c35b6c33b6c31b6c2fb6,
        0xc2db6c2bb6c29b6c27b6c25b6c23c6c21c6c1fc6c1dd6c1be6c19f6c17f6c160,
        0x6c1416c1236c1046c0e56c0c66c0a86c0896c06b6c04d6c02f6c0106bff26bfd,
        0x46bfb76bf996bf7b6bf5d6bf406bf226bf056bee86beca6bead6be906be736be,
        0x566be396be1d6be006bde36bdc76bdaa6bd8e6bd726bd566bd396bd1d6bd016b,
        0xce56bcca6bcae6bc926bc776bc5b6bc406bc246bc096bbee6bbd26bbb76bb9c6,
        0xbb816bb676bb4c6bb316bb166bafc6bae16bac76baad6ba926ba786ba5e6ba44,
        0x6ba2a6ba106b9f66b9dc6b9c36b9a96b98f6b9766b95d6b9436b92a6b9116b8f,
        0x86b8df6b8c66b8ad6b8946b87b6b8626b84a6b8316b8186b8006b7e86b7cf6b7,
        0xb76b79f6b7876b76f6b7576b73f6b7276b70f6b6f76b6e06b6c86b6b16b6996b,
        0x6826b66b6b6536b63c6b6256b60e6b5f76b5e06b5c96b5b36b59c6b5856b56f6,
        0xb5586b5426b52b6b5156b4ff6b4e86b4d26b4bc6b4a66b4906b47a6b4646b44f,
        0x6b4396b4236b40e6b3f86b3e36b3cd6b3b86b3a36b38e6b3796b3646b34f6b33,
        0xa6b3256b3106b2fb6b2e66b2d26b2bd6b2a96b2946b2806b26c6b2576b2436b2,
        0x2f6b21b6b2076b1f36b1df6b1cb6b1b76b1a46b1906b17c6b1696b1556b1426b,
        0x12e6b11b6b1086b0f56b0e26b0ce6b0bb6b0a86b0966b0836b0706b05d6b04b6,
        0xb0386b0256b0136b0016afee6afdc6afca6afb76afa56af936af816af6f6af5d,
        0x6af4b6af3a6af286af166af056aef36aee26aed06aebf6aead6ae9c6ae8b6ae7,
        0xa6ae696ae586ae476ae366ae256ae146ae036adf36ade26add16adc16adb06ad,
        0xa06ad906ad7f6ad6f6ad5f6ad4f6ad3f6ad2e6ad1f6ad0f6acff6acef6acdf6a,
        0xccf6acc06acb06aca16ac916ac826ac726ac636ac546ac456ac356ac266ac176,
        0xac086abf96abeb6abdc6abcd6abbe6abb06aba16ab926ab846ab766ab676ab59,
        0x6ab4b6ab3c6ab2e6ab206ab126ab046aaf66aae86aada6aacd6aabf6aab16aaa,
        0x46aa966aa886aa7b6aa6e6aa606aa536aa466aa386aa2b6aa1e6aa116aa046a9,
        0xf76a9ea6a9de6a9d16a9c46a9b86a9ab6a99e6a9926a9856a9796a96d6a9606a,
        0x9546a9486a93c6a9306a9246a9186a90c6a9006a8f46a8e96a8dd6a8d16a8c66,
        0xa8ba6a8af6a8a36a8986a88d6a8816a8766a86b6a8606a8556a84a6a83f6a834,
        0x6a8296a81e6a8146a8096a7fe6a7f46a7e96a7df6a7d46a7ca6a7c06a7b66a7a,
        0xb6a7a16a7976a78d6a7836a7796a76f6a7656a75c6a7526a7486a73f6a7356a7,
        0x2c6a7226a7196a70f6a7066a6fd6a6f46a6eb6a6e26a6d96a6d06a6c76a6be6a,
        0x6b56a6ac6a6a46a69b6a6926a68a6a6816a6796a6706a6686a6606a6586a64f6,
        0xa6476a63f6a6376a62f6a6276a6206a6186a6106a6086a6016a5f96a5f26a5ea,
        0x6a5e36a5dc6a5d46a5cd6a5c66a5bf6a5b86a5b16a5aa6a5a36a59c6a5956a58,
        0xe6a5886a5816a57a6a5746a56d6a5676a5606a55a6a5546a54e6a5486a5416a5,
        0x3b6a5356a52f6a52a6a5246a51e6a5186a5136a50d6a5086a5026a4fd6a4f76a,
        0x4f26a4ed6a4e76a4e26a4dd6a4d86a4d36a4ce6a4c96a4c56a4c06a4bb6a4b66,
        0xa4b26a4ad6a4a96a4a46a4a06a49c6a4986a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4786a4746a4706a46d6a4696a4656a4626a45f6a45b6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 191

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
        checkHeight grid (reachTick 137 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 191 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 191 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 191 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 191 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 191 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 191 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P191
