import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P180

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074ffe74ff874fee74fe074fcd74fb874f9d74f8074f5e74f3974f0f74ee,
        0x374eb274e7e74e4674e0c74dcd74d8c74d4874d0074cb574c6874c1774bc474b,
        0x6e74b1674abb74a5e749fe7499c74938748d27486a748017479574728746b974,
        0x648745d674563744ee74478744017438974310742957421a7419e74121740a47,
        0x402573fa673f2773ea773e2773da673d2473ca373c2173b9f73b1c73a9973a17,
        0x73994739117388e7380b737887370573682735ff7357c734f973477733f57337,
        0x2732f07326f731ed7316c730eb7306b72fea72f6a72eeb72e6b72dec72d6e72c,
        0xf072c7272bf472b7772afa72a7e72a02729877290c72891728177279d7272472,
        0x6ab72633725bb72544724cd72456723e07236b722f6722817220d72199721267,
        0x20b37204171fcf71f5e71eed71e7d71e0d71d9e71d2f71cc071c5271be571b78,
        0x71b0b71a9f71a33719c87195e718f37188a71820717b77174f716e7716807161,
        0x9715b27154c714e6714817141c713b871354712f07128d7122b711c971167711,
        0x05710a57104470fe470f8470f2570ec670e6870e0a70dac70d4f70cf270c9670,
        0xc3a70bde70b8370b2870acd70a7370a1a709c0709677090f708b77085f708077,
        0x07b07075a70703706ad7065870602705ad7055970504704b17045d7040a703b7,
        0x7036470312702c07026f7021e701cd7017c7012c700dc7008d7003d6ffee6ffa,
        0x06ff516ff036feb66fe686fe1b6fdce6fd826fd366fcea6fc9e6fc536fc086fb,
        0xbd6fb736fb296fadf6fa956fa4c6fa036f9ba6f9726f9296f8e26f89a6f8536f,
        0x80b6f7c56f77e6f7386f6f26f6ac6f6666f6216f5dc6f5976f5536f50f6f4cb6,
        0xf4876f4436f4006f3bd6f37a6f3386f2f56f2b36f2716f2306f1ef6f1ad6f16d,
        0x6f12c6f0eb6f0ab6f06b6f02c6efec6efad6ef6e6ef2f6eef06eeb26ee736ee3,
        0x66edf86edba6ed7d6ed406ed036ecc66ec8a6ec4d6ec116ebd56eb9a6eb5e6eb,
        0x236eae86eaad6ea726ea386e9fd6e9c36e9896e9506e9166e8dd6e8a46e86b6e,
        0x8326e7f96e7c16e7896e7516e7196e6e16e6aa6e6726e63b6e6046e5ce6e5976,
        0xe5616e52a6e4f46e4be6e4896e4536e41e6e3e96e3b36e37f6e34a6e3156e2e1,
        0x6e2ad6e2796e2456e2116e1de6e1aa6e1776e1446e1116e0de6e0ac6e0796e04,
        0x76e0156dfe36dfb16df7f6df4e6df1d6deeb6deba6de896de596de286ddf86dd,
        0xc76dd976dd676dd376dd076dcd86dca86dc796dc4a6dc1b6dbec6dbbd6db8f6d,
        0xb606db326db046dad66daa86da7a6da4c6da1f6d9f16d9c46d9976d96a6d93d6,
        0xd9116d8e46d8b76d88b6d85f6d8336d8076d7db6d7af6d7846d7596d72d6d702,
        0x6d6d76d6ac6d6816d6576d62c6d6026d5d76d5ad6d5836d5596d52f6d5056d4d,
        0xc6d4b26d4896d4606d4376d40e6d3e56d3bc6d3936d36b6d3426d31a6d2f26d2,
        0xca6d2a26d27a6d2526d22b6d2036d1dc6d1b46d18d6d1666d13f6d1186d0f16d,
        0x0cb6d0a46d07e6d0576d0316d00b6cfe56cfbf6cf996cf746cf4e6cf286cf036,
        0xcede6ceb96ce946ce6f6ce4a6ce256ce006cddc6cdb76cd936cd6e6cd4a6cd26,
        0x6cd026ccde6ccbb6cc976cc736cc506cc2c6cc096cbe66cbc36cba06cb7d6cb5,
        0xa6cb376cb156caf26cad06caad6ca8b6ca696ca476ca256ca036c9e16c9bf6c9,
        0x9e6c97c6c95b6c9396c9186c8f76c8d66c8b56c8946c8736c8536c8326c8116c,
        0x7f16c7d16c7b06c7906c7706c7506c7306c7106c6f06c6d16c6b16c6916c6726,
        0xc6536c6336c6146c5f56c5d66c5b76c5986c57a6c55b6c53c6c51e6c4ff6c4e1,
        0x6c4c36c4a56c4866c4686c44a6c42d6c40f6c3f16c3d36c3b66c3986c37b6c35,
        0xe6c3406c3236c3066c2e96c2cc6c2af6c2936c2766c2596c23d6c2206c2046c1,
        0xe86c1cb6c1af6c1936c1776c15b6c13f6c1246c1086c0ec6c0d16c0b56c09a6c,
        0x07e6c0636c0486c02d6c0126bff76bfdc6bfc16bfa66bf8c6bf716bf576bf3c6,
        0xbf226bf076beed6bed36beb96be9f6be856be6b6be516be376be1e6be046bdea,
        0x6bdd16bdb76bd9e6bd856bd6c6bd536bd396bd206bd086bcef6bcd66bcbd6bca,
        0x46bc8c6bc736bc5b6bc436bc2a6bc126bbfa6bbe26bbca6bbb26bb9a6bb826bb,
        0x6a6bb526bb3b6bb236bb0b6baf46badd6bac56baae6ba976ba806ba696ba526b,
        0xa3b6ba246ba0d6b9f66b9e06b9c96b9b26b99c6b9856b96f6b9596b9426b92c6,
        0xb9166b9006b8ea6b8d46b8be6b8a96b8936b87d6b8676b8526b83c6b8276b812,
        0x6b7fc6b7e76b7d26b7bd6b7a86b7936b77e6b7696b7546b73f6b72b6b7166b70,
        0x16b6ed6b6d86b6c46b6b06b69b6b6876b6736b65f6b64b6b6376b6236b60f6b5,
        0xfb6b5e76b5d46b5c06b5ad6b5996b5866b5726b55f6b54c6b5386b5256b5126b,
        0x4ff6b4ec6b4d96b4c66b4b46b4a16b48e6b47b6b4696b4566b4446b4316b41f6,
        0xb40d6b3fb6b3e86b3d66b3c46b3b26b3a06b38e6b37d6b36b6b3596b3476b336,
        0x6b3246b3136b3016b2f06b2df6b2cd6b2bc6b2ab6b29a6b2896b2786b2676b25,
        0x66b2456b2346b2246b2136b2026b1f26b1e16b1d16b1c06b1b06b1a06b1906b1,
        0x7f6b16f6b15f6b14f6b13f6b12f6b1206b1106b1006b0f06b0e16b0d16b0c26b,
        0x0b26b0a36b0936b0846b0756b0666b0576b0486b0396b02a6b01b6b00c6affd6,
        0xafee6afe06afd16afc26afb46afa56af976af886af7a6af6c6af5e6af4f6af41,
        0x6af336af256af176af096aefc6aeee6aee06aed26aec56aeb76aeaa6ae9c6ae8,
        0xf6ae816ae746ae676ae5a6ae4c6ae3f6ae326ae256ae186ae0c6adff6adf26ad,
        0xe56add86adcc6adbf6adb36ada66ad9a6ad8d6ad816ad756ad696ad5d6ad506a,
        0xd446ad386ad2c6ad216ad156ad096acfd6acf26ace66acda6accf6acc36acb86,
        0xacad6aca16ac966ac8b6ac806ac756ac696ac5e6ac546ac496ac3e6ac336ac28,
        0x6ac1e6ac136ac086abfe6abf36abe96abdf6abd46abca6abc06abb66abab6aba,
        0x16ab976ab8d6ab846ab7a6ab706ab666ab5d6ab536ab496ab406ab366ab2d6ab,
        0x236ab1a6ab116ab086aafe6aaf56aaec6aae36aada6aad16aac96aac06aab76a,
        0xaae6aaa66aa9d6aa956aa8c6aa846aa7b6aa736aa6b6aa636aa5a6aa526aa4a6,
        0xaa426aa3a6aa326aa2a6aa236aa1b6aa136aa0c6aa046a9fc6a9f56a9ee6a9e6,
        0x6a9df6a9d86a9d06a9c96a9c26a9bb6a9b46a9ad6a9a66a99f6a9996a9926a98,
        0xb6a9856a97e6a9786a9716a96b6a9646a95e6a9586a9526a94c6a9456a93f6a9,
        0x396a9346a92e6a9286a9226a91c6a9176a9116a90c6a9066a9016a8fb6a8f66a,
        0x8f16a8ec6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c96a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a8a06a89b6a8976a8936a88f6a88b6a8876a8836a87f,
        0x6a87b6a8786a8746a8706a86d6a8696a8666a8626a85f6a85c6a8586a8556a85,
        0x26a84f6a84c6a8496a8466a8436a8406a83e6a83b6a8386a8366a8336a8316a8,
        0x2e6a82c6a82a6a8286a8256a8236a8216a81f6a81d6a81c6a81a6a8186a8166a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74fff74ffb74ff374fe774fd674fc274faa74f8f74f6f74f4b74f2474ef974ec,
        0xa74e9874e6274e2974ded74dad74d6a74d2474cda74c8e74c3f74bee74b9974b,
        0x4274ae874a8c74a2e749cd7496a749057489e74835747cb7475e746f07468074,
        0x60f7459d74528744b37443d743c57434c742d274258741dc74160740e2740647,
        0x3fe673f6773ee773e6773de673d6573ce373c6173bdf73b5d73adb73a58739d5,
        0x73952738cf7384c737c973746736c373640735bd7353b734b873436733b37333,
        0x1732af7322e731ad7312c730ab7302a72faa72f2a72eab72e2c72dad72d2e72c,
        0xb072c3372bb572b3972abc72a40729c472949728ce72854727da72761726e872,
        0x66f725f77257f72508724917241b723a572330722bb72247721d37215f720ec7,
        0x207a7200871f9671f2571eb571e4571dd571d6671cf771c8971c1b71bae71b41,
        0x71ad571a69719fe7199371928718be71855717ec717837171b716b37164c715e,
        0x57157f71519714b37144e713ea7138671322712bf7125c711fa7119871136710,
        0xd5710747101470fb470f5570ef570e9770e3970ddb70d7d70d2070cc470c6870,
        0xc0c70bb070b5570afb70aa070a46709ed709947093b708e37088b70833707dc7,
        0x07857072e706d8706827062d705d8705837052f704da7048770433703e07038e,
        0x7033b702e97029870246701f5701a47015470104700b470065700166ffc76ff7,
        0x86ff2a6fedc6fe8f6fe426fdf56fda86fd5c6fd106fcc46fc796fc2d6fbe26fb,
        0x986fb4e6fb046faba6fa706fa276f9de6f9966f94e6f9056f8be6f8766f82f6f,
        0x7e86f7a16f75b6f7156f6cf6f6896f6446f5fe6f5ba6f5756f5316f4ec6f4a96,
        0xf4656f4226f3de6f39c6f3596f3166f2d46f2926f2516f20f6f1ce6f18d6f14c,
        0x6f10c6f0cb6f08b6f04b6f00c6efcc6ef8d6ef4e6ef0f6eed16ee936ee546ee1,
        0x76edd96ed9b6ed5e6ed216ece46eca86ec6b6ec2f6ebf36ebb76eb7c6eb406eb,
        0x056eaca6ea8f6ea556ea1a6e9e06e9a66e96c6e9336e8f96e8c06e8876e84e6e,
        0x8166e7dd6e7a56e76d6e7356e6fd6e6c56e68e6e6576e6206e5e96e5b26e57c6,
        0xe5456e50f6e4d96e4a36e46e6e4386e4036e3ce6e3996e3646e3306e2fb6e2c7,
        0x6e2936e25f6e22b6e1f76e1c46e1916e15d6e12a6e0f86e0c56e0926e0606e02,
        0xe6dffc6dfca6df986df676df356df046ded36dea26de716de406de106dddf6dd,
        0xaf6dd7f6dd4f6dd1f6dcf06dcc06dc916dc616dc326dc036dbd56dba66db776d,
        0xb496db1b6daed6dabf6da916da636da366da086d9db6d9ae6d9816d9546d9276,
        0xd8fa6d8ce6d8a16d8756d8496d81d6d7f16d7c56d79a6d76e6d7436d7186d6ec,
        0x6d6c16d6976d66c6d6416d6176d5ec6d5c26d5986d56e6d5446d51a6d4f16d4c,
        0x76d49e6d4746d44b6d4226d3f96d3d06d3a86d37f6d3576d32e6d3066d2de6d2,
        0xb66d28e6d2666d23e6d2176d1ef6d1c86d1a16d17a6d1526d12c6d1056d0de6d,
        0x0b76d0916d06b6d0446d01e6cff86cfd26cfac6cf866cf616cf3b6cf166cef06,
        0xcecb6cea66ce816ce5c6ce376ce136cdee6cdc96cda56cd816cd5c6cd386cd14,
        0x6ccf06cccc6cca96cc856cc626cc3e6cc1b6cbf76cbd46cbb16cb8e6cb6b6cb4,
        0x96cb266cb036cae16cabe6ca9c6ca7a6ca586ca366ca146c9f26c9d06c9af6c9,
        0x8d6c96c6c94a6c9296c9086c8e66c8c56c8a56c8846c8636c8426c8226c8016c,
        0x7e16c7c06c7a06c7806c7606c7406c7206c7006c6e06c6c16c6a16c6826c6626,
        0xc6436c6246c6056c5e66c5c76c5a86c5896c56a6c54c6c52d6c50f6c4f06c4d2,
        0x6c4b46c4956c4776c4596c43c6c41e6c4006c3e26c3c56c3a76c38a6c36c6c34,
        0xf6c3326c3156c2f86c2db6c2be6c2a16c2846c2686c24b6c22f6c2126c1f66c1,
        0xda6c1bd6c1a16c1856c1696c14d6c1316c1166c0fa6c0de6c0c36c0a76c08c6c,
        0x0716c0566c03a6c01f6c0046bfe96bfcf6bfb46bf996bf7e6bf646bf496bf2f6,
        0xbf146befa6bee06bec66beac6be926be786be5e6be446be2a6be116bdf76bdde,
        0x6bdc46bdab6bd926bd786bd5f6bd466bd2d6bd146bcfb6bce26bcca6bcb16bc9,
        0x86bc806bc676bc4f6bc366bc1e6bc066bbee6bbd66bbbe6bba66bb8e6bb766bb,
        0x5e6bb466bb2f6bb176bb006bae86bad16baba6baa26ba8b6ba746ba5d6ba466b,
        0xa2f6ba186ba026b9eb6b9d46b9be6b9a76b9916b97a6b9646b94e6b9376b9216,
        0xb90b6b8f56b8df6b8c96b8b36b89e6b8886b8726b85d6b8476b8326b81c6b807,
        0x6b7f26b7dc6b7c76b7b26b79d6b7886b7736b75e6b74a6b7356b7206b70c6b6f,
        0x76b6e36b6ce6b6ba6b6a56b6916b67d6b6696b6556b6416b62d6b6196b6056b5,
        0xf16b5de6b5ca6b5b66b5a36b58f6b57c6b5696b5556b5426b52f6b51c6b5096b,
        0x4f66b4e36b4d06b4bd6b4aa6b4976b4856b4726b4606b44d6b43b6b4286b4166,
        0xb4046b3f16b3df6b3cd6b3bb6b3a96b3976b3856b3746b3626b3506b33f6b32d,
        0x6b31b6b30a6b2f96b2e76b2d66b2c56b2b36b2a26b2916b2806b26f6b25e6b24,
        0xd6b23d6b22c6b21b6b20b6b1fa6b1e96b1d96b1c96b1b86b1a86b1986b1886b1,
        0x776b1676b1576b1476b1376b1276b1186b1086b0f86b0e96b0d96b0c96b0ba6b,
        0x0ab6b09b6b08c6b07d6b06d6b05e6b04f6b0406b0316b0226b0136b0046aff66,
        0xafe76afd86afca6afbb6afad6af9e6af906af816af736af656af576af486af3a,
        0x6af2c6af1e6af106af036aef56aee76aed96aecc6aebe6aeb06aea36ae956ae8,
        0x86ae7b6ae6d6ae606ae536ae466ae396ae2c6ae1f6ae126ae056adf86adec6ad,
        0xdf6add26adc66adb96adad6ada06ad946ad876ad7b6ad6f6ad636ad576ad4a6a,
        0xd3e6ad326ad276ad1b6ad0f6ad036acf76acec6ace06acd56acc96acbe6acb26,
        0xaca76ac9c6ac906ac856ac7a6ac6f6ac646ac596ac4e6ac436ac386ac2e6ac23,
        0x6ac186ac0e6ac036abf96abee6abe46abd96abcf6abc56abbb6abb16aba66ab9,
        0xc6ab926ab896ab7f6ab756ab6b6ab616ab586ab4e6ab456ab3b6ab326ab286ab,
        0x1f6ab166ab0c6ab036aafa6aaf16aae86aadf6aad66aacd6aac46aabb6aab36a,
        0xaaa6aaa16aa996aa906aa886aa806aa776aa6f6aa676aa5e6aa566aa4e6aa466,
        0xaa3e6aa366aa2e6aa276aa1f6aa176aa0f6aa086aa006a9f96a9f16a9ea6a9e3,
        0x6a9db6a9d46a9cd6a9c66a9bf6a9b86a9b16a9aa6a9a36a99c6a9956a98f6a98,
        0x86a9816a97b6a9746a96e6a9686a9616a95b6a9556a94f6a9486a9426a93c6a9,
        0x366a9316a92b6a9256a91f6a91a6a9146a90e6a9096a9036a8fe6a8f96a8f36a,
        0x8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bd6a8b86a8b46,
        0xa8af6a8ab6a8a66a8a26a89e6a8996a8956a8916a88d6a8896a8856a8816a87d,
        0x6a8796a8766a8726a86e6a86b6a8676a8646a8606a85d6a85a6a8576a8536a85,
        0x06a84d6a84a6a8476a8456a8426a83f6a83c6a83a6a8376a8346a8326a8306a8,
        0x2d6a82b6a8296a8276a8246a8226a8206a81e6a81d6a81b6a8196a8176a8166a,
        0x8146a8126a8116a8106a80e6a80d6a80c6a80b6a8096a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 180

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
        checkHeight grid (reachTick 138 180) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 180 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 138 180 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 180 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 180 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 138 180 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 180 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 180 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 180 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 180 :=
    (Slice.join 141759
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 180 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 180 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P180
