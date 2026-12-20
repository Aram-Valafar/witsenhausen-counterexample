import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P215

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dbcf7db407da567d91a7d7967d5db7d3e87d1d37cfa07cd587cb007c8a,
        0x57c6457c3e57c1887bf347bce77baa57b86b7b63c7b4197b2037aff77adf57ac,
        0x007aa167a8367a6627a4977a2d67a12079f7379dce79c3479aa1799167979479,
        0x619794a77933b791d57907778f2078dce78c8378b3d789fe788c37878e7865e7,
        0x85337840d782ec781d0780b777fa377e9377d8877c8077b7c77a7c7797f77886,
        0x777917769f775af774c4773db772f577212771327705576f7b76ea376dce76cf,
        0xb76c2b76b5d76a92769c9769027683d7677b766ba765fc7654076486763cd763,
        0x1776262761b0760ff7605075fa275ef775e4d75da475cfd75c5875bb475b1275,
        0xa71759d27593475898757fd75763756cb756347559e7550975476753e4753537,
        0x52c475235751a87511c750917500774f7e74ef674e7074dea74d6574ce274c5f,
        0x74bdd74b5c74add74a5e749e074963748e67486b747f174777746fe746877460,
        0xf7459974524744af7443b743c874356742e474273742037419474125740b7740,
        0x4a73fdd73f7173f0673e9c73e3273dc873d6073cf873c9073c2a73bc373b5e73,
        0xaf973a9573a31739ce7396b73909738a773847737e67378673727736c87366a7,
        0x360c735af73552734f67349a7343f733e47338a73330732d77327e73226731ce,
        0x7317773120730c9730737301d72fc872f7372f1f72ecb72e7772e2472dd172d7,
        0xf72d2d72cdc72c8b72c3a72bea72b9a72b4a72afb72aac72a5e72a10729c2729,
        0x7572928728db7288f72843727f7727ac7276172716726cc7268272639725f072,
        0x5a77255e72516724ce724867243f723f8723b17236b72325722df72299722547,
        0x220f721cb7218672142720ff720bb720787203571ff371fb071f6e71f2c71eeb,
        0x71ea971e6871e2871de771da771d6771d2771ce871ca971c6a71c2b71bec71ba,
        0xe71b7071b3271af571ab871a7b71a3e71a01719c5719897194d71911718d6718,
        0x9b7186071825717eb717b0717767173c71703716c971690716577161e715e671,
        0x5ad715757153d71505714ce714967145f71428713f1713bb713847134e713187,
        0x12e2712ad71277712427120d711d8711a37116f7113b71107710d37109f7106b,
        0x710387100570fd170f9f70f6c70f3970f0770ed570ea370e7170e3f70e0d70dd,
        0xc70dab70d7a70d4970d1870ce870cb770c8770c5770c2770bf770bc870b9870b,
        0x6970b3a70b0b70adc70aad70a7f70a5070a22709f4709c6709987096b7093d70,
        0x910708e3708b6708897085c7082f70803707d7707aa7077e7075270727706fb7,
        0x06cf706a4706797064e70623705f8705cd705a2705787054e70523704f9704cf,
        0x704a67047c704527042970400703d7703ae703857035c703337030b702e2702b,
        0xa702927026a702427021a701f2701cb701a37017c701547012d70106700df700,
        0xb9700927006c700457001f6fff96ffd26ffad6ff876ff616ff3b6ff166fef06f,
        0xecb6fea66fe816fe5c6fe376fe126fded6fdc96fda46fd806fd5c6fd386fd146,
        0xfcf06fccc6fca86fc856fc616fc3e6fc1a6fbf76fbd46fbb16fb8e6fb6b6fb48,
        0x6fb266fb036fae16fabf6fa9c6fa7a6fa586fa366fa146f9f36f9d16f9b06f98,
        0xe6f96d6f94b6f92a6f9096f8e86f8c76f8a76f8866f8656f8456f8246f8046f7,
        0xe46f7c46f7a36f7836f7646f7446f7246f7046f6e56f6c56f6a66f6876f6686f,
        0x6496f62a6f60b6f5ec6f5cd6f5ae6f5906f5716f5536f5356f5166f4f86f4da6,
        0xf4bc6f49e6f4806f4636f4456f4276f40a6f3ec6f3cf6f3b26f3956f3786f35b,
        0x6f33e6f3216f3046f2e76f2cb6f2ae6f2926f2756f2596f23d6f2216f2056f1e,
        0x96f1cd6f1b16f1956f1796f15e6f1426f1276f10b6f0f06f0d56f0ba6f09f6f0,
        0x846f0696f04e6f0336f0186effe6efe36efc96efae6ef946ef7a6ef606ef456e,
        0xf2b6ef116eef76eede6eec46eeaa6ee916ee776ee5e6ee446ee2b6ee116edf86,
        0xeddf6edc66edad6ed946ed7b6ed636ed4a6ed316ed196ed006ece86eccf6ecb7,
        0x6ec9f6ec876ec6e6ec566ec3e6ec276ec0f6ebf76ebdf6ebc86ebb06eb996eb8,
        0x16eb6a6eb526eb3b6eb246eb0d6eaf66eadf6eac86eab16ea9a6ea846ea6d6ea,
        0x566ea406ea296ea136e9fd6e9e66e9d06e9ba6e9a46e98e6e9786e9626e94c6e,
        0x9366e9216e90b6e8f56e8e06e8ca6e8b56e8a06e88a6e8756e8606e84b6e8366,
        0xe8216e80c6e7f76e7e26e7ce6e7b96e7a46e7906e77b6e7676e7526e73e6e72a,
        0x6e7166e7026e6ed6e6d96e6c56e6b26e69e6e68a6e6766e6636e64f6e63b6e62,
        0x86e6146e6016e5ee6e5da6e5c76e5b46e5a16e58e6e57b6e5686e5556e5426e5,
        0x306e51d6e50a6e4f86e4e56e4d36e4c06e4ae6e49c6e48a6e4776e4656e4536e,
        0x4416e42f6e41d6e40b6e3fa6e3e86e3d66e3c56e3b36e3a16e3906e37f6e36d6,
        0xe35c6e34b6e33a6e3286e3176e3066e2f56e2e46e2d46e2c36e2b26e2a16e291,
        0x6e2806e26f6e25f6e24f6e23e6e22e6e21e6e20d6e1fd6e1ed6e1dd6e1cd6e1b,
        0xd6e1ad6e19d6e18e6e17e6e16e6e15e6e14f6e13f6e1306e1206e1116e1026e0,
        0xf36e0e36e0d46e0c56e0b66e0a76e0986e0896e07a6e06b6e05d6e04e6e03f6e,
        0x0316e0226e0146e0056dff76dfe96dfda6dfcc6dfbe6dfb06dfa26df946df866,
        0xdf786df6a6df5c6df4e6df416df336df256df186df0a6defd6deef6dee26ded5,
        0x6dec76deba6dead6dea06de936de866de796de6c6de5f6de526de466de396de2,
        0xc6de206de136de076ddfa6ddee6dde16ddd56ddc96ddbd6ddb16dda46dd986dd,
        0x8c6dd806dd756dd696dd5d6dd516dd456dd3a6dd2e6dd236dd176dd0c6dd006d,
        0xcf56dcea6dcde6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7b6dc716,
        0xdc666dc5b6dc516dc466dc3c6dc316dc276dc1c6dc126dc086dbfe6dbf36dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb76dbae6dba46db9a6db906db876db7d6db746db6,
        0xa6db616db586db4e6db456db3c6db336db296db206db176db0e6db056dafd6da,
        0xf46daeb6dae26dada6dad16dac86dac06dab76daaf6daa76da9e6da966da8e6d,
        0xa866da7d6da756da6d6da656da5d6da556da4e6da466da3e6da366da2f6da276,
        0xda206da186da116da096da026d9fb6d9f46d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b56d9ae6d9a76d9a16d99a6d9946d98d6d9876d9806d97a6d97,
        0x46d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9386d9326d92c6d9,
        0x276d9216d91c6d9166d9116d90b6d9066d9016d8fc6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d96d8d46d8cf6d8ca6d8c66d8c16d8bd6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8836d87f6d87b6d878,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8336d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dbe87db877daca7d9b67d8557d6b57d4de7d2d97d0b57ce767cc267c9cd7c76,
        0xf7c50f7c2b17c0597be087bbc07b9837b74f7b5267b30a7b0f97aef27acf77ab,
        0x077a9237a7497a5797a3b37a1f87a04679e9e79cff79b68799d979853796d579,
        0x55e793ef792867912478fca78e7578d2778bde78a9c7895f78827786f5785c77,
        0x849f7837c7825d781427802c77f1a77e0d77d0377bfd77afb779fd779027780b,
        0x7771777626775397744e7736777283771a2770c376fe776f0e76e3876d6476c9,
        0x276bc376af776a2c769657689f767db7671a7665b7659d764e27642976372762,
        0xbc7620976157760a775ff975f4c75ea175df875d5075caa75c0675b6375ac175,
        0xa2175983758e67584a757b0757177567f755e975553754c07542d7539c7530b7,
        0x527c751ee75162750d67504c74fc274f3a74eb374e2d74da774d2374ca074c1e,
        0x74b9d74b1c74a9d74a1e749a174924748a97482e747b47473b746c27464b745d,
        0x47455e744e974475744017438f7431d742ac7423b741cb7415c740ee74080740,
        0x1373fa773f3c73ed173e6673dfd73d9473d2c73cc473c5d73bf673b9073b2b73,
        0xac773a63739ff7399c7393a738d87387773816737b673757736f7736997363b7,
        0x35dd7358173524734c87346d73412733b77335d73304732ab73252731fa731a2,
        0x7314b730f47309e7304872ff372f9e72f4972ef572ea172e4e72dfb72da872d5,
        0x672d0472cb372c6272c1272bc272b7272b2272ad372a8572a37729e97299b729,
        0x4e72901728b5728697281d727d1727867273c726f1726a77265e72614725cb72,
        0x5827253a724f2724aa724637241b723d57238e7234872302722bc72277722327,
        0x21ed721a97216472120720dd7209a720577201471fd171f8f71f4d71f0b71eca,
        0x71e8971e4871e0771dc771d8771d4771d0771cc871c8971c4a71c0c71bcd71b8,
        0xf71b5171b1471ad671a9971a5c71a20719e3719a77196b7192f718f4718b8718,
        0x7d7184271808717cd717937175971720716e6716ad716747163b71602715c971,
        0x5917155971521714e9714b27147b714447140d713d6713a07136971333712fd7,
        0x12c8712927125d71228711f3711be711897115571121710ed710b97108571051,
        0x7101e70feb70fb870f8570f5270f2070eee70ebc70e8a70e5870e2670df570dc,
        0x370d9270d6170d3170d0070ccf70c9f70c6f70c3f70c0f70bdf70bb070b8170b,
        0x5170b2270af370ac570a9670a6870a3970a0b709dd709af70982709547092770,
        0x8f9708cc7089f708727084670819707ed707c070794707687073c70711706e57,
        0x06ba7068e70663706387060d705e2705b87058d70563705397050e704e4704bb,
        0x70491704677043e70414703eb703c27039970370703477031f702f6702ce702a,
        0x67027e702567022e70206701de701b77018f70168701417011a700f3700cc700,
        0xa57007f70058700327000c6ffe66ffbf6ff9a6ff746ff4e6ff286ff036fede6f,
        0xeb86fe936fe6e6fe496fe246fe006fddb6fdb76fd926fd6e6fd4a6fd266fd026,
        0xfcde6fcba6fc966fc736fc4f6fc2c6fc096fbe56fbc26fb9f6fb7d6fb5a6fb37,
        0x6fb156faf26fad06faad6fa8b6fa696fa476fa256fa046f9e26f9c06f99f6f97,
        0xd6f95c6f93b6f91a6f8f96f8d86f8b76f8966f8766f8556f8346f8146f7f46f7,
        0xd46f7b36f7936f7746f7546f7346f7146f6f56f6d56f6b66f6966f6776f6586f,
        0x6396f61a6f5fb6f5dc6f5be6f59f6f5816f5626f5446f5256f5076f4e96f4cb6,
        0xf4ad6f48f6f4716f4546f4366f4196f3fb6f3de6f3c06f3a36f3866f3696f34c,
        0x6f32f6f3126f2f66f2d96f2bc6f2a06f2836f2676f24b6f22f6f2136f1f76f1d,
        0xb6f1bf6f1a36f1876f16c6f1506f1356f1196f0fe6f0e36f0c76f0ac6f0916f0,
        0x766f05b6f0406f0266f00b6eff06efd66efbc6efa16ef876ef6d6ef526ef386e,
        0xf1e6ef046eeeb6eed16eeb76ee9d6ee846ee6a6ee516ee376ee1e6ee056edec6,
        0xedd36edba6eda16ed886ed6f6ed566ed3e6ed256ed0c6ecf46ecdb6ecc36ecab,
        0x6ec936ec7b6ec626ec4a6ec336ec1b6ec036ebeb6ebd36ebbc6eba46eb8d6eb7,
        0x56eb5e6eb476eb306eb186eb016eaea6ead36eabd6eaa66ea8f6ea786ea626ea,
        0x4b6ea356ea1e6ea086e9f16e9db6e9c56e9af6e9996e9836e96d6e9576e9416e,
        0x92c6e9166e9006e8eb6e8d56e8c06e8aa6e8956e8806e86b6e8556e8406e82b6,
        0xe8166e8026e7ed6e7d86e7c36e7af6e79a6e7866e7716e75d6e7486e7346e720,
        0x6e70c6e6f76e6e36e6cf6e6bc6e6a86e6946e6806e66c6e6596e6456e6326e61,
        0xe6e60b6e5f76e5e46e5d16e5be6e5ab6e5986e5856e5726e55f6e54c6e5396e5,
        0x266e5146e5016e4ef6e4dc6e4ca6e4b76e4a56e4936e4806e46e6e45c6e44a6e,
        0x4386e4266e4146e4036e3f16e3df6e3cd6e3bc6e3aa6e3996e3876e3766e3656,
        0xe3536e3426e3316e3206e30f6e2fe6e2ed6e2dc6e2cb6e2ba6e2aa6e2996e288,
        0x6e2786e2676e2576e2466e2366e2266e2156e2056e1f56e1e56e1d56e1c56e1b,
        0x56e1a56e1956e1866e1766e1666e1576e1476e1386e1286e1196e1096e0fa6e0,
        0xeb6e0dc6e0cd6e0be6e0ae6e09f6e0916e0826e0736e0646e0556e0476e0386e,
        0x02a6e01b6e00d6dffe6dff06dfe16dfd36dfc56dfb76dfa96df9b6df8d6df7f6,
        0xdf716df636df556df486df3a6df2c6df1f6df116df046def66dee96dedb6dece,
        0x6dec16deb46dea76de996de8c6de7f6de736de666de596de4c6de3f6de336de2,
        0x66de196de0d6de006ddf46dde86dddb6ddcf6ddc36ddb76ddab6dd9e6dd926dd,
        0x866dd7b6dd6f6dd636dd576dd4b6dd406dd346dd286dd1d6dd116dd066dcfb6d,
        0xcef6dce46dcd96dcce6dcc26dcb76dcac6dca16dc966dc8c6dc816dc766dc6b6,
        0xdc616dc566dc4b6dc416dc366dc2c6dc216dc176dc0d6dc036dbf86dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb36dba96db9f6db956db8c6db826db796db6f6db6,
        0x66db5c6db536db4a6db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae76dade6dad56dacd6dac46dabc6dab36daab6daa26da9a6da926da8a6d,
        0xa816da796da716da696da616da596da526da4a6da426da3a6da336da2b6da236,
        0xda1c6da146da0d6da066d9fe6d9f76d9f06d9e96d9e26d9db6d9d46d9cd6d9c6,
        0x6d9bf6d9b86d9b16d9ab6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x16d96a6d9646d95e6d9586d9526d94c6d9466d9406d93b6d9356d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a56d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 215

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
        checkHeight grid (reachTick 150 215) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 215 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 215 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 215 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 215 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 215 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 215 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 215 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 215 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 215 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 215 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P215
