import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffd77ff577fe677fd277fb977f9a77f7577f4b77f1c77ee877eae77e7,
        0x077e2d77de577d9877d4777cf277c9977c3b77bd977b7477b0c77aa077a30779,
        0xbe77949778d077856777d877758776d677652775cc77544774ba7742f773a277,
        0x31477285771f477163770d07703d76fa976f1476e7e76de876d5176cbb76c237,
        0x6b8c76af476a5c769c47692d76895767fd76765766cd766367659f7650876471,
        0x763db76345762b07621a76186760f17605e75fca75f3875ea575e1475d8275cf,
        0x275c6275bd375b4475ab575a287599b7590f75883757f87576e756e47565b755,
        0xd27554b754c47543d753b875333752ae7522b751a875125750a47502374fa274,
        0xf2374ea474e2574da874d2b74cae74c3374bb874b3d74ac474a4b749d27495a7,
        0x48e37486d747f7747827470d7469974625745b374541744cf7445e743ee7437e,
        0x7430f742a074232741c574158740eb740807401473faa73f4073ed673e6d73e0,
        0x573d9d73d3573ccf73c6873c0273b9d73b3873ad473a7073a0d739aa73948738,
        0xe67388573824737c47376473705736a673647735e97358c7352f734d27347673,
        0x41a733bf7336473309732af73256731fd731a47314c730f47309c7304572fee7,
        0x2f9872f4272eed72e9872e4372def72d9b72d4772cf472ca172c4f72bfd72bab,
        0x72b5a72b0972ab872a6872a18729c9729797292a728dc7288e72840727f2727a,
        0x5727587270c726c07267472628725dd7259272548724fe724b47246a72421723,
        0xd87238f72346722fe722b67226f72228721e17219a721547210e720c87208272,
        0x03d71ff871fb371f6f71f2b71ee771ea371e6071e1d71dda71d9771d5571d137,
        0x1cd171c9071c4e71c0d71bcc71b8c71b4c71b0b71acc71a8c71a4d71a0e719cf,
        0x719907195271914718d6718987185b7181d717e0717a4717677172b716ee716b,
        0x3716777163b71600715c57158a7155071515714db714a1714677142e713f4713,
        0xbb713827134971311712d8712a07126871230711f9711c27118a711537111c71,
        0x0e6710af71079710437100d70fd770fa270f6c70f3770f0270ece70e9970e647,
        0x0e3070dfc70dc870d9470d6170d2d70cfa70cc770c9470c6170c2f70bfc70bca,
        0x70b9870b6670b3470b0370ad170aa070a6f70a3e70a0d709dd709ac7097c7094,
        0xc7091c708ec708bc7088c7085d7082e707ff707d0707a1707727074470715706,
        0xe7706b97068b7065d7063070602705d5705a77057a7054d70521704f4704c770,
        0x49b7046f7044370417703eb703bf70393703687033d70311702e6702bb702917,
        0x02667023b70211701e7701bc70192701687013f70115700eb700c27009970070,
        0x700467001e6fff56ffcc6ffa36ff7b6ff536ff2a6ff026feda6feb36fe8b6fe6,
        0x36fe3c6fe146fded6fdc66fd9f6fd786fd516fd2a6fd046fcdd6fcb76fc906fc,
        0x6a6fc446fc1e6fbf86fbd36fbad6fb886fb626fb3d6fb186faf36face6faa96f,
        0xa846fa5f6fa3b6fa166f9f26f9ce6f9aa6f9866f9626f93e6f91a6f8f66f8d36,
        0xf8af6f88c6f8696f8466f8236f8006f7dd6f7ba6f7976f7756f7526f7306f70e,
        0x6f6ec6f6ca6f6a86f6866f6646f6426f6216f5ff6f5de6f5bc6f59b6f57a6f55,
        0x96f5386f5176f4f66f4d66f4b56f4956f4746f4546f4346f4136f3f36f3d36f3,
        0xb46f3946f3746f3546f3356f3156f2f66f2d76f2b86f2986f2796f25b6f23c6f,
        0x21d6f1fe6f1e06f1c16f1a36f1846f1666f1486f12a6f10c6f0ee6f0d06f0b26,
        0xf0946f0776f0596f03c6f01f6f0016efe46efc76efaa6ef8d6ef706ef536ef36,
        0x6ef1a6eefd6eee16eec46eea86ee8c6ee6f6ee536ee376ee1b6edff6ede46edc,
        0x86edac6ed916ed756ed5a6ed3e6ed236ed086eced6ecd26ecb76ec9c6ec816ec,
        0x666ec4b6ec316ec166ebfc6ebe16ebc76ebad6eb926eb786eb5e6eb446eb2a6e,
        0xb106eaf76eadd6eac36eaaa6ea906ea776ea5d6ea446ea2b6ea126e9f96e9e06,
        0xe9c76e9ae6e9956e97c6e9646e94b6e9336e91a6e9026e8e96e8d16e8b96e8a1,
        0x6e8896e8716e8596e8416e8296e8116e7fa6e7e26e7cb6e7b36e79c6e7846e76,
        0xd6e7566e73f6e7286e7116e6fa6e6e36e6cc6e6b56e69e6e6886e6716e65b6e6,
        0x446e62e6e6186e6016e5eb6e5d56e5bf6e5a96e5936e57d6e5676e5516e53c6e,
        0x5266e5106e4fb6e4e56e4d06e4bb6e4a56e4906e47b6e4666e4516e43c6e4276,
        0xe4126e3fd6e3e96e3d46e3bf6e3ab6e3966e3826e36d6e3596e3456e3316e31c,
        0x6e3086e2f46e2e06e2cc6e2b96e2a56e2916e27d6e26a6e2566e2436e22f6e21,
        0xc6e2096e1f56e1e26e1cf6e1bc6e1a96e1966e1836e1706e15d6e14a6e1386e1,
        0x256e1126e1006e0ed6e0db6e0c86e0b66e0a46e0926e07f6e06d6e05b6e0496e,
        0x0376e0266e0146e0026dff06dfdf6dfcd6dfbb6dfaa6df986df876df766df646,
        0xdf536df426df316df206df0f6defe6deed6dedc6decb6debb6deaa6de996de89,
        0x6de786de686de576de476de376de266de166de066ddf66dde66ddd66ddc66ddb,
        0x66dda66dd966dd876dd776dd676dd586dd486dd396dd296dd1a6dd0b6dcfc6dc,
        0xec6dcdd6dcce6dcbf6dcb06dca16dc926dc836dc756dc666dc576dc486dc3a6d,
        0xc2b6dc1d6dc0e6dc006dbf26dbe36dbd56dbc76dbb96dbab6db9d6db8f6db816,
        0xdb736db656db576db4a6db3c6db2e6db216db136db066daf86daeb6dade6dad0,
        0x6dac36dab66daa96da9c6da8f6da826da756da686da5b6da4f6da426da356da2,
        0x96da1c6da0f6da036d9f76d9ea6d9de6d9d26d9c56d9b96d9ad6d9a16d9956d9,
        0x896d97d6d9716d9666d95a6d94e6d9426d9376d92b6d9206d9146d9096d8fd6d,
        0x8f26d8e76d8dc6d8d06d8c56d8ba6d8af6d8a46d8996d88e6d8846d8796d86e6,
        0xd8636d8596d84e6d8446d8396d82f6d8246d81a6d8106d8066d7fb6d7f16d7e7,
        0x6d7dd6d7d36d7c96d7bf6d7b56d7ac6d7a26d7986d78f6d7856d77b6d7726d76,
        0x86d75f6d7566d74c6d7436d73a6d7316d7286d71f6d7166d70d6d7046d6fb6d6,
        0xf26d6e96d6e16d6d86d6cf6d6c76d6be6d6b66d6ae6d6a56d69d6d6956d68c6d,
        0x6846d67c6d6746d66c6d6646d65c6d6546d64c6d6456d63d6d6356d62e6d6266,
        0xd61f6d6176d6106d6086d6016d5fa6d5f36d5eb6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5bb6d5b46d5ad6d5a66d5a06d5996d5936d58c6d5866d5806d5796d57,
        0x36d56d6d5676d5606d55a6d5546d54e6d5496d5436d53d6d5376d5316d52c6d5,
        0x266d5216d51b6d5166d5106d50b6d5066d5006d4fb6d4f66d4f16d4ec6d4e76d,
        0x4e26d4dd6d4d86d4d36d4cf6d4ca6d4c56d4c16d4bc6d4b86d4b36d4af6d4ab6,
        0xd4a66d4a26d49e6d49a6d4966d4926d48e6d48a6d4866d4826d47f6d47b6d477,
        0x6d4746d4706d46d6d4696d4666d4636d45f6d45c6d4596d4566d4536d4506d44,
        0xd6d44a6d4476d4446d4426d43f6d43c6d43a6d4376d4356d4326d4306d42e6d4,
        0x2c6d4296d4276d4256d4236d4216d41f6d41d6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40a6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77fff77ff977fed77fdc77fc577fa977f8877f6077f3477f0277ecb77e8f77e4,
        0xf77e0977dbf77d7077d1c77cc577c6a77c0a77ba777b4077ad677a68779f7779,
        0x837790c77893778177779877717776947760f77588774ff77474773e97735b77,
        0x2cc7723c771ab771197708676ff276f5e76ec876e3376d9c76d0676c6f76bd77,
        0x6b4076aa876a1076978768e076848767b07671976681765ea76553764bc76426,
        0x76390762fa76265761d07613b760a77601475f8175eee75e5c75dcb75d3a75ca,
        0xa75c1a75b8b75afc75a6e759e175955758c97583d757b3757287569f75616755,
        0x8e7550775480753fa75375752f07526c751e975166750e47506374fe274f6274,
        0xee374e6474de674d6974cec74c7074bf574b7a74b0074a8774a0e749967491f7,
        0x48a874832747bc74747746d37465f745ec74579745087449674426743b674346,
        0x742d774269741fb7418e74121740b57404a73fdf73f7573f0b73ea273e3973dd,
        0x173d6973d0273c9b73c3573bd073b6b73b0673aa273a3f739dc7397973917738,
        0xb673854737f47379473734736d57367673618735ba7355d73500734a47344873,
        0x3ec7339173337732dc7328373229731d07317873120730c8730717301a72fc37,
        0x2f6d72f1772ec272e6d72e1972dc572d7172d1e72ccb72c7872c2672bd472b82,
        0x72b3172ae072a9072a40729f0729a17295272903728b57286772819727cc7277,
        0xf72732726e67269a7264e72603725b87256d72523724d87248f72445723fc723,
        0xb37236b72322722da722937224b72204721bd7217772131720eb720a57205f72,
        0x01a71fd671f9171f4d71f0971ec571e8171e3e71dfb71db871d7671d3471cf27,
        0x1cb071c6f71c2e71bed71bac71b6c71b2b71aec71aac71a6c71a2d719ee719af,
        0x7197171933718f5718b7718797183c717ff717c271785717497170d716d07169,
        0x5716597161e715e3715a87156d71532714f8714be714847144a71411713d8713,
        0x9f713667132d712f5712bc712847124c71215711dd711a67116f711387110171,
        0x0cb710947105e7102870ff270fbd70f8770f5270f1d70ee870eb370e7f70e4a7,
        0x0e1670de270dae70d7b70d4770d1470ce170cae70c7b70c4870c1670be370bb1,
        0x70b7f70b4d70b1c70aea70ab970a8770a5670a26709f5709c470994709647093,
        0x470904708d4708a4708757084570816707e7707b8707897075b7072c706fe706,
        0xd0706a2706747064670619705eb705be7059170564705377050a704de704b170,
        0x485704597042d70401703d5703a97037e7035270327702fc702d1702a67027b7,
        0x025170226701fc701d1701a77017d701547012a70100700d7700ad700847005b,
        0x70032700096ffe06ffb86ff8f6ff676ff3f6ff166feee6fec66fe9f6fe776fe4,
        0xf6fe286fe016fdd96fdb26fd8b6fd646fd3e6fd176fcf06fcca6fca46fc7d6fc,
        0x576fc316fc0b6fbe66fbc06fb9a6fb756fb506fb2a6fb056fae06fabb6fa966f,
        0xa726fa4d6fa296fa046f9e06f9bc6f9986f9746f9506f92c6f9086f8e56f8c16,
        0xf89e6f87a6f8576f8346f8116f7ee6f7cb6f7a96f7866f7646f7416f71f6f6fd,
        0x6f6db6f6b96f6976f6756f6536f6316f6106f5ee6f5cd6f5ac6f58b6f5696f54,
        0x86f5286f5076f4e66f4c56f4a56f4846f4646f4446f4246f4036f3e36f3c36f3,
        0xa46f3846f3646f3456f3256f3066f2e66f2c76f2a86f2896f26a6f24b6f22c6f,
        0x20e6f1ef6f1d06f1b26f1936f1756f1576f1396f11b6f0fd6f0df6f0c16f0a36,
        0xf0866f0686f04b6f02d6f0106eff36efd56efb86ef9b6ef7e6ef626ef456ef28,
        0x6ef0b6eeef6eed26eeb66ee9a6ee7d6ee616ee456ee296ee0d6edf16edd66edb,
        0xa6ed9e6ed836ed676ed4c6ed316ed156ecfa6ecdf6ecc46eca96ec8e6ec736ec,
        0x596ec3e6ec236ec096ebee6ebd46ebba6eb9f6eb856eb6b6eb516eb376eb1d6e,
        0xb046eaea6ead06eab76ea9d6ea846ea6a6ea516ea386ea1e6ea056e9ec6e9d36,
        0xe9ba6e9a26e9896e9706e9576e93f6e9266e90e6e8f66e8dd6e8c56e8ad6e895,
        0x6e87d6e8656e84d6e8356e81d6e8066e7ee6e7d66e7bf6e7a76e7906e7796e76,
        0x16e74a6e7336e71c6e7056e6ee6e6d76e6c06e6aa6e6936e67c6e6666e64f6e6,
        0x396e6236e60c6e5f66e5e06e5ca6e5b46e59e6e5886e5726e55c6e5476e5316e,
        0x51b6e5066e4f06e4db6e4c56e4b06e49b6e4866e4706e45b6e4466e4316e41d6,
        0xe4086e3f36e3de6e3ca6e3b56e3a06e38c6e3786e3636e34f6e33b6e3276e312,
        0x6e2fe6e2ea6e2d66e2c36e2af6e29b6e2876e2746e2606e24c6e2396e2266e21,
        0x26e1ff6e1ec6e1d86e1c56e1b26e19f6e18c6e1796e1666e1546e1416e12e6e1,
        0x1c6e1096e0f66e0e46e0d26e0bf6e0ad6e09b6e0896e0766e0646e0526e0406e,
        0x02e6e01d6e00b6dff96dfe76dfd66dfc46dfb36dfa16df906df7e6df6d6df5c6,
        0xdf4b6df3a6df286df176df066def66dee56ded46dec36deb26dea26de916de81,
        0x6de706de606de4f6de3f6de2f6de1e6de0e6ddfe6ddee6ddde6ddce6ddbe6dda,
        0xe6dd9e6dd8f6dd7f6dd6f6dd606dd506dd416dd316dd226dd126dd036dcf46dc,
        0xe56dcd66dcc76dcb76dca96dc9a6dc8b6dc7c6dc6d6dc5e6dc506dc416dc336d,
        0xc246dc166dc076dbf96dbeb6dbdc6dbce6dbc06dbb26dba46db966db886db7a6,
        0xdb6c6db5e6db516db436db356db286db1a6db0d6daff6daf26dae46dad76daca,
        0x6dabd6daaf6daa26da956da886da7b6da6f6da626da556da486da3b6da2f6da2,
        0x26da166da096d9fd6d9f06d9e46d9d86d9cc6d9bf6d9b36d9a76d99b6d98f6d9,
        0x836d9776d96b6d9606d9546d9486d93d6d9316d9256d91a6d90e6d9036d8f86d,
        0x8ec6d8e16d8d66d8cb6d8c06d8b56d8aa6d89f6d8946d8896d87e6d8736d8696,
        0xd85e6d8536d8496d83e6d8346d82a6d81f6d8156d80b6d8006d7f66d7ec6d7e2,
        0x6d7d86d7ce6d7c46d7ba6d7b16d7a76d79d6d7936d78a6d7806d7776d76d6d76,
        0x46d75a6d7516d7486d73f6d7356d72c6d7236d71a6d7116d7086d6ff6d6f76d6,
        0xee6d6e56d6dc6d6d46d6cb6d6c36d6ba6d6b26d6a96d6a16d6996d6906d6886d,
        0x6806d6786d6706d6686d6606d6586d6506d6496d6416d6396d6326d62a6d6226,
        0xd61b6d6136d60c6d6056d5fd6d5f66d5ef6d5e86d5e16d5da6d5d36d5cc6d5c5,
        0x6d5be6d5b76d5b06d5aa6d5a36d59d6d5966d5906d5896d5836d57c6d5766d57,
        0x06d56a6d5646d55d6d5576d5516d54b6d5466d5406d53a6d5346d52f6d5296d5,
        0x236d51e6d5186d5136d50e6d5086d5036d4fe6d4f96d4f36d4ee6d4e96d4e46d,
        0x4df6d4db6d4d66d4d16d4cc6d4c86d4c36d4be6d4ba6d4b66d4b16d4ad6d4a96,
        0xd4a46d4a06d49c6d4986d4946d4906d48c6d4886d4846d4806d47d6d4796d475,
        0x6d4726d46e6d46b6d4686d4646d4616d45e6d45b6d4576d4546d4516d44e6d44,
        0xb6d4496d4466d4436d4406d43e6d43b6d4396d4366d4346d4316d42f6d42d6d4,
        0x2a6d4286d4266d4246d4226d4206d41e6d41d6d41b6d4196d4176d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 192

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
        checkHeight grid (reachTick 149 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 192 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 192 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 192 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 192 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 192 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P192
