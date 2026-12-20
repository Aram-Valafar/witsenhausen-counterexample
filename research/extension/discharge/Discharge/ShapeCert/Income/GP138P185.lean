import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fc763f2763e0763c6763a676380763517631d762e2762a0762587620,
        0xb761b77615d760fe760997603075fc175f4e75ed675e5a75dda75d5675cce75c,
        0x4275bb475b2275a8e759f67595c758c07582275782756e07563c75597754f075,
        0x4487539f752f57524a7519e750f27504574f9774ee974e3c74d8d74cdf74c307,
        0x4b8274ad374a2574977748c97481c7476f746c2746167456a744bf744147436a,
        0x742c0742177416e740c77402073f7973ed473e2f73d8b73ce873c4573ba373b0,
        0x273a62739c37392473887737ea7374e736b3736187357f734e67344e733b7733,
        0x217328c731f873164730d17303f72fae72f1e72e8e72e0072d7272ce572c5972,
        0xbcd72b4372ab972a30729a8729207289a728147278f7270a7268772604725827,
        0x25017248072400723817230372285722087218c72110720967201b71fa271f29,
        0x71eb171e3971dc371d4c71cd771c6271bee71b7a71b0771a9571a23719b27194,
        0x2718d271862717f47178671718716ab7163f715d371568714fd7149371429713,
        0xc071358712f07128871222711bb71155710f07108b7102770fc370f6070efd70,
        0xe9a70e3870dd770d7670d1670cb670c5670bf770b9970b3b70add70a8070a237,
        0x09c77096b7090f708b470859707ff707a57074c706f37069b70642705eb70593,
        0x7053c704e6704907043a703e47038f7033b702e7702937023f701ec701997014,
        0x7700f5700a370052700016ffb06ff606ff106fec06fe716fe226fdd36fd856fd,
        0x376fcea6fc9c6fc4f6fc036fbb66fb6a6fb1e6fad36fa886fa3d6f9f36f9a86f,
        0x95f6f9156f8cc6f8836f83a6f7f26f7a96f7626f71a6f6d36f68c6f6456f5ff6,
        0xf5b86f5736f52d6f4e86f4a26f45e6f4196f3d56f3916f34d6f3096f2c66f283,
        0x6f2406f1fe6f1bc6f17a6f1386f0f66f0b56f0746f0336eff36efb26ef726ef3,
        0x26eef36eeb36ee746ee356edf76edb86ed7a6ed3c6ecfe6ecc16ec836ec466ec,
        0x096ebcc6eb906eb546eb176eadc6eaa06ea646ea296e9ee6e9b36e9796e93e6e,
        0x9046e8ca6e8906e8576e81d6e7e46e7ab6e7726e7396e7016e6c96e6916e6596,
        0xe6216e5e96e5b26e57b6e5446e50d6e4d76e4a06e46a6e4346e3fe6e3c86e393,
        0x6e35d6e3286e2f36e2be6e28a6e2556e2216e1ed6e1b96e1856e1516e11e6e0e,
        0xa6e0b76e0846e0516e01f6dfec6dfba6df886df556df246def26dec06de8f6de,
        0x5e6de2c6ddfc6ddcb6dd9a6dd6a6dd396dd096dcd96dca96dc796dc4a6dc1a6d,
        0xbeb6dbbc6db8d6db5e6db2f6db006dad26daa46da756da476da1a6d9ec6d9be6,
        0xd9916d9636d9366d9096d8dc6d8af6d8836d8566d82a6d7fd6d7d16d7a56d779,
        0x6d74d6d7226d6f66d6cb6d6a06d6756d64a6d61f6d5f46d5c96d59f6d5746d54,
        0xa6d5206d4f66d4cc6d4a26d4796d44f6d4266d3fd6d3d36d3aa6d3826d3596d3,
        0x306d3076d2df6d2b76d28e6d2666d23e6d2166d1ef6d1c76d19f6d1786d1516d,
        0x12a6d1026d0db6d0b56d08e6d0676d0416d01a6cff46cfce6cfa76cf816cf5c6,
        0xcf366cf106ceeb6cec56cea06ce7a6ce556ce306ce0b6cde66cdc26cd9d6cd78,
        0x6cd546cd306cd0b6cce76ccc36cc9f6cc7b6cc586cc346cc106cbed6cbca6cba,
        0x66cb836cb606cb3d6cb1a6caf86cad56cab26ca906ca6d6ca4b6ca296ca076c9,
        0xe56c9c36c9a16c97f6c95e6c93c6c91b6c8f96c8d86c8b76c8966c8756c8546c,
        0x8336c8126c7f16c7d16c7b06c7906c7706c74f6c72f6c70f6c6ef6c6cf6c6b06,
        0xc6906c6706c6516c6316c6126c5f36c5d46c5b56c5966c5776c5586c5396c51a,
        0x6c4fc6c4dd6c4bf6c4a06c4826c4646c4466c4286c40a6c3ec6c3ce6c3b16c39,
        0x36c3756c3586c33b6c31d6c3006c2e36c2c66c2a96c28c6c26f6c2526c2366c2,
        0x196c1fd6c1e06c1c46c1a86c18b6c16f6c1536c1376c11b6c0ff6c0e46c0c86c,
        0x0ac6c0916c0756c05a6c03f6c0246c0086bfed6bfd26bfb76bf9c6bf826bf676,
        0xbf4c6bf326bf176befd6bee26bec86beae6be946be7a6be606be466be2c6be12,
        0x6bdf96bddf6bdc56bdac6bd926bd796bd606bd466bd2d6bd146bcfb6bce26bcc,
        0x96bcb16bc986bc7f6bc676bc4e6bc366bc1d6bc056bbed6bbd46bbbc6bba46bb,
        0x8c6bb746bb5c6bb456bb2d6bb156bafe6bae66bacf6bab76baa06ba896ba716b,
        0xa5a6ba436ba2c6ba156b9fe6b9e86b9d16b9ba6b9a46b98d6b9776b9606b94a6,
        0xb9336b91d6b9076b8f16b8db6b8c56b8af6b8996b8836b86e6b8586b8426b82d,
        0x6b8176b8026b7ed6b7d76b7c26b7ad6b7986b7836b76e6b7596b7446b72f6b71,
        0xa6b7066b6f16b6dd6b6c86b6b46b69f6b68b6b6776b6626b64e6b63a6b6266b6,
        0x126b5fe6b5eb6b5d76b5c36b5af6b59c6b5886b5756b5616b54e6b53b6b5286b,
        0x5146b5016b4ee6b4db6b4c86b4b56b4a26b4906b47d6b46a6b4586b4456b4336,
        0xb4206b40e6b3fc6b3e96b3d76b3c56b3b36b3a16b38f6b37d6b36b6b3596b348,
        0x6b3366b3246b3136b3016b2f06b2de6b2cd6b2bc6b2ab6b2996b2886b2776b26,
        0x66b2556b2446b2346b2236b2126b2016b1f16b1e06b1d06b1bf6b1af6b19f6b1,
        0x8e6b17e6b16e6b15e6b14e6b13e6b12e6b11e6b10e6b0fe6b0ef6b0df6b0cf6b,
        0x0c06b0b06b0a16b0916b0826b0736b0646b0546b0456b0366b0276b0186b0096,
        0xaffa6afec6afdd6afce6afc06afb16afa26af946af866af776af696af5b6af4c,
        0x6af3e6af306af226af146af066aef86aeeb6aedd6aecf6aec16aeb46aea66ae9,
        0x96ae8b6ae7e6ae716ae636ae566ae496ae3c6ae2f6ae226ae156ae086adfb6ad,
        0xee6ade16add56adc86adbb6adaf6ada26ad966ad896ad7d6ad716ad656ad586a,
        0xd4c6ad406ad346ad286ad1c6ad106ad056acf96aced6ace26acd66acca6acbf6,
        0xacb46aca86ac9d6ac926ac866ac7b6ac706ac656ac5a6ac4f6ac446ac396ac2e,
        0x6ac246ac196ac0e6ac046abf96abef6abe46abda6abd06abc56abbb6abb16aba,
        0x76ab9d6ab936ab896ab7f6ab756ab6b6ab616ab586ab4e6ab446ab3b6ab316ab,
        0x286ab1f6ab156ab0c6ab036aafa6aaf16aae86aade6aad66aacd6aac46aabb6a,
        0xab26aaaa6aaa16aa986aa906aa876aa7f6aa776aa6e6aa666aa5e6aa566aa4d6,
        0xaa456aa3d6aa356aa2e6aa266aa1e6aa166aa0f6aa076a9ff6a9f86a9f06a9e9,
        0x6a9e26a9da6a9d36a9cc6a9c56a9be6a9b76a9b06a9a96a9a26a99b6a9946a98,
        0xe6a9876a9806a97a6a9736a96d6a9666a9606a95a6a9546a94d6a9476a9416a9,
        0x3b6a9356a92f6a9296a9246a91e6a9186a9136a90d6a9086a9026a8fd6a8f76a,
        0x8f26a8ed6a8e86a8e36a8dd6a8d86a8d36a8cf6a8ca6a8c56a8c06a8bc6a8b76,
        0xa8b26a8ae6a8a96a8a56a8a16a89c6a8986a8946a8906a88c6a8886a8846a880,
        0x6a87c6a8786a8746a8716a86d6a86a6a8666a8636a85f6a85c6a8596a8566a85,
        0x26a84f6a84c6a8496a8466a8436a8416a83e6a83b6a8396a8366a8346a8316a8,
        0x2f6a82c6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763fe763f7763e9763d3763b6763937636876337762ff762c17627c76231761e,
        0x17618a7612d760cc7606475ff875f8775f1275e9875e1a75d9875d1175c8875b,
        0xfb75b6b75ad875a42759a97590e75871757d2757317568e755e9755437549c75,
        0x3f37534a7529f751f3751477509b74fee74f4074e9274de474d3674c8774bd87,
        0x4b2a74a7c749ce7492074872747c5747187466b745bf7451474469743be74314,
        0x7426b741c27411a7407373fcc73f2673e8173ddd73d3973c9673bf473b5373ab,
        0x273a1273973738d5738387379c7370073665735cb735327349a734037336c732,
        0xd673241731ad7311a7308872ff672f6672ed672e4772db872d2b72c9e72c1372,
        0xb8872afe72a74729ec72964728dd72857727d17274c726c872645725c3725417,
        0x24c072440723c172342722c472246721ca7214e720d37205871fde71f6571eed,
        0x71e7571dfe71d8771d1271c9c71c2871bb471b4171ace71a5c719eb7197a7190,
        0xa7189a7182b717bd7174f716e271675716097159d71532714c87145e713f5713,
        0x8c71324712bc71255711ee7118871122710bd7105970ff570f9170f2e70ecb70,
        0xe6970e0870da770d4670ce670c8670c2770bc870b6970b0c70aae70a51709f57,
        0x09987093d708e1708877082c707d2707797071f706c77066e70616705bf70568,
        0x70511704bb704657040f703ba7036570311702bd7026970216701c3701707011,
        0xe700cc7007a700296ffd86ff886ff386fee86fe986fe496fdfb6fdac6fd5e6fd,
        0x106fcc36fc766fc296fbdc6fb906fb446faf96faad6fa626fa186f9ce6f9836f,
        0x93a6f8f06f8a76f85e6f8166f7cd6f7856f73e6f6f66f6af6f6686f6226f5db6,
        0xf5956f5506f50a6f4c56f4806f43b6f3f76f3b36f36f6f32b6f2e86f2a56f262,
        0x6f21f6f1dd6f19b6f1596f1176f0d66f0956f0546f0136efd26ef926ef526ef1,
        0x36eed36ee946ee556ee166edd76ed996ed5b6ed1d6ecdf6eca26ec656ec276eb,
        0xeb6ebae6eb726eb356eaf96eabe6ea826ea476ea0c6e9d16e9966e95b6e9216e,
        0x8e76e8ad6e8736e83a6e8016e7c76e78e6e7566e71d6e6e56e6ad6e6756e63d6,
        0xe6056e5ce6e5976e55f6e5296e4f26e4bb6e4856e44f6e4196e3e36e3ad6e378,
        0x6e3436e30e6e2d96e2a46e26f6e23b6e2076e1d36e19f6e16b6e1376e1046e0d,
        0x16e09e6e06b6e0386e0056dfd36dfa16df6e6df3d6df0b6ded96dea86de766de,
        0x456de146dde36ddb26dd826dd516dd216dcf16dcc16dc916dc616dc326dc036d,
        0xbd36dba46db756db466db186dae96dabb6da8d6da5e6da306da036d9d56d9a76,
        0xd97a6d94d6d91f6d8f26d8c66d8996d86c6d8406d8136d7e76d7bb6d78f6d763,
        0x6d7386d70c6d6e16d6b56d68a6d65f6d6346d6096d5df6d5b46d58a6d55f6d53,
        0x56d50b6d4e16d4b76d48e6d4646d43b6d4116d3e86d3bf6d3966d36d6d3446d3,
        0x1c6d2f36d2cb6d2a36d27a6d2526d22a6d2036d1db6d1b36d18c6d1646d13d6d,
        0x1166d0ef6d0c86d0a16d07a6d0546d02d6d0076cfe16cfbb6cf946cf6f6cf496,
        0xcf236cefd6ced86ceb26ce8d6ce686ce436ce1e6cdf96cdd46cdaf6cd8b6cd66,
        0x6cd426cd1d6ccf96ccd56ccb16cc8d6cc696cc466cc226cbff6cbdb6cbb86cb9,
        0x56cb726cb4f6cb2c6cb096cae66cac46caa16ca7f6ca5c6ca3a6ca186c9f66c9,
        0xd46c9b26c9906c96e6c94d6c92b6c90a6c8e96c8c76c8a66c8856c8646c8436c,
        0x8226c8026c7e16c7c16c7a06c7806c7606c73f6c71f6c6ff6c6df6c6c06c6a06,
        0xc6806c6616c6416c6226c6026c5e36c5c46c5a56c5866c5676c5486c52a6c50b,
        0x6c4ec6c4ce6c4b06c4916c4736c4556c4376c4196c3fb6c3dd6c3bf6c3a26c38,
        0x46c3676c3496c32c6c30f6c2f16c2d46c2b76c29a6c27e6c2616c2446c2276c2,
        0x0b6c1ee6c1d26c1b66c1996c17d6c1616c1456c1296c10d6c0f26c0d66c0ba6c,
        0x09f6c0836c0686c04c6c0316c0166bffb6bfe06bfc56bfaa6bf8f6bf746bf5a6,
        0xbf3f6bf246bf0a6bef06bed56bebb6bea16be876be6d6be536be396be1f6be05,
        0x6bdec6bdd26bdb96bd9f6bd866bd6c6bd536bd3a6bd216bd086bcef6bcd66bcb,
        0xd6bca46bc8c6bc736bc5a6bc426bc296bc116bbf96bbe06bbc86bbb06bb986bb,
        0x806bb686bb516bb396bb216bb096baf26bada6bac36baac6ba946ba7d6ba666b,
        0xa4f6ba386ba216ba0a6b9f36b9dc6b9c66b9af6b9986b9826b96b6b9556b93f6,
        0xb9286b9126b8fc6b8e66b8d06b8ba6b8a46b88e6b8786b8636b84d6b8386b822,
        0x6b80d6b7f76b7e26b7cd6b7b76b7a26b78d6b7786b7636b74e6b73a6b7256b71,
        0x06b6fb6b6e76b6d26b6be6b6a96b6956b6816b66d6b6586b6446b6306b61c6b6,
        0x086b5f46b5e16b5cd6b5b96b5a66b5926b57f6b56b6b5586b5446b5316b51e6b,
        0x50b6b4f86b4e56b4d26b4bf6b4ac6b4996b4866b4746b4616b44e6b43c6b4296,
        0xb4176b4056b3f26b3e06b3ce6b3bc6b3aa6b3986b3866b3746b3626b3516b33f,
        0x6b32d6b31c6b30a6b2f96b2e76b2d66b2c46b2b36b2a26b2916b2806b26f6b25,
        0xe6b24d6b23c6b22b6b21a6b20a6b1f96b1e96b1d86b1c86b1b76b1a76b1966b1,
        0x866b1766b1666b1566b1466b1366b1266b1166b1066b0f66b0e76b0d76b0c86b,
        0x0b86b0a96b0996b08a6b07a6b06b6b05c6b04d6b03e6b02f6b0206b0116b0026,
        0xaff36afe46afd66afc76afb86afaa6af9b6af8d6af7e6af706af626af546af45,
        0x6af376af296af1b6af0d6aeff6aef16aee46aed66aec86aebb6aead6ae9f6ae9,
        0x26ae856ae776ae6a6ae5d6ae4f6ae426ae356ae286ae1b6ae0e6ae016adf46ad,
        0xe86addb6adce6adc26adb56ada86ad9c6ad906ad836ad776ad6b6ad5e6ad526a,
        0xd466ad3a6ad2e6ad226ad166ad0b6acff6acf36ace76acdc6acd06acc56acb96,
        0xacae6aca26ac976ac8c6ac816ac766ac6a6ac5f6ac546ac4a6ac3f6ac346ac29,
        0x6ac1e6ac146ac096abfe6abf46abe96abdf6abd56abca6abc06abb66abac6aba,
        0x26ab986ab8e6ab846ab7a6ab706ab666ab5d6ab536ab496ab406ab366ab2d6ab,
        0x236ab1a6ab116ab076aafe6aaf56aaec6aae36aada6aad16aac86aabf6aab76a,
        0xaae6aaa56aa9d6aa946aa8c6aa836aa7b6aa726aa6a6aa626aa5a6aa526aa496,
        0xaa416aa396aa326aa2a6aa226aa1a6aa126aa0b6aa036a9fc6a9f46a9ed6a9e5,
        0x6a9de6a9d76a9cf6a9c86a9c16a9ba6a9b36a9ac6a9a56a99e6a9986a9916a98,
        0xa6a9846a97d6a9766a9706a96a6a9636a95d6a9576a9506a94a6a9446a93e6a9,
        0x386a9326a92c6a9276a9216a91b6a9156a9106a90a6a9056a8ff6a8fa6a8f56a,
        0x8ef6a8ea6a8e56a8e06a8db6a8d66a8d16a8cc6a8c76a8c36a8be6a8b96a8b56,
        0xa8b06a8ac6a8a76a8a36a89e6a89a6a8966a8926a88e6a88a6a8866a8826a87e,
        0x6a87a6a8766a8736a86f6a86b6a8686a8646a8616a85e6a85a6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a83f6a83d6a83a6a8376a8356a8326a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 185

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
        checkHeight grid (reachTick 138 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 185 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 185 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 185 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 185 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 185 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 185 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P185
