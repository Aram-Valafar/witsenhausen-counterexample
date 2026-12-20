import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7e07b77f7b6e17b6097b4fb7b3c27b2597b0d17af2a7ad6a7ab957a9b,
        0x57a7c87a5d37a3d97a1df79fe479ded79bf879a067981b796377945979280790,
        0xb078ee778d2578b6c789b97880e7866b784d07833b781af7802777ea877d3077,
        0xbbd77a52778ed7778d77634774e0773927724a7710676fc876e8f76d5b76c2b7,
        0x6b01769da768b97679b766827656c7645b7634d762437613d7603b75f3b75e40,
        0x75d4775c5275b6075a71759847589b757b5756d2755f175513754377535e7528,
        0x8751b4750e27501374f4674e7b74db274cec74c2774b6574aa5749e67492a748,
        0x6f747b6747007464a74597744e57443674387742db7423074186740de7403873,
        0xf9373eef73e4e73dad73d0e73c7073bd373b3873a9e73a067396e738d8738437,
        0x37b07371d7368c735fc7356d734de73452733c67333b732b173229731a17311a,
        0x730957301072f8c72f0972e8872e0772d8772d0772c8972c0c72b8f72b1472a9,
        0x972a1f729a67292d728b57283f727c972753726df7266b725f87258672514724,
        0xa372433723c372355722e6722797220c721a072134720ca7205f71ff671f8d71,
        0xf2471ebd71e5571def71d8971d2371cbe71c5a71bf671b9371b3171ace71a6d7,
        0x1a0c719ab7194b718ec7188d7182f717d17177371716716ba7165e71602715a7,
        0x7154c714f2714997143f713e77138e71336712df7128871231711db711867113,
        0x0710db710877103370fdf70f8c70f3970ee670e9470e4270df170da070d4f70c,
        0xff70caf70c6070c1170bc270b7470b2670ad870a8a70a3d709f1709a47095870,
        0x90d708c1708767082c707e1707977074e70704706bb706727062a705e27059a7,
        0x05527050b704c47047d70437703f1703ab7036670320702dc70297702527020e,
        0x701cb701877014470101700be7007b700396fff76ffb66ff746ff336fef26feb,
        0x16fe716fe316fdf16fdb16fd726fd326fcf36fcb56fc766fc386fbfa6fbbc6fb,
        0x7f6fb416fb046fac76fa8b6fa4e6fa126f9d66f99a6f95f6f9246f8e96f8ae6f,
        0x8736f8396f7fe6f7c46f78a6f7516f7176f6de6f6a56f66c6f6346f5fb6f5c36,
        0xf58b6f5536f51c6f4e46f4ad6f4766f43f6f4086f3d26f39c6f3666f3306f2fa,
        0x6f2c46f28f6f25a6f2256f1f06f1bb6f1876f1536f11f6f0eb6f0b76f0836f05,
        0x06f01d6efe96efb76ef846ef516ef1f6eeed6eeba6ee896ee576ee256edf46ed,
        0xc26ed916ed606ed306ecff6ecce6ec9e6ec6e6ec3e6ec0e6ebde6ebaf6eb7f6e,
        0xb506eb216eaf26eac36ea956ea666ea386ea096e9db6e9ad6e9806e9526e9246,
        0xe8f76e8ca6e89d6e8706e8436e8166e7ea6e7bd6e7916e7656e7396e70d6e6e1,
        0x6e6b66e68a6e65f6e6346e6096e5de6e5b36e5886e55e6e5336e5096e4df6e4b,
        0x56e48b6e4616e4376e40e6e3e46e3bb6e3926e3696e3406e3176e2ee6e2c66e2,
        0x9d6e2756e24d6e2256e1fd6e1d56e1ad6e1856e15e6e1376e10f6e0e86e0c16e,
        0x09a6e0736e04d6e0266dfff6dfd96dfb36df8d6df676df416df1b6def56decf6,
        0xdeaa6de846de5f6de3a6de156ddf06ddcb6dda66dd826dd5d6dd396dd146dcf0,
        0x6dccc6dca86dc846dc606dc3c6dc196dbf56dbd26dbae6db8b6db686db456db2,
        0x26daff6dadc6daba6da976da756da526da306da0e6d9ec6d9ca6d9a86d9866d9,
        0x656d9436d9216d9006d8df6d8bd6d89c6d87b6d85a6d8396d8196d7f86d7d76d,
        0x7b76d7976d7766d7566d7366d7166d6f66d6d66d6b66d6966d6776d6576d6386,
        0xd6196d5f96d5da6d5bb6d59c6d57d6d55e6d5406d5216d5026d4e46d4c56d4a7,
        0x6d4896d46b6d44d6d42f6d4116d3f36d3d56d3b76d39a6d37c6d35f6d3416d32,
        0x46d3076d2ea6d2cd6d2b06d2936d2766d25a6d23d6d2206d2046d1e86d1cb6d1,
        0xaf6d1936d1776d15b6d13f6d1236d1076d0eb6d0d06d0b46d0996d07d6d0626d,
        0x0476d02c6d0116cff66cfdb6cfc06cfa56cf8a6cf6f6cf556cf3a6cf206cf066,
        0xceeb6ced16ceb76ce9d6ce836ce696ce4f6ce356ce1c6ce026cde86cdcf6cdb5,
        0x6cd9c6cd836cd6a6cd506cd376cd1e6cd056ccec6ccd46ccbb6cca26cc8a6cc7,
        0x16cc596cc406cc286cc106cbf86cbdf6cbc76cbaf6cb976cb806cb686cb506cb,
        0x386cb216cb096caf26cada6cac36caac6ca956ca7e6ca676ca506ca396ca226c,
        0xa0b6c9f46c9de6c9c76c9b06c99a6c9846c96d6c9576c9416c92b6c9146c8fe6,
        0xc8e86c8d36c8bd6c8a76c8916c87c6c8666c8506c83b6c8266c8106c7fb6c7e6,
        0x6c7d16c7bc6c7a66c7926c77d6c7686c7536c73e6c72a6c7156c7006c6ec6c6d,
        0x86c6c36c6af6c69b6c6876c6726c65e6c64a6c6366c6236c60f6c5fb6c5e76c5,
        0xd46c5c06c5ac6c5996c5866c5726c55f6c54c6c5396c5266c5126c4ff6c4ed6c,
        0x4da6c4c76c4b46c4a16c48f6c47c6c46a6c4576c4456c4326c4206c40e6c3fc6,
        0xc3ea6c3d76c3c56c3b46c3a26c3906c37e6c36c6c35b6c3496c3376c3266c314,
        0x6c3036c2f26c2e06c2cf6c2be6c2ad6c29c6c28b6c27a6c2696c2586c2476c23,
        0x76c2266c2166c2056c1f46c1e46c1d46c1c36c1b36c1a36c1936c1836c1726c1,
        0x626c1536c1436c1336c1236c1136c1046c0f46c0e46c0d56c0c56c0b66c0a76c,
        0x0976c0886c0796c06a6c05b6c04c6c03d6c02e6c01f6c0106c0016bff36bfe46,
        0xbfd56bfc76bfb86bfaa6bf9c6bf8d6bf7f6bf716bf636bf556bf466bf386bf2b,
        0x6bf1d6bf0f6bf016bef36bee66bed86beca6bebd6beaf6bea26be946be876be7,
        0xa6be6d6be606be526be456be386be2b6be1f6be126be056bdf86bdeb6bddf6bd,
        0xd26bdc66bdb96bdad6bda06bd946bd886bd7c6bd6f6bd636bd576bd4b6bd3f6b,
        0xd336bd286bd1c6bd106bd046bcf96bced6bce16bcd66bccb6bcbf6bcb46bca96,
        0xbc9d6bc926bc876bc7c6bc716bc666bc5b6bc506bc456bc3b6bc306bc256bc1b,
        0x6bc106bc066bbfb6bbf16bbe66bbdc6bbd26bbc86bbbd6bbb36bba96bb9f6bb9,
        0x56bb8c6bb826bb786bb6e6bb656bb5b6bb516bb486bb3e6bb356bb2c6bb226bb,
        0x196bb106bb076bafe6baf46baeb6bae36bada6bad16bac86babf6bab76baae6b,
        0xaa56ba9d6ba946ba8c6ba846ba7b6ba736ba6b6ba636ba5a6ba526ba4a6ba426,
        0xba3b6ba336ba2b6ba236ba1b6ba146ba0c6ba056b9fd6b9f66b9ee6b9e76b9e0,
        0x6b9d96b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a86b9a16b99a6b9936b98d6b98,
        0x66b9806b9796b9736b96c6b9666b9606b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b92a6b9246b91e6b9196b9136b90d6b9086b9036b8fd6b8f86b8f36b,
        0x8ee6b8e86b8e36b8de6b8d96b8d46b8cf6b8cb6b8c66b8c16b8bd6b8b86b8b36,
        0xb8af6b8ab6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82c6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8156b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7f07b7af7b7307b6747b5807b45d7b30b7b1937affb7ae477ac7c7aaa17a8b,
        0xb7a6ca7a4d27a2d87a0de79ee579cef79afb7990d7972679544793697919578f,
        0xc878e0378c4678a90788e17873a7859b7840378272780e977f6677dea77c7577,
        0xb067799e7783b776df7758877438772ec771a67706676f2a76df476cc276b957,
        0x6a6c76948768297670d765f6764e2763d3762c7761bf760bb75fba75ebd75dc2,
        0x75ccc75bd875ae7759fa7590f75827757437566075581754a4753ca752f27521,
        0xd7514a7507a74fab74ee074e1674d4e74c8974bc574b0474a4574987748cc748,
        0x127475b746a5745f07453e7448d743de7433174285741db741327408b73fe573,
        0xf4173e9e73dfd73d5d73cbe73c2173b8673aeb73a52739ba739237388d737f97,
        0x3766736d473643735b473525734987340b73380732f67326d731e57315d730d7,
        0x7305272fce72f4b72ec872e4772dc672d4772cc872c4a72bcd72b5172ad672a5,
        0xc729e272969728f17287a728037278e72719726a572631725bf7254d724db724,
        0x6b723fb7238c7231d722b072242721d67216a720ff720947202a71fc171f5871,
        0xef071e8971e2271dbc71d5671cf171c8c71c2871bc571b6271aff71a9e71a3c7,
        0x19dc7197b7191c718bc7185e717ff717a271745716e87168c71630715d57157a,
        0x7151f714c57146c71413713ba713627130b712b37125d71206711b07115b7110,
        0x6710b17105d7100970fb570f6270f0f70ebd70e6b70e1a70dc970d7870d2770c,
        0xd770c8870c3870be970b9b70b4c70aff70ab170a6470a17709cb7097e7093270,
        0x8e77089c7085170806707bc7077270729706e0706977064e70606705be705767,
        0x052f704e7704a17045a70414703ce7038870343702fe702b97027570230701ec,
        0x701a97016570122700df7009d7005a700186ffd66ff956ff536ff126fed26fe9,
        0x16fe516fe116fdd16fd916fd526fd136fcd46fc956fc576fc196fbdb6fb9d6fb,
        0x606fb236fae66faa96fa6d6fa306f9f46f9b86f97d6f9416f9066f8cb6f8906f,
        0x8566f81b6f7e16f7a76f76e6f7346f6fb6f6c26f6896f6506f6176f5df6f5a76,
        0xf56f6f5376f5006f4c96f4916f45a6f4246f3ed6f3b76f3816f34b6f3156f2df,
        0x6f2aa6f2746f23f6f20a6f1d66f1a16f16d6f1396f1056f0d16f09d6f0696f03,
        0x66f0036efd06ef9d6ef6a6ef386ef066eed36eea16ee706ee3e6ee0c6eddb6ed,
        0xaa6ed796ed486ed176ece76ecb66ec866ec566ec266ebf66ebc76eb976eb686e,
        0xb396eb096eadb6eaac6ea7d6ea4f6ea216e9f26e9c46e9966e9696e93b6e90e6,
        0xe8e06e8b36e8866e8596e82d6e8006e7d36e7a76e77b6e74f6e7236e6f76e6cb,
        0x6e6a06e6756e6496e61e6e5f36e5c86e59e6e5736e5486e51e6e4f46e4ca6e4a,
        0x06e4766e44c6e4236e3f96e3d06e3a66e37d6e3546e32b6e3036e2da6e2b26e2,
        0x896e2616e2396e2116e1e96e1c16e1996e1726e14a6e1236e0fc6e0d56e0ae6e,
        0x0876e0606e0396e0136dfec6dfc66dfa06df7a6df546df2e6df086dee26debd6,
        0xde976de726de4d6de276de026dddd6ddb96dd946dd6f6dd4b6dd266dd026dcde,
        0x6dcba6dc966dc726dc4e6dc2a6dc076dbe36dbc06db9d6db7a6db566db336db1,
        0x16daee6dacb6daa86da866da646da416da1f6d9fd6d9db6d9b96d9976d9756d9,
        0x546d9326d9116d8ef6d8ce6d8ad6d88c6d86b6d84a6d8296d8086d7e86d7c76d,
        0x7a76d7866d7666d7466d7266d7066d6e66d6c66d6a66d6876d6676d6486d6286,
        0xd6096d5ea6d5cb6d5ac6d58d6d56e6d54f6d5306d5126d4f36d4d56d4b66d498,
        0x6d47a6d45c6d43e6d4206d4026d3e46d3c66d3a96d38b6d36e6d3506d3336d31,
        0x66d2f86d2db6d2be6d2a16d2856d2686d24b6d22f6d2126d1f66d1d96d1bd6d1,
        0xa16d1856d1696d14d6d1316d1156d0f96d0de6d0c26d0a76d08b6d0706d0546d,
        0x0396d01e6d0036cfe86cfcd6cfb26cf986cf7d6cf626cf486cf2d6cf136cef86,
        0xcede6cec46ceaa6ce906ce766ce5c6ce426ce286ce0f6cdf56cddc6cdc26cda9,
        0x6cd8f6cd766cd5d6cd446cd2b6cd126ccf96cce06ccc76ccaf6cc966cc7d6cc6,
        0x56cc4c6cc346cc1c6cc046cbeb6cbd36cbbb6cba36cb8c6cb746cb5c6cb446cb,
        0x2d6cb156cafe6cae66cacf6cab86caa06ca896ca726ca5b6ca446ca2d6ca166c,
        0xa006c9e96c9d26c9bc6c9a56c98f6c9786c9626c94c6c9366c91f6c9096c8f36,
        0xc8dd6c8c86c8b26c89c6c8866c8716c85b6c8466c8306c81b6c8066c7f06c7db,
        0x6c7c66c7b16c79c6c7876c7726c75d6c7496c7346c71f6c70b6c6f66c6e26c6c,
        0xd6c6b96c6a56c6916c67c6c6686c6546c6406c62c6c6196c6056c5f16c5dd6c5,
        0xca6c5b66c5a36c58f6c57c6c5696c5556c5426c52f6c51c6c5096c4f66c4e36c,
        0x4d06c4bd6c4ab6c4986c4856c4736c4606c44e6c43c6c4296c4176c4056c3f36,
        0xc3e16c3ce6c3bc6c3ab6c3996c3876c3756c3636c3526c3406c32f6c31d6c30c,
        0x6c2fa6c2e96c2d86c2c76c2b66c2a46c2936c2826c2726c2616c2506c23f6c22,
        0xe6c21e6c20d6c1fd6c1ec6c1dc6c1cb6c1bb6c1ab6c19b6c18b6c17a6c16a6c1,
        0x5a6c14b6c13b6c12b6c11b6c10b6c0fc6c0ec6c0dd6c0cd6c0be6c0ae6c09f6c,
        0x0906c0816c0716c0626c0536c0446c0356c0266c0186c0096bffa6bfeb6bfdd6,
        0xbfce6bfc06bfb16bfa36bf946bf866bf786bf6a6bf5c6bf4e6bf3f6bf316bf24,
        0x6bf166bf086befa6beec6bedf6bed16bec46beb66bea96be9b6be8e6be816be7,
        0x36be666be596be4c6be3f6be326be256be186be0b6bdfe6bdf26bde56bdd86bd,
        0xcc6bdbf6bdb36bda76bd9a6bd8e6bd826bd756bd696bd5d6bd516bd456bd396b,
        0xd2d6bd226bd166bd0a6bcfe6bcf36bce76bcdc6bcd06bcc56bcb96bcae6bca36,
        0xbc986bc8d6bc816bc766bc6b6bc606bc566bc4b6bc406bc356bc2b6bc206bc15,
        0x6bc0b6bc006bbf66bbec6bbe16bbd76bbcd6bbc36bbb86bbae6bba46bb9a6bb9,
        0x06bb876bb7d6bb736bb696bb606bb566bb4d6bb436bb3a6bb306bb276bb1e6bb,
        0x146bb0b6bb026baf96baf06bae76bade6bad56bacc6bac46babb6bab26baaa6b,
        0xaa16ba996ba906ba886ba7f6ba776ba6f6ba676ba5f6ba566ba4e6ba466ba3f6,
        0xba376ba2f6ba276ba1f6ba186ba106ba086ba016b9f96b9f26b9eb6b9e36b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
        0x36b97c6b9766b96f6b9696b9636b95d6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92d6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8706b86d6b8696b8666b8636b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 206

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
        checkHeight grid (reachTick 142 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 206 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 206 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 206 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 206 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 206 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 206 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P206
