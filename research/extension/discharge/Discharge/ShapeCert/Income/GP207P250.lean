import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867f6867d8867a586760867078669e8662286598864fe86457863a2862e,
        0x386219861458606985f8785e9e85db085cbe85bc785acf859d4858d7857d9856,
        0xda855dc854dd853df852e1851e5850ea84ff184ef984e0484d1084c1e84b2e84,
        0xa41849568486d84786846a2845c1844e2844058432a842538417d840aa83fd98,
        0x3f0b83e3f83d7583cae83be983b2683a65839a7838eb8383183778836c28360e,
        0x8355c834ac833fe83352832a7831ff83158830b38301082f6e82ecf82e3082d9,
        0x482cf982c6082bc882b3182a9d82a0982977828e782858827ca8273e826b3826,
        0x29825a082519824938240f8238b823098228882208821898210b8208e8201381,
        0xf9881f1f81ea681e2f81db881d4381cce81c5b81be881b7681b0681a9681a278,
        0x19b88194b818df81873818088179e81735816cd81665815ff8159881533814ce,
        0x8146b81408813a581343812e28128281222811c38116581107810aa8104e80ff,
        0x280f9780f3c80ee280e8980e3080dd880d8080d2980cd280c7c80c2780bd280b,
        0x7e80b2a80ad680a8480a31809df8098e8093d808ed8089d8084e807ff807b080,
        0x76280715806c88067b8062f805e3805988054d80503804b98046f80426803dd8,
        0x03948034c80305802be8027780230801ea801a48015f8011a800d6800918004d,
        0x8000a7ffc77ff847ff417feff7febd7fe7c7fe3b7fdfa7fdb97fd797fd397fcf,
        0xa7fcbb7fc7c7fc3d7fbff7fbc17fb837fb467fb097facc7fa8f7fa537fa177f9,
        0xdb7f9a07f9657f92a7f8f07f8b57f87b7f8427f8087f7cf7f7967f75d7f7257f,
        0x6ed7f6b57f67d7f6467f60e7f5d77f5a17f56a7f5347f4fe7f4c87f4937f45d7,
        0xf4287f3f47f3bf7f38b7f3567f3227f2ef7f2bb7f2887f2557f2227f1ef7f1bd,
        0x7f18b7f1597f1277f0f57f0c47f0937f0627f0317f0007efd07efa07ef707ef4,
        0x07ef107eee17eeb17ee827ee547ee257edf67edc87ed9a7ed6c7ed3e7ed107ec,
        0xe37ecb67ec897ec5c7ec2f7ec027ebd67ebaa7eb7e7eb527eb267eafa7eacf7e,
        0xaa47ea797ea4e7ea237e9f87e9ce7e9a37e9797e94f7e9267e8fc7e8d27e8a97,
        0xe8807e8577e82e7e8057e7dc7e7b47e78b7e7637e73b7e7137e6eb7e6c47e69c,
        0x7e6757e64e7e6267e6007e5d97e5b27e58b7e5657e53f7e5197e4f37e4cd7e4a,
        0x77e4817e45c7e4367e4117e3ec7e3c77e3a27e37d7e3597e3347e3107e2ec7e2,
        0xc87e2a47e2807e25c7e2387e2157e1f17e1ce7e1ab7e1887e1657e1427e11f7e,
        0x0fd7e0da7e0b87e0957e0737e0517e02f7e00d7dfec7dfca7dfa97df877df667,
        0xdf457df247df037dee27dec17dea07de807de5f7de3f7de1f7ddff7dddf7ddbf,
        0x7dd9f7dd7f7dd5f7dd407dd207dd017dce27dcc37dca47dc857dc667dc477dc2,
        0x87dc0a7dbeb7dbcd7dbaf7db907db727db547db367db187dafb7dadd7dac07da,
        0xa27da857da677da4a7da2d7da107d9f37d9d67d9b97d99d7d9807d9647d9477d,
        0x92b7d90f7d8f27d8d67d8ba7d89e7d8837d8677d84b7d82f7d8147d7f97d7dd7,
        0xd7c27d7a77d78c7d7717d7567d73b7d7207d7057d6eb7d6d07d6b67d69b7d681,
        0x7d6677d64c7d6327d6187d5fe7d5e57d5cb7d5b17d5977d57e7d5647d54b7d53,
        0x27d5187d4ff7d4e67d4cd7d4b47d49b7d4827d4697d4517d4387d4207d4077d3,
        0xef7d3d67d3be7d3a67d38e7d3767d35e7d3467d32e7d3167d2fe7d2e77d2cf7d,
        0x2b87d2a07d2897d2717d25a7d2437d22c7d2157d1fe7d1e77d1d07d1b97d1a27,
        0xd18c7d1757d15f7d1487d1327d11b7d1057d0ef7d0d97d0c37d0ad7d0977d081,
        0x7d06b7d0557d03f7d02a7d0147cffe7cfe97cfd47cfbe7cfa97cf947cf7e7cf6,
        0x97cf547cf3f7cf2a7cf157cf017ceec7ced77cec27ceae7ce997ce857ce707ce,
        0x5c7ce487ce337ce1f7ce0b7cdf77cde37cdcf7cdbb7cda77cd947cd807cd6c7c,
        0xd587cd457cd317cd1e7cd0b7ccf77cce47ccd17ccbd7ccaa7cc977cc847cc717,
        0xcc5e7cc4b7cc397cc267cc137cc007cbee7cbdb7cbc97cbb67cba47cb927cb7f,
        0x7cb6d7cb5b7cb497cb377cb257cb137cb017caef7cadd7cacb7cab97caa87ca9,
        0x67ca857ca737ca627ca507ca3f7ca2d7ca1c7ca0b7c9fa7c9e97c9d87c9c77c9,
        0xb67c9a57c9947c9837c9727c9617c9517c9407c92f7c91f7c90e7c8fe7c8ee7c,
        0x8dd7c8cd7c8bd7c8ac7c89c7c88c7c87c7c86c7c85c7c84c7c83c7c82c7c81d7,
        0xc80d7c7fd7c7ed7c7de7c7ce7c7bf7c7af7c7a07c7917c7817c7727c7637c753,
        0x7c7447c7357c7267c7177c7087c6f97c6ea7c6dc7c6cd7c6be7c6af7c6a17c69,
        0x27c6837c6757c6667c6587c64a7c63b7c62d7c61f7c6107c6027c5f47c5e67c5,
        0xd87c5ca7c5bc7c5ae7c5a07c5927c5857c5777c5697c55b7c54e7c5407c5337c,
        0x5257c5187c50a7c4fd7c4f07c4e27c4d57c4c87c4bb7c4ae7c4a17c4947c4877,
        0xc47a7c46d7c4607c4537c4467c4397c42d7c4207c4137c4077c3fa7c3ee7c3e1,
        0x7c3d57c3c97c3bc7c3b07c3a47c3987c38b7c37f7c3737c3677c35b7c34f7c34,
        0x37c3377c32b7c3207c3147c3087c2fc7c2f17c2e57c2da7c2ce7c2c37c2b77c2,
        0xac7c2a07c2957c28a7c27e7c2737c2687c25d7c2527c2477c23c7c2317c2267c,
        0x21b7c2107c2057c1fa7c1f07c1e57c1da7c1d07c1c57c1bb7c1b07c1a67c19b7,
        0xc1917c1867c17c7c1727c1687c15d7c1537c1497c13f7c1357c12b7c1217c117,
        0x7c10d7c1037c0f97c0f07c0e67c0dc7c0d27c0c97c0bf7c0b67c0ac7c0a37c09,
        0x97c0907c0867c07d7c0747c06b7c0617c0587c04f7c0467c03d7c0347c02b7c0,
        0x227c0197c0107c0077bffe7bff67bfed7bfe47bfdc7bfd37bfca7bfc27bfb97b,
        0xfb17bfa97bfa07bf987bf8f7bf877bf7f7bf777bf6f7bf667bf5e7bf567bf4e7,
        0xbf467bf3e7bf367bf2f7bf277bf1f7bf177bf0f7bf087bf007bef87bef17bee9,
        0x7bee27beda7bed37becc7bec47bebd7beb67beae7bea77bea07be997be927be8,
        0xb7be847be7d7be767be6f7be687be617be5a7be547be4d7be467be407be397be,
        0x327be2c7be257be1f7be187be127be0c7be057bdff7bdf97bdf37bded7bde67b,
        0xde07bdda7bdd47bdce7bdc87bdc27bdbd7bdb77bdb17bdab7bda57bda07bd9a7,
        0xbd957bd8f7bd897bd847bd7e7bd797bd747bd6e7bd697bd647bd5e7bd597bd54,
        0x7bd4f7bd4a7bd457bd407bd3b7bd367bd317bd2c7bd277bd237bd1e7bd197bd1,
        0x47bd107bd0b7bd077bd027bcfe7bcf97bcf57bcf07bcec7bce87bce47bcdf7bc,
        0xdb7bcd77bcd37bccf7bccb7bcc77bcc37bcbf7bcbb7bcb77bcb37bcb07bcac7b,
        0xca87bca57bca17bc9e7bc9a7bc967bc937bc907bc8c7bc897bc867bc827bc7f7,
        0xbc7c7bc797bc767bc737bc707bc6d7bc6a7bc677bc647bc617bc5e7bc5c7bc59,
        0x7bc567bc547bc517bc4e7bc4c7bc497bc477bc457bc427bc407bc3e7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc267bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc157bc137bc127bc117bc107b,
        0xc0f7bc0d7bc0c7bc0b7bc0a7bc0a7bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867fb867e7867be8678286733866d286660865dd8654b864aa863fc863428627,
        0xd861ae860d685ff785f1185e2685d3685c4285b4a85a50859548585785758856,
        0x5a8555b8545d8535f85262851678506d84f7484e7e84d8984c9684ba584ab784,
        0x9ca848e0847f98471384631845508447284397842be841e7841138404183f718,
        0x3ea483dd983d1183c4b83b8783ac583a05839488388d837d48371d83668835b5,
        0x8350483455833a7832fc83253831ab831058306182fbf82f1e82e7f82de282d4,
        0x682cac82c1382b7c82ae782a52829c08292f8289f8281182783826f88266d825,
        0xe48255d824d682451823cc8234a822c882247821c88214a820cc8205081fd581,
        0xf5b81ee281e6a81df381d7d81d0881c9481c2181baf81b3e81acd81a5e819ef8,
        0x198281915818a98183e817d38176a817018169981632815cb81566815018149c,
        0x81439813d68137481313812b281252811f38119481136810d98107c8102080fc,
        0x480f6980f0f80eb580e5c80e0480dac80d5480cfd80ca780c5180bfc80ba880b,
        0x5380b0080aad80a5a80a08809b78096680915808c58087580826807d78078980,
        0x73c806ee806a18065580609805bd8057280528804dd804948044a80401803b98,
        0x037080329802e18029a802538020d801c7801828013d800f8800b38006f8002c,
        0x7ffe87ffa57ff637ff207fede7fe9d7fe5b7fe1a7fdda7fd997fd597fd1a7fcd,
        0xa7fc9b7fc5c7fc1e7fbe07fba27fb647fb277faea7faae7fa717fa357f9f97f9,
        0xbe7f9837f9487f90d7f8d27f8987f85e7f8257f7eb7f7b27f77a7f7417f7097f,
        0x6d17f6997f6617f62a7f5f37f5bc7f5857f54f7f5197f4e37f4ad7f4787f4437,
        0xf40e7f3d97f3a57f3707f33c7f3097f2d57f2a27f26e7f23b7f2097f1d67f1a4,
        0x7f1727f1407f10e7f0dd7f0ab7f07a7f0497f0197efe87efb87ef887ef587ef2,
        0x87eef87eec97ee9a7ee6b7ee3c7ee0e7eddf7edb17ed837ed557ed277ecfa7ec,
        0xcc7ec9f7ec727ec457ec197ebec7ebc07eb947eb687eb3c7eb107eae57eab97e,
        0xa8e7ea637ea387ea0e7e9e37e9b97e98e7e9647e93a7e9117e8e77e8be7e8947,
        0xe86b7e8427e8197e7f07e7c87e79f7e7777e74f7e7277e6ff7e6d77e6b07e688,
        0x7e6617e63a7e6137e5ec7e5c57e59f7e5787e5527e52c7e5067e4e07e4ba7e49,
        0x47e46f7e4497e4247e3ff7e3da7e3b57e3907e36b7e3477e3227e2fe7e2da7e2,
        0xb67e2927e26e7e24a7e2267e2037e1e07e1bc7e1997e1767e1537e1317e10e7e,
        0x0eb7e0c97e0a77e0847e0627e0407e01e7dffd7dfdb7dfb97df987df777df557,
        0xdf347df137def27ded17deb17de907de707de4f7de2f7de0f7ddef7ddcf7ddaf,
        0x7dd8f7dd6f7dd507dd307dd117dcf17dcd27dcb37dc947dc757dc567dc387dc1,
        0x97dbfb7dbdc7dbbe7db9f7db817db637db457db277db0a7daec7dace7dab17da,
        0x937da767da597da3c7da1e7da017d9e57d9c87d9ab7d98e7d9727d9557d9397d,
        0x91d7d9007d8e47d8c87d8ac7d8907d8757d8597d83d7d8227d8067d7eb7d7d07,
        0xd7b47d7997d77e7d7637d7487d72d7d7137d6f87d6dd7d6c37d6a87d68e7d674,
        0x7d65a7d63f7d6257d60b7d5f17d5d87d5be7d5a47d58b7d5717d5587d53e7d52,
        0x57d50c7d4f37d4d97d4c07d4a77d48f7d4767d45d7d4447d42c7d4137d3fb7d3,
        0xe27d3ca7d3b27d39a7d3827d36a7d3527d33a7d3227d30a7d2f27d2db7d2c37d,
        0x2ac7d2947d27d7d2667d24e7d2377d2207d2097d1f27d1db7d1c57d1ae7d1977,
        0xd1807d16a7d1537d13d7d1267d1107d0fa7d0e47d0ce7d0b87d0a27d08c7d076,
        0x7d0607d04a7d0347d01f7d0097cff47cfde7cfc97cfb47cf9e7cf897cf747cf5,
        0xf7cf4a7cf357cf207cf0b7cef67cee17cecd7ceb87cea47ce8f7ce7b7ce667ce,
        0x527ce3e7ce297ce157ce017cded7cdd97cdc57cdb17cd9d7cd8a7cd767cd627c,
        0xd4f7cd3b7cd287cd147cd017cced7ccda7ccc77ccb47cca17cc8e7cc7b7cc687,
        0xcc557cc427cc2f7cc1c7cc0a7cbf77cbe57cbd27cbc07cbad7cb9b7cb887cb76,
        0x7cb647cb527cb407cb2e7cb1c7cb0a7caf87cae67cad47cac27cab17ca9f7ca8,
        0xd7ca7c7ca6a7ca597ca477ca367ca257ca147ca027c9f17c9e07c9cf7c9be7c9,
        0xad7c99c7c98b7c97b7c96a7c9597c9487c9387c9277c9177c9067c8f67c8e57c,
        0x8d57c8c57c8b57c8a47c8947c8847c8747c8647c8547c8447c8347c8247c8157,
        0xc8057c7f57c7e67c7d67c7c77c7b77c7a87c7987c7897c77a7c76a7c75b7c74c,
        0x7c73d7c72e7c71f7c7107c7017c6f27c6e37c6d47c6c57c6b77c6a87c6997c68,
        0xb7c67c7c66e7c65f7c6517c6427c6347c6267c6187c6097c5fb7c5ed7c5df7c5,
        0xd17c5c37c5b57c5a77c5997c58b7c57e7c5707c5627c5557c5477c5397c52c7c,
        0x51e7c5117c5047c4f67c4e97c4dc7c4cf7c4c17c4b47c4a77c49a7c48d7c4807,
        0xc4737c4667c4597c44d7c4407c4337c4267c41a7c40d7c4017c3f47c3e87c3db,
        0x7c3cf7c3c27c3b67c3aa7c39e7c3917c3857c3797c36d7c3617c3557c3497c33,
        0xd7c3317c3267c31a7c30e7c3027c2f77c2eb7c2df7c2d47c2c87c2bd7c2b17c2,
        0xa67c29b7c28f7c2847c2797c26e7c2627c2577c24c7c2417c2367c22b7c2207c,
        0x2167c20b7c2007c1f57c1ea7c1e07c1d57c1ca7c1c07c1b57c1ab7c1a07c1967,
        0xc18c7c1817c1777c16d7c1627c1587c14e7c1447c13a7c1307c1267c11c7c112,
        0x7c1087c0fe7c0f47c0eb7c0e17c0d77c0ce7c0c47c0ba7c0b17c0a77c09e7c09,
        0x57c08b7c0827c0787c06f7c0667c05d7c0547c04b7c0417c0387c02f7c0267c0,
        0x1d7c0157c00c7c0037bffa7bff17bfe97bfe07bfd77bfcf7bfc67bfbe7bfb57b,
        0xfad7bfa47bf9c7bf947bf8b7bf837bf7b7bf737bf6a7bf627bf5a7bf527bf4a7,
        0xbf427bf3a7bf327bf2b7bf237bf1b7bf137bf0c7bf047befc7bef57beed7bee6,
        0x7bede7bed77becf7bec87bec17beb97beb27beab7bea47be9c7be957be8e7be8,
        0x77be807be797be727be6b7be657be5e7be577be507be4a7be437be3c7be367be,
        0x2f7be297be227be1c7be157be0f7be097be027bdfc7bdf67bdf07bde97bde37b,
        0xddd7bdd77bdd17bdcb7bdc57bdbf7bdba7bdb47bdae7bda87bda37bd9d7bd977,
        0xbd927bd8c7bd877bd817bd7c7bd767bd717bd6c7bd667bd617bd5c7bd577bd52,
        0x7bd4c7bd477bd427bd3d7bd387bd347bd2f7bd2a7bd257bd207bd1b7bd177bd1,
        0x27bd0e7bd097bd047bd007bcfb7bcf77bcf37bcee7bcea7bce67bce17bcdd7bc,
        0xd97bcd57bcd17bccd7bcc97bcc57bcc17bcbd7bcb97bcb57bcb27bcae7bcaa7b,
        0xca67bca37bc9f7bc9c7bc987bc957bc917bc8e7bc8b7bc877bc847bc817bc7e7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc637bc607bc5d7bc5a7bc58,
        0x7bc557bc527bc507bc4d7bc4b7bc487bc467bc437bc417bc3f7bc3d7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 250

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
        checkHeight grid (reachTick 207 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P250
