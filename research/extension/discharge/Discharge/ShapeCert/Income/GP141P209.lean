import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3cb7c3307c2337c0df7bf3e7bd637bb4d7b9157b6bd7b4507b1d57af5,
        0x77acd57aa557a7d97a5677a2fc7a09f79e4b79c02799c679798795757935e791,
        0x5378f5578d6278b7a7899c787c978601784447828f780e477f4177da777c1677,
        0xa8d7790c777927761f774b37734f771f07709876f4676dfa76cb476b7376a387,
        0x6901767d0766a47657d7645a7633b762217610b75ffa75eec75de275cdc75bd9,
        0x75ada759df758e6757f27570075611755267543d753577527575194750b774fd,
        0xc74f0474e2e74d5b74c8a74bbc74aef74a257495d74898747d47471374653745,
        0x96744da7442074368742b2741fe7414c7409b73fec73f3e73e9273de873d4073,
        0xc9873bf373b4f73aac73a0b7396b738cd7382f73794736f973660735c8735317,
        0x349c7340873375732e373252731c373134730a77301b72f9072f0572e7c72df4,
        0x72d6d72ce772c6272bde72b5b72ad972a57729d772957728d97285b727de7276,
        0x2726e77266d725f37257a725027248b724157239f7232a722b672243721d0721,
        0x5f720ed7207d7200d71f9e71f2f71ec271e5571de871d7d71d1171ca771c3d71,
        0xbd471b6b71b0371a9c71a35719ce71969719047189f7183b717d871775717137,
        0x16b17164f715ef7158f7152f714d07147171413713b571358712fb7129f71243,
        0x711e87118d71133710d9710807102770fce70f7670f1e70ec770e7070e1a70dc,
        0x470d6e70d1970cc570c7070c1c70bc970b7670b2370ad170a7f70a2d709dc709,
        0x8b7093b708eb7089b7084c707fd707ae7076070712706c4706777062a705de70,
        0x59270546704fa704af704647041a703cf703857033c702f3702aa70261702197,
        0x01d17018970141700fa700b37006d700276ffe16ff9b6ff566ff106fecc6fe87,
        0x6fe436fdff6fdbb6fd786fd346fcf16fcaf6fc6c6fc2a6fbe86fba76fb656fb2,
        0x46fae36faa36fa626fa226f9e26f9a36f9636f9246f8e56f8a76f8686f82a6f7,
        0xec6f7af6f7716f7346f6f76f6ba6f67d6f6416f6056f5c96f58d6f5526f5176f,
        0x4db6f4a16f4666f42c6f3f16f3b76f37e6f3446f30b6f2d16f2986f2606f2276,
        0xf1ef6f1b76f17f6f1476f10f6f0d86f0a16f06a6f0336effc6efc66ef906ef59,
        0x6ef246eeee6eeb86ee836ee4e6ee196ede46edaf6ed7b6ed476ed136ecdf6eca,
        0xb6ec776ec446ec116ebde6ebab6eb786eb456eb136eae16eaaf6ea7d6ea4b6ea,
        0x196e9e86e9b76e9866e9556e9246e8f36e8c36e8926e8626e8326e8026e7d36e,
        0x7a36e7746e7446e7156e6e66e6b86e6896e65a6e62c6e5fe6e5d06e5a26e5746,
        0xe5466e5196e4eb6e4be6e4916e4646e4376e40b6e3de6e3b26e3856e3596e32d,
        0x6e3016e2d66e2aa6e27f6e2536e2286e1fd6e1d26e1a76e17c6e1526e1276e0f,
        0xd6e0d36e0a96e07f6e0556e02b6e0026dfd86dfaf6df866df5d6df346df0b6de,
        0xe26deba6de916de696de416de196ddf16ddc96dda16dd796dd526dd2a6dd036d,
        0xcdc6dcb56dc8e6dc676dc406dc1a6dbf36dbcd6dba66db806db5a6db346db0e6,
        0xdae96dac36da9d6da786da536da2e6da086d9e36d9bf6d99a6d9756d9506d92c,
        0x6d9086d8e36d8bf6d89b6d8776d8536d8306d80c6d7e86d7c56d7a26d77e6d75,
        0xb6d7386d7156d6f26d6cf6d6ad6d68a6d6686d6456d6236d6016d5df6d5bd6d5,
        0x9b6d5796d5576d5366d5146d4f36d4d16d4b06d48f6d46e6d44d6d42c6d40b6d,
        0x3eb6d3ca6d3a96d3896d3696d3486d3286d3086d2e86d2c86d2a96d2896d2696,
        0xd24a6d22a6d20b6d1eb6d1cc6d1ad6d18e6d16f6d1506d1326d1136d0f46d0d6,
        0x6d0b76d0996d07b6d05d6d03e6d0206d0026cfe56cfc76cfa96cf8c6cf6e6cf5,
        0x16cf336cf166cef96cedc6cebe6cea26ce856ce686ce4b6ce2e6ce126cdf56cd,
        0xd96cdbd6cda06cd846cd686cd4c6cd306cd146ccf86ccdd6ccc16cca56cc8a6c,
        0xc6f6cc536cc386cc1d6cc026cbe76cbcc6cbb16cb966cb7b6cb606cb466cb2b6,
        0xcb116caf66cadc6cac26caa86ca8e6ca746ca5a6ca406ca266ca0c6c9f36c9d9,
        0x6c9bf6c9a66c98d6c9736c95a6c9416c9286c90f6c8f66c8dd6c8c46c8ab6c89,
        0x36c87a6c8626c8496c8316c8186c8006c7e86c7d06c7b86c7a06c7886c7706c7,
        0x586c7406c7296c7116c6f96c6e26c6cb6c6b36c69c6c6856c66e6c6576c6406c,
        0x6296c6126c5fb6c5e46c5cd6c5b76c5a06c58a6c5736c55d6c5476c5316c51a6,
        0xc5046c4ee6c4d86c4c26c4ac6c4976c4816c46b6c4566c4406c42b6c4156c400,
        0x6c3eb6c3d56c3c06c3ab6c3966c3816c36c6c3576c3436c32e6c3196c3056c2f,
        0x06c2dc6c2c76c2b36c29e6c28a6c2766c2626c24e6c23a6c2266c2126c1fe6c1,
        0xea6c1d76c1c36c1af6c19c6c1886c1756c1626c14e6c13b6c1286c1156c1026c,
        0x0ef6c0dc6c0c96c0b66c0a36c0916c07e6c06c6c0596c0476c0346c0226c00f6,
        0xbffd6bfeb6bfd96bfc76bfb56bfa36bf916bf7f6bf6d6bf5c6bf4a6bf386bf27,
        0x6bf156bf046bef26bee16bed06bebf6bead6be9c6be8b6be7a6be696be586be4,
        0x86be376be266be166be056bdf46bde46bdd36bdc36bdb36bda26bd926bd826bd,
        0x726bd626bd526bd426bd326bd226bd136bd036bcf36bce46bcd46bcc46bcb56b,
        0xca66bc966bc876bc786bc696bc596bc4a6bc3b6bc2c6bc1e6bc0f6bc006bbf16,
        0xbbe26bbd46bbc56bbb76bba86bb9a6bb8b6bb7d6bb6f6bb616bb536bb446bb36,
        0x6bb286bb1a6bb0d6baff6baf16bae36bad66bac86baba6baad6ba9f6ba926ba8,
        0x56ba776ba6a6ba5d6ba506ba436ba366ba296ba1c6ba0f6ba026b9f56b9e96b9,
        0xdc6b9cf6b9c36b9b66b9aa6b99d6b9916b9856b9786b96c6b9606b9546b9486b,
        0x93c6b9306b9246b9186b90d6b9016b8f56b8ea6b8de6b8d36b8c76b8bc6b8b06,
        0xb8a56b89a6b88f6b8836b8786b86d6b8626b8576b84c6b8426b8376b82c6b821,
        0x6b8176b80c6b8026b7f76b7ed6b7e26b7d86b7ce6b7c46b7ba6b7af6b7a56b79,
        0xb6b7916b7886b77e6b7746b76a6b7606b7576b74d6b7446b73a6b7316b7276b7,
        0x1e6b7156b70c6b7036b6f96b6f06b6e76b6de6b6d56b6cd6b6c46b6bb6b6b26b,
        0x6aa6b6a16b6996b6906b6886b67f6b6776b66f6b6676b65e6b6566b64e6b6466,
        0xb63e6b6366b62f6b6276b61f6b6176b6106b6086b6016b5f96b5f26b5ea6b5e3,
        0x6b5dc6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59d6b5966b58f6b58,
        0x96b5826b57b6b5756b56f6b5686b5626b55c6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52c6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4fa6b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49f6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40e6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3e67c37d7c2b17c1877c00c7be4d7bc547ba2c7b7e37b5817b30c7b0907ae1,
        0x07ab8f7a9117a69a7a42c7a1c879f6f79d2179adf798ab796827946579254790,
        0x5078e5878c6a78a87788af786e27852078366781b77801077e7277cdd77b4f77,
        0x9ca7784d776d677567773ff7729e7714276fed76e9e76d5576c1276ad47699b7,
        0x6868767397660f764ea763ca762ad761957608175f7275e6675d5e75c5a75b59,
        0x75a5c759627586b75778756887559b754b1753ca752e575204751257504974f6,
        0xf74e9874dc474cf274c2274b5574a8a749c1748fa7483674773746b2745f4745,
        0x377447d743c47430d74258741a4740f37404373f9573ee873e3d73d9473cec73,
        0xc4573ba073afd73a5b739bb7391b7387e737e173746736ac736147357c734e67,
        0x3452733be7332c7329a7320a7317b730ed7306172fd572f4a72ec172e3872db0,
        0x72d2a72ca472c2072b9c72b1972a9872a1772997729187289a7281c727a07272,
        0x4726aa72630725b67253e724c772450723da72365722f07227d7220a72197721,
        0x26720b57204571fd571f6771ef871e8b71e1e71db271d4771cdc71c7271c0871,
        0xb9f71b3771acf71a6871a017199c71936718d17186d71809717a671744716e27,
        0x16807161f715bf7155f714ff714a071442713e47138671329712cd7127171216,
        0x711ba7116071106710ac7105370ffa70fa270f4a70ef370e9c70e4570def70d9,
        0x970d4470cef70c9a70c4670bf270b9f70b4c70afa70aa870a5670a05709b4709,
        0x6370913708c37087370824707d57078770739706eb7069e7065170604705b870,
        0x56c70520704d5704897043f703f4703aa7036170317702ce702857023d701f57,
        0x01ad701657011e700d7700907004a700046ffbe6ff786ff336feee6fea96fe65,
        0x6fe216fddd6fd996fd566fd136fcd06fc8e6fc4b6fc096fbc76fb866fb456fb0,
        0x46fac36fa836fa426fa026f9c36f9836f9446f9056f8c66f8886f8496f80b6f7,
        0xcd6f7906f7526f7156f6d86f69c6f65f6f6236f5e76f5ab6f56f6f5346f4f96f,
        0x4be6f4836f4496f40e6f3d46f39a6f3616f3276f2ee6f2b56f27c6f2436f20b6,
        0xf1d36f19b6f1636f12b6f0f46f0bc6f0856f04e6f0176efe16efab6ef746ef3e,
        0x6ef096eed36ee9e6ee686ee336edfe6edca6ed956ed616ed2d6ecf96ecc56ec9,
        0x16ec5e6ec2a6ebf76ebc46eb916eb5f6eb2c6eafa6eac86ea966ea646ea326ea,
        0x016e9cf6e99e6e96d6e93c6e90c6e8db6e8ab6e87a6e84a6e81a6e7eb6e7bb6e,
        0x78b6e75c6e72d6e6fe6e6cf6e6a06e6726e6436e6156e5e76e5b96e58b6e55d6,
        0xe5306e5026e4d56e4a86e47b6e44e6e4216e3f46e3c86e39b6e36f6e3436e317,
        0x6e2eb6e2c06e2946e2696e23e6e2126e1e76e1bd6e1926e1676e13d6e1126e0e,
        0x86e0be6e0946e06a6e0406e0176dfed6dfc46df9b6df716df486df206def76de,
        0xce6dea66de7d6de556de2d6de056dddd6ddb56dd8d6dd666dd3e6dd176dcef6d,
        0xcc86dca16dc7a6dc546dc2d6dc066dbe06dbba6db936db6d6db476db216dafc6,
        0xdad66dab06da8b6da656da406da1b6d9f66d9d16d9ac6d9876d9636d93e6d91a,
        0x6d8f56d8d16d8ad6d8896d8656d8416d81e6d7fa6d7d76d7b36d7906d76d6d74,
        0xa6d7276d7046d6e16d6be6d69b6d6796d6576d6346d6126d5f06d5ce6d5ac6d5,
        0x8a6d5686d5476d5256d5036d4e26d4c16d4a06d47e6d45d6d43d6d41c6d3fb6d,
        0x3da6d3ba6d3996d3796d3596d3386d3186d2f86d2d86d2b86d2996d2796d2596,
        0xd23a6d21a6d1fb6d1dc6d1bd6d19e6d17f6d1606d1416d1226d1046d0e56d0c7,
        0x6d0a86d08a6d06c6d04d6d02f6d0116cff46cfd66cfb86cf9a6cf7d6cf5f6cf4,
        0x26cf256cf076ceea6cecd6ceb06ce936ce766ce596ce3d6ce206ce046cde76cd,
        0xcb6cdae6cd926cd766cd5a6cd3e6cd226cd066cceb6cccf6ccb36cc986cc7c6c,
        0xc616cc466cc2a6cc0f6cbf46cbd96cbbe6cba36cb886cb6e6cb536cb396cb1e6,
        0xcb046cae96cacf6cab56ca9b6ca816ca676ca4d6ca336ca196c9ff6c9e66c9cc,
        0x6c9b36c9996c9806c9676c94d6c9346c91b6c9026c8e96c8d16c8b86c89f6c88,
        0x66c86e6c8556c83d6c8246c80c6c7f46c7dc6c7c46c7ac6c7946c77c6c7646c7,
        0x4c6c7346c71d6c7056c6ee6c6d66c6bf6c6a86c6906c6796c6626c64b6c6346c,
        0x61d6c6066c5f06c5d96c5c26c5ac6c5956c57f6c5686c5526c53c6c5256c50f6,
        0xc4f96c4e36c4cd6c4b76c4a26c48c6c4766c4606c44b6c4356c4206c40b6c3f5,
        0x6c3e06c3cb6c3b66c3a16c38c6c3776c3626c34d6c3386c3236c30f6c2fa6c2e,
        0x66c2d16c2bd6c2a96c2946c2806c26c6c2586c2446c2306c21c6c2086c1f46c1,
        0xe16c1cd6c1b96c1a66c1926c17f6c16b6c1586c1456c1326c11e6c10b6c0f86c,
        0x0e56c0d26c0c06c0ad6c09a6c0876c0756c0626c0506c03d6c02b6c0196c0066,
        0xbff46bfe26bfd06bfbe6bfac6bf9a6bf886bf766bf646bf536bf416bf306bf1e,
        0x6bf0d6befb6beea6bed86bec76beb66bea56be946be836be726be616be506be3,
        0xf6be2f6be1e6be0d6bdfd6bdec6bddc6bdcb6bdbb6bdab6bd9a6bd8a6bd7a6bd,
        0x6a6bd5a6bd4a6bd3a6bd2a6bd1a6bd0b6bcfb6bceb6bcdc6bccc6bcbd6bcad6b,
        0xc9e6bc8f6bc7f6bc706bc616bc526bc436bc346bc256bc166bc076bbf96bbea6,
        0xbbdb6bbcd6bbbe6bbaf6bba16bb936bb846bb766bb686bb5a6bb4b6bb3d6bb2f,
        0x6bb216bb146bb066baf86baea6badc6bacf6bac16bab46baa66ba996ba8b6ba7,
        0xe6ba716ba646ba566ba496ba3c6ba2f6ba226ba156ba086b9fc6b9ef6b9e26b9,
        0xd66b9c96b9bc6b9b06b9a46b9976b98b6b97f6b9726b9666b95a6b94e6b9426b,
        0x9366b92a6b91e6b9126b9076b8fb6b8ef6b8e46b8d86b8cd6b8c16b8b66b8ab6,
        0xb89f6b8946b8896b87e6b8736b8686b85d6b8526b8476b83c6b8316b8276b81c,
        0x6b8126b8076b7fc6b7f26b7e86b7dd6b7d36b7c96b7bf6b7b46b7aa6b7a06b79,
        0x66b78c6b7836b7796b76f6b7656b75c6b7526b7496b73f6b7366b72c6b7236b7,
        0x1a6b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6bf6b6b76b6ae6b,
        0x6a56b69d6b6946b68c6b6846b67b6b6736b66b6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62b6b6236b61b6b6136b60c6b6046b5fd6b5f56b5ee6b5e76b5df,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a06b5996b5936b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5596b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5296b5236b51d6b5186b5126b50c6b5076b5026b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45d6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43f6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40b6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 209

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
        checkHeight grid (reachTick 141 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 209 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 209 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 209 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 209 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 209 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 209 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 209 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P209
