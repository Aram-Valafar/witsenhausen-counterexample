import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P133

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000693fe693f7693eb693db693c6693ac6938e6936c6934569319692ea692b,
        0x66927e6924169200691bc6917469128690d7690846902c68fd268f7468f1268e,
        0xad68e4568dda68d6c68cfb68c8768c1168b9868b1d68a9f68a1f6899c6891868,
        0x891688096877e686f268664685d468543684b06841c68387682f068258681bf6,
        0x81256808a67fee67f5167eb467e1567d7667cd667c3567b9567af367a51679af,
        0x6790c67869677c5677226767e675da6753667491673ed67349672a4672006715,
        0xb670b76701366f6f66ecb66e2766d8366ce066c3c66b9966af766a54669b2669,
        0x106686e667cd6672c6668b665eb6654b664ac6640c6636e662cf662316619466,
        0x0f76605a65fbe65f2265e8765dec65d5265cb865c1f65b8665aed65a55659be6,
        0x592765890657fa65765656d06563b655a76551465481653ef6535d652cb6523a,
        0x651aa6511a6508b64ffc64f6d64ee064e5264dc564d3964cad64c2264b9764b0,
        0xd64a83649fa64971648e964861647da64753646cd64647645c26453d644b8644,
        0x35643b16432e642ac6422a641a964128640a76402763fa863f2963eaa63e2c63,
        0xdae63d3163cb463c3863bbc63b4163ac663a4b639d163958638df63866637ee6,
        0x3776636fe63687636116359b63525634b06343b633c763353632df6326c631f9,
        0x6318763115630a36303262fc162f5162ee162e7162e0262d9362d2562cb762c4,
        0x962bdc62b6f62b0262a9662a2a629bf62954628e96287f62815627ab62742626,
        0xd96267162608625a162539624d26246b624056239f62339622d46226f6220a62,
        0x1a562141620de6207a6201761fb461f5261ef061e8e61e2c61dcb61d6a61d0a6,
        0x1ca961c4a61bea61b8b61b2c61acd61a6f61a10619b361955618f86189b6183e,
        0x617e2617866172a616cf6167361618615be6156361509614b061456613fd613a,
        0x46134b612f36129b61243611eb611946113d610e66108f6103960fe360f8d60f,
        0x3760ee260e8d60e3860de460d9060d3c60ce860c9460c4160bee60b9b60b4960,
        0xaf660aa460a5260a01609af6095e6090d608bd6086c6081c607cc6077c6072d6,
        0x06de6068f60640605f1605a36055560507604b96046b6041e603d16038460338,
        0x602eb6029f6025360207601bc6017060125600da60090600455fffb5ffb15ff6,
        0x75ff1d5fed45fe8a5fe415fdf85fdb05fd675fd1f5fcd75fc8f5fc475fc005fb,
        0xb85fb715fb2a5fae35fa9d5fa565fa105f9ca5f9845f93f5f8f95f8b45f86f5f,
        0x82a5f7e55f7a15f75d5f7185f6d45f6915f64d5f60a5f5c65f5835f5405f4fe5,
        0xf4bb5f4795f4365f3f45f3b25f3715f32f5f2ee5f2ad5f26c5f22b5f1ea5f1aa,
        0x5f1695f1295f0e95f0a95f0695f02a5efeb5efab5ef6c5ef2d5eeef5eeb05ee7,
        0x25ee345edf55edb85ed7a5ed3c5ecff5ecc15ec845ec475ec0a5ebce5eb915eb,
        0x555eb195eadd5eaa15ea655ea295e9ee5e9b25e9775e93c5e9015e8c75e88c5e,
        0x8525e8175e7dd5e7a35e7695e7305e6f65e6bd5e6835e64a5e6115e5d85e5a05,
        0xe5675e52f5e4f65e4be5e4865e44e5e4175e3df5e3a85e3705e3395e3025e2cb,
        0x5e2945e25e5e2275e1f15e1ba5e1845e14e5e1195e0e35e0ad5e0785e0425e00,
        0xd5dfd85dfa35df6e5df3a5df055ded15de9d5de685de345de005ddcd5dd995dd,
        0x665dd325dcff5dccc5dc995dc665dc335dc005dbce5db9b5db695db375db055d,
        0xad35daa15da705da3e5da0d5d9db5d9aa5d9795d9485d9175d8e75d8b65d8855,
        0xd8555d8255d7f55d7c55d7955d7655d7355d7065d6d65d6a75d6785d6495d61a,
        0x5d5eb5d5bc5d58e5d55f5d5315d5035d4d45d4a65d4785d44b5d41d5d3ef5d3c,
        0x25d3945d3675d33a5d30d5d2e05d2b35d2865d25a5d22d5d2015d1d55d1a85d1,
        0x7c5d1505d1255d0f95d0cd5d0a25d0765d04b5d0205cff55cfca5cf9f5cf745c,
        0xf495cf1f5cef45ceca5cea05ce755ce4b5ce215cdf85cdce5cda45cd7b5cd515,
        0xcd285ccff5ccd65ccad5cc845cc5b5cc325cc0a5cbe15cbb95cb905cb685cb40,
        0x5cb185caf05cac85caa15ca795ca525ca2a5ca035c9dc5c9b55c98e5c9675c94,
        0x05c9195c8f35c8cc5c8a65c87f5c8595c8335c80d5c7e75c7c15c79b5c7765c7,
        0x505c72b5c7055c6e05c6bb5c6965c6715c64c5c6275c6035c5de5c5ba5c5955c,
        0x5715c54d5c5295c5055c4e15c4bd5c4995c4765c4525c42f5c40b5c3e85c3c55,
        0xc3a25c37f5c35c5c3395c3165c2f45c2d15c2af5c28c5c26a5c2485c2265c204,
        0x5c1e25c1c05c19f5c17d5c15c5c13a5c1195c0f85c0d65c0b55c0945c0745c05,
        0x35c0325c0115bff15bfd05bfb05bf905bf705bf505bf305bf105bef05bed05be,
        0xb15be915be725be525be335be145bdf55bdd65bdb75bd985bd795bd5b5bd3c5b,
        0xd1e5bcff5bce15bcc35bca55bc875bc695bc4b5bc2d5bc0f5bbf25bbd45bbb75,
        0xbb995bb7c5bb5f5bb425bb255bb085baeb5bacf5bab25ba955ba795ba5d5ba40,
        0x5ba245ba085b9ec5b9d05b9b45b9985b97d5b9615b9455b92a5b90f5b8f35b8d,
        0x85b8bd5b8a25b8875b86c5b8525b8375b81c5b8025b7e75b7cd5b7b35b7995b7,
        0x7f5b7655b74b5b7315b7175b6fd5b6e45b6ca5b6b15b6985b67e5b6655b64c5b,
        0x6335b61a5b6025b5e95b5d05b5b85b59f5b5875b56e5b5565b53e5b5265b50e5,
        0xb4f65b4de5b4c75b4af5b4975b4805b4695b4515b43a5b4235b40c5b3f55b3de,
        0x5b3c75b3b15b39a5b3835b36d5b3575b3405b32a5b3145b2fe5b2e85b2d25b2b,
        0xc5b2a75b2915b27b5b2665b2515b23b5b2265b2115b1fc5b1e75b1d25b1bd5b1,
        0xa95b1945b17f5b16b5b1575b1425b12e5b11a5b1065b0f25b0de5b0ca5b0b75b,
        0x0a35b08f5b07c5b0685b0555b0425b02f5b01c5b0095aff65afe35afd05afbe5,
        0xafab5af995af865af745af625af505af3e5af2c5af1a5af085aef65aee55aed3,
        0x5aec25aeb05ae9f5ae8e5ae7d5ae6c5ae5b5ae4a5ae395ae295ae185ae075adf,
        0x75ade75add65adc65adb65ada65ad965ad865ad765ad675ad575ad485ad385ad,
        0x295ad1a5ad0a5acfb5acec5acdd5acce5acc05acb15aca25ac945ac855ac775a,
        0xc695ac5b5ac4d5ac3f5ac315ac235ac155ac085abfa5abec5abdf5abd25abc55,
        0xabb75abaa5ab9d5ab915ab845ab775ab6a5ab5e5ab515ab455ab395ab2d5ab20,
        0x5ab145ab095aafd5aaf15aae55aada5aace5aac35aab75aaac5aaa15aa965aa8,
        0xb5aa805aa755aa6b5aa605aa565aa4b5aa415aa365aa2c5aa225aa185aa0e5aa,
        0x045a9fb5a9f15a9e75a9de5a9d55a9cb5a9c25a9b95a9b05a9a75a99e5a9955a,
        0x98d5a9845a97c5a9735a96b5a9635a95b5a9535a94b5a9435a93b5a9335a92c5,
        0xa9245a91d5a9165a90e5a9075a9005a8f95a8f35a8ec5a8e55a8df5a8d85a8d2,
        0x5a8cb5a8c55a8bf5a8b95a8b35a8ad5a8a85a8a25a89c5a8975a8925a88c5a88,
        0x75a8825a87d5a8785a8735a86f5a86a5a8665a8615a85d5a8595a8555a8515a8,
        0x4d5a8495a8455a8415a83e5a83a5a8375a8345a8315a82e5a82b5a8285a8255a,
        0x8225a8205a81d5a81b5a8195a8165a8145a8125a8115a80f5a80d5a80b5a80a5,
        0xa8095a8075a8065a8055a8045a8035a8035a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x693ff693fa693f1693e3693d0693b96939d6937d693586932f69301692d06929,
        0xa6925f69221691de691986914d690ff690ad6905868fff68fa368f4368edf68e,
        0x7968e0f68da368d3368cc168c4c68bd468b5a68ade68a5f689dd6895a688d468,
        0x84d687c368738686ab6861c6858c684fa68466683d16833b682a46820c681726,
        0x80d76803c67fa067f0267e6467dc567d2667c8567be567b4467aa267a006795d,
        0x678ba6781767773676d06762c67588674e36743f6739b672f667252671ad6710,
        0x96706566fc166f1c66e7966dd566d3166c8e66beb66b4866aa566a0366961668,
        0xbf6681d6677c666db6663b6659b664fb6645c663bd6631e66280661e26614566,
        0x0a86600c65f7065ed465e3965d9f65d0565c6b65bd265b3965aa165a09659726,
        0x58db65845657af6571a65686655f16555e654ca65438653a56531465283651f2,
        0x65162650d26504364fb464f2664e9964e0c64d7f64cf364c6764bdc64b5264ac,
        0x864a3e649b56492d648a56481d64796647106468a646046457f644fa64476643,
        0xf364370642ed6426b641e964168640e76406763fe763f6863ee963e6b63ded63,
        0xd7063cf363c7663bfa63b7e63b0363a8963a0e639956391b638a26382a637b26,
        0x373a636c36364c635d663560634ea63475634016338c63319632a563232631c0,
        0x6314d630dc6306a62ff962f8962f1962ea962e3962dca62d5c62ced62c8062c1,
        0x262ba562b3862acc62a60629f4629896291e628b46284a627e0627776270e626,
        0xa56263c625d46256d625066249f62438623d26236c62306622a16223c621d762,
        0x1736210f620ac6204861fe661f8361f2161ebf61e5d61dfc61d9b61d3a61cda6,
        0x1c7961c1a61bba61b5b61afc61a9e61a3f619e16198461926618c96186c61810,
        0x617b461758616fc616a161646615eb6159161536614dc6148361429613d06137,
        0x76131f612c76126f61217611bf6116861111610ba610646100e60fb860f6260f,
        0x0d60eb860e6360e0e60dba60d6560d1260cbe60c6b60c1760bc460b7260b1f60,
        0xacd60a7b60a29609d86098760936608e56089460844607f4607a460755607056,
        0x06b66066760618605ca6057c6052e604e06049260445603f8603ab6035e60311,
        0x602c5602796022d601e2601966014b60100600b56006a600205ffd65ff8c5ff4,
        0x25fef85feaf5fe665fe1d5fdd45fd8b5fd435fcfb5fcb35fc6b5fc235fbdc5fb,
        0x955fb4e5fb075fac05fa7a5fa335f9ed5f9a75f9625f91c5f8d75f8925f84d5f,
        0x8085f7c35f77f5f73a5f6f65f6b25f66f5f62b5f5e85f5a55f5625f51f5f4dc5,
        0xf49a5f4575f4155f3d35f3925f3505f30e5f2cd5f28c5f24b5f20a5f1ca5f189,
        0x5f1495f1095f0c95f0895f04a5f00a5efcb5ef8c5ef4d5ef0e5eecf5ee915ee5,
        0x35ee145edd65ed995ed5b5ed1d5ece05eca35ec665ec295ebec5ebaf5eb735eb,
        0x375eafb5eabf5ea835ea475ea0b5e9d05e9955e95a5e91f5e8e45e8a95e86f5e,
        0x8345e7fa5e7c05e7865e74c5e7135e6d95e6a05e6675e62e5e5f55e5bc5e5835,
        0xe54b5e5125e4da5e4a25e46a5e4325e3fb5e3c35e38c5e3555e31d5e2e65e2b0,
        0x5e2795e2425e20c5e1d65e19f5e1695e1335e0fe5e0c85e0925e05d5e0285dff,
        0x35dfbe5df895df545df1f5deeb5deb75de825de4e5de1a5dde75ddb35dd7f5dd,
        0x4c5dd185dce55dcb25dc7f5dc4c5dc1a5dbe75dbb55db825db505db1e5daec5d,
        0xaba5da885da575da255d9f45d9c35d9925d9615d9305d8ff5d8ce5d89e5d86d5,
        0xd83d5d80d5d7dd5d7ad5d77d5d74d5d71e5d6ee5d6bf5d6905d6605d6315d602,
        0x5d5d45d5a55d5765d5485d51a5d4eb5d4bd5d48f5d4615d4345d4065d3d85d3a,
        0xb5d37e5d3515d3235d2f65d2ca5d29d5d2705d2445d2175d1eb5d1bf5d1925d1,
        0x665d13a5d10f5d0e35d0b75d08c5d0615d0355d00a5cfdf5cfb45cf895cf5f5c,
        0xf345cf095cedf5ceb55ce8b5ce605ce365ce0d5cde35cdb95cd8f5cd665cd3d5,
        0xcd135ccea5ccc15cc985cc6f5cc475cc1e5cbf55cbcd5cba55cb7c5cb545cb2c,
        0x5cb045cadc5cab55ca8d5ca655ca3e5ca175c9ef5c9c85c9a15c97a5c9535c92,
        0xc5c9065c8df5c8b95c8925c86c5c8465c8205c7fa5c7d45c7ae5c7895c7635c7,
        0x3e5c7185c6f35c6ce5c6a95c6845c65f5c63a5c6155c5f05c5cc5c5a75c5835c,
        0x55f5c53b5c5175c4f35c4cf5c4ab5c4875c4645c4405c41d5c3fa5c3d65c3b35,
        0xc3905c36d5c34a5c3285c3055c2e25c2c05c29e5c27b5c2595c2375c2155c1f3,
        0x5c1d15c1af5c18e5c16c5c14b5c1295c1085c0e75c0c65c0a55c0845c0635c04,
        0x25c0225c0015bfe15bfc05bfa05bf805bf605bf405bf205bf005bee05bec05be,
        0xa15be815be625be435be235be045bde55bdc65bda75bd895bd6a5bd4b5bd2d5b,
        0xd0e5bcf05bcd25bcb45bc965bc785bc5a5bc3c5bc1e5bc015bbe35bbc65bba85,
        0xbb8b5bb6e5bb515bb335bb175bafa5badd5bac05baa45ba875ba6b5ba4e5ba32,
        0x5ba165b9fa5b9de5b9c25b9a65b98a5b96f5b9535b9385b91c5b9015b8e65b8c,
        0xb5b8b05b8955b87a5b85f5b8445b82a5b80f5b7f55b7da5b7c05b7a65b78c5b7,
        0x725b7585b73e5b7245b70a5b6f15b6d75b6be5b6a45b68b5b6725b6595b6405b,
        0x6275b60e5b5f55b5dc5b5c45b5ab5b5935b57b5b5625b54a5b5325b51a5b5025,
        0xb4ea5b4d35b4bb5b4a35b48c5b4745b45d5b4465b42f5b4175b4005b3ea5b3d3,
        0x5b3bc5b3a55b38f5b3785b3625b34b5b3355b31f5b3095b2f35b2dd5b2c75b2b,
        0x15b29c5b2865b2715b25b5b2465b2315b21b5b2065b1f15b1dc5b1c85b1b35b1,
        0x9e5b18a5b1755b1615b14c5b1385b1245b1105b0fc5b0e85b0d45b0c05b0ad5b,
        0x0995b0865b0725b05f5b04c5b0385b0255b0125afff5afed5afda5afc75afb55,
        0xafa25af905af7d5af6b5af595af475af355af235af115aeff5aeee5aedc5aecb,
        0x5aeb95aea85ae975ae855ae745ae635ae525ae425ae315ae205ae105adff5ade,
        0xf5adde5adce5adbe5adae5ad9e5ad8e5ad7e5ad6f5ad5f5ad4f5ad405ad305ad,
        0x215ad125ad035acf45ace55acd65acc75acb85acaa5ac9b5ac8d5ac7e5ac705a,
        0xc625ac545ac465ac385ac2a5ac1c5ac0e5ac015abf35abe65abd85abcb5abbe5,
        0xabb15aba45ab975ab8a5ab7d5ab715ab645ab585ab4b5ab3f5ab335ab275ab1a,
        0x5ab0f5ab035aaf75aaeb5aadf5aad45aac85aabd5aab25aaa75aa9c5aa915aa8,
        0x65aa7b5aa705aa655aa5b5aa505aa465aa3c5aa315aa275aa1d5aa135aa095aa,
        0x005a9f65a9ec5a9e35a9d95a9d05a9c75a9be5a9b55a9ac5a9a35a99a5a9915a,
        0x9895a9805a9785a96f5a9675a95f5a9575a94f5a9475a93f5a9375a9305a9285,
        0xa9215a9195a9125a90b5a9045a8fd5a8f65a8ef5a8e85a8e25a8db5a8d55a8cf,
        0x5a8c85a8c25a8bc5a8b65a8b05a8aa5a8a55a89f5a89a5a8945a88f5a88a5a88,
        0x55a8805a87b5a8765a8715a86c5a8685a8635a85f5a85b5a8575a8535a84f5a8,
        0x4b5a8475a8435a8405a83c5a8395a8355a8325a82f5a82c5a8295a8265a8245a,
        0x8215a81e5a81c5a81a5a8185a8155a8135a8115a8105a80e5a80c5a80b5a8095,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 133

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
        checkHeight grid (reachTick 74 133) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 133 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 133 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 133 :=
    scanned valid (by decide +kernel)

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 74 133 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P133
