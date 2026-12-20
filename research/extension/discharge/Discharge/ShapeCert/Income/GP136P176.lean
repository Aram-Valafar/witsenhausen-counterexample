import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P176

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000073ffe73ffa73ff273fe773fd973fc873fb473f9d73f8373f6773f4773f2,
        0x473eff73ed673eab73e7e73e4d73e1a73de573dac73d7273d3573cf673cb473c,
        0x7073c2b73be273b9873b4c73afe73aae73a5c73a08739b37395c73903738a973,
        0x84e737f17379273732736d17366f7360c735a773542734db734747340b733a27,
        0x3338732cd73261731f5731887311a730ac7303d72fce72f5e72eee72e7d72e0c,
        0x72d9b72d2972cb772c4572bd372b6072aee72a7b72a087299572922728ae7283,
        0xb727c872755726e17266e725fb7258872515724a27242f723bd7234a722d8722,
        0x66721f472182721107209f7202d71fbd71f4c71edb71e6b71dfb71d8c71d1c71,
        0xcad71c3e71bd071b6171af471a8671a19719ac7193f718d371867717fb717907,
        0x1725716ba71650715e67157c71513714aa71441713d9713727130a712a37123c,
        0x711d6711707110a710a57104070fdb70f7770f1370eb070e4d70dea70d8870d2,
        0x670cc470c6370c0270ba270b4170ae270a8270a23709c47096670908708aa708,
        0x4d707f07079370737706db7068070625705ca7056f70515704bc704627040970,
        0x3b07035870300702a870251701fa701a37014c700f6700a17004b6fff66ffa16,
        0xff4d6fef96fea56fe526fdfe6fdac6fd596fd076fcb56fc636fc126fbc16fb70,
        0x6fb206fad06fa806fa316f9e26f9936f9446f8f66f8a86f85a6f80d6f7c06f77,
        0x36f7266f6da6f68e6f6426f5f76f5ac6f5616f5166f4cc6f4826f4386f3ef6f3,
        0xa56f35c6f3146f2cb6f2836f23b6f1f36f1ac6f1656f11e6f0d76f0916f04b6f,
        0x0056efbf6ef7a6ef346eeef6eeab6ee666ee226edde6ed9a6ed576ed146ecd16,
        0xec8e6ec4b6ec096ebc76eb856eb436eb026eac16ea806ea3f6e9ff6e9be6e97e,
        0x6e93e6e8ff6e8bf6e8806e8416e8026e7c46e7856e7476e7096e6cc6e68e6e65,
        0x16e6146e5d76e59a6e55d6e5216e4e56e4a96e46d6e4326e3f66e3bb6e3806e3,
        0x466e30b6e2d16e2976e25d6e2236e1e96e1b06e1766e13d6e1046e0cc6e0936e,
        0x05b6e0236dfeb6dfb36df7b6df446df0d6ded56de9f6de686de316ddfb6ddc56,
        0xdd8e6dd596dd236dced6dcb86dc836dc4d6dc196dbe46dbaf6db7b6db476db12,
        0x6dadf6daab6da776da446da106d9dd6d9aa6d9776d9456d9126d8e06d8ae6d87,
        0xb6d84a6d8186d7e66d7b56d7836d7526d7216d6f06d6bf6d68f6d65e6d62e6d5,
        0xfe6d5ce6d59e6d56e6d53f6d50f6d4e06d4b16d4826d4536d4246d3f56d3c76d,
        0x3986d36a6d33c6d30e6d2e06d2b36d2856d2586d22a6d1fd6d1d06d1a36d1766,
        0xd14a6d11d6d0f16d0c56d0996d06d6d0416d0156cfe96cfbe6cf926cf676cf3c,
        0x6cf116cee66cebb6ce916ce666ce3c6ce116cde76cdbd6cd936cd696cd406cd1,
        0x66ccec6ccc36cc9a6cc716cc486cc1f6cbf66cbcd6cba56cb7c6cb546cb2c6cb,
        0x046cadc6cab46ca8c6ca646ca3d6ca156c9ee6c9c76c9a06c9796c9526c92b6c,
        0x9046c8de6c8b76c8916c86a6c8446c81e6c7f86c7d26c7ad6c7876c7616c73c6,
        0xc7176c6f16c6cc6c6a76c6826c65d6c6396c6146c5ef6c5cb6c5a76c5826c55e,
        0x6c53a6c5166c4f26c4ce6c4ab6c4876c4646c4406c41d6c3fa6c3d76c3b46c39,
        0x16c36e6c34b6c3296c3066c2e46c2c16c29f6c27d6c25b6c2396c2176c1f56c1,
        0xd36c1b26c1906c16f6c14d6c12c6c10b6c0ea6c0c96c0a86c0876c0666c0466c,
        0x0256c0056bfe46bfc46bfa46bf846bf636bf436bf246bf046bee46bec46bea56,
        0xbe856be666be476be286be086bde96bdca6bdab6bd8d6bd6e6bd4f6bd316bd12,
        0x6bcf46bcd66bcb76bc996bc7b6bc5d6bc3f6bc216bc046bbe66bbc86bbab6bb8,
        0xd6bb706bb536bb356bb186bafb6bade6bac16baa56ba886ba6b6ba4f6ba326ba,
        0x166b9f96b9dd6b9c16b9a56b9886b96c6b9516b9356b9196b8fd6b8e26b8c66b,
        0x8ab6b88f6b8746b8596b83d6b8226b8076b7ec6b7d16b7b76b79c6b7816b7676,
        0xb74c6b7326b7176b6fd6b6e36b6c86b6ae6b6946b67a6b6606b6476b62d6b613,
        0x6b5f96b5e06b5c66b5ad6b5946b57a6b5616b5486b52f6b5166b4fd6b4e46b4c,
        0xb6b4b36b49a6b4816b4696b4506b4386b4206b4076b3ef6b3d76b3bf6b3a76b3,
        0x8f6b3776b35f6b3486b3306b3186b3016b2e96b2d26b2bb6b2a36b28c6b2756b,
        0x25e6b2476b2306b2196b2026b1eb6b1d56b1be6b1a86b1916b17b6b1646b14e6,
        0xb1386b1216b10b6b0f56b0df6b0c96b0b36b09e6b0886b0726b05c6b0476b031,
        0x6b01c6b0076aff16afdc6afc76afb26af9c6af876af736af5e6af496af346af1,
        0xf6af0b6aef66aee16aecd6aeb96aea46ae906ae7c6ae686ae536ae3f6ae2b6ae,
        0x176ae046adf06addc6adc86adb56ada16ad8d6ad7a6ad676ad536ad406ad2d6a,
        0xd1a6ad066acf36ace06accd6acbb6aca86ac956ac826ac706ac5d6ac4a6ac386,
        0xac266ac136ac016abef6abdc6abca6abb86aba66ab946ab826ab706ab5f6ab4d,
        0x6ab3b6ab2a6ab186ab076aaf56aae46aad26aac16aab06aa9f6aa8d6aa7c6aa6,
        0xb6aa5a6aa4a6aa396aa286aa176aa076a9f66a9e56a9d56a9c46a9b46a9a46a9,
        0x936a9836a9736a9636a9536a9436a9336a9236a9136a9036a8f46a8e46a8d46a,
        0x8c56a8b56a8a66a8966a8876a8786a8686a8596a84a6a83b6a82c6a81d6a80e6,
        0xa7ff6a7f06a7e26a7d36a7c46a7b66a7a76a7996a78a6a77c6a76d6a75f6a751,
        0x6a7436a7356a7276a7196a70b6a6fd6a6ef6a6e16a6d36a6c66a6b86a6aa6a69,
        0xd6a68f6a6826a6756a6676a65a6a64d6a6406a6336a6266a6196a60c6a5ff6a5,
        0xf26a5e56a5d86a5cc6a5bf6a5b36a5a66a59a6a58d6a5816a5746a5686a55c6a,
        0x5506a5446a5386a52c6a5206a5146a5086a4fc6a4f16a4e56a4d96a4ce6a4c26,
        0xa4b76a4ab6a4a06a4956a4896a47e6a4736a4686a45d6a4526a4476a43c6a431,
        0x6a4276a41c6a4116a4076a3fc6a3f26a3e76a3dd6a3d26a3c86a3be6a3b46a3a,
        0x96a39f6a3956a38b6a3816a3786a36e6a3646a35a6a3516a3476a33d6a3346a3,
        0x2a6a3216a3186a30e6a3056a2fc6a2f36a2ea6a2e16a2d86a2cf6a2c66a2bd6a,
        0x2b46a2ac6a2a36a29a6a2926a2896a2816a2786a2706a2686a2606a2576a24f6,
        0xa2476a23f6a2376a22f6a2276a2206a2186a2106a2096a2016a1f96a1f26a1ea,
        0x6a1e36a1dc6a1d46a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a1956a18,
        0xf6a1886a1816a17b6a1746a16e6a1676a1616a15b6a1556a14e6a1486a1426a1,
        0x3c6a1366a1306a12a6a1256a11f6a1196a1146a10e6a1086a1036a0fe6a0f86a,
        0x0f36a0ee6a0e86a0e36a0de6a0d96a0d46a0cf6a0ca6a0c66a0c16a0bc6a0b76,
        0xa0b36a0ae6a0aa6a0a56a0a16a09d6a0996a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06e6a06a6a0666a0636a0606a05c6a0596a0566a05,
        0x36a0506a04c6a04a6a0476a0446a0416a03e6a03b6a0396a0366a0346a0316a0,
        0x2f6a02c6a02a6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0186a0176a,
        0x0156a0136a0126a0106a00f6a00e6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x73fff73ffc73ff673fed73fe073fd173fbe73fa973f9073f7573f5773f3573f1,
        0x173eeb73ec173e9473e6573e3473dff73dc973d8f73d5473d1573cd573c9273c,
        0x4d73c0673bbd73b7273b2573ad673a8573a32739de7398773930738d67387b73,
        0x81f737c17376273702736a07363d735d9735747350e734a77343f733d67336d7,
        0x3302732977322b731be73151730e3730747300572f9672f2672eb572e4572dd3,
        0x72d6272cf072c7e72c0c72b9972b2772ab472a41729ce7295b728e8728757280,
        0x17278e7271b726a872634725c17254e724db72468723f672383723117229e722,
        0x2c721ba72149720d77206671ff571f8471f1371ea371e3371dc371d5471ce471,
        0xc7571c0771b9871b2a71abd71a4f719e271975719097189c71831717c57175a7,
        0x16ef716857161b715b171547714de714767140d713a57133e712d67126f71209,
        0x711a37113d710d7710727100e70fa970f4570ee270e7e70e1b70db970d5770cf,
        0x570c9370c3270bd270b7170b1170ab270a52709f47099570937708d97087c708,
        0x1e707c27076570709706ae70652705f77059d70542704e87048f70435703dd70,
        0x3847032c702d47027c70225701ce7017870121700cb70076700216ffcc6ff776,
        0xff236fecf6fe7b6fe286fdd56fd826fd306fcde6fc8c6fc3b6fbea6fb996fb48,
        0x6faf86faa86fa586fa096f9ba6f96b6f91d6f8cf6f8816f8336f7e66f7996f74,
        0xd6f7006f6b46f6686f61d6f5d16f5866f53b6f4f16f4a76f45d6f4136f3ca6f3,
        0x816f3386f2ef6f2a76f25f6f2176f1d06f1886f1416f0fa6f0b46f06e6f0286e,
        0xfe26ef9c6ef576ef126eecd6ee896ee446ee006edbc6ed796ed356ecf26ecaf6,
        0xec6d6ec2a6ebe86eba66eb646eb236eae16eaa06ea606ea1f6e9de6e99e6e95e,
        0x6e91f6e8df6e8a06e8616e8226e7e36e7a56e7666e7286e6ea6e6ad6e66f6e63,
        0x26e5f56e5b86e57c6e53f6e5036e4c76e48b6e4506e4146e3d96e39e6e3636e3,
        0x286e2ee6e2b46e2796e2406e2066e1cc6e1936e15a6e1216e0e86e0af6e0776e,
        0x03f6e0076dfcf6df976df606df286def16deba6de836de4c6de166dde06dda96,
        0xdd736dd3e6dd086dcd26dc9d6dc686dc336dbfe6dbca6db956db616db2d6daf8,
        0x6dac56da916da5d6da2a6d9f76d9c46d9916d95e6d92b6d8f96d8c76d8946d86,
        0x26d8316d7ff6d7cd6d79c6d76b6d73a6d7096d6d86d6a76d6776d6466d6166d5,
        0xe66d5b66d5866d5566d5276d4f86d4c86d4996d46a6d43b6d40d6d3de6d3b06d,
        0x3816d3536d3256d2f76d2c96d29c6d26e6d2416d2146d1e76d1ba6d18d6d1606,
        0xd1346d1076d0db6d0af6d0836d0576d02b6cfff6cfd36cfa86cf7d6cf516cf26,
        0x6cefb6ced16cea66ce7b6ce516ce266cdfc6cdd26cda86cd7e6cd546cd2b6cd0,
        0x16ccd86ccae6cc856cc5c6cc336cc0a6cbe26cbb96cb916cb686cb406cb186ca,
        0xf06cac86caa06ca786ca516ca296ca026c9da6c9b36c98c6c9656c93e6c9176c,
        0x8f16c8ca6c8a46c87e6c8576c8316c80b6c7e56c7bf6c79a6c7746c74f6c7296,
        0xc7046c6df6c6ba6c6956c6706c64b6c6266c6026c5dd6c5b96c5946c5706c54c,
        0x6c5286c5046c4e06c4bd6c4996c4756c4526c42f6c40b6c3e86c3c56c3a26c37,
        0xf6c35d6c33a6c3176c2f56c2d26c2b06c28e6c26c6c24a6c2286c2066c1e46c1,
        0xc36c1a16c17f6c15e6c13d6c11b6c0fa6c0d96c0b86c0976c0776c0566c0356c,
        0x0156bff46bfd46bfb46bf946bf736bf536bf346bf146bef46bed46beb56be956,
        0xbe766be566be376be186bdf96bdda6bdbb6bd9c6bd7d6bd5f6bd406bd226bd03,
        0x6bce56bcc66bca86bc8a6bc6c6bc4e6bc306bc126bbf56bbd76bbba6bb9c6bb7,
        0xf6bb616bb446bb276bb0a6baed6bad06bab36ba966ba796ba5d6ba406ba246ba,
        0x076b9eb6b9cf6b9b36b9966b97a6b95f6b9436b9276b90b6b8ef6b8d46b8b86b,
        0x89d6b8826b8666b84b6b8306b8156b7fa6b7df6b7c46b7a96b78f6b7746b7596,
        0xb73f6b7246b70a6b6f06b6d56b6bb6b6a16b6876b66d6b6536b63a6b6206b606,
        0x6b5ed6b5d36b5ba6b5a06b5876b56e6b5556b53c6b5226b50a6b4f16b4d86b4b,
        0xf6b4a66b48e6b4756b45d6b4446b42c6b4146b3fb6b3e36b3cb6b3b36b39b6b3,
        0x836b36b6b3546b33c6b3246b30d6b2f56b2de6b2c66b2af6b2986b2816b2696b,
        0x2526b23b6b2246b20e6b1f76b1e06b1c96b1b36b19c6b1866b16f6b1596b1436,
        0xb12c6b1166b1006b0ea6b0d46b0be6b0a86b0936b07d6b0676b0526b03c6b027,
        0x6b0116affc6afe76afd16afbc6afa76af926af7d6af686af536af3e6af2a6af1,
        0x56af006aeec6aed76aec36aeae6ae9a6ae866ae726ae5d6ae496ae356ae216ae,
        0x0d6adfa6ade66add26adbe6adab6ad976ad846ad706ad5d6ad4a6ad366ad236a,
        0xd106acfd6acea6acd76acc46acb16ac9e6ac8c6ac796ac666ac546ac416ac2f6,
        0xac1c6ac0a6abf86abe66abd36abc16abaf6ab9d6ab8b6ab796ab686ab566ab44,
        0x6ab326ab216ab0f6aafe6aaec6aadb6aaca6aab86aaa76aa966aa856aa746aa6,
        0x36aa526aa416aa306aa206aa0f6a9fe6a9ee6a9dd6a9cd6a9bc6a9ac6a99b6a9,
        0x8b6a97b6a96b6a95b6a94b6a93b6a92b6a91b6a90b6a8fb6a8ec6a8dc6a8cc6a,
        0x8bd6a8ad6a89e6a88f6a87f6a8706a8616a8526a8426a8336a8246a8156a8076,
        0xa7f86a7e96a7da6a7cb6a7bd6a7ae6a7a06a7916a7836a7756a7666a7586a74a,
        0x6a73c6a72e6a7206a7126a7046a6f66a6e86a6da6a6cc6a6bf6a6b16a6a46a69,
        0x66a6896a67b6a66e6a6616a6536a6466a6396a62c6a61f6a6126a6056a5f86a5,
        0xeb6a5df6a5d26a5c56a5b96a5ac6a5a06a5936a5876a57b6a56e6a5626a5566a,
        0x54a6a53e6a5326a5266a51a6a50e6a5026a4f66a4eb6a4df6a4d46a4c86a4bc6,
        0xa4b16a4a66a49a6a48f6a4846a4796a46e6a4636a4586a44d6a4426a4376a42c,
        0x6a4216a4176a40c6a4016a3f76a3ec6a3e26a3d76a3cd6a3c36a3b96a3ae6a3a,
        0x46a39a6a3906a3866a37c6a3736a3696a35f6a3556a34c6a3426a3396a32f6a3,
        0x266a31c6a3136a30a6a3016a2f76a2ee6a2e56a2dc6a2d36a2ca6a2c16a2b96a,
        0x2b06a2a76a29f6a2966a28e6a2856a27d6a2746a26c6a2646a25b6a2536a24b6,
        0xa2436a23b6a2336a22b6a2246a21c6a2146a20c6a2056a1fd6a1f66a1ee6a1e7,
        0x6a1df6a1d86a1d16a1ca6a1c36a1bb6a1b46a1ad6a1a76a1a06a1996a1926a18,
        0xb6a1856a17e6a1786a1716a16b6a1646a15e6a1586a1526a14b6a1456a13f6a1,
        0x396a1336a12d6a1286a1226a11c6a1166a1116a10b6a1066a1006a0fb6a0f56a,
        0x0f06a0eb6a0e66a0e16a0dc6a0d76a0d26a0cd6a0c86a0c36a0be6a0ba6a0b56,
        0xa0b16a0ac6a0a86a0a36a09f6a09b6a0966a0926a08e6a08a6a0866a0826a07e,
        0x6a07b6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05b6a0576a0546a05,
        0x16a04e6a04b6a0486a0456a0426a0406a03d6a03a6a0386a0356a0326a0306a0,
        0x2e6a02b6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0176a0166a,
        0x0146a0136a0116a0106a00e6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 176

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
        checkHeight grid (reachTick 136 176) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 136 176 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 176 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 176 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 176 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P176
