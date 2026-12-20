import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f9797e6797c5797977975d79717796c479666795fd795897950a7948,
        0x3793f279358792b67920c7915b790a578fe878f2578e5d78d9178cc178bed78b,
        0x1678a3c7895f788807879f786bd785da784f6784107832b782457815f7807977,
        0xf9377eae77dc977ce577c0177b1f77a3d7795c7787c7779e776c0775e4775097,
        0x74307735877282771ac770d97700776f3676e6776d9976ccd76c0376b3a76a72,
        0x769ac768e87682576764766a4765e6765297646e763b5762fc7624676190760d,
        0xd7602a75f7975eca75e1c75d6f75cc475c1a75b7175aca75a247597f758db758,
        0x3975798756f97565a755bd7552175486753ec75354752bd7522675191750fd75,
        0x06a74fd874f4874eb874e2974d9c74d0f74c8374bf974b6f74ae674a5f749d87,
        0x4952748cd74849747c674744746c274642745c274544744c674449743cc74351,
        0x742d67425c741e37416b740f37407d7400773f9173f1d73ea973e3673dc473d5,
        0x273ce173c7173c0173b9273b2473ab673a49739dd73971739067389b73831737,
        0xc873760736f87369073629735c37355d734f87349473430733cc733697330773,
        0x2a573244731e37318273123730c3730657300672fa972f4b72eef72e9272e367,
        0x2ddb72d8072d2672ccc72c7272c1972bc172b6972b1172aba72a6372a0c729b6,
        0x729617290b728b7728627280e727bb7276872715726c3726717261f725ce7257,
        0xd7252d724dc7248d7243d723ee723a07235172304722b6722697221c721cf721,
        0x8372137720ec720a1720567200b71fc171f7771f2e71ee471e9c71e5371e0b71,
        0xdc371d7b71d3471cec71ca671c5f71c1971bd371b8e71b4871b0371abe71a7a7,
        0x1a36719f2719ae7196b71928718e5718a2718607181e717dc7179b7175a71719,
        0x716d8716977165771617715d771598715597151a714db7149d7145e71420713e,
        0x2713a5713687132b712ee712b17127571238711fc711c1711857114a7110f710,
        0xd4710997105f7102570feb70fb170f7770f3e70f0570ecc70e9370e5b70e2270,
        0xdea70db270d7a70d4370d0b70cd470c9d70c6770c3070bfa70bc370b8d70b587,
        0x0b2270aec70ab770a8270a4d70a18709e4709b07097b7094770913708e0708ac,
        0x708797084670813707e0707ad7077b7074970717706e5706b370681706507061,
        0xe705ed705bc7058c7055b7052a704fa704ca7049a7046a7043a7040b703db703,
        0xac7037d7034e7031f702f0702c270293702657023770209701db701ae7018070,
        0x15370126700f9700cc7009f7007270046700196ffed6ffc16ff956ff696ff3e6,
        0xff126fee76febb6fe906fe656fe3a6fe106fde56fdba6fd906fd666fd3c6fd12,
        0x6fce86fcbe6fc946fc6b6fc426fc186fbef6fbc66fb9d6fb756fb4c6fb246faf,
        0xb6fad36faab6fa836fa5b6fa336fa0b6f9e46f9bc6f9956f96e6f9476f9206f8,
        0xf96f8d26f8ac6f8856f85f6f8386f8126f7ec6f7c66f7a06f77a6f7556f72f6f,
        0x70a6f6e56f6bf6f69a6f6756f6506f62c6f6076f5e26f5be6f59a6f5756f5516,
        0xf52d6f5096f4e56f4c26f49e6f47a6f4576f4346f4106f3ed6f3ca6f3a76f384,
        0x6f3626f33f6f31d6f2fa6f2d86f2b56f2936f2716f24f6f22d6f20c6f1ea6f1c,
        0x86f1a76f1856f1646f1436f1226f1016f0e06f0bf6f09e6f07e6f05d6f03d6f0,
        0x1c6effc6efdc6efbc6ef9b6ef7c6ef5c6ef3c6ef1c6eefd6eedd6eebe6ee9e6e,
        0xe7f6ee606ee416ee226ee036ede46edc66eda76ed886ed6a6ed4b6ed2d6ed0f6,
        0xecf16ecd36ecb56ec976ec796ec5b6ec3e6ec206ec036ebe56ebc86ebab6eb8d,
        0x6eb706eb536eb366eb1a6eafd6eae06eac46eaa76ea8b6ea6e6ea526ea366ea1,
        0x96e9fd6e9e16e9c66e9aa6e98e6e9726e9576e93b6e9206e9046e8e96e8ce6e8,
        0xb36e8976e87c6e8626e8476e82c6e8116e7f76e7dc6e7c16e7a76e78d6e7726e,
        0x7586e73e6e7246e70a6e6f06e6d66e6bd6e6a36e6896e6706e6566e63d6e6236,
        0xe60a6e5f16e5d86e5bf6e5a66e58d6e5746e55b6e5426e52a6e5116e4f86e4e0,
        0x6e4c86e4af6e4976e47f6e4676e44f6e4376e41f6e4076e3ef6e3d76e3c06e3a,
        0x86e3916e3796e3626e34a6e3336e31c6e3056e2ee6e2d76e2c06e2a96e2926e2,
        0x7b6e2656e24e6e2386e2216e20b6e1f46e1de6e1c86e1b26e19b6e1856e16f6e,
        0x15a6e1446e12e6e1186e1026e0ed6e0d76e0c26e0ac6e0976e0826e06c6e0576,
        0xe0426e02d6e0186e0036dfee6dfd96dfc56dfb06df9b6df876df726df5e6df49,
        0x6df356df216df0c6def86dee46ded06debc6dea86de946de816de6d6de596de4,
        0x66de326de1e6de0b6ddf86dde46ddd16ddbe6ddaa6dd976dd846dd716dd5e6dd,
        0x4b6dd396dd266dd136dd016dcee6dcdb6dcc96dcb66dca46dc926dc7f6dc6d6d,
        0xc5b6dc496dc376dc256dc136dc016dbef6dbde6dbcc6dbba6dba96db976db866,
        0xdb746db636db526db406db2f6db1e6db0d6dafc6daeb6dada6dac96dab86daa7,
        0x6da976da866da756da656da546da446da336da236da136da036d9f26d9e26d9d,
        0x26d9c26d9b26d9a26d9926d9836d9736d9636d9536d9446d9346d9256d9156d9,
        0x066d8f76d8e76d8d86d8c96d8ba6d8ab6d89c6d88d6d87e6d86f6d8606d8516d,
        0x8436d8346d8256d8176d8086d7fa6d7ec6d7dd6d7cf6d7c16d7b26d7a46d7966,
        0xd7886d77a6d76c6d75e6d7516d7436d7356d7276d71a6d70c6d6ff6d6f16d6e4,
        0x6d6d66d6c96d6bc6d6af6d6a16d6946d6876d67a6d66d6d6606d6546d6476d63,
        0xa6d62d6d6216d6146d6076d5fb6d5ef6d5e26d5d66d5c96d5bd6d5b16d5a56d5,
        0x996d58d6d5816d5756d5696d55d6d5516d5456d53a6d52e6d5226d5176d50b6d,
        0x5006d4f56d4e96d4de6d4d36d4c86d4bc6d4b16d4a66d49b6d4906d4856d47b6,
        0xd4706d4656d45a6d4506d4456d43a6d4306d4266d41b6d4116d4066d3fc6d3f2,
        0x6d3e86d3de6d3d46d3ca6d3c06d3b66d3ac6d3a26d3996d38f6d3856d37c6d37,
        0x26d3686d35f6d3566d34c6d3436d33a6d3316d3276d31e6d3156d30c6d3036d2,
        0xfa6d2f26d2e96d2e06d2d76d2cf6d2c66d2bd6d2b56d2ad6d2a46d29c6d2936d,
        0x28b6d2836d27b6d2736d26b6d2636d25b6d2536d24b6d2436d23b6d2346d22c6,
        0xd2256d21d6d2156d20e6d2076d1ff6d1f86d1f16d1ea6d1e26d1db6d1d46d1cd,
        0x6d1c66d1bf6d1b96d1b26d1ab6d1a46d19e6d1976d1916d18a6d1846d17d6d17,
        0x76d1716d16a6d1646d15e6d1586d1526d14c6d1466d1406d13a6d1356d12f6d1,
        0x296d1246d11e6d1196d1136d10e6d1086d1036d0fe6d0f96d0f36d0ee6d0e96d,
        0x0e46d0df6d0db6d0d66d0d16d0cc6d0c76d0c36d0be6d0ba6d0b56d0b16d0ac6,
        0xd0a86d0a46d0a06d09c6d0976d0936d08f6d08b6d0886d0846d0806d07c6d079,
        0x6d0756d0716d06e6d06a6d0676d0646d0606d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03a6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fd797f0797d5797ae7977a7973a796ed7969579631795c379549794c67943,
        0xa793a47930679260791b3791007904678f8678ec078df778d2978c5678b8078a,
        0xa8789cd788ef7880f7872e7864b78567784827839d782b7781d1780eb7800577,
        0xf2077e3b77d5677c7277b8f77aad779cc778eb7780c7772e77652775767749c7,
        0x73c3772ec77216771427706f76f9e76ece76dff76d3376c6776b9e76ad576a0f,
        0x7694a76886767c4767047664576587764cb7641176358762a1761eb761367608,
        0x375fd175f2175e7275dc575d1975c6e75bc575b1d75a76759d17592d7588a757,
        0xe875748756a97560b7556f754d375439753a07530875271751db75147750b375,
        0x02174f9074f0074e7074de274d5574cc974c3e74bb474b2a74aa274a1b749957,
        0x490f7488b74807747857470374682746027458374504744877440a7438e74313,
        0x7429974220741a77412f740b87404273fcc73f5773ee373e6f73dfd73d8b73d1,
        0x973ca873c3973bc973b5b73aed73a7f73a13739a77393b738d073866737fd737,
        0x947372b736c47365d735f6735907352b734c673461733fe7339a73338732d673,
        0x27473213731b273152730f3730947303572fd772f7a72f1d72ec072e6472e097,
        0x2dae72d5372cf972c9f72c4672bed72b9572b3d72ae572a8e72a37729e17298b,
        0x72936728e17288c72838727e5727917273e726ec7269972648725f6725a57255,
        0x572504724b47246572416723c7723797232a722dd7228f72242721f6721a9721,
        0x5d72112720c67207b7203171fe671f9c71f5271f0971ec071e7771e2f71de771,
        0xd9f71d5771d1071cc971c8271c3c71bf671bb071b6b71b2671ae171a9c71a587,
        0x1a14719d07198c7194971906718c4718817183f717fd717bc7177a71739716f8,
        0x716b87167771637715f7715b87157871539714fa714bc7147d7143f71401713c,
        0x471386713497130c712cf71293712567121a711df711a3711687112c710f1710,
        0xb77107c710427100870fce70f9470f5b70f2170ee870eaf70e7770e3e70e0670,
        0xdce70d9670d5f70d2770cf070cb970c8270c4b70c1570bde70ba870b7270b3d7,
        0x0b0770ad270a9d70a6870a33709fe709ca70995709617092d708fa708c670893,
        0x7085f7082c707f9707c7707947076270730706fe706cc7069a70668706377060,
        0x6705d5705a4705737054370512704e2704b2704827045270422703f3703c4703,
        0x94703657033670308702d9702ab7027c7024e70220701f2701c5701977016a70,
        0x13c7010f700e2700b5700897005c70030700036ffd76ffab6ff7f6ff536ff286,
        0xfefc6fed16fea66fe7b6fe506fe256fdfa6fdd06fda56fd7b6fd516fd276fcfd,
        0x6fcd36fca96fc806fc566fc2d6fc046fbdb6fbb26fb896fb606fb386fb0f6fae,
        0x76fabf6fa976fa6f6fa476fa1f6f9f86f9d06f9a96f9816f95a6f9336f90c6f8,
        0xe66f8bf6f8986f8726f84b6f8256f7ff6f7d96f7b36f78d6f7686f7426f71d6f,
        0x6f76f6d26f6ad6f6886f6636f63e6f6196f5f56f5d06f5ac6f5876f5636f53f6,
        0xf51b6f4f76f4d36f4b06f48c6f4696f4456f4226f3ff6f3dc6f3b96f3966f373,
        0x6f3506f32e6f30b6f2e96f2c76f2a46f2826f2606f23e6f21c6f1fb6f1d96f1b,
        0x86f1966f1756f1546f1326f1116f0f06f0cf6f0af6f08e6f06d6f04d6f02c6f0,
        0x0c6efec6efcc6efab6ef8c6ef6c6ef4c6ef2c6ef0c6eeed6eecd6eeae6ee8f6e,
        0xe706ee506ee316ee126edf46edd56edb66ed986ed796ed5b6ed3c6ed1e6ed006,
        0xece26ecc46eca66ec886ec6a6ec4c6ec2f6ec116ebf46ebd66ebb96eb9c6eb7f,
        0x6eb626eb456eb286eb0b6eaee6ead26eab56ea996ea7c6ea606ea446ea286ea0,
        0xb6e9ef6e9d36e9b86e99c6e9806e9646e9496e92d6e9126e8f76e8db6e8c06e8,
        0xa56e88a6e86f6e8546e8396e81f6e8046e7e96e7cf6e7b46e79a6e7806e7656e,
        0x74b6e7316e7176e6fd6e6e36e6c96e6b06e6966e67c6e6636e6496e6306e6176,
        0xe5fd6e5e46e5cb6e5b26e5996e5806e5676e54f6e5366e51d6e5056e4ec6e4d4,
        0x6e4bb6e4a36e48b6e4736e45b6e4436e42b6e4136e3fb6e3e36e3cc6e3b46e39,
        0xc6e3856e36d6e3566e33f6e3286e3106e2f96e2e26e2cb6e2b46e29e6e2876e2,
        0x706e2596e2436e22c6e2166e1ff6e1e96e1d36e1bd6e1a76e1906e17a6e1646e,
        0x14f6e1396e1236e10d6e0f86e0e26e0cd6e0b76e0a26e08c6e0776e0626e04d6,
        0xe0386e0236e00e6dff96dfe46dfcf6dfba6dfa66df916df7c6df686df546df3f,
        0x6df2b6df176df026deee6deda6dec66deb26de9e6de8a6de776de636de4f6de3,
        0xc6de286de156de016ddee6dddb6ddc76ddb46dda16dd8e6dd7b6dd686dd556dd,
        0x426dd2f6dd1d6dd0a6dcf76dce56dcd26dcc06dcad6dc9b6dc896dc766dc646d,
        0xc526dc406dc2e6dc1c6dc0a6dbf86dbe66dbd56dbc36dbb16dba06db8e6db7d6,
        0xdb6c6db5a6db496db386db266db156db046daf36dae26dad16dac06dab06da9f,
        0x6da8e6da7e6da6d6da5c6da4c6da3c6da2b6da1b6da0b6d9fa6d9ea6d9da6d9c,
        0xa6d9ba6d9aa6d99a6d98a6d97b6d96b6d95b6d94c6d93c6d92d6d91d6d90e6d8,
        0xfe6d8ef6d8e06d8d16d8c16d8b26d8a36d8946d8856d8766d8686d8596d84a6d,
        0x83b6d82d6d81e6d8106d8016d7f36d7e46d7d66d7c86d7ba6d7ab6d79d6d78f6,
        0xd7816d7736d7656d7576d74a6d73c6d72e6d7216d7136d7056d6f86d6eb6d6dd,
        0x6d6d06d6c26d6b56d6a86d69b6d68e6d6816d6746d6676d65a6d64d6d6406d63,
        0x46d6276d61a6d60e6d6016d5f56d5e86d5dc6d5d06d5c36d5b76d5ab6d59f6d5,
        0x936d5876d57b6d56f6d5636d5576d54b6d5406d5346d5286d51d6d5116d5066d,
        0x4fa6d4ef6d4e46d4d86d4cd6d4c26d4b76d4ac6d4a16d4966d48b6d4806d4756,
        0xd46a6d4606d4556d44a6d4406d4356d42b6d4206d4166d40c6d4016d3f76d3ed,
        0x6d3e36d3d96d3cf6d3c56d3bb6d3b16d3a76d39d6d3946d38a6d3806d3776d36,
        0xd6d3646d35a6d3516d3486d33e6d3356d32c6d3236d31a6d3116d3086d2ff6d2,
        0xf66d2ed6d2e46d2dc6d2d36d2ca6d2c26d2b96d2b16d2a86d2a06d2986d28f6d,
        0x2876d27f6d2776d26f6d2676d25f6d2576d24f6d2476d23f6d2386d2306d2286,
        0xd2216d2196d2126d20a6d2036d1fc6d1f46d1ed6d1e66d1df6d1d86d1d16d1ca,
        0x6d1c36d1bc6d1b56d1ae6d1a86d1a16d19a6d1946d18d6d1876d1806d17a6d17,
        0x46d16e6d1676d1616d15b6d1556d14f6d1496d1436d13d6d1386d1326d12c6d1,
        0x266d1216d11b6d1166d1106d10b6d1066d1006d0fb6d0f66d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d86d0d36d0cf6d0ca6d0c56d0c16d0bc6d0b86d0b36d0af6d0aa6,
        0xd0a66d0a26d09e6d09a6d0956d0916d08d6d08a6d0866d0826d07e6d07a6d077,
        0x6d0736d0706d06c6d0696d0656d0626d05f6d05c6d0586d0556d0526d04f6d04,
        0xc6d0496d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d02f6d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 198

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
        checkHeight grid (reachTick 148 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 198 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 198 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 198 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 198 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 198 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 198 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P198
