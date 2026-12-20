import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3e57c3957c3127c25e7c17d7c0757bf457bdf77bc8c7bb097b9727b7c,
        0xe7b61c7b4617b29e7b0d97af107ad487ab817a9ba7a7f87a63a7a4817a2cb7a1,
        0x1b79f7279dce79c3079a98799077977c795f879479793027918f7902378ebd78,
        0xd5c78c0278aad7895e78813786cf7858f784547831e781ed780c177f9977e757,
        0x7d5677c3b77b2477a1177902777f6776ef775eb774ea773ee772f4771fd7710a,
        0x7701a76f2d76e4376d5c76c7876b9676ab8769db769027682b7675676684765b,
        0x5764e77641c763537628d761c8761067604675f8775ecb75e1075d5875ca175b,
        0xec75b3975a88759d87592a7587e757d37572a75683755dd7553875495753f475,
        0x354752b5752187517c750e27504874fb174f1a74e8574df074d5d74ccc74c3b7,
        0x4bac74b1e74a9074a047497a748f074867747df74759746d37464e745ca74548,
        0x744c674445743c574346742c87424b741ce74153740d87405f73fe673f6e73ef,
        0x673e8073e0a73d9573d2173cae73c3b73bc973b5873ae873a7873a097399b739,
        0x2d738c073854737e87377d73713736a973640735d87357073509734a27343c73,
        0x3d7733727330e732ab73247731e57318373122730c1730617300172fa272f437,
        0x2ee572e8772e2a72dcd72d7172d1572cba72c5f72c0572bab72b5272af972aa1,
        0x72a49729f17299a72944728ee7289872843727ee7279972745726f27269e7264,
        0xc725f9725a77255672504724b47246372413723c37237472325722d772288722,
        0x3b721ed721a07215372107720bb7206f7202371fd871f8e71f4371ef971eb071,
        0xe6671e1d71dd471d8c71d4471cfc71cb471c6d71c2671be071b9971b5371b0e7,
        0x1ac871a8371a3e719fa719b6719727192e718eb718a77186571822717e07179e,
        0x7175c7171a716d9716987165771617715d7715977155771518714d8714997145,
        0xb7141c713de713a07136271325712e8712ab7126e71231711f5711b97117d711,
        0x4171106710cb71090710557101a70fe070fa670f6c70f3270ef970ebf70e8670,
        0xe4d70e1570ddc70da470d6c70d3470cfd70cc570c8e70c5770c2070be970bb37,
        0x0b7d70b4670b1170adb70aa570a7070a3b70a06709d17099d709687093470900,
        0x708cc708987086570831707fe707cb70798707667073370701706cf7069d7066,
        0xb7063970608705d7705a5705747054470513704e2704b2704827045270422703,
        0xf2703c370393703647033570306702d7702a97027a7024c7021d701ef701c270,
        0x19470166701397010b700de700b170084700577002b6fffe6ffd26ffa66ff7a6,
        0xff4e6ff226fef66fecb6fe9f6fe746fe496fe1e6fdf36fdc96fd9e6fd736fd49,
        0x6fd1f6fcf56fccb6fca16fc776fc4e6fc246fbfb6fbd26fba96fb806fb576fb2,
        0xe6fb066fadd6fab56fa8d6fa656fa3d6fa156f9ed6f9c66f99e6f9776f9506f9,
        0x286f9016f8da6f8b46f88d6f8666f8406f81a6f7f36f7cd6f7a76f7816f75c6f,
        0x7366f7106f6eb6f6c56f6a06f67b6f6566f6316f60c6f5e86f5c36f59f6f57a6,
        0xf5566f5326f50e6f4ea6f4c66f4a26f47e6f45b6f4376f4146f3f16f3ce6f3aa,
        0x6f3876f3656f3426f31f6f2fd6f2da6f2b86f2966f2736f2516f22f6f20d6f1e,
        0xc6f1ca6f1a86f1876f1656f1446f1236f1026f0e16f0c06f09f6f07e6f05d6f0,
        0x3d6f01c6effc6efdc6efbc6ef9b6ef7b6ef5b6ef3c6ef1c6eefc6eedc6eebd6e,
        0xe9e6ee7e6ee5f6ee406ee216ee026ede36edc46eda56ed876ed686ed4a6ed2b6,
        0xed0d6ecef6ecd16ecb36ec956ec776ec596ec3b6ec1e6ec006ebe36ebc56eba8,
        0x6eb8b6eb6d6eb506eb336eb166eafa6eadd6eac06eaa46ea876ea6b6ea4e6ea3,
        0x26ea166e9fa6e9de6e9c26e9a66e98a6e96e6e9536e9376e91b6e9006e8e56e8,
        0xc96e8ae6e8936e8786e85d6e8426e8276e80c6e7f26e7d76e7bd6e7a26e7886e,
        0x76d6e7536e7396e71f6e7056e6eb6e6d16e6b76e69d6e6846e66a6e6516e6376,
        0xe61e6e6046e5eb6e5d26e5b96e5a06e5876e56e6e5556e53c6e5246e50b6e4f2,
        0x6e4da6e4c16e4a96e4916e4796e4606e4486e4306e4186e4006e3e96e3d16e3b,
        0x96e3a26e38a6e3726e35b6e3446e32c6e3156e2fe6e2e76e2d06e2b96e2a26e2,
        0x8b6e2746e25e6e2476e2306e21a6e2036e1ed6e1d76e1c06e1aa6e1946e17e6e,
        0x1686e1526e13c6e1266e1116e0fb6e0e56e0d06e0ba6e0a56e08f6e07a6e0656,
        0xe0506e03a6e0256e0106dffb6dfe66dfd26dfbd6dfa86df936df7f6df6a6df56,
        0x6df416df2d6df196df046def06dedc6dec86deb46dea06de8c6de786de656de5,
        0x16de3d6de2a6de166de036ddef6dddc6ddc96ddb56dda26dd8f6dd7c6dd696dd,
        0x566dd436dd306dd1e6dd0b6dcf86dce66dcd36dcc06dcae6dc9c6dc896dc776d,
        0xc656dc536dc416dc2f6dc1d6dc0b6dbf96dbe76dbd56dbc36dbb26dba06db8f6,
        0xdb7d6db6c6db5a6db496db386db266db156db046daf36dae26dad16dac06daaf,
        0x6da9f6da8e6da7d6da6d6da5c6da4c6da3b6da2b6da1a6da0a6d9fa6d9ea6d9d,
        0xa6d9ca6d9b96d9aa6d99a6d98a6d97a6d96a6d95a6d94b6d93b6d92c6d91c6d9,
        0x0d6d8fd6d8ee6d8df6d8d06d8c06d8b16d8a26d8936d8846d8756d8666d8586d,
        0x8496d83a6d82b6d81d6d80e6d8006d7f16d7e36d7d56d7c66d7b86d7aa6d79c6,
        0xd78e6d7806d7726d7646d7566d7486d73a6d72d6d71f6d7116d7046d6f66d6e9,
        0x6d6db6d6ce6d6c16d6b46d6a66d6996d68c6d67f6d6726d6656d6586d64b6d63,
        0xf6d6326d6256d6186d60c6d5ff6d5f36d5e66d5da6d5ce6d5c16d5b56d5a96d5,
        0x9d6d5916d5856d5796d56d6d5616d5556d5496d53d6d5326d5266d51b6d50f6d,
        0x5046d4f86d4ed6d4e16d4d66d4cb6d4c06d4b56d4aa6d49f6d4946d4896d47e6,
        0xd4736d4686d45d6d4536d4486d43d6d4336d4286d41e6d4146d4096d3ff6d3f5,
        0x6d3eb6d3e16d3d66d3cc6d3c26d3b96d3af6d3a56d39b6d3916d3886d37e6d37,
        0x46d36b6d3616d3586d34f6d3456d33c6d3336d32a6d3206d3176d30e6d3056d2,
        0xfc6d2f46d2eb6d2e26d2d96d2d16d2c86d2bf6d2b76d2ae6d2a66d29e6d2956d,
        0x28d6d2856d27d6d2746d26c6d2646d25c6d2546d24d6d2456d23d6d2356d22e6,
        0xd2266d21e6d2176d20f6d2086d2016d1f96d1f26d1eb6d1e46d1dd6d1d66d1cf,
        0x6d1c86d1c16d1ba6d1b36d1ac6d1a56d19f6d1986d1926d18b6d1856d17e6d17,
        0x86d1726d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d1,
        0x2a6d1246d11f6d1196d1146d10e6d1096d1046d0ff6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3f37c3bd7c3547c2b87c1ed7c0f87bfdb7be9c7bd3f7bbc87ba3b7b89d7b6f,
        0x27b53c7b37c7b1b87aff17ae297ac617aa9a7a8d67a7167a55a7a3a37a1f07a0,
        0x4479e9d79cfc79b62799cd7983f796b779536793bb79246790d778f6e78e0b78,
        0xcae78b5678a04788b7787707862e784f0783b878284781567802b77f0677de47,
        0x7cc777bae77a99779887787b777727766c7756a7746b77370772787718377091,
        0x76fa376eb776dcf76ce976c0676b2676a497696e76896767c0766ed7661c7654,
        0xd76481763b7762f07622a76167760a575fe675f2875e6d75db375cfc75c4675b,
        0x9275ae075a2f75981758d3758287577e756d67562f7558a754e675444753a475,
        0x30475266751ca7512f7509574ffc74f6574ecf74e3a74da774d1474c8374bf37,
        0x4b6474ad774a4a749bf74934748ab748237479c74715746907460c7458974507,
        0x74485744057438574307742897420c74191741167409b7402273faa73f3273eb,
        0xb73e4573dd073d5b73ce773c7473c0273b9073b2073ab073a40739d273964738,
        0xf67388a7381e737b373748736de736757360c735a47353c734d67346f7340a73,
        0x3a573340732dc7327973216731b473152730f1730917303172fd172f7272f147,
        0x2eb672e5872dfb72d9f72d4372ce872c8d72c3272bd872b7f72b2672acd72a75,
        0x72a1d729c67296f72919728c37286d72818727c37276f7271b726c8726757262,
        0x2725d07257e7252d724dc7248b7243b723eb7239c7234d722fe722af72261722,
        0x14721c6721797212d720e1720957204971ffe71fb371f6871f1e71ed471e8b71,
        0xe4271df971db071d6871d2071cd871c9171c4a71c0371bbd71b7671b3171aeb7,
        0x1aa671a6171a1c719d871994719507190c718c9718867184371801717bf7177d,
        0x7173b716fa716b97167871637715f7715b77157771537714f8714b97147a7143,
        0xc713fd713bf713817134471306712c97128c7124f71213711d77119b7115f711,
        0x23710e8710ad710727103770ffd70fc370f8970f4f70f1570edc70ea370e6a70,
        0xe3170df870dc070d8870d5070d1870ce170ca970c7270c3b70c0570bce70b987,
        0x0b6170b2c70af670ac070a8b70a5570a20709ec709b7709827094e7091a708e6,
        0x708b27087f7084b70818707e5707b27077f7074d7071a706e8706b6706847065,
        0x270621705ef705be7058d7055c7052b704fb704ca7049a7046a7043a7040a703,
        0xda703ab7037c7034c7031d702ef702c070291702637023570206701d8701ab70,
        0x17d7014f70122700f5700c87009b7006e70041700156ffe86ffbc6ff906ff646,
        0xff386ff0c6fee16feb56fe8a6fe5f6fe346fe096fdde6fdb36fd896fd5e6fd34,
        0x6fd0a6fce06fcb66fc8c6fc636fc396fc106fbe76fbbd6fb946fb6c6fb436fb1,
        0xa6faf26fac96faa16fa796fa516fa296fa016f9d96f9b26f98a6f9636f93c6f9,
        0x156f8ee6f8c76f8a06f87a6f8536f82d6f8066f7e06f7ba6f7946f76e6f7496f,
        0x7236f6fe6f6d86f6b36f68e6f6696f6446f61f6f5fa6f5d56f5b16f58c6f5686,
        0xf5446f5206f4fc6f4d86f4b46f4906f46d6f4496f4266f4026f3df6f3bc6f399,
        0x6f3766f3536f3316f30e6f2eb6f2c96f2a76f2846f2626f2406f21e6f1fd6f1d,
        0xb6f1b96f1986f1766f1556f1336f1126f0f16f0d06f0af6f08f6f06e6f04d6f0,
        0x2d6f00c6efec6efcc6efab6ef8b6ef6b6ef4b6ef2c6ef0c6eeec6eecd6eead6e,
        0xe8e6ee6f6ee4f6ee306ee116edf26edd36edb56ed966ed776ed596ed3a6ed1c6,
        0xecfe6ece06ecc26eca46ec866ec686ec4a6ec2c6ec0f6ebf16ebd46ebb66eb99,
        0x6eb7c6eb5f6eb426eb256eb086eaeb6eacf6eab26ea956ea796ea5c6ea406ea2,
        0x46ea086e9ec6e9d06e9b46e9986e97c6e9606e9456e9296e90e6e8f26e8d76e8,
        0xbc6e8a16e8856e86a6e84f6e8356e81a6e7ff6e7e46e7ca6e7af6e7956e77b6e,
        0x7606e7466e72c6e7126e6f86e6de6e6c46e6aa6e6916e6776e65d6e6446e62a6,
        0xe6116e5f86e5de6e5c56e5ac6e5936e57a6e5616e5496e5306e5176e4ff6e4e6,
        0x6e4ce6e4b56e49d6e4856e46c6e4546e43c6e4246e40c6e3f46e3dd6e3c56e3a,
        0xd6e3966e37e6e3676e34f6e3386e3216e30a6e2f26e2db6e2c46e2ad6e2976e2,
        0x806e2696e2526e23c6e2256e20f6e1f86e1e26e1cc6e1b56e19f6e1896e1736e,
        0x15d6e1476e1316e11b6e1066e0f06e0da6e0c56e0af6e09a6e0856e06f6e05a6,
        0xe0456e0306e01b6e0066dff16dfdc6dfc76dfb26df9e6df896df756df606df4c,
        0x6df376df236df0f6defa6dee66ded26debe6deaa6de966de826de6f6de5b6de4,
        0x76de346de206de0c6ddf96dde66ddd26ddbf6ddac6dd996dd866dd736dd606dd,
        0x4d6dd3a6dd276dd146dd016dcef6dcdc6dcca6dcb76dca56dc926dc806dc6e6d,
        0xc5c6dc4a6dc386dc266dc146dc026dbf06dbde6dbcc6dbbb6dba96db976db866,
        0xdb746db636db526db406db2f6db1e6db0d6dafc6daeb6dada6dac96dab86daa7,
        0x6da966da866da756da646da546da436da336da236da126da026d9f26d9e26d9d,
        0x26d9c16d9b26d9a26d9926d9826d9726d9626d9536d9436d9336d9246d9146d9,
        0x056d8f66d8e66d8d76d8c86d8b96d8aa6d89b6d88c6d87d6d86e6d85f6d8506d,
        0x8416d8336d8246d8166d8076d7f96d7ea6d7dc6d7ce6d7bf6d7b16d7a36d7956,
        0xd7876d7796d76b6d75d6d74f6d7416d7346d7266d7186d70b6d6fd6d6f06d6e2,
        0x6d6d56d6c76d6ba6d6ad6d6a06d6936d6866d6796d66c6d65f6d6526d6456d63,
        0x86d62b6d61f6d6126d6066d5f96d5ed6d5e06d5d46d5c76d5bb6d5af6d5a36d5,
        0x976d58b6d57f6d5736d5676d55b6d54f6d5436d5386d52c6d5206d5156d5096d,
        0x4fe6d4f26d4e76d4dc6d4d16d4c56d4ba6d4af6d4a46d4996d48e6d4836d4786,
        0xd46d6d4636d4586d44d6d4436d4386d42e6d4236d4196d40f6d4046d3fa6d3f0,
        0x6d3e66d3db6d3d16d3c76d3bd6d3b46d3aa6d3a06d3966d38c6d3836d3796d37,
        0x06d3666d35d6d3536d34a6d3416d3376d32e6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e66d2de6d2d56d2cc6d2c46d2bb6d2b36d2aa6d2a26d2996d2916d,
        0x2896d2816d2796d2706d2686d2606d2586d2516d2496d2416d2396d2316d22a6,
        0xd2226d21b6d2136d20c6d2046d1fd6d1f66d1ee6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1b06d1a96d1a26d19c6d1956d18e6d1886d1826d17b6d17,
        0x56d16f6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1066d1016d0fc6d0f76d0f26d0ec6d0e76d,
        0x0e26d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bd6d0b86d0b46d0af6d0ab6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 209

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
        checkHeight grid (reachTick 148 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 209 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 209 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 209 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 209 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 209 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 209 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 209 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P209
