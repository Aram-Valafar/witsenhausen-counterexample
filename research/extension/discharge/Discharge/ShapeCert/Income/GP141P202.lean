import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7eb7a7ab7a7417a6b07a5f97a5227a4277a3127a1e37a09d79f4279dd,
        0x979c6179add79950797bd7962479489792eb7914b78fad78e1178c7578adc789,
        0x46787b5786277849d78317781967801b77ea477d3277bc577a5d778fa7779c77,
        0x643774ef773a0772557710f76fcf76e9276d5a76c2676af7769cc768a5767827,
        0x666376548764317631e7620e7610275ff975ef475df275cf475bf875b0075a0b,
        0x75918758297573d756537556c75488753a7752c8751eb751127503a74f6574e9,
        0x274dc174cf374c2774b5d74a95749d07490c7484a7478a746cd7461074556744,
        0x9e743e87433374280741ce7411e7407073fc373f1873e6f73dc773d2073c7c73,
        0xbd873b3673a95739f673957738bb7381f73785736ec73654735be73529734957,
        0x340273370732df73250731c273134730a87301d72f9372f0a72e8172dfa72d74,
        0x72cef72c6b72be772b6572ae472a63729e372965728e77286a727ed72772726f,
        0x77267e726057258d725157249f72429723b47233f722cc72259721e772175721,
        0x04720947202571fb671f4871edb71e6e71e0271d9671d2c71cc171c5871bef71,
        0xb8671b1f71ab871a51719eb7198671921718bc71859717f57179371731716cf7,
        0x166e7160d715ad7154e714ef7149071432713d5713787131b712bf7126371208,
        0x711ae71153710fa710a07104770fef70f9770f3f70ee870e9270e3b70de570d9,
        0x070d3b70ce670c9270c3e70beb70b9870b4570af370aa170a50709fe709ae709,
        0x5d7090d708be7086e7081f707d17078370735706e77069a7064d70601705b470,
        0x5697051d704d2704877043d703f2703a87035f70316702cd702847023c701f47,
        0x01ac701647011d700d6700907004a700046ffbe6ff796ff336feef6feaa6fe66,
        0x6fe226fdde6fd9a6fd576fd146fcd26fc8f6fc4d6fc0b6fbca6fb886fb476fb0,
        0x66fac66fa856fa456fa056f9c66f9866f9476f9086f8c96f88b6f84d6f80f6f7,
        0xd16f7936f7566f7196f6dc6f6a06f6636f6276f5eb6f5af6f5746f5396f4fd6f,
        0x4c36f4886f44e6f4136f3d96f39f6f3666f32c6f2f36f2ba6f2816f2496f2106,
        0xf1d86f1a06f1686f1316f0f96f0c26f08b6f0546f01d6efe76efb16ef7a6ef45,
        0x6ef0f6eed96eea46ee6f6ee3a6ee056edd06ed9c6ed676ed336ecff6eccb6ec9,
        0x86ec646ec316ebfe6ebcb6eb986eb666eb336eb016eacf6ea9d6ea6b6ea396ea,
        0x086e9d76e9a56e9746e9446e9136e8e26e8b26e8826e8526e8226e7f26e7c26e,
        0x7936e7646e7356e7056e6d76e6a86e6796e64b6e61d6e5ee6e5c16e5936e5656,
        0xe5376e50a6e4dd6e4b06e4836e4566e4296e3fc6e3d06e3a46e3776e34b6e31f,
        0x6e2f46e2c86e29c6e2716e2466e21b6e1f06e1c56e19a6e16f6e1456e11b6e0f,
        0x06e0c66e09c6e0726e0496e01f6dff66dfcc6dfa36df7a6df516df286deff6de,
        0xd76deae6de866de5d6de356de0d6dde56ddbd6dd966dd6e6dd476dd1f6dcf86d,
        0xcd16dcaa6dc836dc5c6dc366dc0f6dbe96dbc26db9c6db766db506db2a6db046,
        0xdade6dab96da936da6e6da496da246d9ff6d9da6d9b56d9906d96b6d9476d923,
        0x6d8fe6d8da6d8b66d8926d86e6d84a6d8266d8036d7df6d7bc6d7996d7756d75,
        0x26d72f6d70c6d6ea6d6c76d6a46d6826d65f6d63d6d61b6d5f96d5d66d5b56d5,
        0x936d5716d54f6d52e6d50c6d4eb6d4ca6d4a86d4876d4666d4456d4246d4046d,
        0x3e36d3c26d3a26d3826d3616d3416d3216d3016d2e16d2c16d2a16d2826d2626,
        0xd2436d2236d2046d1e56d1c56d1a66d1876d1686d14a6d12b6d10c6d0ee6d0cf,
        0x6d0b16d0926d0746d0566d0386d01a6cffc6cfde6cfc16cfa36cf856cf686cf4,
        0xa6cf2d6cf106cef36ced66ceb96ce9c6ce7f6ce626ce456ce296ce0c6cdf06cd,
        0xd36cdb76cd9b6cd7f6cd626cd466cd2b6cd0f6ccf36ccd76ccbc6cca06cc856c,
        0xc696cc4e6cc336cc186cbfc6cbe16cbc66cbac6cb916cb766cb5b6cb416cb266,
        0xcb0c6caf26cad76cabd6caa36ca896ca6f6ca556ca3b6ca216ca086c9ee6c9d4,
        0x6c9bb6c9a16c9886c96f6c9566c93c6c9236c90a6c8f16c8d96c8c06c8a76c88,
        0xe6c8766c85d6c8456c82c6c8146c7fc6c7e46c7cc6c7b46c79c6c7846c76c6c7,
        0x546c73c6c7256c70d6c6f66c6de6c6c76c6af6c6986c6816c66a6c6536c63c6c,
        0x6256c60e6c5f76c5e16c5ca6c5b36c59d6c5866c5706c55a6c5436c52d6c5176,
        0xc5016c4eb6c4d56c4bf6c4a96c4936c47e6c4686c4526c43d6c4286c4126c3fd,
        0x6c3e86c3d26c3bd6c3a86c3936c37e6c3696c3546c3406c32b6c3166c3026c2e,
        0xd6c2d96c2c46c2b06c29c6c2876c2736c25f6c24b6c2376c2236c20f6c1fb6c1,
        0xe86c1d46c1c06c1ad6c1996c1866c1736c15f6c14c6c1396c1266c1126c0ff6c,
        0x0ec6c0da6c0c76c0b46c0a16c08e6c07c6c0696c0576c0446c0326c01f6c00d6,
        0xbffb6bfe96bfd76bfc56bfb36bfa16bf8f6bf7d6bf6b6bf5a6bf486bf366bf25,
        0x6bf136bf026bef06bedf6bece6bebd6beac6be9a6be896be786be676be576be4,
        0x66be356be246be146be036bdf36bde26bdd26bdc16bdb16bda16bd916bd806bd,
        0x706bd606bd506bd406bd306bd216bd116bd016bcf26bce26bcd26bcc36bcb36b,
        0xca46bc956bc856bc766bc676bc586bc496bc3a6bc2b6bc1c6bc0d6bbfe6bbf06,
        0xbbe16bbd26bbc46bbb56bba76bb986bb8a6bb7c6bb6e6bb5f6bb516bb436bb35,
        0x6bb276bb196bb0b6bafe6baf06bae26bad46bac76bab96baac6ba9e6ba916ba8,
        0x46ba766ba696ba5c6ba4f6ba426ba356ba286ba1b6ba0e6ba016b9f46b9e86b9,
        0xdb6b9ce6b9c26b9b56b9a96b99c6b9906b9846b9776b96b6b95f6b9536b9476b,
        0x93b6b92f6b9236b9176b90c6b9006b8f46b8e96b8dd6b8d26b8c66b8bb6b8af6,
        0xb8a46b8996b88e6b8836b8786b86c6b8626b8576b84c6b8416b8366b82b6b821,
        0x6b8166b80c6b8016b7f76b7ec6b7e26b7d76b7cd6b7c36b7b96b7af6b7a56b79,
        0xb6b7916b7876b77d6b7736b76a6b7606b7566b74d6b7436b73a6b7306b7276b7,
        0x1e6b7146b70b6b7026b6f96b6f06b6e76b6de6b6d56b6cc6b6c36b6bb6b6b26b,
        0x6a96b6a16b6986b6906b6876b67f6b6776b66e6b6666b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6266b61f6b6176b60f6b6086b6006b5f96b5f16b5ea6b5e3,
        0x6b5db6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59c6b5966b58f6b58,
        0x86b5826b57b6b5756b56e6b5686b5626b55b6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4f96b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b46,
        0xb4b06b4ac6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f57a7cb7a7767a6f87a6547a58d7a4a47a39c7a2797a13e79fee79e8b79d1,
        0xb79b9d79a1479884796ee79554793b7792187907a78edc78d4178ba678a0f788,
        0x7b786eb7855f783d878254780d677f5d77de977c7a77b0f779a977849776ee77,
        0x59777446772f9771b17706e76f2f76df576cbf76b8d76a607693776812766f17,
        0x65d5764bc763a776295761877607d75f7675e7275d7275c7575b7b75a8475991,
        0x758a0757b2756c7755df754f97541775337752597517e750a574fcf74efb74e2,
        0x974d5a74c8d74bc274af974a327496d748ab747ea7472b7466e745b3744fa744,
        0x427438d742d97422674176740c77401973f6e73ec373e1b73d7373cce73c2973,
        0xb8673ae573a45739a6739097386d737d273738736a07360973573734de7344b7,
        0x33b97332873297732097317b730ee7306272fd872f4e72ec572e3e72db772d31,
        0x72cad72c2972ba672b2472aa372a23729a472925728a87282b727b072735726b,
        0xa72641725c872551724da72463723ee7237972305722927221f721ae7213d720,
        0xcc7205c71fed71f7f71f1171ea471e3871dcc71d6171cf671c8c71c2371bbb71,
        0xb5271aeb71a8471a1e719b871953718ee7188a71827717c471762717007169e7,
        0x163e715dd7157d7151e714bf7146171403713a671349712ed7129171236711db,
        0x7118071126710cd710747101b70fc370f6b70f1470ebd70e6670e1070dbb70d6,
        0x570d1170cbc70c6870c1470bc170b6e70b1c70aca70a7870a27709d670985709,
        0x35708e57089670847707f8707aa7075c7070e706c17067470627705da7058e70,
        0x543704f7704ac7046270417703cd703847033a702f1702a87026070218701d07,
        0x018870141700fa700b37006d700276ffe16ff9b6ff566ff116fecc6fe886fe44,
        0x6fe006fdbc6fd796fd366fcf36fcb06fc6e6fc2c6fbea6fba96fb686fb276fae,
        0x66faa56fa656fa256f9e56f9a66f9666f9276f8e96f8aa6f86c6f82e6f7f06f7,
        0xb26f7756f7386f6fb6f6be6f6816f6456f6096f5cd6f5926f5566f51b6f4e06f,
        0x4a56f46b6f4306f3f66f3bc6f3836f3496f3106f2d76f29e6f2656f22d6f1f46,
        0xf1bc6f1846f14c6f1156f0de6f0a66f06f6f0396f0026efcc6ef966ef5f6ef2a,
        0x6eef46eebf6ee896ee546ee1f6edea6edb66ed816ed4d6ed196ece56ecb26ec7,
        0xe6ec4b6ec176ebe46ebb26eb7f6eb4c6eb1a6eae86eab66ea846ea526ea216e9,
        0xef6e9be6e98d6e95c6e92b6e8fb6e8ca6e89a6e86a6e83a6e80a6e7da6e7ab6e,
        0x77b6e74c6e71d6e6ee6e6bf6e6916e6626e6346e6066e5d76e5aa6e57c6e54e6,
        0xe5216e4f36e4c66e4996e46c6e43f6e4136e3e66e3ba6e38d6e3616e3356e309,
        0x6e2de6e2b26e2876e25b6e2306e2056e1da6e1af6e1856e15a6e1306e1056e0d,
        0xb6e0b16e0876e05d6e0346e00a6dfe16dfb86df8e6df656df3c6df146deeb6de,
        0xc26de9a6de716de496de216ddf96ddd16ddaa6dd826dd5a6dd336dd0c6dce46d,
        0xcbd6dc966dc706dc496dc226dbfc6dbd56dbaf6db896db636db3d6db176daf16,
        0xdacc6daa66da816da5b6da366da116d9ec6d9c76d9a26d97e6d9596d9356d910,
        0x6d8ec6d8c86d8a46d8806d85c6d8386d8156d7f16d7ce6d7aa6d7876d7646d74,
        0x16d71e6d6fb6d6d86d6b56d6936d6706d64e6d62c6d60a6d5e86d5c66d5a46d5,
        0x826d5606d53e6d51d6d4fb6d4da6d4b96d4986d4776d4566d4356d4146d3f36d,
        0x3d36d3b26d3926d3716d3516d3316d3116d2f16d2d16d2b16d2916d2726d2526,
        0xd2336d2136d1f46d1d56d1b66d1976d1786d1596d13a6d11c6d0fd6d0de6d0c0,
        0x6d0a26d0836d0656d0476d0296d00b6cfed6cfcf6cfb26cf946cf776cf596cf3,
        0xc6cf1e6cf016cee46cec76ceaa6ce8d6ce706ce546ce376ce1a6cdfe6cde16cd,
        0xc56cda96cd8d6cd716cd546cd396cd1d6cd016cce56ccc96ccae6cc926cc776c,
        0xc5c6cc406cc256cc0a6cbef6cbd46cbb96cb9e6cb836cb696cb4e6cb346cb196,
        0xcaff6cae46caca6cab06ca966ca7c6ca626ca486ca2e6ca146c9fb6c9e16c9c8,
        0x6c9ae6c9956c97b6c9626c9496c9306c9176c8fe6c8e56c8cc6c8b36c89b6c88,
        0x26c86a6c8516c8396c8206c8086c7f06c7d86c7c06c7a86c7906c7786c7606c7,
        0x486c7316c7196c7016c6ea6c6d26c6bb6c6a46c68d6c6756c65e6c6476c6306c,
        0x61a6c6036c5ec6c5d56c5bf6c5a86c5926c57b6c5656c54e6c5386c5226c50c6,
        0xc4f66c4e06c4ca6c4b46c49e6c4896c4736c45d6c4486c4326c41d6c4076c3f2,
        0x6c3dd6c3c86c3b36c39e6c3896c3746c35f6c34a6c3356c3216c30c6c2f76c2e,
        0x36c2ce6c2ba6c2a66c2926c27d6c2696c2556c2416c22d6c2196c2056c1f26c1,
        0xde6c1ca6c1b76c1a36c1906c17c6c1696c1566c1426c12f6c11c6c1096c0f66c,
        0x0e36c0d06c0bd6c0aa6c0986c0856c0726c0606c04d6c03b6c0296c0166c0046,
        0xbff26bfe06bfce6bfbc6bfaa6bf986bf866bf746bf626bf516bf3f6bf2d6bf1c,
        0x6bf0b6bef96bee86bed66bec56beb46bea36be926be816be706be5f6be4e6be3,
        0xd6be2d6be1c6be0b6bdfb6bdea6bdda6bdc96bdb96bda96bd996bd886bd786bd,
        0x686bd586bd486bd386bd296bd196bd096bcf96bcea6bcda6bccb6bcbb6bcac6b,
        0xc9c6bc8d6bc7e6bc6f6bc606bc506bc416bc326bc246bc156bc066bbf76bbe86,
        0xbbda6bbcb6bbbd6bbae6bba06bb916bb836bb756bb666bb586bb4a6bb3c6bb2e,
        0x6bb206bb126bb046baf76bae96badb6bace6bac06bab26baa56ba986ba8a6ba7,
        0xd6ba706ba626ba556ba486ba3b6ba2e6ba216ba146ba076b9fb6b9ee6b9e16b9,
        0xd56b9c86b9bb6b9af6b9a36b9966b98a6b97e6b9716b9656b9596b94d6b9416b,
        0x9356b9296b91d6b9126b9066b8fa6b8ef6b8e36b8d76b8cc6b8c16b8b56b8aa6,
        0xb89f6b8936b8886b87d6b8726b8676b85c6b8516b8466b83b6b8316b8266b81b,
        0x6b8116b8066b7fc6b7f16b7e76b7dd6b7d26b7c86b7be6b7b46b7aa6b7a06b79,
        0x66b78c6b7826b7786b76e6b7656b75b6b7526b7486b73e6b7356b72c6b7226b7,
        0x196b7106b7076b6fd6b6f46b6eb6b6e26b6d96b6d16b6c86b6bf6b6b66b6ae6b,
        0x6a56b69c6b6946b68c6b6836b67b6b6736b66a6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62a6b6226b61b6b6136b60c6b6046b5fc6b5f56b5ee6b5e66b5df,
        0x6b5d86b5d16b5c96b5c26b5bb6b5b46b5ad6b5a76b5a06b5996b5926b58c6b58,
        0x56b57e6b5786b5726b56b6b5656b55f6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5286b5236b51d6b5176b5126b50c6b5076b5016b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 202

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
        checkHeight grid (reachTick 141 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 202 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 202 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 202 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 202 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 202 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 202 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P202
