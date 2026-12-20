import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P176

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000073fff73ffa73ff373fe973fdd73fcd73fbb73fa673f8e73f7473f5773f3,
        0x873f1573ef173ec973e9f73e7373e4473e1373de073daa73d7373d3973cfc73c,
        0xbe73c7e73c3c73bf773bb173b6973b1f73ad473a8773a38739e7739967394273,
        0x8ed738977383f737e77378c73731736d57367773619735b973558734f7734947,
        0x3431733cd73368733037329d73236731ce73166730fd730947302b72fc172f56,
        0x72eeb72e8072e1572da972d3d72cd072c6472bf772b8a72b1d72aaf72a42729d,
        0x472967728f97288b7281e727b072742726d572667725f97258c7251e724b1724,
        0x44723d77236a722fd7229072223721b77214b720df720737200871f9c71f3171,
        0xec671e5c71df171d8771d1d71cb371c4a71be171b7871b0f71aa771a3f719d77,
        0x197071909718a27183b717d57176f7170a716a571640715db7157771513714af,
        0x7144c713e97138671324712c271260711ff7119d7113d710dc7107c7101d70fb,
        0xd70f5e70f0070ea170e4370de670d8870d2b70cce70c7270c1670bba70b5f70b,
        0x0470aa970a4f709f57099b70942708e97089070838707e07078870730706d970,
        0x6827062c705d6705807052a704d5704807042c703d87038470330702dd7028a7,
        0x0237701e47019270140700ef7009e7004d6fffc6ffac6ff5c6ff0c6febd6fe6e,
        0x6fe1f6fdd06fd826fd346fce66fc996fc4b6fbff6fbb26fb666fb1a6face6fa8,
        0x26fa376f9ec6f9a26f9576f90d6f8c36f8796f8306f7e76f79e6f7566f70d6f6,
        0xc56f67d6f6366f5ef6f5a86f5616f51a6f4d46f48e6f4486f4036f3bd6f3786f,
        0x3336f2ef6f2aa6f2666f2226f1df6f19b6f1586f1156f0d36f0906f04e6f00c6,
        0xefca6ef886ef476ef066eec56ee846ee446ee046edc36ed846ed446ed056ecc5,
        0x6ec866ec486ec096ebcb6eb8d6eb4f6eb116ead46ea966ea596ea1c6e9df6e9a,
        0x36e9676e92b6e8ef6e8b36e8776e83c6e8016e7c66e78b6e7516e7166e6dc6e6,
        0xa26e6686e62f6e5f56e5bc6e5836e54a6e5116e4d96e4a06e4686e4306e3f86e,
        0x3c16e3896e3526e31b6e2e46e2ad6e2766e2406e20a6e1d36e19e6e1686e1326,
        0xe0fd6e0c76e0926e05d6e0296dff46dfc06df8b6df576df236deef6debc6de88,
        0x6de556de226ddef6ddbc6dd896dd566dd246dcf26dcc06dc8e6dc5c6dc2a6dbf,
        0x96dbc76db966db656db346db036dad36daa26da726da426da126d9e26d9b26d9,
        0x826d9536d9236d8f46d8c56d8966d8676d8396d80a6d7dc6d7ad6d77f6d7516d,
        0x7236d6f66d6c86d69a6d66d6d6406d6136d5e66d5b96d58c6d5606d5336d5076,
        0xd4db6d4af6d4836d4576d42b6d4006d3d46d3a96d37e6d3536d3286d2fd6d2d2,
        0x6d2a86d27d6d2536d2296d1ff6d1d56d1ab6d1816d1576d12e6d1046d0db6d0b,
        0x26d0896d0606d0376d00e6cfe66cfbd6cf956cf6d6cf446cf1c6cef46cecd6ce,
        0xa56ce7d6ce566ce2e6ce076cde06cdb96cd926cd6b6cd446cd1e6ccf76ccd16c,
        0xcaa6cc846cc5e6cc386cc126cbec6cbc66cba16cb7b6cb566cb316cb0b6cae66,
        0xcac16ca9c6ca786ca536ca2e6ca0a6c9e56c9c16c99d6c9796c9556c9316c90d,
        0x6c8e96c8c66c8a26c87f6c85b6c8386c8156c7f26c7cf6c7ac6c7896c7676c74,
        0x46c7226c6ff6c6dd6c6bb6c6986c6766c6546c6336c6116c5ef6c5ce6c5ac6c5,
        0x8b6c5696c5486c5276c5066c4e56c4c46c4a36c4836c4626c4416c4216c4016c,
        0x3e06c3c06c3a06c3806c3606c3406c3206c3016c2e16c2c26c2a26c2836c2646,
        0xc2446c2256c2066c1e76c1c86c1aa6c18b6c16c6c14e6c12f6c1116c0f36c0d4,
        0x6c0b66c0986c07a6c05c6c03f6c0216c0036bfe66bfc86bfab6bf8d6bf706bf5,
        0x36bf366bf196befc6bedf6bec26bea56be896be6c6be506be336be176bdfb6bd,
        0xde6bdc26bda66bd8a6bd6e6bd536bd376bd1b6bd006bce46bcc96bcad6bc926b,
        0xc776bc5b6bc406bc256bc0a6bbf06bbd56bbba6bb9f6bb856bb6a6bb506bb356,
        0xbb1b6bb016bae76bacd6bab36ba996ba7f6ba656ba4b6ba316ba186b9fe6b9e5,
        0x6b9cb6b9b26b9996b9806b9676b94d6b9346b91c6b9036b8ea6b8d16b8b86b8a,
        0x06b8876b86f6b8576b83e6b8266b80e6b7f66b7de6b7c66b7ae6b7966b77e6b7,
        0x666b74f6b7376b71f6b7086b6f16b6d96b6c26b6ab6b6946b67d6b6666b64f6b,
        0x6386b6216b60a6b5f36b5dd6b5c66b5b06b5996b5836b56c6b5566b5406b52a6,
        0xb5146b4fe6b4e86b4d26b4bc6b4a66b4916b47b6b4656b4506b43a6b4256b410,
        0x6b3fa6b3e56b3d06b3bb6b3a66b3916b37c6b3676b3526b33e6b3296b3146b30,
        0x06b2eb6b2d76b2c36b2ae6b29a6b2866b2726b25e6b24a6b2366b2226b20e6b1,
        0xfa6b1e76b1d36b1bf6b1ac6b1986b1856b1716b15e6b14b6b1386b1256b1126b,
        0x0fe6b0ec6b0d96b0c66b0b36b0a06b08e6b07b6b0686b0566b0436b0316b01f6,
        0xb00c6affa6afe86afd66afc46afb26afa06af8e6af7c6af6b6af596af476af36,
        0x6af246af136af016aef06aede6aecd6aebc6aeab6ae9a6ae896ae786ae676ae5,
        0x66ae456ae346ae246ae136ae026adf26ade16add16adc16adb06ada06ad906ad,
        0x806ad706ad606ad506ad406ad306ad206ad106ad006acf16ace16acd26acc26a,
        0xcb36aca36ac946ac856ac756ac666ac576ac486ac396ac2a6ac1b6ac0c6abfd6,
        0xabef6abe06abd16abc36abb46aba66ab976ab896ab7b6ab6c6ab5e6ab506ab42,
        0x6ab346ab266ab186ab0a6aafc6aaee6aae16aad36aac56aab86aaaa6aa9d6aa8,
        0xf6aa826aa756aa676aa5a6aa4d6aa406aa336aa266aa196aa0c6a9ff6a9f26a9,
        0xe66a9d96a9cc6a9c06a9b36a9a76a99a6a98e6a9826a9766a9696a95d6a9516a,
        0x9456a9396a92d6a9216a9156a90a6a8fe6a8f26a8e66a8db6a8cf6a8c46a8b96,
        0xa8ad6a8a26a8976a88b6a8806a8756a86a6a85f6a8546a8496a83e6a8346a829,
        0x6a81e6a8136a8096a7fe6a7f46a7e96a7df6a7d56a7cb6a7c06a7b66a7ac6a7a,
        0x26a7986a78e6a7846a77a6a7706a7676a75d6a7536a74a6a7406a7376a72d6a7,
        0x246a71b6a7116a7086a6ff6a6f66a6ed6a6e46a6db6a6d26a6c96a6c06a6b76a,
        0x6af6a6a66a69e6a6956a68d6a6846a67c6a6736a66b6a6636a65b6a6536a64b6,
        0xa6436a63b6a6336a62b6a6236a61b6a6146a60c6a6046a5fd6a5f56a5ee6a5e7,
        0x6a5df6a5d86a5d16a5ca6a5c26a5bb6a5b46a5ad6a5a76a5a06a5996a5926a58,
        0xc6a5856a57e6a5786a5716a56b6a5656a55e6a5586a5526a54c6a5466a5406a5,
        0x3a6a5346a52e6a5286a5226a51d6a5176a5116a50c6a5066a5016a4fc6a4f66a,
        0x4f16a4ec6a4e76a4e16a4dc6a4d76a4d26a4ce6a4c96a4c46a4bf6a4bb6a4b66,
        0xa4b16a4ad6a4a96a4a46a4a06a49c6a4976a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4786a4746a4706a46d6a4696a4666a4626a45f6a45c6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43e6a43b6a4386a4366a4336a4316a4,
        0x2e6a42c6a42a6a4286a4266a4236a4216a41f6a41d6a41c6a41a6a4186a4166a,
        0x4156a4136a4126a4106a40f6a40e6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x73fff73ffc73ff773fee73fe373fd573fc473fb173f9a73f8173f6673f4773f2,
        0x673f0373edd73eb473e8973e5c73e2c73dfa73dc573d8e73d5673d1a73cdd73c,
        0x9e73c5d73c1973bd473b8d73b4473afa73aad73a5f73a10739be7396c7391873,
        0x8c27386b73813737b97375f73703736a673648735e97358973527734c6734637,
        0x33ff7339b73335732d073269732027319a73132730c97305f72ff672f8b72f21,
        0x72eb672e4a72dde72d7272d0672c9a72c2d72bc072b5372ae672a7872a0b7299,
        0xd72930728c272854727e7727797270b7269e72630725c272555724e77247a724,
        0x0d723a072333722c67225a721ed7218172115720a97203d71fd271f6771efc71,
        0xe9171e2671dbc71d5271ce871c7f71c1571bac71b4471adb71a7371a0b719a47,
        0x193c718d57186f71808717a27173c716d7716727160d715a971545714e17147d,
        0x7141a713b771355712f2712917122f711ce7116d7110c710ac7104c70fed70f8,
        0xe70f2f70ed070e7270e1470db770d5a70cfd70ca070c4470be870b8d70b3170a,
        0xd770a7c70a22709c87096e70915708bc708647080b707b47075c70705706ae70,
        0x65770601705ab7055570500704ab7045670402703ad7035a70306702b3702607,
        0x020e701bb7016970118700c670075700246ffd46ff846ff346fee46fe956fe46,
        0x6fdf76fda96fd5b6fd0d6fcbf6fc726fc256fbd86fb8c6fb406faf46faa86fa5,
        0xd6fa126f9c76f97c6f9326f8e86f89e6f8556f80b6f7c36f77a6f7316f6e96f6,
        0xa16f65a6f6126f5cb6f5846f53d6f4f76f4b16f46b6f4256f3e06f39b6f3566f,
        0x3116f2cd6f2886f2446f2016f1bd6f17a6f1376f0f46f0b16f06f6f02d6efeb6,
        0xefa96ef686ef266eee56eea56ee646ee246ede36eda46ed646ed246ece56eca6,
        0x6ec676ec286ebea6ebac6eb6e6eb306eaf26eab56ea786ea3b6e9fe6e9c16e98,
        0x56e9496e90d6e8d16e8956e85a6e81e6e7e36e7a86e76e6e7336e6f96e6bf6e6,
        0x856e64b6e6126e5d86e59f6e5666e52d6e4f56e4bc6e4846e44c6e4146e3dc6e,
        0x3a56e36d6e3366e2ff6e2c86e2926e25b6e2256e1ef6e1b86e1836e14d6e1176,
        0xe0e26e0ad6e0786e0436e00e6dfda6dfa56df716df3d6df096ded66dea26de6f,
        0x6de3b6de086ddd56dda26dd706dd3d6dd0b6dcd96dca76dc756dc436dc116dbe,
        0x06dbaf6db7e6db4d6db1c6daeb6daba6da8a6da5a6da2a6d9fa6d9ca6d99a6d9,
        0x6a6d93b6d90c6d8dd6d8ad6d87f6d8506d8216d7f36d7c46d7966d7686d73a6d,
        0x70c6d6df6d6b16d6846d6576d6296d5fc6d5cf6d5a36d5766d54a6d51d6d4f16,
        0xd4c56d4996d46d6d4416d4166d3ea6d3bf6d3936d3686d33d6d3126d2e86d2bd,
        0x6d2926d2686d23e6d2146d1ea6d1c06d1966d16c6d1426d1196d0f06d0c66d09,
        0xd6d0746d04b6d0236cffa6cfd16cfa96cf816cf586cf306cf086cee06ceb96ce,
        0x916ce696ce426ce1b6cdf36cdcc6cda56cd7e6cd586cd316cd0a6cce46ccbd6c,
        0xc976cc716cc4b6cc256cbff6cbd96cbb46cb8e6cb696cb436cb1e6caf96cad46,
        0xcaaf6ca8a6ca656ca416ca1c6c9f86c9d36c9af6c98b6c9676c9436c91f6c8fb,
        0x6c8d86c8b46c8906c86d6c84a6c8276c8036c7e06c7be6c79b6c7786c7556c73,
        0x36c7106c6ee6c6cc6c6aa6c6876c6656c6446c6226c6006c5de6c5bd6c59b6c5,
        0x7a6c5596c5376c5166c4f56c4d46c4b46c4936c4726c4526c4316c4116c3f06c,
        0x3d06c3b06c3906c3706c3506c3306c3116c2f16c2d16c2b26c2926c2736c2546,
        0xc2356c2166c1f76c1d86c1b96c19a6c17c6c15d6c13f6c1206c1026c0e46c0c5,
        0x6c0a76c0896c06b6c04e6c0306c0126bff46bfd76bfb96bf9c6bf7f6bf626bf4,
        0x46bf276bf0a6beed6bed16beb46be976be7a6be5e6be416be256be096bded6bd,
        0xd06bdb46bd986bd7c6bd616bd456bd296bd0d6bcf26bcd66bcbb6bca06bc846b,
        0xc696bc4e6bc336bc186bbfd6bbe26bbc76bbad6bb926bb776bb5d6bb436bb286,
        0xbb0e6baf46bada6bac06baa66ba8c6ba726ba586ba3e6ba256ba0b6b9f26b9d8,
        0x6b9bf6b9a56b98c6b9736b95a6b9416b9286b90f6b8f66b8de6b8c56b8ac6b89,
        0x46b87b6b8636b84a6b8326b81a6b8026b7ea6b7d26b7ba6b7a26b78a6b7726b7,
        0x5a6b7436b72b6b7146b6fc6b6e56b6ce6b6b66b69f6b6886b6716b65a6b6436b,
        0x62c6b6156b5ff6b5e86b5d16b5bb6b5a46b58e6b5786b5616b54b6b5356b51f6,
        0xb5096b4f36b4dd6b4c76b4b16b49c6b4866b4706b45b6b4456b4306b41a6b405,
        0x6b3f06b3db6b3c66b3b16b39c6b3876b3726b35d6b3486b3336b31f6b30a6b2f,
        0x66b2e16b2cd6b2b96b2a46b2906b27c6b2686b2546b2406b22c6b2186b2046b1,
        0xf06b1dd6b1c96b1b66b1a26b18f6b17b6b1686b1556b1416b12e6b11b6b1086b,
        0x0f56b0e26b0cf6b0bc6b0aa6b0976b0846b0726b05f6b04d6b03a6b0286b0166,
        0xb0036aff16afdf6afcd6afbb6afa96af976af856af736af626af506af3e6af2d,
        0x6af1b6af0a6aef86aee76aed66aec56aeb36aea26ae916ae806ae6f6ae5e6ae4,
        0xe6ae3d6ae2c6ae1b6ae0b6adfa6adea6add96adc96adb86ada86ad986ad886ad,
        0x786ad686ad586ad486ad386ad286ad186ad086acf96ace96acd96acca6acba6a,
        0xcab6ac9c6ac8c6ac7d6ac6e6ac5f6ac506ac406ac316ac236ac146ac056abf66,
        0xabe76abd96abca6abbb6abad6ab9f6ab906ab826ab736ab656ab576ab496ab3b,
        0x6ab2d6ab1f6ab116ab036aaf56aae76aada6aacc6aabf6aab16aaa36aa966aa8,
        0x96aa7b6aa6e6aa616aa546aa466aa396aa2c6aa1f6aa136aa066a9f96a9ec6a9,
        0xdf6a9d36a9c66a9ba6a9ad6a9a16a9946a9886a97c6a96f6a9636a9576a94b6a,
        0x93f6a9336a9276a91b6a90f6a9046a8f86a8ec6a8e16a8d56a8ca6a8be6a8b36,
        0xa8a76a89c6a8916a8866a87b6a8706a8656a85a6a84f6a8446a8396a82e6a823,
        0x6a8196a80e6a8046a7f96a7ef6a7e46a7da6a7d06a7c56a7bb6a7b16a7a76a79,
        0xd6a7936a7896a77f6a7756a76c6a7626a7586a74f6a7456a73b6a7326a7296a7,
        0x1f6a7166a70d6a7046a6fa6a6f16a6e86a6df6a6d66a6cd6a6c56a6bc6a6b36a,
        0x6aa6a6a26a6996a6916a6886a6806a6786a66f6a6676a65f6a6576a64f6a6476,
        0xa63f6a6376a62f6a6276a61f6a6176a6106a6086a6016a5f96a5f26a5ea6a5e3,
        0x6a5dc6a5d46a5cd6a5c66a5bf6a5b86a5b16a5aa6a5a36a59c6a5966a58f6a58,
        0x86a5826a57b6a5756a56e6a5686a5616a55b6a5556a54f6a5496a5436a53d6a5,
        0x376a5316a52b6a5256a51f6a51a6a5146a50f6a5096a5046a4fe6a4f96a4f46a,
        0x4ee6a4e96a4e46a4df6a4da6a4d56a4d06a4cb6a4c66a4c26a4bd6a4b86a4b46,
        0xa4af6a4ab6a4a66a4a26a49e6a4996a4956a4916a48d6a4896a4856a4816a47d,
        0x6a47a6a4766a4726a46e6a46b6a4676a4646a4616a45d6a45a6a4576a4546a45,
        0x06a44d6a44a6a4476a4456a4426a43f6a43c6a43a6a4376a4356a4326a4306a4,
        0x2d6a42b6a4296a4276a4246a4226a4206a41e6a41d6a41b6a4196a4176a4166a,
        0x4146a4126a4116a4106a40e6a40d6a40c6a40b6a4096a4086a4076a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 176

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
        checkHeight grid (reachTick 137 176) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 176 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 137 176 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 137 176 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 176 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P176
