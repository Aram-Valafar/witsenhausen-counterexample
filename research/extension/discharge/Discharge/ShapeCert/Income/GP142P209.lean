import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3d07c3437c25c7c1247bfa57bdee7bbff7b9ed7b7bb7b5727b31a7b0b,
        0xc7ae597abf57a9927a7387a4e47a29a7a05979e2179bf5799d5797c0795b5793,
        0xb5791c278fd878dfa78c2478a5a78899786e27853478390781f27805e77ed377,
        0xd4e77bd277a5c778ed7778677625774ca7737677227770df76f9c76e5e76d257,
        0x6bf276ac47699a768757675576639765217640d762fd761f2760ea75fe675ee5,
        0x75de875cee75bf875b0575a15759287583e757577567375591754b3753d7752f,
        0xd75226751527508074fb174ee374e1874d5074c8974bc574b0274a4274984748,
        0xc77480d747547469d745e87453574484743d47432674279741ce741257407e73,
        0xfd773f3373e8f73dee73d4d73cae73c1173b7573ada73a40739a8739117387b7,
        0x37e673753736c173630735a07351173483733f77336b732e173257731cf73148,
        0x730c17303c72fb872f3472eb272e3072db072d3072cb172c3372bb672b3a72ab,
        0xf72a44729ca72951728d972862727eb72776727017268d72619725a672534724,
        0xc372452723e27237372305722977222a721bd72151720e67207c7201271fa871,
        0xf4071ed871e7071e0971da371d3d71cd871c7371c0f71bac71b4971ae771a857,
        0x1a24719c37196371903718a471845717e7717897172c716cf7167371617715bc,
        0x7156171507714ad71453713fb713a27134a712f27129b71244711ee711987114,
        0x3710ed710997104470ff170f9d70f4a70ef770ea570e5370e0270db170d6070d,
        0x0f70cc070c7070c2170bd270b8370b3570ae770a9a70a4c70a00709b37096770,
        0x91b708d0708857083a707ef707a57075b70712706c97068070637705ef705a77,
        0x055f70518704d17048a70444703fd703b8703727032d702e8702a37025e7021a,
        0x701d6701937014f7010c700c97008770044700026ffc16ff7f6ff3e6fefd6feb,
        0xc6fe7b6fe3b6fdfb6fdbb6fd7c6fd3d6fcfe6fcbf6fc806fc426fc046fbc66fb,
        0x886fb4b6fb0e6fad16fa946fa586fa1b6f9df6f9a46f9686f92d6f8f16f8b66f,
        0x87c6f8416f8076f7cd6f7936f7596f7206f6e66f6ad6f6756f63c6f6036f5cb6,
        0xf5936f55b6f5246f4ec6f4b56f47e6f4476f4106f3da6f3a36f36d6f3376f301,
        0x6f2cc6f2966f2616f22c6f1f76f1c26f18e6f15a6f1256f0f16f0be6f08a6f05,
        0x76f0236eff06efbd6ef8a6ef586ef256eef36eec16ee8f6ee5d6ee2b6edfa6ed,
        0xc96ed986ed676ed366ed056ecd46eca46ec746ec446ec146ebe46ebb56eb856e,
        0xb566eb276eaf86eac96ea9a6ea6c6ea3d6ea0f6e9e16e9b36e9856e9576e92a6,
        0xe8fc6e8cf6e8a26e8756e8486e81b6e7ef6e7c26e7966e76a6e73e6e7126e6e6,
        0x6e6bb6e68f6e6646e6386e60d6e5e26e5b86e58d6e5626e5386e50d6e4e36e4b,
        0x96e48f6e4656e43c6e4126e3e96e3bf6e3966e36d6e3446e31b6e2f36e2ca6e2,
        0xa26e2796e2516e2296e2016e1d96e1b16e1896e1626e13a6e1136e0ec6e0c56e,
        0x09e6e0776e0506e02a6e0036dfdd6dfb66df906df6a6df446df1e6def96ded36,
        0xdead6de886de636de3e6de186ddf36ddcf6ddaa6dd856dd606dd3c6dd186dcf3,
        0x6dccf6dcab6dc876dc636dc406dc1c6dbf86dbd56dbb26db8e6db6b6db486db2,
        0x56db026dadf6dabd6da9a6da786da556da336da116d9ef6d9cd6d9ab6d9896d9,
        0x676d9466d9246d9036d8e26d8c06d89f6d87e6d85d6d83c6d81b6d7fb6d7da6d,
        0x7ba6d7996d7796d7596d7386d7186d6f86d6d96d6b96d6996d6796d65a6d63a6,
        0xd61b6d5fc6d5dd6d5bd6d59e6d5806d5616d5426d5236d5056d4e66d4c86d4a9,
        0x6d48b6d46d6d44f6d4316d4136d3f56d3d76d3ba6d39c6d37e6d3616d3446d32,
        0x66d3096d2ec6d2cf6d2b26d2956d2786d25c6d23f6d2226d2066d1ea6d1cd6d1,
        0xb16d1956d1796d15d6d1416d1256d1096d0ed6d0d26d0b66d09b6d07f6d0646d,
        0x0496d02d6d0126cff76cfdc6cfc16cfa76cf8c6cf716cf576cf3c6cf226cf076,
        0xceed6ced36ceb96ce9f6ce856ce6b6ce516ce376ce1d6ce046cdea6cdd06cdb7,
        0x6cd9e6cd846cd6b6cd526cd396cd206cd076ccee6ccd56ccbc6cca46cc8b6cc7,
        0x36cc5a6cc426cc296cc116cbf96cbe16cbc96cbb16cb996cb816cb696cb516cb,
        0x3a6cb226cb0b6caf36cadc6cac56caad6ca966ca7f6ca686ca516ca3a6ca236c,
        0xa0c6c9f56c9df6c9c86c9b26c99b6c9856c96e6c9586c9426c92c6c9166c9006,
        0xc8ea6c8d46c8be6c8a86c8926c87d6c8676c8526c83c6c8276c8116c7fc6c7e7,
        0x6c7d26c7bd6c7a86c7936c77e6c7696c7546c73f6c72b6c7166c7016c6ed6c6d,
        0x96c6c46c6b06c69c6c6876c6736c65f6c64b6c6376c6236c6106c5fc6c5e86c5,
        0xd56c5c16c5ad6c59a6c5876c5736c5606c54d6c53a6c5266c5136c5006c4ed6c,
        0x4db6c4c86c4b56c4a26c4906c47d6c46a6c4586c4466c4336c4216c40f6c3fc6,
        0xc3ea6c3d86c3c66c3b46c3a26c3916c37f6c36d6c35b6c34a6c3386c3276c315,
        0x6c3046c2f26c2e16c2d06c2bf6c2ae6c29d6c28c6c27b6c26a6c2596c2486c23,
        0x76c2276c2166c2066c1f56c1e56c1d46c1c46c1b46c1a36c1936c1836c1736c1,
        0x636c1536c1436c1336c1246c1146c1046c0f56c0e56c0d56c0c66c0b76c0a76c,
        0x0986c0896c07a6c06a6c05b6c04c6c03d6c02e6c0206c0116c0026bff36bfe56,
        0xbfd66bfc76bfb96bfab6bf9c6bf8e6bf806bf716bf636bf556bf476bf396bf2b,
        0x6bf1d6bf0f6bf016bef46bee66bed86becb6bebd6beb06bea26be956be886be7,
        0xa6be6d6be606be536be466be396be2c6be1f6be126be056bdf86bdec6bddf6bd,
        0xd36bdc66bdba6bdad6bda16bd946bd886bd7c6bd706bd646bd586bd4c6bd406b,
        0xd346bd286bd1c6bd106bd056bcf96bced6bce26bcd66bccb6bcbf6bcb46bca96,
        0xbc9e6bc926bc876bc7c6bc716bc666bc5b6bc506bc466bc3b6bc306bc256bc1b,
        0x6bc106bc066bbfb6bbf16bbe76bbdc6bbd26bbc86bbbe6bbb46bbaa6bba06bb9,
        0x66bb8c6bb826bb786bb6e6bb656bb5b6bb526bb486bb3f6bb356bb2c6bb226bb,
        0x196bb106bb076bafe6baf56baec6bae36bada6bad16bac86babf6bab76baae6b,
        0xaa66ba9d6ba956ba8c6ba846ba7b6ba736ba6b6ba636ba5b6ba536ba4b6ba436,
        0xba3b6ba336ba2b6ba236ba1c6ba146ba0c6ba056b9fd6b9f66b9ef6b9e76b9e0,
        0x6b9d96b9d26b9ca6b9c36b9bc6b9b56b9ae6b9a86b9a16b99a6b9936b98d6b98,
        0x66b9806b9796b9736b96c6b9666b9606b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b92a6b9246b91e6b9196b9136b90e6b9086b9036b8fd6b8f86b8f36b,
        0x8ee6b8e86b8e36b8de6b8d96b8d46b8d06b8cb6b8c66b8c16b8bd6b8b86b8b36,
        0xb8af6b8ab6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82c6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8156b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3e87c3897c2ce7c1bf7c0627bec67bcf37baf17b8cf7b6917b4407b1e57af8,
        0x57ad217aabe7a8607a6087a3ba7a17479f3879d0679ae1798c6796b6794b1792,
        0xb8790c978ee578d0c78b3c78976787bb786097845f782bf7812677f9677e0e77,
        0xc8e77b15779a377838776d4775767741f772cd771817703c76efb76dc076c8a7,
        0x6b5976a2e76906767e4766c5765ab7649676384762777616d7606775f6475e66,
        0x75d6a75c7275b7d75a8c7599d758b2757ca756e4756017552175444753697529,
        0x1751bc750e97501874f4974e7d74db474cec74c2674b6374aa2749e274925748,
        0x69747b0746f8746427458e744dc7442b7437c742cf7422474179740d17402a73,
        0xf8573ee173e3e73d9d73cfe73c5f73bc273b2773a8d739f47395c738c5738307,
        0x379c7370973678735e773558734ca7343d733b1733267329c732137318b73104,
        0x7307f72ffa72f7672ef372e7172df072d7072cf072c7272bf472b7872afc72a8,
        0x172a077298e729157289d72827727b07273b726c672653725e07256d724fb724,
        0x8b7241a723ab7233c722ce72260721f3721877211c720b17204671fdd71f7471,
        0xf0b71ea471e3c71dd671d7071d0a71ca671c4171bdd71b7a71b1871ab671a547,
        0x19f37199371933718d37187471816717b87175a716fd716a171645715e97158e,
        0x71534714da7148071427713ce713767131e712c77127071219711c37116d7111,
        0x8710c37106f7101a70fc770f7470f2170ece70e7c70e2a70dd970d8870d3870c,
        0xe770c9870c4870bf970baa70b5c70b0e70ac070a7370a26709d97098d7094170,
        0x8f5708aa7085f70814707ca7078070737706ed706a47065b70613705cb705837,
        0x053c704f4704ad7046770420703da703957034f7030a702c5702817023c701f8,
        0x701b4701717012e700eb700a870065700236ffe16ffa06ff5e6ff1d6fedc6fe9,
        0xc6fe5b6fe1b6fddb6fd9c6fd5c6fd1d6fcde6fc9f6fc616fc236fbe56fba76fb,
        0x6a6fb2c6faef6fab26fa766fa396f9fd6f9c16f9866f94a6f90f6f8d46f8996f,
        0x85e6f8246f7ea6f7b06f7766f73c6f7036f6ca6f6916f6586f6206f5e76f5af6,
        0xf5776f53f6f5086f4d06f4996f4626f42b6f3f56f3be6f3886f3526f31c6f2e6,
        0x6f2b16f27c6f2476f2126f1dd6f1a86f1746f13f6f10b6f0d86f0a46f0706f03,
        0xd6f00a6efd76efa46ef716ef3e6ef0c6eeda6eea86ee766ee446ee136ede16ed,
        0xb06ed7f6ed4e6ed1d6eced6ecbc6ec8c6ec5c6ec2c6ebfc6ebcc6eb9d6eb6d6e,
        0xb3e6eb0f6eae06eab16ea836ea546ea266e9f86e9ca6e99c6e96e6e9406e9136,
        0xe8e66e8b86e88b6e85e6e8326e8056e7d96e7ac6e7806e7546e7286e6fc6e6d0,
        0x6e6a56e6796e64e6e6236e5f86e5cd6e5a26e5786e54d6e5236e4f86e4ce6e4a,
        0x46e47a6e4516e4276e3fd6e3d46e3ab6e3826e3596e3306e3076e2de6e2b66e2,
        0x8d6e2656e23d6e2156e1ed6e1c56e19d6e1766e14e6e1276e1006e0d86e0b16e,
        0x08a6e0646e03d6e0166dff06dfca6dfa36df7d6df576df316df0c6dee66dec06,
        0xde9b6de756de506de2b6de066dde16ddbc6dd976dd736dd4e6dd2a6dd056dce1,
        0x6dcbd6dc996dc756dc516dc2e6dc0a6dbe76dbc36dba06db7d6db5a6db376db1,
        0x46daf16dace6daab6da896da676da446da226da006d9de6d9bc6d99a6d9786d9,
        0x576d9356d9146d8f26d8d16d8b06d88f6d86e6d84d6d82c6d80b6d7ea6d7ca6d,
        0x7a96d7896d7696d7496d7286d7086d6e86d6c96d6a96d6896d66a6d64a6d62b6,
        0xd60b6d5ec6d5cd6d5ae6d58f6d5706d5516d5336d5146d4f56d4d76d4b96d49a,
        0x6d47c6d45e6d4406d4226d4046d3e66d3c86d3ab6d38d6d3706d3526d3356d31,
        0x86d2fb6d2de6d2c16d2a46d2876d26a6d24d6d2316d2146d1f86d1db6d1bf6d1,
        0xa36d1876d16b6d14f6d1336d1176d0fb6d0e06d0c46d0a86d08d6d0726d0566d,
        0x03b6d0206d0056cfea6cfcf6cfb46cf996cf7f6cf646cf496cf2f6cf156cefa6,
        0xcee06cec66ceac6ce926ce786ce5e6ce446ce2a6ce106cdf76cddd6cdc46cdaa,
        0x6cd916cd786cd5f6cd456cd2c6cd136ccfa6cce26ccc96ccb06cc976cc7f6cc6,
        0x66cc4e6cc366cc1d6cc056cbed6cbd56cbbd6cba56cb8d6cb756cb5d6cb466cb,
        0x2e6cb166caff6cae86cad06cab96caa26ca8a6ca736ca5c6ca456ca2e6ca186c,
        0xa016c9ea6c9d46c9bd6c9a66c9906c97a6c9636c94d6c9376c9216c90b6c8f56,
        0xc8df6c8c96c8b36c89d6c8886c8726c85c6c8476c8316c81c6c8076c7f16c7dc,
        0x6c7c76c7b26c79d6c7886c7736c75e6c74a6c7356c7206c70c6c6f76c6e36c6c,
        0xe6c6ba6c6a66c6926c67d6c6696c6556c6416c62d6c61a6c6066c5f26c5de6c5,
        0xcb6c5b76c5a46c5906c57d6c56a6c5566c5436c5306c51d6c50a6c4f76c4e46c,
        0x4d16c4be6c4ac6c4996c4866c4746c4616c44f6c43c6c42a6c4186c4066c3f36,
        0xc3e16c3cf6c3bd6c3ab6c3996c3886c3766c3646c3536c3416c32f6c31e6c30c,
        0x6c2fb6c2ea6c2d96c2c76c2b66c2a56c2946c2836c2726c2616c2516c2406c22,
        0xf6c21e6c20e6c1fd6c1ed6c1dc6c1cc6c1bc6c1ac6c19b6c18b6c17b6c16b6c1,
        0x5b6c14b6c13b6c12b6c11c6c10c6c0fc6c0ed6c0dd6c0ce6c0be6c0af6c0a06c,
        0x0906c0816c0726c0636c0546c0456c0366c0276c0186c0096bffb6bfec6bfdd6,
        0xbfcf6bfc06bfb26bfa36bf956bf876bf786bf6a6bf5c6bf4e6bf406bf326bf24,
        0x6bf166bf086befb6beed6bedf6bed26bec46beb66bea96be9c6be8e6be816be7,
        0x46be676be596be4c6be3f6be326be256be186be0c6bdff6bdf26bde56bdd96bd,
        0xcc6bdc06bdb36bda76bd9b6bd8e6bd826bd766bd6a6bd5e6bd526bd466bd3a6b,
        0xd2e6bd226bd166bd0a6bcff6bcf36bce86bcdc6bcd16bcc56bcba6bcae6bca36,
        0xbc986bc8d6bc826bc776bc6c6bc616bc566bc4b6bc406bc356bc2b6bc206bc16,
        0x6bc0b6bc016bbf66bbec6bbe16bbd76bbcd6bbc36bbb96bbaf6bba56bb9b6bb9,
        0x16bb876bb7d6bb736bb6a6bb606bb566bb4d6bb436bb3a6bb306bb276bb1e6bb,
        0x156bb0b6bb026baf96baf06bae76bade6bad56bacd6bac46babb6bab26baaa6b,
        0xaa16ba996ba906ba886ba806ba776ba6f6ba676ba5f6ba576ba4f6ba476ba3f6,
        0xba376ba2f6ba276ba1f6ba186ba106ba096ba016b9fa6b9f26b9eb6b9e46b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
        0x36b97c6b9766b96f6b9696b9636b95d6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92d6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8716b86d6b8696b8666b8636b85f6b85c6b8596b8566b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 209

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
        checkHeight grid (reachTick 142 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 209 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 209 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 209 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 209 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 209 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 209 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 209 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P209
