import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbd77bb5f7ba9a7b98f7b8447b6c77b5157b3417b14c7af3f7ad207aaf,
        0x77a8c67a6917a4597a22679ff679dcd79baa7998d7977a79572793717917978f,
        0x8b78da778bcc789fa7883178672784bc7830e7816977fcc77e3677ca977b2477,
        0x9a57782e776bd77553773f0772937713c76feb76e9f76d5a76c1976ade769a87,
        0x68777674a76623764ff763e1762c6761b07609d75f8f75e8475d7d75c7a75b7a,
        0x75a7e759857588f7579d756ad755c1754d7753f17530d7522c7514e7507274f9,
        0x974ec274dee74d1c74c4d74b8074ab5749ec74925748617479f746de74620745,
        0x63744a9743f07433974284741d17411f7406f73fc173f1473e6973dc073d1873,
        0xc7173bcd73b2973a87739e673947738a97380d73772736d87363f735a8735127,
        0x347d733e973357732c573235731a6731187308b72fff72f7572eeb72e6272dda,
        0x72d5472cce72c4972bc672b4372ac172a40729c072941728c272845727c87274,
        0xd726d272658725de72566724ee72477724017238c72317722a372230721be721,
        0x4c720db7206b71ffc71f8d71f1e71eb171e4471dd871d6c71d0171c9771c2d71,
        0xbc471b5c71af471a8d71a26719c07195a718f5718917182d717ca71767717057,
        0x16a371642715e27158271522714c37146471406713a97134c712ef7129371237,
        0x711dc7118271127710ce710747101b70fc370f6b70f1370ebc70e6670e0f70db,
        0x970d6470d0f70cba70c6670c1270bbf70b6c70b1970ac770a7570a24709d3709,
        0x8270932708e27089270843707f4707a57075770709706bc7066f70622705d570,
        0x5897053e704f2704a77045c70412703c87037e70334702eb702a270259702117,
        0x01c9701827013a700f3700ac70066700206ffda6ff946ff4f6ff0a6fec56fe80,
        0x6fe3c6fdf86fdb46fd716fd2e6fceb6fca86fc666fc246fbe26fba16fb5f6fb1,
        0xe6fadd6fa9d6fa5d6fa1c6f9dd6f99d6f95e6f91f6f8e06f8a16f8636f8256f7,
        0xe76f7a96f76c6f72e6f6f16f6b56f6786f63c6f6006f5c46f5886f54d6f5116f,
        0x4d66f49c6f4616f4276f3ed6f3b36f3796f33f6f3066f2cd6f2946f25b6f2236,
        0xf1ea6f1b26f17a6f1426f10b6f0d36f09c6f0656f02f6eff86efc26ef8b6ef55,
        0x6ef1f6eeea6eeb46ee7f6ee4a6ee156ede06edab6ed776ed436ed0f6ecdb6eca,
        0x76ec746ec406ec0d6ebda6eba76eb746eb426eb0f6eadd6eaab6ea796ea476ea,
        0x166e9e56e9b36e9826e9516e9206e8f06e8bf6e88f6e85f6e82f6e7ff6e7cf6e,
        0x7a06e7716e7416e7126e6e36e6b46e6866e6576e6296e5fb6e5cd6e59f6e5716,
        0xe5436e5166e4e86e4bb6e48e6e4616e4346e4086e3db6e3af6e3836e3566e32a,
        0x6e2ff6e2d36e2a76e27c6e2506e2256e1fa6e1cf6e1a46e17a6e14f6e1256e0f,
        0xb6e0d06e0a66e07c6e0536e0296dfff6dfd66dfad6df846df5a6df326df096de,
        0xe06deb76de8f6de676de3e6de166ddee6ddc66dd9f6dd776dd506dd286dd016d,
        0xcda6dcb36dc8c6dc656dc3e6dc186dbf16dbcb6dba46db7e6db586db326db0c6,
        0xdae76dac16da9b6da766da516da2c6da066d9e16d9bd6d9986d9736d94f6d92a,
        0x6d9066d8e16d8bd6d8996d8756d8516d82e6d80a6d7e76d7c36d7a06d77c6d75,
        0x96d7366d7136d6f06d6ce6d6ab6d6886d6666d6446d6216d5ff6d5dd6d5bb6d5,
        0x996d5776d5566d5346d5136d4f16d4d06d4af6d48d6d46c6d44b6d42b6d40a6d,
        0x3e96d3c86d3a86d3886d3676d3476d3276d3076d2e76d2c76d2a76d2876d2686,
        0xd2486d2296d2096d1ea6d1cb6d1ac6d18d6d16e6d14f6d1306d1126d0f36d0d4,
        0x6d0b66d0986d0796d05b6d03d6d01f6d0016cfe36cfc66cfa86cf8a6cf6d6cf4,
        0xf6cf326cf156cef76ceda6cebd6cea06ce836ce676ce4a6ce2d6ce116cdf46cd,
        0xd86cdbb6cd9f6cd836cd676cd4b6cd2f6cd136ccf76ccdc6ccc06cca46cc896c,
        0xc6d6cc526cc376cc1c6cc016cbe66cbcb6cbb06cb956cb7a6cb5f6cb456cb2a6,
        0xcb106caf56cadb6cac16caa76ca8d6ca736ca596ca3f6ca256ca0b6c9f26c9d8,
        0x6c9bf6c9a56c98c6c9726c9596c9406c9276c90e6c8f56c8dc6c8c36c8aa6c89,
        0x26c8796c8616c8486c8306c8176c7ff6c7e76c7cf6c7b76c79f6c7876c76f6c7,
        0x576c73f6c7286c7106c6f96c6e16c6ca6c6b26c69b6c6846c66d6c6566c63f6c,
        0x6286c6116c5fa6c5e36c5cd6c5b66c5a06c5896c5736c55c6c5466c5306c51a6,
        0xc5046c4ee6c4d86c4c26c4ac6c4966c4806c46b6c4556c4406c42a6c4156c3ff,
        0x6c3ea6c3d56c3c06c3ab6c3956c3816c36c6c3576c3426c32d6c3196c3046c2e,
        0xf6c2db6c2c76c2b26c29e6c28a6c2756c2616c24d6c2396c2256c2116c1fe6c1,
        0xea6c1d66c1c36c1af6c19b6c1886c1756c1616c14e6c13b6c1286c1146c1016c,
        0x0ee6c0db6c0c96c0b66c0a36c0906c07e6c06b6c0596c0466c0346c0216c00f6,
        0xbffd6bfeb6bfd86bfc66bfb46bfa26bf916bf7f6bf6d6bf5b6bf4a6bf386bf26,
        0x6bf156bf036bef26bee16becf6bebe6bead6be9c6be8b6be7a6be696be586be4,
        0x76be376be266be156be056bdf46bde46bdd36bdc36bdb26bda26bd926bd826bd,
        0x726bd626bd526bd426bd326bd226bd126bd026bcf36bce36bcd46bcc46bcb56b,
        0xca56bc966bc876bc776bc686bc596bc4a6bc3b6bc2c6bc1d6bc0e6bc006bbf16,
        0xbbe26bbd46bbc56bbb66bba86bb9a6bb8b6bb7d6bb6f6bb606bb526bb446bb36,
        0x6bb286bb1a6bb0c6bafe6baf16bae36bad56bac86baba6baad6ba9f6ba926ba8,
        0x46ba776ba6a6ba5d6ba506ba426ba356ba286ba1c6ba0f6ba026b9f56b9e86b9,
        0xdc6b9cf6b9c26b9b66b9aa6b99d6b9916b9846b9786b96c6b9606b9546b9486b,
        0x93c6b9306b9246b9186b90c6b9016b8f56b8e96b8de6b8d26b8c76b8bb6b8b06,
        0xb8a56b89a6b88e6b8836b8786b86d6b8626b8576b84c6b8416b8376b82c6b821,
        0x6b8176b80c6b8026b7f76b7ed6b7e26b7d86b7ce6b7c46b7b96b7af6b7a56b79,
        0xb6b7916b7876b77e6b7746b76a6b7606b7576b74d6b7446b73a6b7316b7276b7,
        0x1e6b7156b70c6b7026b6f96b6f06b6e76b6de6b6d56b6cd6b6c46b6bb6b6b26b,
        0x6aa6b6a16b6996b6906b6886b67f6b6776b66f6b6666b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6276b61f6b6176b6106b6086b6006b5f96b5f26b5ea6b5e3,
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
        0x7bbec7bb9b7bafc7ba147b8e87b7837b5eb7b4277b2437b0427ae2b7ac077a9d,
        0xa7a7a77a5707a33b7a10979edd79cb779a9779880796727946d792717907e78e,
        0x9578cb678ae0789137874f78594783e2782397809877eff77d6d77be477a6277,
        0x8e77777477606774a077340771e67709276f4376dfb76cb876b7a76a427690e7,
        0x67df766b5765907646f763527623a761257601575f0975e0075cfb75bf975afb,
        0x75a01759097581575724756367554b754637537e7529c751bc750df7500574f2,
        0xd74e5874d8574cb474be674b1a74a5074988748c3747ff7473e7467f745c1745,
        0x067444c74394742de7422a74177740c77401873f6a73ebe73e1473d6b73cc473,
        0xc1f73b7a73ad873a3673997738f87385b737bf737247368b735f37355d734c77,
        0x3433733a07330e7327d731ed7315f730d17304572fba72f2f72ea672e1e72d97,
        0x72d1172c8b72c0772b8472b0272a8072a00729807290172883728067278a7270,
        0xf726947261b725a27252a724b37243c723c672351722dd7226a721f772185721,
        0x14720a37203371fc471f5571ee771e7a71e0e71da271d3771ccc71c6271bf971,
        0xb9071b2871ac071a59719f37198d71928718c37185f717fb7179871736716d47,
        0x167371612715b171552714f27149471435713d77137a7131d712c1712657120a,
        0x711af71154710fa710a17104870fef70f9770f3f70ee870e9170e3a70de470d8,
        0xf70d3970ce570c9070c3c70be970b9570b4370af070a9e70a4c709fb709aa709,
        0x5a7090a708ba7086a7081b707cd7077e70730706e37069570648705fc705af70,
        0x56370518704cc7048170437703ed703a37035970310702c67027e70235701ed7,
        0x01a57015e70117700d070089700436fffd6ffb76ff716ff2c6fee76fea36fe5e,
        0x6fe1a6fdd66fd936fd4f6fd0c6fcca6fc876fc456fc036fbc16fb806fb3f6faf,
        0xe6fabd6fa7d6fa3c6f9fd6f9bd6f97d6f93e6f8ff6f8c06f8826f8446f8066f7,
        0xc86f78a6f74d6f7106f6d36f6966f65a6f61e6f5e26f5a66f56a6f52f6f4f46f,
        0x4b96f47e6f4446f40a6f3d06f3966f35c6f3236f2e96f2b06f2776f23f6f2066,
        0xf1ce6f1966f15e6f1276f0ef6f0b86f0816f04a6f0136efdd6efa66ef706ef3a,
        0x6ef056eecf6ee9a6ee646ee2f6edfa6edc66ed916ed5d6ed296ecf56ecc16ec8,
        0xd6ec5a6ec266ebf36ebc06eb8e6eb5b6eb296eaf66eac46ea926ea606ea2f6e9,
        0xfd6e9cc6e99b6e96a6e9396e9086e8d86e8a76e8776e8476e8176e7e76e7b86e,
        0x7886e7596e72a6e6fb6e6cc6e69d6e66f6e6406e6126e5e46e5b66e5886e55a6,
        0xe52d6e4ff6e4d26e4a56e4786e44b6e41e6e3f16e3c56e3996e36c6e3406e314,
        0x6e2e96e2bd6e2926e2666e23b6e2106e1e56e1ba6e18f6e1656e13a6e1106e0e,
        0x56e0bb6e0916e0686e03e6e0146dfeb6dfc16df986df6f6df466df1d6def46de,
        0xcc6dea36de7b6de536de2a6de026ddda6ddb36dd8b6dd636dd3c6dd156dced6d,
        0xcc66dc9f6dc786dc516dc2b6dc046dbde6dbb76db916db6b6db456db1f6daf96,
        0xdad46daae6da896da636da3e6da196d9f46d9cf6d9aa6d9856d9616d93c6d918,
        0x6d8f46d8cf6d8ab6d8876d8636d8406d81c6d7f86d7d56d7b16d78e6d76b6d74,
        0x86d7256d7026d6df6d6bc6d69a6d6776d6556d6326d6106d5ee6d5cc6d5aa6d5,
        0x886d5676d5456d5236d5026d4e06d4bf6d49e6d47d6d45c6d43b6d41a6d3f96d,
        0x3d96d3b86d3986d3776d3576d3376d3176d2f76d2d76d2b76d2976d2786d2586,
        0xd2386d2196d1fa6d1da6d1bb6d19c6d17d6d15e6d1406d1216d1026d0e46d0c5,
        0x6d0a76d0896d06a6d04c6d02e6d0106cff26cfd46cfb76cf996cf7b6cf5e6cf4,
        0x16cf236cf066cee96cecc6ceaf6ce926ce756ce586ce3c6ce1f6ce026cde66cd,
        0xca6cdad6cd916cd756cd596cd3d6cd216cd056cce96ccce6ccb26cc976cc7b6c,
        0xc606cc446cc296cc0e6cbf36cbd86cbbd6cba26cb876cb6d6cb526cb386cb1d6,
        0xcb036cae86cace6cab46ca9a6ca806ca666ca4c6ca326ca186c9fe6c9e56c9cb,
        0x6c9b26c9986c97f6c9666c94d6c9336c91a6c9016c8e86c8d06c8b76c89e6c88,
        0x66c86d6c8546c83c6c8246c80b6c7f36c7db6c7c36c7ab6c7936c77b6c7636c7,
        0x4b6c7346c71c6c7046c6ed6c6d56c6be6c6a76c6906c6786c6616c64a6c6336c,
        0x61c6c6066c5ef6c5d86c5c16c5ab6c5946c57e6c5686c5516c53b6c5256c50f6,
        0xc4f96c4e36c4cd6c4b76c4a16c48b6c4756c4606c44a6c4356c41f6c40a6c3f5,
        0x6c3df6c3ca6c3b56c3a06c38b6c3766c3616c34c6c3386c3236c30e6c2fa6c2e,
        0x56c2d16c2bc6c2a86c2946c2806c26b6c2576c2436c22f6c21b6c2086c1f46c1,
        0xe06c1cc6c1b96c1a56c1926c17e6c16b6c1586c1446c1316c11e6c10b6c0f86c,
        0x0e56c0d26c0bf6c0ac6c09a6c0876c0746c0626c04f6c03d6c02a6c0186c0066,
        0xbff46bfe26bfcf6bfbd6bfab6bf996bf886bf766bf646bf526bf416bf2f6bf1e,
        0x6bf0c6befb6bee96bed86bec76beb66bea56be936be826be716be616be506be3,
        0xf6be2e6be1d6be0d6bdfc6bdec6bddb6bdcb6bdbb6bdaa6bd9a6bd8a6bd7a6bd,
        0x6a6bd5a6bd4a6bd3a6bd2a6bd1a6bd0a6bcfb6bceb6bcdb6bccc6bcbc6bcad6b,
        0xc9e6bc8e6bc7f6bc706bc616bc526bc436bc346bc256bc166bc076bbf86bbea6,
        0xbbdb6bbcc6bbbe6bbaf6bba16bb926bb846bb766bb686bb596bb4b6bb3d6bb2f,
        0x6bb216bb136bb056baf86baea6badc6bacf6bac16bab36baa66ba986ba8b6ba7,
        0xe6ba716ba636ba566ba496ba3c6ba2f6ba226ba156ba086b9fb6b9ef6b9e26b9,
        0xd56b9c96b9bc6b9b06b9a36b9976b98b6b97e6b9726b9666b95a6b94e6b9426b,
        0x9366b92a6b91e6b9126b9076b8fb6b8ef6b8e46b8d86b8cd6b8c16b8b66b8aa6,
        0xb89f6b8946b8896b87e6b8736b8686b85d6b8526b8476b83c6b8316b8276b81c,
        0x6b8116b8076b7fc6b7f26b7e86b7dd6b7d36b7c96b7be6b7b46b7aa6b7a06b79,
        0x66b78c6b7836b7796b76f6b7656b75c6b7526b7486b73f6b7356b72c6b7236b7,
        0x196b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6bf6b6b76b6ae6b,
        0x6a56b69d6b6946b68c6b6836b67b6b6736b66b6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62b6b6236b61b6b6136b60c6b6046b5fd6b5f56b5ee6b5e76b5df,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a06b5996b5926b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5596b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5296b5236b51d6b5186b5126b50c6b5076b5026b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43f6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40b6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 207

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
        checkHeight grid (reachTick 141 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 207 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 207 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 207 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 207 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 207 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 207 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P207
