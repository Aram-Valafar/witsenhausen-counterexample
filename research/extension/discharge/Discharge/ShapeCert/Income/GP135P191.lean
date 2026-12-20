import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bf677bd977ba977b6777b1277aad77a35779ae7791777872777bf7770,
        0x0776357755f7747e77395772a4771ac770ae76fa976e9f76d9276c8176b6c76a,
        0x567693d7682276707765ea764ce763b176295761797605e75f4475e2b75d1375,
        0xbfd75ae8759d5758c4757b4756a77559c754937538b75286751837508374f847,
        0x4e8874d8e74c9774ba174aae749bd748ce747e2746f77460f7452a7444674364,
        0x74285741a7740cc73ff273f1b73e4673d7273ca173bd273b0473a387396f738a,
        0x7737e07371c7365973598734d97341c73360732a5731ed731367308072fcc72f,
        0x1a72e6972dba72d0c72c5f72bb472b0b72a62729bb7291672871727ce7272d72,
        0x68c725ed7254f724b2724177237c722e37224b721b47211f7208a71ff671f647,
        0x1ed371e4271db371d2471c9771c0b71b7f71af571a6c719e37195c718d57184f,
        0x717cb71747716c471641715c071540714c071441713c371346712ca7124e711d,
        0x371159710e07106770ff070f7870f0270e8c70e1870da370d3070cbd70c4b70b,
        0xd970b6970af870a8970a1a709ac7093e708d170865707f97078e70723706b970,
        0x650705e77057f70517704b07044a703e47037e70319702b570251701ee7018b7,
        0x0129700c770065700056ffa46ff456fee56fe866fe286fdca6fd6d6fd106fcb3,
        0x6fc576fbfc6fba06fb466faec6fa926fa386f9df6f9876f92f6f8d76f8806f82,
        0x96f7d26f77c6f7266f6d16f67c6f6286f5d46f5806f52d6f4da6f4876f4356f3,
        0xe36f3916f3406f2ef6f29f6f24f6f1ff6f1b06f1616f1126f0c46f0766f0286e,
        0xfdb6ef8e6ef416eef56eea86ee5d6ee116edc66ed7b6ed316ece76ec9d6ec536,
        0xec0a6ebc16eb786eb306eae86eaa06ea596ea116e9ca6e9846e93d6e8f76e8b1,
        0x6e86c6e8276e7e26e79d6e7586e7146e6d06e68d6e6496e6066e5c36e5806e53,
        0xe6e4fc6e4ba6e4786e4376e3f66e3b56e3746e3346e2f46e2b46e2746e2346e1,
        0xf56e1b66e1776e1396e0fa6e0bc6e07e6e0416e0036dfc66df896df4c6df106d,
        0xed36de976de5b6de206dde46dda96dd6e6dd336dcf86dcbe6dc836dc496dc106,
        0xdbd66db9c6db636db2a6daf16dab86da806da486da106d9d86d9a06d9686d931,
        0x6d8fa6d8c36d88c6d8556d81f6d7e96d7b36d77d6d7476d7116d6dc6d6a76d67,
        0x26d63d6d6086d5d46d59f6d56b6d5376d5036d4d06d49c6d4696d4366d4036d3,
        0xd06d39d6d36a6d3386d3066d2d46d2a26d2706d23f6d20d6d1dc6d1ab6d17a6d,
        0x1496d1186d0e86d0b86d0876d0576d0276cff86cfc86cf996cf696cf3a6cf0b6,
        0xcedc6cead6ce7f6ce506ce226cdf46cdc66cd986cd6a6cd3d6cd0f6cce26ccb5,
        0x6cc886cc5b6cc2e6cc016cbd56cba86cb7c6cb506cb246caf86cacc6caa06ca7,
        0x56ca4a6ca1e6c9f36c9c86c99d6c9736c9486c91e6c8f36c8c96c89f6c8756c8,
        0x4b6c8216c7f86c7ce6c7a56c77c6c7526c7296c7016c6d86c6af6c6876c65e6c,
        0x6366c60e6c5e56c5bd6c5966c56e6c5466c51f6c4f76c4d06c4a96c4826c45b6,
        0xc4346c40d6c3e76c3c06c39a6c3736c34d6c3276c3016c2db6c2b56c2906c26a,
        0x6c2456c21f6c1fa6c1d56c1b06c18b6c1666c1416c11d6c0f86c0d46c0b06c08,
        0xb6c0676c0436c01f6bffb6bfd86bfb46bf916bf6d6bf4a6bf276bf036bee06be,
        0xbd6be9b6be786be556be336be106bdee6bdcc6bda96bd876bd656bd436bd226b,
        0xd006bcde6bcbd6bc9b6bc7a6bc596bc386bc176bbf66bbd56bbb46bb936bb736,
        0xbb526bb326bb116baf16bad16bab16ba916ba716ba516ba316ba126b9f26b9d2,
        0x6b9b36b9946b9756b9556b9366b9176b8f86b8da6b8bb6b89c6b87e6b85f6b84,
        0x16b8236b8046b7e66b7c86b7aa6b78c6b76f6b7516b7336b7166b6f86b6db6b6,
        0xbd6b6a06b6836b6666b6496b62c6b60f6b5f26b5d66b5b96b59c6b5806b5646b,
        0x5476b52b6b50f6b4f36b4d76b4bb6b49f6b4836b4676b44c6b4306b4156b3f96,
        0xb3de6b3c36b3a86b38d6b3726b3576b33c6b3216b3066b2ec6b2d16b2b76b29c,
        0x6b2826b2676b24d6b2336b2196b1ff6b1e56b1cb6b1b16b1986b17e6b1646b14,
        0xb6b1326b1186b0ff6b0e66b0cd6b0b36b09a6b0816b0696b0506b0376b01e6b0,
        0x066afed6afd56afbc6afa46af8c6af746af5c6af446af2c6af146aefc6aee46a,
        0xecc6aeb56ae9d6ae866ae6e6ae576ae3f6ae286ae116adfa6ade36adcc6adb56,
        0xad9e6ad876ad716ad5a6ad436ad2d6ad166ad006acea6acd36acbd6aca76ac91,
        0x6ac7b6ac656ac4f6ac396ac246ac0e6abf86abe36abcd6abb86aba26ab8d6ab7,
        0x86ab636ab4d6ab386ab236ab0e6aafa6aae56aad06aabb6aaa76aa926aa7e6aa,
        0x696aa556aa406aa2c6aa186aa046a9f06a9dc6a9c86a9b46a9a06a98c6a9796a,
        0x9656a9516a93e6a92a6a9176a9046a8f06a8dd6a8ca6a8b76a8a46a8916a87e6,
        0xa86b6a8586a8456a8336a8206a80d6a7fb6a7e86a7d66a7c46a7b16a79f6a78d,
        0x6a77b6a7696a7576a7456a7336a7216a7106a6fe6a6ec6a6db6a6c96a6b86a6a,
        0x66a6956a6836a6726a6616a6506a63f6a62e6a61d6a60c6a5fb6a5ea6a5da6a5,
        0xc96a5b86a5a86a5976a5876a5766a5666a5566a5466a5366a5256a5156a5056a,
        0x4f56a4e66a4d66a4c66a4b66a4a76a4976a4876a4786a4696a4596a44a6a43b6,
        0xa42b6a41c6a40d6a3fe6a3ef6a3e06a3d16a3c26a3b46a3a56a3966a3886a379,
        0x6a36b6a35c6a34e6a3406a3316a3236a3156a3076a2f96a2eb6a2dd6a2cf6a2c,
        0x16a2b36a2a66a2986a28a6a27d6a26f6a2626a2546a2476a23a6a22d6a21f6a2,
        0x126a2056a1f86a1eb6a1de6a1d26a1c56a1b86a1ab6a19f6a1926a1866a1796a,
        0x16d6a1606a1546a1486a13c6a12f6a1236a1176a10b6a0ff6a0f46a0e86a0dc6,
        0xa0d06a0c56a0b96a0ad6a0a26a0966a08b6a0806a0756a0696a05e6a0536a048,
        0x6a03d6a0326a0276a01c6a0116a00769ffc69ff169fe769fdc69fd269fc769fb,
        0xd69fb369fa969f9e69f9469f8a69f8069f7669f6c69f6269f5869f4f69f4569f,
        0x3b69f3269f2869f1f69f1569f0c69f0369ef969ef069ee769ede69ed569ecc69,
        0xec369eba69eb169ea869e9f69e9769e8e69e8669e7d69e7569e6c69e6469e5c6,
        0x9e5369e4b69e4369e3b69e3369e2b69e2369e1b69e1369e0c69e0469dfc69df5,
        0x69ded69de669dde69dd769dcf69dc869dc169dba69db369dac69da569d9e69d9,
        0x769d9069d8969d8369d7c69d7569d6f69d6869d6269d5c69d5569d4f69d4969d,
        0x4369d3d69d3769d3169d2b69d2569d1f69d1969d1369d0e69d0869d0369cfd69,
        0xcf869cf269ced69ce869ce369cde69cd969cd369ccf69cca69cc569cc069cbb6,
        0x9cb769cb269cad69ca969ca469ca069c9c69c9769c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfb77be877bc177b8877b3c77adf77a70779f177962778c4778187775f7769,
        0xa775c9774ee774097731c772277712c7702a76f2376e1876d0976bf676ae0769,
        0xc8768af76794766787655b7643e7632276206760eb75fd075eb675d9e75c8775,
        0xb7175a5e7594b7583b7572d75621755167540e7530875204751027500374f057,
        0x4e0a74d1274c1b74b2774a3574945748577476c746837459c744b7743d4742f4,
        0x74215741397405e73f8673eb073ddb73d0973c3973b6a73a9e739d37390a7384,
        0x37377e736ba735f8735387347a733bd733027324973191730db7302672f7372e,
        0xc172e1172d6272cb572c0972b5f72ab672a0e72968728c3728207277d726dc72,
        0x63c7259e7250072464723c972330722977220072169720d47204071fad71f1b7,
        0x1e8a71dfa71d6b71cde71c5171bc571b3a71ab071a277199f71918718927180d,
        0x717887170571682716017158071500714807140271384713087128c712107119,
        0x67111c710a37102b70fb470f3d70ec770e5270ddd70d6970cf670c8470c1270b,
        0xa170b3070ac070a51709e370975709077089b7082f707c370758706ee7068470,
        0x61b705b37054b704e47047d70416703b17034b702e7702837021f701bc7015a7,
        0x00f770096700356ffd46ff746ff156feb66fe576fdf96fd9b6fd3e6fce16fc85,
        0x6fc296fbce6fb736fb196fabf6fa656fa0c6f9b36f95b6f9036f8ab6f8546f7f,
        0xd6f7a76f7516f6fc6f6a76f6526f5fe6f5aa6f5566f5036f4b06f45e6f40c6f3,
        0xba6f3696f3186f2c76f2776f2276f1d76f1886f1396f0eb6f09d6f04f6f0016e,
        0xfb46ef676ef1b6eece6ee836ee376edec6eda16ed566ed0c6ecc26ec786ec2f6,
        0xebe56eb9d6eb546eb0c6eac46ea7c6ea356e9ee6e9a76e9616e91a6e8d46e88f,
        0x6e8496e8046e7bf6e77b6e7366e6f26e6ae6e66b6e6286e5e56e5a26e55f6e51,
        0xd6e4db6e4996e4586e4166e3d56e3956e3546e3146e2d46e2946e2546e2156e1,
        0xd66e1976e1586e11a6e0db6e09d6e0606e0226dfe56dfa86df6b6df2e6def26d,
        0xeb56de796de3d6de026ddc66dd8b6dd506dd166dcdb6dca16dc666dc2c6dbf36,
        0xdbb96db806db476db0e6dad56da9c6da646da2c6d9f46d9bc6d9846d94d6d915,
        0x6d8de6d8a76d8716d83a6d8046d7ce6d7986d7626d72c6d6f76d6c16d68c6d65,
        0x76d6226d5ee6d5b96d5856d5516d51d6d4e96d4b66d4826d44f6d41c6d3e96d3,
        0xb66d3846d3516d31f6d2ed6d2bb6d2896d2576d2266d1f56d1c36d1926d1616d,
        0x1316d1006d0d06d09f6d06f6d03f6d0106cfe06cfb06cf816cf526cf236cef46,
        0xcec56ce966ce686ce396ce0b6cddd6cdaf6cd816cd536cd266ccf86cccb6cc9e,
        0x6cc716cc446cc176cbeb6cbbe6cb926cb666cb3a6cb0e6cae26cab66ca8b6ca5,
        0xf6ca346ca096c9de6c9b36c9886c95d6c9336c9086c8de6c8b46c88a6c8606c8,
        0x366c80d6c7e36c7ba6c7906c7676c73e6c7156c6ec6c6c36c69b6c6726c64a6c,
        0x6226c5f96c5d16c5aa6c5826c55a6c5326c50b6c4e46c4bc6c4956c46e6c4476,
        0xc4216c3fa6c3d36c3ad6c3866c3606c33a6c3146c2ee6c2c86c2a36c27d6c257,
        0x6c2326c20d6c1e86c1c26c19d6c1796c1546c12f6c10b6c0e66c0c26c09d6c07,
        0x96c0556c0316c00d6bfea6bfc66bfa26bf7f6bf5b6bf386bf156bef26becf6be,
        0xac6be896be676be446be216bdff6bddd6bdbb6bd986bd766bd546bd336bd116b,
        0xcef6bcce6bcac6bc8b6bc696bc486bc276bc066bbe56bbc46bba46bb836bb626,
        0xbb426bb216bb016bae16bac16baa16ba816ba616ba416ba216ba026b9e26b9c3,
        0x6b9a36b9846b9656b9466b9276b9086b8e96b8ca6b8ac6b88d6b86f6b8506b83,
        0x26b8136b7f56b7d76b7b96b79b6b77d6b7606b7426b7246b7076b6e96b6cc6b6,
        0xaf6b6916b6746b6576b63a6b61d6b6016b5e46b5c76b5ab6b58e6b5726b5556b,
        0x5396b51d6b5016b4e56b4c96b4ad6b4916b4756b45a6b43e6b4236b4076b3ec6,
        0xb3d16b3b56b39a6b37f6b3646b3496b32e6b3146b2f96b2de6b2c46b2a96b28f,
        0x6b2756b25a6b2406b2266b20c6b1f26b1d86b1be6b1a56b18b6b1716b1586b13,
        0xe6b1256b10c6b0f26b0d96b0c06b0a76b08e6b0756b05c6b0436b02b6b0126af,
        0xfa6afe16afc96afb06af986af806af686af506af386af206af086aef06aed86a,
        0xec06aea96ae916ae7a6ae626ae4b6ae346ae1d6ae056adee6add76adc06ada96,
        0xad936ad7c6ad656ad4f6ad386ad226ad0b6acf56acde6acc86acb26ac9c6ac86,
        0x6ac706ac5a6ac446ac2e6ac196ac036abed6abd86abc26abad6ab986ab826ab6,
        0xd6ab586ab436ab2e6ab196ab046aaef6aada6aac66aab16aa9c6aa886aa736aa,
        0x5f6aa4b6aa366aa226aa0e6a9fa6a9e66a9d26a9be6a9aa6a9966a9826a96f6a,
        0x95b6a9486a9346a9216a90d6a8fa6a8e76a8d36a8c06a8ad6a89a6a8876a8746,
        0xa8626a84f6a83c6a8296a8176a8046a7f26a7df6a7cd6a7bb6a7a86a7966a784,
        0x6a7726a7606a74e6a73c6a72a6a7186a7076a6f56a6e36a6d26a6c06a6af6a69,
        0xd6a68c6a67b6a66a6a6596a6476a6366a6256a6146a6046a5f36a5e26a5d16a5,
        0xc16a5b06a5a06a58f6a57f6a56e6a55e6a54e6a53e6a52d6a51d6a50d6a4fd6a,
        0x4ed6a4de6a4ce6a4be6a4ae6a49f6a48f6a4806a4706a4616a4516a4426a4336,
        0xa4246a4156a4066a3f76a3e86a3d96a3ca6a3bb6a3ac6a39e6a38f6a3806a372,
        0x6a3636a3556a3476a3386a32a6a31c6a30e6a3006a2f26a2e46a2d66a2c86a2b,
        0xa6a2ac6a29f6a2916a2846a2766a2696a25b6a24e6a2406a2336a2266a2196a2,
        0x0c6a1ff6a1f26a1e56a1d86a1cb6a1be6a1b26a1a56a1986a18c6a17f6a1736a,
        0x1666a15a6a14e6a1426a1356a1296a11d6a1116a1056a0f96a0ee6a0e26a0d66,
        0xa0ca6a0bf6a0b36a0a86a09c6a0916a0856a07a6a06f6a0646a0596a04d6a042,
        0x6a0376a02d6a0226a0176a00c6a00169ff769fec69fe269fd769fcd69fc269fb,
        0x869fae69fa369f9969f8f69f8569f7b69f7169f6769f5d69f5469f4a69f4069f,
        0x3769f2d69f2369f1a69f1169f0769efe69ef569eeb69ee269ed969ed069ec769,
        0xebe69eb569ead69ea469e9b69e9269e8a69e8169e7969e7069e6869e6069e576,
        0x9e4f69e4769e3f69e3769e2f69e2769e1f69e1769e0f69e0869e0069df869df1,
        0x69de969de269dda69dd369dcc69dc569dbd69db669daf69da869da169d9a69d9,
        0x469d8d69d8669d7f69d7969d7269d6c69d6569d5f69d5869d5269d4c69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1c69d1669d1169d0b69d0569d0069cfb69,
        0xcf569cf069ceb69ce569ce069cdb69cd669cd169ccc69cc769cc269cbe69cb96,
        0x9cb469cb069cab69ca769ca269c9e69c9a69c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7569c7269c6e69c6a69c6769c6369c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3369c3169c,
        0x2f69c2c69c2a69c2869c2569c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 191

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
        checkHeight grid (reachTick 135 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 191 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 191 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 191 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 191 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 191 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 191 :=
    (Slice.join 138687
        range430_0
        range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 135 191 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P191
