import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fb783ed783d5783b4783897835678319782d47828678230781d27816,
        0xd781007808c7801177f9077f0977e7c77dea77d5277cb677c1577b7077ac777a,
        0x1b7796c778b9778047774c77692775d6775187745977398772d6772137715077,
        0x08b76fc676f0176e3b76d7576cb076bea76b2576a5f7699b768d6768127674e7,
        0x668b765c9765087644776387762c87620a7614d7609075fd575f1b75e6275da9,
        0x75cf275c3c75b8775ad375a207596e758be7580e75760756b3756077555c754b,
        0x27540975361752bb7521575171750ce7502c74f8a74eeb74e4c74dae74d1174c,
        0x7674bdb74b4174aa974a117497b748e574851747be7472b7469a746097457a74,
        0x4eb7445d743d174345742ba74230741a77411f740987401173f8c73f0773e837,
        0x3e0073d7e73cfd73c7c73bfd73b7e73b0073a8273a067398a7390f738957381b,
        0x737a27372b736b37363d735c773552734dd73469733f67338473312732a17323,
        0x1731c173152730e3730757300872f9b72f2f72ec472e5972def72d8572d1c72c,
        0xb472c4c72be572b7e72b1872ab272a4d729e87298472921728be7285b727f972,
        0x79872737726d77267772617725b87255a724fc7249e72441723e5723897232d7,
        0x22d2722777221d721c37216a72111720b8720607200871fb171f5a71f0471eae,
        0x71e5871e0371dae71d5a71d0671cb271c5f71c0c71bba71b6871b1671ac571a7,
        0x471a23719d37198371933718e47189571847717f9717ab7175e71711716c4716,
        0x777162b715e07159471549714fe714b47146a71420713d67138d71344712fb71,
        0x2b37126b71223711dc711957114e71107710c17107b7103670ff070fab70f667,
        0x0f2270edd70e9970e5670e1270dcf70d8c70d4970d0770cc570c8370c4170c00,
        0x70bbf70b7e70b3d70afd70abc70a7d70a3d709fd709be7097f7094170902708c,
        0x470886708487080b707cd707907075370717706da7069e7066270626705eb705,
        0xaf7057470539704ff704c47048a7045070416703dc703a37036a70331702f870,
        0x2bf702877024f70217701df701a7701707013870101700ca700947005d700276,
        0xfff16ffbb6ff856ff4f6ff1a6fee56feb06fe7b6fe466fe126fddd6fda96fd75,
        0x6fd416fd0e6fcda6fca76fc746fc416fc0e6fbdb6fba96fb776fb446fb136fae,
        0x16faaf6fa7e6fa4c6fa1b6f9ea6f9b96f9896f9586f9286f8f76f8c76f8976f8,
        0x686f8386f8096f7d96f7aa6f77b6f74c6f71d6f6ef6f6c06f6926f6646f6366f,
        0x6086f5da6f5ad6f57f6f5526f5256f4f86f4cb6f49e6f4726f4456f4196f3ed6,
        0xf3c16f3956f3696f33d6f3126f2e66f2bb6f2906f2656f23a6f20f6f1e56f1ba,
        0x6f1906f1666f13c6f1126f0e86f0be6f0946f06b6f0426f0186efef6efc66ef9,
        0xd6ef756ef4c6ef236eefb6eed36eeab6ee836ee5b6ee336ee0b6ede46edbc6ed,
        0x956ed6e6ed466ed1f6ecf96ecd26ecab6ec856ec5e6ec386ec126ebeb6ebc56e,
        0xba06eb7a6eb546eb2f6eb096eae46eabe6ea996ea746ea4f6ea2b6ea066e9e16,
        0xe9bd6e9986e9746e9506e92c6e9086e8e46e8c06e89c6e8796e8556e8326e80e,
        0x6e7eb6e7c86e7a56e7826e75f6e73d6e71a6e6f86e6d56e6b36e6916e66f6e64,
        0xc6e62b6e6096e5e76e5c56e5a46e5826e5616e5406e51e6e4fd6e4dc6e4bb6e4,
        0x9a6e47a6e4596e4396e4186e3f86e3d76e3b76e3976e3776e3576e3376e3186e,
        0x2f86e2d86e2b96e2996e27a6e25b6e23c6e21d6e1fe6e1df6e1c06e1a16e1826,
        0xe1646e1456e1276e1096e0ea6e0cc6e0ae6e0906e0726e0556e0376e0196dffc,
        0x6dfde6dfc16dfa36df866df696df4c6df2f6df126def56ded86debb6de9f6de8,
        0x26de666de496de2d6de116ddf56ddd96ddbd6dda16dd856dd696dd4d6dd326dd,
        0x166dcfb6dcdf6dcc46dca96dc8e6dc726dc576dc3c6dc226dc076dbec6dbd16d,
        0xbb76db9c6db826db676db4d6db336db196daff6dae56dacb6dab16da976da7d6,
        0xda646da4a6da316da176d9fe6d9e46d9cb6d9b26d9996d9806d9676d94e6d935,
        0x6d91d6d9046d8eb6d8d36d8ba6d8a26d8896d8716d8596d8416d8296d8116d7f,
        0x96d7e16d7c96d7b16d79a6d7826d76a6d7536d73c6d7246d70d6d6f66d6df6d6,
        0xc76d6b06d6996d6836d66c6d6556d63e6d6286d6116d5fb6d5e46d5ce6d5b76d,
        0x5a16d58b6d5756d55f6d5496d5336d51d6d5076d4f16d4dc6d4c66d4b06d49b6,
        0xd4856d4706d45b6d4456d4306d41b6d4066d3f16d3dc6d3c76d3b26d39e6d389,
        0x6d3746d3606d34b6d3376d3226d30e6d2f96d2e56d2d16d2bd6d2a96d2956d28,
        0x16d26d6d2596d2456d2326d21e6d20b6d1f76d1e46d1d06d1bd6d1a96d1966d1,
        0x836d1706d15d6d14a6d1376d1246d1116d0fe6d0ec6d0d96d0c66d0b46d0a16d,
        0x08f6d07c6d06a6d0586d0466d0346d0216d00f6cffd6cfeb6cfda6cfc86cfb66,
        0xcfa46cf936cf816cf706cf5e6cf4d6cf3b6cf2a6cf196cf076cef66cee56ced4,
        0x6cec36ceb26cea16ce916ce806ce6f6ce5e6ce4e6ce3d6ce2d6ce1c6ce0c6cdf,
        0xc6cdeb6cddb6cdcb6cdbb6cdab6cd9b6cd8b6cd7b6cd6b6cd5b6cd4b6cd3c6cd,
        0x2c6cd1d6cd0d6ccfe6ccee6ccdf6cccf6ccc06ccb16cca26cc936cc846cc756c,
        0xc666cc576cc486cc396cc2a6cc1c6cc0d6cbff6cbf06cbe26cbd36cbc56cbb66,
        0xcba86cb9a6cb8c6cb7e6cb706cb626cb546cb466cb386cb2a6cb1c6cb0f6cb01,
        0x6caf46cae66cad86cacb6cabe6cab06caa36ca966ca896ca7c6ca6e6ca616ca5,
        0x56ca486ca3b6ca2e6ca216ca146ca086c9fb6c9ef6c9e26c9d66c9c96c9bd6c9,
        0xb16c9a46c9986c98c6c9806c9746c9686c95c6c9506c9446c9386c92d6c9216c,
        0x9156c90a6c8fe6c8f36c8e76c8dc6c8d16c8c56c8ba6c8af6c8a46c8996c88e6,
        0xc8836c8786c86d6c8626c8576c84d6c8426c8376c82d6c8226c8186c80d6c803,
        0x6c7f96c7ee6c7e46c7da6c7d06c7c66c7bc6c7b26c7a86c79e6c7946c78a6c78,
        0x16c7776c76e6c7646c75a6c7516c7486c73e6c7356c72c6c7226c7196c7106c7,
        0x076c6fe6c6f56c6ec6c6e36c6db6c6d26c6c96c6c16c6b86c6af6c6a76c69f6c,
        0x6966c68e6c6866c67d6c6756c66d6c6656c65d6c6556c64d6c6456c63d6c6356,
        0xc62e6c6266c61e6c6176c60f6c6086c6006c5f96c5f26c5eb6c5e36c5dc6c5d5,
        0x6c5ce6c5c76c5c06c5b96c5b26c5ab6c5a56c59e6c5976c5916c58a6c5846c57,
        0xd6c5776c5716c56a6c5646c55e6c5586c5526c54c6c5466c5406c53a6c5346c5,
        0x2e6c5296c5236c51d6c5186c5126c50d6c5076c5026c4fd6c4f86c4f26c4ed6c,
        0x4e86c4e36c4de6c4d96c4d46c4d06c4cb6c4c66c4c16c4bd6c4b86c4b46c4af6,
        0xc4ab6c4a76c4a26c49e6c49a6c4966c4926c48e6c48a6c4866c4826c47e6c47b,
        0x6c4776c4736c4706c46c6c4696c4656c4626c45f6c45b6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4436c4416c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fe783f4783e1783c47839e7836f78337782f6782ad7825b782017819f7813,
        0x6780c67804e77fd077f4c77ec277e3277d9d77d0377c6577bc277b1b77a71779,
        0xc3779127785e777a7776ee7763377576774b8773f87733777274771b1770ed77,
        0x02876f6376e9e76dd876d1276c4d76b8776ac1769fc7693876873767b0766ec7,
        0x662a76568764a7763e77632776269761ab760ee7603275f7875ebe75e0575d4d,
        0x75c9775be175b2d75a79759c77591675866757b7757097565c755b1755067545,
        0xd753b57530e75268751c37511f7507c74fdb74f3a74e9b74dfc74d5f74cc374c,
        0x2874b8e74af574a5d749c6749307489b7480774774746e274651745c17453274,
        0x4a4744177438a742ff74275741eb74163740db7405473fce73f4973ec573e417,
        0x3dbf73d3d73cbc73c3c73bbd73b3e73ac173a44739c87394c738d273858737df,
        0x73766736ef73678736017358c73517734a373430733bd7334b732d973269731f,
        0x8731897311a730ac7303e72fd272f6572ef972e8e72e2472dba72d5172ce872c,
        0x8072c1872bb172b4b72ae572a7f72a1a729b672952728ef7288c7282a727c972,
        0x76772707726a772647725e8725897252b724cd7247072413723b77235b722ff7,
        0x22a47224a721f0721967213d720e47208c7203471fdd71f8671f2f71ed971e83,
        0x71e2e71dd971d8471d3071cdc71c8971c3671be371b9171b3f71aed71a9c71a4,
        0xb719fb719ab7195b7190c718bd7186e71820717d27178471737716ea7169e716,
        0x5171605715ba7156e71523714d97148f71445713fb713b17136871320712d771,
        0x28f7124771200711b8711717112b710e47109e710587101370fce70f8970f447,
        0x0eff70ebb70e7770e3470df070dad70d6a70d2870ce670ca470c6270c2070bdf,
        0x70b9e70b5d70b1d70adc70a9c70a5d70a1d709de7099f7096070921708e3708a,
        0x57086770829707ec707af7077270735706f8706bc706807064470609705cd705,
        0x92705577051c704e1704a77046d70433703f9703c0703867034d70314702dc70,
        0x2a37026b70233701fb701c37018b701547011d700e6700af70078700427000c6,
        0xffd66ffa06ff6a6ff356feff6feca6fe956fe606fe2c6fdf76fdc36fd8f6fd5b,
        0x6fd276fcf46fcc16fc8d6fc5a6fc276fbf56fbc26fb906fb5e6fb2b6fafa6fac,
        0x86fa966fa656fa346fa036f9d26f9a16f9706f9406f90f6f8df6f8af6f87f6f8,
        0x506f8206f7f16f7c26f7926f7646f7356f7066f6d86f6a96f67b6f64d6f61f6f,
        0x5f16f5c46f5966f5696f53b6f50e6f4e16f4b56f4886f45b6f42f6f4036f3d76,
        0xf3ab6f37f6f3536f3286f2fc6f2d16f2a66f27a6f2506f2256f1fa6f1d06f1a5,
        0x6f17b6f1516f1276f0fd6f0d36f0a96f0806f0566f02d6f0046efdb6efb26ef8,
        0x96ef606ef386ef0f6eee76eebf6ee976ee6f6ee476ee1f6edf76edd06eda86ed,
        0x816ed5a6ed336ed0c6ece56ecbe6ec986ec716ec4b6ec256ebff6ebd86ebb26e,
        0xb8d6eb676eb416eb1c6eaf66ead16eaac6ea876ea626ea3d6ea186e9f36e9cf6,
        0xe9aa6e9866e9626e93e6e91a6e8f66e8d26e8ae6e88a6e8676e8436e8206e7fd,
        0x6e7da6e7b76e7946e7716e74e6e72b6e7096e6e66e6c46e6a26e6806e65d6e63,
        0xb6e61a6e5f86e5d66e5b46e5936e5726e5506e52f6e50e6e4ed6e4cc6e4ab6e4,
        0x8a6e4696e4496e4286e4086e3e86e3c76e3a76e3876e3676e3476e3276e3086e,
        0x2e86e2c86e2a96e28a6e26a6e24b6e22c6e20d6e1ee6e1cf6e1b06e1926e1736,
        0xe1556e1366e1186e0fa6e0db6e0bd6e09f6e0816e0636e0466e0286e00a6dfed,
        0x6dfcf6dfb26df956df776df5a6df3d6df206df036dee76deca6dead6de916de7,
        0x46de586de3b6de1f6de036dde76ddcb6ddaf6dd936dd776dd5b6dd406dd246dd,
        0x086dced6dcd26dcb66dc9b6dc806dc656dc4a6dc2f6dc146dbf96dbdf6dbc46d,
        0xbaa6db8f6db756db5a6db406db266db0c6daf26dad86dabe6daa46da8a6da716,
        0xda576da3d6da246da0a6d9f16d9d86d9bf6d9a66d98c6d9736d95b6d9426d929,
        0x6d9106d8f86d8df6d8c66d8ae6d8966d87d6d8656d84d6d8356d81d6d8056d7e,
        0xd6d7d56d7bd6d7a56d78e6d7766d75f6d7476d7306d7196d7016d6ea6d6d36d6,
        0xbc6d6a56d68e6d6776d6606d64a6d6336d61c6d6066d5ef6d5d96d5c36d5ac6d,
        0x5966d5806d56a6d5546d53e6d5286d5126d4fc6d4e66d4d16d4bb6d4a66d4906,
        0xd47b6d4656d4506d43b6d4266d4116d3fc6d3e76d3d26d3bd6d3a86d3936d37e,
        0x6d36a6d3556d3416d32c6d3186d3046d2ef6d2db6d2c76d2b36d29f6d28b6d27,
        0x76d2636d24f6d23c6d2286d2146d2016d1ed6d1da6d1c66d1b36d1a06d18d6d1,
        0x796d1666d1536d1406d12d6d11b6d1086d0f56d0e26d0d06d0bd6d0ab6d0986d,
        0x0866d0736d0616d04f6d03d6d02a6d0186d0066cff46cfe36cfd16cfbf6cfad6,
        0xcf9b6cf8a6cf786cf676cf556cf446cf336cf216cf106ceff6ceee6cedd6cecc,
        0x6cebb6ceaa6ce996ce886ce776ce676ce566ce456ce356ce246ce146ce046cdf,
        0x36cde36cdd36cdc36cdb36cda36cd936cd836cd736cd636cd536cd446cd346cd,
        0x246cd156cd056ccf66cce66ccd76ccc86ccb96cca96cc9a6cc8b6cc7c6cc6d6c,
        0xc5e6cc4f6cc416cc326cc236cc146cc066cbf76cbe96cbda6cbcc6cbbe6cbaf6,
        0xcba16cb936cb856cb776cb696cb5b6cb4d6cb3f6cb316cb236cb166cb086cafa,
        0x6caed6cadf6cad26cac46cab76caaa6ca9c6ca8f6ca826ca756ca686ca5b6ca4,
        0xe6ca416ca346ca286ca1b6ca0e6ca016c9f56c9e86c9dc6c9cf6c9c36c9b76c9,
        0xaa6c99e6c9926c9866c97a6c96e6c9626c9566c94a6c93e6c9336c9276c91b6c,
        0x9106c9046c8f96c8ed6c8e26c8d66c8cb6c8c06c8b56c8a96c89e6c8936c8886,
        0xc87d6c8726c8686c85d6c8526c8476c83d6c8326c8276c81d6c8136c8086c7fe,
        0x6c7f46c7e96c7df6c7d56c7cb6c7c16c7b76c7ad6c7a36c7996c78f6c7866c77,
        0xc6c7726c7696c75f6c7566c74c6c7436c73a6c7306c7276c71e6c7156c70c6c7,
        0x036c6fa6c6f16c6e86c6df6c6d66c6ce6c6c56c6bc6c6b46c6ab6c6a36c69a6c,
        0x6926c68a6c6816c6796c6716c6696c6616c6596c6516c6496c6416c6396c6326,
        0xc62a6c6226c61b6c6136c60c6c6046c5fd6c5f56c5ee6c5e76c5e06c5d96c5d1,
        0x6c5ca6c5c36c5bd6c5b66c5af6c5a86c5a16c59b6c5946c58d6c5876c5816c57,
        0xa6c5746c56d6c5676c5616c55b6c5556c54f6c5496c5436c53d6c5376c5316c5,
        0x2b6c5266c5206c51b6c5156c5106c50a6c5056c4ff6c4fa6c4f56c4f06c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d26c4cd6c4c86c4c46c4bf6c4bb6c4b66c4b26c4ad6,
        0xc4a96c4a56c4a06c49c6c4986c4946c4906c48c6c4886c4846c4806c47c6c479,
        0x6c4756c4726c46e6c46a6c4676c4646c4606c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c43f6c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c4296c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 193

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
        checkHeight grid (reachTick 145 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 193 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 193 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 193 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 193 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 193 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 193 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P193
