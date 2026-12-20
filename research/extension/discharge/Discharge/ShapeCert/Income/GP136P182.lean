import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fd757f4757e4757cf757b4757937576b7573e7570c756d4756967565,
        0x37560b755be7556c75515754ba7545a753f67538e75322752b27523e751c7751,
        0x4d750cf7504f74fcb74f4574ebc74e3274da574d1574c8474bf174b5c74ac674,
        0xa2e74996748fb74860747c47472774688745ea7454a744aa7440a74369742c87,
        0x422774185740e37404173fa073efe73e5c73dbb73d1973c7873bd773b3773a96,
        0x739f773957738b8738197377b736dd73640735a3735077346c733d1733367329,
        0xd732037316b730d37303c72fa572f0f72e7a72de672d5272cbf72c2c72b9b72b,
        0x0a72a79729ea7295b728cd7283f727b3727277269b7261172587724fe7247572,
        0x3ee72367722e07225b721d672152720ce7204b71fc971f4871ec771e4771dc87,
        0x1d4971ccb71c4e71bd171b5571ad971a5f719e57196b718f27187a718037178c,
        0x71716716a07162b715b671543714cf7145d713eb71379713087129871228711b,
        0x97114b710dd7106f7100270f9670f2a70ebf70e5470dea70d8070d1770cae70c,
        0x4670bdf70b7870b1170aab70a45709e07097c70918708b470851707ee7078c70,
        0x72a706c97066870608705a870549704ea7048b7042d703cf7037270315702b97,
        0x025d70201701a67014c700f1700977003e6ffe56ff8c6ff346fedc6fe856fe2e,
        0x6fdd76fd806fd2b6fcd56fc806fc2b6fbd66fb826fb2f6fadb6fa886fa366f9e,
        0x36f9916f9406f8ee6f89e6f84d6f7fd6f7ad6f75d6f70e6f6bf6f6706f6226f5,
        0xd46f5876f5396f4ec6f4a06f4536f4076f3bb6f3706f3256f2da6f28f6f2456f,
        0x1fb6f1b26f1686f11f6f0d66f08e6f0466effe6efb66ef6e6ef276eee16ee9a6,
        0xee546ee0e6edc86ed826ed3d6ecf86ecb36ec6f6ec2b6ebe76eba36eb606eb1c,
        0x6eada6ea976ea546ea126e9d06e98f6e94d6e90c6e8cb6e88a6e84a6e8096e7c,
        0x96e7896e74a6e70a6e6cb6e68c6e64e6e60f6e5d16e5936e5556e5176e4da6e4,
        0x9d6e4606e4236e3e66e3aa6e36e6e3326e2f66e2bb6e2806e2456e20a6e1cf6e,
        0x1946e15a6e1206e0e66e0ac6e0736e03a6e0006dfc86df8f6df566df1e6dee66,
        0xdeae6de766de3e6de076ddd06dd996dd626dd2b6dcf46dcbe6dc886dc526dc1c,
        0x6dbe66dbb16db7c6db466db116dadd6daa86da736da3f6da0b6d9d76d9a36d97,
        0x06d93c6d9096d8d66d8a36d8706d83d6d80b6d7d86d7a66d7746d7426d7106d6,
        0xdf6d6ae6d67c6d64b6d61a6d5e96d5b96d5886d5586d5286d4f76d4c86d4986d,
        0x4686d4396d4096d3da6d3ab6d37c6d34d6d31f6d2f06d2c26d2946d2656d2386,
        0xd20a6d1dc6d1af6d1816d1546d1276d0fa6d0cd6d0a06d0746d0476d01b6cfee,
        0x6cfc26cf966cf6b6cf3f6cf136cee86cebd6ce916ce666ce3b6ce116cde66cdb,
        0xb6cd916cd676cd3c6cd126cce86ccbf6cc956cc6b6cc426cc186cbef6cbc66cb,
        0x9d6cb746cb4b6cb236cafa6cad26caa96ca816ca596ca316ca096c9e26c9ba6c,
        0x9926c96b6c9446c91d6c8f56c8ce6c8a86c8816c85a6c8346c80d6c7e76c7c16,
        0xc79b6c7756c74f6c7296c7036c6de6c6b86c6936c66e6c6486c6236c5fe6c5da,
        0x6c5b56c5906c56c6c5476c5236c4fe6c4da6c4b66c4926c46e6c44b6c4276c40,
        0x36c3e06c3bd6c3996c3766c3536c3306c30d6c2ea6c2c86c2a56c2836c2606c2,
        0x3e6c21c6c1fa6c1d86c1b66c1946c1726c1506c12f6c10d6c0ec6c0cb6c0a96c,
        0x0886c0676c0466c0256c0056bfe46bfc36bfa36bf826bf626bf426bf226bf026,
        0xbee26bec26bea26be826be626be436be236be046bde56bdc66bda66bd876bd68,
        0x6bd4a6bd2b6bd0c6bced6bccf6bcb06bc926bc746bc556bc376bc196bbfb6bbd,
        0xd6bbc06bba26bb846bb676bb496bb2c6bb0e6baf16bad46bab76ba9a6ba7d6ba,
        0x606ba436ba266ba0a6b9ed6b9d16b9b46b9986b97c6b9606b9446b9286b90c6b,
        0x8f06b8d46b8b86b89d6b8816b8666b84a6b82f6b8136b7f86b7dd6b7c26b7a76,
        0xb78c6b7716b7576b73c6b7216b7076b6ec6b6d26b6b86b69d6b6836b6696b64f,
        0x6b6356b61b6b6016b5e86b5ce6b5b46b59b6b5816b5686b54f6b5356b51c6b50,
        0x36b4ea6b4d16b4b86b49f6b4866b46e6b4556b43c6b4246b40c6b3f36b3db6b3,
        0xc36b3aa6b3926b37a6b3626b34a6b3336b31b6b3036b2eb6b2d46b2bc6b2a56b,
        0x28e6b2766b25f6b2486b2316b21a6b2036b1ec6b1d56b1be6b1a76b1916b17a6,
        0xb1646b14d6b1376b1206b10a6b0f46b0de6b0c86b0b26b09c6b0866b0706b05a,
        0x6b0456b02f6b0196b0046afee6afd96afc46afae6af996af846af6f6af5a6af4,
        0x56af306af1b6af076aef26aedd6aec96aeb46aea06ae8b6ae776ae636ae4e6ae,
        0x3a6ae266ae126adfe6adea6add66adc26adaf6ad9b6ad876ad746ad606ad4d6a,
        0xd3a6ad266ad136ad006aced6acd96acc66acb36aca16ac8e6ac7b6ac686ac556,
        0xac436ac306ac1e6ac0b6abf96abe76abd46abc26abb06ab9e6ab8c6ab7a6ab68,
        0x6ab566ab446ab326ab216ab0f6aafe6aaec6aadb6aac96aab86aaa66aa956aa8,
        0x46aa736aa626aa516aa406aa2f6aa1e6aa0d6a9fd6a9ec6a9db6a9cb6a9ba6a9,
        0xaa6a9996a9896a9796a9696a9586a9486a9386a9286a9186a9086a8f86a8e96a,
        0x8d96a8c96a8ba6a8aa6a89b6a88b6a87c6a86c6a85d6a84e6a83f6a8306a8216,
        0xa8116a8036a7f46a7e56a7d66a7c76a7b96a7aa6a79b6a78d6a77e6a7706a762,
        0x6a7536a7456a7376a7296a71b6a70d6a6ff6a6f16a6e36a6d56a6c76a6ba6a6a,
        0xc6a69e6a6916a6836a6766a6686a65b6a64e6a6416a6336a6266a6196a60c6a5,
        0xff6a5f26a5e66a5d96a5cc6a5bf6a5b36a5a66a59a6a58d6a5816a5746a5686a,
        0x55c6a5506a5436a5376a52b6a51f6a5136a5076a4fc6a4f06a4e46a4d86a4cd6,
        0xa4c16a4b66a4aa6a49f6a4946a4886a47d6a4726a4676a45c6a4516a4466a43b,
        0x6a4306a4256a41a6a40f6a4056a3fa6a3f06a3e56a3db6a3d06a3c66a3bc6a3b,
        0x16a3a76a39d6a3936a3896a37f6a3756a36b6a3626a3586a34e6a3446a33b6a3,
        0x316a3286a31e6a3156a30c6a3026a2f96a2f06a2e76a2de6a2d56a2cc6a2c36a,
        0x2ba6a2b16a2a96a2a06a2976a28f6a2866a27e6a2756a26d6a2656a25c6a2546,
        0xa24c6a2446a23c6a2346a22c6a2246a21c6a2156a20d6a2056a1fe6a1f66a1ef,
        0x6a1e76a1e06a1d86a1d16a1ca6a1c36a1bc6a1b56a1ae6a1a76a1a06a1996a19,
        0x26a18b6a1856a17e6a1776a1716a16a6a1646a15e6a1576a1516a14b6a1456a1,
        0x3f6a1396a1336a12d6a1276a1216a11c6a1166a1106a10b6a1056a1006a0fa6a,
        0x0f56a0f06a0ea6a0e56a0e06a0db6a0d66a0d16a0cc6a0c76a0c26a0be6a0b96,
        0xa0b46a0b06a0ab6a0a76a0a26a09e6a09a6a0966a0916a08d6a0896a0856a081,
        0x6a07d6a07a6a0766a0726a06e6a06b6a0676a0646a0606a05d6a05a6a0576a05,
        0x36a0506a04d6a04a6a0476a0446a0416a03f6a03c6a0396a0376a0346a0326a0,
        0x2f6a02d6a02b6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0186a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757fe757f8757ec757da757c1757a37577f7575575725756f0756b5756757562,
        0xf755e57559575541754e87548a75428753c275357752ea75278752027518a751,
        0x0e7508f7500d74f8874f0074e7774deb74d5d74ccc74c3a74ba674b1174a7a74,
        0x9e274948748ad7481174775746d7746397459a744fa7445a743b974318742777,
        0x41d5741347409273ff073f4e73ead73e0b73d6a73cc873c2773b8773ae673a46,
        0x739a67390773868737ca7372c7368e735f173555734b97341e73383732e97325,
        0x0731b77311f7308772ff072f5a72ec572e3072d9c72d0872c7572be372b5272a,
        0xc172a31729a27291472886727f97276c726e172656725cc72542724b97243172,
        0x3aa723237229d7221872193721107208d7200a71f8871f0771e8771e0771d887,
        0x1d0a71c8c71c0f71b9371b1771a9c71a22719a87192f718b67183e717c771750,
        0x716db71665715f07157c715097149671423713b271341712d071260711f17118,
        0x271113710a67103870fcc70f6070ef470e8970e1f70db570d4b70ce370c7a70c,
        0x1270bab70b4470ade70a7870a13709ae7094a708e6708827081f707bd7075b70,
        0x6fa7069970638705d87057870519704ba7045c703fe703a170344702e77028b7,
        0x022f701d4701797011e700c47006b700116ffb96ff606ff086feb06fe596fe02,
        0x6fdac6fd556fd006fcaa6fc556fc016fbac6fb586fb056fab26fa5f6fa0c6f9b,
        0xa6f9686f9176f8c66f8756f8256f7d56f7856f7356f6e66f6986f6496f5fb6f5,
        0xad6f5606f5136f4c66f4796f42d6f3e16f3966f34a6f2ff6f2b56f26a6f2206f,
        0x1d66f18d6f1446f0fb6f0b26f06a6f0216efda6ef926ef4b6ef046eebd6ee776,
        0xee316edeb6eda56ed606ed1b6ecd66ec916ec4d6ec096ebc56eb816eb3e6eafb,
        0x6eab86ea766ea336e9f16e9af6e96e6e92c6e8eb6e8aa6e86a6e8296e7e96e7a,
        0x96e7696e72a6e6eb6e6ac6e66d6e62e6e5f06e5b26e5746e5366e4f96e4bb6e4,
        0x7e6e4416e4056e3c86e38c6e3506e3146e2d96e29d6e2626e2276e1ec6e1b26e,
        0x1776e13d6e1036e0c96e0906e0566e01d6dfe46dfab6df736df3a6df026deca6,
        0xde926de5a6de236ddeb6ddb46dd7d6dd466dd106dcd96dca36dc6d6dc376dc01,
        0x6dbcc6db966db616db2c6daf76dac26da8e6da596da256d9f16d9bd6d9896d95,
        0x66d9226d8ef6d8bc6d8896d8576d8246d7f26d7bf6d78d6d75b6d7296d6f86d6,
        0xc66d6956d6646d6336d6026d5d16d5a06d5706d5406d50f6d4df6d4b06d4806d,
        0x4506d4216d3f26d3c36d3946d3656d3366d3076d2d96d2ab6d27d6d24e6d2216,
        0xd1f36d1c56d1986d16a6d13d6d1106d0e36d0b66d08a6d05d6d0316d0056cfd8,
        0x6cfac6cf816cf556cf296cefe6ced26cea76ce7c6ce516ce266cdfb6cdd16cda,
        0x66cd7c6cd516cd276ccfd6ccd36ccaa6cc806cc566cc2d6cc046cbdb6cbb26cb,
        0x896cb606cb376cb0e6cae66cabe6ca956ca6d6ca456ca1d6c9f56c9ce6c9a66c,
        0x97f6c9576c9306c9096c8e26c8bb6c8946c86e6c8476c8206c7fa6c7d46c7ae6,
        0xc7886c7626c73c6c7166c6f06c6cb6c6a56c6806c65b6c6366c6116c5ec6c5c7,
        0x6c5a26c57e6c5596c5356c5116c4ec6c4c86c4a46c4806c45d6c4396c4156c3f,
        0x26c3ce6c3ab6c3886c3656c3426c31f6c2fc6c2d96c2b66c2946c2716c24f6c2,
        0x2d6c20b6c1e96c1c76c1a56c1836c1616c13f6c11e6c0fd6c0db6c0ba6c0996c,
        0x0786c0576c0366c0156bff46bfd46bfb36bf936bf726bf526bf326bf126bef26,
        0xbed26beb26be926be726be536be336be146bdf46bdd56bdb66bd976bd786bd59,
        0x6bd3a6bd1b6bcfd6bcde6bcc06bca16bc836bc656bc466bc286bc0a6bbec6bbc,
        0xe6bbb16bb936bb756bb586bb3a6bb1d6bb006bae36bac56baa86ba8b6ba6e6ba,
        0x526ba356ba186b9fc6b9df6b9c36b9a66b98a6b96e6b9526b9366b91a6b8fe6b,
        0x8e26b8c66b8aa6b88f6b8736b8586b83c6b8216b8066b7eb6b7d06b7b56b79a6,
        0xb77f6b7646b7496b72f6b7146b6fa6b6df6b6c56b6aa6b6906b6766b65c6b642,
        0x6b6286b60e6b5f46b5db6b5c16b5a86b58e6b5756b55b6b5426b5296b5106b4f,
        0x66b4dd6b4c46b4ac6b4936b47a6b4616b4496b4306b4186b3ff6b3e76b3cf6b3,
        0xb66b39e6b3866b36e6b3566b33e6b3276b30f6b2f76b2e06b2c86b2b16b2996b,
        0x2826b26b6b2536b23c6b2256b20e6b1f76b1e06b1ca6b1b36b19c6b1856b16f6,
        0xb1586b1426b12c6b1156b0ff6b0e96b0d36b0bd6b0a76b0916b07b6b0656b04f,
        0x6b03a6b0246b00f6aff96afe46afce6afb96afa46af8f6af7a6af656af506af3,
        0xb6af266af116aefc6aee86aed36aebe6aeaa6ae956ae816ae6d6ae586ae446ae,
        0x306ae1c6ae086adf46ade06adcc6adb96ada56ad916ad7e6ad6a6ad576ad436a,
        0xd306ad1d6ad096acf66ace36acd06acbd6acaa6ac976ac846ac726ac5f6ac4c6,
        0xac3a6ac276ac156ac026abf06abdd6abcb6abb96aba76ab956ab836ab716ab5f,
        0x6ab4d6ab3b6ab2a6ab186ab066aaf56aae36aad26aac06aaaf6aa9e6aa8d6aa7,
        0xb6aa6a6aa596aa486aa376aa276aa166aa056a9f46a9e46a9d36a9c26a9b26a9,
        0xa26a9916a9816a9716a9606a9506a9406a9306a9206a9106a9006a8f16a8e16a,
        0x8d16a8c16a8b26a8a26a8936a8836a8746a8656a8566a8466a8376a8286a8196,
        0xa80a6a7fb6a7ec6a7dd6a7cf6a7c06a7b16a7a36a7946a7866a7776a7696a75a,
        0x6a74c6a73e6a7306a7226a7146a7066a6f86a6ea6a6dc6a6ce6a6c06a6b36a6a,
        0x56a6976a68a6a67d6a66f6a6626a6546a6476a63a6a62d6a6206a6136a6066a5,
        0xf96a5ec6a5df6a5d26a5c66a5b96a5ac6a5a06a5936a5876a57a6a56e6a5626a,
        0x5566a5496a53d6a5316a5256a5196a50d6a5016a4f66a4ea6a4de6a4d36a4c76,
        0xa4bb6a4b06a4a56a4996a48e6a4836a4776a46c6a4616a4566a44b6a4406a435,
        0x6a42a6a4206a4156a40a6a3ff6a3f56a3ea6a3e06a3d66a3cb6a3c16a3b76a3a,
        0xc6a3a26a3986a38e6a3846a37a6a3706a3666a35d6a3536a3496a3406a3366a3,
        0x2d6a3236a31a6a3106a3076a2fe6a2f56a2eb6a2e26a2d96a2d06a2c76a2bf6a,
        0x2b66a2ad6a2a46a29c6a2936a28b6a2826a27a6a2716a2696a2616a2586a2506,
        0xa2486a2406a2386a2306a2286a2206a2186a2116a2096a2016a1fa6a1f26a1eb,
        0x6a1e36a1dc6a1d56a1ce6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a1956a18,
        0xf6a1886a1816a17b6a1746a16e6a1676a1616a15b6a1546a14e6a1486a1426a1,
        0x3c6a1366a1306a12a6a1246a11e6a1196a1136a10d6a1086a1026a0fd6a0f86a,
        0x0f26a0ed6a0e86a0e36a0dd6a0d86a0d36a0cf6a0ca6a0c56a0c06a0bb6a0b76,
        0xa0b26a0ae6a0a96a0a56a0a06a09c6a0986a0946a08f6a08b6a0876a0836a07f,
        0x6a07c6a0786a0746a0706a06d6a0696a0666a0626a05f6a05b6a0586a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03d6a03b6a0386a0356a0336a0306a0,
        0x2e6a02c6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 182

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
        checkHeight grid (reachTick 136 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 182 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 182 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 182 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 182 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 182 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 182 :=
    (Slice.join 139711
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 182 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 182 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 182 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 182 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P182
