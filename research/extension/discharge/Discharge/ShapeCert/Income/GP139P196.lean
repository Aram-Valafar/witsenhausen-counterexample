import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ff478fcf78f9278f3e78ed378e5478dbe78d1678c5c78b9078ab4789c,
        0xb788d5787d2786c5785af784917836d782437811377fe077eaa77d7177c3577a,
        0xf9779bd7787f7774377606774cb77391772597712276fee76eba76d8a76c5d76,
        0xb3176a08768e2767be7669e76580764657634d76237761257601575f0975dfe7,
        0x5cf775bf375af2759f2758f6757fd75706756127552175432753457525b75174,
        0x7508f74fac74ecc74dee74d1274c3974b6174a8c749b9748e97481a7474d7468,
        0x2745b9744f37442e7436b742a9741ea7412c7407073fb673efe73e4773d9273c,
        0xdf73c2d73b7d73ace73a2173975738cb738227377a736d5736307358d734eb73,
        0x44a733ab7330d73271731d57313b730a27300a72f7472ede72e4a72db772d257,
        0x2c9472c0472b7572ae772a5b729cf72944728ba72832727aa727237269d72618,
        0x72594725117248f7240e7238d7230e7228f7221172194721187209d7202271fa,
        0x871f2f71eb771e3f71dc971d5371cdd71c6971bf571b8271b1071a9e71a2d719,
        0xbd7194d718de7186f718027179571728716bc71651715e77157d71513714ab71,
        0x442713db713747130d712a771242711dd7117971115710b27105070fee70f8c7,
        0x0f2b70eca70e6a70e0b70dac70d4d70cef70c9270c3570bd870b7c70b2070ac5,
        0x70a6a70a10709b67095c70903708ab70853707fb707a47074d706f6706a07064,
        0xb705f5705a17054c704f8704a570451703fe703ac7035a70308702b770266702,
        0x15701c57017570125700d670087700396ffeb6ff9d6ff506ff026feb66fe696f,
        0xe1d6fdd16fd866fd3b6fcf06fca56fc5b6fc116fbc86fb7e6fb356faed6faa46,
        0xfa5c6fa146f9cd6f9866f93f6f8f86f8b26f86c6f8266f7e16f79c6f7576f712,
        0x6f6ce6f68a6f6466f6026f5bf6f57c6f5396f4f76f4b46f4726f4316f3ef6f3a,
        0xe6f36d6f32c6f2ec6f2ab6f26b6f22c6f1ec6f1ad6f16e6f12f6f0f06f0b26f0,
        0x746f0366eff86efbb6ef7e6ef416ef046eec76ee8b6ee4f6ee136edd76ed9c6e,
        0xd616ed266eceb6ecb06ec766ec3b6ec016ebc86eb8e6eb556eb1b6eae36eaaa6,
        0xea716ea396ea016e9c86e9916e9596e9226e8ea6e8b36e87c6e8466e80f6e7d9,
        0x6e7a36e76d6e7376e7016e6cc6e6976e6626e62d6e5f86e5c46e58f6e55b6e52,
        0x76e4f36e4c06e48c6e4596e4266e3f36e3c06e38d6e35b6e3286e2f66e2c46e2,
        0x926e2616e22f6e1fe6e1cc6e19b6e16a6e13a6e1096e0d96e0a86e0786e0486e,
        0x0186dfe96dfb96df8a6df5a6df2b6defc6dece6de9f6de706de426de146dde66,
        0xddb86dd8a6dd5c6dd2f6dd016dcd46dca76dc7a6dc4d6dc216dbf46dbc86db9b,
        0x6db6f6db436db176daec6dac06da946da696da3e6da136d9e86d9bd6d9926d96,
        0x86d93d6d9136d8e86d8be6d8946d86b6d8416d8176d7ee6d7c46d79b6d7726d7,
        0x496d7206d6f76d6cf6d6a66d67e6d6566d62d6d6056d5dd6d5b66d58e6d5666d,
        0x53f6d5176d4f06d4c96d4a26d47b6d4546d42e6d4076d3e16d3ba6d3946d36e6,
        0xd3486d3226d2fc6d2d66d2b16d28b6d2666d2416d21b6d1f66d1d16d1ac6d188,
        0x6d1636d13e6d11a6d0f66d0d16d0ad6d0896d0656d0416d01e6cffa6cfd76cfb,
        0x36cf906cf6d6cf496cf266cf036cee16cebe6ce9b6ce796ce566ce346ce116cd,
        0xef6cdcd6cdab6cd896cd676cd466cd246cd036cce16ccc06cc9f6cc7d6cc5c6c,
        0xc3b6cc1a6cbfa6cbd96cbb86cb986cb776cb576cb376cb176caf76cad76cab76,
        0xca976ca776ca576ca386ca186c9f96c9da6c9bb6c99b6c97c6c95d6c93f6c920,
        0x6c9016c8e26c8c46c8a56c8876c8696c84b6c82c6c80e6c7f06c7d36c7b56c79,
        0x76c7796c75c6c73e6c7216c7046c6e76c6c96c6ac6c68f6c6726c6566c6396c6,
        0x1c6c6006c5e36c5c76c5aa6c58e6c5726c5566c53a6c51e6c5026c4e66c4ca6c,
        0x4ae6c4936c4776c45c6c4406c4256c40a6c3ef6c3d46c3b96c39e6c3836c3686,
        0xc34e6c3336c3186c2fe6c2e36c2c96c2af6c2956c27b6c2606c2466c22d6c213,
        0x6c1f96c1df6c1c66c1ac6c1936c1796c1606c1476c12d6c1146c0fb6c0e26c0c,
        0x96c0b06c0986c07f6c0666c04e6c0356c01d6c0046bfec6bfd46bfbc6bfa46bf,
        0x8c6bf746bf5c6bf446bf2c6bf146befd6bee56bece6beb66be9f6be886be706b,
        0xe596be426be2b6be146bdfd6bde66bdd06bdb96bda26bd8c6bd756bd5f6bd486,
        0xbd326bd1c6bd066bcf06bcd96bcc36bcae6bc986bc826bc6c6bc566bc416bc2b,
        0x6bc166bc006bbeb6bbd66bbc06bbab6bb966bb816bb6c6bb576bb426bb2d6bb1,
        0x96bb046baef6badb6bac66bab26ba9d6ba896ba756ba616ba4c6ba386ba246ba,
        0x106b9fc6b9e96b9d56b9c16b9ad6b99a6b9866b9736b95f6b94c6b9396b9256b,
        0x9126b8ff6b8ec6b8d96b8c66b8b36b8a06b88e6b87b6b8686b8566b8436b8316,
        0xb81e6b80c6b7f96b7e76b7d56b7c36b7b16b79f6b78d6b77b6b7696b7576b745,
        0x6b7346b7226b7116b6ff6b6ee6b6dc6b6cb6b6ba6b6a86b6976b6866b6756b66,
        0x46b6536b6426b6316b6216b6106b5ff6b5ef6b5de6b5ce6b5bd6b5ad6b59c6b5,
        0x8c6b57c6b56c6b55c6b54c6b53c6b52c6b51c6b50c6b4fc6b4ec6b4dd6b4cd6b,
        0x4be6b4ae6b49f6b48f6b4806b4716b4616b4526b4436b4346b4256b4166b4076,
        0xb3f86b3ea6b3db6b3cc6b3be6b3af6b3a06b3926b3846b3756b3676b3596b34b,
        0x6b33c6b32e6b3206b3126b3046b2f66b2e96b2db6b2cd6b2c06b2b26b2a46b29,
        0x76b2896b27c6b26f6b2616b2546b2476b23a6b22d6b2206b2136b2066b1f96b1,
        0xec6b1e06b1d36b1c66b1ba6b1ad6b1a16b1946b1886b17b6b16f6b1636b1576b,
        0x14b6b13f6b1336b1276b11b6b10f6b1036b0f76b0ec6b0e06b0d46b0c96b0bd6,
        0xb0b26b0a76b09b6b0906b0856b07a6b06f6b0646b0596b04e6b0436b0386b02d,
        0x6b0226b0186b00d6b0026aff86afed6afe36afd96afce6afc46afba6afb06afa,
        0x66af9c6af926af886af7e6af746af6a6af606af576af4d6af436af3a6af306af,
        0x276af1e6af146af0b6af026aef96aef06aee76aede6aed56aecc6aec36aeba6a,
        0xeb16aea96aea06ae976ae8f6ae866ae7e6ae766ae6d6ae656ae5d6ae556ae4d6,
        0xae456ae3d6ae356ae2d6ae256ae1d6ae156ae0e6ae066adff6adf76adf06ade8,
        0x6ade16adda6add26adcb6adc46adbd6adb66adaf6ada86ada16ad9a6ad946ad8,
        0xd6ad866ad806ad796ad736ad6c6ad666ad606ad596ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad236ad1e6ad186ad126ad0d6ad076ad026acfc6acf76a,
        0xcf26acec6ace76ace26acdd6acd86acd36acce6acc96acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca06ac9c6ac986ac946ac906ac8b6ac876ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac696ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac216ac206ac1e6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffa78fe178fb178f6878f0978e9378e0978d6a78cb978bf578b2178a3f7894,
        0xf788527874a786397851f783fe782d7781a97807877f4377e0c77cd177b9677a,
        0x597791c777e0776a3775677742c772f3771bc7708676f5376e2176cf276bc576,
        0xa9b769747684f7672d7660e764f1763d8762c1761ad7609c75f8e75e8275d7a7,
        0x5c7475b7175a717597475879757817568b75599754a8753bb752d0751e775101,
        0x7501d74f3b74e5c74d7f74ca574bcc74af674a227495074881747b3746e77461,
        0xd7455574490743cc74309742497418b740ce7401373f5a73ea273dec73d3873c,
        0x8573bd473b2573a77739ca7391f73876737ce7372773682735de7353b7349a73,
        0x3fa7335c732bf7322273188730ee7305672fbf72f2972e9472e0072d6d72cdc7,
        0x2c4b72bbc72b2e72aa172a1472989728ff72876727ee72766726e07265b725d6,
        0x72553724d07244e723cd7234d722ce72250721d372156720da7205f71fe571f6,
        0xc71ef371e7b71e0471d8e71d1871ca371c2f71bbb71b4971ad771a65719f5719,
        0x8571915718a671838717cb7175e716f2716877161c715b271548714df7147671,
        0x40e713a771340712da7127571210711ab71147710e4710817101f70fbd70f5b7,
        0x0efb70e9a70e3b70ddb70d7c70d1e70cc070c6370c0670baa70b4e70af270a97,
        0x70a3d709e37098970930708d77087f70827707cf7077870721706cb706757062,
        0x0705cb7057670522704ce7047b70428703d57038370331702df7028e7023d701,
        0xed7019d7014d700fe700af70060700126ffc46ff766ff296fedc6fe8f6fe436f,
        0xdf76fdab6fd606fd156fcca6fc806fc366fbec6fba36fb5a6fb116fac86fa806,
        0xfa386f9f16f9a96f9626f91c6f8d56f88f6f8496f8036f7be6f7796f7346f6f0,
        0x6f6ac6f6686f6246f5e06f59d6f55a6f5186f4d56f4936f4516f4106f3ce6f38,
        0xd6f34c6f30c6f2cb6f28b6f24b6f20c6f1cc6f18d6f14e6f1106f0d16f0936f0,
        0x556f0176efda6ef9c6ef5f6ef226eee66eea96ee6d6ee316edf56edba6ed7e6e,
        0xd436ed086eccd6ec936ec596ec1e6ebe56ebab6eb716eb386eaff6eac66ea8d6,
        0xea556ea1d6e9e46e9ad6e9756e93d6e9066e8cf6e8986e8616e82a6e7f46e7be,
        0x6e7886e7526e71c6e6e76e6b16e67c6e6476e6136e5de6e5a96e5756e5416e50,
        0xd6e4d96e4a66e4726e43f6e40c6e3d96e3a66e3746e3416e30f6e2dd6e2ab6e2,
        0x796e2486e2166e1e56e1b46e1836e1526e1216e0f16e0c06e0906e0606e0306e,
        0x0006dfd16dfa16df726df436df146dee56deb66de886de596de2b6ddfd6ddcf6,
        0xdda16dd736dd466dd186dceb6dcbe6dc916dc646dc376dc0a6dbde6dbb16db85,
        0x6db596db2d6db016dad66daaa6da7f6da536da286d9fd6d9d26d9a76d97d6d95,
        0x26d9286d8fe6d8d36d8a96d87f6d8566d82c6d8026d7d96d7b06d7876d75e6d7,
        0x356d70c6d6e36d6ba6d6926d66a6d6416d6196d5f16d5c96d5a26d57a6d5536d,
        0x52b6d5046d4dd6d4b66d48f6d4686d4416d41a6d3f46d3cd6d3a76d3816d35b6,
        0xd3356d30f6d2e96d2c46d29e6d2796d2536d22e6d2096d1e46d1bf6d19a6d175,
        0x6d1516d12c6d1086d0e46d0bf6d09b6d0776d0536d0306d00c6cfe86cfc56cfa,
        0x16cf7e6cf5b6cf386cf156cef26cecf6ceac6ce8a6ce676ce456ce236ce006cd,
        0xde6cdbc6cd9a6cd786cd576cd356cd136ccf26ccd06ccaf6cc8e6cc6d6cc4c6c,
        0xc2b6cc0a6cbe96cbc96cba86cb886cb676cb476cb276cb076cae76cac76caa76,
        0xca876ca676ca486ca286ca096c9e96c9ca6c9ab6c98c6c96d6c94e6c92f6c910,
        0x6c8f26c8d36c8b56c8966c8786c85a6c83c6c81d6c7ff6c7e26c7c46c7a66c78,
        0x86c76b6c74d6c7306c7126c6f56c6d86c6bb6c69e6c6816c6646c6476c62a6c6,
        0x0e6c5f16c5d56c5b86c59c6c5806c5646c5486c52c6c5106c4f46c4d86c4bc6c,
        0x4a16c4856c46a6c44e6c4336c4186c3fc6c3e16c3c66c3ab6c3906c3766c35b6,
        0xc3406c3266c30b6c2f16c2d66c2bc6c2a26c2886c26d6c2536c23a6c2206c206,
        0x6c1ec6c1d26c1b96c19f6c1866c16d6c1536c13a6c1216c1086c0ef6c0d66c0b,
        0xd6c0a46c08b6c0736c05a6c0426c0296c0116bff86bfe06bfc86bfb06bf986bf,
        0x806bf686bf506bf386bf206bf096bef16beda6bec26beab6be936be7c6be656b,
        0xe4e6be376be206be096bdf26bddb6bdc46bdae6bd976bd816bd6a6bd546bd3d6,
        0xbd276bd116bcfb6bce46bcce6bcb86bca36bc8d6bc776bc616bc4c6bc366bc20,
        0x6bc0b6bbf66bbe06bbcb6bbb66bba16bb8b6bb766bb616bb4d6bb386bb236bb0,
        0xe6bafa6bae56bad06babc6baa86ba936ba7f6ba6b6ba566ba426ba2e6ba1a6ba,
        0x066b9f26b9df6b9cb6b9b76b9a46b9906b97d6b9696b9566b9426b92f6b91c6b,
        0x9096b8f66b8e36b8d06b8bd6b8aa6b8976b8846b8726b85f6b84c6b83a6b8276,
        0xb8156b8036b7f06b7de6b7cc6b7ba6b7a86b7966b7846b7726b7606b74e6b73d,
        0x6b72b6b7196b7086b6f66b6e56b6d46b6c26b6b16b6a06b68f6b67e6b66d6b65,
        0xc6b64b6b63a6b6296b6186b6086b5f76b5e66b5d66b5c56b5b56b5a56b5946b5,
        0x846b5746b5646b5546b5446b5346b5246b5146b5046b4f46b4e56b4d56b4c56b,
        0x4b66b4a66b4976b4886b4786b4696b45a6b44b6b43c6b42d6b41e6b40f6b4006,
        0xb3f16b3e26b3d46b3c56b3b66b3a86b3996b38b6b37c6b36e6b3606b3526b343,
        0x6b3356b3276b3196b30b6b2fd6b2f06b2e26b2d46b2c66b2b96b2ab6b29e6b29,
        0x06b2836b2756b2686b25b6b24e6b2406b2336b2266b2196b20c6b2006b1f36b1,
        0xe66b1d96b1cd6b1c06b1b36b1a76b19a6b18e6b1826b1756b1696b15d6b1516b,
        0x1456b1396b12d6b1216b1156b1096b0fd6b0f26b0e66b0da6b0cf6b0c36b0b86,
        0xb0ac6b0a16b0966b08a6b07f6b0746b0696b05e6b0536b0486b03d6b0326b028,
        0x6b01d6b0126b0086affd6aff36afe86afde6afd36afc96afbf6afb56afab6afa,
        0x16af976af8d6af836af796af6f6af656af5b6af526af486af3f6af356af2c6af,
        0x226af196af106af066aefd6aef46aeeb6aee26aed96aed06aec76aebe6aeb66a,
        0xead6aea46ae9c6ae936ae8b6ae826ae7a6ae726ae696ae616ae596ae516ae496,
        0xae416ae396ae316ae296ae216ae196ae126ae0a6ae026adfb6adf36adec6ade5,
        0x6addd6add66adcf6adc86adc16adb96adb26adac6ada56ad9e6ad976ad906ad8,
        0xa6ad836ad7c6ad766ad6f6ad696ad636ad5c6ad566ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad206ad1b6ad156ad0f6ad0a6ad046acff6acfa6acf46a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb46,
        0xacb06acab6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac896ac866ac826ac7e,
        0x6ac7a6ac766ac726ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac206ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 196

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
        checkHeight grid (reachTick 139 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 196 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 196 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 196 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 196 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 196 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 196 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P196
