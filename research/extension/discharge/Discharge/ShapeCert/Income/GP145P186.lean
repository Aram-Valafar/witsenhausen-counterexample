import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fe767f8767ed767df767cc767b67679b7677d7675a767347670a766d,
        0xc766aa766757663c76600765c17657e76538764ef764a37645476402763ad763,
        0x56762fc762a076241761e07617c76117760b07604675fdb75f6e75f0075e9075,
        0xe1e75dab75d3675cc075c4975bd275b5875ade75a63759e77596b758ed7586f7,
        0x57f075771756f175671755f07556f754ee7546c753ea75368752e675263751e1,
        0x7515e750dc7505974fd674f5474ed174e4f74dcd74d4b74cc974c4874bc674b4,
        0x574ac474a43749c374943748c374844747c574746746c87464a745cc7454f744,
        0xd274456743da7435e742e374269741ee74175740fb740837400a73f9273f1b73,
        0xea473e2d73db773d4273ccd73c5873be473b7073afd73a8b73a19739a7739367,
        0x38c573855737e57377673707736997362b735be73551734e5734797340e733a3,
        0x73339732cf73266731fd731947312c730c57305e72ff772f9172f2b72ec672e6,
        0x172dfd72d9972d3672cd372c7072c0e72bad72b4c72aeb72a8b72a2b729cb729,
        0x6c7290e728af72852727f4727977273b726df7268372628725cd725727251872,
        0x4bf724657240c723b47235c72304722ad72256721ff721a972153720fd720a87,
        0x205371fff71fab71f5771f0471eb171e5e71e0c71dba71d6871d1771cc671c75,
        0x71c2571bd571b8671b3671ae771a9971a4b719fd719af7196271915718c87187,
        0xc7182f717e4717987174d71702716b87166d71623715da7159071547714fe714,
        0xb67146e71426713de713967134f71308712c27127c71236711f0711aa7116571,
        0x120710db71097710537100f70fcb70f8870f4570f0270ebf70e7d70e3a70df87,
        0x0db770d7570d3470cf370cb370c7270c3270bf270bb270b7370b3370af470ab5,
        0x70a7770a38709fa709bc7097e7094170904708c67088a7084d70811707d47079,
        0x87075d70721706e6706aa7066f70635705fa705c0705867054c70512704d8704,
        0x9f704667042d703f4703bb703837034b70313702db702a37026c70235701fe70,
        0x1c7701907015970123700ed700b7700817004b700166ffe16ffac6ff776ff426,
        0xff0d6fed96fea56fe706fe3d6fe096fdd56fda26fd6f6fd3c6fd096fcd66fca3,
        0x6fc716fc3f6fc0c6fbda6fba96fb776fb466fb146fae36fab26fa816fa506fa2,
        0x06f9ef6f9bf6f98f6f95f6f92f6f9006f8d06f8a16f8726f8436f8146f7e56f7,
        0xb66f7886f7596f72b6f6fd6f6cf6f6a16f6746f6466f6196f5eb6f5be6f5916f,
        0x5656f5386f50b6f4df6f4b36f4866f45a6f42e6f4036f3d76f3ab6f3806f3556,
        0xf32a6f2ff6f2d46f2a96f27e6f2546f22a6f1ff6f1d56f1ab6f1816f1586f12e,
        0x6f1046f0db6f0b26f0896f05f6f0376f00e6efe56efbd6ef946ef6c6ef446ef1,
        0xb6eef36eecc6eea46ee7c6ee556ee2d6ee066eddf6edb86ed916ed6a6ed436ed,
        0x1c6ecf66ecd06eca96ec836ec5d6ec376ec116ebeb6ebc66eba06eb7b6eb556e,
        0xb306eb0b6eae66eac16ea9c6ea776ea536ea2e6ea0a6e9e56e9c16e99d6e9796,
        0xe9556e9316e90e6e8ea6e8c66e8a36e8806e85d6e8396e8166e7f36e7d16e7ae,
        0x6e78b6e7696e7466e7246e7026e6df6e6bd6e69b6e6796e6586e6366e6146e5f,
        0x36e5d16e5b06e58f6e56e6e54c6e52b6e50b6e4ea6e4c96e4a86e4886e4676e4,
        0x476e4276e4076e3e76e3c76e3a76e3876e3676e3476e3286e3086e2e96e2ca6e,
        0x2aa6e28b6e26c6e24d6e22e6e20f6e1f16e1d26e1b36e1956e1776e1586e13a6,
        0xe11c6e0fe6e0e06e0c26e0a46e0866e0696e04b6e02e6e0106dff36dfd56dfb8,
        0x6df9b6df7e6df616df446df276df0b6deee6ded26deb56de996de7c6de606de4,
        0x46de286de0c6ddf06ddd46ddb86dd9c6dd816dd656dd496dd2e6dd136dcf76dc,
        0xdc6dcc16dca66dc8b6dc706dc556dc3a6dc206dc056dbea6dbd06dbb66db9b6d,
        0xb816db676db4d6db326db186daff6dae56dacb6dab16da986da7e6da646da4b6,
        0xda326da186d9ff6d9e66d9cd6d9b46d99b6d9826d9696d9506d9386d91f6d907,
        0x6d8ee6d8d66d8bd6d8a56d88d6d8756d85d6d8456d82d6d8156d7fd6d7e56d7c,
        0xd6d7b66d79e6d7876d76f6d7586d7416d7296d7126d6fb6d6e46d6cd6d6b66d6,
        0x9f6d6896d6726d65b6d6456d62e6d6186d6016d5eb6d5d56d5be6d5a86d5926d,
        0x57c6d5666d5506d53a6d5246d50f6d4f96d4e36d4ce6d4b86d4a36d48e6d4786,
        0xd4636d44e6d4396d4246d40f6d3fa6d3e56d3d06d3bb6d3a76d3926d37d6d369,
        0x6d3546d3406d32c6d3176d3036d2ef6d2db6d2c76d2b36d29f6d28b6d2776d26,
        0x46d2506d23c6d2296d2156d2026d1ee6d1db6d1c86d1b46d1a16d18e6d17b6d1,
        0x686d1556d1426d12f6d11d6d10a6d0f76d0e56d0d26d0bf6d0ad6d09b6d0886d,
        0x0766d0646d0526d0406d02d6d01b6d00a6cff86cfe66cfd46cfc26cfb16cf9f6,
        0xcf8e6cf7c6cf6b6cf596cf486cf376cf256cf146cf036cef26cee16ced06cebf,
        0x6ceae6ce9e6ce8d6ce7c6ce6b6ce5b6ce4a6ce3a6ce2a6ce196ce096cdf96cde,
        0x86cdd86cdc86cdb86cda86cd986cd886cd796cd696cd596cd496cd3a6cd2a6cd,
        0x1b6cd0b6ccfc6ccec6ccdd6ccce6ccbf6ccb06cca16cc916cc836cc746cc656c,
        0xc566cc476cc386cc2a6cc1b6cc0d6cbfe6cbf06cbe16cbd36cbc46cbb66cba86,
        0xcb9a6cb8c6cb7e6cb706cb626cb546cb466cb386cb2b6cb1d6cb0f6cb026caf4,
        0x6cae76cad96cacc6cabf6cab16caa46ca976ca8a6ca7d6ca706ca636ca566ca4,
        0x96ca3c6ca2f6ca236ca166ca096c9fd6c9f06c9e46c9d76c9cb6c9bf6c9b26c9,
        0xa66c99a6c98e6c9826c9766c96a6c95e6c9526c9466c93b6c92f6c9236c9186c,
        0x90c6c9016c8f56c8ea6c8de6c8d36c8c86c8bd6c8b26c8a66c89b6c8906c8856,
        0xc87b6c8706c8656c85a6c8506c8456c83a6c8306c8256c81b6c8106c8066c7fc,
        0x6c7f26c7e76c7dd6c7d36c7c96c7bf6c7b56c7ab6c7a16c7986c78e6c7846c77,
        0xb6c7716c7676c75e6c7556c74b6c7426c7386c72f6c7266c71d6c7146c70b6c7,
        0x026c6f96c6f06c6e76c6de6c6d66c6cd6c6c46c6bc6c6b36c6ab6c6a26c69a6c,
        0x6926c6896c6816c6796c6716c6696c6616c6596c6516c6496c6416c6396c6326,
        0xc62a6c6226c61b6c6136c60c6c6046c5fd6c5f66c5ee6c5e76c5e06c5d96c5d2,
        0x6c5cb6c5c46c5bd6c5b66c5af6c5a96c5a26c59b6c5956c58e6c5886c5816c57,
        0xb6c5746c56e6c5686c5626c55b6c5556c54f6c5496c5436c53e6c5386c5326c5,
        0x2c6c5276c5216c51b6c5166c5106c50b6c5066c5006c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bc6c4b76c4b36c4ae6,
        0xc4aa6c4a66c4a16c49d6c4996c4956c4916c48d6c4896c4856c4816c47d6c47a,
        0x6c4766c4736c46f6c46b6c4686c4656c4616c45e6c45b6c4586c4556c4516c44,
        0xe6c44c6c4496c4466c4436c4406c43e6c43b6c4386c4366c4336c4316c42f6c4,
        0x2c6c42a6c4286c4266c4246c4226c4206c41e6c41c6c41a6c4196c4176c4156c,
        0x4146c4126c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767ff767fb767f2767e6767d5767c1767a87678c7676b767477671f766f3766c,
        0x376690766597661e765e07659f7655b76513764c97647b7642b763d776381763,
        0x29762ce7627076210761ae7614a760e37607b7601175fa575f3775ec775e5675,
        0xde475d7075cfb75c8575c0d75b9575b1b75aa075a25759a97592c758ae7582f7,
        0x57b075731756b175630755af7552e754ad7542b753a975327752a4752227519f,
        0x7511d7509a7501774f9574f1274e9074e0e74d8c74d0a74c8874c0774b8574b0,
        0x474a8474a03749837490374883748047478574707746897460b7458d74510744,
        0x94744187439c74321742a67422b741b174138740bf7404673fce73f5673edf73,
        0xe6873df273d7c73d0773c9273c1e73baa73b3773ac473a51739e07396e738fd7,
        0x388d7381d737ae7373f736d073662735f5735887351b734af73444733d97336e,
        0x733047329a73231731c873160730f8730917302a72fc472f5e72ef972e9472e2,
        0xf72dcb72d6772d0472ca272c3f72bdd72b7c72b1b72abb72a5b729fb7299c729,
        0x3d728de7288072823727c6727697270d726b172655725fa725a072545724eb72,
        0x49272439723e07238872330722d8722817222a721d47217e72128720d37207e7,
        0x202971fd571f8171f2d71eda71e8771e3571de371d9171d4071cee71c9e71c4d,
        0x71bfd71bad71b5e71b0f71ac071a7271a24719d6719887193b718ee718a27185,
        0x571809717be7177371727716dd7169271648715fe715b57156c71523714da714,
        0x927144971402713ba713737132c712e57129f7125971213711cd711887114371,
        0x0fe710b9710757103170fed70fa970f6670f2370ee070e9e70e5b70e1970dd87,
        0x0d9670d5570d1470cd370c9270c5270c1270bd270b9270b5370b1470ad570a96,
        0x70a5770a19709db7099d7096070922708e5708a87086b7082f707f2707b67077,
        0xa7073f70703706c87068d7065270617705dd705a3705697052f704f5704bc704,
        0x827044970410703d87039f703677032f702f7702bf702887025070219701e270,
        0x1ab701757013e70108700d27009c70066700316fffb6ffc66ff916ff5c6ff286,
        0xfef36febf6fe8a6fe566fe236fdef6fdbc6fd886fd556fd226fcef6fcbc6fc8a,
        0x6fc586fc256fbf36fbc26fb906fb5e6fb2d6fafc6faca6fa9a6fa696fa386fa0,
        0x86f9d76f9a76f9776f9476f9176f8e86f8b86f8896f85a6f82b6f7fc6f7cd6f7,
        0x9f6f7706f7426f7146f6e66f6b86f68a6f65d6f62f6f6026f5d56f5a86f57b6f,
        0x54e6f5226f4f56f4c96f49c6f4706f4446f4186f3ed6f3c16f3966f36a6f33f6,
        0xf3146f2e96f2be6f2946f2696f23f6f2146f1ea6f1c06f1966f16c6f1436f119,
        0x6f0f06f0c66f09d6f0746f04b6f0226eff96efd16efa86ef806ef586ef2f6ef0,
        0x76eee06eeb86ee906ee686ee416ee1a6edf26edcb6eda46ed7d6ed566ed306ed,
        0x096ece36ecbc6ec966ec706ec4a6ec246ebfe6ebd86ebb36eb8d6eb686eb436e,
        0xb1d6eaf86ead36eaae6ea8a6ea656ea406ea1c6e9f86e9d36e9af6e98b6e9676,
        0xe9436e91f6e8fc6e8d86e8b56e8916e86e6e84b6e8286e8056e7e26e7bf6e79c,
        0x6e77a6e7576e7356e7136e6f06e6ce6e6ac6e68a6e6686e6476e6256e6036e5e,
        0x26e5c16e59f6e57e6e55d6e53c6e51b6e4fa6e4d96e4b96e4986e4786e4576e4,
        0x376e4176e3f76e3d76e3b76e3976e3776e3576e3386e3186e2f96e2d96e2ba6e,
        0x29b6e27c6e25d6e23e6e21f6e2006e1e16e1c36e1a46e1866e1676e1496e12b6,
        0xe10d6e0ef6e0d16e0b36e0956e0776e05a6e03c6e01f6e0016dfe46dfc76dfaa,
        0x6df8d6df706df536df366df196defc6dee06dec36dea76de8a6de6e6de526de3,
        0x66de1a6ddfe6dde26ddc66ddaa6dd8e6dd736dd576dd3c6dd206dd056dcea6dc,
        0xcf6dcb36dc986dc7d6dc636dc486dc2d6dc126dbf86dbdd6dbc36dba86db8e6d,
        0xb746db5a6db406db256db0c6daf26dad86dabe6daa46da8b6da716da586da3e6,
        0xda256da0c6d9f36d9d96d9c06d9a76d98e6d9766d95d6d9446d92b6d9136d8fa,
        0x6d8e26d8c96d8b16d8996d8816d8696d8516d8396d8216d8096d7f16d7d96d7c,
        0x26d7aa6d7936d77b6d7646d74c6d7356d71e6d7076d6f06d6d96d6c26d6ab6d6,
        0x946d67d6d6676d6506d6396d6236d60c6d5f66d5e06d5c96d5b36d59d6d5876d,
        0x5716d55b6d5456d52f6d51a6d5046d4ee6d4d96d4c36d4ae6d4986d4836d46e6,
        0xd4596d4436d42e6d4196d4046d3ef6d3db6d3c66d3b16d39c6d3886d3736d35f,
        0x6d34a6d3366d3226d30d6d2f96d2e56d2d16d2bd6d2a96d2956d2816d26d6d25,
        0xa6d2466d2326d21f6d20b6d1f86d1e56d1d16d1be6d1ab6d1986d1856d1716d1,
        0x5f6d14c6d1396d1266d1136d1006d0ee6d0db6d0c96d0b66d0a46d0916d07f6d,
        0x06d6d05b6d0496d0376d0246d0136d0016cfef6cfdd6cfcb6cfba6cfa86cf966,
        0xcf856cf736cf626cf516cf3f6cf2e6cf1d6cf0c6cefb6ceea6ced96cec86ceb7,
        0x6cea66ce956ce846ce746ce636ce536ce426ce326ce216ce116ce016cdf06cde,
        0x06cdd06cdc06cdb06cda06cd906cd806cd716cd616cd516cd426cd326cd226cd,
        0x136cd046ccf46cce56ccd66ccc66ccb76cca86cc996cc8a6cc7b6cc6c6cc5d6c,
        0xc4e6cc406cc316cc226cc146cc056cbf76cbe86cbda6cbcc6cbbd6cbaf6cba16,
        0xcb936cb856cb776cb696cb5b6cb4d6cb3f6cb316cb246cb166cb086cafb6caed,
        0x6cae06cad36cac56cab86caab6ca9d6ca906ca836ca766ca696ca5c6ca4f6ca4,
        0x26ca366ca296ca1c6ca106ca036c9f66c9ea6c9de6c9d16c9c56c9b96c9ac6c9,
        0xa06c9946c9886c97c6c9706c9646c9586c94c6c9416c9356c9296c91e6c9126c,
        0x9066c8fb6c8f06c8e46c8d96c8ce6c8c26c8b76c8ac6c8a16c8966c88b6c8806,
        0xc8756c86a6c8606c8556c84a6c8406c8356c82a6c8206c8166c80b6c8016c7f7,
        0x6c7ec6c7e26c7d86c7ce6c7c46c7ba6c7b06c7a66c79d6c7936c7896c77f6c77,
        0x66c76c6c7636c7596c7506c7466c73d6c7346c72b6c7226c7186c70f6c7066c6,
        0xfd6c6f46c6ec6c6e36c6da6c6d16c6c96c6c06c6b76c6af6c6a76c69e6c6966c,
        0x68d6c6856c67d6c6756c66d6c6656c65d6c6556c64d6c6456c63d6c6356c62e6,
        0xc6266c61f6c6176c60f6c6086c6016c5f96c5f26c5eb6c5e46c5dc6c5d56c5ce,
        0x6c5c76c5c06c5ba6c5b36c5ac6c5a56c59f6c5986c5916c58b6c5846c57e6c57,
        0x86c5716c56b6c5656c55f6c5586c5526c54c6c5466c5416c53b6c5356c52f6c5,
        0x296c5246c51e6c5196c5136c50e6c5086c5036c4fe6c4f96c4f36c4ee6c4e96c,
        0x4e46c4df6c4da6c4d56c4d16c4cc6c4c76c4c26c4be6c4b96c4b56c4b06c4ac6,
        0xc4a86c4a36c49f6c49b6c4976c4936c48f6c48b6c4876c4836c47f6c47c6c478,
        0x6c4746c4716c46d6c46a6c4666c4636c4606c45c6c4596c4566c4536c4506c44,
        0xd6c44a6c4476c4446c4426c43f6c43c6c43a6c4376c4356c4326c4306c42e6c4,
        0x2b6c4296c4276c4256c4236c4216c41f6c41d6c41b6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40c6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 186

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
        checkHeight grid (reachTick 145 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 186 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 186 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 186 :=
    (Slice.join 148927
        range331_0
        range331_1)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 186 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 186 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 186 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P186
