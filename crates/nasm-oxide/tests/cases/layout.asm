;;;; -f ith
[map all]
[section .text]
x3: db 1, 2, 3
[section c valign=1]
x5: dw $$, $
[section b progbits nobits]
[section .text]
[section c]
x9: dd x9, rel x9
[section c]
x11: db 1, 2, 3
[section c]
x13: resb 5
;;;; -f ith
[map all]
[section .text start=261]
x17: resb 5
[section .text]
x19: dq section..text.start, section..text.vstart
[section a]
[section .text]
x22: resb 5
[section a]
[section a]
x25: dw $$, $
;;;; -f bin
[map all]
[section c nobits align=1]
x29: times 40 db 7
[section b progbits]
x31: dq section.b.start, section.b.vstart
[section .text start=16]
x33: resb 5
[section d follows=d]
x35: dq section.d.start, section.d.vstart
[section d]
x37: db 1, 2, 3
[section d]
x39: dd x39, rel x39
[section .text]
x41: db 1, 2, 3
;;;; -f bin
[map all]
[section d nobits follows=.bss]
x45: dw $$, $
[section c align=8]
x47: dw $$, $
;;;; -f ith
[map all]
[section a align=16]
x51: dw $$, $
[section c]
x53: dq section.c.start, section.c.vstart
;;;; -f bin
[org 0x100]
[map all]
[section b]
x58: times 40 db 7
[section b]
x60: resb 5
[section b]
[section .text start=261]
x63: dq section..text.start, section..text.vstart
[section b]
x65: times 40 db 7
;;;; -f srec
[org 4]
[map all]
[section a follows=a follows=a]
x70: times 40 db 7
[section a]
[section .text]
[section .text]
[section a]
;;;; -f ith
[map all]
[section a start=131072]
x78: dq section.a.start, section.a.vstart
[section .data vstart=131072 valign=16]
x80: db 1, 2, 3
[section c vfollows=b]
;;;; -f srec
[map all]
[section c vstart=64]
[section c]
x86: dw $$, $
[section b align=4]
x88: db 1, 2, 3
[section .bss follows=.bss]
x90: times 40 db 7
[section d nobits nobits]
x92: times 40 db 7
;;;; -f ith
[map all]
[section c progbits]
x96: db 1, 2, 3
;;;; -f bin
[org 0x100]
[map all]
[section c nobits vfollows=a]
x101: times 40 db 7
[section .data vfollows=a]
x103: dq section..data.start, section..data.vstart
[section .data]
x105: dd x105, rel x105
[section b progbits vstart=261]
x107: dd x107, rel x107
[section .bss align=64 vstart=64]
x109: dq section..bss.start, section..bss.vstart
[section b]
x111: db 1, 2, 3
;;;; -f bin
[map all]
[section a follows=b]
x115: resb 5
[section .text]
x117: dq section..text.start, section..text.vstart
;;;; -f ith
[org 4]
[map all]
[section b follows=a nobits]
x122: dq section.b.start, section.b.vstart
[section b]
x124: dw $$, $
[section .text follows=.data progbits]
x126: dq section..text.start, section..text.vstart
[section a nobits align=64]
[section .data]
x129: times 40 db 7
[section c]
;;;; -f ith
[org 0x7c00]
[map all]
[section c follows=b]
x135: dq section.c.start, section.c.vstart
[section .text vstart=261]
;;;; -f srec
[map all]
[section a]
x140: times 40 db 7
[section b nobits]
x142: dd x142, rel x142
[section a]
x144: dq section.a.start, section.a.vstart
[section b]
;;;; -f bin
[org 0x7c00]
[map all]
[section b vfollows=.text start=64]
x150: resb 5
[section a]
x152: dw $$, $
[section .text]
x154: resb 5
[section a follows=a progbits]
x156: dd x156, rel x156
;;;; -f bin
[map all]
[section a]
x160: resb 5
[section a]
x162: dw $$, $
[section a]
x164: dw $$, $
[section .text]
;;;; -f srec
[map all]
[section .text]
x169: dw $$, $
[section b start=131072]
[section a follows=b]
x172: dd x172, rel x172
;;;; -f bin
[map all]
[section .text]
x176: dq section..text.start, section..text.vstart
[section b]
x178: resb 5
[section b]
x180: dd x180, rel x180
[section .bss align=1]
x182: dd x182, rel x182
[section c progbits]
x184: dq section.c.start, section.c.vstart
;;;; -f srec
[map all]
[section .text start=256]
x188: db 1, 2, 3
[section .text]
x190: dw $$, $
[section a valign=4 nobits]
x192: dd x192, rel x192
[section a]
x194: resb 5
[section .text]
x196: resb 5
;;;; -f ith
[map all]
[section c nobits vstart=31776]
x200: dq section.c.start, section.c.vstart
[section a]
x202: dw $$, $
[section b vstart=261 start=261]
x204: dd x204, rel x204
[section c]
[section a]
x207: times 40 db 7
;;;; -f srec
[map all]
[section b vfollows=b progbits]
x211: times 40 db 7
[section .text]
x213: dq section..text.start, section..text.vstart
[section .text]
x215: dd x215, rel x215
;;;; -f ith
[map all]
[section .bss]
x219: times 40 db 7
[section d align=64]
x221: resb 5
[section c]
x223: resb 5
[section .text]
x225: dd x225, rel x225
[section .bss]
x227: times 40 db 7
[section b]
;;;; -f bin
[org 0x7c00]
[map all]
[section c vfollows=c vfollows=c]
x233: times 40 db 7
[section b valign=4 follows=.text]
x235: times 40 db 7
[section b]
x237: resb 5
[section b]
x239: resb 5
;;;; -f ith
[map all]
[section d valign=64]
x243: dw $$, $
[section .text vstart=31776]
x245: dw $$, $
[section d]
x247: db 1, 2, 3
[section .data start=64 nobits]
x249: resb 5
[section b start=31776 progbits]
x251: resb 5
[section a]
[section c align=16]
x254: db 1, 2, 3
;;;; -f bin
[org 0xffff]
[map all]
[section a vfollows=.text]
[section d]
x260: dw $$, $
[section .data vfollows=.data]
x262: dw $$, $
[section .data]
[section b nobits]
x265: resb 5
;;;; -f bin
[map all]
[section a align=1 start=64]
x269: times 40 db 7
[section b]
x271: resb 5
[section d nobits]
x273: resb 5
;;;; -f ith
[org 0x7c00]
[map all]
[section .text]
x278: db 1, 2, 3
[section a]
x280: db 1, 2, 3
;;;; -f bin
[map all]
[section .text valign=64]
x284: dd x284, rel x284
[section b]
x286: times 40 db 7
[section a start=131072]
[section .text]
x289: resb 5
[section .text]
x291: times 40 db 7
;;;; -f bin
[map all]
[section a]
x295: dd x295, rel x295
;;;; -f ith
[map all]
[section .text]
x299: dd x299, rel x299
[section c align=2]
x301: dw $$, $
;;;; -f bin
[map all]
[section .text valign=1]
x305: dd x305, rel x305
[section b nobits]
x307: db 1, 2, 3
[section .bss progbits]
x309: dd x309, rel x309
[section .data]
x311: dq section..data.start, section..data.vstart
[section b]
x313: dq section.b.start, section.b.vstart
;;;; -f bin
[map all]
[section a valign=4 follows=c]
[section a]
x318: resb 5
[section .text]
[section a]
x321: dw $$, $
[section c]
x323: resb 5
[section .text]
x325: db 1, 2, 3
;;;; -f bin
[map all]
[section a progbits valign=4]
x329: dq section.a.start, section.a.vstart
[section a]
x331: dw $$, $
[section a]
x333: times 40 db 7
[section a]
x335: resb 5
[section .text]
x337: resb 5
;;;; -f srec
[org 0x7c00]
[map all]
[section c follows=.text]
x342: dq section.c.start, section.c.vstart
[section .text]
x344: dd x344, rel x344
[section c]
x346: dw $$, $
[section b valign=8]
x348: dw $$, $
[section .text]
x350: db 1, 2, 3
;;;; -f ith
[map all]
[section b vfollows=c]
[section .data progbits nobits]
x355: times 40 db 7
;;;; -f ith
[map all]
[section a]
x359: dw $$, $
[section .text]
x361: times 40 db 7
[section .data follows=.bss]
x363: resb 5
[section c follows=b vstart=256]
x365: dq section.c.start, section.c.vstart
[section b]
x367: resb 5
[section .data]
;;;; -f bin
[map all]
[section .text]
x372: resb 5
[section b start=31776 vstart=261]
x374: dq section.b.start, section.b.vstart
[section b]
x376: dd x376, rel x376
[section a]
x378: dq section.a.start, section.a.vstart
[section a]
x380: dw $$, $
[section a]
[section .text]
;;;; -f bin
[map all]
[section .bss vfollows=a]
x386: times 40 db 7
[section .bss]
x388: times 40 db 7
[section c]
x390: dd x390, rel x390
[section .data]
x392: dd x392, rel x392
[section b progbits]
x394: dd x394, rel x394
[section b]
x396: dd x396, rel x396
;;;; -f bin
[map all]
[section c vstart=16]
x400: resb 5
[section b]
[section b]
x403: db 1, 2, 3
[section c]
x405: db 1, 2, 3
[section b]
x407: dd x407, rel x407
;;;; -f bin
[org 0xffff]
[map all]
[section .text]
x412: times 40 db 7
[section .text]
x414: dw $$, $
[section a]
x416: dw $$, $
;;;; -f srec
[map all]
[section c vstart=261 vstart=256]
x420: times 40 db 7
[section a]
x422: dq section.a.start, section.a.vstart
[section c]
x424: dd x424, rel x424
[section c]
x426: times 40 db 7
[section c]
x428: dq section.c.start, section.c.vstart
[section a]
x430: dd x430, rel x430
;;;; -f bin
[org 4]
[map all]
[section .text vfollows=c]
x435: resb 5
[section a vfollows=a nobits]
[section b vfollows=b]
;;;; -f srec
[map all]
[section .data align=1]
x441: times 40 db 7
[section .data]
x443: dq section..data.start, section..data.vstart
[section .data]
x445: dq section..data.start, section..data.vstart
[section .data]
;;;; -f bin
[org 0xffff]
[map all]
[section a vfollows=.text]
x451: times 40 db 7
[section .text]
x453: resb 5
[section .text]
x455: dd x455, rel x455
;;;; -f ith
[map all]
[section b]
x459: db 1, 2, 3
[section .text follows=c valign=1]
x461: db 1, 2, 3
[section b]
x463: dd x463, rel x463
;;;; -f bin
[map all]
[section .text vfollows=.text]
x467: times 40 db 7
[section a]
x469: times 40 db 7
[section a]
x471: dq section.a.start, section.a.vstart
[section b]
;;;; -f srec
[map all]
[section .text]
x476: dq section..text.start, section..text.vstart
[section a start=16 vfollows=b]
x478: dd x478, rel x478
;;;; -f bin
[org 0xffff]
[map all]
[section b]
[section a vstart=16]
x484: dd x484, rel x484
[section a vstart=256]
x486: times 40 db 7
[section a]
x488: resb 5
;;;; -f srec
[map all]
[section .text]
x492: db 1, 2, 3
;;;; -f bin
[org 0x100]
[map all]
[section .text valign=64]
x497: dd x497, rel x497
[section b vstart=31776]
x499: dd x499, rel x499
;;;; -f bin
[map all]
[section .text progbits start=256]
[section .text]
[section .text]
x505: times 40 db 7
;;;; -f ith
[map all]
[section .data vfollows=a]
x509: times 40 db 7
;;;; -f bin
[map all]
[section c]
[section .text]
x514: resb 5
;;;; -f bin
[map all]
[section .text]
x518: resb 5
[section .text vfollows=.text follows=a]
x520: db 1, 2, 3
[section .text]
x522: dd x522, rel x522
[section .text]
x524: db 1, 2, 3
[section a align=8]
x526: resb 5
[section a]
x528: dq section.a.start, section.a.vstart
;;;; -f ith
[map all]
[section a start=131072]
x532: resb 5
[section b]
x534: times 40 db 7
[section .text]
[section a]
x537: dq section.a.start, section.a.vstart
[section a]
[section b]
x540: resb 5
;;;; -f bin
[map all]
[section b vstart=64 nobits]
x544: times 40 db 7
[section a]
x546: dd x546, rel x546
[section b]
x548: times 40 db 7
[section a]
[section .text]
x551: dw $$, $
;;;; -f bin
[org 0xffff]
[map all]
[section a]
x556: dq section.a.start, section.a.vstart
[section .bss]
[section .text follows=.data]
x559: dw $$, $
[section b progbits]
x561: resb 5
[section a]
x563: db 1, 2, 3
;;;; -f ith
[map all]
[section .bss vfollows=.data]
[section .bss]
x568: db 1, 2, 3
[section d progbits]
x570: resb 5
[section a]
x572: dw $$, $
[section d]
[section a]
x575: db 1, 2, 3
[section b follows=b follows=c]
x577: dd x577, rel x577
;;;; -f srec
[map all]
[section a follows=.text]
x581: dw $$, $
[section a]
x583: times 40 db 7
;;;; -f ith
[map all]
[section .text]
x587: dw $$, $
;;;; -f srec
[org 0x100]
[map all]
[section a]
x592: dq section.a.start, section.a.vstart
[section .text]
x594: dq section..text.start, section..text.vstart
[section .text]
x596: dd x596, rel x596
;;;; -f bin
[org 4]
[map all]
[section .text]
x601: dw $$, $
[section c follows=c]
x603: dq section.c.start, section.c.vstart
[section b]
x605: resb 5
[section b]
x607: dw $$, $
[section a]
x609: dq section.a.start, section.a.vstart
[section a]
x611: dd x611, rel x611
;;;; -f ith
[org 0x100]
[map all]
[section a valign=8 follows=b]
x616: dd x616, rel x616
[section .text]
[section b]
x619: dq section.b.start, section.b.vstart
[section .text]
x621: dd x621, rel x621
[section a vstart=256]
x623: dw $$, $
;;;; -f bin
[map all]
[section b valign=1]
x627: dw $$, $
[section b]
x629: dd x629, rel x629
[section .text align=8]
x631: dw $$, $
[section b]
;;;; -f srec
[map all]
[section .text start=31776 follows=.text]
x636: resb 5
[section .text]
x638: resb 5
;;;; -f ith
[org 0xffff]
[map all]
[section b]
x643: dq section.b.start, section.b.vstart
[section b]
[section b vstart=31776 vfollows=a]
[section .text valign=1]
x647: dw $$, $
[section a vstart=131072]
x649: times 40 db 7
[section .text]
;;;; -f bin
[org 4]
[map all]
[section .data]
x655: dd x655, rel x655
[section b]
x657: resb 5
[section c]
x659: dq section.c.start, section.c.vstart
;;;; -f bin
[org 0xffff]
[map all]
[section a start=64]
x664: dd x664, rel x664
;;;; -f ith
[map all]
[section a]
x668: dd x668, rel x668
[section a]
[section b follows=a align=2]
x671: db 1, 2, 3
;;;; -f ith
[org 0x100]
[map all]
[section .bss valign=8]
x676: resb 5
[section .bss]
x678: db 1, 2, 3
[section .bss]
x680: dq section..bss.start, section..bss.vstart
[section .data]
x682: dd x682, rel x682
[section .bss]
x684: resb 5
[section .text]
x686: dw $$, $
;;;; -f bin
[map all]
[section .text follows=a vfollows=c]
x690: times 40 db 7
[section .text]
x692: times 40 db 7
[section .text]
x694: resb 5
[section .data]
;;;; -f bin
[org 0x7c00]
[map all]
[section d align=2 progbits]
x700: dq section.d.start, section.d.vstart
[section b valign=64 vfollows=a]
x702: times 40 db 7
[section .bss]
x704: dq section..bss.start, section..bss.vstart
[section .data start=16]
x706: db 1, 2, 3
[section d]
x708: db 1, 2, 3
;;;; -f ith
[map all]
[section a vstart=31776]
x712: db 1, 2, 3
[section .data valign=16]
x714: times 40 db 7
[section b vstart=31776]
x716: resb 5
[section .text vstart=64]
x718: resb 5
[section .text]
x720: dq section..text.start, section..text.vstart
;;;; -f bin
[org 0x7c00]
[map all]
[section a]
x725: dd x725, rel x725
[section .text start=64]
x727: dq section..text.start, section..text.vstart
[section .text]
x729: dw $$, $
;;;; -f ith
[org 4]
[map all]
[section c align=64]
x734: dw $$, $
[section b]
[section b]
x737: resb 5
[section b]
x739: dd x739, rel x739
[section a vfollows=c follows=c]
x741: dw $$, $
;;;; -f bin
[map all]
[section b progbits]
[section a]
x746: db 1, 2, 3
[section c nobits follows=.bss]
[section d]
x749: resb 5
[section .data nobits vstart=256]
x751: times 40 db 7
;;;; -f ith
[map all]
[section .text align=1]
[section .text]
x756: dd x756, rel x756
[section .text]
x758: times 40 db 7
;;;; -f bin
[org 0x100]
[map all]
[section b]
x763: dq section.b.start, section.b.vstart
[section b]
[section b]
x766: resb 5
;;;; -f ith
[org 0x7c00]
[map all]
[section .text]
x771: times 40 db 7
[section .text]
[section a follows=a]
x774: times 40 db 7
[section a]
x776: dw $$, $
;;;; -f bin
[map all]
[section b]
x780: dq section.b.start, section.b.vstart
[section .text align=2 align=16]
[section c follows=c]
[section .data progbits]
;;;; -f bin
[map all]
[section .text]
x787: db 1, 2, 3
[section c nobits]
x789: dw $$, $
[section .text]
x791: dd x791, rel x791
;;;; -f srec
[org 0x100]
[map all]
[section c]
x796: db 1, 2, 3
[section b progbits]
[section d]
x799: resb 5
[section d]
x801: dw $$, $
[section a]
x803: resb 5
[section c]
;;;; -f bin
[map all]
[section .text progbits]
x808: resb 5
;;;; -f srec
[map all]
[section .data vfollows=b]
x812: dq section..data.start, section..data.vstart
;;;; -f ith
[map all]
[section .data]
x816: dq section..data.start, section..data.vstart
[section .text align=8 vfollows=c]
x818: times 40 db 7
[section c align=8]
x820: dw $$, $
[section .text]
x822: db 1, 2, 3
[section c]
;;;; -f ith
[map all]
[section .bss start=16]
x827: dd x827, rel x827
[section .bss]
x829: resb 5
[section .bss]
x831: dw $$, $
;;;; -f bin
[map all]
[section b vstart=64 follows=b]
x835: dw $$, $
[section a]
x837: dq section.a.start, section.a.vstart
[section .text]
x839: resb 5
[section a]
x841: times 40 db 7
[section .text]
x843: times 40 db 7
[section .text]
x845: dd x845, rel x845
;;;; -f ith
[map all]
[section b start=256 follows=a]
x849: dw $$, $
[section c nobits]
x851: dd x851, rel x851
[section a]
x853: resb 5
[section c]
x855: times 40 db 7
[section c]
x857: dw $$, $
;;;; -f ith
[map all]
[section .text]
x861: times 40 db 7
[section c]
[section c]
x864: dw $$, $
;;;; -f bin
[map all]
[section b align=8]
[section .bss vstart=131072]
x869: db 1, 2, 3
[section a follows=a nobits]
x871: dw $$, $
[section .data vstart=131072]
;;;; -f ith
[map all]
[section c vfollows=a follows=.data]
x876: dq section.c.start, section.c.vstart
[section a vstart=64 vfollows=b]
;;;; -f srec
[map all]
[section c nobits]
[section b vstart=261 progbits]
x882: dw $$, $
[section d start=256]
x884: dw $$, $
[section d]
x886: times 40 db 7
[section a]
x888: resb 5
[section .data]
x890: times 40 db 7
;;;; -f ith
[org 0xffff]
[map all]
[section a valign=64]
x895: resb 5
[section a]
x897: dw $$, $
[section a follows=c]
[section b]
x900: dd x900, rel x900
;;;; -f bin
[org 0xffff]
[map all]
[section b]
x905: db 1, 2, 3
[section b]
[section .bss]
x908: db 1, 2, 3
;;;; -f bin
[map all]
[section b valign=64]
x912: dq section.b.start, section.b.vstart
[section a follows=b]
[section a]
x915: db 1, 2, 3
[section b]
[section a]
;;;; -f ith
[map all]
[section b]
x921: times 40 db 7
;;;; -f ith
[map all]
[section b vfollows=.text]
x925: db 1, 2, 3
[section .text start=31776]
[section .text]
x928: dw $$, $
[section .text]
;;;; -f bin
[map all]
[section .text vstart=64]
x933: dw $$, $
[section d align=16]
x935: dq section.d.start, section.d.vstart
[section c]
x937: dd x937, rel x937
[section a align=2]
x939: dd x939, rel x939
[section b start=256 vfollows=.text]
x941: dw $$, $
[section a]
x943: dq section.a.start, section.a.vstart
[section d]
x945: dw $$, $
;;;; -f ith
[map all]
[section a]
x949: times 40 db 7
;;;; -f bin
[org 0x7c00]
[map all]
[section .data]
[section .text vstart=64]
x955: db 1, 2, 3
[section .data]
;;;; -f ith
[org 4]
[map all]
[section a follows=.data align=1]
[section .text]
x962: times 40 db 7
;;;; -f srec
[map all]
[section c]
x966: resb 5
[section c]
x968: resb 5
[section b align=8]
x970: dq section.b.start, section.b.vstart
[section a]
x972: dd x972, rel x972
[section c]
x974: resb 5
[section b]
x976: dd x976, rel x976
[section c]
x978: dw $$, $
;;;; -f bin
[map all]
[section .data progbits]
;;;; -f bin
[org 0xffff]
[map all]
[section a]
x986: times 40 db 7
[section .text align=2]
x988: dw $$, $
[section .text]
x990: db 1, 2, 3
[section a]
[section a]
[section b]
x994: resb 5
;;;; -f ith
[map all]
[section .text]
x998: dd x998, rel x998
[section .data]
[section .text]
x1001: dd x1001, rel x1001
[section a nobits]
x1003: dd x1003, rel x1003
[section b progbits]
x1005: dw $$, $
[section .data]
x1007: dd x1007, rel x1007
[section b]
x1009: dd x1009, rel x1009
;;;; -f bin
[map all]
[section .text progbits]
x1013: dw $$, $
;;;; -f ith
[map all]
[section b vfollows=b]
x1017: dw $$, $
[section .bss nobits]
x1019: dd x1019, rel x1019
[section .text]
x1021: dq section..text.start, section..text.vstart
[section .bss vfollows=.text]
x1023: db 1, 2, 3
;;;; -f srec
[org 0x7c00]
[map all]
[section b nobits start=256]
x1028: resb 5
[section b]
x1030: dw $$, $
[section c vfollows=a]
x1032: dd x1032, rel x1032
[section .bss valign=2]
x1034: times 40 db 7
[section b]
x1036: resb 5
[section a valign=2]
x1038: resb 5
[section d valign=1]
x1040: dw $$, $
;;;; -f srec
[map all]
[section d]
[section a follows=b nobits]
x1045: dq section.a.start, section.a.vstart
;;;; -f ith
[org 0x100]
[map all]
[section a]
x1050: times 40 db 7
;;;; -f bin
[map all]
[section b follows=.text]
x1054: resb 5
[section b]
x1056: resb 5
[section .text vstart=64 vfollows=b]
x1058: dw $$, $
[section a vfollows=.text vfollows=.text]
x1060: resb 5
;;;; -f ith
[map all]
[section .text]
[section c vfollows=.data nobits]
x1065: times 40 db 7
[section a nobits]
x1067: dw $$, $
[section .data progbits]
x1069: db 1, 2, 3
[section .bss]
[section .bss]
x1072: db 1, 2, 3
;;;; -f bin
[map all]
[section .text follows=b]
x1076: dw $$, $
[section .data follows=c]
[section b nobits]
x1079: times 40 db 7
[section c]
x1081: dq section.c.start, section.c.vstart
;;;; -f bin
[map all]
[section b]
[section c]
x1086: dw $$, $
[section c]
x1088: dw $$, $
[section .bss vfollows=b valign=16]
x1090: db 1, 2, 3
[section .text align=1]
x1092: dw $$, $
[section .data vfollows=.text]
x1094: resb 5
[section .text]
x1096: times 40 db 7
;;;; -f ith
[map all]
[section .text align=16]
x1100: dd x1100, rel x1100
;;;; -f bin
[map all]
[section a nobits vfollows=a]
x1104: resb 5
;;;; -f bin
[org 0x7c00]
[map all]
[section c follows=.text valign=4]
x1109: dw $$, $
[section .bss follows=.text start=64]
x1111: dw $$, $
;;;; -f ith
[map all]
[section .bss]
x1115: dw $$, $
[section c]
x1117: resb 5
[section d vfollows=.text]
[section .text align=1]
[section .bss]
x1121: dd x1121, rel x1121
[section c]
x1123: dw $$, $
;;;; -f srec
[map all]
[section .bss]
x1127: dd x1127, rel x1127
;;;; -f bin
[org 0x100]
[map all]
[section .text vstart=64]
x1132: dd x1132, rel x1132
[section a vstart=31776]
x1134: dq section.a.start, section.a.vstart
[section d vfollows=.text]
x1136: dd x1136, rel x1136
[section .data start=261]
[section d vstart=261]
x1139: dq section.d.start, section.d.vstart
[section c align=4]
x1141: times 40 db 7
;;;; -f bin
[map all]
[section b]
x1145: dd x1145, rel x1145
[section .text valign=1]
[section a vstart=261 nobits]
[section b]
x1149: resb 5
;;;; -f bin
[map all]
[section .data nobits vfollows=a]
x1153: resb 5
[section .data]
x1155: times 40 db 7
;;;; -f bin
[org 4]
[map all]
[section a nobits start=131072]
x1160: dd x1160, rel x1160
[section .text]
[section b]
x1163: times 40 db 7
[section .text]
x1165: times 40 db 7
[section a valign=16]
x1167: db 1, 2, 3
;;;; -f bin
[map all]
[section a]
[section c follows=b progbits]
x1172: dw $$, $
;;;; -f ith
[map all]
[section a vstart=16]
x1176: db 1, 2, 3
[section b]
x1178: dq section.b.start, section.b.vstart
[section a]
x1180: resb 5
[section c]
x1182: dq section.c.start, section.c.vstart
;;;; -f bin
[map all]
[section a follows=.data]
x1186: dq section.a.start, section.a.vstart
[section .data]
x1188: times 40 db 7
;;;; -f bin
[org 4]
[map all]
[section b]
x1193: dd x1193, rel x1193
;;;; -f bin
[map all]
[section c]
x1197: dw $$, $
[section b]
x1199: dw $$, $
;;;; -f bin
[map all]
[section .bss align=1]
x1203: db 1, 2, 3
[section d progbits]
x1205: dw $$, $
[section d]
;;;; -f srec
[map all]
[section a vfollows=b vfollows=b]
x1210: db 1, 2, 3
[section .text]
x1212: dq section..text.start, section..text.vstart
[section .text vstart=64 vfollows=a]
[section .text]
x1215: db 1, 2, 3
;;;; -f bin
[map all]
[section .bss follows=b]
x1219: dq section..bss.start, section..bss.vstart
[section .text vfollows=.text]
x1221: dq section..text.start, section..text.vstart
;;;; -f bin
[map all]
[section .text vfollows=b]
x1225: times 40 db 7
[section b align=16]
[section a valign=8]
x1228: dw $$, $
;;;; -f srec
[map all]
[section .data valign=16]
x1232: resb 5
[section .text]
[section .data]
x1235: dd x1235, rel x1235
[section .data]
x1237: dd x1237, rel x1237
[section d start=16 follows=d]
x1239: dd x1239, rel x1239
[section d]
x1241: dd x1241, rel x1241
;;;; -f bin
[map all]
[section .text vfollows=a start=256]
x1245: times 40 db 7
[section .text]
;;;; -f ith
[map all]
[section c vfollows=c]
x1250: dq section.c.start, section.c.vstart
;;;; -f bin
[map all]
[section .bss]
x1254: resb 5
[section .text follows=.data]
x1256: db 1, 2, 3
;;;; -f ith
[map all]
[section a]
[section .text vstart=16]
[section b]
x1262: resb 5
[section .text]
x1264: dq section..text.start, section..text.vstart
;;;; -f srec
[map all]
[section a]
x1268: dd x1268, rel x1268
;;;; -f bin
[map all]
[section .text]
x1272: dw $$, $
[section b]
x1274: dd x1274, rel x1274
[section a]
x1276: dw $$, $
[section .text]
x1278: resb 5
[section .text start=256]
x1280: dd x1280, rel x1280
;;;; -f bin
[map all]
[section b valign=1]
[section c]
x1285: resb 5
[section .data vfollows=a]
x1287: dq section..data.start, section..data.vstart
[section a]
[section .text align=1 align=4]
x1290: dq section..text.start, section..text.vstart
;;;; -f ith
[map all]
[section a vstart=64]
x1294: times 40 db 7
[section .data]
;;;; -f ith
[map all]
[section c follows=a vfollows=d]
[section .text]
[section c]
x1301: db 1, 2, 3
;;;; -f srec
[org 0xffff]
[map all]
[section b nobits]
[section a follows=.bss]
x1307: times 40 db 7
;;;; -f bin
[org 4]
[map all]
[section .data align=1]
x1312: dd x1312, rel x1312
[section a valign=8]
x1314: dq section.a.start, section.a.vstart
[section c]
[section a]
x1317: dq section.a.start, section.a.vstart
[section .text]
[section .text]
x1320: dd x1320, rel x1320
;;;; -f bin
[org 4]
[map all]
[section b valign=2]
x1325: dd x1325, rel x1325
[section c]
[section .data]
x1328: times 40 db 7
[section a valign=64 valign=8]
x1330: resb 5
;;;; -f srec
[org 0xffff]
[map all]
[section .text]
x1335: dq section..text.start, section..text.vstart
[section a]
x1337: dd x1337, rel x1337
[section b start=131072]
x1339: dw $$, $
[section b]
x1341: dq section.b.start, section.b.vstart
;;;; -f srec
[map all]
[section d valign=16]
x1345: dq section.d.start, section.d.vstart
[section a align=1]
x1347: dw $$, $
[section .text valign=8]
x1349: dd x1349, rel x1349
[section .text]
x1351: dw $$, $
;;;; -f bin
[org 0x7c00]
[map all]
[section c]
x1356: db 1, 2, 3
[section .text valign=8 vfollows=b]
x1358: db 1, 2, 3
;;;; -f bin
[map all]
[section .data vstart=261]
x1362: dd x1362, rel x1362
[section b]
x1364: db 1, 2, 3
[section .bss]
x1366: dd x1366, rel x1366
[section a]
[section a]
x1369: dw $$, $
[section .data]
[section .text]
x1372: db 1, 2, 3
;;;; -f bin
[org 0x100]
[map all]
[section c]
x1377: resb 5
;;;; -f bin
[map all]
[section .text]
x1381: dw $$, $
[section .text]
x1383: dd x1383, rel x1383
;;;; -f ith
[org 0x100]
[map all]
[section .data]
x1388: dq section..data.start, section..data.vstart
[section c nobits nobits]
[section .text vfollows=a]
x1391: dd x1391, rel x1391
[section .data]
x1393: dq section..data.start, section..data.vstart
[section c]
x1395: dw $$, $
[section .text]
x1397: dw $$, $
[section .data valign=1]
x1399: dw $$, $
;;;; -f bin
[map all]
[section .text valign=64 vstart=64]
x1403: resb 5
[section .text]
x1405: resb 5
[section b]
[section .text]
x1408: resb 5
[section b]
x1410: dq section.b.start, section.b.vstart
;;;; -f bin
[map all]
[section .text]
x1414: dq section..text.start, section..text.vstart
;;;; -f srec
[org 0x7c00]
[map all]
[section .data align=4]
x1419: times 40 db 7
[section .data]
x1421: dw $$, $
[section c]
x1423: dw $$, $
;;;; -f bin
[map all]
[section b]
x1427: dd x1427, rel x1427
;;;; -f srec
[map all]
[section .text follows=.text]
x1431: resb 5
[section c progbits]
x1433: dw $$, $
[section c]
x1435: times 40 db 7
[section a]
;;;; -f bin
[map all]
[section b nobits progbits]
x1440: dw $$, $
[section a vstart=16]
x1442: resb 5
[section c progbits]
x1444: resb 5
[section a]
x1446: dd x1446, rel x1446
[section c]
x1448: db 1, 2, 3
[section .text start=261]
x1450: times 40 db 7
[section a]
;;;; -f srec
[map all]
[section .text follows=a]
x1455: dq section..text.start, section..text.vstart
[section a]
x1457: times 40 db 7
;;;; -f bin
[map all]
[section a]
x1461: times 40 db 7
[section .text vfollows=a valign=2]
[section .text]
x1464: times 40 db 7
[section a]
[section .text]
x1467: dw $$, $
[section a progbits]
x1469: dd x1469, rel x1469
[section .text]
;;;; -f srec
[map all]
[section .text]
x1474: db 1, 2, 3
[section a follows=b]
[section .text]
x1477: resb 5
;;;; -f bin
[map all]
[section .text start=256 follows=.text]
x1481: resb 5
[section .text]
x1483: times 40 db 7
;;;; -f bin
[map all]
[section a vstart=31776]
x1487: db 1, 2, 3
[section .bss]
x1489: resb 5
[section a]
x1491: dq section.a.start, section.a.vstart
;;;; -f bin
[map all]
[section a start=256]
x1495: resb 5
[section a]
x1497: dd x1497, rel x1497
[section .text]
x1499: resb 5
[section a]
x1501: db 1, 2, 3
[section .text]
x1503: dd x1503, rel x1503
[section a]
x1505: dq section.a.start, section.a.vstart
[section a]
x1507: dd x1507, rel x1507
;;;; -f bin
[map all]
[section a follows=a]
x1511: resb 5
;;;; -f ith
[map all]
[section .data progbits]
x1515: times 40 db 7
[section a progbits start=31776]
x1517: resb 5
[section .text vfollows=b]
x1519: dq section..text.start, section..text.vstart
[section .data vstart=31776 follows=a]
x1521: times 40 db 7
;;;; -f bin
[org 4]
[map all]
[section b start=256]
x1526: dq section.b.start, section.b.vstart
[section a]
x1528: dw $$, $
;;;; -f ith
[map all]
[section a align=8]
[section c]
[section .text]
x1534: dw $$, $
[section b]
x1536: resb 5
[section a]
x1538: dq section.a.start, section.a.vstart
[section .text]
x1540: times 40 db 7
[section .text]
x1542: db 1, 2, 3
;;;; -f bin
[map all]
[section a]
x1546: times 40 db 7
[section b]
x1548: resb 5
[section b]
x1550: dw $$, $
[section a]
x1552: dq section.a.start, section.a.vstart
[section b]
x1554: dw $$, $
;;;; -f srec
[map all]
[section b start=256]
;;;; -f bin
[org 0xffff]
[map all]
[section a start=16 nobits]
x1562: dd x1562, rel x1562
[section .bss follows=d]
x1564: dq section..bss.start, section..bss.vstart
[section .text]
x1566: dd x1566, rel x1566
;;;; -f bin
[org 0x100]
[map all]
[section a follows=a]
x1571: times 40 db 7
[section a]
x1573: dd x1573, rel x1573
[section a]
x1575: dq section.a.start, section.a.vstart
[section b vfollows=.text align=8]
x1577: dd x1577, rel x1577
[section a]
x1579: dq section.a.start, section.a.vstart
;;;; -f ith
[map all]
[section a]
x1583: resb 5
[section .text]
x1585: resb 5
[section .data vfollows=b align=8]
[section .text]
x1588: dq section..text.start, section..text.vstart
[section a]
;;;; -f srec
[org 0x100]
[map all]
[section d progbits]
x1594: times 40 db 7
[section c valign=64]
x1596: resb 5
[section .data]
x1598: times 40 db 7
;;;; -f bin
[org 4]
[map all]
[section .text]
x1603: dq section..text.start, section..text.vstart
[section .text]
x1605: dw $$, $
[section .text]
;;;; -f srec
[org 0x7c00]
[map all]
[section b]
x1611: resb 5
[section b]
x1613: dd x1613, rel x1613
[section a progbits]
x1615: resb 5
[section .bss]
x1617: dd x1617, rel x1617
;;;; -f bin
[org 4]
[map all]
[section d vstart=31776]
x1622: resb 5
;;;; -f ith
[map all]
[section .data progbits]
x1626: db 1, 2, 3
[section c]
x1628: times 40 db 7
[section a]
x1630: dw $$, $
;;;; -f bin
[org 4]
[map all]
[section .text]
[section .bss]
[section c]
x1637: dq section.c.start, section.c.vstart
[section .bss]
x1639: dw $$, $
;;;; -f ith
[map all]
[section b nobits progbits]
x1643: dw $$, $
[section b]
[section .bss align=2]
x1646: times 40 db 7
[section .data]
x1648: dw $$, $
[section c]
x1650: dw $$, $
[section .data]
x1652: resb 5
[section a vfollows=a]
;;;; -f bin
[org 0xffff]
[map all]
[section a nobits valign=8]
x1658: dw $$, $
[section .text vfollows=.text]
x1660: times 40 db 7
[section b align=1]
x1662: db 1, 2, 3
;;;; -f ith
[map all]
[section .data valign=4]
x1666: dq section..data.start, section..data.vstart
[section b]
x1668: dq section.b.start, section.b.vstart
[section c nobits]
x1670: resb 5
[section .data]
;;;; -f ith
[org 0xffff]
[map all]
[section .data]
x1676: dd x1676, rel x1676
[section c]
x1678: db 1, 2, 3
[section b]
x1680: times 40 db 7
[section .bss start=64 start=16]
x1682: db 1, 2, 3
[section .data]
x1684: times 40 db 7
;;;; -f srec
[map all]
[section a nobits]
x1688: dw $$, $
[section .data]
x1690: db 1, 2, 3
;;;; -f bin
[map all]
[section a]
[section .text]
x1695: resb 5
[section a]
x1697: dq section.a.start, section.a.vstart
[section .text]
x1699: times 40 db 7
;;;; -f ith
[org 4]
[map all]
[section .text]
x1704: dd x1704, rel x1704
[section c]
x1706: dw $$, $
[section .text]
x1708: times 40 db 7
[section a start=16]
x1710: times 40 db 7
;;;; -f bin
[map all]
[section b vstart=256]
x1714: dq section.b.start, section.b.vstart
;;;; -f bin
[map all]
[section .data]
x1718: dq section..data.start, section..data.vstart
[section b]
x1720: dd x1720, rel x1720
[section .text]
x1722: dq section..text.start, section..text.vstart
[section c vstart=256]
[section b]
x1725: dd x1725, rel x1725
[section a vfollows=b nobits]
;;;; -f ith
[org 0x7c00]
[map all]
[section .text align=64]
x1731: times 40 db 7
[section c vfollows=.bss]
x1733: dw $$, $
;;;; -f srec
[org 0xffff]
[map all]
[section b]
[section a nobits]
x1739: dd x1739, rel x1739
;;;; -f srec
[map all]
[section .bss nobits]
x1743: db 1, 2, 3
[section b]
[section a progbits]
x1746: dd x1746, rel x1746
[section a]
x1748: resb 5
[section c nobits]
x1750: dd x1750, rel x1750
[section a]
x1752: db 1, 2, 3
;;;; -f bin
[map all]
[section a]
x1756: times 40 db 7
[section .text start=256]
x1758: dd x1758, rel x1758
[section .text]
x1760: db 1, 2, 3
[section a]
x1762: dd x1762, rel x1762
[section a]
x1764: dw $$, $
[section .text]
x1766: dd x1766, rel x1766
;;;; -f ith
[org 4]
[map all]
[section c]
x1771: times 40 db 7
[section c]
[section b nobits vfollows=.text]
;;;; -f ith
[org 0x100]
[map all]
[section .text vstart=256]
x1778: times 40 db 7
[section .text]
x1780: dq section..text.start, section..text.vstart
[section a]
x1782: dd x1782, rel x1782
[section a]
x1784: resb 5
[section a]
x1786: resb 5
[section .text]
x1788: times 40 db 7
;;;; -f srec
[org 0x100]
[map all]
[section b nobits]
x1793: dd x1793, rel x1793
[section b]
x1795: db 1, 2, 3
[section c nobits]
x1797: times 40 db 7
;;;; -f bin
[map all]
[section .text vstart=31776 progbits]
x1801: db 1, 2, 3
[section c start=16]
x1803: times 40 db 7
;;;; -f srec
[map all]
[section a start=16]
x1807: dq section.a.start, section.a.vstart
[section b]
x1809: resb 5
[section c]
x1811: db 1, 2, 3
[section a]
x1813: dw $$, $
;;;; -f ith
[map all]
[section .text vfollows=b]
x1817: times 40 db 7
[section .text]
x1819: dw $$, $
[section .text]
x1821: dw $$, $
[section .data follows=.text]
[section b]
x1824: times 40 db 7
[section .text]
x1826: dq section..text.start, section..text.vstart
;;;; -f ith
[map all]
[section b]
x1830: db 1, 2, 3
;;;; -f bin
[map all]
[section .text]
x1834: times 40 db 7
[section b progbits]
x1836: dq section.b.start, section.b.vstart
[section .text]
x1838: dq section..text.start, section..text.vstart
[section .text]
x1840: times 40 db 7
[section .text]
x1842: db 1, 2, 3
;;;; -f bin
[map all]
[section a]
x1846: dw $$, $
[section b]
x1848: resb 5
[section a]
x1850: dd x1850, rel x1850
[section a]
x1852: dd x1852, rel x1852
[section b]
x1854: resb 5
[section b]
x1856: dw $$, $
;;;; -f srec
[org 0xffff]
[map all]
[section c]
x1861: db 1, 2, 3
;;;; -f srec
[map all]
[section .text align=2]
x1865: times 40 db 7
[section a align=2]
[section .text]
[section .text]
[section .text]
x1870: resb 5
;;;; -f bin
[map all]
[section b align=8]
x1874: dd x1874, rel x1874
[section b]
x1876: times 40 db 7
[section c nobits]
x1878: db 1, 2, 3
[section .text]
x1880: db 1, 2, 3
;;;; -f bin
[map all]
[section .text vstart=64]
x1884: resb 5
;;;; -f srec
[org 0x100]
[map all]
[section c vstart=256]
x1889: resb 5
[section .text]
x1891: db 1, 2, 3
[section b]
[section .data]
x1894: dq section..data.start, section..data.vstart
[section .bss progbits]
x1896: db 1, 2, 3
[section d valign=2]
x1898: dq section.d.start, section.d.vstart
[section .bss follows=.text]
;;;; -f srec
[org 0x7c00]
[map all]
[section c]
[section c]
x1905: dd x1905, rel x1905
[section b]
x1907: dd x1907, rel x1907
[section c follows=c]
x1909: times 40 db 7
[section b]
x1911: dw $$, $
;;;; -f bin
[map all]
[section a]
[section .text]
[section b vstart=16]
[section .data nobits follows=.data]
x1918: dd x1918, rel x1918
[section a]
[section .data]
x1921: dw $$, $
[section .text]
x1923: dq section..text.start, section..text.vstart
;;;; -f srec
[map all]
[section .text]
[section a]
x1928: db 1, 2, 3
[section .text]
x1930: dd x1930, rel x1930
[section .text]
x1932: dq section..text.start, section..text.vstart
[section .text]
x1934: resb 5
[section a]
x1936: db 1, 2, 3
;;;; -f ith
[map all]
[section .text vstart=16 vfollows=c]
x1940: db 1, 2, 3
[section b vfollows=c]
x1942: dd x1942, rel x1942
[section a vstart=256]
x1944: resb 5
;;;; -f bin
[map all]
[section .data align=2]
x1948: resb 5
[section a]
x1950: resb 5
[section b]
x1952: resb 5
[section .data]
[section a]
x1955: db 1, 2, 3
[section a]
x1957: db 1, 2, 3
[section .text]
x1959: resb 5
;;;; -f srec
[org 4]
[map all]
[section b vstart=261 vfollows=c]
x1964: times 40 db 7
[section b]
;;;; -f srec
[map all]
[section c]
x1969: dw $$, $
[section .data]
x1971: db 1, 2, 3
;;;; -f ith
[map all]
[section .text]
x1975: dd x1975, rel x1975
[section .text]
x1977: dd x1977, rel x1977
[section a follows=.text]
x1979: dq section.a.start, section.a.vstart
[section b vstart=131072]
[section a]
x1982: resb 5
;;;; -f srec
[map all]
[section .text vfollows=.data align=4]
x1986: dd x1986, rel x1986
[section a vstart=261]
x1988: times 40 db 7
[section .data start=261]
x1990: times 40 db 7
[section .text]
x1992: resb 5
[section .data]
;;;; -f bin
[map all]
[section .text]
x1997: dq section..text.start, section..text.vstart
[section .text]
x1999: db 1, 2, 3
[section b vstart=131072]
x2001: resb 5
[section a]
x2003: db 1, 2, 3
[section .text]
x2005: dw $$, $
[section b]
[section a]
x2008: dq section.a.start, section.a.vstart
;;;; -f bin
[org 0x7c00]
[map all]
[section b start=261]
x2013: dq section.b.start, section.b.vstart
[section .data valign=4 vfollows=b]
x2015: dd x2015, rel x2015
[section c align=4 progbits]
x2017: dq section.c.start, section.c.vstart
;;;; -f srec
[map all]
[section .text]
x2021: dd x2021, rel x2021
[section c start=261]
x2023: dq section.c.start, section.c.vstart
[section a]
[section .data]
x2026: times 40 db 7
[section .text]
x2028: times 40 db 7
[section a]
x2030: dq section.a.start, section.a.vstart
;;;; -f ith
[map all]
[section a]
x2034: dd x2034, rel x2034
[section b]
[section .text]
x2037: db 1, 2, 3
;;;; -f bin
[map all]
[section .data]
x2041: dq section..data.start, section..data.vstart
[section a progbits valign=2]
x2043: db 1, 2, 3
[section c nobits]
x2045: times 40 db 7
[section .data]
x2047: dq section..data.start, section..data.vstart
[section b nobits]
;;;; -f srec
[map all]
[section a nobits]
;;;; -f srec
[map all]
[section d valign=64]
[section d]
x2056: dq section.d.start, section.d.vstart
[section .text follows=.bss]
x2058: resb 5
[section .data valign=1]
x2060: times 40 db 7
[section c]
x2062: resb 5
[section c]
x2064: times 40 db 7
[section .data]
x2066: dw $$, $
;;;; -f srec
[map all]
[section c start=261]
x2070: db 1, 2, 3
[section .data]
x2072: dd x2072, rel x2072
[section b]
x2074: dq section.b.start, section.b.vstart
[section a vfollows=c]
[section .bss start=31776 nobits]
x2077: resb 5
[section .data]
;;;; -f bin
[org 0xffff]
[map all]
[section d progbits]
x2083: dd x2083, rel x2083
[section b]
x2085: dd x2085, rel x2085
[section .bss valign=8 align=4]
[section b]
x2088: db 1, 2, 3
;;;; -f bin
[map all]
[section b nobits]
[section a]
x2093: resb 5
[section .text align=1 start=131072]
x2095: times 40 db 7
[section .text]
x2097: resb 5
[section b]
x2099: times 40 db 7
[section .text]
;;;; -f srec
[org 4]
[map all]
[section .data valign=16 nobits]
x2105: times 40 db 7
[section c progbits follows=b]
x2107: db 1, 2, 3
[section .text]
x2109: resb 5
;;;; -f srec
[map all]
[section a vstart=16]
[section a]
x2114: dd x2114, rel x2114
;;;; -f bin
[org 0x100]
[map all]
[section a valign=64]
x2119: times 40 db 7
[section .data]
x2121: dq section..data.start, section..data.vstart
[section b start=256]
x2123: db 1, 2, 3
[section d]
x2125: resb 5
[section a]
[section a]
x2128: times 40 db 7
[section .bss]
;;;; -f bin
[map all]
[section d]
x2133: times 40 db 7
[section .data progbits start=31776]
x2135: dq section..data.start, section..data.vstart
[section .text align=64]
x2137: dw $$, $
[section b align=2]
x2139: dw $$, $
[section a align=2]
x2141: db 1, 2, 3
[section .data]
;;;; -f srec
[map all]
[section .bss start=256]
x2146: dd x2146, rel x2146
;;;; -f ith
[map all]
[section .text]
x2150: resb 5
[section a]
x2152: db 1, 2, 3
[section a]
x2154: db 1, 2, 3
[section c]
[section a]
x2157: resb 5
[section .data]
[section .text]
x2160: dq section..text.start, section..text.vstart
;;;; -f srec
[map all]
[section a follows=a]
x2164: resb 5
[section a]
x2166: dd x2166, rel x2166
[section .text vfollows=a]
x2168: times 40 db 7
;;;; -f ith
[map all]
[section .bss]
x2172: dw $$, $
[section .bss]
x2174: dd x2174, rel x2174
;;;; -f bin
[org 4]
[map all]
[section b]
[section .text vstart=31776]
x2180: dw $$, $
[section .text]
x2182: dw $$, $
[section b]
x2184: dd x2184, rel x2184
[section .text]
x2186: dw $$, $
;;;; -f bin
[map all]
[section b vstart=256]
x2190: dd x2190, rel x2190
[section b]
x2192: dd x2192, rel x2192
[section b]
x2194: dq section.b.start, section.b.vstart
[section .text vfollows=b]
x2196: db 1, 2, 3
[section .text]
x2198: dd x2198, rel x2198
[section c]
x2200: dq section.c.start, section.c.vstart
[section .text]
x2202: times 40 db 7
;;;; -f bin
[map all]
[section a start=256 align=16]
[section b vstart=64]
x2207: times 40 db 7
[section b]
x2209: dw $$, $
;;;; -f srec
[org 0x7c00]
[map all]
[section a]
x2214: times 40 db 7
[section .text start=64 vstart=31776]
x2216: resb 5
[section a]
x2218: dw $$, $
[section .text]
x2220: db 1, 2, 3
;;;; -f srec
[map all]
[section a]
x2224: resb 5
[section .text]
;;;; -f srec
[map all]
[section .text vfollows=b]
x2229: dq section..text.start, section..text.vstart
[section b vfollows=.bss]
x2231: db 1, 2, 3
[section a]
[section .text]
x2234: times 40 db 7
[section a]
[section a]
x2237: dq section.a.start, section.a.vstart
[section b]
x2239: dw $$, $
;;;; -f ith
[map all]
[section c vstart=256]
x2243: dq section.c.start, section.c.vstart
[section .text]
x2245: dw $$, $
[section c]
x2247: dq section.c.start, section.c.vstart
[section a vfollows=b]
[section a]
x2250: dq section.a.start, section.a.vstart
;;;; -f srec
[org 4]
[map all]
[section c]
x2255: db 1, 2, 3
[section .bss start=256]
x2257: dw $$, $
[section .data]
x2259: dw $$, $
[section .text progbits]
;;;; -f ith
[map all]
[section b progbits vfollows=a]
x2264: dw $$, $
[section a]
x2266: db 1, 2, 3
[section a]
x2268: resb 5
[section d]
x2270: times 40 db 7
[section c nobits]
x2272: resb 5
[section c]
[section a]
x2275: times 40 db 7
;;;; -f bin
[org 0x100]
[map all]
[section a]
x2280: resb 5
[section a]
x2282: dq section.a.start, section.a.vstart
[section b progbits]
x2284: dq section.b.start, section.b.vstart
[section .text follows=a]
x2286: db 1, 2, 3
;;;; -f ith
[map all]
[section c align=4]
x2290: dw $$, $
[section c align=4]
x2292: db 1, 2, 3
[section .bss]
x2294: times 40 db 7
[section .bss]
x2296: dd x2296, rel x2296
[section .data]
;;;; -f bin
[map all]
[section c]
x2301: dq section.c.start, section.c.vstart
;;;; -f bin
[map all]
[section .text]
x2305: dq section..text.start, section..text.vstart
[section a]
x2307: dq section.a.start, section.a.vstart
[section .data vfollows=b progbits]
x2309: dq section..data.start, section..data.vstart
[section c progbits]
x2311: resb 5
[section a]
x2313: times 40 db 7
;;;; -f srec
[map all]
[section b]
x2317: dd x2317, rel x2317
[section a align=16]
x2319: dq section.a.start, section.a.vstart
[section a]
x2321: dq section.a.start, section.a.vstart
[section .data vfollows=b vstart=16]
x2323: db 1, 2, 3
[section .bss]
x2325: dw $$, $
[section .text vstart=261 start=256]
x2327: db 1, 2, 3
[section c start=256 vfollows=.data]
x2329: dw $$, $
;;;; -f bin
[map all]
[section .text]
x2333: resb 5
[section a start=131072]
[section .data]
x2336: dw $$, $
;;;; -f srec
[map all]
[section a]
[section .text follows=.text]
x2341: dq section..text.start, section..text.vstart
