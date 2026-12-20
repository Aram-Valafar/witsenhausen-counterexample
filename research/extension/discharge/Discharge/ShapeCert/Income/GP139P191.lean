import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bf977be577bc477b9677b5b77b1477ac077a61779f677981779017787,
        0x7777e477748776a3775f7775447748a773c97730377238771687709476fbc76e,
        0xe076e0276d2176c3e76b5876a71769887689f767b5766ca765de764f37640776,
        0x31b76230761457605b75f7175e8975da175cba75bd475af075a0c7592a758487,
        0x57697568a755ae754d2753f87532075249751737509f74fcd74efc74e2d74d5f,
        0x74c9374bc874aff74a3874972748ad747ea7472974669745ab744ee744327437,
        0x9742c074209741537409f73fed73f3b73e8b73ddd73d2f73c8473bd973b3073a,
        0x88739e17393c73898737f573753736b27361373575734d87343c733a27330873,
        0x270731d973143730ad7301972f8672ef572e6472dd472d4572cb772c2a72b9e7,
        0x2b1372a8972a0072978728f17286a727e572760726dc7265a725d872556724d6,
        0x72457723d87235a722dd72261721e57216b720f17207771fff71f8771f1071e9,
        0xa71e2471db071d3b71cc871c5571be371b7271b0171a9171a21719b271944718,
        0xd77186a717fd7179271727716bc71652715e97158071518714b071449713e371,
        0x37d71317712b37124e711ea7118771124710c27106070fff70f9f70f3e70edf7,
        0x0e7f70e2170dc270d6570d0770caa70c4e70bf270b9770b3b70ae170a8770a2d,
        0x709d47097b70922708ca708737081c707c57076f70719706c37066e70619705c,
        0x5705717051d704ca7047770425703d37038170330702df7028e7023e701ee701,
        0x9e7014f70100700b270064700166ffc86ff7b6ff2e6fee26fe956fe4a6fdfe6f,
        0xdb36fd686fd1d6fcd36fc896fc3f6fbf66fbad6fb646fb1c6fad46fa8c6fa446,
        0xf9fd6f9b66f96f6f9296f8e36f89d6f8576f8126f7cd6f7886f7446f6ff6f6bc,
        0x6f6786f6346f5f16f5ae6f56c6f5296f4e76f4a56f4646f4226f3e16f3a06f36,
        0x06f31f6f2df6f29f6f25f6f2206f1e16f1a26f1636f1256f0e66f0a86f06a6f0,
        0x2d6efef6efb26ef756ef396eefc6eec06ee846ee486ee0c6edd16ed966ed5b6e,
        0xd206ece56ecab6ec716ec376ebfd6ebc36eb8a6eb516eb186eadf6eaa76ea6e6,
        0xea366e9fe6e9c66e98f6e9576e9206e8e96e8b26e87b6e8456e80f6e7d86e7a2,
        0x6e76d6e7376e7026e6cc6e6976e6626e62e6e5f96e5c56e5916e55d6e5296e4f,
        0x56e4c26e48e6e45b6e4286e3f56e3c36e3906e35e6e32b6e2f96e2c86e2966e2,
        0x646e2336e2026e1d16e1a06e16f6e13e6e10e6e0dd6e0ad6e07d6e04d6e01e6d,
        0xfee6dfbf6df8f6df606df316df026ded46dea56de776de486de1a6ddec6ddbf6,
        0xdd916dd636dd366dd096dcdb6dcae6dc826dc556dc286dbfc6dbcf6dba36db77,
        0x6db4b6db1f6daf46dac86da9d6da716da466da1b6d9f06d9c66d99b6d9706d94,
        0x66d91c6d8f26d8c86d89e6d8746d84a6d8216d7f76d7ce6d7a56d77c6d7536d7,
        0x2a6d7016d6d96d6b06d6886d6606d6386d6106d5e86d5c06d5986d5716d5496d,
        0x5226d4fb6d4d46d4ad6d4866d45f6d4396d4126d3ec6d3c56d39f6d3796d3536,
        0xd32d6d3076d2e26d2bc6d2976d2716d24c6d2276d2026d1dd6d1b86d1936d16f,
        0x6d14a6d1266d1026d0dd6d0b96d0956d0716d04e6d02a6d0066cfe36cfbf6cf9,
        0xc6cf796cf566cf336cf106ceed6ceca6cea86ce856ce636ce406ce1e6cdfc6cd,
        0xda6cdb86cd966cd746cd526cd316cd0f6ccee6cccd6ccab6cc8a6cc696cc486c,
        0xc276cc076cbe66cbc56cba56cb846cb646cb446cb246cb046cae46cac46caa46,
        0xca846ca656ca456ca266ca066c9e76c9c86c9a96c98a6c96b6c94c6c92d6c90e,
        0x6c8f06c8d16c8b36c8956c8766c8586c83a6c81c6c7fe6c7e06c7c26c7a56c78,
        0x76c7696c74c6c72f6c7116c6f46c6d76c6ba6c69d6c6806c6636c6466c62a6c6,
        0x0d6c5f16c5d46c5b86c59c6c57f6c5636c5476c52b6c50f6c4f46c4d86c4bc6c,
        0x4a16c4856c46a6c44e6c4336c4186c3fd6c3e26c3c76c3ac6c3916c3766c35b6,
        0xc3416c3266c30c6c2f16c2d76c2bd6c2a26c2886c26e6c2546c23a6c2216c207,
        0x6c1ed6c1d36c1ba6c1a06c1876c16e6c1546c13b6c1226c1096c0f06c0d76c0b,
        0xe6c0a56c08d6c0746c05b6c0436c02b6c0126bffa6bfe26bfc96bfb16bf996bf,
        0x816bf696bf526bf3a6bf226bf0a6bef36bedb6bec46bead6be956be7e6be676b,
        0xe506be396be226be0b6bdf46bddd6bdc76bdb06bd996bd836bd6c6bd566bd406,
        0xbd296bd136bcfd6bce76bcd16bcbb6bca56bc8f6bc796bc646bc4e6bc396bc23,
        0x6bc0e6bbf86bbe36bbce6bbb86bba36bb8e6bb796bb646bb4f6bb3b6bb266bb1,
        0x16bafc6bae86bad36babf6baaa6ba966ba826ba6e6ba596ba456ba316ba1d6ba,
        0x096b9f66b9e26b9ce6b9ba6b9a76b9936b9806b96c6b9596b9456b9326b91f6b,
        0x90c6b8f96b8e66b8d36b8c06b8ad6b89a6b8876b8756b8626b8506b83d6b82b6,
        0xb8186b8066b7f46b7e16b7cf6b7bd6b7ab6b7996b7876b7756b7646b7526b740,
        0x6b72e6b71d6b70b6b6fa6b6e86b6d76b6c66b6b56b6a36b6926b6816b6706b65,
        0xf6b64e6b63d6b62d6b61c6b60b6b5fb6b5ea6b5d96b5c96b5b96b5a86b5986b5,
        0x886b5786b5676b5576b5476b5376b5276b5186b5086b4f86b4e86b4d96b4c96b,
        0x4ba6b4aa6b49b6b48b6b47c6b46d6b45e6b44e6b43f6b4306b4216b4126b4046,
        0xb3f56b3e66b3d76b3c96b3ba6b3ab6b39d6b38f6b3806b3726b3646b3556b347,
        0x6b3396b32b6b31d6b30f6b3016b2f36b2e66b2d86b2ca6b2bc6b2af6b2a16b29,
        0x46b2866b2796b26c6b25f6b2516b2446b2376b22a6b21d6b2106b2036b1f66b1,
        0xea6b1dd6b1d06b1c46b1b76b1ab6b19e6b1926b1856b1796b16d6b1616b1546b,
        0x1486b13c6b1306b1246b1196b10d6b1016b0f56b0ea6b0de6b0d26b0c76b0bb6,
        0xb0b06b0a56b0996b08e6b0836b0786b06d6b0626b0576b04c6b0416b0366b02b,
        0x6b0216b0166b00b6b0016aff66afec6afe16afd76afcd6afc26afb86afae6afa,
        0x46af9a6af906af866af7c6af726af696af5f6af556af4c6af426af386af2f6af,
        0x266af1c6af136af0a6af016aef76aeee6aee56aedc6aed36aeca6aec26aeb96a,
        0xeb06aea76ae9f6ae966ae8e6ae856ae7d6ae756ae6c6ae646ae5c6ae546ae4c6,
        0xae446ae3c6ae346ae2c6ae246ae1c6ae156ae0d6ae056adfe6adf66adef6ade7,
        0x6ade06add96add26adca6adc36adbc6adb56adae6ada76ada16ad9a6ad936ad8,
        0xc6ad866ad7f6ad796ad726ad6c6ad656ad5f6ad596ad526ad4c6ad466ad406ad,
        0x3a6ad346ad2e6ad296ad236ad1d6ad176ad126ad0c6ad076ad016acfc6acf76a,
        0xcf16acec6ace76ace26acdd6acd86acd36acce6acc96acc46acc06acbb6acb66,
        0xacb26acad6aca96aca46aca06ac9c6ac986ac936ac8f6ac8b6ac876ac836ac7f,
        0x6ac7c6ac786ac746ac706ac6d6ac696ac666ac626ac5f6ac5c6ac586ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac406ac3e6ac3b6ac386ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac236ac216ac1f6ac1e6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfd77bef77bd577bad77b7877b3777aea77a9077a2b779bb77940778bc7782,
        0xd77796776f57764d7759d774e677429773667729d771d0770fe7702776f4e76e,
        0x7176d9176caf76bca76ae4769fc76913768297673e76653765687647c7639076,
        0x2a5761ba760d075fe675efd75e1475d2d75c4675b6175a7d7599a758b8757d87,
        0x56f97561b7553f754657538b752b3751dd751097503574f6474e9474dc574cf8,
        0x74c2d74b6374a9b749d47490f7484b74789746c8746097454c74490743d57431,
        0xc74264741ae740f97404673f9473ee373e3473d8673cd973c2e73b8473adb73a,
        0x347398e738e973846737a37370273662735c4735267348a733ef73355732bc73,
        0x2247318d730f87306372fd072f3d72eac72e1b72d8c72cfe72c7072be472b587,
        0x2ace72a44729bc72934728ad72827727a27271e7269b72618725977251672496,
        0x72417723997231b7229f72223721a87212d720b47203b71fc371f4c71ed571e5,
        0xf71dea71d7571d0271c8e71c1c71baa71b3971ac971a59719ea7197b7190d718,
        0xa071833717c77175c716f1716877161d715b47154c714e47147d71416713b071,
        0x34a712e5712807121c711b971156710f3710917103070fcf70f6e70f0e70eaf7,
        0x0e5070df170d9370d3670cd970c7c70c2070bc470b6970b0e70ab470a5a70a00,
        0x709a77094f708f67089f70847707f07079a70743706ee7069870643705ef7059,
        0xb70547704f4704a07044e703fc703aa7035870307702b67026670216701c6701,
        0x7770128700d97008b7003c6ffef6ffa26ff556ff086febb6fe6f6fe246fdd86f,
        0xd8d6fd436fcf86fcae6fc646fc1b6fbd26fb896fb406faf86fab06fa686fa216,
        0xf9d96f9936f94c6f9066f8c06f87a6f8356f7ef6f7ab6f7666f7226f6dd6f69a,
        0x6f6566f6136f5d06f58d6f54a6f5086f4c66f4846f4436f4026f3c16f3806f33,
        0xf6f2ff6f2bf6f27f6f2406f2006f1c16f1826f1446f1056f0c76f0896f04c6f0,
        0x0e6efd16ef946ef576ef1a6eede6eea26ee666ee2a6edef6edb36ed786ed3d6e,
        0xd036ecc86ec8e6ec546ec1a6ebe06eba76eb6d6eb346eafc6eac36ea8a6ea526,
        0xea1a6e9e26e9aa6e9736e93c6e9046e8cd6e8976e8606e82a6e7f36e7bd6e788,
        0x6e7526e71c6e6e76e6b26e67d6e6486e6136e5df6e5ab6e5776e5436e50f6e4d,
        0xb6e4a86e4756e4426e40f6e3dc6e3a96e3776e3456e3126e2e06e2af6e27d6e2,
        0x4c6e21a6e1e96e1b86e1876e1566e1266e0f66e0c56e0956e0656e0356e0066d,
        0xfd66dfa76df786df496df1a6deeb6debc6de8e6de606de316de036ddd56dda86,
        0xdd7a6dd4d6dd1f6dcf26dcc56dc986dc6b6dc3e6dc126dbe56dbb96db8d6db61,
        0x6db356db096dade6dab26da876da5c6da316da066d9db6d9b06d9866d95b6d93,
        0x16d9076d8dd6d8b36d8896d85f6d8356d80c6d7e36d7b96d7906d7676d73e6d7,
        0x166d6ed6d6c46d69c6d6746d64c6d6246d5fc6d5d46d5ac6d5856d55d6d5366d,
        0x50e6d4e76d4c06d4996d4736d44c6d4256d3ff6d3d86d3b26d38c6d3666d3406,
        0xd31a6d2f46d2cf6d2a96d2846d25f6d2396d2146d1ef6d1cb6d1a66d1816d15d,
        0x6d1386d1146d0ef6d0cb6d0a76d0836d05f6d03c6d0186cff46cfd16cfae6cf8,
        0xa6cf676cf446cf216cefe6cedc6ceb96ce966ce746ce516ce2f6ce0d6cdeb6cd,
        0xc96cda76cd856cd636cd426cd206ccff6ccdd6ccbc6cc9b6cc7a6cc596cc386c,
        0xc176cbf66cbd66cbb56cb956cb746cb546cb346cb146caf46cad46cab46ca946,
        0xca756ca556ca356ca166c9f76c9d76c9b86c9996c97a6c95b6c93d6c91e6c8ff,
        0x6c8e16c8c26c8a46c8856c8676c8496c82b6c80d6c7ef6c7d16c7b36c7966c77,
        0x86c75b6c73d6c7206c7036c6e66c6c86c6ab6c68e6c6726c6556c6386c61c6c5,
        0xff6c5e26c5c66c5aa6c58e6c5716c5556c5396c51d6c5016c4e66c4ca6c4ae6c,
        0x4936c4776c45c6c4416c4256c40a6c3ef6c3d46c3b96c39e6c3836c3696c34e6,
        0xc3336c3196c2fe6c2e46c2ca6c2af6c2956c27b6c2616c2476c22d6c2146c1fa,
        0x6c1e06c1c76c1ad6c1946c17a6c1616c1486c12f6c1166c0fc6c0e46c0cb6c0b,
        0x26c0996c0806c0686c04f6c0376c01e6c0066bfee6bfd66bfbd6bfa56bf8d6bf,
        0x756bf5e6bf466bf2e6bf166beff6bee76bed06beb86bea16be8a6be726be5b6b,
        0xe446be2d6be166bdff6bde96bdd26bdbb6bda56bd8e6bd786bd616bd4b6bd346,
        0xbd1e6bd086bcf26bcdc6bcc66bcb06bc9a6bc846bc6f6bc596bc436bc2e6bc18,
        0x6bc036bbee6bbd86bbc36bbae6bb996bb846bb6f6bb5a6bb456bb306bb1b6bb0,
        0x76baf26bade6bac96bab56baa06ba8c6ba786ba636ba4f6ba3b6ba276ba136b9,
        0xff6b9ec6b9d86b9c46b9b06b99d6b9896b9766b9626b94f6b93c6b9296b9156b,
        0x9026b8ef6b8dc6b8c96b8b66b8a46b8916b87e6b86b6b8596b8466b8346b8216,
        0xb80f6b7fd6b7eb6b7d86b7c66b7b46b7a26b7906b77e6b76c6b75b6b7496b737,
        0x6b7266b7146b7036b6f16b6e06b6ce6b6bd6b6ac6b69b6b68a6b6796b6686b65,
        0x76b6466b6356b6246b6136b6036b5f26b5e26b5d16b5c16b5b06b5a06b5906b5,
        0x806b56f6b55f6b54f6b53f6b52f6b51f6b5106b5006b4f06b4e16b4d16b4c16b,
        0x4b26b4a26b4936b4846b4746b4656b4566b4476b4386b4296b41a6b40b6b3fc6,
        0xb3ed6b3df6b3d06b3c16b3b36b3a46b3966b3876b3796b36b6b35c6b34e6b340,
        0x6b3326b3246b3166b3086b2fa6b2ec6b2df6b2d16b2c36b2b66b2a86b29b6b28,
        0xd6b2806b2726b2656b2586b24b6b23e6b2316b2246b2176b20a6b1fd6b1f06b1,
        0xe36b1d76b1ca6b1bd6b1b16b1a46b1986b18b6b17f6b1736b1676b15a6b14e6b,
        0x1426b1366b12a6b11e6b1136b1076b0fb6b0ef6b0e46b0d86b0cd6b0c16b0b66,
        0xb0aa6b09f6b0946b0886b07d6b0726b0676b05c6b0516b0466b03b6b0316b026,
        0x6b01b6b0116b0066affb6aff16afe66afdc6afd26afc86afbd6afb36afa96af9,
        0xf6af956af8b6af816af776af6d6af646af5a6af506af476af3d6af346af2a6af,
        0x216af186af0e6af056aefc6aef36aeea6aee16aed86aecf6aec66aebd6aeb56a,
        0xeac6aea36ae9b6ae926ae8a6ae816ae796ae706ae686ae606ae586ae506ae486,
        0xae406ae386ae306ae286ae206ae186ae116ae096ae026adfa6adf36adeb6ade4,
        0x6addc6add56adce6adc76adc06adb96adb26adab6ada46ad9d6ad966ad906ad8,
        0x96ad826ad7c6ad756ad6f6ad686ad626ad5c6ad566ad4f6ad496ad436ad3d6ad,
        0x376ad316ad2b6ad266ad206ad1a6ad156ad0f6ad0a6ad046acff6acf96acf46a,
        0xcef6acea6ace46acdf6acda6acd56acd06accc6acc76acc26acbd6acb96acb46,
        0xacb06acab6aca76aca26ac9e6ac9a6ac956ac916ac8d6ac896ac856ac816ac7e,
        0x6ac7a6ac766ac726ac6f6ac6b6ac686ac646ac616ac5d6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac226ac206ac1e6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 191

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
        checkHeight grid (reachTick 139 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 191 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 191 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 191 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 191 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 191 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 191 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P191
