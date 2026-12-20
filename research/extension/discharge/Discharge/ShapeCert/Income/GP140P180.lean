import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P180

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074ffe74ff974ff174fe574fd674fc474fae74f9674f7a74f5b74f3874f1,
        0x374eeb74ebf74e9174e6074e2c74df574dbc74d7f74d4174d0074cbc74c7674c,
        0x2d74be274b9574b4674af574aa274a4d749f67499d74942748e6748887482874,
        0x7c774765747017469c74635745ce74565744fb7449174425743b87434b742dc7,
        0x426d741fd7418c7411b740a97403773fc473f5073edc73e6873df473d7e73d09,
        0x73c9473c1e73ba873b3273abb73a45739cf73958738e17386b737f47377d7370,
        0x7736907361a735a37352d734b773441733cb73355732e07326a731f573180731,
        0x0c730977302372faf72f3c72ec872e5572de272d7072cfe72c8c72c1b72ba972,
        0xb3972ac872a58729e8729797290a7289b7282d727bf72751726e4726777260a7,
        0x259e72533724c77245c723f2723887231e722b47224c721e37217b72113720ac,
        0x7204571fde71f7871f1271eac71e4771de371d7f71d1b71cb771c5471bf271b8,
        0xf71b2d71acc71a6b71a0a719aa7194a718ea7188b7182c717ce7177071712716,
        0xb571658715fb7159f71543714e87148d71432713d87137e71324712cb7127271,
        0x21a711c17116a71112710bb710647100e70fb870f6270f0d70eb870e6370e0e7,
        0x0dba70d6770d1370cc070c6e70c1b70bc970b7770b2670ad570a8470a33709e3,
        0x7099370944708f5708a67085770809707bb7076d70720706d27068670639705e,
        0xd705a1705557050a704bf7047470429703df703957034b70302702b970270702,
        0x27701df701977014f70108700c070079700336ffec6ffa66ff606ff1a6fed56f,
        0xe906fe4b6fe066fdc26fd7d6fd3a6fcf66fcb26fc6f6fc2c6fbe96fba76fb656,
        0xfb236fae16fa9f6fa5e6fa1d6f9dc6f99b6f95b6f91b6f8db6f89b6f85b6f81c,
        0x6f7dd6f79e6f7606f7216f6e36f6a56f6676f62a6f5ec6f5af6f5726f5356f4f,
        0x96f4bc6f4806f4446f4096f3cd6f3926f3576f31c6f2e16f2a76f26c6f2326f1,
        0xf86f1be6f1856f14b6f1126f0d96f0a06f0686f02f6eff76efbf6ef876ef4f6e,
        0xf186eee06eea96ee726ee3b6ee056edce6ed986ed626ed2c6ecf66ecc16ec8b6,
        0xec566ec216ebec6ebb76eb826eb4e6eb1a6eae66eab26ea7e6ea4a6ea176e9e4,
        0x6e9b06e97d6e94b6e9186e8e66e8b36e8816e84f6e81d6e7eb6e7ba6e7886e75,
        0x76e7266e6f56e6c46e6936e6636e6326e6026e5d26e5a26e5726e5436e5136e4,
        0xe46e4b56e4866e4576e4286e3f96e3cb6e39c6e36e6e3406e3126e2e46e2b66e,
        0x2896e25b6e22e6e2016e1d46e1a76e17a6e14d6e1216e0f46e0c86e09c6e0706,
        0xe0446e0186dfed6dfc16df966df6b6df3f6df146deea6debf6de946de6a6de3f,
        0x6de156ddeb6ddc16dd976dd6d6dd446dd1a6dcf16dcc76dc9e6dc756dc4c6dc2,
        0x36dbfa6dbd26dba96db816db596db316db086dae16dab96da916da696da426da,
        0x1b6d9f36d9cc6d9a56d97e6d9576d9316d90a6d8e36d8bd6d8976d8716d84a6d,
        0x8246d7ff6d7d96d7b36d78e6d7686d7436d71e6d6f86d6d36d6ae6d68a6d6656,
        0xd6406d61c6d5f76d5d36d5af6d58a6d5666d5426d51f6d4fb6d4d76d4b46d490,
        0x6d46d6d4496d4266d4036d3e06d3bd6d39b6d3786d3556d3336d3106d2ee6d2c,
        0xc6d2aa6d2886d2666d2446d2226d2006d1df6d1bd6d19c6d17a6d1596d1386d1,
        0x176d0f66d0d56d0b46d0946d0736d0526d0326d0126cff16cfd16cfb16cf916c,
        0xf716cf516cf326cf126cef26ced36ceb36ce946ce756ce566ce376ce186cdf96,
        0xcdda6cdbb6cd9c6cd7e6cd5f6cd416cd236cd046cce66ccc86ccaa6cc8c6cc6e,
        0x6cc506cc336cc156cbf86cbda6cbbd6cb9f6cb826cb656cb486cb2b6cb0e6caf,
        0x16cad46cab86ca9b6ca7f6ca626ca466ca296ca0d6c9f16c9d56c9b96c99d6c9,
        0x816c9656c94a6c92e6c9126c8f76c8dc6c8c06c8a56c88a6c86f6c8546c8396c,
        0x81e6c8036c7e86c7cd6c7b36c7986c77e6c7636c7496c72f6c7156c6fb6c6e06,
        0xc6c76c6ad6c6936c6796c65f6c6466c62c6c6136c5f96c5e06c5c76c5ad6c594,
        0x6c57b6c5626c5496c5306c5176c4ff6c4e66c4cd6c4b56c49c6c4846c46c6c45,
        0x36c43b6c4236c40b6c3f36c3db6c3c36c3ab6c3946c37c6c3646c34d6c3356c3,
        0x1e6c3076c2ef6c2d86c2c16c2aa6c2936c27c6c2656c24e6c2376c2216c20a6c,
        0x1f36c1dd6c1c66c1b06c19a6c1836c16d6c1576c1416c12b6c1156c0ff6c0e96,
        0xc0d36c0be6c0a86c0926c07d6c0676c0526c03d6c0276c0126bffd6bfe86bfd3,
        0x6bfbe6bfa96bf946bf7f6bf6b6bf566bf416bf2d6bf186bf046beef6bedb6bec,
        0x76beb36be9e6be8a6be766be626be4e6be3b6be276be136bdff6bdec6bdd86bd,
        0xc56bdb16bd9e6bd8b6bd776bd646bd516bd3e6bd2b6bd186bd056bcf26bcdf6b,
        0xccd6bcba6bca76bc956bc826bc706bc5d6bc4b6bc396bc266bc146bc026bbf06,
        0xbbde6bbcc6bbba6bba86bb966bb856bb736bb616bb506bb3e6bb2d6bb1c6bb0a,
        0x6baf96bae86bad76bac56bab46baa36ba926ba816ba716ba606ba4f6ba3e6ba2,
        0xe6ba1d6ba0d6b9fc6b9ec6b9db6b9cb6b9bb6b9ab6b99b6b98b6b97a6b96b6b9,
        0x5b6b94b6b93b6b92b6b91b6b90c6b8fc6b8ed6b8dd6b8ce6b8be6b8af6b8a06b,
        0x8916b8816b8726b8636b8546b8456b8366b8276b8196b80a6b7fb6b7ed6b7de6,
        0xb7d06b7c16b7b36b7a46b7966b7886b7796b76b6b75d6b74f6b7416b7336b725,
        0x6b7176b70a6b6fc6b6ee6b6e16b6d36b6c56b6b86b6ab6b69d6b6906b6836b67,
        0x56b6686b65b6b64e6b6416b6346b6276b61a6b60e6b6016b5f46b5e76b5db6b5,
        0xce6b5c26b5b56b5a96b59d6b5906b5846b5786b56c6b5606b5546b5486b53c6b,
        0x5306b5246b5186b50d6b5016b4f66b4ea6b4de6b4d36b4c86b4bc6b4b16b4a66,
        0xb49b6b48f6b4846b4796b46e6b4636b4586b44e6b4436b4386b42d6b4236b418,
        0x6b40e6b4036b3f96b3ee6b3e46b3da6b3d06b3c56b3bb6b3b16b3a76b39d6b39,
        0x36b38a6b3806b3766b36c6b3636b3596b3506b3466b33d6b3336b32a6b3216b3,
        0x176b30e6b3056b2fc6b2f36b2ea6b2e16b2d86b2cf6b2c76b2be6b2b56b2ad6b,
        0x2a46b29c6b2936b28b6b2826b27a6b2726b26a6b2616b2596b2516b2496b2416,
        0xb2396b2326b22a6b2226b21a6b2136b20b6b2046b1fc6b1f56b1ed6b1e66b1df,
        0x6b1d86b1d16b1c96b1c26b1bb6b1b46b1ae6b1a76b1a06b1996b1936b18c6b18,
        0x56b17f6b1786b1726b16c6b1656b15f6b1596b1536b14d6b1476b1416b13b6b1,
        0x356b12f6b1296b1236b11e6b1186b1136b10d6b1086b1026b0fd6b0f86b0f26b,
        0x0ed6b0e86b0e36b0de6b0d96b0d46b0cf6b0ca6b0c66b0c16b0bc6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06f6b06b6b0676b0646b0616b05d6b05a6b0576b0546b05,
        0x16b04e6b04b6b0486b0456b0426b03f6b03d6b03a6b0376b0356b0326b0306b0,
        0x2e6b02b6b0296b0276b0256b0236b0216b01f6b01d6b01b6b0196b0186b0166b,
        0x0146b0136b0116b0106b00f6b00d6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0026b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74fff74ffc74ff574feb74fde74fcd74fb974fa274f8874f6a74f4974f2674ef,
        0xf74ed574ea874e7874e4674e1074dd874d9e74d6074d2074cde74c9974c5174c,
        0x0874bbc74b6e74b1e74acb74a7774a21749c97496f74914748b774858747f874,
        0x79674733746ce74669746027459a74530744c67445b743ee7438174313742a47,
        0x4235741c474153740e27407073ffd73f8a73f1673ea273e2e73db973d4473cce,
        0x73c5973be373b6d73af673a8073a0a739937391c738a67382f737b873742736c,
        0xb73655735de73568734f27347c73406733907331a732a573230731bb73146730,
        0xd17305d72fe972f7572f0272e8f72e1c72da972d3772cc572c5372be272b7172,
        0xb0072a9072a20729b072941728d272864727f5727887271a726ad72640725d47,
        0x2568724fd7249272427723bd72353722e97228072217721af72147720df72078,
        0x7201171fab71f4571edf71e7a71e1571db171d4d71ce971c8671c2371bc071b5,
        0xe71afd71a9b71a3a719da7197a7191a718bb7185c717fd7179f71741716e3716,
        0x867162a715cd7157171516714ba7145f71405713ab71351712f87129f7124671,
        0x1ed711957113e710e7710907103970fe370f8d70f3770ee270e8d70e3970de47,
        0x0d9070d3d70cea70c9770c4470bf270ba070b4e70afd70aac70a5c70a0b709bb,
        0x7096c7091c708cd7087e70830707e27079470746706f9706ac7065f70613705c,
        0x77057b7052f704e4704997044e70404703ba7037070327702dd702947024c702,
        0x03701bb701737012b700e47009d700567000f6ffc96ff836ff3d6fef86feb26f,
        0xe6d6fe286fde46fd9f6fd5b6fd186fcd46fc916fc4e6fc0b6fbc86fb866fb446,
        0xfb026fac06fa7f6fa3d6f9fc6f9bc6f97b6f93b6f8fb6f8bb6f87b6f83c6f7fd,
        0x6f7be6f77f6f7406f7026f6c46f6866f6486f60b6f5ce6f5906f5546f5176f4d,
        0xb6f49e6f4626f4266f3eb6f3af6f3746f3396f2fe6f2c46f2896f24f6f2156f1,
        0xdb6f1a16f1686f12f6f0f66f0bd6f0846f04b6f0136efdb6efa36ef6b6ef346e,
        0xefc6eec56ee8e6ee576ee206edea6edb36ed7d6ed476ed116ecdb6eca66ec706,
        0xec3b6ec066ebd16eb9d6eb686eb346eb006eacc6ea986ea646ea316e9fd6e9ca,
        0x6e9976e9646e9316e8ff6e8cc6e89a6e8686e8366e8046e7d26e7a16e7706e73,
        0xe6e70d6e6dc6e6ac6e67b6e64b6e61a6e5ea6e5ba6e58a6e55b6e52b6e4fb6e4,
        0xcc6e49d6e46e6e43f6e4106e3e26e3b36e3856e3576e3296e2fb6e2cd6e29f6e,
        0x2726e2446e2176e1ea6e1bd6e1906e1646e1376e10b6e0de6e0b26e0866e05a6,
        0xe02e6e0036dfd76dfac6df806df556df2a6deff6ded46deaa6de7f6de556de2a,
        0x6de006ddd66ddac6dd826dd586dd2f6dd056dcdc6dcb36dc8a6dc616dc386dc0,
        0xf6dbe66dbbe6db956db6d6db456db1d6daf56dacd6daa56da7d6da566da2e6da,
        0x076d9e06d9b96d9926d96b6d9446d91d6d8f76d8d06d8aa6d8846d85d6d8376d,
        0x8126d7ec6d7c66d7a06d77b6d7556d7306d70b6d6e66d6c16d69c6d6776d6526,
        0xd62e6d6096d5e56d5c16d59c6d5786d5546d5306d50d6d4e96d4c56d4a26d47e,
        0x6d45b6d4386d4156d3f26d3cf6d3ac6d3896d3676d3446d3216d2ff6d2dd6d2b,
        0xb6d2996d2776d2556d2336d2116d1ef6d1ce6d1ac6d18b6d16a6d1496d1276d1,
        0x066d0e66d0c56d0a46d0836d0636d0426d0226d0026cfe16cfc16cfa16cf816c,
        0xf616cf416cf226cf026cee36cec36cea46ce846ce656ce466ce276ce086cde96,
        0xcdca6cdac6cd8d6cd6f6cd506cd326cd136ccf56ccd76ccb96cc9b6cc7d6cc5f,
        0x6cc426cc246cc066cbe96cbcb6cbae6cb916cb746cb566cb396cb1c6cb006cae,
        0x36cac66caa96ca8d6ca706ca546ca386ca1b6c9ff6c9e36c9c76c9ab6c98f6c9,
        0x736c9586c93c6c9206c9056c8e96c8ce6c8b36c8976c87c6c8616c8466c82b6c,
        0x8106c7f66c7db6c7c06c7a66c78b6c7716c7566c73c6c7226c7086c6ee6c6d46,
        0xc6ba6c6a06c6866c66c6c6526c6396c61f6c6066c5ed6c5d36c5ba6c5a16c588,
        0x6c56f6c5566c53d6c5246c50b6c4f26c4da6c4c16c4a96c4906c4786c4606c44,
        0x76c42f6c4176c3ff6c3e76c3cf6c3b76c3a06c3886c3706c3596c3416c32a6c3,
        0x126c2fb6c2e46c2cc6c2b56c29e6c2876c2706c2596c2436c22c6c2156c1ff6c,
        0x1e86c1d26c1bb6c1a56c18e6c1786c1626c14c6c1366c1206c10a6c0f46c0de6,
        0xc0c96c0b36c09d6c0886c0726c05d6c0476c0326c01d6c0086bff26bfdd6bfc8,
        0x6bfb36bf9f6bf8a6bf756bf606bf4c6bf376bf226bf0e6befa6bee56bed16beb,
        0xd6bea96be946be806be6c6be586be456be316be1d6be096bdf66bde26bdcf6bd,
        0xbb6bda86bd946bd816bd6e6bd5b6bd476bd346bd216bd0e6bcfc6bce96bcd66b,
        0xcc36bcb16bc9e6bc8b6bc796bc666bc546bc426bc2f6bc1d6bc0b6bbf96bbe76,
        0xbbd56bbc36bbb16bb9f6bb8e6bb7c6bb6a6bb596bb476bb366bb246bb136bb02,
        0x6baf06badf6bace6babd6baac6ba9b6ba8a6ba796ba686ba576ba476ba366ba2,
        0x56ba156ba046b9f46b9e46b9d36b9c36b9b36b9a36b9936b9836b9736b9636b9,
        0x536b9436b9336b9236b9146b9046b8f46b8e56b8d56b8c66b8b76b8a76b8986b,
        0x8896b87a6b86b6b85c6b84d6b83e6b82f6b8206b8116b8036b7f46b7e56b7d76,
        0xb7c86b7ba6b7ab6b79d6b78f6b7816b7726b7646b7566b7486b73a6b72c6b71e,
        0x6b7116b7036b6f56b6e76b6da6b6cc6b6bf6b6b16b6a46b6976b6896b67c6b66,
        0xf6b6626b6556b6486b63b6b62e6b6216b6146b6076b5fa6b5ee6b5e16b5d56b5,
        0xc86b5bc6b5af6b5a36b5976b58a6b57e6b5726b5666b55a6b54e6b5426b5366b,
        0x52a6b51e6b5136b5076b4fb6b4f06b4e46b4d96b4cd6b4c26b4b76b4ab6b4a06,
        0xb4956b48a6b47f6b4746b4696b45e6b4536b4486b43d6b4336b4286b41d6b413,
        0x6b4086b3fe6b3f46b3e96b3df6b3d56b3cb6b3c06b3b66b3ac6b3a26b3986b38,
        0xe6b3856b37b6b3716b3676b35e6b3546b34b6b3416b3386b32f6b3256b31c6b3,
        0x136b30a6b3016b2f76b2ee6b2e56b2dd6b2d46b2cb6b2c26b2ba6b2b16b2a86b,
        0x2a06b2976b28f6b2866b27e6b2766b26e6b2656b25d6b2556b24d6b2456b23d6,
        0xb2366b22e6b2266b21e6b2176b20f6b2076b2006b1f96b1f16b1ea6b1e36b1db,
        0x6b1d46b1cd6b1c66b1bf6b1b86b1b16b1aa6b1a36b19d6b1966b18f6b1896b18,
        0x26b17c6b1756b16f6b1686b1626b15c6b1566b1506b14a6b1446b13e6b1386b1,
        0x326b12c6b1266b1216b11b6b1156b1106b10a6b1056b1006b0fa6b0f56b0f06b,
        0x0eb6b0e56b0e06b0db6b0d66b0d26b0cd6b0c86b0c36b0bf6b0ba6b0b56b0b16,
        0xb0ac6b0a86b0a46b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f6b07b,
        0x6b0786b0746b0706b06d6b0696b0666b0626b05f6b05c6b0596b0556b0526b04,
        0xf6b04c6b0496b0466b0446b0416b03e6b03b6b0396b0366b0346b0316b02f6b0,
        0x2d6b02a6b0286b0266b0246b0226b0206b01e6b01c6b01a6b0196b0176b0156b,
        0x0146b0126b0116b00f6b00e6b00d6b00c6b00a6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 180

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
        checkHeight grid (reachTick 140 180) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 180 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 140 180 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 140 180 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 180 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 180 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P180
