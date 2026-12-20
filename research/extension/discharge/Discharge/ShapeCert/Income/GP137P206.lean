import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7cc7b7337b63a7b4eb7b34f7b17a7af697ad357aae17a8777a5fe7a38,
        0x17a10079e8079c027998f79722794c27926b7901f78de078bae789877876b785,
        0x5c7835a7816277f7577d9377bbb779ef7782c77672774c37731b7717d76fe776,
        0xe5876cd376b54769dc7686c76703765a076443762ec7619c7605175f0c75dcc7,
        0x5c9275b5d75a2c75900757da756b7755997547f7536975257751497503f74f39,
        0x74e3674d3774c3b74b4274a4c7495a7486b7477f74696745af744cc743eb7430,
        0xc74231741587408173fad73edb73e0b73d3e73c7373baa73ae373a1f7395c738,
        0x9b737dd7372073665735ac734f57343f7338b732d9732297317a730cd7302272,
        0xf7872ecf72e2872d8372cdf72c3c72b9b72afb72a5d729c07292472889727f07,
        0x2758726c17262c725977250472472723e172351722c272235721a87211d72092,
        0x7200971f8071ef971e7271ded71d6871ce571c6271be071b5f71adf71a60719e,
        0x271964718e87186c717f171777716fe716857160d7159671520714ab71436713,
        0xc27134f712dc7126a711f97118871119710aa7103b70fcd70f6070ef470e8870,
        0xe1d70db270d4870cdf70c7670c0e70ba670b3f70ad970a7370a0d709a9709447,
        0x08e17087e7081b707b970757706f67069670636705d67057770519704bb7045d,
        0x70400703a470348702ec7029170236701dc7018270129700d0700777001f6ffc,
        0x86ff706ff1a6fec36fe6d6fe186fdc36fd6e6fd196fcc56fc726fc1f6fbcc6fb,
        0x7a6fb286fad66fa856fa346f9e36f9936f9436f8f46f8a56f8566f8076f7b96f,
        0x76c6f71e6f6d16f6846f6386f5ec6f5a06f5556f50a6f4bf6f4756f42b6f3e16,
        0xf3976f34e6f3056f2bd6f2746f22c6f1e56f19d6f1566f10f6f0c96f0826f03c,
        0x6eff76efb16ef6c6ef276eee36ee9f6ee5a6ee176edd36ed906ed4d6ed0a6ecc,
        0x86ec866ec446ec026ebc16eb7f6eb3e6eafe6eabd6ea7d6ea3d6e9fd6e9be6e9,
        0x7f6e9406e9016e8c26e8846e8466e8086e7ca6e78d6e7506e7136e6d66e69a6e,
        0x65d6e6216e5e56e5aa6e56e6e5336e4f86e4bd6e4836e4486e40e6e3d46e39a6,
        0xe3616e3276e2ee6e2b56e27d6e2446e20c6e1d36e19b6e1646e12c6e0f56e0bd,
        0x6e0866e0506e0196dfe26dfac6df766df406df0a6ded56de9f6de6a6de356de0,
        0x06ddcb6dd976dd636dd2e6dcfa6dcc76dc936dc5f6dc2c6dbf96dbc66db936db,
        0x606db2e6dafc6dac96da976da666da346da026d9d16d9a06d96f6d93e6d90d6d,
        0x8dc6d8ac6d87c6d84b6d81b6d7ec6d7bc6d78c6d75d6d72e6d6ff6d6d06d6a16,
        0xd6726d6446d6156d5e76d5b96d58b6d55d6d52f6d5026d4d56d4a76d47a6d44d,
        0x6d4206d3f46d3c76d39b6d36e6d3426d3166d2ea6d2be6d2936d2676d23c6d21,
        0x16d1e56d1bb6d1906d1656d13a6d1106d0e56d0bb6d0916d0676d03d6d0136cf,
        0xea6cfc06cf976cf6e6cf456cf1c6cef36ceca6cea16ce796ce506ce286ce006c,
        0xdd86cdb06cd886cd606cd386cd116ccea6ccc26cc9b6cc746cc4d6cc266cc006,
        0xcbd96cbb36cb8c6cb666cb406cb1a6caf46cace6caa86ca836ca5d6ca386ca12,
        0x6c9ed6c9c86c9a36c97e6c9596c9356c9106c8ec6c8c76c8a36c87f6c85b6c83,
        0x76c8136c7ef6c7cb6c7a86c7846c7616c73e6c71b6c6f76c6d46c6b26c68f6c6,
        0x6c6c64a6c6276c6056c5e26c5c06c59e6c57c6c55a6c5386c5176c4f56c4d36c,
        0x4b26c4906c46f6c44e6c42d6c40c6c3eb6c3ca6c3a96c3896c3686c3486c3276,
        0xc3076c2e76c2c76c2a76c2876c2676c2476c2286c2086c1e96c1c96c1aa6c18b,
        0x6c16b6c14c6c12d6c10e6c0f06c0d16c0b26c0946c0756c0576c0396c01a6bff,
        0xc6bfde6bfc06bfa26bf846bf676bf496bf2b6bf0e6bef16bed36beb66be996be,
        0x7c6be5f6be426be256be086bdeb6bdcf6bdb26bd966bd7a6bd5d6bd416bd256b,
        0xd096bced6bcd16bcb56bc996bc7e6bc626bc466bc2b6bc106bbf46bbd96bbbe6,
        0xbba36bb886bb6d6bb526bb376bb1c6bb026bae76bacd6bab26ba986ba7e6ba63,
        0x6ba496ba2f6ba156b9fb6b9e16b9c86b9ae6b9946b97b6b9616b9486b92f6b91,
        0x56b8fc6b8e36b8ca6b8b16b8986b87f6b8666b84e6b8356b81c6b8046b7eb6b7,
        0xd36b7bb6b7a26b78a6b7726b75a6b7426b72a6b7126b6fb6b6e36b6cb6b6b46b,
        0x69c6b6856b66e6b6566b63f6b6286b6116b5fa6b5e36b5cc6b5b56b59e6b5886,
        0xb5716b55a6b5446b52d6b5176b5016b4ea6b4d46b4be6b4a86b4926b47c6b466,
        0x6b4506b43b6b4256b40f6b3fa6b3e46b3cf6b3ba6b3a46b38f6b37a6b3656b35,
        0x06b33b6b3266b3116b2fc6b2e76b2d36b2be6b2a96b2956b2816b26c6b2586b2,
        0x446b22f6b21b6b2076b1f36b1df6b1cb6b1b86b1a46b1906b17c6b1696b1556b,
        0x1426b12f6b11b6b1086b0f56b0e26b0ce6b0bb6b0a86b0956b0836b0706b05d6,
        0xb04a6b0386b0256b0136b0006afee6afdb6afc96afb76afa56af936af816af6f,
        0x6af5d6af4b6af396af276af166af046aef26aee16aecf6aebe6aead6ae9b6ae8,
        0xa6ae796ae686ae576ae466ae356ae246ae136ae026adf16ade16add06adbf6ad,
        0xaf6ad9f6ad8e6ad7e6ad6e6ad5d6ad4d6ad3d6ad2d6ad1d6ad0d6acfd6aced6a,
        0xcde6acce6acbe6acaf6ac9f6ac8f6ac806ac716ac616ac526ac436ac346ac256,
        0xac156ac066abf86abe96abda6abcb6abbc6abae6ab9f6ab906ab826ab746ab65,
        0x6ab576ab486ab3a6ab2c6ab1e6ab106ab026aaf46aae66aad86aaca6aabd6aaa,
        0xf6aaa16aa946aa866aa796aa6b6aa5e6aa516aa436aa366aa296aa1c6aa0f6aa,
        0x026a9f56a9e86a9db6a9cf6a9c26a9b56a9a96a99c6a98f6a9836a9776a96a6a,
        0x95e6a9526a9466a9396a92d6a9216a9156a90a6a8fe6a8f26a8e66a8da6a8cf6,
        0xa8c36a8b86a8ac6a8a16a8956a88a6a87f6a8746a8686a85d6a8526a8476a83c,
        0x6a8316a8276a81c6a8116a8066a7fc6a7f16a7e76a7dc6a7d26a7c76a7bd6a7b,
        0x36a7a96a79f6a7946a78a6a7806a7776a76d6a7636a7596a74f6a7466a73c6a7,
        0x326a7296a7206a7166a70d6a7046a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a,
        0x6bb6a6b26a6aa6a6a16a6986a6906a6876a67f6a6766a66e6a6666a65d6a6556,
        0xa64d6a6456a63d6a6356a62d6a6256a61d6a6156a60e6a6066a5fe6a5f76a5ef,
        0x6a5e86a5e06a5d96a5d26a5cb6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x36a58c6a5856a57f6a5786a5716a56b6a5656a55e6a5586a5526a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5226a51c6a5166a5116a50b6a5056a5006a4fb6a,
        0x4f56a4f06a4eb6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b56a4b06a4ab6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47e6a47a6a4766a4726a46f6a46b6a4676a4646a4616a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4426a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7e67b77f7b6b67b5917b41a7b2617b06d7ae4a7ac057a9a67a7347a4b97a23,
        0xa79fba79d3b79ac379853795ed793917914078efb78cc278a967887578660784,
        0x577825a7806877e8177ca477ad27790a7774c77598773ec77249770af76f1d76,
        0xd9376c1176a9676922767b57664f764f07639676243760f575fad75e6b75d2e7,
        0x5bf675ac3759957586c75747756277550b753f3752df751cf750c374fbb74eb6,
        0x74db574cb874bbd74ac6749d3748e2747f47470a746227453d7445a7437b7429,
        0xe741c4740ec7401673f4373e7373da473cd873c0e73b4673a80739bd738fb738,
        0x3c7377e736c2736087355073499733e57333273281731d1731237307772fcc72,
        0xf2372e7b72dd572d3072c8d72beb72b4b72aac72a0e72971728d67283c727a47,
        0x270c72676725e17254d724bb72429723997230a7227b721ee72162720d77204d,
        0x71fc471f3c71eb571e2f71daa71d2671ca371c2171b9f71b1f71a9f71a21719a,
        0x371926718aa7182e717b47173a716c171649715d27155b714e571470713fc713,
        0x8871315712a371231711c171150710e1710727100470f9770f2a70ebe70e5270,
        0xde770d7d70d1370caa70c4270bda70b7270b0c70aa570a40709db70976709127,
        0x08af7084c707ea7078870727706c67066670606705a770548704ea7048c7042f,
        0x703d2703767031a702be7026370209701af70155700fc700a37004b6fff36ff9,
        0xc6ff456feee6fe986fe426fded6fd986fd446fcef6fc9c6fc486fbf56fba36fb,
        0x506faff6faad6fa5c6fa0b6f9bb6f96b6f91b6f8cc6f87d6f82f6f7e06f7926f,
        0x7456f6f86f6ab6f65e6f6126f5c66f57b6f52f6f4e46f49a6f4506f4066f3bc6,
        0xf3736f3296f2e16f2986f2506f2086f1c16f17a6f1336f0ec6f0a56f05f6f01a,
        0x6efd46ef8f6ef4a6ef056eec16ee7c6ee396edf56edb26ed6e6ed2c6ece96eca,
        0x76ec656ec236ebe16eba06eb5f6eb1e6eadd6ea9d6ea5d6ea1d6e9de6e99e6e9,
        0x5f6e9206e8e26e8a36e8656e8276e7e96e7ac6e76e6e7316e6f56e6b86e67b6e,
        0x63f6e6036e5c86e58c6e5516e5166e4db6e4a06e4666e42b6e3f16e3b76e37e6,
        0xe3446e30b6e2d26e2996e2606e2286e1f06e1b76e1806e1486e1106e0d96e0a2,
        0x6e06b6e0346dffe6dfc76df916df5b6df256deef6deba6de856de4f6de1b6dde,
        0x66ddb16dd7d6dd486dd146dce06dcad6dc796dc466dc126dbdf6dbac6db7a6db,
        0x476db156dae26dab06da7e6da4d6da1b6d9ea6d9b86d9876d9566d9256d8f56d,
        0x8c46d8946d8636d8336d8036d7d46d7a46d7756d7456d7166d6e76d6b86d6896,
        0xd65b6d62c6d5fe6d5d06d5a26d5746d5466d5196d4eb6d4be6d4916d4646d437,
        0x6d40a6d3dd6d3b16d3846d3586d32c6d3006d2d46d2a96d27d6d2526d2266d1f,
        0xb6d1d06d1a56d17a6d1506d1256d0fb6d0d06d0a66d07c6d0526d0286cfff6cf,
        0xd56cfac6cf826cf596cf306cf076cede6ceb66ce8d6ce646ce3c6ce146cdec6c,
        0xdc46cd9c6cd746cd4c6cd256ccfd6ccd66ccaf6cc886cc616cc3a6cc136cbec6,
        0xcbc66cb9f6cb796cb536cb2d6cb076cae16cabb6ca956ca706ca4a6ca256ca00,
        0x6c9da6c9b56c9916c96c6c9476c9226c8fe6c8d96c8b56c8916c86d6c8496c82,
        0x56c8016c7dd6c7ba6c7966c7736c74f6c72c6c7096c6e66c6c36c6a06c67d6c6,
        0x5b6c6386c6166c5f36c5d16c5af6c58d6c56b6c5496c5276c5066c4e46c4c36c,
        0x4a16c4806c45f6c43d6c41c6c3fb6c3db6c3ba6c3996c3796c3586c3386c3176,
        0xc2f76c2d76c2b76c2976c2776c2576c2376c2186c1f86c1d96c1b96c19a6c17b,
        0x6c15c6c13d6c11e6c0ff6c0e06c0c26c0a36c0856c0666c0486c0296c00b6bfe,
        0xd6bfcf6bfb16bf936bf766bf586bf3a6bf1d6beff6bee26bec56bea76be8a6be,
        0x6d6be506be336be176bdfa6bddd6bdc16bda46bd886bd6b6bd4f6bd336bd176b,
        0xcfb6bcdf6bcc36bca76bc8b6bc706bc546bc396bc1d6bc026bbe76bbcb6bbb06,
        0xbb956bb7a6bb5f6bb456bb2a6bb0f6baf46bada6babf6baa56ba8b6ba716ba56,
        0x6ba3c6ba226ba086b9ee6b9d56b9bb6b9a16b9886b96e6b9556b93b6b9226b90,
        0x96b8f06b8d66b8bd6b8a46b88c6b8736b85a6b8416b8296b8106b7f86b7df6b7,
        0xc76b7af6b7966b77e6b7666b74e6b7366b71e6b7076b6ef6b6d76b6c06b6a86b,
        0x6916b6796b6626b64b6b6336b61c6b6056b5ee6b5d76b5c06b5aa6b5936b57c6,
        0xb5666b54f6b5396b5226b50c6b4f66b4df6b4c96b4b36b49d6b4876b4716b45b,
        0x6b4466b4306b41a6b4056b3ef6b3da6b3c46b3af6b39a6b3846b36f6b35a6b34,
        0x56b3306b31b6b3066b2f26b2dd6b2c86b2b46b29f6b28b6b2766b2626b24e6b2,
        0x3a6b2256b2116b1fd6b1e96b1d56b1c26b1ae6b19a6b1866b1736b15f6b14c6b,
        0x1386b1256b1126b0fe6b0eb6b0d86b0c56b0b26b09f6b08c6b0796b0666b0546,
        0xb0416b02e6b01c6b0096aff76afe56afd26afc06afae6af9c6af8a6af786af66,
        0x6af546af426af306af1e6af0d6aefb6aeea6aed86aec76aeb56aea46ae936ae8,
        0x16ae706ae5f6ae4e6ae3d6ae2c6ae1b6ae0a6adfa6ade96add86adc86adb76ad,
        0xa76ad966ad866ad766ad656ad556ad456ad356ad256ad156ad056acf56ace56a,
        0xcd66acc66acb66aca76ac976ac886ac786ac696ac5a6ac4a6ac3b6ac2c6ac1d6,
        0xac0e6abff6abf06abe16abd26abc46abb56aba66ab986ab896ab7b6ab6c6ab5e,
        0x6ab506ab416ab336ab256ab176ab096aafb6aaed6aadf6aad16aac36aab66aaa,
        0x86aa9b6aa8d6aa7f6aa726aa656aa576aa4a6aa3d6aa306aa226aa156aa086a9,
        0xfb6a9ef6a9e26a9d56a9c86a9bb6a9af6a9a26a9966a9896a97d6a9706a9646a,
        0x9586a94c6a9406a9336a9276a91b6a90f6a9046a8f86a8ec6a8e06a8d56a8c96,
        0xa8bd6a8b26a8a66a89b6a8906a8846a8796a86e6a8636a8586a84d6a8426a837,
        0x6a82c6a8216a8166a80c6a8016a7f66a7ec6a7e16a7d76a7cd6a7c26a7b86a7a,
        0xe6a7a46a7996a78f6a7856a77b6a7726a7686a75e6a7546a74a6a7416a7376a7,
        0x2e6a7246a71b6a7116a7086a6ff6a6f66a6ed6a6e36a6da6a6d16a6c86a6c06a,
        0x6b76a6ae6a6a56a69d6a6946a68b6a6836a67a6a6726a66a6a6616a6596a6516,
        0xa6496a6416a6396a6316a6296a6216a6196a6116a60a6a6026a5fb6a5f36a5ec,
        0x6a5e46a5dd6a5d56a5ce6a5c76a5c06a5b96a5b26a5ab6a5a46a59d6a5966a58,
        0xf6a5896a5826a57b6a5756a56e6a5686a5616a55b6a5556a54f6a5486a5426a5,
        0x3c6a5366a5306a52a6a5256a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f36a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bc6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a4906a48b6a4876a4836a480,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45c6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 206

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
        checkHeight grid (reachTick 137 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 206 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 206 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 206 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 206 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 206 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P206
