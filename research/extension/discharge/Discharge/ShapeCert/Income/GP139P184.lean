import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffd75ff475fe675fd175fb775f9875f7275f4875f1775ee275ea775e6,
        0x775e2375dd975d8a75d3875ce075c8575c2575bc175b5a75aef75a8075a0e759,
        0x9875920758a575827757a6757237569d756167558c7550075473753e37535375,
        0x2c17522d75198751027506b74fd474f3b74ea274e0774d6d74cd274c3674b9a7,
        0x4afe74a61749c5749287488b747ee74751746b4746177457b744df74443743a7,
        0x7430b74270741d57413b740a17400873f6f73ed673e3e73da673d0f73c7973be,
        0x373b4e73ab973a2573991738fe7386c737db73749736b97362a7359a7350c734,
        0x7f733f273365732da7324f731c47313b730b27302a72fa272f1b72e9572e1072,
        0xd8b72d0772c8372c0072b7e72afd72a7c729fc7297d728fe7288072802727867,
        0x27097268e72613725997251f724a67242e723b67233f722c972253721de72169,
        0x720f5720827200f71f9d71f2b71eba71e4a71dda71d6b71cfc71c8e71c2071bb,
        0x371b4771adb71a6f71a047199a71930718c77185e717f67178e71727716c0716,
        0x5a715f47158f7152b714c671463713ff7139d7133a712d97127771216711b671,
        0x156710f6710977103970fdb70f7d70f2070ec370e6670e0a70daf70d5470cf97,
        0x0c9e70c4570beb70b9270b3970ae170a8970a32709db709847092d708d770882,
        0x7082d707d8707837072f706dc7068870635705e3705907053e704ed7049c7044,
        0xb703fa703aa7035a7030b702bb7026d7021e701d07018270134700e77009a700,
        0x4e700016ffb56ff6a6ff1e6fed36fe896fe3e6fdf46fdaa6fd616fd176fcce6f,
        0xc866fc3d6fbf56fbad6fb666fb1e6fad76fa916fa4a6fa046f9be6f9796f9336,
        0xf8ee6f8a96f8656f8206f7dc6f7996f7556f7126f6cf6f68c6f6496f6076f5c5,
        0x6f5836f5426f5006f4bf6f47f6f43e6f3fe6f3bd6f37e6f33e6f2fe6f2bf6f28,
        0x06f2426f2036f1c56f1876f1496f10b6f0ce6f0916f0546f0176efda6ef9e6ef,
        0x626ef266eeea6eeaf6ee736ee386edfd6edc36ed886ed4e6ed146ecda6eca06e,
        0xc676ec2e6ebf46ebbb6eb836eb4a6eb126eada6eaa26ea6a6ea326e9fb6e9c46,
        0xe98d6e9566e91f6e8e96e8b26e87c6e8466e8116e7db6e7a66e7706e73b6e706,
        0x6e6d26e69d6e6696e6346e6006e5cc6e5996e5656e5326e4ff6e4cb6e4996e46,
        0x66e4336e4016e3cf6e39c6e36a6e3396e3076e2d66e2a46e2736e2426e2116e1,
        0xe06e1b06e17f6e14f6e11f6e0ef6e0bf6e0906e0606e0316e0016dfd26dfa36d,
        0xf756df466df176dee96debb6de8d6de5f6de316de036ddd66dda86dd7b6dd4e6,
        0xdd216dcf46dcc76dc9a6dc6e6dc426dc156dbe96dbbd6db926db666db3a6db0f,
        0x6dae36dab86da8d6da626da376da0d6d9e26d9b86d98e6d9636d9396d90f6d8e,
        0x56d8bc6d8926d8696d83f6d8166d7ed6d7c46d79b6d7726d74a6d7216d6f96d6,
        0xd16d6a86d6806d6586d6316d6096d5e16d5ba6d5926d56b6d5446d51d6d4f66d,
        0x4cf6d4a86d4826d45b6d4356d40f6d3e96d3c26d39c6d3776d3516d32b6d3066,
        0xd2e06d2bb6d2966d2716d24c6d2276d2026d1dd6d1b96d1946d1706d14b6d127,
        0x6d1036d0df6d0bb6d0976d0746d0506d02c6d0096cfe66cfc26cf9f6cf7c6cf5,
        0x96cf376cf146cef16cecf6ceac6ce8a6ce686ce456ce236ce016cddf6cdbe6cd,
        0x9c6cd7a6cd596cd376cd166ccf56ccd46ccb36cc926cc716cc506cc2f6cc0e6c,
        0xbee6cbce6cbad6cb8d6cb6d6cb4d6cb2d6cb0d6caed6cacd6caad6ca8e6ca6e6,
        0xca4f6ca306ca106c9f16c9d26c9b36c9946c9756c9576c9386c9196c8fb6c8dd,
        0x6c8be6c8a06c8826c8646c8466c8286c80a6c7ec6c7cf6c7b16c7936c7766c75,
        0x96c73b6c71e6c7016c6e46c6c76c6aa6c68d6c6716c6546c6376c61b6c5fe6c5,
        0xe26c5c66c5aa6c58e6c5726c5566c53a6c51e6c5026c4e66c4cb6c4af6c4946c,
        0x4796c45d6c4426c4276c40c6c3f16c3d66c3bb6c3a06c3866c36b6c3506c3366,
        0xc31b6c3016c2e76c2cd6c2b36c2986c27f6c2656c24b6c2316c2176c1fe6c1e4,
        0x6c1cb6c1b16c1986c17f6c1656c14c6c1336c11a6c1016c0e86c0cf6c0b76c09,
        0xe6c0856c06d6c0546c03c6c0246c00c6bff36bfdb6bfc36bfab6bf936bf7b6bf,
        0x646bf4c6bf346bf1d6bf056beee6bed66bebf6bea86be906be796be626be4b6b,
        0xe346be1d6be076bdf06bdd96bdc26bdac6bd956bd7f6bd696bd526bd3c6bd266,
        0xbd106bcfa6bce46bcce6bcb86bca26bc8c6bc776bc616bc4c6bc366bc216bc0b,
        0x6bbf66bbe16bbcc6bbb76bba16bb8c6bb786bb636bb4e6bb396bb246bb106baf,
        0xb6bae76bad26babe6baaa6ba956ba816ba6d6ba596ba456ba316ba1d6ba096b9,
        0xf56b9e26b9ce6b9ba6b9a76b9936b9806b96c6b9596b9466b9336b9206b90c6b,
        0x8f96b8e66b8d46b8c16b8ae6b89b6b8886b8766b8636b8516b83e6b82c6b81a6,
        0xb8076b7f56b7e36b7d16b7bf6b7ad6b79b6b7896b7776b7656b7546b7426b731,
        0x6b71f6b70d6b6fc6b6eb6b6d96b6c86b6b76b6a66b6956b6846b6736b6626b65,
        0x16b6406b62f6b61f6b60e6b5fd6b5ed6b5dc6b5cc6b5bc6b5ab6b59b6b58b6b5,
        0x7b6b56b6b55b6b54b6b53b6b52b6b51b6b50b6b4fc6b4ec6b4dc6b4cd6b4bd6b,
        0x4ae6b49e6b48f6b4806b4716b4626b4526b4436b4346b4256b4176b4086b3f96,
        0xb3ea6b3db6b3cd6b3be6b3b06b3a16b3936b3856b3766b3686b35a6b34c6b33e,
        0x6b3306b3226b3146b3066b2f86b2ea6b2dc6b2cf6b2c16b2b46b2a66b2996b28,
        0xb6b27e6b2716b2636b2566b2496b23c6b22f6b2226b2156b2086b1fb6b1ef6b1,
        0xe26b1d56b1c96b1bc6b1b06b1a36b1976b18a6b17e6b1726b1666b15a6b14e6b,
        0x1416b1366b12a6b11e6b1126b1066b0fa6b0ef6b0e36b0d86b0cc6b0c16b0b56,
        0xb0aa6b09f6b0936b0886b07d6b0726b0676b05c6b0516b0466b03b6b0316b026,
        0x6b01b6b0116b0066affc6aff16afe76afdc6afd26afc86afbe6afb36afa96af9,
        0xf6af956af8b6af826af786af6e6af646af5b6af516af476af3e6af346af2b6af,
        0x226af186af0f6af066aefd6aef46aeeb6aee26aed96aed06aec76aebe6aeb56a,
        0xead6aea46ae9c6ae936ae8b6ae826ae7a6ae726ae696ae616ae596ae516ae496,
        0xae416ae396ae316ae296ae216ae1a6ae126ae0a6ae036adfb6adf46adec6ade5,
        0x6adde6add76adcf6adc86adc16adba6adb36adac6ada56ad9e6ad986ad916ad8,
        0xa6ad846ad7d6ad776ad706ad6a6ad646ad5d6ad576ad516ad4b6ad456ad3f6ad,
        0x396ad336ad2d6ad276ad216ad1c6ad166ad106ad0b6ad056ad006acfb6acf56a,
        0xcf06aceb6ace66ace16acdc6acd76acd26accd6acc86acc36acbf6acba6acb56,
        0xacb16acac6aca86aca46ac9f6ac9b6ac976ac936ac8f6ac8b6ac876ac836ac7f,
        0x6ac7b6ac776ac746ac706ac6c6ac696ac656ac626ac5f6ac5b6ac586ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac406ac3d6ac3b6ac386ac366ac336ac316ac,
        0x2e6ac2c6ac2a6ac286ac256ac236ac216ac1f6ac1d6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75fff75ff975fed75fdb75fc475fa775f8575f5d75f2f75efd75ec475e8775e4,
        0x575dfe75db275d6175d0c75cb275c5575bf375b8d75b2475ab775a47759d3759,
        0x5c758e275866757e675764756e075659755d075546754b97542b7539b7530975,
        0x277751e27514d750b77501f74f8774eee74e5474dba74d1f74c8474be874b4c7,
        0x4aaf74a1374976748d97483c7479f7470274665745c97452d74490743f474359,
        0x742be7422374188740ee7405473fbb73f2273e8a73df273d5b73cc473c2e73b9,
        0x873b0373a6f739db73948738b573823737927370173671735e273553734c5734,
        0x38733ab7331f73294732097317f730f67306d72fe672f5e72ed872e5272dcd72,
        0xd4872cc572c4272bbf72b3d72abc72a3c729bc7293d728bf72841727c4727477,
        0x26cb72650725d67255c724e37246a723f27237b723047228e72218721a37212f,
        0x720bc7204871fd671f6471ef371e8271e1271da271d3371cc571c5771bea71b7,
        0xd71b1171aa571a3a719cf71965718fb718927182a717c27175b716f47168d716,
        0x27715c27155d714f87149471431713ce7136b71309712a871247711e67118671,
        0x126710c7710687100a70fac70f4e70ef170e9470e3870ddc70d8170d2670ccc7,
        0x0c7170c1870bbe70b6670b0d70ab570a5d70a06709af7095970902708ad70857,
        0x70802707ae7075970705706b27065f7060c705b97056770516704c4704737042,
        0x2703d27038270332702e37029470245701f7701a97015b7010e700c170074700,
        0x286ffdb6ff906ff446fef96feae6fe636fe196fdcf6fd856fd3c6fcf36fcaa6f,
        0xc616fc196fbd16fb896fb426fafb6fab46fa6d6fa276f9e16f99b6f9566f9116,
        0xf8cc6f8876f8436f7fe6f7ba6f7776f7336f6f06f6ad6f66b6f6286f5e66f5a4,
        0x6f5626f5216f4e06f49f6f45e6f41e6f3dd6f39d6f35e6f31e6f2df6f2a06f26,
        0x16f2226f1e46f1a66f1686f12a6f0ec6f0af6f0726f0356eff96efbc6ef806ef,
        0x446ef086eecc6ee916ee566ee1b6ede06eda56ed6b6ed316ecf76ecbd6ec846e,
        0xc4a6ec116ebd86eb9f6eb666eb2e6eaf66eabe6ea866ea4e6ea176e9df6e9a86,
        0xe9716e93b6e9046e8ce6e8976e8616e82b6e7f66e7c06e78b6e7566e7216e6ec,
        0x6e6b76e6836e64f6e61a6e5e66e5b36e57f6e54b6e5186e4e56e4b26e47f6e44,
        0xc6e41a6e3e86e3b56e3836e3526e3206e2ee6e2bd6e28c6e25a6e22a6e1f96e1,
        0xc86e1986e1676e1376e1076e0d76e0a76e0786e0486e0196dfea6dfbb6df8c6d,
        0xf5d6df2f6df006ded26dea46de766de486de1a6ddec6ddbf6dd916dd646dd376,
        0xdd0a6dcdd6dcb16dc846dc586dc2b6dbff6dbd36dba76db7c6db506db246daf9,
        0x6dace6daa36da786da4d6da226d9f86d9cd6d9a36d9786d94e6d9246d8fa6d8d,
        0x16d8a76d87d6d8546d82b6d8026d7d96d7b06d7876d75e6d7366d70d6d6e56d6,
        0xbd6d6946d66c6d6456d61d6d5f56d5ce6d5a66d57f6d5586d5306d5096d4e36d,
        0x4bc6d4956d46f6d4486d4226d3fc6d3d56d3af6d38a6d3646d33e6d3186d2f36,
        0xd2ce6d2a86d2836d25e6d2396d2146d1ef6d1cb6d1a66d1826d15d6d1396d115,
        0x6d0f16d0cd6d0a96d0856d0626d03e6d01b6cff76cfd46cfb16cf8e6cf6b6cf4,
        0x86cf256cf026cee06cebd6ce9b6ce796ce566ce346ce126cdf06cdcf6cdad6cd,
        0x8b6cd6a6cd486cd276cd056cce46ccc36cca26cc816cc606cc3f6cc1f6cbfe6c,
        0xbde6cbbd6cb9d6cb7d6cb5d6cb3d6cb1d6cafd6cadd6cabd6ca9e6ca7e6ca5f6,
        0xca3f6ca206ca016c9e26c9c36c9a46c9856c9666c9476c9296c90a6c8ec6c8cd,
        0x6c8af6c8916c8736c8556c8376c8196c7fb6c7dd6c7c06c7a26c7856c7676c74,
        0xa6c72d6c7106c6f36c6d66c6b96c69c6c67f6c6626c6466c6296c60d6c5f06c5,
        0xd46c5b86c59c6c5806c5646c5486c52c6c5106c4f46c4d96c4bd6c4a26c4866c,
        0x46b6c4506c4346c4196c3fe6c3e36c3c86c3ae6c3936c3786c35e6c3436c3296,
        0xc30e6c2f46c2da6c2c06c2a66c28b6c2726c2586c23e6c2246c20a6c1f16c1d7,
        0x6c1be6c1a46c18b6c1726c1596c1406c1276c10e6c0f56c0dc6c0c36c0aa6c09,
        0x26c0796c0616c0486c0306c0186bfff6bfe76bfcf6bfb76bf9f6bf876bf6f6bf,
        0x586bf406bf286bf116bef96bee26becb6beb36be9c6be856be6e6be576be406b,
        0xe296be126bdfb6bde46bdce6bdb76bda16bd8a6bd746bd5d6bd476bd316bd1b6,
        0xbd056bcef6bcd96bcc36bcad6bc976bc826bc6c6bc566bc416bc2b6bc166bc01,
        0x6bbeb6bbd66bbc16bbac6bb976bb826bb6d6bb586bb436bb2f6bb1a6bb066baf,
        0x16badc6bac86bab46ba9f6ba8b6ba776ba636ba4f6ba3b6ba276ba136b9ff6b9,
        0xeb6b9d86b9c46b9b16b99d6b98a6b9766b9636b94f6b93c6b9296b9166b9036b,
        0x8f06b8dd6b8ca6b8b76b8a56b8926b87f6b86d6b85a6b8486b8356b8236b8106,
        0xb7fe6b7ec6b7da6b7c86b7b66b7a46b7926b7806b76e6b75d6b74b6b7396b728,
        0x6b7166b7056b6f36b6e26b6d16b6c06b6ae6b69d6b68c6b67b6b66a6b6596b64,
        0x96b6386b6276b6166b6066b5f56b5e56b5d46b5c46b5b46b5a36b5936b5836b5,
        0x736b5636b5536b5436b5336b5236b5136b5036b4f46b4e46b4d56b4c56b4b66b,
        0x4a66b4976b4886b4786b4696b45a6b44b6b43c6b42d6b41e6b40f6b4006b3f26,
        0xb3e36b3d46b3c66b3b76b3a96b39a6b38c6b37d6b36f6b3616b3536b3456b337,
        0x6b3296b31b6b30d6b2ff6b2f16b2e36b2d66b2c86b2ba6b2ad6b29f6b2926b28,
        0x56b2776b26a6b25d6b2506b2436b2356b2286b21c6b20f6b2026b1f56b1e86b1,
        0xdc6b1cf6b1c26b1b66b1a96b19d6b1916b1846b1786b16c6b1606b1546b1486b,
        0x13c6b1306b1246b1186b10c6b1006b0f56b0e96b0dd6b0d26b0c66b0bb6b0b06,
        0xb0a46b0996b08e6b0836b0786b06c6b0616b0576b04c6b0416b0366b02b6b021,
        0x6b0166b00b6b0016aff66afec6afe26afd76afcd6afc36afb96afae6afa46af9,
        0xa6af906af866af7d6af736af696af5f6af566af4c6af436af396af306af266af,
        0x1d6af146af0a6af016aef86aeef6aee66aedd6aed46aecb6aec36aeba6aeb16a,
        0xea86aea06ae976ae8f6ae866ae7e6ae766ae6d6ae656ae5d6ae556ae4d6ae456,
        0xae3d6ae356ae2d6ae256ae1e6ae166ae0e6ae076adff6adf86adf06ade96ade1,
        0x6adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9b6ad946ad8e6ad8,
        0x76ad806ad7a6ad736ad6d6ad676ad606ad5a6ad546ad4e6ad486ad426ad3c6ad,
        0x366ad306ad2a6ad246ad1f6ad196ad136ad0e6ad086ad036acfd6acf86acf36a,
        0xcee6ace86ace36acde6acd96acd46accf6accb6acc66acc16acbc6acb86acb36,
        0xacaf6acaa6aca66aca16ac9d6ac996ac956ac916ac8d6ac896ac856ac816ac7d,
        0x6ac796ac756ac726ac6e6ac6b6ac676ac646ac606ac5d6ac5a6ac566ac536ac5,
        0x06ac4d6ac4a6ac476ac446ac426ac3f6ac3c6ac396ac376ac346ac326ac2f6ac,
        0x2d6ac2b6ac296ac266ac246ac226ac206ac1e6ac1c6ac1b6ac196ac176ac166a,
        0xc146ac126ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 184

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
        checkHeight grid (reachTick 139 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 139 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 139 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 184 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 184 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 184 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P184
