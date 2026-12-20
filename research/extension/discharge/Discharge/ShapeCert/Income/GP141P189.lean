import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fc773ef773d9773bb77394773657732e772ef772a87725977203771a,
        0x777143770d87706776ff176f7476ef276e6a76dde76d4d76cb876c1e76b8176a,
        0xe076a3c76994768ea7683d7678e766dc7662976574764be764057634c7629276,
        0x1d67611a7605d75fa075ee275e2475d6675ca875bea75b2c75a6e759b0758f27,
        0x583675779756bd75602755477548d753d37531a75262751ab750f57503f74f8b,
        0x74ed774e2474d7274cc174c1174b6274ab474a077495a748af748057475c746b,
        0x47460d74567744c27441e7437b742d97423874198740f97405b73fbe73f2273e,
        0x8873dee73d5573cbd73c2673b8f73afa73a66739d373941738af7381f7379073,
        0x70173673735e77355b734d073445733bc73334732ac73225731a07311b730967,
        0x301372f9072f0e72e8d72e0d72d8e72d0f72c9172c1472b9872b1c72aa172a27,
        0x729ad72935728bc72845727ce72758726e37266f725fb7258772515724a37243,
        0x1723c172351722e172272722047219772129720bd7205171fe671f7b71f1171e,
        0xa871e3f71dd771d6f71d0871ca171c3b71bd571b7071b0b71aa771a44719e171,
        0x97e7191c718bb7185a717f9717997173a716da7167c7161e715c071563715067,
        0x14aa7144e713f3713987133d712e37128971230711d77117f71127710cf71078,
        0x7102170fcb70f7570f1f70eca70e7670e2170dcd70d7a70d2670cd370c8170c2,
        0xf70bdd70b8c70b3b70aea70a9a70a4a709fa709ab7095c7090d708bf70871708,
        0x24707d6707897073d706f1706a5706597060e705c3705787052e704e47049a70,
        0x45170407703bf703767032e702e67029e7025770210701c9701827013c700f67,
        0x00b07006b700266ffe16ff9d6ff586ff146fed06fe8d6fe4a6fe076fdc46fd81,
        0x6fd3f6fcfd6fcbb6fc7a6fc396fbf86fbb76fb766fb366faf66fab66fa776fa3,
        0x86f9f86f9ba6f97b6f93d6f8fe6f8c16f8836f8456f8086f7cb6f78e6f7526f7,
        0x156f6d96f69d6f6626f6266f5eb6f5b06f5756f53a6f5006f4c56f48b6f4516f,
        0x4186f3de6f3a56f36c6f3336f2fa6f2c26f28a6f2526f21a6f1e26f1ab6f1736,
        0xf13c6f1056f0ce6f0986f0616f02b6eff56efbf6ef8a6ef546ef1f6eeea6eeb5,
        0x6ee806ee4b6ee176ede36edae6ed7b6ed476ed136ece06ecad6ec796ec476ec1,
        0x46ebe16ebaf6eb7c6eb4a6eb186eae76eab56ea846ea526ea216e9f06e9bf6e9,
        0x8f6e95e6e92e6e8fd6e8cd6e89d6e86e6e83e6e80e6e7df6e7b06e7816e7526e,
        0x7236e6f56e6c66e6986e66a6e63c6e60e6e5e06e5b26e5856e5576e52a6e4fd6,
        0xe4d06e4a36e4776e44a6e41e6e3f26e3c66e39a6e36e6e3426e3166e2eb6e2c0,
        0x6e2946e2696e23e6e2136e1e96e1be6e1946e1696e13f6e1156e0eb6e0c16e09,
        0x86e06e6e0456e01b6dff26dfc96dfa06df776df4e6df266defd6ded56dead6de,
        0x856de5c6de356de0d6dde56ddbd6dd966dd6f6dd476dd206dcf96dcd26dcac6d,
        0xc856dc5e6dc386dc126dbeb6dbc56db9f6db796db536db2e6db086dae36dabd6,
        0xda986da736da4e6da296da046d9df6d9bb6d9966d9726d94d6d9296d9056d8e1,
        0x6d8bd6d8996d8756d8526d82e6d80b6d7e76d7c46d7a16d77e6d75b6d7386d71,
        0x56d6f36d6d06d6ae6d68b6d6696d6476d6256d6036d5e16d5bf6d59d6d57c6d5,
        0x5a6d5396d5176d4f66d4d56d4b46d4936d4726d4516d4306d4106d3ef6d3cf6d,
        0x3ae6d38e6d36e6d34e6d32e6d30e6d2ee6d2ce6d2af6d28f6d2706d2506d2316,
        0xd2126d1f26d1d36d1b46d1966d1776d1586d1396d11b6d0fc6d0de6d0c06d0a1,
        0x6d0836d0656d0476d0296d00c6cfee6cfd06cfb36cf956cf786cf5a6cf3d6cf2,
        0x06cf036cee66cec96ceac6ce8f6ce736ce566ce396ce1d6ce016cde46cdc86cd,
        0xac6cd906cd746cd586cd3c6cd206cd046cce96cccd6ccb26cc966cc7b6cc606c,
        0xc456cc2a6cc0e6cbf46cbd96cbbe6cba36cb886cb6e6cb536cb396cb1e6cb046,
        0xcaea6cad06cab66ca9c6ca826ca686ca4e6ca346ca1b6ca016c9e86c9ce6c9b5,
        0x6c99b6c9826c9696c9506c9376c91e6c9056c8ec6c8d36c8bb6c8a26c88a6c87,
        0x16c8596c8406c8286c8106c7f86c7e06c7c86c7b06c7986c7806c7686c7506c7,
        0x396c7216c70a6c6f26c6db6c6c46c6ad6c6956c67e6c6676c6506c6396c6236c,
        0x60c6c5f56c5de6c5c86c5b16c59b6c5856c56e6c5586c5426c52c6c5166c5006,
        0xc4ea6c4d46c4be6c4a86c4926c47d6c4676c4526c43c6c4276c4126c3fc6c3e7,
        0x6c3d26c3bd6c3a86c3936c37e6c3696c3556c3406c32b6c3176c3026c2ee6c2d,
        0x96c2c56c2b16c29c6c2886c2746c2606c24c6c2386c2246c2106c1fd6c1e96c1,
        0xd56c1c26c1ae6c19b6c1876c1746c1616c14e6c13a6c1276c1146c1016c0ee6c,
        0x0dc6c0c96c0b66c0a36c0916c07e6c06c6c0596c0476c0346c0226c0106bffe6,
        0xbfec6bfd96bfc76bfb66bfa46bf926bf806bf6e6bf5d6bf4b6bf396bf286bf16,
        0x6bf056bef46bee26bed16bec06beaf6be9e6be8d6be7c6be6b6be5a6be4a6be3,
        0x96be286be186be076bdf66bde66bdd66bdc56bdb56bda56bd956bd856bd746bd,
        0x646bd556bd456bd356bd256bd156bd066bcf66bce66bcd76bcc76bcb86bca96b,
        0xc996bc8a6bc7b6bc6c6bc5d6bc4e6bc3f6bc306bc216bc126bc036bbf56bbe66,
        0xbbd76bbc96bbba6bbac6bb9e6bb8f6bb816bb736bb656bb566bb486bb3a6bb2c,
        0x6bb1e6bb116bb036baf56bae76bada6bacc6babf6bab16baa46ba966ba896ba7,
        0xc6ba6e6ba616ba546ba476ba3a6ba2d6ba206ba136ba076b9fa6b9ed6b9e06b9,
        0xd46b9c76b9bb6b9ae6b9a26b9966b9896b97d6b9716b9656b9596b94d6b9416b,
        0x9356b9296b91d6b9116b9066b8fa6b8ee6b8e36b8d76b8cc6b8c16b8b56b8aa6,
        0xb89f6b8936b8886b87d6b8726b8676b85c6b8516b8476b83c6b8316b8266b81c,
        0x6b8116b8076b7fc6b7f26b7e86b7dd6b7d36b7c96b7bf6b7b56b7aa6b7a06b79,
        0x76b78d6b7836b7796b76f6b7666b75c6b7526b7496b73f6b7366b72d6b7236b7,
        0x1a6b7116b7086b6ff6b6f56b6ec6b6e36b6db6b6d26b6c96b6c06b6b76b6af6b,
        0x6a66b69e6b6956b68d6b6846b67c6b6746b66c6b6636b65b6b6536b64b6b6436,
        0xb63b6b6336b62c6b6246b61c6b6156b60d6b6056b5fe6b5f66b5ef6b5e86b5e0,
        0x6b5d96b5d26b5cb6b5c46b5bd6b5b66b5af6b5a86b5a16b59b6b5946b58d6b58,
        0x76b5806b57a6b5736b56d6b5666b5606b55a6b5546b54e6b5486b5426b53c6b5,
        0x366b5306b52a6b5246b51f6b5196b5136b50e6b5086b5036b4fe6b4f86b4f36b,
        0x4ee6b4e96b4e46b4df6b4da6b4d56b4d06b4cb6b4c66b4c16b4bd6b4b86b4b46,
        0xb4af6b4ab6b4a66b4a26b49e6b49a6b4956b4916b48d6b4896b4856b4816b47e,
        0x6b47a6b4766b4726b46f6b46b6b4686b4646b4616b45e6b45a6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fe773f5773e4773ca773a77737c773497730e772cb772817722e771d57717,
        0x57710e770a07702c76fb276f3376eae76e2476d9576d0276c6b76bcf76b3076a,
        0x8d769e77693f76893767e57673576682765ce7651876461763a8762ee7623376,
        0x178760bb75ffe75f4175e8375dc575d0775c4875b8a75acc75a0e75951758947,
        0x57d77571b7565f755a4754e97542f75376752be75206751507509a74fe474f30,
        0x74e7d74dca74d1974c6874bb974b0a74a5d749b0749057485a747b0747087466,
        0x0745ba7451474470743cc7432a74288741e874148740aa7400d73f7073ed573e,
        0x3a73da173d0873c7173bda73b4573ab073a1c7398a738f873867737d77374873,
        0x6ba7362d735a0735157348a7340173378732f073269731e27315d730d8730547,
        0x2fd172f4f72ece72e4d72dcd72d4e72cd072c5272bd672b5a72ade72a64729ea,
        0x72971728f8728817280a727937271e726a972634725c17254e724db7246a723f,
        0x97238872319722aa7223b721cd72160720f3720877201c71fb171f4671edd71e,
        0x7371e0b71da371d3b71cd471c6e71c0871ba271b3e71ad971a7571a12719af71,
        0x94d718eb7188a71829717c9717697170a716ab7164d715ef7159171534714d87,
        0x147c71420713c57136a71310712b67125d71203711ab71153710fb710a47104d,
        0x70ff670fa070f4a70ef570ea070e4b70df770da370d5070cfd70caa70c5870c0,
        0x670bb470b6370b1270ac270a7270a22709d27098370935708e6708987084a707,
        0xfd707b07076370717706cb7067f70633705e87059d7055370509704bf7047570,
        0x42c703e37039a703527030a702c27027a70233701ec701a67015f70119700d37,
        0x008e70048700036ffbf6ff7a6ff366fef26feaf6fe6b6fe286fde56fda36fd60,
        0x6fd1e6fcdc6fc9b6fc596fc186fbd76fb976fb566fb166fad66fa976fa576fa1,
        0x86f9d96f99a6f95c6f91d6f8df6f8a26f8646f8276f7ea6f7ad6f7706f7336f6,
        0xf76f6bb6f67f6f6446f6086f5cd6f5926f5576f51d6f4e26f4a86f46e6f4356f,
        0x3fb6f3c26f3886f34f6f3176f2de6f2a66f26e6f2366f1fe6f1c66f18f6f1586,
        0xf1216f0ea6f0b36f07d6f0466f0106efda6efa46ef6f6ef396ef046eecf6ee9a,
        0x6ee666ee316edfd6edc96ed946ed616ed2d6ecf96ecc66ec936ec606ec2d6ebf,
        0xa6ebc86eb966eb636eb316eb006eace6ea9c6ea6b6ea3a6ea096e9d86e9a76e9,
        0x766e9466e9156e8e56e8b56e8856e8566e8266e7f76e7c76e7986e7696e73b6e,
        0x70c6e6dd6e6af6e6816e6536e6256e5f76e5c96e59c6e56e6e5416e5146e4e76,
        0xe4ba6e48d6e4616e4346e4086e3dc6e3b06e3846e3586e32c6e3016e2d56e2aa,
        0x6e27f6e2546e2296e1fe6e1d36e1a96e17f6e1546e12a6e1006e0d66e0ad6e08,
        0x36e0596e0306e0076dfde6dfb56df8c6df636df3a6df126dee96dec16de996de,
        0x706de496de216ddf96ddd16ddaa6dd826dd5b6dd346dd0d6dce66dcbf6dc986d,
        0xc726dc4b6dc256dbfe6dbd86dbb26db8c6db666db416db1b6daf56dad06daab6,
        0xda856da606da3b6da166d9f26d9cd6d9a86d9846d95f6d93b6d9176d8f36d8cf,
        0x6d8ab6d8876d8636d8406d81c6d7f96d7d66d7b26d78f6d76c6d7496d7276d70,
        0x46d6e16d6bf6d69c6d67a6d6586d6366d6146d5f26d5d06d5ae6d58c6d56b6d5,
        0x496d5286d5076d4e56d4c46d4a36d4826d4616d4416d4206d3ff6d3df6d3be6d,
        0x39e6d37e6d35e6d33e6d31e6d2fe6d2de6d2be6d29f6d27f6d2606d2416d2216,
        0xd2026d1e36d1c46d1a56d1866d1676d1496d12a6d10c6d0ed6d0cf6d0b16d092,
        0x6d0746d0566d0386d01a6cffd6cfdf6cfc16cfa46cf866cf696cf4c6cf2f6cf1,
        0x16cef46ced76ceba6ce9e6ce816ce646ce486ce2b6ce0f6cdf26cdd66cdba6cd,
        0x9e6cd826cd666cd4a6cd2e6cd126ccf76ccdb6ccc06cca46cc896cc6d6cc526c,
        0xc376cc1c6cc016cbe66cbcb6cbb06cb966cb7b6cb616cb466cb2c6cb116caf76,
        0xcadd6cac36caa96ca8f6ca756ca5b6ca416ca276ca0e6c9f46c9db6c9c16c9a8,
        0x6c98f6c9766c95c6c9436c92a6c9116c8f96c8e06c8c76c8ae6c8966c87d6c86,
        0x56c84c6c8346c81c6c8046c7ec6c7d46c7bc6c7a46c78c6c7746c75c6c7456c7,
        0x2d6c7166c6fe6c6e76c6cf6c6b86c6a16c68a6c6736c65c6c6456c62e6c6176c,
        0x6006c5ea6c5d36c5bd6c5a66c5906c5796c5636c54d6c5376c5216c50b6c4f56,
        0xc4df6c4c96c4b36c49d6c4886c4726c45d6c4476c4326c41c6c4076c3f26c3dd,
        0x6c3c86c3b26c39d6c3896c3746c35f6c34a6c3366c3216c30c6c2f86c2e36c2c,
        0xf6c2bb6c2a66c2926c27e6c26a6c2566c2426c22e6c21a6c2076c1f36c1df6c1,
        0xcc6c1b86c1a56c1916c17e6c16b6c1576c1446c1316c11e6c10b6c0f86c0e56c,
        0x0d26c0bf6c0ad6c09a6c0876c0756c0626c0506c03e6c02b6c0196c0076bff56,
        0xbfe26bfd06bfbe6bfad6bf9b6bf896bf776bf656bf546bf426bf316bf1f6bf0e,
        0x6befc6beeb6beda6bec96beb86bea66be956be846be746be636be526be416be3,
        0x06be206be0f6bdff6bdee6bdde6bdcd6bdbd6bdad6bd9d6bd8d6bd7d6bd6c6bd,
        0x5d6bd4d6bd3d6bd2d6bd1d6bd0d6bcfe6bcee6bcdf6bccf6bcc06bcb06bca16b,
        0xc926bc836bc736bc646bc556bc466bc376bc286bc1a6bc0b6bbfc6bbed6bbdf6,
        0xbbd06bbc26bbb36bba56bb966bb886bb7a6bb6c6bb5d6bb4f6bb416bb336bb25,
        0x6bb176bb0a6bafc6baee6bae06bad36bac56bab86baaa6ba9d6ba906ba826ba7,
        0x56ba686ba5b6ba4e6ba416ba346ba276ba1a6ba0d6ba006b9f36b9e76b9da6b9,
        0xce6b9c16b9b56b9a86b99c6b98f6b9836b9776b96b6b95f6b9536b9476b93b6b,
        0x92f6b9236b9176b90c6b9006b8f46b8e96b8dd6b8d26b8c66b8bb6b8b06b8a46,
        0xb8996b88e6b8836b8786b86d6b8626b8576b84c6b8416b8376b82c6b8216b817,
        0x6b80c6b8026b7f76b7ed6b7e26b7d86b7ce6b7c46b7ba6b7b06b7a56b79c6b79,
        0x26b7886b77e6b7746b76a6b7616b7576b74e6b7446b73b6b7316b7286b71f6b7,
        0x156b70c6b7036b6fa6b6f16b6e86b6df6b6d66b6cd6b6c56b6bc6b6b36b6ab6b,
        0x6a26b6996b6916b6896b6806b6786b6706b6676b65f6b6576b64f6b6476b63f6,
        0xb6376b6306b6286b6206b6186b6116b6096b6026b5fa6b5f36b5eb6b5e46b5dd,
        0x6b5d66b5ce6b5c76b5c06b5b96b5b26b5ac6b5a56b59e6b5976b5906b58a6b58,
        0x36b57d6b5766b5706b56a6b5636b55d6b5576b5516b54b6b5456b53f6b5396b5,
        0x336b52d6b5276b5216b51c6b5166b5116b50b6b5066b5006b4fb6b4f66b4f06b,
        0x4eb6b4e66b4e16b4dc6b4d76b4d26b4cd6b4c96b4c46b4bf6b4bb6b4b66b4b16,
        0xb4ad6b4a96b4a46b4a06b49c6b4976b4936b48f6b48b6b4876b4836b4806b47c,
        0x6b4786b4746b4716b46d6b46a6b4666b4636b45f6b45c6b4596b4566b4526b44,
        0xf6b44c6b4496b4476b4446b4416b43e6b43c6b4396b4366b4346b4316b42f6b4,
        0x2d6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 189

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
        checkHeight grid (reachTick 141 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 189 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 189 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 189 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 189 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 189 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 189 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P189
