import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ff877fe277fbc77f8877f4677ef677e9877e2d77db677d3377ca477c0,
        0xb77b6777aba77a03779457787f777b3776e07760777529774477736077275771,
        0x887709876fa576eb076dba76cc276bc976ad0769d6768dd767e3766e9765f076,
        0x4f7763ff76307762117611c7602875f3575e4375d5375c6575b7775a8c759a17,
        0x58b9757d2756ed7560a75528754487536a7528e751b3750da7500374f2e74e5a,
        0x74d8874cb874bea74b1d74a5274988748c1747fb7473774674745b3744f37443,
        0x674379742bf742057414e7409873fe373f3073e7e73dce73d1f73c7173bc573b,
        0x1b73a71739c9739227387d737d97373673695735f473555734b77341b7337f73,
        0x2e57324c731b47311d7308772ff272f5e72ecc72e3a72daa72d1a72c8c72bff7,
        0x2b7272ae772a5c729d37294a728c27283c727b672731726ad7262a725a772526,
        0x724a572426723a772329722ab7222f721b372138720be7204571fcc71f5471ed,
        0xd71e6771df171d7c71d0871c9471c2171baf71b3e71acd71a5d719ed7197e719,
        0x10718a271835717c97175d716f2716877161d715b47154b714e37147c7141471,
        0x3ae71348712e37127e71219711b671153710f07108e7102c70fcb70f6a70f0a7,
        0x0eaa70e4b70dec70d8e70d3070cd370c7670c1a70bbe70b6370b0870aad70a53,
        0x709f9709a070947708ef708977083f707e8707927073b706e5706907063b705e,
        0x6705927053e704ea7049770445703f2703a07034f702fd702ac7025c7020c701,
        0xbc7016c7011d700cf70080700326ffe46ff976ff4a6fefd6feb16fe656fe196f,
        0xdcd6fd826fd376fced6fca36fc596fc0f6fbc66fb7d6fb346faec6faa46fa5c6,
        0xfa156f9ce6f9876f9406f8fa6f8b46f86e6f8286f7e36f79e6f75a6f7156f6d1,
        0x6f68d6f64a6f6066f5c36f5816f53e6f4fc6f4ba6f4786f4366f3f56f3b46f37,
        0x36f3336f2f26f2b26f2726f2336f1f46f1b46f1766f1376f0f86f0ba6f07c6f0,
        0x3f6f0016efc46ef876ef4a6ef0d6eed16ee956ee596ee1d6ede16eda66ed6b6e,
        0xd306ecf56ecbb6ec816ec476ec0d6ebd36eb9a6eb606eb276eaee6eab66ea7d6,
        0xea456ea0d6e9d56e99d6e9666e92e6e8f76e8c06e8896e8536e81c6e7e66e7b0,
        0x6e77a6e7456e70f6e6da6e6a56e6706e63b6e6066e5d26e59d6e5696e5356e50,
        0x26e4ce6e49b6e4676e4346e4016e3cf6e39c6e36a6e3376e3056e2d36e2a16e2,
        0x706e23e6e20d6e1dc6e1ab6e17a6e1496e1196e0e86e0b86e0886e0586e0286d,
        0xff96dfc96df9a6df6b6df3c6df0d6dede6deaf6de816de526de246ddf66ddc86,
        0xdd9b6dd6d6dd3f6dd126dce56dcb86dc8b6dc5e6dc316dc056dbd96dbac6db80,
        0x6db546db286dafd6dad16daa66da7a6da4f6da246d9f96d9ce6d9a36d9796d94,
        0xe6d9246d8fa6d8d06d8a66d87c6d8526d8296d7ff6d7d66d7ad6d7846d75b6d7,
        0x326d7096d6e06d6b86d6906d6676d63f6d6176d5ef6d5c76d5a06d5786d5516d,
        0x5296d5026d4db6d4b46d48d6d4666d43f6d4196d3f26d3cc6d3a66d3806d35a6,
        0xd3346d30e6d2e86d2c36d29d6d2786d2536d22d6d2086d1e36d1be6d19a6d175,
        0x6d1516d12c6d1086d0e36d0bf6d09b6d0776d0546d0306d00c6cfe96cfc56cfa,
        0x26cf7f6cf5b6cf386cf156cef36ced06cead6ce8b6ce686ce466ce236ce016cd,
        0xdf6cdbd6cd9b6cd796cd586cd366cd156ccf36ccd26ccb16cc8f6cc6e6cc4d6c,
        0xc2c6cc0c6cbeb6cbca6cbaa6cb896cb696cb496cb296cb086cae86cac96caa96,
        0xca896ca696ca4a6ca2a6ca0b6c9ec6c9cc6c9ad6c98e6c96f6c9506c9326c913,
        0x6c8f46c8d66c8b76c8996c87a6c85c6c83e6c8206c8026c7e46c7c66c7a96c78,
        0xb6c76d6c7506c7336c7156c6f86c6db6c6be6c6a16c6846c6676c64a6c62e6c6,
        0x116c5f46c5d86c5bc6c59f6c5836c5676c54b6c52f6c5136c4f76c4db6c4c06c,
        0x4a46c4896c46d6c4526c4366c41b6c4006c3e56c3ca6c3af6c3946c3796c35f6,
        0xc3446c3296c30f6c2f46c2da6c2c06c2a66c28b6c2716c2576c23d6c2246c20a,
        0x6c1f06c1d66c1bd6c1a36c18a6c1716c1576c13e6c1256c10c6c0f36c0da6c0c,
        0x16c0a86c08f6c0776c05e6c0466c02d6c0156bffd6bfe46bfcc6bfb46bf9c6bf,
        0x846bf6c6bf546bf3c6bf256bf0d6bef56bede6bec66beaf6be986be806be696b,
        0xe526be3b6be246be0d6bdf66bde06bdc96bdb26bd9c6bd856bd6f6bd586bd426,
        0xbd2b6bd156bcff6bce96bcd36bcbd6bca76bc916bc7c6bc666bc506bc3b6bc25,
        0x6bc106bbfa6bbe56bbd06bbba6bba56bb906bb7b6bb666bb516bb3c6bb286bb1,
        0x36bafe6baea6bad56bac16baac6ba986ba846ba6f6ba5b6ba476ba336ba1f6ba,
        0x0b6b9f76b9e36b9d06b9bc6b9a86b9956b9816b96e6b95a6b9476b9346b9216b,
        0x90d6b8fa6b8e76b8d46b8c16b8af6b89c6b8896b8766b8646b8516b83f6b82c6,
        0xb81a6b8076b7f56b7e36b7d16b7bf6b7ad6b79b6b7896b7776b7656b7536b741,
        0x6b7306b71e6b70d6b6fb6b6ea6b6d86b6c76b6b66b6a56b6936b6826b6716b66,
        0x06b64f6b63f6b62e6b61d6b60c6b5fc6b5eb6b5db6b5ca6b5ba6b5a96b5996b5,
        0x896b5796b5686b5586b5486b5386b5286b5196b5096b4f96b4e96b4da6b4ca6b,
        0x4bb6b4ab6b49c6b48c6b47d6b46e6b45f6b44f6b4406b4316b4226b4136b4046,
        0xb3f66b3e76b3d86b3ca6b3bb6b3ac6b39e6b38f6b3816b3736b3646b3566b348,
        0x6b33a6b32c6b31e6b3106b3026b2f46b2e66b2d96b2cb6b2bd6b2b06b2a26b29,
        0x56b2876b27a6b26d6b25f6b2526b2456b2386b22b6b21e6b2116b2046b1f76b1,
        0xea6b1de6b1d16b1c46b1b86b1ab6b19f6b1926b1866b17a6b16d6b1616b1556b,
        0x1496b13d6b1316b1256b1196b10d6b1016b0f66b0ea6b0de6b0d36b0c76b0bc6,
        0xb0b06b0a56b09a6b08f6b0836b0786b06d6b0626b0576b04c6b0416b0366b02c,
        0x6b0216b0166b00c6b0016aff76afec6afe26afd76afcd6afc36afb96afae6afa,
        0x46af9a6af906af866af7d6af736af696af5f6af566af4c6af426af396af2f6af,
        0x266af1d6af136af0a6af016aef86aeef6aee66aedd6aed46aecb6aec26aeb96a,
        0xeb06aea86ae9f6ae976ae8e6ae866ae7d6ae756ae6d6ae646ae5c6ae546ae4c6,
        0xae446ae3c6ae346ae2c6ae246ae1d6ae156ae0d6ae066adfe6adf76adef6ade8,
        0x6ade06add96add26adcb6adc46adbc6adb56adae6ada86ada16ad9a6ad936ad8,
        0xc6ad866ad7f6ad796ad726ad6c6ad656ad5f6ad596ad536ad4c6ad466ad406ad,
        0x3a6ad346ad2f6ad296ad236ad1d6ad186ad126ad0c6ad076ad016acfc6acf76a,
        0xcf16acec6ace76ace26acdd6acd86acd36acce6acc96acc46acc06acbb6acb66,
        0xacb26acad6aca96aca46aca06ac9c6ac986ac936ac8f6ac8b6ac876ac836ac7f,
        0x6ac7c6ac786ac746ac716ac6d6ac696ac666ac626ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac386ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac236ac216ac1f6ac1e6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffc77fed77fcf77fa277f6777f1e77ec777e6277df277d7477ceb77c5777bb,
        0x877b1077a5e779a4778e277819777497767377597774b7773d3772ea771fe771,
        0x0f7701d76f2a76e3476d3d76c4576b4c76a53769597685f767657666b7657276,
        0x47a763827628b76196760a175fae75ebb75dca75cdb75bed75b0175a167592c7,
        0x58457575f7567b75598754b8753d9752fb75220751467506e74f9874ec374df1,
        0x74d2074c5074b8374ab7749ed749247485d74798746d5746137455374494743d,
        0x77431b74261741a9740f27403d73f8973ed673e2573d7673cc873c1b73b6f73a,
        0xc573a1d73975738cf7382b73787736e573644735a47350673469733cd7333273,
        0x298731ff73168730d17303c72fa872f1572e8372df272d6272cd372c4572bb87,
        0x2b2c72aa172a177298e729067287f727f972773726ef7266b725e872566724e5,
        0x72465723e672368722ea7226d721f172176720fb720817200871f9071f1871ea,
        0x271e2c71db671d4271cce71c5b71be871b7671b0571a9471a25719b571947718,
        0xd97186c717ff7179371727716bd71652715e97158071517714af71448713e171,
        0x37b71315712b07124c711e77118471121710bf7105d70ffb70f9a70f3a70eda7,
        0x0e7a70e1b70dbd70d5f70d0270ca470c4870bec70b9070b3570ada70a8070a26,
        0x709cd709737091b708c37086b70814707bd7076670710706bb7066570610705b,
        0xc7056870514704c17046e7041b703c97037770326702d57028470234701e4701,
        0x9470145700f6700a7700597000b6ffbe6ff706ff236fed76fe8b6fe3f6fdf36f,
        0xda86fd5d6fd126fcc86fc7e6fc346fbeb6fba26fb596fb106fac86fa806fa386,
        0xf9f16f9aa6f9636f91d6f8d76f8916f84b6f8066f7c16f77c6f7376f6f36f6af,
        0x6f66b6f6286f5e56f5a26f55f6f51d6f4db6f4996f4576f4166f3d46f3946f35,
        0x36f3126f2d26f2926f2536f2136f1d46f1956f1566f1186f0d96f09b6f05d6f0,
        0x206efe26efa56ef686ef2c6eeef6eeb36ee776ee3b6edff6edc46ed896ed4d6e,
        0xd136ecd86ec9e6ec646ec2a6ebf06ebb66eb7d6eb446eb0b6ead26ea996ea616,
        0xea296e9f16e9b96e9816e94a6e9136e8dc6e8a56e86e6e8386e8016e7cb6e795,
        0x6e75f6e72a6e6f46e6bf6e68a6e6556e6206e5ec6e5b86e5836e54f6e51c6e4e,
        0x86e4b46e4816e44e6e41b6e3e86e3b56e3836e3506e31e6e2ec6e2ba6e2896e2,
        0x576e2266e1f46e1c36e1926e1626e1316e1006e0d06e0a06e0706e0406e0106d,
        0xfe16dfb16df826df536df246def56dec76de986de6a6de3b6de0d6dddf6ddb16,
        0xdd846dd566dd296dcfc6dcce6dca16dc756dc486dc1b6dbef6dbc26db966db6a,
        0x6db3e6db126dae76dabb6da906da656da396da0e6d9e36d9b96d98e6d9646d93,
        0x96d90f6d8e56d8bb6d8916d8676d83d6d8146d7eb6d7c16d7986d76f6d7466d7,
        0x1d6d6f56d6cc6d6a46d67b6d6536d62b6d6036d5db6d5b36d58c6d5646d53d6d,
        0x5166d4ee6d4c76d4a06d47a6d4536d42c6d4066d3df6d3b96d3936d36d6d3476,
        0xd3216d2fb6d2d56d2b06d28a6d2656d2406d21b6d1f66d1d16d1ac6d1876d163,
        0x6d13e6d11a6d0f66d0d16d0ad6d0896d0656d0426d01e6cffa6cfd76cfb36cf9,
        0x06cf6d6cf4a6cf276cf046cee16cebe6ce9c6ce796ce576ce356ce126cdf06cd,
        0xce6cdac6cd8a6cd696cd476cd256cd046cce26ccc16cca06cc7f6cc5e6cc3d6c,
        0xc1c6cbfb6cbdb6cbba6cb9a6cb796cb596cb396cb186caf86cad86cab96ca996,
        0xca796ca5a6ca3a6ca1b6c9fb6c9dc6c9bd6c99e6c97f6c9606c9416c9226c903,
        0x6c8e56c8c66c8a86c88a6c86b6c84d6c82f6c8116c7f36c7d56c7b86c79a6c77,
        0xc6c75f6c7416c7246c7076c6e96c6cc6c6af6c6926c6756c6596c63c6c61f6c6,
        0x036c5e66c5ca6c5ad6c5916c5756c5596c53d6c5216c5056c4e96c4cd6c4b26c,
        0x4966c47b6c45f6c4446c4296c40e6c3f26c3d76c3bc6c3a16c3876c36c6c3516,
        0xc3376c31c6c3026c2e76c2cd6c2b36c2986c27e6c2646c24a6c2306c2176c1fd,
        0x6c1e36c1ca6c1b06c1976c17d6c1646c14b6c1316c1186c0ff6c0e66c0cd6c0b,
        0x56c09c6c0836c06b6c0526c0396c0216c0096bff06bfd86bfc06bfa86bf906bf,
        0x786bf606bf486bf306bf196bf016beea6bed26bebb6bea36be8c6be756be5e6b,
        0xe476be306be196be026bdeb6bdd46bdbd6bda76bd906bd7a6bd636bd4d6bd376,
        0xbd206bd0a6bcf46bcde6bcc86bcb26bc9c6bc866bc716bc5b6bc456bc306bc1a,
        0x6bc056bbf06bbda6bbc56bbb06bb9b6bb866bb716bb5c6bb476bb326bb1d6bb0,
        0x96baf46badf6bacb6bab66baa26ba8e6ba796ba656ba516ba3d6ba296ba156ba,
        0x016b9ed6b9da6b9c66b9b26b99f6b98b6b9786b9646b9516b93d6b92a6b9176b,
        0x9046b8f16b8de6b8cb6b8b86b8a56b8926b8806b86d6b85a6b8486b8356b8236,
        0xb8116b7fe6b7ec6b7da6b7c86b7b66b7a46b7926b7806b76e6b75c6b74a6b739,
        0x6b7276b7156b7046b6f26b6e16b6d06b6be6b6ad6b69c6b68b6b67a6b6696b65,
        0x86b6476b6366b6256b6156b6046b5f36b5e36b5d26b5c26b5b26b5a16b5916b5,
        0x816b5716b5606b5506b5406b5306b5216b5116b5016b4f16b4e26b4d26b4c26b,
        0x4b36b4a36b4946b4856b4756b4666b4576b4486b4396b42a6b41b6b40c6b3fd6,
        0xb3ee6b3e06b3d16b3c26b3b46b3a56b3976b3886b37a6b36c6b35d6b34f6b341,
        0x6b3336b3256b3176b3096b2fb6b2ed6b2df6b2d26b2c46b2b66b2a96b29b6b28,
        0xe6b2816b2736b2666b2596b24b6b23e6b2316b2246b2176b20a6b1fe6b1f16b1,
        0xe46b1d76b1cb6b1be6b1b16b1a56b1996b18c6b1806b1746b1676b15b6b14f6b,
        0x1436b1376b12b6b11f6b1136b1076b0fc6b0f06b0e46b0d96b0cd6b0c26b0b66,
        0xb0ab6b09f6b0946b0896b07e6b0736b0686b05d6b0526b0476b03c6b0316b026,
        0x6b01c6b0116b0066affc6aff16afe76afdd6afd26afc86afbe6afb46afa96af9,
        0xf6af956af8b6af816af786af6e6af646af5a6af516af476af3e6af346af2b6af,
        0x216af186af0f6af056aefc6aef36aeea6aee16aed86aecf6aec66aebe6aeb56a,
        0xeac6aea36ae9b6ae926ae8a6ae816ae796ae716ae686ae606ae586ae506ae486,
        0xae406ae386ae306ae286ae206ae196ae116ae096ae026adfa6adf36adeb6ade4,
        0x6addd6add56adce6adc76adc06adb96adb26adab6ada46ad9d6ad976ad906ad8,
        0x96ad836ad7c6ad756ad6f6ad696ad626ad5c6ad566ad506ad496ad436ad3d6ad,
        0x376ad316ad2c6ad266ad206ad1a6ad156ad0f6ad0a6ad046acff6acf96acf46a,
        0xcef6acea6ace46acdf6acda6acd56acd06accc6acc76acc26acbd6acb96acb46,
        0xacb06acab6aca76aca26ac9e6ac9a6ac966ac916ac8d6ac896ac856ac816ac7e,
        0x6ac7a6ac766ac726ac6f6ac6b6ac686ac646ac616ac5d6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac226ac206ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 192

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
        checkHeight grid (reachTick 139 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 192 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 192 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 192 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 192 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 192 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 192 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P192
