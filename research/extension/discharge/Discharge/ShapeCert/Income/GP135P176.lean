import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P176

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000073ffe73ff973ff173fe573fd573fc373fad73f9473f7773f5873f3573f0,
        0xf73ee673eba73e8b73e5973e2473dec73db273d7573d3573cf373cae73c6673c,
        0x1d73bd173b8273b3273adf73a8a73a34739db7398173925738c6738677380673,
        0x7a37373f736d9736727360a735a173536734ca7345d733f07338173311732a07,
        0x322f731bd7314b730d77306372fee72f7972f0472e8e72e1772da072d2972cb1,
        0x72c3a72bc272b4972ad172a58729df72967728ee72875727fc727837270a7269,
        0x1726187259f72526724ad72435723bc72344722cc72254721dc72165720ed720,
        0x767200071f8971f1371e9d71e2771db171d3c71cc771c5371bdf71b6b71af771,
        0xa8471a117199e7192c718ba71849717d871767716f77168771617715a8715397,
        0x14cb7145d713ef7138271315712a87123c711d071165710fa710907102670fbc,
        0x70f5370eea70e8170e1970db170d4a70ce370c7d70c1770bb170b4c70ae770a8,
        0x270a1e709ba70957708f4708917082f707cd7076c7070b706ab7064a705ea705,
        0x8b7052c704cd7046f70411703b370356702f97029d70241701e57018a7012f70,
        0x0d47007a700206ffc76ff6d6ff156febc6fe646fe0c6fdb56fd5e6fd076fcb06,
        0xfc5a6fc056fbaf6fb5a6fb056fab16fa5d6fa096f9b66f9636f9106f8be6f86b,
        0x6f81a6f7c86f7776f7266f6d66f6856f6356f5e66f5966f5476f4f96f4aa6f45,
        0xc6f40e6f3c16f3746f3276f2da6f28e6f2416f1f66f1aa6f15f6f1146f0c96f0,
        0x7f6f0356efeb6efa16ef586ef0f6eec66ee7e6ee356eded6eda66ed5e6ed176e,
        0xcd06ec896ec436ebfd6ebb76eb716eb2c6eae76eaa26ea5d6ea196e9d46e9906,
        0xe94d6e9096e8c66e8836e8406e7fe6e7bb6e7796e7376e6f66e6b46e6736e632,
        0x6e5f26e5b16e5716e5316e4f16e4b16e4726e4336e3f46e3b56e3776e3386e2f,
        0xa6e2bc6e27f6e2416e2046e1c76e18a6e14d6e1116e0d46e0986e05d6e0216df,
        0xe56dfaa6df6f6df346def96debf6de856de4a6de106ddd76dd9d6dd646dd2b6d,
        0xcf26dcb96dc806dc486dc0f6dbd76db9f6db686db306daf96dac16da8a6da546,
        0xda1d6d9e66d9b06d97a6d9446d90e6d8d86d8a36d86d6d8386d8036d7ce6d79a,
        0x6d7656d7316d6fd6d6c96d6956d6616d62e6d5fa6d5c76d5946d5616d52e6d4f,
        0xc6d4c96d4976d4656d4336d4016d3cf6d39d6d36c6d33b6d30a6d2d96d2a86d2,
        0x776d2476d2166d1e66d1b66d1866d1566d1276d0f76d0c86d0986d0696d03a6d,
        0x00b6cfdd6cfae6cf806cf516cf236cef56cec76ce9a6ce6c6ce3e6ce116cde46,
        0xcdb76cd8a6cd5d6cd306cd046ccd76ccab6cc7f6cc536cc276cbfb6cbcf6cba4,
        0x6cb786cb4d6cb226caf76cacc6caa16ca766ca4b6ca216c9f76c9cc6c9a26c97,
        0x86c94e6c9256c8fb6c8d26c8a86c87f6c8566c82d6c8046c7db6c7b26c7896c7,
        0x616c7396c7106c6e86c6c06c6986c6706c6496c6216c5fa6c5d26c5ab6c5846c,
        0x55d6c5366c50f6c4e86c4c16c49b6c4746c44e6c4286c4026c3dc6c3b66c3906,
        0xc36a6c3456c31f6c2fa6c2d56c2af6c28a6c2656c2416c21c6c1f76c1d26c1ae,
        0x6c18a6c1656c1416c11d6c0f96c0d56c0b16c08e6c06a6c0466c0236c0006bfd,
        0xd6bfb96bf966bf736bf516bf2e6bf0b6bee96bec66bea46be816be5f6be3d6be,
        0x1b6bdf96bdd76bdb66bd946bd726bd516bd2f6bd0e6bced6bccc6bcab6bc8a6b,
        0xc696bc486bc276bc076bbe66bbc66bba66bb856bb656bb456bb256bb056bae56,
        0xbac66baa66ba866ba676ba486ba286ba096b9ea6b9cb6b9ac6b98d6b96e6b94f,
        0x6b9316b9126b8f46b8d56b8b76b8996b87a6b85c6b83e6b8206b8026b7e56b7c,
        0x76b7a96b78c6b76e6b7516b7346b7166b6f96b6dc6b6bf6b6a26b6856b6696b6,
        0x4c6b62f6b6136b5f66b5da6b5be6b5a16b5856b5696b54d6b5316b5156b4fa6b,
        0x4de6b4c26b4a76b48b6b4706b4556b4396b41e6b4036b3e86b3cd6b3b26b3976,
        0xb37c6b3626b3476b32d6b3126b2f86b2dd6b2c36b2a96b28f6b2756b25b6b241,
        0x6b2276b20d6b1f46b1da6b1c06b1a76b18d6b1746b15b6b1426b1286b10f6b0f,
        0x66b0dd6b0c56b0ac6b0936b07a6b0626b0496b0316b0186b0006afe86afd06af,
        0xb76af9f6af876af6f6af586af406af286af106aef96aee16aeca6aeb26ae9b6a,
        0xe846ae6d6ae556ae3e6ae276ae106adf96ade36adcc6adb56ad9f6ad886ad716,
        0xad5b6ad456ad2e6ad186ad026acec6acd66acc06acaa6ac946ac7e6ac686ac53,
        0x6ac3d6ac276ac126abfc6abe76abd26abbd6aba76ab926ab7d6ab686ab536ab3,
        0xe6ab296ab156ab006aaeb6aad76aac26aaae6aa996aa856aa716aa5d6aa486aa,
        0x346aa206aa0c6a9f86a9e46a9d16a9bd6a9a96a9966a9826a96f6a95b6a9486a,
        0x9346a9216a90e6a8fb6a8e86a8d56a8c26a8af6a89c6a8896a8766a8646a8516,
        0xa83e6a82c6a8196a8076a7f56a7e26a7d06a7be6a7ac6a79a6a7886a7766a764,
        0x6a7526a7406a72f6a71d6a70b6a6fa6a6e86a6d76a6c66a6b46a6a36a6926a68,
        0x16a6706a65f6a64e6a63d6a62c6a61b6a60a6a5fa6a5e96a5d86a5c86a5b76a5,
        0xa76a5976a5866a5766a5666a5566a5466a5366a5266a5166a5066a4f66a4e66a,
        0x4d66a4c76a4b76a4a86a4986a4896a4796a46a6a45b6a44c6a43d6a42d6a41e6,
        0xa40f6a4006a3f26a3e36a3d46a3c56a3b76a3a86a3996a38b6a37c6a36e6a360,
        0x6a3516a3436a3356a3276a3196a30b6a2fd6a2ef6a2e16a2d36a2c66a2b86a2a,
        0xa6a29d6a28f6a2826a2746a2676a25a6a24c6a23f6a2326a2256a2186a20b6a1,
        0xfe6a1f16a1e46a1d76a1cb6a1be6a1b16a1a56a1986a18c6a1806a1736a1676a,
        0x15b6a14e6a1426a1366a12a6a11e6a1126a1066a0fb6a0ef6a0e36a0d76a0cc6,
        0xa0c06a0b56a0a96a09e6a0936a0876a07c6a0716a0666a05b6a0506a0456a03a,
        0x6a02f6a0246a0196a00f6a00469ffa69fef69fe469fda69fd069fc569fbb69fb,
        0x169fa769f9d69f9369f8869f7f69f7569f6b69f6169f5769f4e69f4469f3a69f,
        0x3169f2769f1e69f1569f0b69f0269ef969ef069ee669edd69ed469ecc69ec369,
        0xeba69eb169ea869ea069e9769e8e69e8669e7d69e7569e6d69e6469e5c69e546,
        0x9e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0d69e0569dfd69df669dee,
        0x69de769de069dd869dd169dca69dc369dbb69db469dad69da669da069d9969d9,
        0x269d8b69d8469d7e69d7769d7169d6a69d6469d5e69d5769d5169d4b69d4569d,
        0x3f69d3969d3369d2d69d2769d2169d1b69d1669d1069d0b69d0569d0069cfa69,
        0xcf569cef69cea69ce569ce069cdb69cd669cd169ccc69cc769cc269cbe69cb96,
        0x9cb469cb069cab69ca769ca269c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7a69c7669c7269c6e69c6b69c6769c6469c6069c5d69c5a69c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3f69c3c69c3969c3769c3469c3269c,
        0x2f69c2d69c2b69c2869c2669c2469c2269c2069c1e69c1c69c1a69c1869c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x73fff73ffc73ff573feb73fdd73fcc73fb873fa073f8673f6873f4673f2273ef,
        0xb73ed073ea273e7273e3e73e0873dcf73d9373d5573d1473cd073c8a73c4173b,
        0xf673ba973b5a73b0873ab573a5f73a07739ae73952738f57389673836737d473,
        0x7717370c736a57363e735d57356b735007349373426733b873349732d9732687,
        0x31f673184731117309d7302972fb472f3e72ec872e5272ddc72d6472ced72c75,
        0x72bfd72b8572b0d72a9472a1c729a37292a728b172838727bf72746726cd7265,
        0x4725db72562724e972471723f872380723087229072218721a072129720b2720,
        0x3b71fc471f4e71ed771e6271dec71d7771d0271c8d71c1971ba471b3171abd71,
        0xa4a719d871965718f371881718107179f7172f716bf7164f715df71570715027,
        0x149371426713b87134b712de71272712067119b7112f710c57105a70ff170f87,
        0x70f1e70eb570e4d70de570d7e70d1670cb070c4970be470b7e70b1970ab470a5,
        0x0709ec7098870925708c370860707fe7079d7073c706db7067a7061a705bb705,
        0x5b704fd7049e70440703e27038570328702cb7026f70213701b77015c7010170,
        0x0a77004d6fff36ff9a6ff416fee86fe906fe386fde06fd896fd326fcdc6fc856,
        0xfc2f6fbda6fb856fb306fadb6fa876fa336f9df6f98c6f9396f8e76f8946f842,
        0x6f7f16f79f6f74e6f6fe6f6ad6f65d6f60e6f5be6f56f6f5206f4d16f4836f43,
        0x56f3e76f39a6f34d6f3006f2b46f2676f21b6f1d06f1846f1396f0ef6f0a46f0,
        0x5a6f0106efc66ef7d6ef336eeea6eea26ee596ee116edc96ed826ed3b6ecf36e,
        0xcad6ec666ec206ebda6eb946eb4e6eb096eac46ea7f6ea3b6e9f66e9b26e96e6,
        0xe92b6e8e86e8a46e8626e81f6e7dc6e79a6e7586e7176e6d56e6946e6536e612,
        0x6e5d16e5916e5516e5116e4d16e4926e4526e4136e3d46e3966e3576e3196e2d,
        0xb6e29d6e2606e2226e1e56e1a86e16b6e12f6e0f36e0b66e07a6e03f6e0036df,
        0xc86df8c6df516df176dedc6dea26de676de2d6ddf46ddba6dd806dd476dd0e6d,
        0xcd56dc9c6dc646dc2b6dbf36dbbb6db836db4c6db146dadd6daa66da6f6da386,
        0xda026d9cb6d9956d95f6d9296d8f36d8be6d8886d8536d81e6d7e96d7b46d77f,
        0x6d74b6d7176d6e36d6af6d67b6d6476d6146d5e06d5ad6d57a6d5476d5156d4e,
        0x26d4b06d47e6d44c6d41a6d3e86d3b66d3856d3536d3226d2f16d2c06d2906d2,
        0x5f6d22e6d1fe6d1ce6d19e6d16e6d13e6d10f6d0df6d0b06d0816d0526d0236c,
        0xff46cfc56cf976cf696cf3a6cf0c6cede6ceb06ce836ce556ce286cdfa6cdcd6,
        0xcda06cd736cd476cd1a6cced6ccc16cc956cc696cc3d6cc116cbe56cbb96cb8e,
        0x6cb636cb376cb0c6cae16cab66ca8b6ca616ca366ca0c6c9e26c9b76c98d6c96,
        0x36c93a6c9106c8e66c8bd6c8936c86a6c8416c8186c7ef6c7c66c79e6c7756c7,
        0x4d6c7246c6fc6c6d46c6ac6c6846c65c6c6356c60d6c5e66c5be6c5976c5706c,
        0x5496c5226c4fb6c4d56c4ae6c4886c4616c43b6c4156c3ef6c3c96c3a36c37d6,
        0xc3586c3326c30d6c2e76c2c26c29d6c2786c2536c22e6c2096c1e56c1c06c19c,
        0x6c1776c1536c12f6c10b6c0e76c0c36c09f6c07c6c0586c0356c0116bfee6bfc,
        0xb6bfa86bf856bf626bf3f6bf1c6befa6bed76beb56be936be706be4e6be2c6be,
        0x0a6bde86bdc66bda56bd836bd626bd406bd1f6bcfe6bcdc6bcbb6bc9a6bc796b,
        0xc596bc386bc176bbf76bbd66bbb66bb956bb756bb556bb356bb156baf56bad66,
        0xbab66ba966ba776ba576ba386ba196b9f96b9da6b9bb6b99c6b97d6b95f6b940,
        0x6b9216b9036b8e46b8c66b8a86b8896b86b6b84d6b82f6b8116b7f46b7d66b7b,
        0x86b79b6b77d6b7606b7426b7256b7086b6eb6b6ce6b6b16b6946b6776b65a6b6,
        0x3e6b6216b6056b5e86b5cc6b5b06b5936b5776b55b6b53f6b5236b5086b4ec6b,
        0x4d06b4b56b4996b47e6b4626b4476b42c6b4106b3f56b3da6b3bf6b3a56b38a6,
        0xb36f6b3546b33a6b31f6b3056b2eb6b2d06b2b66b29c6b2826b2686b24e6b234,
        0x6b21a6b2006b1e76b1cd6b1b46b19a6b1816b1676b14e6b1356b11c6b1036b0e,
        0xa6b0d16b0b86b09f6b0876b06e6b0566b03d6b0256b00c6aff46afdc6afc46af,
        0xab6af936af7b6af646af4c6af346af1c6af056aeed6aed66aebe6aea76ae8f6a,
        0xe786ae616ae4a6ae336ae1c6ae056adee6add76adc16adaa6ad936ad7d6ad666,
        0xad506ad396ad236ad0d6acf76ace16accb6acb56ac9f6ac896ac736ac5d6ac48,
        0x6ac326ac1d6ac076abf26abdc6abc76abb26ab9d6ab886ab736ab5e6ab496ab3,
        0x46ab1f6ab0a6aaf66aae16aacd6aab86aaa46aa8f6aa7b6aa676aa526aa3e6aa,
        0x2a6aa166aa026a9ee6a9db6a9c76a9b36a99f6a98c6a9786a9656a9516a93e6a,
        0x92b6a9176a9046a8f16a8de6a8cb6a8b86a8a56a8926a8806a86d6a85a6a8486,
        0xa8356a8236a8106a7fe6a7ec6a7d96a7c76a7b56a7a36a7916a77f6a76d6a75b,
        0x6a7496a7386a7266a7146a7036a6f16a6e06a6ce6a6bd6a6ac6a69a6a6896a67,
        0x86a6676a6566a6456a6346a6236a6136a6026a5f16a5e16a5d06a5c06a5af6a5,
        0x9f6a58e6a57e6a56e6a55e6a54e6a53e6a52e6a51e6a50e6a4fe6a4ee6a4de6a,
        0x4cf6a4bf6a4af6a4a06a4916a4816a4726a4626a4536a4446a4356a4266a4176,
        0xa4086a3f96a3ea6a3db6a3cd6a3be6a3af6a3a16a3926a3846a3756a3676a359,
        0x6a34a6a33c6a32e6a3206a3126a3046a2f66a2e86a2da6a2cd6a2bf6a2b16a2a,
        0x46a2966a2886a27b6a26e6a2606a2536a2466a2396a22b6a21e6a2116a2046a1,
        0xf86a1eb6a1de6a1d16a1c46a1b86a1ab6a19f6a1926a1866a1796a16d6a1616a,
        0x1556a1486a13c6a1306a1246a1186a10c6a1016a0f56a0e96a0dd6a0d26a0c66,
        0xa0bb6a0af6a0a46a0986a08d6a0826a0776a06b6a0606a0556a04a6a03f6a034,
        0x6a02a6a01f6a0146a00969fff69ff469fea69fdf69fd569fcb69fc069fb669fa,
        0xc69fa269f9869f8e69f8469f7a69f7069f6669f5c69f5269f4969f3f69f3669f,
        0x2c69f2369f1969f1069f0769efd69ef469eeb69ee269ed969ed069ec769ebe69,
        0xeb569ead69ea469e9b69e9369e8a69e8269e7969e7169e6969e6069e5869e506,
        0x9e4869e4069e3869e3069e2869e2069e1869e1069e0969e0169dfa69df269deb,
        0x69de369ddc69dd569dcd69dc669dbf69db869db169daa69da369d9c69d9569d8,
        0xf69d8869d8169d7b69d7469d6e69d6769d6169d5a69d5469d4e69d4869d4269d,
        0x3c69d3669d3069d2a69d2469d1e69d1969d1369d0d69d0869d0269cfd69cf769,
        0xcf269ced69ce869ce269cdd69cd869cd369cce69cca69cc569cc069cbb69cb76,
        0x9cb269cad69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c8369c7f,
        0x69c7b69c7869c7469c7069c6d69c6969c6669c6269c5f69c5b69c5869c5569c5,
        0x269c4f69c4c69c4969c4669c4369c4069c3d69c3b69c3869c3569c3369c3069c,
        0x2e69c2c69c2969c2769c2569c2369c2169c1f69c1d69c1b69c1969c1869c1669,
        0xc1469c1369c1169c1069c0e69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 176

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
        checkHeight grid (reachTick 135 176) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 176 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 176 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 176 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 176 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 176 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 176 :=
    (Slice.join 138687
        range330_0
        range330_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P176
