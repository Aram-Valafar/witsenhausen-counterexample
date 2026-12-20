import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ffa84fe884fca84fa184f6c84f2d84ee284e8e84e2f84dc784d5584cd,
        0xc84c5a84bd184b4084aaa84a0d8496b848c48481884769846b6845ff84546844,
        0x8a843cc8430c8424b84188840c58400183f3d83e7883db383cee83c2983b6583,
        0xaa1839de8391c8385a83799836da8361b8355d834a1833e68332c83273831bc8,
        0x31068305182f9e82eec82e3c82d8d82ce082c3482b8982ae082a3882992828ed,
        0x82849827a78270682667825c98252d82491823f88235f822c8822328219e8210,
        0xa8207881fe881f5881eca81e3d81db181d2681c9d81c1581b8d81b0781a82819,
        0xff8197c818fa8187a817fa8177c816fe81682816068158c815128149a8142281,
        0x3ab81336812c18124d811da81168810f6810868101680fa780f3980ecc80e608,
        0x0df480d8980d1f80cb680c4e80be680b7f80b1980ab380a4e809ea8098680924,
        0x808c280860807ff8079f80740806e18068280625805c88056b80510804b48045,
        0xa80400803a68034d802f58029d80246801ef8019980143800ee80099800457ff,
        0xf27ff9f7ff4c7fefa7fea87fe577fe067fdb67fd667fd177fcc87fc7a7fc2c7f,
        0xbde7fb917fb457faf97faad7fa617fa167f9cc7f9827f9387f8ef7f8a67f85d7,
        0xf8157f7cd7f7867f73f7f6f87f6b27f66c7f6277f5e27f59d7f5587f5147f4d1,
        0x7f48d7f44a7f4077f3c57f3837f3417f3007f2bf7f27e7f23e7f1fd7f1be7f17,
        0xe7f13f7f1007f0c17f0837f0457f0077efca7ef8d7ef507ef137eed77ee9b7ee,
        0x5f7ee247ede97edae7ed737ed397ecff7ecc57ec8b7ec527ec197ebe07eba87e,
        0xb6f7eb377eaff7eac87ea907ea597ea237e9ec7e9b67e97f7e94a7e9147e8de7,
        0xe8a97e8747e83f7e80b7e7d67e7a27e76e7e73b7e7077e6d47e6a17e66e7e63c,
        0x7e6097e5d77e5a57e5737e5417e5107e4df7e4ae7e47d7e44c7e41c7e3ec7e3b,
        0xc7e38c7e35c7e32d7e2fd7e2ce7e29f7e2717e2427e2147e1e57e1b77e1897e1,
        0x5c7e12e7e1017e0d47e0a77e07a7e04d7e0217dff47dfc87df9c7df707df457d,
        0xf197deee7dec37de987de6d7de427de177dded7ddc37dd997dd6f7dd457dd1b7,
        0xdcf27dcc87dc9f7dc767dc4d7dc247dbfc7dbd37dbab7db837db5b7db337db0b,
        0x7dae37dabc7da957da6d7da467da1f7d9f87d9d27d9ab7d9857d95e7d9387d91,
        0x27d8ec7d8c77d8a17d87b7d8567d8317d80c7d7e77d7c27d79d7d7787d7547d7,
        0x2f7d70b7d6e77d6c37d69f7d67b7d6577d6347d6107d5ed7d5ca7d5a77d5847d,
        0x5617d53e7d51b7d4f97d4d67d4b47d4927d4707d44e7d42c7d40a7d3e87d3c77,
        0xd3a57d3847d3637d3417d3207d3007d2df7d2be7d29d7d27d7d25c7d23c7d21c,
        0x7d1fc7d1dc7d1bc7d19c7d17c7d15d7d13d7d11e7d0fe7d0df7d0c07d0a17d08,
        0x27d0637d0447d0267d0077cfe97cfca7cfac7cf8e7cf707cf527cf347cf167ce,
        0xf87ceda7cebd7ce9f7ce827ce657ce477ce2a7ce0d7cdf07cdd37cdb77cd9a7c,
        0xd7d7cd617cd447cd287cd0c7ccf07ccd47ccb87cc9c7cc807cc647cc487cc2d7,
        0xcc117cbf67cbda7cbbf7cba47cb897cb6e7cb537cb387cb1d7cb027cae87cacd,
        0x7cab27ca987ca7e7ca637ca497ca2f7ca157c9fb7c9e17c9c77c9ae7c9947c97,
        0xa7c9617c9477c92e7c9157c8fb7c8e27c8c97c8b07c8977c87e7c8667c84d7c8,
        0x347c81c7c8037c7eb7c7d27c7ba7c7a27c78a7c7717c7597c7417c7297c7127c,
        0x6fa7c6e27c6cb7c6b37c69c7c6847c66d7c6557c63e7c6277c6107c5f97c5e27,
        0xc5cb7c5b47c59d7c5877c5707c5597c5437c52c7c5167c5007c4e97c4d37c4bd,
        0x7c4a77c4917c47b7c4657c44f7c43a7c4247c40e7c3f97c3e37c3ce7c3b87c3a,
        0x37c38e7c3787c3637c34e7c3397c3247c30f7c2fa7c2e57c2d17c2bc7c2a77c2,
        0x937c27e7c26a7c2557c2417c22d7c2187c2047c1f07c1dc7c1c87c1b47c1a07c,
        0x18c7c1797c1657c1517c13e7c12a7c1167c1037c0f07c0dc7c0c97c0b67c0a37,
        0xc08f7c07c7c0697c0567c0437c0317c01e7c00b7bff87bfe67bfd37bfc07bfae,
        0x7bf9c7bf897bf777bf657bf527bf407bf2e7bf1c7bf0a7bef87bee67bed47bec,
        0x27beb17be9f7be8d7be7c7be6a7be587be477be367be247be137be027bdf07bd,
        0xdf7bdce7bdbd7bdac7bd9b7bd8a7bd797bd687bd587bd477bd367bd257bd157b,
        0xd047bcf47bce37bcd37bcc37bcb27bca27bc927bc827bc727bc627bc527bc427,
        0xbc327bc227bc127bc027bbf27bbe37bbd37bbc37bbb47bba47bb957bb867bb76,
        0x7bb677bb587bb487bb397bb2a7bb1b7bb0c7bafd7baee7badf7bad07bac17bab,
        0x27baa47ba957ba867ba787ba697ba5b7ba4c7ba3e7ba2f7ba217ba137ba047b9,
        0xf67b9e87b9da7b9cc7b9be7b9b07b9a27b9947b9867b9787b96a7b95d7b94f7b,
        0x9417b9347b9267b9197b90b7b8fe7b8f07b8e37b8d67b8c87b8bb7b8ae7b8a17,
        0xb8947b8877b87a7b86d7b8607b8537b8467b8397b82c7b8207b8137b8067b7fa,
        0x7b7ed7b7e17b7d47b7c87b7bb7b7af7b7a37b7967b78a7b77e7b7727b7667b75,
        0xa7b74e7b7427b7367b72a7b71e7b7127b7067b6fb7b6ef7b6e37b6d87b6cc7b6,
        0xc07b6b57b6a97b69e7b6937b6877b67c7b6717b6667b65a7b64f7b6447b6397b,
        0x62e7b6237b6187b60d7b6027b5f77b5ed7b5e27b5d77b5cc7b5c27b5b77b5ad7,
        0xb5a27b5987b58d7b5837b5787b56e7b5647b55a7b54f7b5457b53b7b5317b527,
        0x7b51d7b5137b5097b4ff7b4f57b4eb7b4e27b4d87b4ce7b4c47b4bb7b4b17b4a,
        0x87b49e7b4957b48b7b4827b4787b46f7b4667b45d7b4537b44a7b4417b4387b4,
        0x2f7b4267b41d7b4147b40b7b4027b3f97b3f17b3e87b3df7b3d67b3ce7b3c57b,
        0x3bd7b3b47b3ac7b3a37b39b7b3927b38a7b3827b3797b3717b3697b3617b3597,
        0xb3517b3497b3417b3397b3317b3297b3217b3197b3117b30a7b3027b2fa7b2f3,
        0x7b2eb7b2e37b2dc7b2d47b2cd7b2c67b2be7b2b77b2b07b2a87b2a17b29a7b29,
        0x37b28c7b2857b27e7b2777b2707b2697b2627b25b7b2547b24d7b2477b2407b2,
        0x397b2337b22c7b2267b21f7b2197b2127b20c7b2057b1ff7b1f97b1f37b1ec7b,
        0x1e67b1e07b1da7b1d47b1ce7b1c87b1c27b1bc7b1b67b1b07b1ab7b1a57b19f7,
        0xb19a7b1947b18e7b1897b1837b17e7b1787b1737b16d7b1687b1637b15e7b158,
        0x7b1537b14e7b1497b1447b13f7b13a7b1357b1307b12b7b1267b1217b11d7b11,
        0x87b1137b10f7b10a7b1057b1017b0fc7b0f87b0f37b0ef7b0eb7b0e67b0e27b0,
        0xde7b0da7b0d67b0d17b0cd7b0c97b0c57b0c17b0bd7b0ba7b0b67b0b27b0ae7b,
        0x0aa7b0a77b0a37b09f7b09c7b0987b0957b0917b08e7b08b7b0877b0847b0817,
        0xb07e7b07a7b0777b0747b0717b06e7b06b7b0687b0657b0627b05f7b05d7b05a,
        0x7b0577b0557b0527b04f7b04d7b04a7b0487b0457b0437b0417b03e7b03c7b03,
        0xa7b0387b0367b0347b0327b02f7b02e7b02c7b02a7b0287b0267b0247b0237b0,
        0x217b01f7b01e7b01c7b01b7b0197b0187b0167b0157b0147b0127b0117b0107b,
        0x00f7b00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84ffd84ff184fd984fb684f8784f4d84f0884eb884e5e84dfb84d8e84d1884c9,
        0xb84c1584b8884af584a5b849bc849178486e847c08470f8465a845a2844e7844,
        0x2a8436b842ab841e9841268406283f9e83ed983e1583d5083c8b83bc683b0283,
        0xa3f8397c838ba837f9837398367a835bc834ff8344383388832cf83217831608,
        0x30ab82ff782f4582e9482de482d3682c8982bde82b3482a8b829e48293f8289a,
        0x827f882756826b6826188257a824df82444823ab823138227d821e782154820c,
        0x18203081fa081f1181e8381df781d6b81ce181c5881bd181b4a81ac581a40819,
        0xbd8193b818ba8183a817bb8173d816c081644815c98154f814d68145e813e681,
        0x370812fb8128781213811a08112f810be8104e80fdf80f7080f0380e9680e2a8,
        0x0dbf80d5480ceb80c8280c1a80bb280b4c80ae680a8080a1c809b880955808f2,
        0x8089180830807cf8076f80710806b180653805f6805998053d804e2804878042,
        0xc803d38037980321802c9802718021a801c48016e80118800c48006f8001b7ff,
        0xc87ff757ff237fed17fe7f7fe2f7fdde7fd8e7fd3f7fcf07fca17fc537fc057f,
        0xbb87fb6b7fb1f7fad37fa877fa3c7f9f17f9a77f95d7f9137f8ca7f8827f8397,
        0xf7f17f7aa7f7637f71c7f6d57f68f7f64a7f6047f5bf7f57b7f5367f4f27f4af,
        0x7f46c7f4297f3e67f3a47f3627f3207f2df7f29e7f25e7f21d7f1dd7f19e7f15,
        0xe7f11f7f0e17f0a27f0647f0267efe97efab7ef6e7ef327eef57eeb97ee7d7ee,
        0x427ee067edcb7ed917ed567ed1c7ece27eca87ec6f7ec357ebfd7ebc47eb8b7e,
        0xb537eb1b7eae47eaac7ea757ea3e7ea077e9d17e99a7e9647e92f7e8f97e8c47,
        0xe88f7e85a7e8257e7f17e7bc7e7887e7557e7217e6ee7e6bb7e6887e6557e622,
        0x7e5f07e5be7e58c7e55a7e5297e4f77e4c67e4957e4657e4347e4047e3d47e3a,
        0x47e3747e3447e3157e2e67e2b77e2887e2597e22b7e1fc7e1ce7e1a07e1737e1,
        0x457e1187e0ea7e0bd7e0907e0647e0377e00b7dfde7dfb27df867df5b7df2f7d,
        0xf037ded87dead7de827de577de2d7de027ddd87ddae7dd847dd5a7dd307dd067,
        0xdcdd7dcb47dc8b7dc627dc397dc107dbe87dbbf7db977db6f7db477db1f7daf7,
        0x7dad07daa87da817da5a7da337da0c7d9e57d9be7d9987d9727d94b7d9257d8f,
        0xf7d8d97d8b47d88e7d8697d8437d81e7d7f97d7d47d7af7d78b7d7667d7417d7,
        0x1d7d6f97d6d57d6b17d68d7d6697d6467d6227d5ff7d5db7d5b87d5957d5727d,
        0x54f7d52d7d50a7d4e77d4c57d4a37d4817d45f7d43d7d41b7d3f97d3d77d3b67,
        0xd3957d3737d3527d3317d3107d2ef7d2ce7d2ae7d28d7d26d7d24c7d22c7d20c,
        0x7d1ec7d1cc7d1ac7d18c7d16c7d14d7d12d7d10e7d0ef7d0cf7d0b07d0917d07,
        0x37d0547d0357d0167cff87cfd97cfbb7cf9d7cf7f7cf617cf437cf257cf077ce,
        0xe97cecc7ceae7ce917ce737ce567ce397ce1c7cdff7cde27cdc57cda87cd8c7c,
        0xd6f7cd537cd367cd1a7ccfe7cce27ccc67ccaa7cc8e7cc727cc567cc3a7cc1f7,
        0xcc037cbe87cbcd7cbb17cb967cb7b7cb607cb457cb2a7cb107caf57cada7cac0,
        0x7caa57ca8b7ca717ca567ca3c7ca227ca087c9ee7c9d47c9ba7c9a17c9877c96,
        0xe7c9547c93b7c9217c9087c8ef7c8d67c8bd7c8a47c88b7c8727c8597c8407c8,
        0x287c80f7c7f77c7de7c7c67c7ae7c7967c77d7c7657c74d7c7357c71e7c7067c,
        0x6ee7c6d67c6bf7c6a77c6907c6787c6617c64a7c6337c61b7c6047c5ed7c5d67,
        0xc5c07c5a97c5927c57b7c5657c54e7c5387c5217c50b7c4f57c4de7c4c87c4b2,
        0x7c49c7c4867c4707c45a7c4447c42f7c4197c4037c3ee7c3d87c3c37c3ae7c39,
        0x87c3837c36e7c3597c3447c32f7c31a7c3057c2f07c2db7c2c67c2b27c29d7c2,
        0x887c2747c2607c24b7c2377c2237c20e7c1fa7c1e67c1d27c1be7c1aa7c1967c,
        0x1827c16f7c15b7c1477c1347c1207c10d7c0f97c0e67c0d37c0bf7c0ac7c0997,
        0xc0867c0737c0607c04d7c03a7c0277c0147c0027bfef7bfdc7bfca7bfb77bfa5,
        0x7bf927bf807bf6e7bf5b7bf497bf377bf257bf137bf017beef7bedd7becb7beb,
        0x97bea87be967be847be737be617be507be3e7be2d7be1b7be0a7bdf97bde87bd,
        0xd77bdc57bdb47bda37bd927bd827bd717bd607bd4f7bd3e7bd2e7bd1d7bd0d7b,
        0xcfc7bcec7bcdb7bccb7bcbb7bcaa7bc9a7bc8a7bc7a7bc6a7bc5a7bc4a7bc3a7,
        0xbc2a7bc1a7bc0a7bbfa7bbeb7bbdb7bbcb7bbbc7bbac7bb9d7bb8d7bb7e7bb6e,
        0x7bb5f7bb507bb417bb327bb227bb137bb047baf57bae67bad77bac97baba7baa,
        0xb7ba9c7ba8e7ba7f7ba707ba627ba537ba457ba377ba287ba1a7ba0c7b9fd7b9,
        0xef7b9e17b9d37b9c57b9b77b9a97b99b7b98d7b97f7b9717b9647b9567b9487b,
        0x93b7b92d7b91f7b9127b9057b8f77b8ea7b8dc7b8cf7b8c27b8b57b8a77b89a7,
        0xb88d7b8807b8737b8667b8597b84c7b8407b8337b8267b8197b80d7b8007b7f4,
        0x7b7e77b7db7b7ce7b7c27b7b57b7a97b79d7b7907b7847b7787b76c7b7607b75,
        0x47b7487b73c7b7307b7247b7187b70c7b7007b6f57b6e97b6dd7b6d27b6c67b6,
        0xbb7b6af7b6a47b6987b68d7b6827b6767b66b7b6607b6557b64a7b63f7b6337b,
        0x6287b61d7b6137b6087b5fd7b5f27b5e77b5dc7b5d27b5c77b5bd7b5b27b5a77,
        0xb59d7b5927b5887b57e7b5737b5697b55f7b5547b54a7b5407b5367b52c7b522,
        0x7b5187b50e7b5047b4fa7b4f07b4e67b4dd7b4d37b4c97b4c07b4b67b4ac7b4a,
        0x37b4997b4907b4877b47d7b4747b46a7b4617b4587b44f7b4467b43c7b4337b4,
        0x2a7b4217b4187b40f7b4077b3fe7b3f57b3ec7b3e37b3db7b3d27b3c97b3c17b,
        0x3b87b3b07b3a77b39f7b3967b38e7b3867b37d7b3757b36d7b3657b35d7b3557,
        0xb34d7b3457b33d7b3357b32d7b3257b31d7b3157b30d7b3067b2fe7b2f67b2ef,
        0x7b2e77b2e07b2d87b2d17b2c97b2c27b2bb7b2b37b2ac7b2a57b29e7b2967b28,
        0xf7b2887b2817b27a7b2737b26c7b2657b25e7b2587b2517b24a7b2437b23d7b2,
        0x367b22f7b2297b2227b21c7b2157b20f7b2097b2027b1fc7b1f67b1f07b1e97b,
        0x1e37b1dd7b1d77b1d17b1cb7b1c57b1bf7b1b97b1b37b1ae7b1a87b1a27b19c7,
        0xb1977b1917b18b7b1867b1807b17b7b1767b1707b16b7b1657b1607b15b7b156,
        0x7b1517b14b7b1467b1417b13c7b1377b1327b12d7b1297b1247b11f7b11a7b11,
        0x67b1117b10c7b1087b1037b0ff7b0fa7b0f67b0f17b0ed7b0e97b0e47b0e07b0,
        0xdc7b0d87b0d37b0cf7b0cb7b0c77b0c37b0bf7b0bb7b0b87b0b47b0b07b0ac7b,
        0x0a97b0a57b0a17b09e7b09a7b0977b0937b0907b08c7b0897b0867b0827b07f7,
        0xb07c7b0797b0767b0737b0707b06d7b06a7b0677b0647b0617b05e7b05b7b059,
        0x7b0567b0537b0517b04e7b04c7b0497b0477b0447b0427b0407b03d7b03b7b03,
        0x97b0377b0357b0337b0307b02f7b02d7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0167b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 244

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
        checkHeight grid (reachTick 204 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P244
