import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P180

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074ffe74ff674fea74fd974fc374fa974f8974f6674f3d74f1074edf74ea,
        0x974e6f74e3174def74da974d5f74d1174cbf74c6a74c1274bb674b5774af574a,
        0x9074a29749be74951748e17486f747fa747847470b7469174614745967451674,
        0x495744127438e7430874282741fa74171740e77405d73fd173f4573eb873e2b7,
        0x3d9d73d0e73c7f73bf073b6173ad173a41739b07392073890737ff7376f736df,
        0x7364e735be7352e7349e7340e7337e732ef73260731d173143730b57302772f9,
        0xa72f0d72e8072df472d6872cdd72c5272bc872b3e72ab472a2b729a37291b728,
        0x937280c72786727007267b725f672572724ee7246b723e972367722e57226472,
        0x1e472164720e57206771fe871f6b71eee71e7271df671d7b71d0071c8671c0d7,
        0x1b9471b1c71aa471a2d719b671940718cb71856717e17176d716fa7168771615,
        0x715a371532714c271452713e271373713057129771229711bc71150710e47107,
        0x97100e70fa370f3a70ed070e6770dff70d9770d3070cc970c6270bfc70b9770b,
        0x3270acd70a6970a05709a27093f708dd7087b7081a707b970758706f87069970,
        0x639705db7057c7051e704c17046470407703ab7034f702f3702987023e701e47,
        0x018a70130700d77007e700266ffce6ff776ff1f6fec96fe726fe1c6fdc76fd71,
        0x6fd1c6fcc86fc736fc1f6fbcc6fb796fb266fad36fa816fa2f6f9de6f98d6f93,
        0xc6f8ec6f89b6f84c6f7fc6f7ad6f75e6f70f6f6c16f6736f6266f5d86f58c6f5,
        0x3f6f4f26f4a66f45b6f40f6f3c46f3796f32f6f2e46f29a6f2516f2076f1be6f,
        0x1756f12d6f0e46f09c6f0556f00d6efc66ef7f6ef386eef26eeac6ee666ee206,
        0xeddb6ed966ed516ed0c6ecc86ec846ec406ebfd6ebb96eb766eb336eaf16eaae,
        0x6ea6c6ea2a6e9e96e9a76e9666e9256e8e56e8a46e8646e8246e7e46e7a56e76,
        0x56e7266e6e76e6a96e66a6e62c6e5ee6e5b06e5726e5356e4f86e4bb6e47e6e4,
        0x426e4056e3c96e38d6e3526e3166e2db6e2a06e2656e22a6e1f06e1b56e17b6e,
        0x1416e1086e0ce6e0956e05c6e0236dfea6dfb16df796df416df096ded16de996,
        0xde626de2a6ddf36ddbc6dd866dd4f6dd196dce26dcac6dc766dc416dc0b6dbd6,
        0x6dba16db6c6db376db026dacd6da996da656da316d9fd6d9c96d9966d9626d92,
        0xf6d8fc6d8c96d8966d8646d8316d7ff6d7cd6d79b6d7696d7386d7066d6d56d6,
        0xa46d6726d6426d6116d5e06d5b06d57f6d54f6d51f6d4ef6d4c06d4906d4616d,
        0x4316d4026d3d36d3a46d3766d3476d3196d2ea6d2bc6d28e6d2606d2326d2056,
        0xd1d76d1aa6d17d6d14f6d1226d0f66d0c96d09c6d0706d0446d0176cfeb6cfbf,
        0x6cf946cf686cf3c6cf116cee66cebb6ce8f6ce656ce3a6ce0f6cde56cdba6cd9,
        0x06cd666cd3c6cd126cce86ccbe6cc946cc6b6cc426cc186cbef6cbc66cb9d6cb,
        0x756cb4c6cb236cafb6cad36caab6ca826ca5a6ca336ca0b6c9e36c9bc6c9946c,
        0x96d6c9466c91f6c8f86c8d16c8aa6c8836c85d6c8366c8106c7ea6c7c46c79e6,
        0xc7786c7526c72c6c7076c6e16c6bc6c6976c6716c64c6c6276c6026c5de6c5b9,
        0x6c5946c5706c54c6c5276c5036c4df6c4bb6c4976c4736c4506c42c6c4096c3e,
        0x56c3c26c39f6c37c6c3596c3366c3136c2f06c2ce6c2ab6c2896c2666c2446c2,
        0x226c2006c1de6c1bc6c19a6c1786c1576c1356c1146c0f36c0d16c0b06c08f6c,
        0x06e6c04d6c02c6c00c6bfeb6bfcb6bfaa6bf8a6bf696bf496bf296bf096bee96,
        0xbec96beaa6be8a6be6a6be4b6be2b6be0c6bded6bdce6bdaf6bd906bd716bd52,
        0x6bd336bd146bcf66bcd76bcb96bc9a6bc7c6bc5e6bc406bc226bc046bbe66bbc,
        0x86bbab6bb8d6bb706bb526bb356bb176bafa6badd6bac06baa36ba866ba696ba,
        0x4c6ba306ba136b9f76b9da6b9be6b9a26b9856b9696b94d6b9316b9156b8f96b,
        0x8de6b8c26b8a66b88b6b86f6b8546b8396b81d6b8026b7e76b7cc6b7b16b7966,
        0xb77b6b7616b7466b72b6b7116b6f66b6dc6b6c26b6a86b68d6b6736b6596b63f,
        0x6b6256b60c6b5f26b5d86b5bf6b5a56b58c6b5726b5596b5406b5276b50d6b4f,
        0x46b4db6b4c36b4aa6b4916b4786b4606b4476b42f6b4166b3fe6b3e56b3cd6b3,
        0xb56b39d6b3856b36d6b3556b33d6b3266b30e6b2f66b2df6b2c76b2b06b2986b,
        0x2816b26a6b2536b23c6b2256b20e6b1f76b1e06b1c96b1b26b19c6b1856b16f6,
        0xb1586b1426b12b6b1156b0ff6b0e96b0d36b0bd6b0a76b0916b07b6b0656b050,
        0x6b03a6b0246b00f6aff96afe46afcf6afb96afa46af8f6af7a6af656af506af3,
        0xb6af266af126aefd6aee86aed46aebf6aeab6ae966ae826ae6e6ae596ae456ae,
        0x316ae1d6ae096adf56ade16adcd6adba6ada66ad926ad7f6ad6b6ad586ad446a,
        0xd316ad1e6ad0b6acf76ace46acd16acbe6acab6ac996ac866ac736ac606ac4e6,
        0xac3b6ac296ac166ac046abf16abdf6abcd6abbb6aba96ab976ab856ab736ab61,
        0x6ab4f6ab3d6ab2c6ab1a6ab086aaf76aae56aad46aac26aab16aaa06aa8f6aa7,
        0xe6aa6d6aa5b6aa4b6aa3a6aa296aa186aa076a9f76a9e66a9d56a9c56a9b46a9,
        0xa46a9946a9836a9736a9636a9536a9436a9336a9236a9136a9036a8f36a8e36a,
        0x8d46a8c46a8b46a8a56a8956a8866a8776a8676a8586a8496a83a6a82b6a81c6,
        0xa80d6a7fe6a7ef6a7e06a7d16a7c36a7b46a7a56a7976a7886a77a6a76c6a75d,
        0x6a74f6a7416a7336a7246a7166a7086a6fa6a6ed6a6df6a6d16a6c36a6b66a6a,
        0x86a69a6a68d6a67f6a6726a6656a6576a64a6a63d6a6306a6236a6166a6096a5,
        0xfc6a5ef6a5e26a5d56a5c96a5bc6a5af6a5a36a5966a58a6a57d6a5716a5656a,
        0x5596a54c6a5406a5346a5286a51c6a5106a5056a4f96a4ed6a4e16a4d66a4ca6,
        0xa4be6a4b36a4a86a49c6a4916a4866a47a6a46f6a4646a4596a44e6a4436a438,
        0x6a42d6a4236a4186a40d6a4036a3f86a3ed6a3e36a3d96a3ce6a3c46a3ba6a3a,
        0xf6a3a56a39b6a3916a3876a37d6a3736a3696a3606a3566a34c6a3436a3396a3,
        0x2f6a3266a31d6a3136a30a6a3016a2f86a2ee6a2e56a2dc6a2d36a2ca6a2c16a,
        0x2b96a2b06a2a76a29e6a2966a28d6a2856a27c6a2746a26c6a2636a25b6a2536,
        0xa24b6a2436a23b6a2336a22b6a2236a21b6a2136a20c6a2046a1fd6a1f56a1ed,
        0x6a1e66a1df6a1d76a1d06a1c96a1c26a1bb6a1b46a1ad6a1a66a19f6a1986a19,
        0x16a18a6a1846a17d6a1776a1706a16a6a1636a15d6a1576a1506a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1216a11b6a1156a1106a10a6a1056a0ff6a0fa6a,
        0x0f46a0ef6a0ea6a0e56a0e06a0da6a0d56a0d16a0cc6a0c76a0c26a0bd6a0b96,
        0xa0b46a0af6a0ab6a0a66a0a26a09e6a0996a0956a0916a08d6a0896a0856a081,
        0x6a07d6a0796a0766a0726a06e6a06b6a0676a0646a0606a05d6a05a6a0566a05,
        0x36a0506a04d6a04a6a0476a0446a0416a03f6a03c6a0396a0376a0346a0326a0,
        0x2f6a02d6a02a6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0186a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74fff74ffa74ff074fe174fce74fb674f9974f7774f5174f2774ef874ec474e8,
        0xc74e5074e1074dcc74d8474d3874ce874c9574c3e74be474b8774b2674ac374a,
        0x5c749f37498774919748a874834747bf74747746ce74652745d574556744d574,
        0x453743d07434b742c57423e741b57412c740a27401773f8b73efe73e7173de37,
        0x3d5573cc773c3873ba873b1873a88739f873968738d873847737b77372673696,
        0x7360673576734e673456733c673337732a7732197318a730fc7306e72fe072f5,
        0x372ec672e3a72dae72d2272c9772c0c72b8272af972a6f729e77295e728d7728,
        0x50727c972743726bd72638725b472530724ac7242a723a772326722a47222472,
        0x1a472124720a67202771faa71f2c71eb071e3471db871d3e71cc371c4971bd07,
        0x1b5871ae071a68719f17197b71905718907181b717a771734716c17164e715dc,
        0x7156b714fa7148a7141a713aa7133c712ce71260711f3711867111a710ae7104,
        0x370fd870f6e70f0570e9c70e3370dcb70d6370cfc70c9570c2f70bc970b6470a,
        0xff70a9b70a37709d4709717090e708ac7084a707e97078970728706c87066970,
        0x60a705ab7054d704f07049270435703d97037d70321702c67026b70211701b67,
        0x015d70104700ab700526fffa6ffa26ff4b6fef46fe9d6fe476fdf16fd9c6fd47,
        0x6fcf26fc9d6fc496fbf66fba26fb4f6fafd6faaa6fa586fa076f9b56f9646f91,
        0x46f8c36f8736f8246f7d46f7856f7376f6e86f69a6f64c6f5ff6f5b26f5656f5,
        0x196f4cc6f4806f4356f3ea6f39f6f3546f3096f2bf6f2756f22c6f1e36f19a6f,
        0x1516f1086f0c06f0786f0316efe96efa26ef5c6ef156eecf6ee896ee436edfd6,
        0xedb86ed736ed2f6ecea6eca66ec626ec1e6ebdb6eb986eb556eb126ead06ea8d,
        0x6ea4b6ea0a6e9c86e9876e9466e9056e8c46e8846e8446e8046e7c46e7856e74,
        0x66e7076e6c86e6896e64b6e60d6e5cf6e5916e5546e5176e4d96e49d6e4606e4,
        0x246e3e76e3ab6e3706e3346e2f96e2bd6e2826e2486e20d6e1d36e1986e15e6e,
        0x1246e0eb6e0b16e0786e03f6e0066dfce6df956df5d6df256deed6deb56de7d6,
        0xde466de0f6ddd86dda16dd6a6dd346dcfd6dcc76dc916dc5c6dc266dbf06dbbb,
        0x6db866db516db1c6dae86dab36da7f6da4b6da176d9e36d9af6d97c6d9496d91,
        0x66d8e36d8b06d87d6d84b6d8186d7e66d7b46d7826d7506d71f6d6ed6d6bc6d6,
        0x8b6d65a6d6296d5f86d5c86d5986d5676d5376d5076d4d76d4a86d4786d4496d,
        0x41a6d3eb6d3bc6d38d6d35e6d3306d3016d2d36d2a56d2776d2496d21b6d1ee6,
        0xd1c06d1936d1666d1396d10c6d0df6d0b36d0866d05a6d02d6d0016cfd56cfaa,
        0x6cf7e6cf526cf276cefb6ced06cea56ce7a6ce4f6ce246cdfa6cdcf6cda56cd7,
        0xb6cd516cd276ccfd6ccd36cca96cc806cc566cc2d6cc046cbdb6cbb26cb896cb,
        0x606cb386cb0f6cae76cabf6ca966ca6e6ca476ca1f6c9f76c9cf6c9a86c9816c,
        0x9596c9326c90b6c8e46c8bd6c8976c8706c84a6c8236c7fd6c7d76c7b16c78b6,
        0xc7656c73f6c71a6c6f46c6cf6c6a96c6846c65f6c63a6c6156c5f06c5cb6c5a7,
        0x6c5826c55e6c5396c5156c4f16c4cd6c4a96c4856c4626c43e6c41a6c3f76c3d,
        0x46c3b06c38d6c36a6c3476c3246c3026c2df6c2bc6c29a6c2776c2556c2336c2,
        0x116c1ef6c1cd6c1ab6c1896c1686c1466c1256c1036c0e26c0c16c0a06c07f6c,
        0x05e6c03d6c01c6bffb6bfdb6bfba6bf9a6bf7a6bf596bf396bf196bef96bed96,
        0xbeb96be9a6be7a6be5b6be3b6be1c6bdfc6bddd6bdbe6bd9f6bd806bd616bd42,
        0x6bd246bd056bce76bcc86bcaa6bc8b6bc6d6bc4f6bc316bc136bbf56bbd76bbb,
        0xa6bb9c6bb7e6bb616bb436bb266bb096baec6bace6bab16ba946ba786ba5b6ba,
        0x3e6ba216ba056b9e86b9cc6b9b06b9936b9776b95b6b93f6b9236b9076b8eb6b,
        0x8d06b8b46b8996b87d6b8626b8466b82b6b8106b7f56b7da6b7bf6b7a46b7896,
        0xb76e6b7536b7396b71e6b7046b6e96b6cf6b6b56b69a6b6806b6666b64c6b632,
        0x6b6196b5ff6b5e56b5cb6b5b26b5986b57f6b5666b54c6b5336b51a6b5016b4e,
        0x86b4cf6b4b66b49d6b4856b46c6b4536b43b6b4226b40a6b3f26b3d96b3c16b3,
        0xa96b3916b3796b3616b3496b3316b31a6b3026b2ea6b2d36b2bb6b2a46b28d6b,
        0x2756b25e6b2476b2306b2196b2026b1eb6b1d46b1be6b1a76b1906b17a6b1636,
        0xb14d6b1376b1206b10a6b0f46b0de6b0c86b0b26b09c6b0866b0706b05a6b045,
        0x6b02f6b01a6b0046afef6afd96afc46afaf6af9a6af856af6f6af5b6af466af3,
        0x16af1c6af076aef26aede6aec96aeb56aea06ae8c6ae786ae636ae4f6ae3b6ae,
        0x276ae136adff6adeb6add76adc46adb06ad9c6ad896ad756ad626ad4e6ad3b6a,
        0xd276ad146ad016acee6acdb6acc86acb56aca26ac8f6ac7c6ac6a6ac576ac446,
        0xac326ac1f6ac0d6abfb6abe86abd66abc46abb26aba06ab8e6ab7c6ab6a6ab58,
        0x6ab466ab346ab236ab116ab006aaee6aadd6aacb6aaba6aaa96aa976aa866aa7,
        0x56aa646aa536aa426aa316aa206aa106a9ff6a9ee6a9de6a9cd6a9bd6a9ac6a9,
        0x9c6a98b6a97b6a96b6a95b6a94b6a93b6a92b6a91b6a90b6a8fb6a8eb6a8db6a,
        0x8cc6a8bc6a8ad6a89d6a88e6a87e6a86f6a8606a8516a8416a8326a8236a8146,
        0xa8056a7f66a7e76a7d96a7ca6a7bb6a7ad6a79e6a7906a7816a7736a7646a756,
        0x6a7486a73a6a72c6a71d6a70f6a7016a6f46a6e66a6d86a6ca6a6bc6a6af6a6a,
        0x16a6946a6866a6796a66b6a65e6a6516a6436a6366a6296a61c6a60f6a6026a5,
        0xf56a5e86a5dc6a5cf6a5c26a5b66a5a96a59d6a5906a5846a5776a56b6a55f6a,
        0x5536a5466a53a6a52e6a5226a5166a50a6a4ff6a4f36a4e76a4db6a4d06a4c46,
        0xa4b96a4ad6a4a26a4976a48b6a4806a4756a46a6a45f6a4546a4496a43e6a433,
        0x6a4286a41d6a4126a4086a3fd6a3f36a3e86a3de6a3d36a3c96a3bf6a3b46a3a,
        0xa6a3a06a3966a38c6a3826a3786a36e6a3646a35b6a3516a3476a33e6a3346a3,
        0x2b6a3216a3186a30f6a3056a2fc6a2f36a2ea6a2e16a2d86a2cf6a2c66a2bd6a,
        0x2b46a2ac6a2a36a29a6a2926a2896a2816a2786a2706a2676a25f6a2576a24f6,
        0xa2476a23f6a2376a22f6a2276a21f6a2176a2106a2086a2006a1f96a1f16a1ea,
        0x6a1e26a1db6a1d46a1cd6a1c56a1be6a1b76a1b06a1a96a1a26a19b6a1956a18,
        0xe6a1876a1816a17a6a1736a16d6a1676a1606a15a6a1546a14d6a1476a1416a1,
        0x3b6a1356a12f6a1296a1246a11e6a1186a1126a10d6a1076a1026a0fc6a0f76a,
        0x0f26a0ec6a0e76a0e26a0dd6a0d86a0d36a0ce6a0c96a0c46a0c06a0bb6a0b66,
        0xa0b26a0ad6a0a96a0a46a0a06a09c6a0976a0936a08f6a08b6a0876a0836a07f,
        0x6a07b6a0776a0746a0706a06c6a0696a0656a0626a05f6a05b6a0586a0556a05,
        0x26a04e6a04b6a0486a0466a0436a0406a03d6a03a6a0386a0356a0336a0306a0,
        0x2e6a02c6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00e6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 180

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
        checkHeight grid (reachTick 136 180) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 180 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 180 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 180 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 180 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 180 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 180 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 180 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 180 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 180 :=
    (Slice.join 139711
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 180 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 180 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P180
