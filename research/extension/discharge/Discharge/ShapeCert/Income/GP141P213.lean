import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3a77d2a37d1037cee17cc577c98a7c67d7c3577c0207bce27b9a77b67,
        0xc7b35e7b0507ad557aa727a7a17a4e87a24279faf79d3179ac77986d79624793,
        0xec791c578fac78da278ba4789b5787d2785fc7843078271780ba77f0e77d6d77,
        0xbd377a44778bc7773c775c477455772ec771897702e76eda76d8b76c4276aff7,
        0x69c27688a767587662a76502763de762be761a47608d75f7b75e6d75d6275c5c,
        0x75b5975a5a7595e75866757717568075591754a6753be752d8751f6751167503,
        0x974f5e74e8674db174cde74c0e74b4074a74749aa748e37481e7475a74699745,
        0xdb7451e74462743a9742f27423c74189740d77402673f7873ecb73e2073d7673,
        0xcce73c2773b8273adf73a3c7399c738fc7385f737c2737277368d735f47355d7,
        0x34c7734327339e7330c7327a731ea7315b730cd7304072fb572f2a72ea072e18,
        0x72d9072d0972c8472bff72b7c72af972a77729f672976728f772879727fc7277,
        0xf72704726897260f725967251e724a672430723ba72345722d07225c721e9721,
        0x7772106720957202571fb671f4771ed971e6b71dff71d9371d2771cbd71c5271,
        0xbe971b8071b1871ab071a49719e37197d71917718b37184e717eb71788717257,
        0x16c37166271601715a071540714e17148271424713c6713697130c712af71253,
        0x711f87119d71143710e87108f7103670fdd70f8570f2d70ed670e7f70e2870dd,
        0x270d7c70d2770cd270c7e70c2a70bd670b8370b3070ade70a8c70a3a709e9709,
        0x9870947708f7708a77085870809707ba7076c7071e706d07068370636705e970,
        0x59d7055170505704ba7046f70424703da7039070346702fd702b47026b702237,
        0x01db701937014b70104700bd70077700306ffea6ffa46ff5f6ff1a6fed56fe90,
        0x6fe4c6fe086fdc46fd806fd3d6fcfa6fcb76fc756fc336fbf16fbaf6fb6e6fb2,
        0xd6faec6faab6fa6b6fa2a6f9ea6f9ab6f96b6f92c6f8ed6f8ae6f8706f8326f7,
        0xf46f7b66f7786f73b6f6fe6f6c16f6856f6486f60c6f5d06f5946f5596f51d6f,
        0x4e26f4a76f46d6f4326f3f86f3be6f3846f34a6f3116f2d86f29f6f2666f22d6,
        0xf1f56f1bd6f1856f14d6f1156f0de6f0a76f0706f0396f0026efcc6ef956ef5f,
        0x6ef296eef36eebe6ee896ee536ee1e6ede96edb56ed806ed4c6ed186ece46ecb,
        0x06ec7d6ec496ec166ebe36ebb06eb7d6eb4a6eb186eae66eab46ea826ea506ea,
        0x1e6e9ed6e9bc6e98a6e9596e9296e8f86e8c76e8976e8676e8376e8076e7d76e,
        0x7a86e7786e7496e71a6e6eb6e6bc6e68d6e65f6e6306e6026e5d46e5a66e5786,
        0xe54a6e51d6e4ef6e4c26e4956e4686e43b6e40f6e3e26e3b66e3896e35d6e331,
        0x6e3056e2d96e2ae6e2826e2576e22c6e2016e1d66e1ab6e1806e1556e12b6e10,
        0x16e0d66e0ac6e0826e0596e02f6e0056dfdc6dfb26df896df606df376df0e6de,
        0xe66debd6de956de6c6de446de1c6ddf46ddcc6dda46dd7c6dd556dd2d6dd066d,
        0xcdf6dcb86dc916dc6a6dc436dc1d6dbf66dbd06dba96db836db5d6db376db116,
        0xdaeb6dac66daa06da7b6da556da306da0b6d9e66d9c16d99c6d9786d9536d92f,
        0x6d90a6d8e66d8c26d89e6d87a6d8566d8326d80e6d7eb6d7c76d7a46d7816d75,
        0xe6d73a6d7176d6f56d6d26d6af6d68d6d66a6d6486d6256d6036d5e16d5bf6d5,
        0x9d6d57b6d55a6d5386d5166d4f56d4d46d4b26d4916d4706d44f6d42e6d40d6d,
        0x3ed6d3cc6d3ac6d38b6d36b6d34a6d32a6d30a6d2ea6d2ca6d2aa6d28b6d26b6,
        0xd24c6d22c6d20d6d1ed6d1ce6d1af6d1906d1716d1526d1336d1156d0f66d0d8,
        0x6d0b96d09b6d07c6d05e6d0406d0226d0046cfe66cfc96cfab6cf8d6cf706cf5,
        0x26cf356cf186cefa6cedd6cec06cea36ce866ce696ce4d6ce306ce136cdf76cd,
        0xda6cdbe6cda26cd866cd6a6cd4e6cd326cd166ccfa6ccde6ccc26cca76cc8b6c,
        0xc706cc556cc396cc1e6cc036cbe86cbcd6cbb26cb976cb7c6cb626cb476cb2d6,
        0xcb126caf86cadd6cac36caa96ca8f6ca756ca5b6ca416ca276ca0e6c9f46c9da,
        0x6c9c16c9a76c98e6c9756c95b6c9426c9296c9106c8f76c8de6c8c56c8ad6c89,
        0x46c87b6c8636c84a6c8326c8196c8016c7e96c7d16c7b96c7a16c7896c7716c7,
        0x596c7416c72a6c7126c6fa6c6e36c6cc6c6b46c69d6c6866c66f6c6586c6416c,
        0x62a6c6136c5fc6c5e56c5ce6c5b86c5a16c58b6c5746c55e6c5486c5316c51b6,
        0xc5056c4ef6c4d96c4c36c4ad6c4986c4826c46c6c4576c4416c42c6c4166c401,
        0x6c3eb6c3d66c3c16c3ac6c3976c3826c36d6c3586c3436c32f6c31a6c3056c2f,
        0x16c2dc6c2c86c2b46c29f6c28b6c2776c2636c24f6c23b6c2276c2136c1ff6c1,
        0xeb6c1d76c1c46c1b06c19d6c1896c1766c1626c14f6c13c6c1296c1166c1036c,
        0x0f06c0dd6c0ca6c0b76c0a46c0916c07f6c06c6c05a6c0476c0356c0226c0106,
        0xbffe6bfec6bfd96bfc76bfb56bfa36bf926bf806bf6e6bf5c6bf4b6bf396bf27,
        0x6bf166bf046bef36bee26bed06bebf6beae6be9d6be8c6be7b6be6a6be596be4,
        0x86be376be276be166be056bdf56bde46bdd46bdc46bdb36bda36bd936bd836bd,
        0x726bd626bd526bd426bd336bd236bd136bd036bcf46bce46bcd46bcc56bcb56b,
        0xca66bc976bc876bc786bc696bc5a6bc4b6bc3c6bc2d6bc1e6bc0f6bc006bbf26,
        0xbbe36bbd46bbc66bbb76bba96bb9a6bb8c6bb7e6bb6f6bb616bb536bb456bb37,
        0x6bb296bb1b6bb0d6baff6baf16bae46bad66bac86babb6baad6baa06ba926ba8,
        0x56ba786ba6a6ba5d6ba506ba436ba366ba296ba1c6ba0f6ba026b9f66b9e96b9,
        0xdc6b9d06b9c36b9b66b9aa6b99e6b9916b9856b9796b96c6b9606b9546b9486b,
        0x93c6b9306b9246b9196b90d6b9016b8f56b8ea6b8de6b8d36b8c76b8bc6b8b06,
        0xb8a56b89a6b88f6b8846b8786b86d6b8626b8586b84d6b8426b8376b82c6b822,
        0x6b8176b80c6b8026b7f76b7ed6b7e36b7d86b7ce6b7c46b7ba6b7b06b7a66b79,
        0xc6b7926b7886b77e6b7746b76a6b7616b7576b74d6b7446b73a6b7316b7286b7,
        0x1e6b7156b70c6b7036b6fa6b6f06b6e76b6df6b6d66b6cd6b6c46b6bb6b6b36b,
        0x6aa6b6a16b6996b6906b6886b67f6b6776b66f6b6676b65f6b6566b64e6b6466,
        0xb63e6b6366b62f6b6276b61f6b6176b6106b6086b6016b5f96b5f26b5ea6b5e3,
        0x6b5dc6b5d56b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59d6b5966b58f6b58,
        0x96b5826b57c6b5756b56f6b5686b5626b55c6b5566b54f6b5496b5436b53d6b5,
        0x376b5316b52c6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4fa6b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c36b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49f6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4626b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43b6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40e6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d3d37d3247d1d07cfed7cd957cae87c7f97c4e07c1b17be767bb3a7b8077b4e,
        0x37b1ce7aeca7abdb7a9017a63d7a38e7a0f279e6a79bf6799947974379503792,
        0xd4790b478ea378c9f78aa9788c0786e4785137834e7819377fe177e3b77c9d77,
        0xb097797d777fa7767e7750a7739e77239770da76f8276e3176ce576b9f76a5f7,
        0x6925767f0766c0765957646f7634d76230761177600375ef375de775cde75bda,
        0x75ad9759db758e1757eb756f8756087551b754317534a7526675185750a774fc,
        0xb74ef274e1b74d4774c7574ba674ad974a0e7494674880747bc746f97463a745,
        0x7c744c0744057434d74297741e27412f7407e73fcf73f2173e7573dca73d2273,
        0xc7a73bd473b3073a8d739ec7394c738ad7381073774736d973640735a8735117,
        0x347c733e873355732c373232731a2731147308672ffa72f6f72ee572e5c72dd4,
        0x72d4d72cc672c4172bbd72b3a72ab872a37729b672937728b87283a727bd7274,
        0x1726c67264c725d27255a724e27246b723f47237f7230a7229672223721b0721,
        0x3e720cd7205d71fed71f7e71f1071ea271e3571dc971d5d71cf271c8771c1e71,
        0xbb471b4c71ae471a7c71a16719af7194a718e5718807181c717b971756716f47,
        0x169271631715d07157071511714b271453713f5713977133a712dd7128171226,
        0x711ca7117071115710bc710627100970fb170f5970f0170eaa70e5370dfd70da,
        0x770d5270cfd70ca870c5470c0070bad70b5a70b0770ab570a6370a11709c0709,
        0x6f7091f708cf7088070830707e17079370745706f7706a97065c7060f705c370,
        0x5777052b704e0704947044a703ff703b57036b70322702d87029070247701ff7,
        0x01b77016f70128700e17009a700537000d6ffc76ff826ff3c6fef76feb26fe6e,
        0x6fe2a6fde66fda26fd5f6fd1c6fcd96fc966fc546fc126fbd06fb8e6fb4d6fb0,
        0xc6facb6fa8b6fa4a6fa0a6f9cb6f98b6f94c6f90d6f8ce6f88f6f8516f8136f7,
        0xd56f7976f75a6f71d6f6e06f6a36f6666f62a6f5ee6f5b26f5766f53b6f5006f,
        0x4c56f48a6f44f6f4156f3db6f3a16f3676f32e6f2f46f2bb6f2826f24a6f2116,
        0xf1d96f1a16f1696f1316f0fa6f0c26f08b6f0546f01d6efe76efb06ef7a6ef44,
        0x6ef0e6eed96eea36ee6e6ee396ee046edcf6ed9b6ed666ed326ecfe6ecca6ec9,
        0x66ec636ec2f6ebfc6ebc96eb966eb646eb316eaff6eacd6ea9b6ea696ea376ea,
        0x066e9d46e9a36e9726e9416e9106e8e06e8af6e87f6e84f6e81f6e7ef6e7bf6e,
        0x7906e7606e7316e7026e6d36e6a56e6766e6476e6196e5eb6e5bd6e58f6e5616,
        0xe5346e5066e4d96e4ac6e47f6e4526e4256e3f86e3cc6e39f6e3736e3476e31b,
        0x6e2ef6e2c46e2986e26d6e2416e2166e1eb6e1c06e1956e16b6e1406e1166e0e,
        0xc6e0c16e0976e06d6e0446e01a6dff16dfc76df9e6df756df4c6df236defa6de,
        0xd16dea96de806de586de306de086dde06ddb86dd906dd696dd416dd1a6dcf36d,
        0xccb6dca46dc7d6dc576dc306dc096dbe36dbbc6db966db706db4a6db246dafe6,
        0xdad96dab36da8d6da686da436da1e6d9f96d9d46d9af6d98a6d9656d9416d91c,
        0x6d8f86d8d46d8b06d88c6d8686d8446d8206d7fd6d7d96d7b66d7926d76f6d74,
        0xc6d7296d7066d6e36d6c06d69e6d67b6d6596d6366d6146d5f26d5d06d5ae6d5,
        0x8c6d56a6d5496d5276d5066d4e46d4c36d4a26d4816d4606d43f6d41e6d3fd6d,
        0x3dc6d3bc6d39b6d37b6d35b6d33a6d31a6d2fa6d2da6d2ba6d29b6d27b6d25b6,
        0xd23c6d21c6d1fd6d1de6d1bf6d1a06d1816d1626d1436d1246d1056d0e76d0c8,
        0x6d0aa6d08c6d06d6d04f6d0316d0136cff56cfd76cfba6cf9c6cf7e6cf616cf4,
        0x46cf266cf096ceec6cecf6ceb26ce956ce786ce5b6ce3e6ce226ce056cde96cd,
        0xcc6cdb06cd946cd786cd5c6cd406cd246cd086ccec6ccd06ccb56cc996cc7e6c,
        0xc626cc476cc2c6cc116cbf56cbda6cbbf6cba56cb8a6cb6f6cb546cb3a6cb1f6,
        0xcb056caeb6cad06cab66ca9c6ca826ca686ca4e6ca346ca1a6ca016c9e76c9cd,
        0x6c9b46c99b6c9816c9686c94f6c9366c91c6c9036c8eb6c8d26c8b96c8a06c88,
        0x86c86f6c8566c83e6c8266c80d6c7f56c7dd6c7c56c7ad6c7956c77d6c7656c7,
        0x4d6c7356c71e6c7066c6ef6c6d76c6c06c6a96c6916c67a6c6636c64c6c6356c,
        0x61e6c6076c5f16c5da6c5c36c5ad6c5966c5806c5696c5536c53d6c5266c5106,
        0xc4fa6c4e46c4ce6c4b86c4a26c48d6c4776c4616c44c6c4366c4216c40b6c3f6,
        0x6c3e16c3cc6c3b76c3a16c38c6c3776c3636c34e6c3396c3246c3106c2fb6c2e,
        0x76c2d26c2be6c2a96c2956c2816c26d6c2596c2456c2316c21d6c2096c1f56c1,
        0xe16c1ce6c1ba6c1a66c1936c17f6c16c6c1596c1456c1326c11f6c10c6c0f96c,
        0x0e66c0d36c0c06c0ad6c09b6c0886c0756c0636c0506c03e6c02c6c0196c0076,
        0xbff56bfe36bfd06bfbe6bfac6bf9a6bf896bf776bf656bf536bf426bf306bf1f,
        0x6bf0d6befc6beea6bed96bec86beb76bea56be946be836be726be616be516be4,
        0x06be2f6be1e6be0e6bdfd6bded6bddc6bdcc6bdbb6bdab6bd9b6bd8b6bd7b6bd,
        0x6a6bd5a6bd4a6bd3b6bd2b6bd1b6bd0b6bcfb6bcec6bcdc6bccd6bcbd6bcae6b,
        0xc9e6bc8f6bc806bc716bc616bc526bc436bc346bc256bc176bc086bbf96bbea6,
        0xbbdc6bbcd6bbbe6bbb06bba16bb936bb856bb766bb686bb5a6bb4c6bb3e6bb30,
        0x6bb226bb146bb066baf86baea6badd6bacf6bac16bab46baa66ba996ba8c6ba7,
        0xe6ba716ba646ba576ba4a6ba3c6ba2f6ba226ba166ba096b9fc6b9ef6b9e26b9,
        0xd66b9c96b9bd6b9b06b9a46b9976b98b6b97f6b9736b9666b95a6b94e6b9426b,
        0x9366b92a6b91f6b9136b9076b8fb6b8f06b8e46b8d86b8cd6b8c26b8b66b8ab6,
        0xb8a06b8946b8896b87e6b8736b8686b85d6b8526b8476b83c6b8326b8276b81c,
        0x6b8126b8076b7fd6b7f26b7e86b7dd6b7d36b7c96b7bf6b7b56b7ab6b7a16b79,
        0x76b78d6b7836b7796b76f6b7656b75c6b7526b7496b73f6b7366b72c6b7236b7,
        0x1a6b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6c06b6b76b6ae6b,
        0x6a66b69d6b6956b68c6b6846b67b6b6736b66b6b6636b65a6b6526b64a6b6426,
        0xb63a6b6336b62b6b6236b61b6b6146b60c6b6046b5fd6b5f56b5ee6b5e76b5df,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a06b5996b5936b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5596b5526b54c6b5466b5406b53a6b5,
        0x346b52f6b5296b5236b51d6b5186b5126b50d6b5076b5026b4fc6b4f76b4f26b,
        0x4ed6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bc6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45d6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43f6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40b6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 213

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
        checkHeight grid (reachTick 141 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 213 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 213 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P213
