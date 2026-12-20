import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f2797c7797817971f796a37961079563794a2793cc792e3791e9790e,
        0x178fcb78ea878d7b78c4578b08789c57887c7872e785de7848d78339781e4780,
        0x8f77f3b77de777c9477b43779f4778a77775d77614774d07738d7724e7711276,
        0xfd976ea476d7176c4276b16769ee768c9767a7766887656e76455763417622f7,
        0x61217601675f0e75e0975d0775c0875b0b75a127591c7582875737756497555e,
        0x754747538e752aa751c9750ea7500d74f3374e5b74d8574cb174be074b1174a4,
        0x474979748b0747e974724746617459f744e07442274367742ad741f57413e740,
        0x8973fd673f2573e7573dc673d1973c6e73bc473b1c73a75739d07392c7388973,
        0x7e873748736a97360c73570734d57343b733a37330c73276731e17314d730bb7,
        0x302972f9972f0a72e7c72def72d6372cd872c4e72bc572b3d72ab672a30729aa,
        0x72926728a3728217279f7271f7269f72620725a272525724a97242d723b27233,
        0x9722bf72247721d072159720e37206d71ff971f8571f1271ea071e2e71dbd71d,
        0x4d71cdd71c6e71c0071b9271b2571ab971a4d719e2719777190d718a47183b71,
        0x7d37176c717057169f71639715d47156f7150b714a771444713e2713807131f7,
        0x12be7125d711fd7119e7113f710e1710837102570fc870f6c70f1070eb470e59,
        0x70dff70da570d4b70cf270c9970c4170be970b9170b3a70ae370a8d70a37709e,
        0x27098d70938708e4708907083d707ea7079770745706f3706a170650705ff705,
        0xaf7055f7050f704c07047170422703d47038670338702eb7029e702527020570,
        0x1ba7016e70123700d87008d700436fff96ffaf6ff666ff1d6fed46fe8c6fe446,
        0xfdfc6fdb46fd6d6fd266fcdf6fc996fc536fc0d6fbc86fb826fb3d6faf96fab4,
        0x6fa706fa2c6f9e96f9a56f9626f91f6f8dd6f89b6f8596f8176f7d56f7946f75,
        0x36f7126f6d26f6926f6526f6126f5d26f5936f5546f5156f4d66f4986f45a6f4,
        0x1c6f3de6f3a16f3646f3276f2ea6f2ae6f2716f2356f1f96f1be6f1826f1476f,
        0x10c6f0d16f0966f05c6f0226efe86efae6ef756ef3b6ef026eec96ee906ee586,
        0xee1f6ede76edaf6ed776ed406ed086ecd16ec9a6ec636ec2d6ebf66ebc06eb8a,
        0x6eb546eb1e6eae96eab36ea7e6ea496ea146e9e06e9ab6e9776e9436e90f6e8d,
        0xb6e8a76e8746e8416e80d6e7db6e7a86e7756e7436e7106e6de6e6ac6e67b6e6,
        0x496e6176e5e66e5b56e5846e5536e5226e4f26e4c16e4916e4616e4316e4016e,
        0x3d26e3a26e3736e3446e3156e2e66e2b76e2896e25a6e22c6e1fe6e1d06e1a26,
        0xe1746e1466e1196e0ec6e0bf6e0916e0656e0386e00b6dfdf6dfb26df866df5a,
        0x6df2e6df026ded76deab6de806de546de296ddfe6ddd36dda86dd7e6dd536dd2,
        0x96dcff6dcd46dcaa6dc806dc576dc2d6dc046dbda6dbb16db886db5f6db366db,
        0x0d6dae46dabc6da936da6b6da436da1b6d9f36d9cb6d9a36d97b6d9546d92c6d,
        0x9056d8de6d8b76d8906d8696d8426d81c6d7f56d7cf6d7a96d7836d75c6d7366,
        0xd7116d6eb6d6c56d6a06d67a6d6556d6306d60b6d5e66d5c16d59c6d5776d553,
        0x6d52e6d50a6d4e66d4c16d49d6d4796d4566d4326d40e6d3eb6d3c76d3a46d38,
        0x16d35d6d33a6d3176d2f46d2d26d2af6d28c6d26a6d2486d2256d2036d1e16d1,
        0xbf6d19d6d17b6d1596d1386d1166d0f56d0d46d0b26d0916d0706d04f6d02e6d,
        0x00d6cfed6cfcc6cfab6cf8b6cf6b6cf4a6cf2a6cf0a6ceea6ceca6ceaa6ce8b6,
        0xce6b6ce4b6ce2c6ce0d6cded6cdce6cdaf6cd906cd716cd526cd336cd146ccf6,
        0x6ccd76ccb96cc9a6cc7c6cc5e6cc406cc226cc046cbe66cbc86cbaa6cb8d6cb6,
        0xf6cb526cb346cb176cafa6cadd6cac06caa36ca866ca696ca4c6ca2f6ca136c9,
        0xf66c9da6c9bd6c9a16c9856c9696c94d6c9316c9156c8f96c8dd6c8c26c8a66c,
        0x88a6c86f6c8546c8386c81d6c8026c7e76c7cc6c7b16c7966c77b6c7616c7466,
        0xc72b6c7116c6f76c6dc6c6c26c6a86c68e6c6746c65a6c6406c6266c60c6c5f2,
        0x6c5d96c5bf6c5a66c58c6c5736c55a6c5416c5276c50e6c4f56c4dc6c4c46c4a,
        0xb6c4926c4796c4616c4486c4306c4186c3ff6c3e76c3cf6c3b76c39f6c3876c3,
        0x6f6c3576c33f6c3286c3106c2f86c2e16c2c96c2b26c29b6c2846c26c6c2556c,
        0x23e6c2276c2106c1f96c1e36c1cc6c1b56c19f6c1886c1726c15b6c1456c12f6,
        0xc1196c1026c0ec6c0d66c0c06c0ab6c0956c07f6c0696c0546c03e6c0296c013,
        0x6bffe6bfe96bfd36bfbe6bfa96bf946bf7f6bf6a6bf556bf406bf2b6bf176bf0,
        0x26beee6bed96bec56beb06be9c6be886be736be5f6be4b6be376be236be0f6bd,
        0xfb6bde86bdd46bdc06bdad6bd996bd856bd726bd5f6bd4b6bd386bd256bd126b,
        0xcff6bcec6bcd96bcc66bcb36bca06bc8d6bc7b6bc686bc566bc436bc316bc1e6,
        0xbc0c6bbfa6bbe76bbd56bbc36bbb16bb9f6bb8d6bb7b6bb6a6bb586bb466bb35,
        0x6bb236bb116bb006baef6badd6bacc6babb6baaa6ba986ba876ba766ba656ba5,
        0x46ba446ba336ba226ba116ba016b9f06b9e06b9cf6b9bf6b9ae6b99e6b98e6b9,
        0x7e6b96e6b95e6b94e6b93e6b92e6b91e6b90e6b8fe6b8ef6b8df6b8cf6b8c06b,
        0x8b06b8a16b8926b8826b8736b8646b8556b8466b8376b8286b8196b80a6b7fb6,
        0xb7ec6b7de6b7cf6b7c06b7b26b7a36b7956b7876b7786b76a6b75c6b74e6b73f,
        0x6b7316b7236b7156b7086b6fa6b6ec6b6de6b6d16b6c36b6b56b6a86b69a6b68,
        0xd6b6806b6726b6656b6586b64b6b63e6b6306b6236b6176b60a6b5fd6b5f06b5,
        0xe36b5d76b5ca6b5bd6b5b16b5a46b5986b58c6b57f6b5736b5676b55b6b54f6b,
        0x5436b5376b52b6b51f6b5136b5076b4fc6b4f06b4e46b4d96b4cd6b4c26b4b66,
        0xb4ab6b4a06b4946b4896b47e6b4736b4686b45d6b4526b4476b43c6b4316b427,
        0x6b41c6b4116b4076b3fc6b3f26b3e76b3dd6b3d36b3c96b3be6b3b46b3aa6b3a,
        0x06b3966b38c6b3826b3786b36f6b3656b35b6b3526b3486b33e6b3356b32c6b3,
        0x226b3196b3106b3066b2fd6b2f46b2eb6b2e26b2d96b2d06b2c76b2bf6b2b66b,
        0x2ad6b2a56b29c6b2936b28b6b2836b27a6b2726b26a6b2616b2596b2516b2496,
        0xb2416b2396b2316b2296b2226b21a6b2126b20b6b2036b1fc6b1f46b1ed6b1e5,
        0x6b1de6b1d76b1d06b1c86b1c16b1ba6b1b36b1ac6b1a66b19f6b1986b1916b18,
        0xb6b1846b17d6b1776b1706b16a6b1646b15d6b1576b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1276b1226b11c6b1166b1116b10b6b1066b1006b0fb6b0f66b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c36b0bf6b0ba6b0b66,
        0xb0b16b0ac6b0a86b0a46b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797f9797dc797a47974f796e079659795b979502794367935779265791647905,
        0x578f3878e1078cde78ba578a657891f787d47868578534783e17828d7813877f,
        0xe377e8f77d3c77bea77a9a7794c77800776b7775717742d772ec771af7707476,
        0xf3d76e0976cd876bab76a817695a7683776717765fa764e0763ca762b7761a77,
        0x609a75f9175e8a75d8775c8675b8975a8e75996758a1757af756bf755d3754e8,
        0x754017531b75239751587507b74f9f74ec674def74d1b74c4874b7874aaa749d,
        0xe749147484c74786746c2745ff7453f74481743c4743097425074199740e3740,
        0x2f73f7d73ecc73e1d73d6f73cc373c1973b7073ac873a227397d738da7383873,
        0x797736f87365a735bd7352273488733ef73357732c07322b7319773104730727,
        0x2fe172f5172ec372e3572da872d1d72c9272c0972b8072af972a72729ed72968,
        0x728e472862727e07275f726df7265f725e172563724e77246b723f072375722f,
        0xc722837220b721947211e720a87203371fbf71f4b71ed971e6771df571d8571d,
        0x1571ca571c3771bc971b5b71aef71a8371a17719ac71942718d9718707180771,
        0x7a071738716d27166c71606715a17153d714d97147671413713b17134f712ee7,
        0x128d7122d711ce7116e71110710b27105470ff770f9a70f3e70ee270e8770e2c,
        0x70dd270d7870d1e70cc570c6d70c1470bbd70b6570b0f70ab870a6270a0c709b,
        0x7709627090e708ba7086670813707c07076e7071c706ca7067970628705d7705,
        0x8770537704e77049870449703fb703ad7035f70312702c5702787022b701df70,
        0x19470148700fd700b2700687001e6ffd46ff8a6ff416fef86feb06fe686fe206,
        0xfdd86fd906fd496fd036fcbc6fc766fc306fbea6fba56fb606fb1b6fad66fa92,
        0x6fa4e6fa0a6f9c76f9846f9416f8fe6f8bc6f87a6f8386f7f66f7b56f7746f73,
        0x36f6f26f6b26f6726f6326f5f26f5b36f5736f5346f4f66f4b76f4796f43b6f3,
        0xfd6f3c06f3826f3456f3086f2cc6f28f6f2536f2176f1db6f1a06f1646f1296f,
        0x0ee6f0b46f0796f03f6f0056efcb6ef916ef586ef1f6eee56eead6ee746ee3b6,
        0xee036edcb6ed936ed5c6ed246eced6ecb66ec7f6ec486ec116ebdb6eba56eb6f,
        0x6eb396eb036eace6ea996ea646ea2f6e9fa6e9c56e9916e95d6e9296e8f56e8c,
        0x16e88e6e85a6e8276e7f46e7c16e78e6e75c6e72a6e6f76e6c56e6936e6626e6,
        0x306e5ff6e5cd6e59c6e56b6e53b6e50a6e4da6e4a96e4796e4496e4196e3ea6e,
        0x3ba6e38b6e35b6e32c6e2fd6e2cf6e2a06e2716e2436e2156e1e76e1b96e18b6,
        0xe15d6e1306e1026e0d56e0a86e07b6e04e6e0216dff56dfc86df9c6df706df44,
        0x6df186deec6dec16de956de6a6de3f6de146dde96ddbe6dd936dd686dd3e6dd1,
        0x46dce96dcbf6dc956dc6c6dc426dc186dbef6dbc56db9c6db736db4a6db216da,
        0xf96dad06daa76da7f6da576da2f6da076d9df6d9b76d98f6d9686d9406d9196d,
        0x8f26d8ca6d8a36d87d6d8566d82f6d8096d7e26d7bc6d7966d76f6d7496d7246,
        0xd6fe6d6d86d6b26d68d6d6686d6426d61d6d5f86d5d36d5ae6d58a6d5656d541,
        0x6d51c6d4f86d4d46d4af6d48b6d4686d4446d4206d3fc6d3d96d3b56d3926d36,
        0xf6d34c6d3296d3066d2e36d2c06d29e6d27b6d2596d2366d2146d1f26d1d06d1,
        0xae6d18c6d16a6d1496d1276d1066d0e46d0c36d0a26d0816d05f6d03f6d01e6c,
        0xffd6cfdc6cfbc6cf9b6cf7b6cf5a6cf3a6cf1a6cefa6ceda6ceba6ce9a6ce7b6,
        0xce5b6ce3c6ce1c6cdfd6cdde6cdbe6cd9f6cd806cd616cd436cd246cd056cce7,
        0x6ccc86ccaa6cc8b6cc6d6cc4f6cc316cc136cbf56cbd76cbb96cb9c6cb7e6cb6,
        0x06cb436cb266cb086caeb6cace6cab16ca946ca776ca5a6ca3e6ca216ca056c9,
        0xe86c9cc6c9af6c9936c9776c95b6c93f6c9236c9076c8eb6c8cf6c8b46c8986c,
        0x87d6c8616c8466c82b6c8106c7f46c7d96c7be6c7a46c7896c76e6c7536c7396,
        0xc71e6c7046c6e96c6cf6c6b56c69b6c6816c6676c64d6c6336c6196c5ff6c5e6,
        0x6c5cc6c5b26c5996c5806c5666c54d6c5346c51b6c5026c4e96c4d06c4b76c49,
        0xe6c4866c46d6c4556c43c6c4246c40b6c3f36c3db6c3c36c3ab6c3936c37b6c3,
        0x636c34b6c3336c31c6c3046c2ed6c2d56c2be6c2a66c28f6c2786c2616c24a6c,
        0x2336c21c6c2056c1ee6c1d76c1c16c1aa6c1946c17d6c1676c1506c13a6c1246,
        0xc10e6c0f76c0e16c0cb6c0b66c0a06c08a6c0746c05f6c0496c0336c01e6c008,
        0x6bff36bfde6bfc96bfb36bf9e6bf896bf746bf5f6bf4b6bf366bf216bf0c6bef,
        0x86bee36becf6beba6bea66be926be7d6be696be556be416be2d6be196be056bd,
        0xf16bdde6bdca6bdb66bda36bd8f6bd7c6bd686bd556bd426bd2f6bd1b6bd086b,
        0xcf56bce26bccf6bcbc6bcaa6bc976bc846bc716bc5f6bc4c6bc3a6bc276bc156,
        0xbc036bbf16bbde6bbcc6bbba6bba86bb966bb846bb736bb616bb4f6bb3d6bb2c,
        0x6bb1a6bb096baf76bae66bad56bac36bab26baa16ba906ba7f6ba6e6ba5d6ba4,
        0xc6ba3b6ba2a6ba1a6ba096b9f86b9e86b9d76b9c76b9b76b9a66b9966b9866b9,
        0x766b9666b9566b9466b9366b9266b9166b9066b8f66b8e76b8d76b8c86b8b86b,
        0x8a96b8996b88a6b87b6b86c6b85c6b84d6b83e6b82f6b8206b8116b8036b7f46,
        0xb7e56b7d66b7c86b7b96b7ab6b79c6b78e6b77f6b7716b7636b7556b7476b738,
        0x6b72a6b71c6b70f6b7016b6f36b6e56b6d76b6ca6b6bc6b6af6b6a16b6946b68,
        0x66b6796b66c6b65e6b6516b6446b6376b62a6b61d6b6106b6036b5f66b5ea6b5,
        0xdd6b5d06b5c46b5b76b5ab6b59e6b5926b5866b5796b56d6b5616b5556b5496b,
        0x53d6b5316b5256b5196b50d6b5016b4f66b4ea6b4de6b4d36b4c76b4bc6b4b16,
        0xb4a56b49a6b48f6b4846b4786b46d6b4626b4576b44c6b4426b4376b42c6b421,
        0x6b4176b40c6b4026b3f76b3ed6b3e26b3d86b3ce6b3c36b3b96b3af6b3a56b39,
        0xb6b3916b3876b37d6b3736b36a6b3606b3566b34d6b3436b33a6b3306b3276b3,
        0x1e6b3146b30b6b3026b2f96b2f06b2e76b2de6b2d56b2cc6b2c36b2ba6b2b26b,
        0x2a96b2a06b2986b28f6b2876b27e6b2766b26e6b2666b25d6b2556b24d6b2456,
        0xb23d6b2356b22d6b2266b21e6b2166b20e6b2076b1ff6b1f86b1f06b1e96b1e2,
        0x6b1da6b1d36b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19b6b1956b18e6b18,
        0x76b1816b17a6b1746b16d6b1676b1616b15a6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1246b11f6b1196b1136b10e6b1086b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e36b0de6b0d96b0d46b0cf6b0cb6b0c66b0c16b0bc6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0756b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b0396b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 198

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
        checkHeight grid (reachTick 140 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 198 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 198 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 198 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 198 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 198 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 198 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P198
