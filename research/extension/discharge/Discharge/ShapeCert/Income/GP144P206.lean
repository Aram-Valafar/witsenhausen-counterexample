import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7e57b7957b7127b65e7b57c7b4747b3437b1f47b0897af047ad6c7abc,
        0x57aa127a8547a68e7a4c57a2fa7a12f79f6379d9979bd379a117985379699794,
        0xe5793387918f78fed78e5078cba78b2b789a27881f786a37852c783bb7825178,
        0x0ec77f8e77e3477ce077b9177a4977905777c57768b7755677425772f9771d17,
        0x70ae76f8f76e7476d5d76c4a76b3b76a2f769287682376723766257652b76435,
        0x7634176250761637607875f9075eab75dc975ce975c0d75b3275a5a75985758b,
        0x2757e175713756477557d754b6753f07532d7526b751ac750ee7503374f7974e,
        0xc174e0b74d5774ca474bf474b4474a97749eb7494174898747f17474b746a774,
        0x60474563744c37442574388742ec74251741b8741207408a73ff473f6073ecd7,
        0x3e3b73daa73d1b73c8c73bff73b7373ae873a5e739d57394d738c57383f737ba,
        0x73736736b373631735b07352f734b073432733b473337732bb73240731c67314,
        0xc730d47305c72fe572f6f72ef972e8572e1172d9d72d2b72cb972c4872bd872b,
        0x6872af972a8b72a1e729b172944728d97286e728047279a72731726c87266172,
        0x5f9725937252d724c772462723fe7239a72337722d47227272211721b07214f7,
        0x20ef720907203171fd371f7571f1771eba71e5e71e0271da771d4c71cf171c97,
        0x71c3d71be471b8c71b3371adb71a8471a2d719d7719817192b718d6718817182,
        0xd717d97178571732716df7168d7163b715e97159871547714f6714a671457714,
        0x07713b87136a7131b712ce7128071233711e6711997114d71101710b67106b71,
        0x02070fd570f8b70f4170ef870eae70e6570e1d70dd570d8d70d4570cfe70cb67,
        0x0c7070c2970be370b9d70b5770b1270acd70a8870a4470a00709bc7097870935,
        0x708f2708af7086c7082a707e8707a67076570724706e3706a27066170621705e,
        0x1705a17056270523704e4704a57046670428703ea703ac7036f70331702f4702,
        0xb77027b7023e70202701c67018a7014f70114700d87009e70063700286ffee6f,
        0xfb46ff7a6ff416ff076fece6fe956fe5c6fe246fdeb6fdb36fd7b6fd436fd0c6,
        0xfcd46fc9d6fc666fc2f6fbf96fbc26fb8c6fb566fb206faeb6fab56fa806fa4b,
        0x6fa166f9e16f9ac6f9786f9446f90f6f8dc6f8a86f8746f8416f80e6f7db6f7a,
        0x86f7756f7436f7106f6de6f6ac6f67a6f6496f6176f5e66f5b46f5836f5536f5,
        0x226f4f16f4c16f4916f4606f4306f4016f3d16f3a26f3726f3436f3146f2e56f,
        0x2b66f2886f2596f22b6f1fd6f1cf6f1a16f1736f1466f1186f0eb6f0be6f0916,
        0xf0646f0376f00b6efde6efb26ef866ef5a6ef2e6ef026eed66eeab6ee7f6ee54,
        0x6ee296edfe6edd36eda96ed7e6ed546ed296ecff6ecd56ecab6ec816ec576ec2,
        0xe6ec046ebdb6ebb26eb896eb606eb376eb0e6eae66eabd6ea956ea6d6ea456ea,
        0x1d6e9f56e9cd6e9a56e97e6e9566e92f6e9086e8e16e8ba6e8936e86c6e8466e,
        0x81f6e7f96e7d26e7ac6e7866e7606e73a6e7156e6ef6e6ca6e6a46e67f6e65a6,
        0xe6356e6106e5eb6e5c66e5a16e57d6e5586e5346e5106e4eb6e4c76e4a46e480,
        0x6e45c6e4386e4156e3f16e3ce6e3ab6e3886e3656e3426e31f6e2fc6e2d96e2b,
        0x76e2946e2726e2506e22e6e20c6e1ea6e1c86e1a66e1846e1636e1416e1206e0,
        0xff6e0dd6e0bc6e09b6e07a6e0596e0396e0186dff76dfd76dfb76df966df766d,
        0xf566df366df166def66ded66deb76de976de786de586de396de1a6ddfa6dddb6,
        0xddbc6dd9d6dd7f6dd606dd416dd236dd046dce66dcc76dca96dc8b6dc6d6dc4f,
        0x6dc316dc136dbf66dbd86dbba6db9d6db806db626db456db286db0b6daee6dad,
        0x16dab46da976da7a6da5e6da416da256da086d9ec6d9d06d9b46d9986d97c6d9,
        0x606d9446d9286d90d6d8f16d8d56d8ba6d89f6d8836d8686d84d6d8326d8176d,
        0x7fc6d7e16d7c66d7ac6d7916d7766d75c6d7416d7276d70d6d6f36d6d96d6be6,
        0xd6a46d68b6d6716d6576d63d6d6246d60a6d5f16d5d76d5be6d5a56d58b6d572,
        0x6d5596d5406d5276d50e6d4f66d4dd6d4c46d4ac6d4936d47b6d4626d44a6d43,
        0x26d41a6d4026d3e96d3d16d3ba6d3a26d38a6d3726d35b6d3436d32c6d3146d2,
        0xfd6d2e56d2ce6d2b76d2a06d2896d2726d25b6d2446d22d6d2176d2006d1e96d,
        0x1d36d1bc6d1a66d1906d1796d1636d14d6d1376d1216d10b6d0f56d0df6d0ca6,
        0xd0b46d09e6d0896d0736d05e6d0486d0336d01e6d0086cff36cfde6cfc96cfb4,
        0x6cf9f6cf8a6cf766cf616cf4c6cf386cf236cf0f6cefa6cee66ced26cebd6cea,
        0x96ce956ce816ce6d6ce596ce456ce316ce1e6ce0a6cdf66cde36cdcf6cdbc6cd,
        0xa86cd956cd826cd6f6cd5b6cd486cd356cd226cd0f6ccfc6ccea6ccd76ccc46c,
        0xcb16cc9f6cc8c6cc7a6cc676cc556cc436cc316cc1e6cc0c6cbfa6cbe86cbd66,
        0xcbc46cbb26cba16cb8f6cb7d6cb6c6cb5a6cb486cb376cb266cb146cb036caf2,
        0x6cae16cacf6cabe6caad6ca9c6ca8b6ca7b6ca6a6ca596ca486ca386ca276ca1,
        0x76ca066c9f66c9e56c9d56c9c56c9b56c9a56c9956c9856c9756c9656c9556c9,
        0x456c9356c9266c9166c9066c8f76c8e76c8d86c8c86c8b96c8aa6c89b6c88b6c,
        0x87c6c86d6c85e6c84f6c8406c8326c8236c8146c8056c7f76c7e86c7da6c7cb6,
        0xc7bd6c7ae6c7a06c7926c7846c7766c7676c7596c74b6c73d6c7306c7226c714,
        0x6c7066c6f96c6eb6c6dd6c6d06c6c26c6b56c6a86c69a6c68d6c6806c6736c66,
        0x56c6586c64b6c63e6c6326c6256c6186c60b6c5ff6c5f26c5e56c5d96c5cc6c5,
        0xc06c5b36c5a76c59b6c58f6c5826c5766c56a6c55e6c5526c5466c53a6c52f6c,
        0x5236c5176c50c6c5006c4f46c4e96c4dd6c4d26c4c76c4bb6c4b06c4a56c49a6,
        0xc48f6c4846c4796c46e6c4636c4586c44d6c4436c4386c42d6c4236c4186c40e,
        0x6c4036c3f96c3ee6c3e46c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xa6c3806c3776c36d6c3636c35a6c3506c3476c33d6c3346c32b6c3226c3186c3,
        0x0f6c3066c2fd6c2f46c2eb6c2e26c2d96c2d16c2c86c2bf6c2b76c2ae6c2a56c,
        0x29d6c2956c28c6c2846c27c6c2736c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2336c22c6c2246c21c6c2156c20d6c2066c1fe6c1f76c1f06c1e86c1e16c1da,
        0x6c1d36c1cc6c1c56c1be6c1b76c1b06c1a96c1a26c19c6c1956c18e6c1886c18,
        0x16c17b6c1746c16e6c1686c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12c6c1266c1206c11b6c1156c1106c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0eb6c0e56c0e06c0dc6c0d76c0d26c0cd6c0c86c0c36c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0976c0936c08f6c08b6c0876c0836c0806c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0256c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7f37b7bd7b7537b6b87b5ec7b4f77b3da7b29a7b13c7afc47ae367ac967aae,
        0x97a9307a76e7a5a67a3dc7a2117a04679e7b79cb379aef7992f79773795bc794,
        0x0c79261790bb78f1c78d8378bf078a64788de7875f785e578472783047819d78,
        0x03b77edf77d8877c3777aeb779a57786377727775ef774bc7738e772647713e7,
        0x701d76f0076de876cd376bc176ab4769aa768a5767a2766a3765a7764af763ba,
        0x762c8761d9760ec7600375f1d75e3975d5975c7a75b9f75ac6759ef7591b7584,
        0x97577a756ad755e275519754527538e752cb7520b7514d7509074fd574f1d74e,
        0x6674db174cfd74c4c74b9c74aed74a4174996748ec748447479e746f97465674,
        0x5b37451374474743d6743397429e742057416c740d57403f73faa73f1673e847,
        0x3df273d6273cd373c4673bb973b2d73aa273a19739907390973882737fd73778,
        0x736f573672735f07356f734f073471733f373375732f97327d73203731897311,
        0x0730987302072faa72f3472ebf72e4a72dd772d6472cf272c8172c1072ba072b,
        0x3172ac272a54729e77297a7290e728a372839727cf72765726fc726947262d72,
        0x5c672560724fa7249572430723cc7236972306722a372241721e07217f7211f7,
        0x20c0720607200271fa471f4671ee971e8c71e3071dd471d7971d1e71cc471c6a,
        0x71c1171bb871b5f71b0771ab071a5971a02719ac7195671900718ab718577180,
        0x2717af7175b71708716b67166471612715c07156f7151f714ce7147e7142f713,
        0xe07139171342712f4712a7712597120c711c07117371127710db710907104570,
        0xffa70fb070f6670f1c70ed370e8a70e4170df970db170d6970d2170cda70c937,
        0x0c4c70c0670bc070b7a70b3570af070aab70a6670a22709de7099a7095670913,
        0x708d07088e7084b70809707c7707857074470703706c2706827064170601705c,
        0x1705827054270503704c4704867044770409703cb7038d7035070313702d6702,
        0x997025d70220701e4701a87016d70131700f6700bb70080700467000b6ffd16f,
        0xf976ff5e6ff246feeb6feb26fe796fe406fe086fdcf6fd976fd5f6fd286fcf06,
        0xfcb96fc826fc4b6fc146fbde6fba76fb716fb3b6fb056fad06fa9a6fa656fa30,
        0x6f9fb6f9c66f9926f95e6f9296f8f66f8c26f88e6f85b6f8276f7f46f7c16f78,
        0xf6f75c6f7296f6f76f6c56f6936f6616f6306f5fe6f5cd6f59c6f56b6f53a6f5,
        0x096f4d96f4a96f4786f4486f4196f3e96f3b96f38a6f35b6f32b6f2fd6f2ce6f,
        0x29f6f2716f2426f2146f1e66f1b86f18a6f15d6f12f6f1026f0d46f0a76f07a6,
        0xf04e6f0216eff46efc86ef9c6ef706ef446ef186eeec6eec16ee956ee6a6ee3f,
        0x6ee146ede96edbe6ed936ed696ed3e6ed146ecea6ecc06ec966ec6c6ec436ec1,
        0x96ebf06ebc66eb9d6eb746eb4b6eb236eafa6ead16eaa96ea816ea596ea316ea,
        0x096e9e16e9b96e9916e96a6e9436e91b6e8f46e8cd6e8a66e8806e8596e8326e,
        0x80c6e7e66e7bf6e7996e7736e74d6e7276e7026e6dc6e6b76e6916e66c6e6476,
        0xe6226e5fd6e5d86e5b46e58f6e56a6e5466e5226e4fe6e4d96e4b56e4926e46e,
        0x6e44a6e4276e4036e3e06e3bc6e3996e3766e3536e3306e30d6e2eb6e2c86e2a,
        0x66e2836e2616e23f6e21d6e1fb6e1d96e1b76e1956e1746e1526e1316e10f6e0,
        0xee6e0cd6e0ac6e08b6e06a6e0496e0286e0086dfe76dfc76dfa66df866df666d,
        0xf466df266df066dee66dec66dea76de876de686de486de296de0a6ddeb6ddcc6,
        0xddad6dd8e6dd6f6dd516dd326dd136dcf56dcd76dcb86dc9a6dc7c6dc5e6dc40,
        0x6dc226dc046dbe76dbc96dbac6db8e6db716db546db366db196dafc6dadf6dac,
        0x26daa66da896da6c6da506da336da176d9fa6d9de6d9c26d9a66d98a6d96e6d9,
        0x526d9366d91a6d8ff6d8e36d8c86d8ac6d8916d8766d85a6d83f6d8246d8096d,
        0x7ee6d7d46d7b96d79e6d7846d7696d74f6d7346d71a6d7006d6e66d6cb6d6b16,
        0xd6986d67e6d6646d64a6d6306d6176d5fd6d5e46d5cb6d5b16d5986d57f6d566,
        0x6d54d6d5346d51b6d5026d4e96d4d16d4b86d49f6d4876d46f6d4566d43e6d42,
        0x66d40e6d3f56d3dd6d3c66d3ae6d3966d37e6d3666d34f6d3376d3206d3086d2,
        0xf16d2da6d2c36d2ab6d2946d27d6d2666d2506d2396d2226d20b6d1f56d1de6d,
        0x1c86d1b16d19b6d1856d16e6d1586d1426d12c6d1166d1006d0ea6d0d46d0bf6,
        0xd0a96d0936d07e6d0686d0536d03e6d0286d0136cffe6cfe96cfd46cfbf6cfaa,
        0x6cf956cf806cf6b6cf576cf426cf2d6cf196cf056cef06cedc6cec86ceb36ce9,
        0xf6ce8b6ce776ce636ce4f6ce3b6ce286ce146ce006cded6cdd96cdc66cdb26cd,
        0x9f6cd8b6cd786cd656cd526cd3f6cd2c6cd196cd066ccf36cce06cccd6ccbb6c,
        0xca86cc966cc836cc716cc5e6cc4c6cc3a6cc276cc156cc036cbf16cbdf6cbcd6,
        0xcbbb6cba96cb986cb866cb746cb636cb516cb406cb2e6cb1d6cb0c6cafa6cae9,
        0x6cad86cac76cab66caa56ca946ca836ca726ca616ca516ca406ca306ca1f6ca0,
        0xe6c9fe6c9ee6c9dd6c9cd6c9bd6c9ad6c99d6c98d6c97d6c96d6c95d6c94d6c9,
        0x3d6c92d6c91e6c90e6c8ff6c8ef6c8e06c8d06c8c16c8b26c8a26c8936c8846c,
        0x8756c8666c8576c8486c8396c82a6c81b6c80d6c7fe6c7f06c7e16c7d26c7c46,
        0xc7b66c7a76c7996c78b6c77d6c76e6c7606c7526c7446c7366c7296c71b6c70d,
        0x6c6ff6c6f26c6e46c6d76c6c96c6bc6c6ae6c6a16c6946c6866c6796c66c6c65,
        0xf6c6526c6456c6386c62b6c61e6c6126c6056c5f86c5ec6c5df6c5d36c5c66c5,
        0xba6c5ad6c5a16c5956c5896c57c6c5706c5646c5586c54c6c5406c5356c5296c,
        0x51d6c5116c5066c4fa6c4ef6c4e36c4d86c4cc6c4c16c4b66c4ab6c49f6c4946,
        0xc4896c47e6c4736c4686c45d6c4536c4486c43d6c4336c4286c41d6c4136c408,
        0x6c3fe6c3f46c3e96c3df6c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x56c37b6c3726c3686c35f6c3556c34c6c3426c3396c32f6c3266c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cc6c2c46c2bb6c2b26c2aa6c2a16c,
        0x2996c2906c2886c2806c2776c26f6c2676c25f6c2576c24f6c2476c23f6c2376,
        0xc2306c2286c2206c2196c2116c2096c2026c1fb6c1f36c1ec6c1e56c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a66c19f6c1986c1926c18b6c1846c17,
        0xe6c1786c1716c16b6c1656c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2f6c1296c1236c11d6c1186c1126c10d6c1076c1026c0fd6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0cb6c0c66c0c16c0bd6c0b86c0b36c0af6,
        0xc0ab6c0a66c0a26c09e6c09a6c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 206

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
        checkHeight grid (reachTick 144 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 206 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 206 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 206 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 206 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 206 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 206 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P206
