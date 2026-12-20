import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7ce7c73c7c64d7c50b7c37f7c1bc7bfbf7bd9f7bb607b90b7b6a77b43,
        0xe7b1d17af647acf97aa987a83d7a5ed7a3a77a16b79f3b79d1879aff798f1796,
        0xf0794fa7930f7912f78f5878d8c78bcb78a1378864786c0785227838e7820278,
        0x07d77f0177d8b77c1d77ab577955777fa776a67755877410772cd77190770577,
        0x6f2576df776cce76ba976a897696e7685776744766347652a764227631f7621f,
        0x761227602975f3375e4175d5175c6575b7c75a95759b2758d1757f3757187563,
        0xf7556975495753c4752f5752297515e7509674fd074f0c74e4b74d8b74ccd74c,
        0x1274b5874aa0749ea7493574883747d27472374675745c97451f74476743cf74,
        0x32a74286741e374142740a27400473f6773ecb73e3173d9873d0073c6a73bd47,
        0x3b4073aae73a1c7398c738fc7386e737e173755736ca73640735b77352f734a9,
        0x734237339e7331a73297732157319473114730957301772f9972f1d72ea172e2,
        0x672dac72d3372cbb72c4372bcc72b5672ae172a6d729f97298672914728a2728,
        0x31727c172752726e372675726087259b7252f724c472459723ef723857231c72,
        0x2b47224c721e57217f72119720b47204f71feb71f8771f2471ec271e6071dff7,
        0x1d9e71d3d71cde71c7e71c2071bc171b6471b0671aaa71a4d719f1719967193b,
        0x718e1718877182e717d57177c71724716cc716757161e715c8715727151c714c,
        0x7714737141e713ca7137771324712d17127f7122d711db7118a7113a710e9710,
        0x997104a70ffa70fab70f5d70f0f70ec170e7370e2670dda70d8d70d4170cf570,
        0xcaa70c5f70c1470bc970b7f70b3670aec70aa370a5a70a12709c9709817093a7,
        0x08f2708ab708657081e707d8707927074d70707706c37067e70639705f5705b1,
        0x7056e7052a704e7704a57046270420703de7039c7035b7031a702d9702987025,
        0x770217701d7701987015870119700da7009b7005d7001f6ffe16ffa36ff656ff,
        0x286feeb6feae6fe716fe356fdf96fdbd6fd816fd466fd0a6fccf6fc946fc5a6f,
        0xc1f6fbe56fbab6fb716fb386fafe6fac56fa8c6fa536fa1b6f9e26f9aa6f9726,
        0xf93a6f9036f8cb6f8946f85d6f8266f7f06f7b96f7836f74d6f7176f6e26f6ac,
        0x6f6776f6426f60d6f5d86f5a36f56f6f53b6f5076f4d36f49f6f46b6f4386f40,
        0x56f3d26f39f6f36c6f33a6f3076f2d56f2a36f2716f2406f20e6f1dd6f1ab6f1,
        0x7a6f1496f1196f0e86f0b86f0876f0576f0276eff86efc86ef986ef696ef3a6e,
        0xf0b6eedc6eead6ee7f6ee506ee226edf46edc66ed986ed6a6ed3c6ed0f6ece26,
        0xecb46ec876ec5b6ec2e6ec016ebd56eba86eb7c6eb506eb246eaf86eacd6eaa1,
        0x6ea766ea4b6ea1f6e9f46e9ca6e99f6e9746e94a6e91f6e8f56e8cb6e8a16e87,
        0x76e84d6e8246e7fa6e7d16e7a86e77f6e7566e72d6e7046e6dc6e6b36e68b6e6,
        0x626e63a6e6126e5ea6e5c36e59b6e5736e54c6e5256e4fd6e4d66e4af6e4886e,
        0x4626e43b6e4146e3ee6e3c86e3a26e37b6e3556e3306e30a6e2e46e2bf6e2996,
        0xe2746e24f6e22a6e2056e1e06e1bb6e1966e1726e14d6e1296e1046e0e06e0bc,
        0x6e0986e0746e0516e02d6e0096dfe66dfc36df9f6df7c6df596df366df136def,
        0x06dece6deab6de896de666de446de226de006ddde6ddbc6dd9a6dd786dd576dd,
        0x356dd146dcf36dcd16dcb06dc8f6dc6e6dc4d6dc2c6dc0c6dbeb6dbcb6dbaa6d,
        0xb8a6db6a6db4a6db296db096daea6daca6daaa6da8a6da6b6da4b6da2c6da0d6,
        0xd9ee6d9cf6d9b06d9916d9726d9536d9346d9166d8f76d8d96d8ba6d89c6d87e,
        0x6d8606d8426d8246d8066d7e86d7cb6d7ad6d7906d7726d7556d7386d71a6d6f,
        0xd6d6e06d6c36d6a66d68a6d66d6d6506d6346d6176d5fb6d5de6d5c26d5a66d5,
        0x8a6d56e6d5526d5366d51a6d4ff6d4e36d4c76d4ac6d4916d4756d45a6d43f6d,
        0x4246d4096d3ee6d3d36d3b86d39d6d3836d3686d34e6d3336d3196d2fe6d2e46,
        0xd2ca6d2b06d2966d27c6d2626d2486d22f6d2156d1fb6d1e26d1c96d1af6d196,
        0x6d17d6d1636d14a6d1316d1186d1006d0e76d0ce6d0b56d09d6d0846d06c6d05,
        0x36d03b6d0236d00b6cff26cfda6cfc26cfaa6cf936cf7b6cf636cf4b6cf346cf,
        0x1c6cf056ceee6ced66cebf6cea86ce916ce7a6ce636ce4c6ce356ce1e6ce076c,
        0xdf16cdda6cdc36cdad6cd966cd806cd6a6cd546cd3d6cd276cd116ccfb6cce56,
        0xccd06ccba6cca46cc8e6cc796cc636cc4e6cc386cc236cc0e6cbf96cbe36cbce,
        0x6cbb96cba46cb8f6cb7b6cb666cb516cb3c6cb286cb136caff6caea6cad66cac,
        0x26caad6ca996ca856ca716ca5d6ca496ca356ca216ca0e6c9fa6c9e66c9d36c9,
        0xbf6c9ac6c9986c9856c9726c95e6c94b6c9386c9256c9126c8ff6c8ec6c8d96c,
        0x8c76c8b46c8a16c88f6c87c6c86a6c8576c8456c8336c8206c80e6c7fc6c7ea6,
        0xc7d86c7c66c7b46c7a26c7906c77f6c76d6c75b6c74a6c7386c7276c7156c704,
        0x6c6f36c6e16c6d06c6bf6c6ae6c69d6c68c6c67b6c66a6c65a6c6496c6386c62,
        0x86c6176c6066c5f66c5e66c5d56c5c56c5b56c5a56c5946c5846c5746c5646c5,
        0x546c5456c5356c5256c5156c5066c4f66c4e76c4d76c4c86c4b86c4a96c49a6c,
        0x48b6c47b6c46c6c45d6c44e6c43f6c4306c4226c4136c4046c3f56c3e76c3d86,
        0xc3ca6c3bb6c3ad6c39f6c3906c3826c3746c3666c3586c34a6c33c6c32e6c320,
        0x6c3126c3046c2f66c2e96c2db6c2ce6c2c06c2b36c2a56c2986c28b6c27d6c27,
        0x06c2636c2566c2496c23c6c22f6c2226c2156c2096c1fc6c1ef6c1e36c1d66c1,
        0xc96c1bd6c1b16c1a46c1986c18c6c17f6c1736c1676c15b6c14f6c1436c1376c,
        0x12c6c1206c1146c1086c0fd6c0f16c0e66c0da6c0cf6c0c36c0b86c0ad6c0a26,
        0xc0966c08b6c0806c0756c06a6c05f6c0546c04a6c03f6c0346c02a6c01f6c014,
        0x6c00a6bfff6bff56bfeb6bfe06bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf9,
        0x06bf866bf7c6bf736bf696bf5f6bf566bf4c6bf436bf396bf306bf276bf1e6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becd6bec46bebb6beb26beaa6b,
        0xea16be996be906be886be806be776be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be286be206be186be116be096be026bdfa6bdf36bdeb6bde46bddd,
        0x6bdd66bdcf6bdc86bdc16bdba6bdb36bdac6bda56bd9e6bd986bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5e6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2e6bd286bd226bd1d6bd176bd116bd0c6bd066bd016bcfc6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bcaa6bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6b6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2e6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7e77c7857c6c47c5aa7c4437c29a7c0b97beaa7bc7a7ba307b7d37b56c7b30,
        0x17b0947ae297abc37a9657a7107a4c57a2847a04e79e2579c07799f4797ed795,
        0xf1794017921b7904078e6f78ca978aec789397878f785ee78455782c57813d77,
        0xfbd77e4477cd277b6777a03778a67774e775fd774b27736d7722d770f276fbd7,
        0x6e8c76d6176c3a76b18769fb768e1767cc766bb765ae764a57639f7629e7619f,
        0x760a575fad75eb975dc875cda75bf075b0875a23759417586275785756ab755d,
        0x4754ff7542c7535c7528e751c3750fa7503374f6e74eab74dea74d2c74c6f74b,
        0xb474afb74a447498f748db7482a7477a746cc7461f74574744ca744237437c74,
        0x2d77423474192740f27405373fb573f1973e7e73de473d4c73cb573c1f73b8a7,
        0x3af773a65739d373944738b5738277379b7370f73685735fb73573734ec73465,
        0x733e07335c732d973256731d573154730d47305672fd872f5b72edf72e6472de,
        0x972d6f72cf772c7f72c0872b9172b1b72aa772a33729bf7294d728db7286a727,
        0xf9727897271a726ac7263e725d172565724f97248e72424723ba72351722e872,
        0x28072219721b27214c720e6720817201d71fb971f5671ef371e9171e2f71dce7,
        0x1d6e71d0d71cae71c4f71bf071b9271b3571ad871a7b71a1f719c4719697190e,
        0x718b47185a71801717a871750716f8716a071649715f37159d71547714f27149,
        0xd71448713f4713a17134d712fa712a87125671204711b37116271111710c1710,
        0x717102270fd370f8470f3670ee870e9a70e4d70e0070db370d6770d1b70ccf70,
        0xc8470c3970bef70ba470b5a70b1170ac770a7e70a36709ed709a57095d709167,
        0x08cf7088870841707fb707b57076f7072a706e5706a07065c70617705d370590,
        0x7054c70509704c67048370441703ff703bd7037b7033a702f9702b8702787023,
        0x7701f7701b77017870139700f9700bb7007c7003e700006ffc26ff846ff476ff,
        0x096fecc6fe906fe536fe176fddb6fd9f6fd636fd286fced6fcb26fc776fc3c6f,
        0xc026fbc86fb8e6fb546fb1b6fae26faa96fa706fa376f9ff6f9c66f98e6f9566,
        0xf91f6f8e76f8b06f8796f8426f80b6f7d56f79e6f7686f7326f6fc6f6c76f691,
        0x6f65c6f6276f5f26f5be6f5896f5556f5216f4ed6f4b96f4856f4526f41e6f3e,
        0xb6f3b86f3866f3536f3206f2ee6f2bc6f28a6f2586f2276f1f56f1c46f1936f1,
        0x626f1316f1006f0d06f0a06f06f6f03f6f00f6efe06efb06ef816ef516ef226e,
        0xef36eec46ee966ee676ee396ee0b6eddd6edaf6ed816ed536ed266ecf86eccb6,
        0xec9e6ec716ec446ec176ebeb6ebbf6eb926eb666eb3a6eb0e6eae36eab76ea8b,
        0x6ea606ea356ea0a6e9df6e9b46e9896e95f6e9356e90a6e8e06e8b66e88c6e86,
        0x26e8396e80f6e7e66e7bc6e7936e76a6e7416e7186e6f06e6c76e69f6e6766e6,
        0x4e6e6266e5fe6e5d66e5af6e5876e5606e5386e5116e4ea6e4c36e49c6e4756e,
        0x44e6e4286e4016e3db6e3b56e38e6e3686e3426e31d6e2f76e2d16e2ac6e2876,
        0xe2616e23c6e2176e1f26e1cd6e1a86e1846e15f6e13b6e1176e0f26e0ce6e0aa,
        0x6e0866e0626e03f6e01b6dff86dfd46dfb16df8e6df6b6df486df256df026ded,
        0xf6debd6de9a6de786de556de336de116ddef6ddcd6ddab6dd896dd686dd466dd,
        0x256dd036dce26dcc16dca06dc7f6dc5e6dc3d6dc1c6dbfb6dbdb6dbba6db9a6d,
        0xb7a6db5a6db396db196dafa6dada6daba6da9a6da7b6da5b6da3c6da1c6d9fd6,
        0xd9de6d9bf6d9a06d9816d9626d9446d9256d9066d8e86d8ca6d8ab6d88d6d86f,
        0x6d8516d8336d8156d7f76d7da6d7bc6d79e6d7816d7636d7466d7296d70c6d6e,
        0xf6d6d26d6b56d6986d67b6d65f6d6426d6256d6096d5ed6d5d06d5b46d5986d5,
        0x7c6d5606d5446d5286d50d6d4f16d4d56d4ba6d49e6d4836d4686d44c6d4316d,
        0x4166d3fb6d3e06d3c56d3ab6d3906d3756d35b6d3406d3266d30c6d2f16d2d76,
        0xd2bd6d2a36d2896d26f6d2556d23c6d2226d2086d1ef6d1d56d1bc6d1a36d189,
        0x6d1706d1576d13e6d1256d10c6d0f36d0da6d0c26d0a96d0906d0786d0606d04,
        0x76d02f6d0176cfff6cfe66cfce6cfb66cf9f6cf876cf6f6cf576cf406cf286cf,
        0x116cef96cee26cecb6ceb36ce9c6ce856ce6e6ce576ce406ce296ce136cdfc6c,
        0xde56cdcf6cdb86cda26cd8b6cd756cd5f6cd496cd326cd1c6cd066ccf06ccdb6,
        0xccc56ccaf6cc996cc846cc6e6cc596cc436cc2e6cc186cc036cbee6cbd96cbc4,
        0x6cbaf6cb9a6cb856cb706cb5b6cb476cb326cb1e6cb096caf56cae06cacc6cab,
        0x86caa36ca8f6ca7b6ca676ca536ca3f6ca2b6ca186ca046c9f06c9dc6c9c96c9,
        0xb56c9a26c98f6c97b6c9686c9556c9426c92f6c91c6c9096c8f66c8e36c8d06c,
        0x8bd6c8ab6c8986c8856c8736c8606c84e6c83c6c8296c8176c8056c7f36c7e16,
        0xc7cf6c7bd6c7ab6c7996c7876c7766c7646c7526c7416c72f6c71e6c70d6c6fb,
        0x6c6ea6c6d96c6c86c6b76c6a66c6956c6846c6736c6626c6516c6416c6306c61,
        0xf6c60f6c5fe6c5ee6c5dd6c5cd6c5bd6c5ad6c59d6c58c6c57c6c56c6c55c6c5,
        0x4d6c53d6c52d6c51d6c50e6c4fe6c4ee6c4df6c4cf6c4c06c4b16c4a16c4926c,
        0x4836c4746c4656c4566c4476c4386c4296c41a6c40b6c3fd6c3ee6c3e06c3d16,
        0xc3c36c3b46c3a66c3976c3896c37b6c36d6c35f6c3516c3436c3356c3276c319,
        0x6c30b6c2fd6c2f06c2e26c2d46c2c76c2b96c2ac6c29f6c2916c2846c2776c26,
        0xa6c25d6c24f6c2426c2356c2296c21c6c20f6c2026c1f56c1e96c1dc6c1d06c1,
        0xc36c1b76c1aa6c19e6c1926c1866c1796c16d6c1616c1556c1496c13d6c1316c,
        0x1266c11a6c10e6c1036c0f76c0eb6c0e06c0d46c0c96c0be6c0b26c0a76c09c6,
        0xc0916c0866c07b6c0706c0656c05a6c04f6c0446c03a6c02f6c0246c01a6c00f,
        0x6c0056bffa6bff06bfe66bfdb6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xb6bf816bf786bf6e6bf646bf5b6bf516bf486bf3e6bf356bf2b6bf226bf196bf,
        0x106bf076befe6bef56beec6bee36beda6bed16bec86bebf6beb76beae6bea66b,
        0xe9d6be956be8c6be846be7c6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2b6be246be1c6be146be0d6be056bdfe6bdf76bdef6bde86bde16bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda26bd9b6bd946bd8e6bd876bd8,
        0x06bd7a6bd746bd6d6bd676bd616bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x316bd2b6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xcea6bce46bcdf6bcda6bcd66bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9b6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 210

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
        checkHeight grid (reachTick 143 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 210 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 210 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 210 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 210 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 210 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 210 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 210 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P210
