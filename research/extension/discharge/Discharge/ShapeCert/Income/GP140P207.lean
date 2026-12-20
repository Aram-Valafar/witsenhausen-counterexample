import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbd37bb4f7ba787b9547b7ec7b64f7b47a7b2827b06b7ae3b7abfa7a9b,
        0x27a7637a5117a2bf7a07479e2d79bef799b87978a795667934e7913f78f3a78d,
        0x3f78b507896a7878f785bd783f4782367808177ed477d3177b9477a017787677,
        0x6f27757577400772917712976fc876e6d76d1876bc976a807693c767fd766c47,
        0x6590764607633676210760ee75fd175eb875da375c9375b8675a7d7597775876,
        0x757777567c75585754907539f752b1751c6750dd74ff874f1574e3574d5874c7,
        0xd74ba574ad0749fc7492b7485d74791746c7745ff7453974475743b4742f4742,
        0x367417b740c17400973f5373e9e73deb73d3a73c8b73bdd73b3173a87739de73,
        0x93673891737ec73749736a87360773569734cb7342f73394732fb73263731cc7,
        0x3136730a17300e72f7c72eeb72e5b72dcc72d3e72cb272c2672b9c72b1272a8a,
        0x72a037297c728f772872727ef7276c726ea7266a725ea7256b724ed7246f723f,
        0x372377722fd722837220a721917211a720a37202d71fb871f4371ed071e5d71d,
        0xea71d7971d0871c9871c2871bb971b4b71ade71a7171a05719997192e718c471,
        0x85b717f17178971721716ba71653715ed7158871523714bf7145b713f8713957,
        0x1333712d1712707120f711af71150710f1710927103470fd770f7970f1d70ec1,
        0x70e6570e0a70daf70d5570cfb70ca270c4970bf070b9870b4170aea70a9370a3,
        0xd709e7709917093c708e8708937083f707ec7079970746706f4706a270651705,
        0xff705af7055e7050e704bf7046f70420703d27038370336702e87029b7024e70,
        0x201701b5701697011e700d3700887003d6fff36ffa96ff5f6ff166fecd6fe846,
        0xfe3c6fdf46fdac6fd656fd1e6fcd76fc906fc4a6fc046fbbe6fb796fb346faef,
        0x6faaa6fa666fa226f9de6f99a6f9576f9146f8d26f88f6f84d6f80b6f7c96f78,
        0x86f7476f7066f6c56f6856f6456f6056f5c56f5866f5466f5076f4c96f48a6f4,
        0x4c6f40e6f3d06f3936f3556f3186f2db6f29f6f2626f2266f1ea6f1ae6f1736f,
        0x1376f0fc6f0c16f0876f04c6f0126efd86ef9e6ef646ef2b6eef26eeb96ee806,
        0xee476ee0f6edd66ed9e6ed676ed2f6ecf76ecc06ec896ec526ec1b6ebe56ebaf,
        0x6eb786eb426eb0d6ead76eaa26ea6c6ea376ea026e9ce6e9996e9656e9316e8f,
        0xd6e8c96e8956e8626e82e6e7fb6e7c86e7956e7636e7306e6fe6e6cc6e69a6e6,
        0x686e6366e6056e5d36e5a26e5716e5406e50f6e4df6e4ae6e47e6e44e6e41e6e,
        0x3ee6e3bf6e38f6e3606e3316e3016e2d36e2a46e2756e2476e2186e1ea6e1bc6,
        0xe18e6e1616e1336e1056e0d86e0ab6e07e6e0516e0246dff86dfcb6df9f6df72,
        0x6df466df1a6deee6dec36de976de6c6de406de156ddea6ddbf6dd956dd6a6dd3,
        0xf6dd156dceb6dcc16dc966dc6d6dc436dc196dbf06dbc66db9d6db746db4b6db,
        0x226daf96dad06daa86da7f6da576da2f6da076d9df6d9b76d98f6d9676d9406d,
        0x9186d8f16d8ca6d8a36d87c6d8556d82e6d8086d7e16d7bb6d7956d76f6d7486,
        0xd7236d6fd6d6d76d6b16d68c6d6666d6416d61c6d5f76d5d26d5ad6d5886d563,
        0x6d53f6d51a6d4f66d4d26d4ae6d48a6d4666d4426d41e6d3fa6d3d76d3b36d39,
        0x06d36d6d34a6d3276d3046d2e16d2be6d29b6d2796d2566d2346d2126d1ef6d1,
        0xcd6d1ab6d1896d1686d1466d1246d1036d0e16d0c06d09f6d07e6d05d6d03c6d,
        0x01b6cffa6cfd96cfb96cf986cf786cf576cf376cf176cef76ced76ceb76ce976,
        0xce776ce586ce386ce196cdf96cdda6cdbb6cd9c6cd7d6cd5e6cd3f6cd206cd01,
        0x6cce36ccc46cca66cc876cc696cc4b6cc2d6cc0f6cbf16cbd36cbb56cb986cb7,
        0xa6cb5c6cb3f6cb226cb046cae76caca6caad6ca906ca736ca566ca3a6ca1d6ca,
        0x006c9e46c9c76c9ab6c98f6c9736c9566c93a6c91e6c9036c8e76c8cb6c8af6c,
        0x8946c8786c85d6c8426c8266c80b6c7f06c7d56c7ba6c79f6c7846c7696c74f6,
        0xc7346c71a6c6ff6c6e56c6ca6c6b06c6966c67c6c6626c6486c62e6c6146c5fa,
        0x6c5e16c5c76c5ae6c5946c57b6c5626c5486c52f6c5166c4fd6c4e46c4cb6c4b,
        0x26c4996c4816c4686c4506c4376c41f6c4066c3ee6c3d66c3be6c3a66c38e6c3,
        0x766c35e6c3466c32e6c3176c2ff6c2e86c2d06c2b96c2a16c28a6c2736c25c6c,
        0x2456c22e6c2176c2006c1e96c1d26c1bc6c1a56c18e6c1786c1616c14b6c1356,
        0xc11f6c1086c0f26c0dc6c0c66c0b06c09a6c0856c06f6c0596c0446c02e6c019,
        0x6c0036bfee6bfd96bfc36bfae6bf996bf846bf6f6bf5a6bf456bf316bf1c6bf0,
        0x76bef36bede6beca6beb56bea16be8c6be786be646be506be3c6be286be146be,
        0x006bdec6bdd86bdc56bdb16bd9d6bd8a6bd776bd636bd506bd3c6bd296bd166b,
        0xd036bcf06bcdd6bcca6bcb76bca46bc926bc7f6bc6c6bc5a6bc476bc356bc226,
        0xbc106bbfe6bbeb6bbd96bbc76bbb56bba36bb916bb7f6bb6d6bb5c6bb4a6bb38,
        0x6bb276bb156bb046baf26bae16bacf6babe6baad6ba9c6ba8b6ba7a6ba696ba5,
        0x86ba476ba366ba256ba156ba046b9f36b9e36b9d26b9c26b9b26b9a16b9916b9,
        0x816b9716b9616b9516b9416b9316b9216b9116b9016b8f16b8e26b8d26b8c36b,
        0x8b36b8a46b8946b8856b8766b8676b8576b8486b8396b82a6b81b6b80c6b7fe6,
        0xb7ef6b7e06b7d16b7c36b7b46b7a66b7976b7896b77b6b76c6b75e6b7506b742,
        0x6b7346b7266b7186b70a6b6fc6b6ee6b6e06b6d36b6c56b6b76b6aa6b69c6b68,
        0xf6b6826b6746b6676b65a6b64d6b63f6b6326b6256b6186b60b6b5ff6b5f26b5,
        0xe56b5d86b5cc6b5bf6b5b36b5a66b59a6b58d6b5816b5756b5696b55c6b5506b,
        0x5446b5386b52c6b5206b5156b5096b4fd6b4f16b4e66b4da6b4cf6b4c36b4b86,
        0xb4ac6b4a16b4966b48a6b47f6b4746b4696b45e6b4536b4486b43d6b4336b428,
        0x6b41d6b4136b4086b3fd6b3f36b3e96b3de6b3d46b3ca6b3bf6b3b56b3ab6b3a,
        0x16b3976b38d6b3836b3796b3706b3666b35c6b3526b3496b33f6b3366b32c6b3,
        0x236b31a6b3106b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2bf6b2b76b,
        0x2ae6b2a56b29d6b2946b28c6b2836b27b6b2736b26a6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21b6b2136b20b6b2046b1fc6b1f56b1ed6b1e6,
        0x6b1df6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1926b18,
        0xb6b1846b17e6b1776b1716b16a6b1646b15e6b1586b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1286b1226b11c6b1176b1116b10b6b1066b1006b0fb6b0f66b,
        0x0f16b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b0a06b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06d6b0696b0666b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03e6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbea7bb917bae37b9e57b89e7b71b7b5617b37a7b1727af4e7ad157aad17a88,
        0x57a6357a3e37a19479f4b79d0979acf7989c7967479456792427903878e3978c,
        0x4478a5a78879786a2784d5783127815977fa877e0077c6077ac877939777b277,
        0x631774b977346771db7707776f1976dc176c6f76b23769dc7689b7675f766287,
        0x64f7763ca762a27617e7605f75f4475e2d75d1a75c0b75b00759f9758f6757f5,
        0x756f9756007550a75417753277523a751517506a74f8674ea574dc674cea74c1,
        0x174b3a74a6574993748c4747f67472b746627459b744d7744147435374295741,
        0xd87411d7406473fad73ef873e4473d9273ce273c3473b8773adc73a327398a73,
        0x8e37383e7379a736f873657735b87351a7347d733e173347732af73217731817,
        0x30eb7305772fc572f3372ea372e1372d8572cf872c6c72be172b5772ace72a46,
        0x729bf72939728b472830727ad7272b726aa72629725aa7252b724ae72431723b,
        0x57233a722bf72246721cd72155720de7206871ff271f7d71f0971e9671e2371d,
        0xb171d4071cd071c6071bf171b8271b1471aa771a3b719cf71964718f97188f71,
        0x826717bd71755716ee7168771620715ba71555714f17148d71429713c6713647,
        0x1302712a071240711df7117f71120710c1710637100570fa870f4b70eef70e93,
        0x70e3770ddc70d8270d2870cce70c7570c1d70bc470b6d70b1570abe70a6870a1,
        0x2709bc7096770912708bd7086970816707c2707707071d706cb7067970628705,
        0xd77058670536704e67049770448703f9703aa7035c7030f702c1702747022870,
        0x1db7018f70143700f8700ad70062700186ffce6ff846ff3b6fef26fea96fe606,
        0xfe186fdd06fd886fd416fcfa6fcb36fc6d6fc276fbe16fb9b6fb566fb116facc,
        0x6fa886fa446fa006f9bc6f9796f9366f8f36f8b06f86e6f82c6f7ea6f7a96f76,
        0x76f7266f6e56f6a56f6656f6256f5e56f5a56f5666f5276f4e86f4a96f46b6f4,
        0x2d6f3ef6f3b16f3746f3376f2fa6f2bd6f2806f2446f2086f1cc6f1916f1556f,
        0x11a6f0df6f0a46f0696f02f6eff56efbb6ef816ef486ef0e6eed56ee9c6ee636,
        0xee2b6edf36edba6ed826ed4b6ed136ecdc6eca56ec6e6ec376ec006ebca6eb93,
        0x6eb5d6eb276eaf26eabc6ea876ea526ea1d6e9e86e9b36e97f6e94b6e9176e8e,
        0x36e8af6e87b6e8486e8156e7e26e7af6e77c6e7496e7176e6e56e6b36e6816e6,
        0x4f6e61d6e5ec6e5bb6e5896e5596e5286e4f76e4c76e4966e4666e4366e4066e,
        0x3d66e3a76e3776e3486e3196e2ea6e2bb6e28c6e25e6e2306e2016e1d36e1a56,
        0xe1776e14a6e11c6e0ef6e0c16e0946e0676e03b6e00e6dfe16dfb56df886df5c,
        0x6df306df046ded96dead6de816de566de2b6de006ddd56ddaa6dd7f6dd556dd2,
        0xa6dd006dcd66dcab6dc816dc586dc2e6dc046dbdb6dbb26db886db5f6db366db,
        0x0d6dae56dabc6da936da6b6da436da1b6d9f36d9cb6d9a36d97b6d9546d92c6d,
        0x9056d8de6d8b76d88f6d8696d8426d81b6d7f56d7ce6d7a86d7826d75b6d7356,
        0xd7106d6ea6d6c46d69f6d6796d6546d62e6d6096d5e46d5bf6d59b6d5766d551,
        0x6d52d6d5086d4e46d4c06d49c6d4786d4546d4306d40c6d3e96d3c56d3a26d37,
        0xe6d35b6d3386d3156d2f26d2cf6d2ad6d28a6d2676d2456d2236d2016d1de6d1,
        0xbc6d19a6d1796d1576d1356d1146d0f26d0d16d0af6d08e6d06d6d04c6d02b6d,
        0x00a6cfea6cfc96cfa86cf886cf676cf476cf276cf076cee76cec76cea76ce876,
        0xce686ce486ce286ce096cdea6cdca6cdab6cd8c6cd6d6cd4e6cd2f6cd116ccf2,
        0x6ccd46ccb56cc976cc786cc5a6cc3c6cc1e6cc006cbe26cbc46cba66cb896cb6,
        0xb6cb4e6cb306cb136caf66cad96cabb6ca9e6ca816ca656ca486ca2b6ca0f6c9,
        0xf26c9d66c9b96c99d6c9816c9646c9486c92c6c9106c8f56c8d96c8bd6c8a26c,
        0x8866c86b6c84f6c8346c8196c7fd6c7e26c7c76c7ac6c7926c7776c75c6c7416,
        0xc7276c70c6c6f26c6d86c6bd6c6a36c6896c66f6c6556c63b6c6216c6076c5ee,
        0x6c5d46c5ba6c5a16c5886c56e6c5556c53c6c5236c5096c4f06c4d86c4bf6c4a,
        0x66c48d6c4746c45c6c4436c42b6c4136c3fa6c3e26c3ca6c3b26c39a6c3826c3,
        0x6a6c3526c33a6c3226c30b6c2f36c2dc6c2c46c2ad6c2966c27e6c2676c2506c,
        0x2396c2226c20b6c1f46c1de6c1c76c1b06c19a6c1836c16d6c1566c1406c12a6,
        0xc1136c0fd6c0e76c0d16c0bb6c0a56c0906c07a6c0646c04e6c0396c0236c00e,
        0x6bff96bfe36bfce6bfb96bfa46bf8f6bf7a6bf656bf506bf3b6bf266bf116bef,
        0xd6bee86bed46bebf6beab6be976be826be6e6be5a6be466be326be1e6be0a6bd,
        0xf66bde26bdcf6bdbb6bda76bd946bd806bd6d6bd596bd466bd336bd206bd0d6b,
        0xcf96bce66bcd36bcc16bcae6bc9b6bc886bc766bc636bc506bc3e6bc2b6bc196,
        0xbc076bbf46bbe26bbd06bbbe6bbac6bb9a6bb886bb766bb646bb536bb416bb2f,
        0x6bb1e6bb0c6bafb6bae96bad86bac76bab66baa46ba936ba826ba716ba606ba4,
        0xf6ba3e6ba2e6ba1d6ba0c6b9fc6b9eb6b9db6b9ca6b9ba6b9a96b9996b9896b9,
        0x796b9696b9596b9496b9396b9296b9196b9096b8f96b8ea6b8da6b8ca6b8bb6b,
        0x8ab6b89c6b88d6b87d6b86e6b85f6b8506b8416b8326b8236b8146b8056b7f66,
        0xb7e76b7d96b7ca6b7bc6b7ad6b79f6b7906b7826b7736b7656b7576b7496b73b,
        0x6b72d6b71f6b7116b7036b6f56b6e76b6d96b6cc6b6be6b6b16b6a36b6966b68,
        0x86b67b6b66e6b6606b6536b6466b6396b62c6b61f6b6126b6056b5f86b5eb6b5,
        0xdf6b5d26b5c56b5b96b5ac6b5a06b5946b5876b57b6b56f6b5626b5566b54a6b,
        0x53e6b5326b5266b51a6b50f6b5036b4f76b4eb6b4e06b4d46b4c96b4bd6b4b26,
        0xb4a76b49b6b4906b4856b47a6b46f6b4646b4596b44e6b4436b4386b42d6b423,
        0x6b4186b40d6b4036b3f86b3ee6b3e36b3d96b3cf6b3c56b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3746b36b6b3616b3576b34e6b3446b33b6b3316b3286b3,
        0x1e6b3156b30c6b3036b2fa6b2f06b2e76b2de6b2d66b2cd6b2c46b2bb6b2b26b,
        0x2aa6b2a16b2996b2906b2886b27f6b2776b26e6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21e6b2176b20f6b2076b2006b1f86b1f16b1ea6b1e2,
        0x6b1db6b1d46b1cd6b1c56b1be6b1b76b1b06b1a96b1a36b19c6b1956b18e6b18,
        0x86b1816b17b6b1746b16e6b1676b1616b15b6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12b6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0276b0246b0226b0206b01e6b01d6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 207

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
        checkHeight grid (reachTick 140 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 207 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 207 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 207 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 207 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 207 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 207 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P207
