import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fe773f6773ea773d9773c3773a97738a773667733e77311772e0772a,
        0xb7727177233771f1771ab7716277115770c47706f7701876fbd76f5f76efd76e,
        0x9976e3376dc976d5d76cef76c7e76c0b76b9676b1f76aa676a2b769af7693176,
        0x8b276831767af7672c766a7766227659c765157648d764047637b762f1762667,
        0x61db76150760c47603875fac75f2075e9375e0675d7975ced75c6075bd375b47,
        0x75aba75a2e759a2759167588a757fe75773756e87565e755d47554a754c07543,
        0x7753af753277529f75217751917510a7508474fff74f7a74ef674e7274dee74d,
        0x6c74ce974c6874be674b6674ae674a66749e774969748eb7486e747f17477574,
        0x6fa7467f746047458a745117449874420743a974332742bc74246741d07415c7,
        0x40e8740747400173f8f73f1d73eac73e3b73dcb73d5b73cec73c7d73c0f73ba2,
        0x73b3573ac873a5d739f1739867391c738b273849737e07377873710736a97364,
        0x2735dc7357673511734ac73448733e4733817331e732bb73259731f873197731,
        0x36730d6730777301772fb972f5a72efd72e9f72e4272de672d8a72d2e72cd372,
        0xc7872c1d72bc372b6a72b1172ab872a5f72a07729b07295972902728ab728557,
        0x2800727ab7275672701726ad7265972606725b3725607250e724bc7246a72419,
        0x723c87237872328722d87228872239721ea7219c7214e72100720b2720657201,
        0x871fcc71f8071f3471ee871e9d71e5271e0771dbd71d7371d2971ce071c9671c,
        0x4e71c0571bbd71b7571b2d71ae671a9f71a5871a11719cb719857193f718fa71,
        0x8b5718707182b717e7717a37175f7171b716d8716957165271610715cd7158b7,
        0x154971508714c7714867144571404713c4713847134471304712c57128671247,
        0x71208711ca7118c7114e71110710d271095710587101b70fde70fa270f6670f2,
        0xa70eee70eb270e7770e3c70e0170dc670d8c70d5170d1770cdd70ca470c6a70c,
        0x3170bf870bbf70b8670b4e70b1570add70aa570a6e70a36709ff709c77099070,
        0x95a70923708ed708b6708807084a70815707df707aa70775707407070b706d67,
        0x06a27066e7063970605705d27059e7056b7053770504704d17049f7046c70439,
        0x70407703d5703a370371703407030e702dd702ac7027b7024a70219701e9701b,
        0x8701887015870128700f8700c9700997006a7003b7000c6ffdd6ffae6ff7f6ff,
        0x516ff236fef46fec66fe986fe6b6fe3d6fe106fde26fdb56fd886fd5b6fd2e6f,
        0xd026fcd56fca96fc7d6fc516fc256fbf96fbcd6fba16fb766fb4b6fb206faf56,
        0xfaca6fa9f6fa746fa4a6fa1f6f9f56f9cb6f9a16f9776f94d6f9236f8fa6f8d0,
        0x6f8a76f87e6f8556f82c6f8036f7da6f7b26f7896f7616f7396f7116f6e96f6c,
        0x16f6996f6716f64a6f6226f5fb6f5d46f5ad6f5866f55f6f5386f5126f4eb6f4,
        0xc56f49e6f4786f4526f42c6f4066f3e16f3bb6f3956f3706f34b6f3256f3006f,
        0x2db6f2b66f2926f26d6f2486f2246f1ff6f1db6f1b76f1936f16f6f14b6f1276,
        0xf1036f0e06f0bc6f0996f0766f0526f02f6f00c6efe96efc76efa46ef816ef5f,
        0x6ef3c6ef1a6eef86eed66eeb46ee926ee706ee4e6ee2c6ee0b6ede96edc86eda,
        0x76ed866ed646ed436ed226ed026ece16ecc06eca06ec7f6ec5f6ec3e6ec1e6eb,
        0xfe6ebde6ebbe6eb9e6eb7e6eb5f6eb3f6eb206eb006eae16eac26eaa26ea836e,
        0xa646ea456ea276ea086e9e96e9cb6e9ac6e98e6e96f6e9516e9336e9156e8f76,
        0xe8d96e8bb6e89d6e8806e8626e8446e8276e80a6e7ec6e7cf6e7b26e7956e778,
        0x6e75b6e73e6e7216e7056e6e86e6cc6e6af6e6936e6776e65a6e63e6e6226e60,
        0x66e5ea6e5cf6e5b36e5976e57c6e5606e5456e5296e50e6e4f36e4d86e4bd6e4,
        0xa26e4876e46c6e4516e4366e41c6e4016e3e76e3cc6e3b26e3976e37d6e3636e,
        0x3496e32f6e3156e2fb6e2e26e2c86e2ae6e2956e27b6e2626e2486e22f6e2166,
        0xe1fd6e1e46e1cb6e1b26e1996e1806e1676e14e6e1366e11d6e1056e0ec6e0d4,
        0x6e0bc6e0a46e08b6e0736e05b6e0436e02b6e0146dffc6dfe46dfcd6dfb56df9,
        0xe6df866df6f6df576df406df296df126defb6dee46decd6deb66de9f6de896de,
        0x726de5b6de456de2e6de186de026ddeb6ddd56ddbf6dda96dd936dd7d6dd676d,
        0xd516dd3b6dd266dd106dcfa6dce56dccf6dcba6dca56dc8f6dc7a6dc656dc506,
        0xdc3b6dc266dc116dbfc6dbe76dbd36dbbe6dba96db956db806db6c6db576db43,
        0x6db2f6db1a6db066daf26dade6daca6dab66daa26da8f6da7b6da676da536da4,
        0x06da2c6da196da056d9f26d9df6d9cc6d9b86d9a56d9926d97f6d96c6d9596d9,
        0x476d9346d9216d90e6d8fc6d8e96d8d76d8c46d8b26d8a06d88d6d87b6d8696d,
        0x8576d8456d8336d8216d80f6d7fd6d7eb6d7da6d7c86d7b66d7a56d7936d7826,
        0xd7716d75f6d74e6d73d6d72b6d71a6d7096d6f86d6e76d6d66d6c66d6b56d6a4,
        0x6d6936d6836d6726d6626d6516d6416d6306d6206d6106d6006d5ef6d5df6d5c,
        0xf6d5bf6d5af6d5a06d5906d5806d5706d5616d5516d5416d5326d5226d5136d5,
        0x046d4f46d4e56d4d66d4c76d4b86d4a96d49a6d48b6d47c6d46d6d45e6d44f6d,
        0x4416d4326d4236d4156d4066d3f86d3ea6d3db6d3cd6d3bf6d3b16d3a36d3946,
        0xd3866d3796d36b6d35d6d34f6d3416d3336d3266d3186d30b6d2fd6d2f06d2e2,
        0x6d2d56d2c86d2ba6d2ad6d2a06d2936d2866d2796d26c6d25f6d2526d2456d23,
        0x96d22c6d21f6d2136d2066d1fa6d1ed6d1e16d1d56d1c86d1bc6d1b06d1a46d1,
        0x986d18c6d1806d1746d1686d15c6d1506d1456d1396d12d6d1226d1166d10b6d,
        0x0ff6d0f46d0e86d0dd6d0d26d0c76d0bc6d0b06d0a56d09a6d0906d0856d07a6,
        0xd06f6d0646d05a6d04f6d0446d03a6d02f6d0256d01b6d0106d0066cffc6cff1,
        0x6cfe76cfdd6cfd36cfc96cfbf6cfb56cfac6cfa26cf986cf8e6cf856cf7b6cf7,
        0x26cf686cf5f6cf556cf4c6cf436cf396cf306cf276cf1e6cf156cf0c6cf036ce,
        0xfa6cef16cee86cee06ced76cece6cec66cebd6ceb56ceac6cea46ce9b6ce936c,
        0xe8b6ce836ce7b6ce726ce6a6ce626ce5a6ce536ce4b6ce436ce3b6ce346ce2c6,
        0xce246ce1d6ce156ce0e6ce066cdff6cdf86cdf16cde96cde26cddb6cdd46cdcd,
        0x6cdc66cdbf6cdb86cdb26cdab6cda46cd9e6cd976cd906cd8a6cd846cd7d6cd7,
        0x76cd716cd6a6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd246cd1e6cd196cd136cd0e6cd086cd036ccfe6ccf96ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd66ccd16cccc6ccc76ccc36ccbe6ccba6ccb56ccb16ccac6,
        0xcca86cca46cca06cc9c6cc976cc936cc8f6cc8b6cc886cc846cc806cc7c6cc79,
        0x6cc756cc716cc6e6cc6a6cc676cc646cc606cc5d6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc456cc426cc406cc3d6cc3a6cc386cc356cc336cc316cc2e6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc186cc176cc156c,
        0xc146cc126cc116cc0f6cc0e6cc0d6cc0c6cc0b6cc096cc086cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773ff773fa773f0773e2773ce773b677399773787735277328772f9772c57728,
        0xe7725277212771ce771877713b770ec770997704376fea76f8e76f2e76ecb76e,
        0x6676dfe76d9376d2676cb676c4476bd076b5a76ae276a68769ed76970768f176,
        0x871767f07676d766e976664765df76558764d076448763bf76335762ab762207,
        0x61957610a7607e75ff275f6575ed975e4c75dc075d3375ca675c1975b8d75b00,
        0x75a74759e77595b758d075844757b97572e756a3756197558f755057547c753f,
        0x37536a752e27525b751d47514d750c77504174fbc74f3874eb374e3074dad74d,
        0x2a74ca874c2774ba674b2674aa674a27749a87492a748ac7482f747b37473774,
        0x6bc74641745c77454e744d57445c743e47436d742f7742807420b74196741227,
        0x40ae7403b73fc873f5673ee473e7373e0373d9373d2373cb473c4673bd873b6b,
        0x73afe73a9273a27739bc73951738e77387d73814737ac73744736dc736757360,
        0xf735a973543734de7347a73416733b27334f732ec7328a73228731c773166731,
        0x06730a67304772fe872f8972f2b72ece72e7172e1472db872d5c72d0072ca572,
        0xc4a72bf072b9672b3d72ae472a8b72a33729dc729847292d728d7728807282b7,
        0x27d5727807272b726d77268372630725dc7258972537724e57249372442723f1,
        0x723a07235072300722b07226172212721c37217572127720d97208c7203f71ff,
        0x271fa671f5971f0e71ec271e7771e2c71de271d9871d4e71d0471cbb71c7271c,
        0x2971be171b9971b5171b0971ac271a7b71a34719ee719a8719627191c718d771,
        0x8927184d71809717c5717817173d716fa716b67167371631715ee715ac7156a7,
        0x1529714e7714a67146571424713e4713a47136471324712e5712a57126671228,
        0x711e9711ab7116d7112f710f1710b4710767103970ffd70fc070f8470f4870f0,
        0xc70ed070e9570e5970e1e70de470da970d6f70d3470cfa70cc170c8770c4e70c,
        0x1470bdb70ba370b6a70b3170af970ac170a8970a5270a1a709e3709ac7097570,
        0x93e70908708d17089b7086570830707fa707c57078f7075a70725706f1706bc7,
        0x0688706537061f705ec705b870584705517051e704eb704b8704857045370420,
        0x703ee703bc7038a7035870327702f6702c470293702627023270201701d0701a,
        0x0701707014070110700e0700b17008170052700236fff46ffc56ff976ff686ff,
        0x3a6ff0b6fedd6feaf6fe826fe546fe266fdf96fdcc6fd9f6fd726fd456fd186f,
        0xceb6fcbf6fc936fc676fc3b6fc0f6fbe36fbb76fb8c6fb606fb356fb0a6fadf6,
        0xfab46fa896fa5f6fa346fa0a6f9e06f9b66f98c6f9626f9386f90f6f8e56f8bc,
        0x6f8926f8696f8406f8176f7ef6f7c66f79e6f7756f74d6f7256f6fd6f6d56f6a,
        0xd6f6856f65e6f6366f60f6f5e86f5c06f5996f5726f54c6f5256f4fe6f4d86f4,
        0xb26f48b6f4656f43f6f4196f3f36f3ce6f3a86f3836f35d6f3386f3136f2ee6f,
        0x2c96f2a46f27f6f25a6f2366f2116f1ed6f1c96f1a56f1816f15d6f1396f1156,
        0xf0f26f0ce6f0ab6f0876f0646f0416f01e6effb6efd86efb56ef936ef706ef4e,
        0x6ef2b6ef096eee76eec56eea36ee816ee5f6ee3d6ee1c6edfa6edd96edb76ed9,
        0x66ed756ed546ed336ed126ecf16ecd16ecb06ec8f6ec6f6ec4f6ec2e6ec0e6eb,
        0xee6ebce6ebae6eb8e6eb6f6eb4f6eb2f6eb106eaf16ead16eab26ea936ea746e,
        0xa556ea366ea176e9f86e9da6e9bb6e99d6e97e6e9606e9426e9246e9066e8e86,
        0xe8ca6e8ac6e88e6e8716e8536e8366e8186e7fb6e7de6e7c16e7a36e7866e769,
        0x6e74d6e7306e7136e6f76e6da6e6be6e6a16e6856e6696e64c6e6306e6146e5f,
        0x86e5dd6e5c16e5a56e5896e56e6e5526e5376e51c6e5006e4e56e4ca6e4af6e4,
        0x946e4796e45e6e4446e4296e40e6e3f46e3d96e3bf6e3a56e38a6e3706e3566e,
        0x33c6e3226e3086e2ee6e2d56e2bb6e2a16e2886e26e6e2556e23c6e2226e2096,
        0xe1f06e1d76e1be6e1a56e18c6e1736e15b6e1426e12a6e1116e0f96e0e06e0c8,
        0x6e0b06e0976e07f6e0676e04f6e0376e0206e0086dff06dfd86dfc16dfa96df9,
        0x26df7a6df636df4c6df356df1e6df066deef6ded96dec26deab6de946de7d6de,
        0x676de506de3a6de236de0d6ddf76dde06ddca6ddb46dd9e6dd886dd726dd5c6d,
        0xd466dd316dd1b6dd056dcf06dcda6dcc56dcaf6dc9a6dc856dc706dc5a6dc456,
        0xdc306dc1b6dc066dbf26dbdd6dbc86dbb36db9f6db8a6db766db616db4d6db39,
        0x6db256db106dafc6dae86dad46dac06daac6da986da856da716da5d6da4a6da3,
        0x66da236da0f6d9fc6d9e86d9d56d9c26d9af6d99c6d9896d9766d9636d9506d9,
        0x3d6d92a6d9186d9056d8f36d8e06d8ce6d8bb6d8a96d8966d8846d8726d8606d,
        0x84e6d83c6d82a6d8186d8066d7f46d7e36d7d16d7bf6d7ae6d79c6d78b6d7796,
        0xd7686d7576d7456d7346d7236d7126d7016d6f06d6df6d6ce6d6bd6d6ac6d69c,
        0x6d68b6d67a6d66a6d6596d6496d6396d6286d6186d6086d5f86d5e76d5d76d5c,
        0x76d5b76d5a76d5986d5886d5786d5686d5596d5496d53a6d52a6d51b6d50b6d4,
        0xfc6d4ed6d4dd6d4ce6d4bf6d4b06d4a16d4926d4836d4746d4656d4576d4486d,
        0x4396d42b6d41c6d40e6d3ff6d3f16d3e26d3d46d3c66d3b86d3aa6d39c6d38d6,
        0xd3806d3726d3646d3566d3486d33a6d32d6d31f6d3116d3046d2f66d2e96d2dc,
        0x6d2ce6d2c16d2b46d2a76d29a6d28c6d27f6d2726d2666d2596d24c6d23f6d23,
        0x26d2266d2196d20d6d2006d1f46d1e76d1db6d1ce6d1c26d1b66d1aa6d19e6d1,
        0x926d1866d17a6d16e6d1626d1566d14a6d13f6d1336d1276d11c6d1106d1056d,
        0x0f96d0ee6d0e36d0d86d0cc6d0c16d0b66d0ab6d0a06d0956d08a6d07f6d0746,
        0xd06a6d05f6d0546d04a6d03f6d0356d02a6d0206d0156d00b6d0016cff76cfec,
        0x6cfe26cfd86cfce6cfc46cfba6cfb06cfa76cf9d6cf936cf896cf806cf766cf6,
        0xd6cf636cf5a6cf516cf476cf3e6cf356cf2c6cf226cf196cf106cf076cefe6ce,
        0xf66ceed6cee46cedb6ced36ceca6cec16ceb96ceb06cea86cea06ce976ce8f6c,
        0xe876ce7f6ce776ce6e6ce666ce5e6ce576ce4f6ce476ce3f6ce376ce306ce286,
        0xce216ce196ce126ce0a6ce036cdfb6cdf46cded6cde66cddf6cdd86cdd16cdca,
        0x6cdc36cdbc6cdb56cdae6cda86cda16cd9a6cd946cd8d6cd876cd806cd7a6cd7,
        0x46cd6d6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd326cd2c6cd,
        0x266cd216cd1b6cd166cd106cd0b6cd066cd006ccfb6ccf66ccf16ccec6cce76c,
        0xce26ccdd6ccd86ccd36ccce6ccca6ccc56ccc06ccbc6ccb76ccb36ccaf6ccaa6,
        0xcca66cca26cc9e6cc996cc956cc916cc8d6cc896cc866cc826cc7e6cc7a6cc77,
        0x6cc736cc706cc6c6cc696cc656cc626cc5f6cc5b6cc586cc556cc526cc4f6cc4,
        0xc6cc496cc466cc446cc416cc3e6cc3c6cc396cc376cc346cc326cc2f6cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc146c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 189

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
        checkHeight grid (reachTick 147 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 189 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 189 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 189 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 189 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 189 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 189 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P189
