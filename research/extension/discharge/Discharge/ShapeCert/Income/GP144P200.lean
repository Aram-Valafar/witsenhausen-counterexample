import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ff379fce79f9079f3a79ecd79e4b79db279d0779c4979b7a79a9b799a,
        0xe798b4797af7969e79585794657933e79211790df78faa78e7378d3978bfc78a,
        0xbf789837884578709785cc784917835878221780eb77fb977e8777d5877c2c77,
        0xb02779dc778b877797776787755d774457732f7721c7710d7700076ef676def7,
        0x6ceb76be976aeb769ef768f6768007670c7661c7652d7644276359762727618e,
        0x760ac75fcd75ef075e1575d3c75c6675b9275ac1759f175924758587578f756c,
        0x7756027553e7547d753bd752ff7524375188750d07501974f6474eb074dfe74d,
        0x4e74c9f74bf274b4774a9d749f47494d748a77480374760746bf7461f7458074,
        0x4e274446743ab7431174279741e27414c740b77402373f9173eff73e6f73de07,
        0x3d5273cc573c3973bae73b2473a9b73a137398c7390773882737fd7377a736f8,
        0x73677735f773577734f97347b733fe73382733077328c732127319a73122730a,
        0xa7303472fbe72f4972ed572e6272def72d7d72d0b72c9b72c2b72bbc72b4d72a,
        0xdf72a7272a05729997292e728c372859727f0727877271f726b772650725ea72,
        0x5847251e724ba72456723f27238f7232c722ca7226972208721a872148720e87,
        0x208a7202b71fcd71f7071f1371eb771e5b71dff71da471d4a71cf071c9671c3d,
        0x71be471b8c71b3471add71a8671a2f719d9719847192e718da7188571831717d,
        0xd7178a71737716e57169371641715f07159f7154e714fe714ae7145f71410713,
        0xc17137371325712d77128a7123d711f0711a4711587110c710c1710767102c70,
        0xfe170f9770f4e70f0470ebb70e7270e2a70de270d9a70d5370d0b70cc570c7e7,
        0x0c3870bf270bac70b6670b2170adc70a9870a5370a0f709cc709887094570902,
        0x708bf7087d7083b707f9707b77077670735706f4706b37067370633705f3705b,
        0x37057470535704f6704b7704797043b703fd703bf703817034470307702ca702,
        0x8e7025170215701d97019e7016270127700ec700b1700777003c700026ffc86f,
        0xf8e6ff556ff1b6fee26fea96fe716fe386fe006fdc86fd906fd586fd206fce96,
        0xfcb26fc7b6fc446fc0e6fbd76fba16fb6b6fb356faff6faca6fa956fa606fa2b,
        0x6f9f66f9c16f98d6f9596f9256f8f16f8bd6f88a6f8566f8236f7f06f7bd6f78,
        0xb6f7586f7266f6f46f6c26f6906f65e6f62d6f5fb6f5ca6f5996f5686f5376f5,
        0x076f4d76f4a66f4766f4466f4166f3e76f3b76f3886f3596f32a6f2fb6f2cc6f,
        0x29e6f26f6f2416f2136f1e56f1b76f1896f15c6f12e6f1016f0d46f0a76f07a6,
        0xf04d6f0216eff46efc86ef9c6ef706ef446ef186eeec6eec16ee956ee6a6ee3f,
        0x6ee146ede96edbe6ed946ed696ed3f6ed156eceb6ecc16ec976ec6d6ec446ec1,
        0xa6ebf16ebc86eb9f6eb766eb4d6eb246eafc6ead36eaab6ea826ea5a6ea326ea,
        0x0a6e9e36e9bb6e9936e96c6e9456e91d6e8f66e8cf6e8a96e8826e85b6e8356e,
        0x80e6e7e86e7c26e79c6e7766e7506e72a6e7056e6df6e6ba6e6946e66f6e64a6,
        0xe6256e6006e5db6e5b76e5926e56e6e5496e5256e5016e4dd6e4b96e4956e471,
        0x6e44e6e42a6e4076e3e36e3c06e39d6e37a6e3576e3346e3116e2ee6e2cc6e2a,
        0x96e2876e2656e2436e2216e1ff6e1dd6e1bb6e1996e1786e1566e1356e1136e0,
        0xf26e0d16e0b06e08f6e06e6e04d6e02d6e00c6dfec6dfcb6dfab6df8b6df6a6d,
        0xf4a6df2a6df0a6deeb6decb6deab6de8c6de6c6de4d6de2e6de0f6ddef6ddd06,
        0xddb26dd936dd746dd556dd376dd186dcfa6dcdb6dcbd6dc9f6dc816dc636dc45,
        0x6dc276dc096dbec6dbce6dbb16db936db766db596db3b6db1e6db016dae46dac,
        0x76daab6da8e6da716da556da386da1c6d9ff6d9e36d9c76d9ab6d98f6d9736d9,
        0x576d93b6d9206d9046d8e86d8cd6d8b26d8966d87b6d8606d8456d82a6d80f6d,
        0x7f46d7d96d7be6d7a46d7896d76f6d7546d73a6d71f6d7056d6eb6d6d16d6b76,
        0xd69d6d6836d6696d6506d6366d61c6d6036d5e96d5d06d5b76d59e6d5846d56b,
        0x6d5526d5396d5206d5086d4ef6d4d66d4be6d4a56d48d6d4746d45c6d4446d42,
        0xb6d4136d3fb6d3e36d3cb6d3b36d39c6d3846d36c6d3556d33d6d3266d30e6d2,
        0xf76d2e06d2c86d2b16d29a6d2836d26c6d2556d23e6d2286d2116d1fa6d1e46d,
        0x1cd6d1b76d1a16d18a6d1746d15e6d1486d1326d11c6d1066d0f06d0da6d0c46,
        0xd0af6d0996d0846d06e6d0596d0436d02e6d0196d0046cfee6cfd96cfc46cfaf,
        0x6cf9b6cf866cf716cf5c6cf486cf336cf1f6cf0a6cef66cee16cecd6ceb96cea,
        0x56ce916ce7d6ce696ce556ce416ce2d6ce1a6ce066cdf26cddf6cdcb6cdb86cd,
        0xa46cd916cd7e6cd6b6cd576cd446cd316cd1e6cd0b6ccf96cce66ccd36ccc06c,
        0xcae6cc9b6cc896cc766cc646cc516cc3f6cc2d6cc1b6cc096cbf76cbe56cbd36,
        0xcbc16cbaf6cb9d6cb8c6cb7a6cb686cb576cb456cb346cb226cb116cb006caef,
        0x6cadd6cacc6cabb6caaa6ca996ca886ca786ca676ca566ca466ca356ca246ca1,
        0x46ca036c9f36c9e36c9d26c9c26c9b26c9a26c9926c9826c9726c9626c9526c9,
        0x426c9336c9236c9136c9046c8f46c8e56c8d56c8c66c8b76c8a76c8986c8896c,
        0x87a6c86b6c85c6c84d6c83e6c82f6c8216c8126c8036c7f56c7e66c7d86c7c96,
        0xc7bb6c7ac6c79e6c7906c7826c7736c7656c7576c7496c73b6c72e6c7206c712,
        0x6c7046c6f76c6e96c6db6c6ce6c6c06c6b36c6a66c6986c68b6c67e6c6716c66,
        0x46c6576c64a6c63d6c6306c6236c6166c60a6c5fd6c5f06c5e46c5d76c5cb6c5,
        0xbe6c5b26c5a66c5996c58d6c5816c5756c5696c55d6c5516c5456c5396c52d6c,
        0x5226c5166c50a6c4ff6c4f36c4e86c4dc6c4d16c4c56c4ba6c4af6c4a46c4996,
        0xc48e6c4826c4786c46d6c4626c4576c44c6c4416c4376c42c6c4226c4176c40d,
        0x6c4026c3f86c3ed6c3e36c3d96c3cf6c3c56c3bb6c3b16c3a76c39d6c3936c38,
        0x96c37f6c3766c36c6c3626c3596c34f6c3466c33d6c3336c32a6c3216c3186c3,
        0x0e6c3056c2fc6c2f36c2ea6c2e16c2d96c2d06c2c76c2be6c2b66c2ad6c2a56c,
        0x29c6c2946c28c6c2836c27b6c2736c26b6c2626c25a6c2526c24a6c2436c23b6,
        0xc2336c22b6c2236c21c6c2146c20d6c2056c1fe6c1f66c1ef6c1e86c1e16c1d9,
        0x6c1d26c1cb6c1c46c1bd6c1b66c1af6c1a96c1a26c19b6c1946c18e6c1876c18,
        0x16c17a6c1746c16e6c1676c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12b6c1266c1206c11a6c1156c10f6c10a6c1046c0ff6c0fa6c0f56c0ef6c,
        0x0ea6c0e56c0e06c0db6c0d66c0d26c0cd6c0c86c0c36c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09b6c0976c0936c08f6c08b6c0876c0836c0806c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0276c0246c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ffa79fe179faf79f6579f0379e8c79dfe79d5c79ca879be179b0a79a247993,
        0x0798307972579611794f4793d0792a6791777904378f0d78dd478c9978b5c78a,
        0x20788e2787a5786697852d783f3782bb781857805177f1e77dee77cc177b9677,
        0xa6e779497782677706775e9774d0773b9772a4771937708576f7a76e7176d6c7,
        0x6c6976b6976a6c769727687a7678576693765a4764b7763cc762e4761ff7611c,
        0x7603c75f5d75e8275da875cd175bfc75b2975a587598a758bd757f37572a7566,
        0x47559f754dd7541c7535d752a0751e57512c7507474fbe74f0a74e5774da674c,
        0xf674c4974b9c74af174a48749a0748fa74855747b17470f7466e745cf7453174,
        0x494743f87435e742c57422d74197741017406d73fda73f4873eb773e2773d997,
        0x3d0b73c7f73bf373b6973adf73a57739d073949738c47383f737bc73739736b7,
        0x73637735b773538734b97343c733c073344732c97324f731d67315d730e67306,
        0xf72ff972f8472f0f72e9b72e2872db672d4472cd372c6372bf372b8472b1672a,
        0xa872a3b729cf72964728f87288e72824727bb72753726eb726837261d725b772,
        0x551724ec7248872424723c07235e722fb7229a72238721d87217872118720b97,
        0x205a71ffc71f9f71f4171ee571e8971e2d71dd271d7771d1d71cc371c6a71c11,
        0x71bb871b6071b0871ab171a5b71a04719ae7195971904718af7185b71807717b,
        0x4717617170e716bc7166a71618715c77157771526714d67148771437713e8713,
        0x9a7134c712fe712b07126371216711ca7117e71132710e77109c710517100670,
        0xfbc70f7270f2970ee070e9770e4e70e0670dbe70d7670d2f70ce870ca170c5b7,
        0x0c1570bcf70b8970b4470aff70aba70a7670a31709ed709aa7096670923708e1,
        0x7089e7085c7081a707d8707967075570714706d3706937065370613705d37059,
        0x37055470515704d6704987045a7041b703de703a07036370326702e9702ac702,
        0x7070233701f7701bb701807014570109700cf70094700597001f6ffe56ffab6f,
        0xf716ff386feff6fec66fe8d6fe546fe1c6fde46fdac6fd746fd3c6fd056fccd6,
        0xfc966fc5f6fc296fbf26fbbc6fb866fb506fb1a6fae56faaf6fa7a6fa456fa10,
        0x6f9dc6f9a76f9736f93f6f90b6f8d76f8a36f8706f83d6f80a6f7d76f7a46f77,
        0x16f73f6f70d6f6db6f6a96f6776f6456f6146f5e36f5b26f5816f5506f51f6f4,
        0xef6f4be6f48e6f45e6f42e6f3ff6f3cf6f3a06f3706f3416f3126f2e46f2b56f,
        0x2866f2586f22a6f1fc6f1ce6f1a06f1726f1456f1186f0ea6f0bd6f0906f0646,
        0xf0376f00a6efde6efb26ef866ef5a6ef2e6ef026eed76eeab6ee806ee556ee2a,
        0x6edff6edd46eda96ed7f6ed546ed2a6ed006ecd66ecac6ec826ec596ec2f6ec0,
        0x66ebdc6ebb36eb8a6eb616eb386eb106eae76eabf6ea976ea6e6ea466ea1e6e9,
        0xf66e9cf6e9a76e9806e9586e9316e90a6e8e36e8bc6e8956e86f6e8486e8216e,
        0x7fb6e7d56e7af6e7896e7636e73d6e7176e6f26e6cc6e6a76e6826e65c6e6376,
        0xe6136e5ee6e5c96e5a46e5806e55b6e5376e5136e4ef6e4cb6e4a76e4836e45f,
        0x6e43c6e4186e3f56e3d26e3ae6e38b6e3686e3456e3236e3006e2dd6e2bb6e29,
        0x86e2766e2546e2326e2106e1ee6e1cc6e1aa6e1886e1676e1456e1246e1036e0,
        0xe16e0c06e09f6e07e6e05e6e03d6e01c6dffc6dfdb6dfbb6df9b6df7a6df5a6d,
        0xf3a6df1a6defb6dedb6debb6de9c6de7c6de5d6de3d6de1e6ddff6dde06ddc16,
        0xdda26dd836dd656dd466dd276dd096dceb6dccc6dcae6dc906dc726dc546dc36,
        0x6dc186dbfb6dbdd6dbbf6dba26db846db676db4a6db2d6db106daf36dad66dab,
        0x96da9c6da806da636da466da2a6da0e6d9f16d9d56d9b96d99d6d9816d9656d9,
        0x496d92e6d9126d8f66d8db6d8bf6d8a46d8896d86d6d8526d8376d81c6d8016d,
        0x7e66d7cc6d7b16d7966d77c6d7616d7476d72d6d7126d6f86d6de6d6c46d6aa6,
        0xd6906d6766d65c6d6436d6296d6106d5f66d5dd6d5c36d5aa6d5916d5786d55f,
        0x6d5466d52d6d5146d4fb6d4e26d4ca6d4b16d4996d4806d4686d4506d4376d41,
        0xf6d4076d3ef6d3d76d3bf6d3a76d3906d3786d3606d3496d3316d31a6d3026d2,
        0xeb6d2d46d2bd6d2a66d28f6d2786d2616d24a6d2336d21c6d2066d1ef6d1d96d,
        0x1c26d1ac6d1956d17f6d1696d1536d13d6d1276d1116d0fb6d0e56d0cf6d0ba6,
        0xd0a46d08e6d0796d0636d04e6d0396d0236d00e6cff96cfe46cfcf6cfba6cfa5,
        0x6cf906cf7b6cf676cf526cf3d6cf296cf146cf006ceec6ced76cec36ceaf6ce9,
        0xb6ce876ce736ce5f6ce4b6ce376ce236ce106cdfc6cde86cdd56cdc16cdae6cd,
        0x9b6cd876cd746cd616cd4e6cd3b6cd286cd156cd026ccef6ccdc6ccca6ccb76c,
        0xca46cc926cc7f6cc6d6cc5b6cc486cc366cc246cc126cc006cbee6cbdc6cbca6,
        0xcbb86cba66cb946cb836cb716cb5f6cb4e6cb3c6cb2b6cb1a6cb086caf76cae6,
        0x6cad56cac46cab36caa26ca916ca806ca6f6ca5f6ca4e6ca3d6ca2d6ca1c6ca0,
        0xc6c9fb6c9eb6c9db6c9ca6c9ba6c9aa6c99a6c98a6c97a6c96a6c95a6c94a6c9,
        0x3b6c92b6c91b6c90c6c8fc6c8ed6c8dd6c8ce6c8be6c8af6c8a06c8916c8826c,
        0x8736c8636c8556c8466c8376c8286c8196c80b6c7fc6c7ed6c7df6c7d06c7c26,
        0xc7b46c7a56c7976c7896c77b6c76c6c75e6c7506c7426c7356c7276c7196c70b,
        0x6c6fd6c6f06c6e26c6d56c6c76c6ba6c6ac6c69f6c6926c6856c6776c66a6c65,
        0xd6c6506c6436c6366c6296c61d6c6106c6036c5f76c5ea6c5dd6c5d16c5c46c5,
        0xb86c5ac6c59f6c5936c5876c57b6c56f6c5636c5576c54b6c53f6c5336c5276c,
        0x51c6c5106c5046c4f96c4ed6c4e26c4d66c4cb6c4c06c4b56c4a96c49e6c4936,
        0xc4886c47d6c4726c4676c45c6c4516c4476c43c6c4316c4276c41c6c4126c407,
        0x6c3fd6c3f36c3e86c3de6c3d46c3ca6c3c06c3b66c3ac6c3a26c3986c38e6c38,
        0x46c37b6c3716c3676c35e6c3546c34b6c3416c3386c32f6c3256c31c6c3136c3,
        0x0a6c3016c2f86c2ef6c2e66c2dd6c2d46c2cc6c2c36c2ba6c2b26c2a96c2a16c,
        0x2986c2906c2876c27f6c2776c26f6c2676c25e6c2566c24e6c2476c23f6c2376,
        0xc22f6c2276c2206c2186c2106c2096c2016c1fa6c1f36c1eb6c1e46c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a56c19e6c1986c1916c18b6c1846c17,
        0xe6c1776c1716c16a6c1646c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2e6c1286c1236c11d6c1186c1126c10d6c1076c1026c0fd6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0ca6c0c66c0c16c0bc6c0b86c0b36c0af6,
        0xc0aa6c0a66c0a26c09e6c0996c0956c0916c08d6c0896c0856c0816c07e6c07a,
        0x6c0766c0736c06f6c06b6c0686c0656c0616c05e6c05b6c0576c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c01f6c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 200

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
        checkHeight grid (reachTick 144 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 200 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 200 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 200 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 200 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 200 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 200 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P200
