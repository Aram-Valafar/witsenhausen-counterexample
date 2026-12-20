import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ff678fd778fa578f5f78f0678e9c78e1e78d9178cf478c4878b8d78ac,
        0x7789f4789167882d7873d78644785457843f78333782237810f77ff877ede77d,
        0xc177ca477b8577a65779457782577705775e6774c8773ab7728e771747705b76,
        0xf4476e2f76d1b76c0976afa769ed768e2767d9766d3765cf764cd763ce762d17,
        0x61d6760de75fe875ef475e0375d1475c2875b3d75a55759707588d757ab756cc,
        0x755ef755157543c7536675291751bf750ee7502074f5374e8974dc074cfa74c3,
        0x574b7274ab1749f17493374877747bd747047464d74598744e47443274381742,
        0xd27422574178740ce7402573f7d73ed673e3173d8e73ceb73c4a73bab73b0c73,
        0xa6f739d3739387389f7380773770736da73645735b17351f7348d733fd7336d7,
        0x32df73252731c67313b730b17302772f9f72f1872e9272e0c72d8872d0472c82,
        0x72c0072b7f72aff72a8072a0272984729087288c72811727977271d726a57262,
        0xd725b67253f724ca72455723e17236d722fb7228972217721a772137720c7720,
        0x5971feb71f7d71f1171ea471e3971dce71d6471cfa71c9171c2971bc171b5a71,
        0xaf371a8d71a28719c37195e718fa7189771834717d2717707170f716ae7164e7,
        0x15ee7158f71530714d27147471417713ba7135e71302712a77124c711f271197,
        0x7113e710e57108c7103470fdc70f8570f2e70ed770e8170e2b70dd670d8170d2,
        0xd70cd970c8570c3270bdf70b8c70b3a70ae870a9770a46709f5709a570955709,
        0x05708b67086770819707ca7077d7072f706e27069570649705fd705b17056570,
        0x51a704cf704857043a703f1703a77035e70315702cc702847023c701f4701ad7,
        0x01657011f700d8700927004c700066ffc16ff7b6ff376fef26feae6fe6a6fe26,
        0x6fde26fd9f6fd5c6fd196fcd76fc956fc536fc116fbd06fb8e6fb4d6fb0d6fac,
        0xc6fa8c6fa4c6fa0d6f9cd6f98e6f94f6f9106f8d26f8936f8556f8176f7da6f7,
        0x9c6f75f6f7226f6e66f6a96f66d6f6316f5f56f5ba6f57e6f5436f5086f4cd6f,
        0x4936f4596f41e6f3e56f3ab6f3716f3386f2ff6f2c66f28d6f2556f21d6f1e46,
        0xf1ad6f1756f13d6f1066f0cf6f0986f0616f02b6eff46efbe6ef886ef526ef1c,
        0x6eee76eeb26ee7c6ee486ee136edde6edaa6ed766ed416ed0e6ecda6eca66ec7,
        0x36ec406ec0d6ebda6eba76eb756eb426eb106eade6eaac6ea7a6ea496ea176e9,
        0xe66e9b56e9846e9536e9236e8f26e8c26e8926e8626e8326e8026e7d26e7a36e,
        0x7746e7456e7166e6e76e6b86e68a6e65b6e62d6e5ff6e5d16e5a36e5766e5486,
        0xe51b6e4ed6e4c06e4936e4666e43a6e40d6e3e16e3b46e3886e35c6e3306e305,
        0x6e2d96e2ae6e2826e2576e22c6e2016e1d66e1ab6e1816e1566e12c6e1026e0d,
        0x86e0ae6e0846e05a6e0316e0076dfde6dfb46df8b6df626df3a6df116dee86de,
        0xc06de976de6f6de476de1f6ddf76ddcf6dda76dd806dd586dd316dd0a6dce36d,
        0xcbc6dc956dc6e6dc476dc216dbfa6dbd46dbae6db886db626db3c6db166daf06,
        0xdacb6daa56da806da5b6da366da116d9ec6d9c76d9a26d97d6d9596d9356d910,
        0x6d8ec6d8c86d8a46d8806d85c6d8386d8156d7f16d7ce6d7ab6d7876d7646d74,
        0x16d71e6d6fc6d6d96d6b66d6946d6716d64f6d62d6d60b6d5e86d5c76d5a56d5,
        0x836d5616d5406d51e6d4fd6d4db6d4ba6d4996d4786d4576d4366d4166d3f56d,
        0x3d46d3b46d3936d3736d3536d3336d3136d2f36d2d36d2b36d2936d2746d2546,
        0xd2356d2166d1f66d1d76d1b86d1996d17a6d15b6d13d6d11e6d0ff6d0e16d0c2,
        0x6d0a46d0866d0686d04a6d02c6d00e6cff06cfd26cfb46cf976cf796cf5c6cf3,
        0xf6cf216cf046cee76ceca6cead6ce906ce736ce576ce3a6ce1d6ce016cde56cd,
        0xc86cdac6cd906cd746cd586cd3c6cd206cd046cce86cccd6ccb16cc966cc7a6c,
        0xc5f6cc446cc296cc0d6cbf26cbd86cbbd6cba26cb876cb6c6cb526cb376cb1d6,
        0xcb026cae86cace6cab46ca9a6ca806ca666ca4c6ca326ca186c9ff6c9e56c9cc,
        0x6c9b26c9996c97f6c9666c94d6c9346c91b6c9026c8e96c8d06c8b86c89f6c88,
        0x66c86e6c8556c83d6c8246c80c6c7f46c7dc6c7c46c7ac6c7946c77c6c7646c7,
        0x4c6c7356c71d6c7066c6ee6c6d76c6bf6c6a86c6916c67a6c6636c64c6c6356c,
        0x61e6c6076c5f06c5da6c5c36c5ad6c5966c5806c5696c5536c53d6c5276c5106,
        0xc4fa6c4e46c4cf6c4b96c4a36c48d6c4776c4626c44c6c4376c4216c40c6c3f7,
        0x6c3e26c3cc6c3b76c3a26c38d6c3786c3636c34f6c33a6c3256c3116c2fc6c2e,
        0x86c2d36c2bf6c2aa6c2966c2826c26e6c25a6c2466c2326c21e6c20a6c1f66c1,
        0xe36c1cf6c1bb6c1a86c1946c1816c16e6c15a6c1476c1346c1216c10e6c0fb6c,
        0x0e86c0d56c0c26c0af6c09d6c08a6c0776c0656c0526c0406c02d6c01b6c0096,
        0xbff76bfe56bfd26bfc06bfae6bf9d6bf8b6bf796bf676bf556bf446bf326bf21,
        0x6bf0f6befe6beed6bedb6beca6beb96bea86be976be866be756be646be536be4,
        0x26be316be216be106be006bdef6bddf6bdce6bdbe6bdae6bd9d6bd8d6bd7d6bd,
        0x6d6bd5d6bd4d6bd3d6bd2d6bd1d6bd0e6bcfe6bcee6bcdf6bccf6bcc06bcb06b,
        0xca16bc926bc836bc736bc646bc556bc466bc376bc286bc196bc0b6bbfc6bbed6,
        0xbbde6bbd06bbc16bbb36bba46bb966bb886bb796bb6b6bb5d6bb4f6bb416bb33,
        0x6bb256bb176bb096bafb6baed6bae06bad26bac46bab76baa96ba9c6ba8f6ba8,
        0x16ba746ba676ba5a6ba4d6ba3f6ba326ba266ba196ba0c6b9ff6b9f26b9e66b9,
        0xd96b9cc6b9c06b9b36b9a76b99a6b98e6b9826b9766b96a6b95d6b9516b9456b,
        0x9396b92d6b9226b9166b90a6b8fe6b8f36b8e76b8dc6b8d06b8c56b8b96b8ae6,
        0xb8a36b8976b88c6b8816b8766b86b6b8606b8556b84a6b83f6b8356b82a6b81f,
        0x6b8156b80a6b8006b7f56b7eb6b7e16b7d66b7cc6b7c26b7b86b7ae6b7a46b79,
        0xa6b7906b7866b77c6b7726b7686b75f6b7556b74c6b7426b7396b72f6b7266b7,
        0x1d6b7136b70a6b7016b6f86b6ef6b6e66b6dd6b6d46b6cb6b6c26b6ba6b6b16b,
        0x6a86b6a06b6976b68f6b6876b67e6b6766b66e6b6656b65d6b6556b64d6b6456,
        0xb63d6b6356b62d6b6266b61e6b6166b60f6b6076b6006b5f86b5f16b5e96b5e2,
        0x6b5db6b5d46b5cc6b5c56b5be6b5b76b5b06b5a96b5a36b59c6b5956b58e6b58,
        0x86b5816b57b6b5746b56e6b5686b5616b55b6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5256b5206b51a6b5146b50f6b5096b5046b4fe6b4f96b4f46b,
        0x4ef6b4e96b4e46b4df6b4da6b4d56b4d06b4cc6b4c76b4c26b4bd6b4b96b4b46,
        0xb4b06b4ab6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4766b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffb78fe778fbe78f8278f3278ed178e5d78dd878d4378c9e78bea78b2978a5,
        0xd78984788a1787b4786c0785c3784c1783b8782aa781987808377f6a77e4e77d,
        0x3277c1377af4779d4778b4777947767477556774387731b77200770e676fce76,
        0xeb876da476c9176b8176a73769677685d76755766507654d7644d7634e762527,
        0x61597606275f6d75e7b75d8b75c9d75bb275ac9759e2758fe7581b7573b7565d,
        0x75581754a8753d0752fb75227751567508774fb974eee74e2474d5c74c9774bd,
        0x374b1174a5074992748d57481a74760746a8745f27453e7448b743d974329742,
        0x7b741ce741237407973fd073f2973e8373ddf73d3c73c9a73bfa73b5b73abd73,
        0xa2173985738eb73852737bb737247368f735fb73568734d673445733b5733267,
        0x32987320c73180730f57306c72fe372f5b72ed572e4f72dca72d4672cc372c41,
        0x72bbf72b3f72abf72a41729c372946728ca7284e727d47275a726e172669725f,
        0x17257a725047248f7241b723a772334722c172250721df7216e720ff72090720,
        0x2171fb471f4771eda71e6f71e0371d9971d2f71cc671c5d71bf571b8d71b2671,
        0xac071a5a719f5719907192c718c87186571803717a17173f716de7167e7161e7,
        0x15bf7156071501714a371446713e97138c71330712d4712797121f711c47116b,
        0x71111710b8710607100870fb070f5970f0270eac70e5670e0170dac70d5770d0,
        0x370caf70c5b70c0870bb570b6370b1170abf70a6e70a1d709cd7097d7092d708,
        0xdd7088e70840707f1707a37075670708706bb7066f70623705d77058b7054070,
        0x4f5704aa7046070415703cc7038270339702f0702a87026070218701d0701897,
        0x0142700fb700b57006f700296ffe36ff9e6ff596ff146fed06fe8c6fe486fe04,
        0x6fdc16fd7d6fd3b6fcf86fcb66fc746fc326fbf06fbaf6fb6e6fb2d6faed6faa,
        0xc6fa6c6fa2c6f9ed6f9ad6f96e6f92f6f8f16f8b26f8746f8366f7f96f7bb6f7,
        0x7e6f7416f7046f6c76f68b6f64f6f6136f5d76f59c6f5616f5266f4eb6f4b06f,
        0x4766f43b6f4016f3c86f38e6f3556f31b6f2e26f2aa6f2716f2396f2006f1c86,
        0xf1916f1596f1226f0ea6f0b36f07c6f0466f00f6efd96efa36ef6d6ef376ef02,
        0x6eecc6ee976ee626ee2d6edf86edc46ed906ed5b6ed286ecf46ecc06ec8d6ec5,
        0x96ec266ebf36ebc06eb8e6eb5b6eb296eaf76eac56ea936ea616ea306e9ff6e9,
        0xcd6e99c6e96c6e93b6e90a6e8da6e8aa6e87a6e84a6e81a6e7ea6e7bb6e78b6e,
        0x75c6e72d6e6fe6e6d06e6a16e6726e6446e6166e5e86e5ba6e58c6e55f6e5316,
        0xe5046e4d76e4aa6e47d6e4506e4236e3f76e3cb6e39e6e3726e3466e31b6e2ef,
        0x6e2c36e2986e26d6e2416e2166e1eb6e1c16e1966e16b6e1416e1176e0ed6e0c,
        0x36e0996e06f6e0456e01c6dff26dfc96dfa06df776df4e6df256defc6ded46de,
        0xab6de836de5b6de336de0b6dde36ddbb6dd946dd6c6dd456dd1d6dcf66dccf6d,
        0xca86dc816dc5b6dc346dc0e6dbe76dbc16db9b6db756db4f6db296db036dade6,
        0xdab86da936da6d6da486da236d9fe6d9d96d9b46d9906d96b6d9476d9226d8fe,
        0x6d8da6d8b66d8926d86e6d84a6d8276d8036d7e06d7bc6d7996d7766d7536d73,
        0x06d70d6d6ea6d6c86d6a56d6826d6606d63e6d61c6d5f96d5d86d5b66d5946d5,
        0x726d5506d52f6d50d6d4ec6d4cb6d4aa6d4896d4686d4476d4266d4056d3e56d,
        0x3c46d3a46d3836d3636d3436d3236d3036d2e36d2c36d2a36d2846d2646d2456,
        0xd2256d2066d1e76d1c86d1a96d18a6d16b6d14c6d12d6d10f6d0f06d0d26d0b3,
        0x6d0956d0776d0596d03b6d01d6cfff6cfe16cfc36cfa66cf886cf6b6cf4d6cf3,
        0x06cf136cef66ced86cebc6ce9f6ce826ce656ce486ce2c6ce0f6cdf36cdd66cd,
        0xba6cd9e6cd826cd666cd4a6cd2e6cd126ccf66ccdb6ccbf6cca46cc886cc6d6c,
        0xc516cc366cc1b6cc006cbe56cbca6cbaf6cb946cb7a6cb5f6cb456cb2a6cb106,
        0xcaf56cadb6cac16caa76ca8d6ca736ca596ca3f6ca256ca0c6c9f26c9d86c9bf,
        0x6c9a56c98c6c9736c95a6c9416c9276c90e6c8f66c8dd6c8c46c8ab6c8936c87,
        0xa6c8616c8496c8316c8186c8006c7e86c7d06c7b86c7a06c7886c7706c7586c7,
        0x416c7296c7116c6fa6c6e36c6cb6c6b46c69d6c6856c66e6c6576c6406c6296c,
        0x6136c5fc6c5e56c5ce6c5b86c5a16c58b6c5746c55e6c5486c5326c51c6c5056,
        0xc4ef6c4d96c4c46c4ae6c4986c4826c46d6c4576c4426c42c6c4176c4016c3ec,
        0x6c3d76c3c26c3ad6c3986c3836c36e6c3596c3446c3306c31b6c3066c2f26c2d,
        0xd6c2c96c2b56c2a06c28c6c2786c2646c2506c23c6c2286c2146c2006c1ed6c1,
        0xd96c1c56c1b26c19e6c18b6c1776c1646c1516c13d6c12a6c1176c1046c0f16c,
        0x0de6c0cb6c0b96c0a66c0936c0816c06e6c05b6c0496c0376c0246c0126c0006,
        0xbfee6bfdb6bfc96bfb76bfa66bf946bf826bf706bf5e6bf4d6bf3b6bf2a6bf18,
        0x6bf076bef56bee46bed36bec16beb06be9f6be8e6be7d6be6c6be5b6be4b6be3,
        0xa6be296be186be086bdf76bde76bdd66bdc66bdb66bda56bd956bd856bd756bd,
        0x656bd556bd456bd356bd256bd166bd066bcf66bce76bcd76bcc86bcb86bca96b,
        0xc996bc8a6bc7b6bc6c6bc5d6bc4e6bc3f6bc306bc216bc126bc036bbf46bbe66,
        0xbbd76bbc86bbba6bbac6bb9d6bb8f6bb806bb726bb646bb566bb486bb3a6bb2c,
        0x6bb1e6bb106bb026baf46bae76bad96bacb6babe6bab06baa36ba956ba886ba7,
        0xb6ba6d6ba606ba536ba466ba396ba2c6ba1f6ba126ba056b9f96b9ec6b9df6b9,
        0xd36b9c66b9ba6b9ad6b9a16b9946b9886b97c6b9706b9636b9576b94b6b93f6b,
        0x9336b9286b91c6b9106b9046b8f96b8ed6b8e16b8d66b8ca6b8bf6b8b46b8a86,
        0xb89d6b8926b8876b87c6b8716b8666b85b6b8506b8456b83a6b82f6b8256b81a,
        0x6b80f6b8056b7fa6b7f06b7e66b7db6b7d16b7c76b7bd6b7b36b7a96b79f6b79,
        0x56b78b6b7816b7776b76d6b7646b75a6b7506b7476b73d6b7346b72b6b7216b7,
        0x186b70f6b7066b6fc6b6f36b6ea6b6e16b6d96b6d06b6c76b6be6b6b56b6ad6b,
        0x6a46b69c6b6936b68b6b6826b67a6b6726b6696b6616b6596b6516b6496b6416,
        0xb6396b6316b62a6b6226b61a6b6126b60b6b6036b5fc6b5f46b5ed6b5e66b5de,
        0x6b5d76b5d06b5c96b5c26b5bb6b5b46b5ad6b5a66b59f6b5986b5926b58b6b58,
        0x56b57e6b5786b5716b56b6b5646b55e6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5286b5226b51d6b5176b5126b50c6b5076b5016b4fc6b4f66b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c46b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a06b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4786b4756b4716b46d6b46a6b4666b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 196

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
        checkHeight grid (reachTick 141 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 196 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 196 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 196 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 196 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 196 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 196 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P196
