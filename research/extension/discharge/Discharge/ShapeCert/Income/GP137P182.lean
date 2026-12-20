import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fd757f5757e7757d3757ba7579c757787574f75721756ee756b67567,
        0x975637755f0755a47555575501754a97544d753ed7538975322752b775249751,
        0xd875164750ec7507274ff674f7774ef574e7274dec74d6574cdb74c5074bc474,
        0xb3574aa674a1574983748ef7485c747c6747307469a746037456b744d2744397,
        0x43a0743077426d741d3741397409f7400573f6a73ed073e3673d9d73d0373c69,
        0x73bd073b3773a9e73a067396e738d67383f737a8737127367c735e673551734b,
        0xd73429733967330373271731df7314e730bd7302d72f9e72f0f72e8172df472d,
        0x6772cdb72c5072bc572b3a72ab172a28729a072918728917280b727857270072,
        0x67c725f872575724f272471723f07236f722ef72270721f272174720f77207a7,
        0x1ffe71f8371f0871e8e71e1471d9b71d2371cac71c3571bbe71b4871ad371a5e,
        0x719ea71977719047189271820717af7173e716ce7165f715f07158171514714a,
        0x67143a713ce71362712f77128c71222711b971150710e77107f7101870fb170f,
        0x4a70ee470e7f70e1a70db570d5170ced70c8a70c2870bc670b6470b0370aa270,
        0xa41709e17098270923708c47086670809707ab7074f706f2706967063b705df7,
        0x05857052a704d0704777041e703c57036d70315702bd702667020f701b970163,
        0x7010d700b8700637000e6ffba6ff666ff136fec06fe6d6fe1b6fdc96fd776fd2,
        0x66fcd56fc846fc346fbe46fb946fb456faf66faa76fa586fa0a6f9bd6f96f6f9,
        0x226f8d56f8896f83d6f7f16f7a56f75a6f70f6f6c56f67a6f6306f5e66f59d6f,
        0x5546f50b6f4c26f47a6f4326f3ea6f3a36f35b6f3146f2ce6f2876f2416f1fb6,
        0xf1b66f1706f12b6f0e66f0a26f05e6f01a6efd66ef926ef4f6ef0c6eec96ee87,
        0x6ee446ee026edc06ed7f6ed3e6ecfc6ecbc6ec7b6ec3b6ebfa6ebba6eb7b6eb3,
        0xb6eafc6eabd6ea7e6ea406ea016e9c36e9856e9486e90a6e8cd6e8906e8536e8,
        0x166e7da6e79e6e7626e7266e6ea6e6af6e6746e6396e5fe6e5c46e5896e54f6e,
        0x5156e4db6e4a26e4686e42f6e3f66e3bd6e3856e34c6e3146e2dc6e2a46e26c6,
        0xe2356e1fd6e1c66e18f6e1596e1226e0ec6e0b56e07f6e0496e0146dfde6dfa9,
        0x6df736df3e6df0a6ded56dea06de6c6de386de046ddd06dd9c6dd696dd356dd0,
        0x26dccf6dc9c6dc696dc376dc046dbd26dba06db6e6db3c6db0b6dad96daa86da,
        0x776da466da156d9e46d9b46d9836d9536d9236d8f36d8c36d8936d8646d8346d,
        0x8056d7d66d7a76d7786d7496d71b6d6ec6d6be6d6906d6626d6346d6076d5d96,
        0xd5ab6d57e6d5516d5246d4f76d4ca6d49e6d4716d4456d4186d3ec6d3c06d395,
        0x6d3696d33d6d3126d2e66d2bb6d2906d2656d23a6d20f6d1e56d1ba6d1906d16,
        0x66d13c6d1126d0e86d0be6d0946d06b6d0416d0186cfef6cfc66cf9d6cf746cf,
        0x4c6cf236cefb6ced26ceaa6ce826ce5a6ce326ce0a6cde36cdbb6cd946cd6c6c,
        0xd456cd1e6ccf76ccd06cca96cc836cc5c6cc366cc0f6cbe96cbc36cb9d6cb776,
        0xcb516cb2b6cb066cae06cabb6ca966ca706ca4b6ca266ca016c9dd6c9b86c993,
        0x6c96f6c94a6c9266c9026c8de6c8ba6c8966c8726c84f6c82b6c8076c7e46c7c,
        0x16c79e6c77b6c7576c7356c7126c6ef6c6cc6c6aa6c6876c6656c6436c6216c5,
        0xff6c5dd6c5bb6c5996c5776c5566c5346c5136c4f16c4d06c4af6c48e6c46d6c,
        0x44c6c42b6c40b6c3ea6c3c96c3a96c3896c3686c3486c3286c3086c2e86c2c86,
        0xc2a96c2896c2696c24a6c22a6c20b6c1ec6c1cd6c1ae6c18f6c1706c1516c132,
        0x6c1146c0f56c0d76c0b86c09a6c07c6c05d6c03f6c0216c0036bfe66bfc86bfa,
        0xa6bf8d6bf6f6bf526bf346bf176befa6bedd6bec06bea36be866be696be4c6be,
        0x2f6be136bdf66bdda6bdbe6bda16bd856bd696bd4d6bd316bd156bcf96bcde6b,
        0xcc26bca66bc8b6bc6f6bc546bc396bc1d6bc026bbe76bbcc6bbb16bb966bb7c6,
        0xbb616bb466bb2c6bb116baf76badd6bac26baa86ba8e6ba746ba5a6ba406ba26,
        0x6ba0c6b9f36b9d96b9bf6b9a66b98c6b9736b95a6b9416b9276b90e6b8f56b8d,
        0xc6b8c46b8ab6b8926b8796b8616b8486b8306b8176b7ff6b7e76b7cf6b7b66b7,
        0x9e6b7866b76e6b7576b73f6b7276b70f6b6f86b6e06b6c96b6b16b69a6b6836b,
        0x66c6b6546b63d6b6266b60f6b5f96b5e26b5cb6b5b46b59e6b5876b5716b55a6,
        0xb5446b52e6b5176b5016b4eb6b4d56b4bf6b4a96b4936b47d6b4686b4526b43c,
        0x6b4276b4116b3fc6b3e76b3d16b3bc6b3a76b3926b37d6b3686b3536b33e6b32,
        0x96b3146b3006b2eb6b2d66b2c26b2ae6b2996b2856b2716b25c6b2486b2346b2,
        0x206b20c6b1f86b1e46b1d16b1bd6b1a96b1966b1826b16f6b15b6b1486b1356b,
        0x1216b10e6b0fb6b0e86b0d56b0c26b0af6b09c6b0896b0776b0646b0516b03f6,
        0xb02c6b01a6b0086aff56afe36afd16afbf6afad6af9b6af896af776af656af53,
        0x6af416af306af1e6af0c6aefb6aee96aed86aec76aeb56aea46ae936ae826ae7,
        0x16ae606ae4f6ae3e6ae2d6ae1c6ae0c6adfb6adea6adda6adc96adb96ada86ad,
        0x986ad886ad786ad676ad576ad476ad376ad276ad176ad086acf86ace86acd86a,
        0xcc96acb96acaa6ac9a6ac8b6ac7c6ac6c6ac5d6ac4e6ac3f6ac306ac216ac126,
        0xac036abf46abe56abd66abc86abb96abaa6ab9c6ab8d6ab7f6ab716ab626ab54,
        0x6ab466ab386ab2a6ab1c6ab0e6ab006aaf26aae46aad66aac86aabb6aaad6aaa,
        0x06aa926aa856aa776aa6a6aa5d6aa4f6aa426aa356aa286aa1b6aa0e6aa016a9,
        0xf46a9e76a9db6a9ce6a9c16a9b56a9a86a99c6a98f6a9836a9776a96a6a95e6a,
        0x9526a9466a93a6a92e6a9226a9166a90a6a8fe6a8f26a8e76a8db6a8d06a8c46,
        0xa8b96a8ad6a8a26a8966a88b6a8806a8756a86a6a85f6a8546a8496a83e6a833,
        0x6a8286a81d6a8136a8086a7fd6a7f36a7e86a7de6a7d46a7c96a7bf6a7b56a7a,
        0xb6a7a16a7976a78d6a7836a7796a76f6a7656a75b6a7526a7486a73e6a7356a7,
        0x2b6a7226a7196a70f6a7066a6fd6a6f46a6eb6a6e26a6d96a6d06a6c76a6be6a,
        0x6b56a6ac6a6a46a69b6a6936a68a6a6826a6796a6716a6696a6606a6586a6506,
        0xa6486a6406a6386a6306a6286a6206a6196a6116a6096a6026a5fa6a5f26a5eb,
        0x6a5e46a5dc6a5d56a5ce6a5c76a5c06a5b86a5b16a5aa6a5a46a59d6a5966a58,
        0xf6a5896a5826a57b6a5756a56e6a5686a5626a55b6a5556a54f6a5496a5436a5,
        0x3d6a5376a5316a52b6a5256a51f6a5196a5146a50e6a5096a5036a4fe6a4f86a,
        0x4f36a4ee6a4e96a4e46a4de6a4d96a4d46a4cf6a4cb6a4c66a4c16a4bc6a4b86,
        0xa4b36a4af6a4aa6a4a66a4a16a49d6a4996a4956a4906a48c6a4886a4846a480,
        0x6a47d6a4796a4756a4716a46e6a46a6a4676a4636a4606a45c6a4596a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43e6a43b6a4396a4366a4346a4316a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4106a40f6a40e6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757ff757f9757ee757dd757c7757ab7578a757647573875708756d2756977565,
        0x775613755ca7557d7552b754d57547b7541d753bb75355752ec7528075210751,
        0x9d75128750af7503474fb674f3674eb374e2f74da874d2074c9574c0a74b7c74,
        0xaed74a5d749cb74939748a5748117477b746e57464e745b67451e74486743ed7,
        0x4353742ba7422074186740ec7405173fb773f1d73e8373de973d4f73cb673c1c,
        0x73b8373aea73a52739b9739227388a737f37375c736c6736317359b735077347,
        0x3733df7334c732b97322773196731057307572fe572f5772ec872e3a72dad72d,
        0x2172c9572c0a72b7f72af572a6c729e37295c728d47284e727c872742726be72,
        0x63a725b672533724b172430723af7232f722b072231721b372135720b87203c7,
        0x1fc071f4571ecb71e5171dd871d5f71ce771c7071bf971b8371b0d71a9971a24,
        0x719b07193d718cb71859717e771776717067169671627715b97154a714dd7147,
        0x071403713987132c712c171257711ed711847111b710b37104b70fe470f7d70f,
        0x1770eb170e4c70de770d8370d1f70cbc70c5970bf670b9570b3370ad270a7170,
        0xa11709b270952708f47089570837707da7077d70720706c4706687060d705b27,
        0x0557704fd704a47044a703f17039970341702e9702927023b701e47018e70138,
        0x700e27008d700396ffe46ff906ff3d6fee96fe966fe446fdf26fda06fd4e6fcf,
        0xd6fcac6fc5c6fc0b6fbbc6fb6c6fb1d6face6fa806fa316f9e46f9966f9496f8,
        0xfc6f8af6f8636f8176f7cb6f7806f7356f6ea6f69f6f6556f60b6f5c26f5786f,
        0x52f6f4e66f49e6f4566f40e6f3c66f37f6f3386f2f16f2aa6f2646f21e6f1d86,
        0xf1936f14e6f1096f0c46f0806f03c6eff86efb46ef716ef2d6eeea6eea86ee65,
        0x6ee236ede16eda06ed5e6ed1d6ecdc6ec9b6ec5b6ec1a6ebda6eb9b6eb5b6eb1,
        0xc6eadd6ea9e6ea5f6ea206e9e26e9a46e9666e9296e8eb6e8ae6e8716e8356e7,
        0xf86e7bc6e7806e7446e7086e6cd6e6916e6566e61b6e5e16e5a66e56c6e5326e,
        0x4f86e4be6e4856e44c6e4136e3da6e3a16e3686e3306e2f86e2c06e2886e2506,
        0xe2196e1e26e1ab6e1746e13d6e1076e0d06e09a6e0646e02e6dff96dfc36df8e,
        0x6df596df246deef6debb6de866de526de1e6ddea6ddb66dd826dd4f6dd1c6dce,
        0x86dcb66dc836dc506dc1e6dbeb6dbb96db876db556db236daf26dac16da8f6da,
        0x5e6da2d6d9fc6d9cc6d99b6d96b6d93b6d90b6d8db6d8ab6d87b6d84c6d81d6d,
        0x7ed6d7be6d7906d7616d7326d7046d6d56d6a76d6796d64b6d61d6d5f06d5c26,
        0xd5956d5686d53a6d50d6d4e16d4b46d4876d45b6d42f6d4026d3d66d3aa6d37f,
        0x6d3536d3276d2fc6d2d16d2a66d27a6d2506d2256d1fa6d1d06d1a56d17b6d15,
        0x16d1276d0fd6d0d36d0a96d0806d0566d02d6d0046cfdb6cfb26cf896cf606cf,
        0x376cf0f6cee66cebe6ce966ce6e6ce466ce1e6cdf66cdcf6cda76cd806cd596c,
        0xd316cd0a6cce36ccbd6cc966cc6f6cc496cc226cbfc6cbd66cbb06cb8a6cb646,
        0xcb3e6cb186caf36cacd6caa86ca836ca5e6ca396ca146c9ef6c9ca6c9a66c981,
        0x6c95d6c9386c9146c8f06c8cc6c8a86c8846c8606c83d6c8196c7f66c7d26c7a,
        0xf6c78c6c7696c7466c7236c7006c6de6c6bb6c6996c6766c6546c6326c6106c5,
        0xee6c5cc6c5aa6c5886c5666c5456c5236c5026c4e16c4c06c49e6c47d6c45d6c,
        0x43c6c41b6c3fa6c3da6c3b96c3996c3796c3586c3386c3186c2f86c2d86c2b86,
        0xc2996c2796c25a6c23a6c21b6c1fc6c1dc6c1bd6c19e6c17f6c1606c1426c123,
        0x6c1046c0e66c0c76c0a96c08b6c06c6c04e6c0306c0126bff46bfd76bfb96bf9,
        0xb6bf7e6bf606bf436bf266bf086beeb6bece6beb16be946be776be5b6be3e6be,
        0x216be056bde86bdcc6bdaf6bd936bd776bd5b6bd3f6bd236bd076bceb6bcd06b,
        0xcb46bc996bc7d6bc626bc466bc2b6bc106bbf56bbda6bbbf6bba46bb896bb6e6,
        0xbb546bb396bb1f6bb046baea6bacf6bab56ba9b6ba816ba676ba4d6ba336ba19,
        0x6b9ff6b9e66b9cc6b9b36b9996b9806b9666b94d6b9346b91b6b9026b8e96b8d,
        0x06b8b76b89e6b8866b86d6b8546b83c6b8246b80b6b7f36b7db6b7c26b7aa6b7,
        0x926b77a6b7626b74b6b7336b71b6b7046b6ec6b6d56b6bd6b6a66b68e6b6776b,
        0x6606b6496b6326b61b6b6046b5ed6b5d66b5c06b5a96b5926b57c6b5656b54f6,
        0xb5396b5226b50c6b4f66b4e06b4ca6b4b46b49e6b4886b4736b45d6b4476b432,
        0x6b41c6b4076b3f16b3dc6b3c76b3b16b39c6b3876b3726b35d6b3486b3336b31,
        0xf6b30a6b2f56b2e16b2cc6b2b86b2a36b28f6b27b6b2666b2526b23e6b22a6b2,
        0x166b2026b1ee6b1db6b1c76b1b36b19f6b18c6b1786b1656b1526b13e6b12b6b,
        0x1186b1056b0f16b0de6b0cb6b0b86b0a66b0936b0806b06d6b05b6b0486b0366,
        0xb0236b0116affe6afec6afda6afc86afb66afa46af926af806af6e6af5c6af4a,
        0x6af386af276af156af046aef26aee16aecf6aebe6aead6ae9c6ae8a6ae796ae6,
        0x86ae576ae466ae366ae256ae146ae036adf36ade26add26adc16adb16ada06ad,
        0x906ad806ad706ad5f6ad4f6ad3f6ad2f6ad1f6ad0f6ad006acf06ace06acd16a,
        0xcc16acb16aca26ac936ac836ac746ac656ac556ac466ac376ac286ac196ac0a6,
        0xabfb6abec6abde6abcf6abc06abb26aba36ab956ab866ab786ab696ab5b6ab4d,
        0x6ab3f6ab316ab236ab156ab076aaf96aaeb6aadd6aacf6aac26aab46aaa66aa9,
        0x96aa8b6aa7e6aa716aa636aa566aa496aa3c6aa2f6aa226aa156aa086a9fb6a9,
        0xee6a9e16a9d46a9c86a9bb6a9ae6a9a26a9966a9896a97d6a9706a9646a9586a,
        0x94c6a9406a9346a9286a91c6a9106a9046a8f86a8ed6a8e16a8d56a8ca6a8be6,
        0xa8b36a8a76a89c6a8916a8866a87a6a86f6a8646a8596a84e6a8436a8386a82d,
        0x6a8236a8186a80d6a8036a7f86a7ee6a7e36a7d96a7ce6a7c46a7ba6a7b06a7a,
        0x66a79c6a7926a7886a77e6a7746a76a6a7606a7566a74d6a7436a73a6a7306a7,
        0x276a71d6a7146a70b6a7026a6f86a6ef6a6e66a6dd6a6d46a6cb6a6c26a6ba6a,
        0x6b16a6a86a69f6a6976a68e6a6866a67d6a6756a66d6a6646a65c6a6546a64c6,
        0xa6446a63c6a6346a62c6a6246a61c6a6156a60d6a6056a5fe6a5f66a5ef6a5e7,
        0x6a5e06a5d96a5d16a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a5936a58,
        0xc6a5856a57f6a5786a5726a56b6a5656a55e6a5586a5526a54c6a5466a5406a5,
        0x3a6a5346a52e6a5286a5226a51c6a5176a5116a50b6a5066a5016a4fb6a4f66a,
        0x4f06a4eb6a4e66a4e16a4dc6a4d76a4d26a4cd6a4c86a4c36a4bf6a4ba6a4b56,
        0xa4b16a4ac6a4a86a4a36a49f6a49b6a4976a4926a48e6a48a6a4866a4826a47e,
        0x6a47b6a4776a4736a46f6a46c6a4686a4656a4616a45e6a45b6a4586a4546a45,
        0x16a44e6a44b6a4486a4456a4426a4406a43d6a43a6a4386a4356a4336a4306a4,
        0x2e6a42b6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4176a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 182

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
        checkHeight grid (reachTick 137 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 137 182 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 182 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 137 182 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 182 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 182 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 182 :=
    (Slice.join 140735
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 182 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 182 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 182 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 182 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P182
