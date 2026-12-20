import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffc76ff176fdd76fc276fa076f7676f4576f0d76ece76e8876e3b76de,
        0x876d8e76d2f76cc976c5f76bee76b7976aff76a7f769fc76975768e976859767,
        0xc77673176697765fb7655c764bb7641876372762cb7622276177760cb7601d75,
        0xf6f75ebf75e0f75d5e75cac75bfa75b4775a94759e17592d7587a757c7757137,
        0x5660755ad754fb7544875396752e57523475183750d37502474f7674ec774e1a,
        0x74d6d74cc274c1674b6c74ac374a1a74972748cb748257477f746db746377459,
        0x4744f274452743b27431274274741d77413a7409f7400473f6a73ed173e3a73d,
        0xa373d0c73c7773be373b4f73abd73a2b7399a7390a7387b737ed7375f736d373,
        0x647735bc73532734a97342173399733137328d7320873183731007307d72ffb7,
        0x2f7a72ef972e7a72dfb72d7c72cff72c8272c0672b8b72b1072a9672a1d729a5,
        0x7292d728b672840727ca72755726e07266d725f97258772515724a472433723c,
        0x372354722e5722777220a7219d72130720c47205971fef71f8571f1b71eb271e,
        0x4a71de271d7b71d1471cae71c4871be371b7e71b1a71ab671a53719f07198e71,
        0x92d718cc7186b7180b717ab7174c716ed7168f71631715d4715777151a714be7,
        0x146371407713ad71352712f97129f71246711ee711957113e710e67108f71039,
        0x70fe370f8d70f3870ee370e8e70e3a70de670d9370d4070ced70c9b70c4970bf,
        0x770ba670b5570b0470ab470a6470a15709c67097770928708da7088c7083f707,
        0xf2707a5707597070c706c1706757062a705df705947054a70500704b67046d70,
        0x424703db703937034b70303702bb702747022d701e6701a07015970113700ce7,
        0x0088700436ffff6ffba6ff766ff326feee6feaa6fe676fe246fde26fd9f6fd5d,
        0x6fd1b6fcd96fc986fc576fc166fbd56fb946fb546fb146fad46fa956fa566fa1,
        0x76f9d86f9996f95b6f91d6f8df6f8a16f8646f8266f7e96f7ac6f7706f7336f6,
        0xf76f6bb6f6806f6446f6096f5ce6f5936f5586f51e6f4e36f4a96f46f6f4366f,
        0x3fc6f3c36f38a6f3516f3186f2e06f2a86f2706f2386f2006f1c86f1916f15a6,
        0xf1236f0ec6f0b66f07f6f0496f0136efdd6efa76ef726ef3d6ef076eed26ee9e,
        0x6ee696ee356ee006edcc6ed986ed646ed316ecfd6ecca6ec976ec646ec316ebf,
        0xf6ebcc6eb9a6eb686eb366eb046ead26eaa16ea6f6ea3e6ea0d6e9dc6e9ac6e9,
        0x7b6e94b6e91a6e8ea6e8ba6e88a6e85b6e82b6e7fc6e7cd6e79e6e76f6e7406e,
        0x7116e6e36e6b46e6866e6586e62a6e5fc6e5cf6e5a16e5746e5476e51a6e4ed6,
        0xe4c06e4936e4666e43a6e40e6e3e26e3b66e38a6e35e6e3326e3076e2db6e2b0,
        0x6e2856e25a6e22f6e2046e1da6e1af6e1856e15b6e1316e1076e0dd6e0b36e08,
        0x96e0606e0376e00d6dfe46dfbb6df926df6a6df416df186def06dec86de9f6de,
        0x776de4f6de286de006ddd86ddb16dd896dd626dd3b6dd146dced6dcc66dc9f6d,
        0xc796dc526dc2c6dc066dbdf6dbb96db936db6e6db486db226dafd6dad76dab26,
        0xda8d6da686da436da1e6d9f96d9d46d9b06d98b6d9676d9426d91e6d8fa6d8d6,
        0x6d8b26d88e6d86b6d8476d8246d8006d7dd6d7ba6d7976d7746d7516d72e6d70,
        0xb6d6e96d6c66d6a46d6826d65f6d63d6d61b6d5f96d5d76d5b66d5946d5726d5,
        0x516d52f6d50e6d4ed6d4cc6d4ab6d48a6d4696d4486d4286d4076d3e76d3c66d,
        0x3a66d3866d3656d3456d3256d3066d2e66d2c66d2a76d2876d2686d2486d2296,
        0xd20a6d1eb6d1cc6d1ad6d18e6d16f6d1506d1326d1136d0f56d0d76d0b86d09a,
        0x6d07c6d05e6d0406d0226d0046cfe76cfc96cfac6cf8e6cf716cf536cf366cf1,
        0x96cefc6cedf6cec26cea56ce896ce6c6ce4f6ce336ce166cdfa6cdde6cdc26cd,
        0xa56cd896cd6d6cd526cd366cd1a6ccfe6cce36ccc76ccac6cc906cc756cc5a6c,
        0xc3f6cc246cc096cbee6cbd36cbb86cb9d6cb836cb686cb4e6cb336cb196caff6,
        0xcae46caca6cab06ca966ca7c6ca636ca496ca2f6ca156c9fc6c9e26c9c96c9b0,
        0x6c9966c97d6c9646c94b6c9326c9196c9006c8e76c8cf6c8b66c89d6c8856c86,
        0xc6c8546c83c6c8236c80b6c7f36c7db6c7c36c7ab6c7936c77b6c7646c74c6c7,
        0x346c71d6c7056c6ee6c6d76c6bf6c6a86c6916c67a6c6636c64c6c6356c61e6c,
        0x6086c5f16c5da6c5c46c5ad6c5976c5816c56a6c5546c53e6c5286c5126c4fc6,
        0xc4e66c4d06c4ba6c4a46c48f6c4796c4646c44e6c4396c4236c40e6c3f96c3e4,
        0x6c3cf6c3ba6c3a56c3906c37b6c3666c3516c33d6c3286c3136c2ff6c2ea6c2d,
        0x66c2c26c2ad6c2996c2856c2716c25d6c2496c2356c2216c20d6c1fa6c1e66c1,
        0xd26c1bf6c1ab6c1986c1856c1716c15e6c14b6c1386c1256c1126c0ff6c0ec6c,
        0x0d96c0c66c0b36c0a16c08e6c07b6c0696c0576c0446c0326c0206c00d6bffb6,
        0xbfe96bfd76bfc56bfb36bfa16bf8f6bf7e6bf6c6bf5a6bf496bf376bf266bf14,
        0x6bf036bef26bee06becf6bebe6bead6be9c6be8b6be7a6be696be586be476be3,
        0x76be266be156be056bdf46bde46bdd46bdc36bdb36bda36bd936bd836bd736bd,
        0x636bd536bd436bd336bd236bd136bd046bcf46bce56bcd56bcc66bcb66bca76b,
        0xc986bc886bc796bc6a6bc5b6bc4c6bc3d6bc2e6bc1f6bc106bc026bbf36bbe46,
        0xbbd66bbc76bbb96bbaa6bb9c6bb8e6bb7f6bb716bb636bb556bb476bb396bb2b,
        0x6bb1d6bb0f6bb016baf46bae66bad86bacb6babd6bab06baa26ba956ba886ba7,
        0xa6ba6d6ba606ba536ba466ba396ba2c6ba1f6ba126ba056b9f96b9ec6b9df6b9,
        0xd36b9c66b9ba6b9ad6b9a16b9956b9886b97c6b9706b9646b9586b94c6b9406b,
        0x9346b9286b91c6b9106b9056b8f96b8ee6b8e26b8d66b8cb6b8c06b8b46b8a96,
        0xb89e6b8936b8876b87c6b8716b8666b85b6b8516b8466b83b6b8306b8266b81b,
        0x6b8116b8066b7fc6b7f16b7e76b7dd6b7d26b7c86b7be6b7b46b7aa6b7a06b79,
        0x66b78c6b7826b7786b76f6b7656b75b6b7526b7486b73f6b7356b72c6b7236b7,
        0x196b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6c06b6b76b6ae6b,
        0x6a66b69d6b6956b68c6b6846b67c6b6736b66b6b6636b65b6b6536b64b6b6436,
        0xb63b6b6336b62b6b6236b61c6b6146b60d6b6056b5fe6b5f66b5ef6b5e76b5e0,
        0x6b5d96b5d26b5cb6b5c46b5bc6b5b66b5af6b5a86b5a16b59a6b5946b58d6b58,
        0x66b5806b5796b5736b56c6b5666b5606b55a6b5536b54d6b5476b5416b53b6b5,
        0x356b5306b52a6b5246b51e6b5196b5136b50e6b5086b5036b4fd6b4f86b4f36b,
        0x4ee6b4e96b4e36b4de6b4d96b4d56b4d06b4cb6b4c66b4c16b4bd6b4b86b4b46,
        0xb4af6b4ab6b4a66b4a26b49e6b4996b4956b4916b48d6b4896b4856b4816b47e,
        0x6b47a6b4766b4726b46f6b46b6b4686b4646b4616b45e6b45a6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b4196b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffe76ff676fe776fd076fb176f8b76f5e76f2976eed76eab76e6176e1176db,
        0xb76d5f76cfc76c9476c2676bb376b3c76abf76a3d769b87692f768a176810767,
        0x7b766e476649765ac7650b76469763c57631e76276761cc761207607475fc675,
        0xf1775e6775db675d0475c5275ba075aed75a3a75987758d3758207576c756b97,
        0x560675553754a1753ef7533d7528c751db7512b7507b74fcc74f1e74e7074dc3,
        0x74d1774c6c74bc174b1774a6e749c67491e74877747d27472d74689745e57454,
        0x3744a27440174362742c37422574188740ec7405173fb773f1e73e8573dee73d,
        0x5773cc173c2d73b9973b0673a73739e273952738c273834737a6737197368d73,
        0x60273577734ee73465733dd73356732cf7324a731c573141730be7303c72fba7,
        0x2f3972eb972e3a72dbb72d3e72cc072c4472bc872b4d72ad372a5a729e172969,
        0x728f17287b728057278f7271a726a672633725c07254e724dc7246b723fb7238,
        0xb7231c722ae72240721d372166720fa7208f7202471fb971f5071ee671e7e71e,
        0x1671dae71d4771ce171c7b71c1571bb071b4c71ae871a8571a22719bf7195d71,
        0x8fc7189b7183b717db7177b7171c716be7166071602715a571548714ec714907,
        0x1435713da7138071325712cc712737121a711c17116a71112710bb710647100e,
        0x70fb870f6270f0d70eb870e6470e1070dbc70d6970d1670cc470c7170c2070bc,
        0xe70b7d70b2c70adc70a8c70a3c709ed7099e7095070901708b37086670818707,
        0xcb7077f70732706e67069b7064f70604705ba7056f70525704db704927044870,
        0x400703b77036f70327702df702977025070209701c37017c70136700f1700ab7,
        0x0066700216ffdc6ff986ff546ff106fecc6fe896fe466fe036fdc06fd7e6fd3c,
        0x6fcfa6fcb86fc776fc366fbf56fbb56fb746fb346faf46fab56fa756fa366f9f,
        0x76f9b86f97a6f93c6f8fe6f8c06f8826f8456f8086f7cb6f78e6f7526f7156f6,
        0xd96f69d6f6626f6266f5eb6f5b06f5756f53b6f5016f4c66f48c6f4536f4196f,
        0x3e06f3a76f36e6f3356f2fc6f2c46f28c6f2546f21c6f1e46f1ad6f1766f13e6,
        0xf1086f0d16f09a6f0646f02e6eff86efc26ef8d6ef576ef226eeed6eeb86ee83,
        0x6ee4f6ee1a6ede66edb26ed7e6ed4b6ed176ece46ecb06ec7d6ec4b6ec186ebe,
        0x56ebb36eb816eb4f6eb1d6eaeb6eab96ea886ea576ea266e9f56e9c46e9936e9,
        0x636e9326e9026e8d26e8a26e8736e8436e8146e7e46e7b56e7866e7576e7296e,
        0x6fa6e6cc6e69d6e66f6e6416e6136e5e66e5b86e58b6e55d6e5306e5036e4d66,
        0xe4a96e47d6e4506e4246e3f86e3cc6e3a06e3746e3486e31c6e2f16e2c66e29b,
        0x6e2706e2456e21a6e1ef6e1c56e19a6e1706e1466e11c6e0f26e0c86e09e6e07,
        0x56e04b6e0226dff96dfd06dfa76df7e6df556df2d6df046dedc6deb36de8b6de,
        0x636de3b6de146ddec6ddc46dd9d6dd766dd4e6dd276dd006dcd96dcb36dc8c6d,
        0xc656dc3f6dc196dbf26dbcc6dba66db806db5b6db356db0f6daea6dac56da9f6,
        0xda7a6da556da306da0b6d9e66d9c26d99d6d9796d9556d9306d90c6d8e86d8c4,
        0x6d8a06d87d6d8596d8356d8126d7ef6d7cb6d7a86d7856d7626d73f6d71d6d6f,
        0xa6d6d86d6b56d6936d6706d64e6d62c6d60a6d5e86d5c66d5a56d5836d5626d5,
        0x406d51f6d4fe6d4dc6d4bb6d49a6d4796d4596d4386d4176d3f76d3d66d3b66d,
        0x3966d3766d3556d3356d3166d2f66d2d66d2b66d2976d2776d2586d2396d2196,
        0xd1fa6d1db6d1bc6d19d6d17e6d1606d1416d1236d1046d0e66d0c76d0a96d08b,
        0x6d06d6d04f6d0316d0136cff66cfd86cfba6cf9d6cf7f6cf626cf456cf286cf0,
        0xb6ceee6ced16ceb46ce976ce7a6ce5e6ce416ce256ce086cdec6cdd06cdb36cd,
        0x976cd7b6cd5f6cd446cd286cd0c6ccf06ccd56ccb96cc9e6cc836cc676cc4c6c,
        0xc316cc166cbfb6cbe06cbc56cbab6cb906cb756cb5b6cb406cb266cb0c6caf26,
        0xcad76cabd6caa36ca896ca6f6ca566ca3c6ca226ca096c9ef6c9d66c9bc6c9a3,
        0x6c98a6c9716c9576c93e6c9256c90c6c8f46c8db6c8c26c8aa6c8916c8796c86,
        0x06c8486c82f6c8176c7ff6c7e76c7cf6c7b76c79f6c7876c7706c7586c7406c7,
        0x296c7116c6fa6c6e26c6cb6c6b46c69d6c6866c66f6c6586c6416c62a6c6136c,
        0x5fc6c5e66c5cf6c5b96c5a26c58c6c5756c55f6c5496c5336c51d6c5076c4f16,
        0xc4db6c4c56c4af6c49a6c4846c46e6c4596c4436c42e6c4196c4036c3ee6c3d9,
        0x6c3c46c3af6c39a6c3856c3706c35c6c3476c3326c31e6c3096c2f56c2e06c2c,
        0xc6c2b86c2a36c28f6c27b6c2676c2536c23f6c22b6c2176c2046c1f06c1dc6c1,
        0xc96c1b56c1a26c18e6c17b6c1686c1546c1416c12e6c11b6c1086c0f56c0e26c,
        0x0cf6c0bd6c0aa6c0976c0856c0726c0606c04d6c03b6c0296c0166c0046bff26,
        0xbfe06bfce6bfbc6bfaa6bf986bf866bf756bf636bf516bf406bf2e6bf1d6bf0c,
        0x6befa6bee96bed86bec66beb56bea46be936be826be716be616be506be3f6be2,
        0xe6be1e6be0d6bdfd6bdec6bddc6bdcb6bdbb6bdab6bd9b6bd8b6bd7b6bd6b6bd,
        0x5b6bd4b6bd3b6bd2b6bd1b6bd0c6bcfc6bcec6bcdd6bccd6bcbe6bcaf6bc9f6b,
        0xc906bc816bc726bc636bc546bc456bc366bc276bc186bc096bbfa6bbec6bbdd6,
        0xbbcf6bbc06bbb26bba36bb956bb876bb786bb6a6bb5c6bb4e6bb406bb326bb24,
        0x6bb166bb086bafb6baed6badf6bad26bac46bab66baa96ba9c6ba8e6ba816ba7,
        0x46ba676ba596ba4c6ba3f6ba326ba256ba196ba0c6b9ff6b9f26b9e66b9d96b9,
        0xcc6b9c06b9b36b9a76b99b6b98e6b9826b9766b96a6b95e6b9526b9466b93a6b,
        0x92e6b9226b9166b90b6b8ff6b8f36b8e86b8dc6b8d16b8c56b8ba6b8af6b8a36,
        0xb8986b88d6b8826b8776b86c6b8616b8566b84b6b8406b8366b82b6b8206b816,
        0x6b80b6b8016b7f66b7ec6b7e26b7d76b7cd6b7c36b7b96b7af6b7a56b79b6b79,
        0x16b7876b77d6b7746b76a6b7606b7576b74d6b7446b73a6b7316b7276b71e6b7,
        0x156b70c6b7036b6f96b6f06b6e76b6de6b6d66b6cd6b6c46b6bb6b6b36b6aa6b,
        0x6a16b6996b6916b6886b6806b6776b66f6b6676b65f6b6576b64f6b6476b63f6,
        0xb6376b62f6b6276b6206b6186b6106b6096b6016b5fa6b5f26b5eb6b5e46b5dc,
        0x6b5d56b5ce6b5c76b5c06b5b96b5b26b5ab6b5a46b59e6b5976b5906b58a6b58,
        0x36b57d6b5766b5706b5696b5636b55d6b5576b5506b54a6b5446b53e6b5386b5,
        0x336b52d6b5276b5216b51c6b5166b5106b50b6b5056b5006b4fb6b4f56b4f06b,
        0x4eb6b4e66b4e16b4dc6b4d76b4d26b4cd6b4c86b4c46b4bf6b4ba6b4b66b4b16,
        0xb4ad6b4a86b4a46b4a06b49c6b4976b4936b48f6b48b6b4876b4836b47f6b47c,
        0x6b4786b4746b4716b46d6b4696b4666b4636b45f6b45c6b4596b4566b4526b44,
        0xf6b44c6b4496b4476b4446b4416b43e6b43b6b4396b4366b4346b4316b42f6b4,
        0x2d6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 188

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
        checkHeight grid (reachTick 141 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 188 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 188 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 188 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 188 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 188 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 188 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P188
