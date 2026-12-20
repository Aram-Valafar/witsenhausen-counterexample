import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfd27bf497be6a7bd3d7bbc97ba1f7b83d7b6387b4147b1d87af8b7ad3,
        0x87aadf7a8847a62a7a3d77a18979f4579d0979ad6798ae796927948079277790,
        0x7b78e8978ca178ac4788f07872778567783b2782047806077ec377d3077ba477,
        0xa20778a37772e775bf77457772f67719b7704776ef876daf76c6b76b2d769f47,
        0x68c07679176668765427642176304761ec760d875fc775ebb75db375cae75bad,
        0x75aaf759b5758be757ca756d9755ec75501754197533575253751737509774fb,
        0xd74ee574e1074d3e74c6d74ba074ad474a0b749437487e747bb746fa7463b745,
        0x7e744c37440a743527429d741e9741377408673fd873f2b73e7f73dd573d2d73,
        0xc8673be173b3d73a9b739fa7395a738bc7381f73784736ea73651735b9735237,
        0x348d733f973367732d573245731b5731277309a7300e72f8372ef972e7072de8,
        0x72d6172cdb72c5672bd372b4f72acd72a4c729cc7294d728ce72851727d47275,
        0x8726dd72663725e972571724f9724827240c7239672322722ae7223a721c8721,
        0x56720e5720747200571f9671f2771eba71e4d71de171d7571d0a71c9f71c3671,
        0xbcc71b6471afc71a9571a2e719c871962718fd7189971835717d17176e7170c7,
        0x16aa71649715e97158871529714ca7146b7140d713af71352712f6712997123e,
        0x711e2711887112d710d47107a7102170fc970f7170f1970ec270e6b70e1570db,
        0xf70d6a70d1470cc070c6c70c1870bc470b7170b1e70acc70a7a70a29709d8709,
        0x8770937708e67089770848707f9707aa7075c7070e706c07067370626705da70,
        0x58e70542704f6704ab7046070416703cc7038270338702ef702a67025d702157,
        0x01cd701857013e700f7700b07006a700236ffdd6ff986ff526ff0d6fec86fe84,
        0x6fe406fdfc6fdb86fd756fd316fcee6fcac6fc696fc276fbe56fba46fb636fb2,
        0x16fae16faa06fa606fa206f9e06f9a06f9616f9226f8e36f8a46f8666f8286f7,
        0xea6f7ac6f76f6f7316f6f46f6b76f67b6f63f6f6026f5c76f58b6f54f6f5146f,
        0x4d96f49e6f4646f4296f3ef6f3b56f37b6f3426f3086f2cf6f2966f25e6f2256,
        0xf1ed6f1b46f17d6f1456f10d6f0d66f09f6f0686f0316effa6efc46ef8e6ef57,
        0x6ef226eeec6eeb66ee816ee4c6ee176ede26edae6ed796ed456ed116ecdd6eca,
        0x96ec766ec426ec0f6ebdc6eba96eb766eb446eb116eadf6eaad6ea7b6ea496ea,
        0x186e9e66e9b56e9846e9536e9226e8f26e8c16e8916e8616e8316e8016e7d16e,
        0x7a26e7726e7436e7146e6e56e6b66e6876e6596e62b6e5fc6e5ce6e5a06e5736,
        0xe5456e5176e4ea6e4bd6e4906e4636e4366e4096e3dd6e3b06e3846e3586e32c,
        0x6e3006e2d46e2a96e27d6e2526e2276e1fc6e1d16e1a66e17b6e1516e1266e0f,
        0xc6e0d26e0a86e07e6e0546e02a6e0016dfd76dfae6df856df5c6df336df0a6de,
        0xe16deb96de906de686de406de186ddf06ddc86dda06dd786dd516dd296dd026d,
        0xcdb6dcb46dc8d6dc666dc3f6dc196dbf26dbcc6dba56db7f6db596db336db0d6,
        0xdae86dac26da9d6da776da526da2d6da086d9e36d9be6d9996d9746d9506d92b,
        0x6d9076d8e26d8be6d89a6d8766d8526d82f6d80b6d7e76d7c46d7a16d77d6d75,
        0xa6d7376d7146d6f16d6cf6d6ac6d6896d6676d6456d6226d6006d5de6d5bc6d5,
        0x9a6d5786d5576d5356d5136d4f26d4d16d4af6d48e6d46d6d44c6d42b6d40b6d,
        0x3ea6d3c96d3a96d3886d3686d3486d3286d3086d2e86d2c86d2a86d2886d2686,
        0xd2496d2296d20a6d1eb6d1cc6d1ad6d18e6d16f6d1506d1316d1126d0f46d0d5,
        0x6d0b76d0986d07a6d05c6d03e6d0206d0026cfe46cfc66cfa96cf8b6cf6d6cf5,
        0x06cf336cf156cef86cedb6cebe6cea16ce846ce676ce4b6ce2e6ce116cdf56cd,
        0xd86cdbc6cda06cd846cd686cd4b6cd306cd146ccf86ccdc6ccc06cca56cc896c,
        0xc6e6cc536cc376cc1c6cc016cbe66cbcb6cbb06cb956cb7b6cb606cb456cb2b6,
        0xcb106caf66cadc6cac16caa76ca8d6ca736ca596ca3f6ca266ca0c6c9f26c9d9,
        0x6c9bf6c9a66c98c6c9736c95a6c9406c9276c90e6c8f56c8dd6c8c46c8ab6c89,
        0x26c87a6c8616c8496c8306c8186c8006c7e76c7cf6c7b76c79f6c7876c76f6c7,
        0x586c7406c7286c7116c6f96c6e26c6ca6c6b36c69c6c6846c66d6c6566c63f6c,
        0x6286c6116c5fb6c5e46c5cd6c5b76c5a06c58a6c5736c55d6c5466c5306c51a6,
        0xc5046c4ee6c4d86c4c26c4ac6c4966c4816c46b6c4556c4406c42a6c4156c400,
        0x6c3ea6c3d56c3c06c3ab6c3966c3816c36c6c3576c3426c32e6c3196c3046c2f,
        0x06c2db6c2c76c2b26c29e6c28a6c2766c2626c24e6c23a6c2266c2126c1fe6c1,
        0xea6c1d66c1c36c1af6c19c6c1886c1756c1616c14e6c13b6c1286c1156c1026c,
        0x0ef6c0dc6c0c96c0b66c0a36c0916c07e6c06b6c0596c0466c0346c0226c00f6,
        0xbffd6bfeb6bfd96bfc76bfb56bfa36bf916bf7f6bf6d6bf5b6bf4a6bf386bf27,
        0x6bf156bf046bef26bee16bed06bebe6bead6be9c6be8b6be7a6be696be586be4,
        0x76be376be266be156be056bdf46bde46bdd36bdc36bdb36bda26bd926bd826bd,
        0x726bd626bd526bd426bd326bd226bd126bd036bcf36bce36bcd46bcc46bcb56b,
        0xca56bc966bc876bc786bc686bc596bc4a6bc3b6bc2c6bc1d6bc0f6bc006bbf16,
        0xbbe26bbd46bbc56bbb76bba86bb9a6bb8b6bb7d6bb6f6bb616bb526bb446bb36,
        0x6bb286bb1a6bb0c6baff6baf16bae36bad56bac86baba6baad6ba9f6ba926ba8,
        0x56ba776ba6a6ba5d6ba506ba436ba366ba296ba1c6ba0f6ba026b9f56b9e86b9,
        0xdc6b9cf6b9c36b9b66b9aa6b99d6b9916b9856b9786b96c6b9606b9546b9486b,
        0x93c6b9306b9246b9186b90c6b9016b8f56b8e96b8de6b8d26b8c76b8bc6b8b06,
        0xb8a56b89a6b88e6b8836b8786b86d6b8626b8576b84c6b8426b8376b82c6b821,
        0x6b8176b80c6b8026b7f76b7ed6b7e26b7d86b7ce6b7c46b7b96b7af6b7a56b79,
        0xb6b7916b7876b77e6b7746b76a6b7606b7576b74d6b7446b73a6b7316b7276b7,
        0x1e6b7156b70c6b7026b6f96b6f06b6e76b6de6b6d56b6cd6b6c46b6bb6b6b26b,
        0x6aa6b6a16b6996b6906b6886b67f6b6776b66f6b6676b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6276b61f6b6176b6106b6086b6006b5f96b5f26b5ea6b5e3,
        0x6b5dc6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59d6b5966b58f6b58,
        0x96b5826b57b6b5756b56f6b5686b5626b55c6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52c6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4fa6b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49f6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40e6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bfe97bf8d7bed97bdd27bc807baf17b92a7b7367b5217b2f17b0ac7ae5c7ac0,
        0x67a9ac7a7517a4fb7a2ab7a06279e2279beb799bd7979c79585793787917578f,
        0x7e78d9278baf789d778809786447848a782d87812f77f8f77df777c6877ae077,
        0x95f777e67767477509773a577247770ef76f9d76e5276d0c76bcb76a8f769597,
        0x6828766fb765d4764b07639276277761617604f75f4075e3675d2f75c2c75b2d,
        0x75a3175938758437575175662755767548c753a6752c3751e2751047502974f5,
        0x074e7a74da674cd574c0674b3974a6f749a6748e07481c7475a7469a745dc745,
        0x2074466743ae742f7742427418f740de7402f73f8173ed573e2a73d8173cd973,
        0xc3373b8f73aec73a4a739aa7390b7386d737d1737367369d736057356e734d87,
        0x3443733b07331e7328d731fd7316e730e07305472fc872f3e72eb472e2c72da4,
        0x72d1e72c9972c1472b9172b0e72a8d72a0c7298c7290d7288f72812727967271,
        0xa726a072626725ad72535724bd72447723d17235c722e772274722017218f721,
        0x1d720ad7203d71fcd71f5f71ef171e8371e1771dab71d3f71cd471c6a71c0171,
        0xb9871b3071ac871a61719fb719957192f718cb7186671803717a07173d716db7,
        0x167a71619715b871559714f97149a7143c713de7138171324712c77126b71210,
        0x711b57115a71100710a77104e70ff570f9d70f4570eed70e9770e4070dea70d9,
        0x470d3f70cea70c9670c4270bee70b9b70b4870af570aa370a5170a00709af709,
        0x5f7090e708bf7086f70820707d17078370735706e77069a7064d70600705b470,
        0x5687051c704d1704867043b703f1703a77035d70314702cb7028270239701f17,
        0x01a9701627011a700d37008d70046700006ffba6ff756ff306feeb6fea66fe62,
        0x6fe1e6fdda6fd966fd536fd106fccd6fc8b6fc486fc066fbc56fb836fb426fb0,
        0x16fac06fa806fa406fa006f9c06f9806f9416f9026f8c36f8856f8476f8096f7,
        0xcb6f78d6f7506f7136f6d66f6996f65d6f6206f5e46f5a96f56d6f5326f4f76f,
        0x4bc6f4816f4466f40c6f3d26f3986f35f6f3256f2ec6f2b36f27a6f2416f2096,
        0xf1d16f1986f1616f1296f0f16f0ba6f0836f04c6f0156efdf6efa96ef726ef3d,
        0x6ef076eed16ee9c6ee666ee316edfd6edc86ed936ed5f6ed2b6ecf76ecc36ec8,
        0xf6ec5c6ec296ebf56ebc26eb906eb5d6eb2a6eaf86eac66ea946ea626ea316e9,
        0xff6e9ce6e99d6e96c6e93b6e90a6e8d96e8a96e8796e8496e8196e7e96e7b96e,
        0x78a6e75b6e72b6e6fc6e6cd6e69f6e6706e6426e6136e5e56e5b76e5896e55c6,
        0xe52e6e5016e4d36e4a66e4796e44c6e4206e3f36e3c66e39a6e36e6e3426e316,
        0x6e2ea6e2bf6e2936e2686e23c6e2116e1e66e1bb6e1916e1666e13b6e1116e0e,
        0x76e0bd6e0936e0696e03f6e0156dfec6dfc36df996df706df476df1e6def66de,
        0xcd6dea46de7c6de546de2c6de046dddc6ddb46dd8c6dd656dd3d6dd166dcee6d,
        0xcc76dca06dc796dc536dc2c6dc056dbdf6dbb96db926db6c6db466db206dafb6,
        0xdad56daaf6da8a6da646da3f6da1a6d9f56d9d06d9ab6d9866d9626d93d6d919,
        0x6d8f56d8d06d8ac6d8886d8646d8416d81d6d7f96d7d66d7b26d78f6d76c6d74,
        0x96d7266d7036d6e06d6bd6d69b6d6786d6566d6336d6116d5ef6d5cd6d5ab6d5,
        0x896d5676d5466d5246d5036d4e16d4c06d49f6d47e6d45d6d43c6d41b6d3fa6d,
        0x3da6d3b96d3996d3786d3586d3386d3186d2f86d2d86d2b86d2986d2786d2596,
        0xd2396d21a6d1fa6d1db6d1bc6d19d6d17e6d15f6d1406d1226d1036d0e46d0c6,
        0x6d0a86d0896d06b6d04d6d02f6d0116cff36cfd56cfb76cf9a6cf7c6cf5f6cf4,
        0x16cf246cf076ceea6cecc6ceaf6ce936ce766ce596ce3c6ce206ce036cde76cd,
        0xca6cdae6cd926cd766cd596cd3d6cd226cd066ccea6ccce6ccb36cc976cc7c6c,
        0xc606cc456cc2a6cc0f6cbf46cbd96cbbe6cba36cb886cb6d6cb536cb386cb1e6,
        0xcb036cae96cacf6cab46ca9a6ca806ca666ca4c6ca326ca196c9ff6c9e56c9cc,
        0x6c9b26c9996c9806c9666c94d6c9346c91b6c9026c8e96c8d06c8b76c89f6c88,
        0x66c86d6c8556c83c6c8246c80c6c7f46c7db6c7c36c7ab6c7936c77b6c7646c7,
        0x4c6c7346c71c6c7056c6ed6c6d66c6bf6c6a76c6906c6796c6626c64b6c6346c,
        0x61d6c6066c5ef6c5d86c5c26c5ab6c5956c57e6c5686c5526c53b6c5256c50f6,
        0xc4f96c4e36c4cd6c4b76c4a16c48c6c4766c4606c44b6c4356c4206c40a6c3f5,
        0x6c3e06c3cb6c3b56c3a06c38b6c3766c3626c34d6c3386c3236c30f6c2fa6c2e,
        0x56c2d16c2bd6c2a86c2946c2806c26c6c2586c2446c2306c21c6c2086c1f46c1,
        0xe06c1cd6c1b96c1a56c1926c17f6c16b6c1586c1456c1316c11e6c10b6c0f86c,
        0x0e56c0d26c0bf6c0ad6c09a6c0876c0756c0626c0506c03d6c02b6c0186c0066,
        0xbff46bfe26bfd06bfbe6bfac6bf9a6bf886bf766bf646bf536bf416bf2f6bf1e,
        0x6bf0c6befb6beea6bed86bec76beb66bea56be946be836be726be616be506be3,
        0xf6be2e6be1e6be0d6bdfc6bdec6bddb6bdcb6bdbb6bdaa6bd9a6bd8a6bd7a6bd,
        0x6a6bd5a6bd4a6bd3a6bd2a6bd1a6bd0b6bcfb6bceb6bcdc6bccc6bcbd6bcad6b,
        0xc9e6bc8f6bc7f6bc706bc616bc526bc436bc346bc256bc166bc076bbf86bbea6,
        0xbbdb6bbcc6bbbe6bbaf6bba16bb936bb846bb766bb686bb596bb4b6bb3d6bb2f,
        0x6bb216bb136bb066baf86baea6badc6bacf6bac16bab46baa66ba996ba8b6ba7,
        0xe6ba716ba636ba566ba496ba3c6ba2f6ba226ba156ba086b9fc6b9ef6b9e26b9,
        0xd56b9c96b9bc6b9b06b9a36b9976b98b6b97e6b9726b9666b95a6b94e6b9426b,
        0x9366b92a6b91e6b9126b9076b8fb6b8ef6b8e46b8d86b8cd6b8c16b8b66b8ab6,
        0xb89f6b8946b8896b87e6b8736b8686b85d6b8526b8476b83c6b8316b8276b81c,
        0x6b8116b8076b7fc6b7f26b7e86b7dd6b7d36b7c96b7bf6b7b46b7aa6b7a06b79,
        0x66b78c6b7836b7796b76f6b7656b75c6b7526b7486b73f6b7366b72c6b7236b7,
        0x196b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6bf6b6b76b6ae6b,
        0x6a56b69d6b6946b68c6b6846b67b6b6736b66b6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62b6b6236b61b6b6136b60c6b6046b5fd6b5f56b5ee6b5e76b5df,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a06b5996b5936b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5596b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5296b5236b51d6b5186b5126b50c6b5076b5026b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43f6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40b6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 208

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
        checkHeight grid (reachTick 141 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 208 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 208 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 208 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 208 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 208 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 208 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 208 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P208
