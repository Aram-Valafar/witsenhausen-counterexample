import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP011P063

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000057c0057bff57bfd57bfb57bf857bf457bef57bea57be557bde57bd757bd,
        0x057bc757bbe57bb557baa57b9f57b9457b8757b7a57b6d57b5f57b5057b4057b,
        0x3057b2057b0e57afc57aea57ad657ac357aae57a9957a8357a6d57a5657a3f57,
        0xa2757a0e579f5579db579c0579a55798a5796e579515793457916578f7578d85,
        0x78b95789957878578575783557813577f0577cd577a9577845775f5773a57714,
        0x576ed576c65769f576775764e57625575fc575d2575a85757d5755157525574f,
        0x9574cc5749f574715744357414573e5573b6573865735557325572f3572c2572,
        0x8f5725d5722a571f7571c35718f5715a57125570f0570ba570845704d5701756,
        0xfdf56fa856f7056f3756eff56ec556e8c56e5256e1856dde56da356d6856d2c5,
        0x6cf056cb456c7856c3b56bfe56bc156b8356b4556b0756ac856a8956a4a56a0a,
        0x569cb5698a5694a5690a568c9568875684656804567c2567805673e566fb566b,
        0x85667556631565ee565aa5656656521564dd56498564535640e563c856382563,
        0x3c562f6562b05626956223561dc561955614d56106560be560765602e55fe655,
        0xf9e55f5555f0c55ec455e7a55e3155de855d9e55d5555d0b55cc155c7655c2c5,
        0x5be255b9755b4c55b0255ab755a6b55a20559d5559895593e558f2558a65585a,
        0x5580e557c15577555729556dc5568f55643555f6555a95555c5550f554c15547,
        0x455426553d95538b5533e552f0552a25525455206551b85516a5511b550cd550,
        0x7f5503054fe254f9354f4454ef654ea754e5854e0954dba54d6b54d1c54ccd54,
        0xc7e54c2e54bdf54b9054b4054af154aa254a5254a03549b35496354914548c45,
        0x487454825547d55478554735546e55469654646545f6545a65455654506544b6,
        0x5446654416543c65437654325542d55428554235541e55419554145540f5540a,
        0x4540545400453fb453f6453f1453ec353e7353e2353dd353d8353d3353ce353c,
        0x9253c4253bf253ba253b5253b0253ab253a6253a12539c25397253922538d253,
        0x88253832537e25379253742536f2536a25365253603535b35356353513534c35,
        0x347453424533d45338553335532e65329653247531f7531a85315853109530ba,
        0x5306a5301b52fcc52f7d52f2e52ede52e8f52e4052df152da252d5352d0452cb,
        0x652c6752c1852bc952b7b52b2c52add52a8f52a40529f2529a35295552907528,
        0xb85286a5281c527ce5277f52731526e35269552648525fa525ac5255e5251052,
        0x4c35247552427523da5238c5233f522f2522a4522575220a521bd52170521235,
        0x20d6520895203c51fef51fa251f5651f0951ebd51e7051e2451dd751d8b51d3e,
        0x51cf251ca651c5a51c0e51bc251b7651b2a51ade51a9351a47519fb519b05196,
        0x451919518cd5188251837517ec517a1517565170b516c0516755162a515df515,
        0x955154a51500514b55146b51420513d65138c51342512f8512ae512645121a51,
        0x1d0511875113d510f3510aa510605101750fce50f8450f3b50ef250ea950e605,
        0x0e1750dcf50d8650d3d50cf550cac50c6450c1b50bd350b8b50b4350afb50ab3,
        0x50a6b50a23509db509935094c50904508bd508755082e507e75079f507585071,
        0x1506ca506835063d505f6505af5056950522504dc504955044f50409503c3503,
        0x7d50337502f1502ab5026550220501da501945014f5010a500c45007f5003a4f,
        0xff54ffb04ff6b4ff274fee24fe9d4fe594fe144fdd04fd8b4fd474fd034fcbf4,
        0xfc7b4fc374fbf34fbb04fb6c4fb284fae54faa14fa5e4fa1b4f9d84f9944f951,
        0x4f90f4f8cc4f8894f8464f8044f7c14f77f4f73c4f6fa4f6b84f6764f6344f5f,
        0x24f5b04f56e4f52d4f4eb4f4aa4f4684f4274f3e64f3a44f3634f3224f2e14f2,
        0xa14f2604f21f4f1df4f19e4f15e4f11d4f0dd4f09d4f05d4f01d4efdd4ef9d4e,
        0xf5e4ef1e4eedf4ee9f4ee604ee214ede14eda24ed634ed244ece64eca74ec684,
        0xec2a4ebeb4ebad4eb6f4eb304eaf24eab44ea764ea384e9fb4e9bd4e97f4e942,
        0x4e9054e8c74e88a4e84d4e8104e7d34e7964e7594e71d4e6e04e6a44e6674e62,
        0xb4e5ef4e5b34e5774e53b4e4ff4e4c34e4884e44c4e4114e3d54e39a4e35f4e3,
        0x244e2e94e2ae4e2734e2384e1fe4e1c34e1894e14f4e1144e0da4e0a04e0664e,
        0x02c4dff34dfb94df7f4df464df0d4ded34de9a4de614de284ddef4ddb74dd7e4,
        0xdd454dd0d4dcd44dc9c4dc644dc2c4dbf44dbbc4db844db4c4db154dadd4daa6,
        0x4da6f4da374da004d9c94d9924d95c4d9254d8ee4d8b84d8814d84b4d8154d7d,
        0xf4d7a94d7734d73d4d7074d6d24d69c4d6674d6324d5fc4d5c74d5924d55e4d5,
        0x294d4f44d4c04d48b4d4574d4234d3ee4d3ba4d3864d3534d31f4d2eb4d2b84d,
        0x2844d2514d21e4d1eb4d1b84d1854d1524d11f4d0ed4d0ba4d0884d0564d0244,
        0xcff24cfc04cf8e4cf5c4cf2b4cef94cec84ce974ce664ce354ce044cdd34cda2,
        0x4cd724cd414cd114cce04ccb04cc804cc504cc204cbf14cbc14cb924cb624cb3,
        0x34cb044cad54caa64ca774ca484ca1a4c9eb4c9bd4c98f4c9614c9334c9054c8,
        0xd74c8a94c87c4c84f4c8214c7f44c7c74c79a4c76d4c7404c7144c6e74c6bb4c,
        0x68f4c6634c6374c60b4c5df4c5b34c5884c55c4c5314c5064c4db4c4b04c4854,
        0xc45a4c4304c4054c3db4c3b14c3874c35d4c3334c3094c2df4c2b64c28d4c263,
        0x4c23a4c2114c1e84c1c04c1974c16f4c1464c11e4c0f64c0ce4c0a64c07e4c05,
        0x74c02f4c0084bfe14bfb94bf924bf6c4bf454bf1e4bef84bed24beab4be854be,
        0x5f4be3a4be144bdee4bdc94bda44bd7e4bd594bd344bd104bceb4bcc74bca24b,
        0xc7e4bc5a4bc364bc124bbee4bbcb4bba74bb844bb614bb3e4bb1b4baf84bad64,
        0xbab34ba914ba6f4ba4d4ba2b4ba094b9e74b9c64b9a44b9834b9624b9414b920,
        0x4b8ff4b8df4b8be4b89e4b87e4b85e4b83e4b81f4b7ff4b7e04b7c04b7a14b78,
        0x24b7634b7454b7264b7084b6e94b6cb4b6ad4b68f4b6724b6544b6374b6194b5,
        0xfc4b5df4b5c34b5a64b5894b56d4b5514b5354b5194b4fd4b4e14b4c64b4ab4b,
        0x48f4b4744b45a4b43f4b4244b40a4b3f04b3d54b3bc4b3a24b3884b36f4b3554,
        0xb33c4b3234b30a4b2f14b2d94b2c04b2a84b2904b2784b2604b2494b2314b21a,
        0x4b2034b1ec4b1d54b1be4b1a84b1914b17b4b1654b14f4b1394b1244b10e4b0f,
        0x94b0e44b0cf4b0bb4b0a64b0924b07d4b0694b0554b0424b02e4b01a4b0074af,
        0xf44afe14afce4afbc4afa94af974af854af734af614af504af3e4af2d4af1c4a,
        0xf0b4aefa4aeea4aed94aec94aeb94aea94ae9a4ae8a4ae7b4ae6c4ae5d4ae4e4,
        0xae3f4ae314ae224ae144ae064adf84adeb4addd4add04adc34adb64ada94ad9d,
        0x4ad914ad844ad784ad6d4ad614ad554ad4a4ad3f4ad344ad2a4ad1f4ad154ad0,
        0xa4ad004acf74aced4ace44acda4acd14acc84acc04acb74acaf4aca74ac9f4ac,
        0x974ac904ac884ac814ac7a4ac734ac6d4ac664ac604ac5a4ac544ac4e4ac494a,
        0xc444ac3f4ac3a4ac354ac314ac2c4ac284ac244ac214ac1d4ac1a4ac174ac144,
        0xac114ac0f4ac0c4ac0a4ac084ac064ac054ac044ac034ac024ac014ac004ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x57c0057bff57bfe57bfc57bf957bf657bf257bed57be857be257bdb57bd357bc,
        0xb57bc357bb957baf57ba557b9957b8d57b8157b7457b6657b5757b4857b3857b,
        0x2857b1757b0557af357ae057acc57ab857aa457a8e57a7857a6257a4a57a3357,
        0xa1a57a01579e8579ce579b3579985797c5795f579425792557907578e8578c95,
        0x78a95788857867578465782457801577de577bb57796577725774d5772757701,
        0x576da576b35768b576635763a57611575e7575bd57592575675753b5750f574e,
        0x3574b6574885745a5742c573fd573cd5739e5736e5733d5730c572da572a8572,
        0x765724357210571dd571a957174571405710a570d55709f570695703256ffb56,
        0xfc356f8c56f5356f1b56ee256ea956e6f56e3556dfb56dc056d8556d4a56d0e5,
        0x6cd256c9656c5956c1c56bdf56ba256b6456b2656ae756aa856a6956a2a569ea,
        0x569aa5696a5692a568e9568a85686756825567e3567a15675f5671c566da5669,
        0x65665356610565cc5658856543564ff564ba5647556430563eb563a55635f563,
        0x19562d35628d56246561ff561b8561715612a560e25609a560525600a55fc255,
        0xf7955f3155ee855e9f55e5655e0c55dc355d7955d3055ce655c9c55c5155c075,
        0x5bbc55b7255b2755adc55a9155a46559fa559af5596355918558cc5588055834,
        0x557e85579b5574f55702556b6556695561c555cf5558255535554e85549b5544,
        0xd55400553b25536455317552c95527b5522d551df5519155142550f4550a6550,
        0x575500954fba54f6c54f1d54ece54e7f54e3054de154d9254d4354cf454ca554,
        0xc5654c0754bb754b6854b1954ac954a7a54a2a549db5498b5493c548ec5489c5,
        0x484c547fd547ad5475d5470d546bd5466e5461e545ce5457e5452e544de5448e,
        0x5443e543ee5439e5434d542fd542ad5425d5420d541bd5416d5411d540cd5407,
        0xc5402c53fdc53f8c53f3c53eec53e9b53e4b53dfb53dab53d5b53d0b53cba53c,
        0x6a53c1a53bca53b7a53b2a53ada53a8a53a3a539ea5399a5394a538fa538aa53,
        0x85a5380a537ba5376a5371a536ca5367a5362a535db5358b5353b534eb5349c5,
        0x344c533fc533ad5335d5330d532be5326e5321f531d05318053131530e153092,
        0x5304352ff352fa452f5552f0652eb752e6852e1952dca52d7b52d2c52cdd52c8,
        0xe52c3f52bf152ba252b5352b0552ab652a6752a19529ca5297c5292e528df528,
        0x9152843527f5527a7527585270a526bc5266e52621525d35258552537524e952,
        0x49c5244e52401523b35236652318522cb5227e52231521e35219652149520fc5,
        0x20af520625201651fc951f7c51f2f51ee351e9651e4a51dfd51db151d6551d18,
        0x51ccc51c8051c3451be851b9c51b5051b0451ab851a6d51a21519d65198a5193,
        0xf518f3518a85185d51811517c65177b51730516e55169a5164f51605515ba515,
        0x6f51525514da5149051446513fb513b1513675131d512d3512895123f511f551,
        0x1ab5116251118510cf510855103c50ff250fa950f6050f1750ece50e8550e3c5,
        0x0df350daa50d6250d1950cd050c8850c4050bf750baf50b6750b1f50ad750a8f,
        0x50a47509ff509b75096f50928508e050899508525080a507c35077c50735506e,
        0xe506a75066050619505d25058c50545504ff504b8504725042c503e6503a0503,
        0x5a50314502ce5028850242501fd501b7501725012c500e7500a25005d500184f,
        0xfd34ff8e4ff494ff044febf4fe7b4fe364fdf24fdae4fd694fd254fce14fc9d4,
        0xfc594fc154fbd14fb8e4fb4a4fb074fac34fa804fa3c4f9f94f9b64f9734f930,
        0x4f8ed4f8aa4f8684f8254f7e24f7a04f75e4f71b4f6d94f6974f6554f6134f5d,
        0x14f58f4f54d4f50c4f4ca4f4894f4474f4064f3c54f3844f3434f3024f2c14f2,
        0x804f2404f1ff4f1be4f17e4f13e4f0fd4f0bd4f07d4f03d4effd4efbd4ef7e4e,
        0xf3e4eefe4eebf4ee7f4ee404ee014edc24ed834ed444ed054ecc64ec884ec494,
        0xec0a4ebcc4eb8e4eb4f4eb114ead34ea954ea574ea1a4e9dc4e99e4e9614e923,
        0x4e8e64e8a94e86c4e82e4e7f24e7b54e7784e73b4e6ff4e6c24e6864e6494e60,
        0xd4e5d14e5954e5594e51d4e4e14e4a64e46a4e42e4e3f34e3b84e37c4e3414e3,
        0x064e2cb4e2914e2564e21b4e1e14e1a64e16c4e1324e0f74e0bd4e0834e0494e,
        0x0104dfd64df9c4df634df294def04deb74de7e4de454de0c4ddd34dd9a4dd624,
        0xdd294dcf14dcb84dc804dc484dc104dbd84dba04db684db314daf94dac24da8a,
        0x4da534da1c4d9e54d9ae4d9774d9404d90a4d8d34d89d4d8664d8304d7fa4d7c,
        0x44d78e4d7584d7224d6ed4d6b74d6824d64c4d6174d5e24d5ad4d5784d5434d5,
        0x0e4d4da4d4a54d4714d43d4d4084d3d44d3a04d36c4d3394d3054d2d14d29e4d,
        0x26b4d2374d2044d1d14d19e4d16c4d1394d1064d0d44d0a14d06f4d03d4d00b4,
        0xcfd94cfa74cf754cf444cf124cee14ceaf4ce7e4ce4d4ce1c4cdeb4cdba4cd8a,
        0x4cd594cd294ccf94ccc84cc984cc684cc384cc094cbd94cba94cb7a4cb4b4cb1,
        0xc4caec4cabd4ca8f4ca604ca314ca034c9d44c9a64c9784c94a4c91c4c8ee4c8,
        0xc04c8934c8654c8384c80b4c7dd4c7b04c7844c7574c72a4c6fe4c6d14c6a54c,
        0x6794c64d4c6214c5f54c5c94c59d4c5724c5474c51b4c4f04c4c54c49a4c4704,
        0xc4454c41a4c3f04c3c64c39c4c3724c3484c31e4c2f44c2cb4c2a14c2784c24f,
        0x4c2264c1fd4c1d44c1ab4c1834c15a4c1324c10a4c0e24c0ba4c0924c06a4c04,
        0x34c01b4bff44bfcd4bfa64bf7f4bf584bf324bf0b4bee54bebe4be984be724be,
        0x4c4be274be014bddc4bdb64bd914bd6c4bd474bd224bcfd4bcd94bcb44bc904b,
        0xc6c4bc484bc244bc004bbdd4bbb94bb964bb734bb4f4bb2c4bb0a4bae74bac44,
        0xbaa24ba804ba5e4ba3c4ba1a4b9f84b9d64b9b54b9944b9724b9514b9314b910,
        0x4b8ef4b8cf4b8ae4b88e4b86e4b84e4b82e4b80f4b7ef4b7d04b7b14b7924b77,
        0x34b7544b7354b7174b6f84b6da4b6bc4b69e4b6814b6634b6454b6284b60b4b5,
        0xee4b5d14b5b44b5984b57b4b55f4b5434b5274b50b4b4ef4b4d44b4b84b49d4b,
        0x4824b4674b44c4b4324b4174b3fd4b3e34b3c84b3af4b3954b37b4b3624b3494,
        0xb32f4b3174b2fe4b2e54b2cd4b2b44b29c4b2844b26c4b2544b23d4b2264b20e,
        0x4b1f74b1e04b1ca4b1b34b19c4b1864b1704b15a4b1444b12f4b1194b1044b0e,
        0xf4b0da4b0c54b0b04b09c4b0874b0734b05f4b04b4b0384b0244b0114affe4af,
        0xeb4afd84afc54afb34afa04af8e4af7c4af6a4af594af474af364af254af144a,
        0xf034aef24aee24aed14aec14aeb14aea14ae924ae824ae734ae644ae554ae464,
        0xae384ae294ae1b4ae0d4adff4adf24ade44add74adca4adbd4adb04ada34ad97,
        0x4ad8a4ad7e4ad724ad674ad5b4ad504ad454ad3a4ad2f4ad244ad1a4ad104ad0,
        0x54acfc4acf24ace84acdf4acd64accd4acc44acbb4acb34acab4aca34ac9b4ac,
        0x934ac8c4ac854ac7e4ac774ac704ac694ac634ac5d4ac574ac514ac4c4ac464a,
        0xc414ac3c4ac374ac334ac2e4ac2a4ac264ac224ac1f4ac1b4ac184ac154ac124,
        0xac104ac0d4ac0b4ac094ac074ac064ac044ac034ac024ac014ac014ac004ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 11 63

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
        checkHeight grid (reachTick 11 63) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 11 63 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 11 63 :=
    scanned valid (by decide +kernel)

private theorem range110_0 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 63 10752 10823 :=
    scanned valid (by decide +kernel)

private theorem range110_1 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 63 10824 10911 :=
    scanned valid (by decide +kernel)

private theorem range110_2 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 63 10912 11043 :=
    scanned valid (by decide +kernel)

private theorem range110_3 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 63 11044 11775 :=
    scanned valid (by decide +kernel)

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 63 :=
    (Slice.join 10911
        (Slice.join 10823
        range110_0
        range110_1)
        (Slice.join 11043
        range110_2
        range110_3))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 11 63 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP011P063
