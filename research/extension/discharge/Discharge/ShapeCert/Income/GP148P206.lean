import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7ee7b7b87b75e7b6e27b6467b58e7b4b77b3c87b2c17b1a57b0767af3,
        0x97aded7ac967ab347a9cc7a85d7a6eb7a5747a3fb7a2827a10979f9079e1879c,
        0xa279b2f799be79851796e67957f7941c792be791627900d78eb978d6b78c2278,
        0xadb7899a7885d78724785ef784bf7839278269781447802477f0777dee77cd87,
        0x7bc677ab8779ad778a6777a2776a1775a4774a9773b2772be771cd770df76ff4,
        0x76f0b76e2576d4276c6276b8476aa9769d0768fa768267675476685765b8764e,
        0xd764247635d76299761d6761167605775f9b75ee075e2775d7075cbb75c0775b,
        0x5675aa6759f77594a7589f757f57574d756a7756027555f754bc7541c7537c75,
        0x2de75242751a77510d7507474fdd74f4774eb274e1e74d8c74cfb74c6b74bdc7,
        0x4b4e74ac174a35749ab7492174899748117478b7470574681745fe7457b744f9,
        0x74479743f97437a742fc7427f74203741887410d740947401b73fa373f2c73eb,
        0x573e4073dcb73d5773ce373c7173bff73b8e73b1d73aae73a3f739d073963738,
        0xf67388a7381e737b373749736df736767360e735a67353f734d8734727340d73,
        0x3a873344732e07327d7321a731b873157730f6730967303672fd772f7872f1a7,
        0x2ebc72e5f72e0272da672d4a72cef72c9472c3972be072b8672b2d72ad572a7d,
        0x72a25729ce7297772921728cb7287672821727cd7277872725726d17267e7262,
        0xc725da7258872537724e67249572445723f5723a67235772308722ba7226c722,
        0x1e721d17218472138720ec720a0720547200971fbe71f7471f2a71ee071e9671,
        0xe4d71e0471dbc71d7371d2c71ce471c9d71c5671c0f71bc971b8271b3d71af77,
        0x1ab271a6d71a28719e4719a07195c71919718d571892718507180d717cb71789,
        0x7174871706716c5716847164471604715c4715847154471505714c6714877144,
        0x87140a713cc7138e7135171313712d6712997125c71220711e4711a87116c711,
        0x30710f5710ba7107f710457100a70fd070f9670f5c70f2370ee970eb070e7770,
        0xe3e70e0670dcd70d9570d5d70d2670cee70cb770c8070c4970c1270bdb70ba57,
        0x0b6f70b3970b0370acd70a9870a6370a2e709f9709c4709907095b70927708f3,
        0x708bf7088c7085870825707f2707bf7078c7075a70727706f5706c3706917065,
        0xf7062e705fc705cb7059a705697053870508704d7704a7704777044770417703,
        0xe8703b8703897035a7032a702fc702cd7029e702707024270213701e5701b870,
        0x18a7015c7012f70102700d5700a87007b7004e700216fff56ffc96ff9d6ff716,
        0xff456ff196feed6fec26fe976fe6b6fe406fe156fdeb6fdc06fd956fd6b6fd41,
        0x6fd176fced6fcc36fc996fc6f6fc466fc1c6fbf36fbca6fba16fb786fb4f6fb2,
        0x76fafe6fad66faad6fa856fa5d6fa356fa0d6f9e66f9be6f9976f96f6f9486f9,
        0x216f8fa6f8d36f8ad6f8866f85f6f8396f8136f7ec6f7c66f7a06f77b6f7556f,
        0x72f6f70a6f6e46f6bf6f69a6f6756f6506f62b6f6066f5e16f5bd6f5986f5746,
        0xf5506f52b6f5076f4e46f4c06f49c6f4786f4556f4316f40e6f3eb6f3c86f3a5,
        0x6f3826f35f6f33c6f31a6f2f76f2d56f2b26f2906f26e6f24c6f22a6f2086f1e,
        0x66f1c56f1a36f1826f1606f13f6f11e6f0fd6f0dc6f0bb6f09a6f0796f0586f0,
        0x386f0176eff76efd76efb76ef976ef776ef576ef376ef176eef76eed86eeb86e,
        0xe996ee7a6ee5a6ee3b6ee1c6edfd6edde6edc06eda16ed826ed646ed456ed276,
        0xed096eceb6eccc6ecae6ec906ec736ec556ec376ec196ebfc6ebde6ebc16eba4,
        0x6eb876eb696eb4c6eb2f6eb136eaf66ead96eabc6eaa06ea836ea676ea4b6ea2,
        0xe6ea126e9f66e9da6e9be6e9a26e9866e96b6e94f6e9336e9186e8fc6e8e16e8,
        0xc66e8ab6e8906e8756e85a6e83f6e8246e8096e7ee6e7d46e7b96e79f6e7846e,
        0x76a6e7506e7366e71c6e7026e6e86e6ce6e6b46e69a6e6816e6676e64e6e6346,
        0xe61b6e6016e5e86e5cf6e5b66e59d6e5846e56b6e5526e5396e5216e5086e4f0,
        0x6e4d76e4bf6e4a66e48e6e4766e45e6e4466e42e6e4166e3fe6e3e66e3ce6e3b,
        0x76e39f6e3876e3706e3596e3416e32a6e3136e2fc6e2e46e2cd6e2b66e2a06e2,
        0x896e2726e25b6e2456e22e6e2186e2016e1eb6e1d46e1be6e1a86e1926e17c6e,
        0x1666e1506e13a6e1246e10e6e0f96e0e36e0ce6e0b86e0a36e08d6e0786e0636,
        0xe04d6e0386e0236e00e6dff96dfe46dfd06dfbb6dfa66df916df7d6df686df54,
        0x6df3f6df2b6df176df036deee6deda6dec66deb26de9e6de8b6de776de636de4,
        0xf6de3c6de286de146de016ddee6ddda6ddc76ddb46dda16dd8d6dd7a6dd676dd,
        0x546dd426dd2f6dd1c6dd096dcf76dce46dcd16dcbf6dcad6dc9a6dc886dc766d,
        0xc636dc516dc3f6dc2d6dc1b6dc096dbf76dbe56dbd46dbc26dbb06db9f6db8d6,
        0xdb7c6db6a6db596db486db366db256db146db036daf26dae16dad06dabf6daae,
        0x6da9d6da8d6da7c6da6b6da5b6da4a6da3a6da2a6da196da096d9f96d9e96d9d,
        0x86d9c86d9b86d9a86d9986d9896d9796d9696d9596d94a6d93a6d92b6d91b6d9,
        0x0c6d8fc6d8ed6d8de6d8cf6d8bf6d8b06d8a16d8926d8836d8746d8656d8576d,
        0x8486d8396d82b6d81c6d80d6d7ff6d7f16d7e26d7d46d7c66d7b76d7a96d79b6,
        0xd78d6d77f6d7716d7636d7556d7476d73a6d72c6d71e6d7116d7036d6f66d6e8,
        0x6d6db6d6cd6d6c06d6b36d6a66d6986d68b6d67e6d6716d6646d6576d64b6d63,
        0xe6d6316d6246d6186d60b6d5ff6d5f26d5e66d5d96d5cd6d5c16d5b46d5a86d5,
        0x9c6d5906d5846d5786d56c6d5606d5546d5496d53d6d5316d5266d51a6d50f6d,
        0x5036d4f86d4ec6d4e16d4d66d4ca6d4bf6d4b46d4a96d49e6d4936d4886d47d6,
        0xd4726d4686d45d6d4526d4486d43d6d4336d4286d41e6d4136d4096d3ff6d3f4,
        0x6d3ea6d3e06d3d66d3cc6d3c26d3b86d3ae6d3a46d39b6d3916d3876d37e6d37,
        0x46d36b6d3616d3586d34e6d3456d33c6d3326d3296d3206d3176d30e6d3056d2,
        0xfc6d2f36d2ea6d2e26d2d96d2d06d2c86d2bf6d2b76d2ae6d2a66d29d6d2956d,
        0x28d6d2846d27c6d2746d26c6d2646d25c6d2546d24c6d2456d23d6d2356d22d6,
        0xd2266d21e6d2176d20f6d2086d2006d1f96d1f26d1eb6d1e36d1dc6d1d56d1ce,
        0x6d1c76d1c06d1ba6d1b36d1ac6d1a56d19f6d1986d1926d18b6d1856d17e6d17,
        0x86d1726d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1356d1306d1,
        0x2a6d1246d11f6d1196d1146d10e6d1096d1046d0fe6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7f77b7d37b78b7b7207b6947b5ea7b5227b43e7b3437b2327b10c7afd67ae9,
        0x17ad407abe37aa7e7a9127a7a27a62d7a4b67a33c7a1c37a04b79ed279d5b79b,
        0xe679a74799057979979630794cc7936b7920e790b678f6178e1178cc578b7d78,
        0xa39788fa787bf786887855578427782fc781d5780b377f9477e7977d6277c4e7,
        0x7b3e77a3177929778237772177621775267742d7733777245771557706976f7f,
        0x76e9876db376cd176bf276b1676a3c769647688f767bc766ec7661e765527648,
        0x8763c0762fb7623776176760b675ff975f3d75e8375dcb75d1575c6175bae75a,
        0xfd75a4e759a0758f47584a757a1756fa75654755b07550d7546c753cc7532d75,
        0x290751f47515a750c07502874f9274efc74e6874dd574d4374cb274c2374b947,
        0x4b0774a7b749f074966748dd74855747ce74748746c37463f745bc7453a744b9,
        0x74439743b97433b742be74241741c57414a740d07405773fdf73f6773ef073e7,
        0xa73e0573d9173d1d73caa73c3873bc673b5573ae573a7673a07739997392c738,
        0xc073854737e87377e73714736aa73642735da735727350b734a57343f733da73,
        0x37673312732ae7324c731e97318873126730c6730667300672fa772f4972eeb7,
        0x2e8d72e3072dd472d7872d1c72cc172c6772c0c72bb372b5a72b0172aa972a51,
        0x729fa729a37294c728f6728a17284b727f7727a27274e726fb726a8726557260,
        0x3725b17255f7250e724be7246d7241d723ce7237e72330722e17229372245721,
        0xf8721ab7215e72112720c67207a7202f71fe471f9971f4f71f0571ebb71e7271,
        0xe2971de071d9871d4f71d0871cc071c7971c3271bec71ba571b5f71b1a71ad47,
        0x1a8f71a4b71a06719c27197e7193a718f7718b4718717182e717ec717aa71768,
        0x71727716e6716a57166471624715e3715a47156471524714e5714a6714687142,
        0x9713eb713ad7136f71332712f5712b87127b7123e71202711c67118a7114e711,
        0x13710d87109d710627102770fed70fb370f7970f3f70f0670ecc70e9370e5b70,
        0xe2270de970db170d7970d4170d0a70cd270c9b70c6470c2d70bf770bc070b8a7,
        0x0b5470b1e70ae870ab370a7d70a4870a13709de709aa70975709417090d708d9,
        0x708a6708727083f7080b707d8707a670773707407070e706dc706aa706787064,
        0x770615705e4705b3705827055170520704f0704bf7048f7045f7042f703ff703,
        0xd0703a0703717034270313702e4702b670287702597022a701fc701ce701a170,
        0x1737014670118700eb700be7009170064700387000b6ffdf6ffb36ff876ff5b6,
        0xff2f6ff036fed86feac6fe816fe566fe2b6fe006fdd56fdab6fd806fd566fd2c,
        0x6fd026fcd86fcae6fc846fc5a6fc316fc086fbde6fbb56fb8c6fb646fb3b6fb1,
        0x26faea6fac26fa996fa716fa496fa216f9fa6f9d26f9ab6f9836f95c6f9356f9,
        0x0e6f8e76f8c06f8996f8736f84c6f8266f8006f7d96f7b36f78d6f7686f7426f,
        0x71c6f6f76f6d26f6ac6f6876f6626f63d6f6186f5f46f5cf6f5aa6f5866f5626,
        0xf53e6f5196f4f56f4d26f4ae6f48a6f4676f4436f4206f3fc6f3d96f3b66f393,
        0x6f3706f34e6f32b6f3086f2e66f2c36f2a16f27f6f25d6f23b6f2196f1f76f1d,
        0x56f1b46f1926f1716f1506f12e6f10d6f0ec6f0cb6f0aa6f0896f0696f0486f0,
        0x286f0076efe76efc76efa76ef876ef676ef476ef276ef076eee86eec86eea96e,
        0xe896ee6a6ee4b6ee2c6ee0d6edee6edcf6edb06ed926ed736ed556ed366ed186,
        0xecfa6ecdb6ecbd6ec9f6ec816ec646ec466ec286ec0b6ebed6ebd06ebb26eb95,
        0x6eb786eb5b6eb3e6eb216eb046eae76eacb6eaae6ea926ea756ea596ea3c6ea2,
        0x06ea046e9e86e9cc6e9b06e9946e9786e95d6e9416e9266e90a6e8ef6e8d36e8,
        0xb86e89d6e8826e8676e84c6e8316e8166e7fc6e7e16e7c76e7ac6e7926e7776e,
        0x75d6e7436e7296e70f6e6f56e6db6e6c16e6a76e68d6e6746e65a6e6416e6276,
        0xe60e6e5f56e5dc6e5c26e5a96e5906e5776e55f6e5466e52d6e5146e4fc6e4e3,
        0x6e4cb6e4b26e49a6e4826e46a6e4526e43a6e4226e40a6e3f26e3da6e3c26e3a,
        0xb6e3936e37c6e3646e34d6e3366e31e6e3076e2f06e2d96e2c26e2ab6e2946e2,
        0x7d6e2676e2506e2396e2236e20c6e1f66e1e06e1c96e1b36e19d6e1876e1716e,
        0x15b6e1456e12f6e1196e1046e0ee6e0d86e0c36e0ad6e0986e0836e06d6e0586,
        0xe0436e02e6e0196e0046dfef6dfda6dfc56dfb06df9c6df876df736df5e6df4a,
        0x6df356df216df0d6def96dee46ded06debc6dea86de946de816de6d6de596de4,
        0x56de326de1e6de0b6ddf76dde46ddd16ddbd6ddaa6dd976dd846dd716dd5e6dd,
        0x4b6dd386dd256dd136dd006dced6dcdb6dcc86dcb66dca36dc916dc7f6dc6c6d,
        0xc5a6dc486dc366dc246dc126dc006dbee6dbdd6dbcb6dbb96dba86db966db846,
        0xdb736db626db506db3f6db2e6db1d6db0b6dafa6dae96dad86dac86dab76daa6,
        0x6da956da846da746da636da536da426da326da216da116da016d9f16d9e16d9d,
        0x06d9c06d9b06d9a06d9916d9816d9716d9616d9526d9426d9326d9236d9136d9,
        0x046d8f56d8e56d8d66d8c76d8b86d8a96d89a6d88b6d87c6d86d6d85e6d84f6d,
        0x8416d8326d8236d8156d8066d7f86d7e96d7db6d7cd6d7be6d7b06d7a26d7946,
        0xd7866d7786d76a6d75c6d74e6d7406d7336d7256d7176d70a6d6fc6d6ef6d6e1,
        0x6d6d46d6c76d6b96d6ac6d69f6d6926d6856d6786d66b6d65e6d6516d6446d63,
        0x76d62b6d61e6d6116d6056d5f86d5ec6d5e06d5d36d5c76d5bb6d5ae6d5a26d5,
        0x966d58a6d57e6d5726d5666d55a6d54f6d5436d5376d52b6d5206d5146d5096d,
        0x4fd6d4f26d4e76d4db6d4d06d4c56d4ba6d4af6d4a46d4996d48e6d4836d4786,
        0xd46d6d4626d4586d44d6d4426d4386d42d6d4236d4186d40e6d4046d3fa6d3ef,
        0x6d3e56d3db6d3d16d3c76d3bd6d3b36d3a96d3a06d3966d38c6d3826d3796d36,
        0xf6d3666d35c6d3536d34a6d3406d3376d32e6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e66d2dd6d2d56d2cc6d2c36d2bb6d2b26d2aa6d2a16d2996d2916d,
        0x2896d2806d2786d2706d2686d2606d2586d2506d2486d2416d2396d2316d22a6,
        0xd2226d21a6d2136d20c6d2046d1fd6d1f56d1ee6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1af6d1a96d1a26d19b6d1956d18e6d1886d1816d17b6d17,
        0x56d16e6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1066d1016d0fc6d0f76d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bc6d0b86d0b36d0af6d0ab6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 206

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
        checkHeight grid (reachTick 148 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 206 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 206 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 206 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 206 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 206 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 206 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P206
