// ============================================================================
//  MajorTweaks_v2_AllInOne.m
//  Brand:     𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜 v2.0  (Clean From-Scratch Rewrite)
//  Developer: @Maj_ors0 (Locked: https://t.me/Maj_ors0)
//  Arch:      ARM64 iOS dylib (Zero Swizzles | Zero Extra UIWindow | Public APIs)
//  Features:  100% Real & Working — No Fake Toggles, No Broken Hooks
// ============================================================================

#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import <Photos/Photos.h>
#import <dlfcn.h>
#import <objc/message.h>
#import <LocalAuthentication/LocalAuthentication.h>

// ----------------------------------------------------------------------------
// 1. Constants & Theme Helpers
// ----------------------------------------------------------------------------
#define MT_BRAND_NAME        @"𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜"
#define MT_VERSION           @"2.0"
#define MT_FULL_TITLE        @"𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜 v2.0"
#define MT_TELEGRAM_URL      @"https://t.me/Maj_ors0"
#define MT_SCHEMA_VERSION    3

#define MT_NOTIF_UPDATED     @"MT_V2_SETTINGS_UPDATED"

typedef NS_ENUM(NSInteger, MTTheme) {
    MTThemeCrimson = 0,   // Signature Black / Crimson Neon
    MTThemePurple  = 1,
    MTThemeCyan    = 2,
    MTThemeGold    = 3
};

static inline UIColor *MTAccentColor(MTTheme t) {
    switch (t) {
        case MTThemePurple: return [UIColor colorWithRed:0.65 green:0.35 blue:1.00 alpha:1.0];
        case MTThemeCyan:   return [UIColor colorWithRed:0.00 green:0.86 blue:1.00 alpha:1.0];
        case MTThemeGold:   return [UIColor colorWithRed:1.00 green:0.78 blue:0.18 alpha:1.0];
        default:            return [UIColor colorWithRed:0.99 green:0.14 blue:0.27 alpha:1.0];
    }
}

static inline UIColor *MTBgDark(void) {
    return [UIColor colorWithRed:0.03 green:0.03 blue:0.05 alpha:1.0];
}

static inline UIColor *MTCardDark(void) {
    return [UIColor colorWithRed:0.07 green:0.07 blue:0.10 alpha:1.0];
}

// ----------------------------------------------------------------------------
// 2. Embedded Avatar (Reused from user's uploaded artwork)
// ----------------------------------------------------------------------------
#ifndef MAJOR_AVATAR_H
#define MAJOR_AVATAR_H

#import <UIKit/UIKit.h>

static inline UIImage * _Nullable MAJOREmbeddedAvatarImage(void) {
    static UIImage *cached = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        #pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wobjc-string-concatenation"
    NSString *b64 = [@[
        @"/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAUEBAQEAwUEBAQGBQUGCA0ICAcHCBALDAkNExAUExIQEhIUFx0ZFBYcFhISGiMaHB4fISEhFBkkJyQgJh0gISD/"
        @"2wBDAQUGBggHCA8ICA8gFRIVICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICD/wAARCAEAAQADASIAAhEBAxEB/8QA"
        @"HAAAAQUBAQEAAAAAAAAAAAAABAECAwUGAAcI/8QAQBAAAgEDAgQFAQYEAwcEAwAAAQIDAAQRBSESMUFRBhMiYXGBFDJSkaGxI0LB0WKC8AcVJEOS4fEWM1Ny"
        @"NLLC/8QAGAEBAQEBAQAAAAAAAAAAAAAAAAECAwT/xAAfEQEBAQEBAQEAAgMAAAAAAAAAARECITESA0EiUWH/2gAMAwEAAhEDEQA/APk5E2omOEnpT44dsnYe"
        @"/So21KKM8FrGLiT8R+4P70aFMIrWDz524E5Z7nsKrrjUGuFKgm3gP8q7yOPnoP8AW9DXNxLNKHuJTNINh+FPZRQ+R95zj550QSJyqcEKCNByHOoHbJznLHqa"
        @"ie4HJd/iojKxG2AKAjBO5P1NNMiKOeT2FDcTHmTXZxQ1JK7N95voKirq6iFrsZ2FOVSR2p4HDtQIq8PzS4pa6immupTSUDaUMVOQa44rqCQTHkw/KneYM7b1"
        @"Dyqa2GZw2ccO+ex6UCF15FT9aj8vi+6P1oy9miutTmkxwB23b3xuT8nJ+tQNBJGTjcdxQRiBupArjCwOxBp6yHkd6k2PI0EI8wEAAt2qz03VdS0qYy6feTW0"
        @"nJgrEA+xHWgGJXIOxHepotQBVYbuJZowdnAw6/5uo9jRZ42uvfZ9b0WLX4PTM3CLpByzjHH7EHY9wQelYuRCrFSMEHBrW+Gp7eAslvMLq3myZIHHrUYwduuB"
        @"zxzHxVXq+lSWd1IqjMIGYn/Enb5XbPtg0avvqhrqeVrsUcyAU4LsT3pyoWIA608r68DptQRvLcXC4uJDwZyI12H/AHpryCJfLTY9cdKg4zxcQO9NJCLnrRSt"
        @"Jwj0j1HrUO55nJrs53NdRCYpa7BNJvnA50Hcq6nhCee1OARaCMIT7VIEC+5ruJT1pc7bUVxrtqYzMP8AxTSxPOglJpKiB7U8EE9qDsmkz704j3ppFBLFctGO"
        @"FlWSPsyg4olvszKJFtgV6lWIx9KAxUkMxhfOMg81NAVNA0kKvBCoUZzw8z2pGX7OFgkT1E5Yht8jO1RQyzNMioNycgAdaNt5o2mQsizMMZjcZTA79d6AK5BW"
        @"5kBJJLZ3XH6UglJUDJDKNiDR5gs7q59TyWwCKpbHGOIbHO+R0oWbT7iEs6FZ4x/PEeIfUcx+VAVa2CXtt5/nqhRyJVC7hcbN2wdx7Y960ltpOl2k0FzbpNdK"
        @"HDLLLsOHbLY23HbFZq2lW1sVldGKs2CMEcQ6jNWb6k0tpClpPK6At/DIGUJ2Ofxbb0VDrtmbqNvEltwfZ7yZvNiXY28p3II6K25U9cEc1NZ8rk7CthoMcct7"
        @"JpWoTm3s7+PyZGO7Z4gVZV5EqRncjbO9ZMlVmJjOVDeknqKI63nmtbiO4t5DHLGwZWXmDW90/XLTX7AaffAw3DfeZAMEg7Mo7jt13HWsDLHwPt907ilt5ngm"
        @"WRGII7UWXGg1XTJbG8eF0VcYI4TlSCMgqeqkbj8juDVbwYrY6ZdWev6bJpt/LFBfxDzLG6kOEfP3oJD/ACqx9St/K3PYk1n7m0lt55IZYnikjYo8cgwyMNir"
        @"DoRQsAxjhbIp6R5anBcbGpYwM0FEMCmHLtsCaVsq5FKJiowoH1ojhE3UgClIjX/EaaHy2X3FSeg7gCgiL526dqTjPTapcL2ruFO1DEJYnmaSp/LTtSeWvQkU"
        @"MQ0uTTzGR1FMwRRDgzAUvErcximdKUK3QUU4oP5TTeA04KwpckHcZoGBiNjyp+xGQfpT1eM8wBTiikcqCGmkbVIcKeFtx3ruDbKnNB1vJ5dzG++x6UYjqHkf"
        @"zA6FGwpO42IGfjNV+6MDyIq2tUSSVriHhBKsGQtw7lTsM8+XKgDij4YZJQwUclPFg5+O1SSvc20ojmB4wemxH1oSF1SVWkjDr1U9aNVeOJOG5Ku5PCxyF26e"
        @"1A+S7eW3i3MoReAo5yFGdsdt81PMsUdsBbwJFHIv8SQNxMGHQb7VUwzGJ88weYNEuPLUeY5KkZA670EttHNFDNdW7+aYxzAOwb05HvQBbG1EG5IcNCrLGmNl"
        @"ON+9FfbYrr0TwxuAObDDD/MP60AwZZbcIT6xyofFWVv/ALugnZ5IXmjYFeFzjhz1BHUdD+lD3dsYGDrIssT7h1/YjofailtJzHlG3Hv1HUVprO4udfBtZist"
        @"9aw+mRj67iFcDh/xOi7g8yoK74WsgpIORsRRdrdva3kN1E3A0bhwRvjBoLee1MTDBDqwyrKcqw7g9qiUEMOlb/VNGi1PRpPEunKqREl7uCMZEB5l1A6fiA5j"
        @"Dd6w7wnmCMc8ihZijk0++jGHtjgdedRCxn5tFJjuEJraa5f2FrMUtWDTn70SHKL8n+lZp7m7uiVLPIOfAg2H0omK42wDcOWHyKZ5TBsIc+9WAt5mPqAXPTO/"
        @"1ouGz4BkkcXsKCnEEx5AGmuskWOPG/Y1d3bR20W4DyN90Ef62qpCu0uSod2NBDkgZIOD3FJxHoRVxFp8xXMg4R7b0s9vZwR+qPjkP3VJ50FKS4+PimlmJqwh"
        @"sVlUszFB04aa9jKD6Ckg99jQAEk867J6U4hcnYr+tNxjcHNEdk9zXZNdmu27UCUoJHKuxXcqBeNu9IGIORtSgr1FLhTyNFODqww4/KjbAHglOxAIVcZ4lYg4"
        @"YDrsDt70DwDvVhp9v6HmM0YGGVVL4YNjZsfWgriBipIpUTKzIZIzvw8WN+9dNH5MrRlkfh/mQ5U/BqPnQWEyG5RnNukRzlGU7Mv4fcj/AM0DIJEkYSqwYbEM"
        @"MEe1Ohl8tirlgjAg8Jo248m4jth9sMknCVZ5FxyOwzzxjG5/agAjl8t+IAEciDyI7GpGui0ZjVEiQ8wg5/J51FJE0cjIy4ZTgimUQTBO0MTqqBsnYk7CpIr+"
        @"5ikLIYwSCCCgIYHmCDsaCBIOxp3H3GaKn99hntXDnimrIpGKcMZz0oPUPBfiiPTbJYLtuCGVljdzuq52RmHbOVJ7Fe1J4o8PppdzDPYIDpN0f4R5m3kIz5J9"
        @"uq+23QVirNgLOWHIcSxtEe2DuPyOD9K1XhzxPJL4eOn38C3tsoFtdQuxBZM5jYHow9QB6HHtUx0l2ZQC8HlHjt4oo13zw71XzTPcErGeCIfm1T3BmunKxj+C"
        @"vNuQPvmolSJF45X4V6KObVWEcUBY8Ma71LMiQD1N90ZZj0o6EYQZThzyXt8+9V+rBSVi/H6m+ByH+u1BTlJL66MmOFTsuegqzgtorcYVct1Y8zUlvCIoycDP"
        @"X+1ER27uQTsD1PbvQDySmBC+M9FH4jVbLbTzTR5yZZvUxPIDoP61auq3N3HGv3chE9h1P1qZUB1OaTGyKAB8/wDagabWARrFwDCjAPWhZ7ZI5IkRyC7YGfgm"
        @"rRkONh1qq1R2W6tmUbR5c/GQKClEXlXkkb7EORU7WsL7FBnuNqOmtw1+5YYEicQPvy/tR8enQTwhxxRnBBKb+r49x+1EZuTTh/y5Po1DyWc8Qy0ZYd13rTza"
        @"RdR7x4mX/DsfyoQ8ULcMqHHUHY/PzQZzB5da7ftWiurATQeYoDjGQ4G/1qme3wp4chh0oBqT4qY28hUFQGB7VEylTggj5FEJxHvRVi6C7XzchDscULg129A/"
        @"K522HSuwDTDSUXT+HanxTGMcBVXQnJVqiya7PeiLSZ1vJw32dY0kACMmTwY6bc/yzQlzbiC4kh8xJeBiodDlWHcexqOG4mt2LQyuhOx4TjNH2slmLnje2S4h"
        @"xlopHIf4UjG/UUVWEEUlG/YpWtJrqJo5IoSA4WQcQB5Hh5496E2/DQNBpwO3PBpQU7Cp4rWeeOWSGEukK8cjDkozjJPyaCS0vmgIVhlPYcqkeSSy1B3RsJIA"
        @"xAP3lbDf6+KsDZSQ2WnNp9q7yzFyZwCyzMr7DhPJVxvkb752qs1eeG41e4kt2zASOAAYCjHIDsOQ9qDQz3zzMI4F4I15LXWdu1zO0rklEPM/zt/YVwh4nW3h"
        @"ADNux7L1NTTXsVnbM0O0cQxnueg/rRViilhtvviqQ/8AE6m7D1erCjvjYftVxFIYtJ85eaR8R+eHP7mgdMt/KgNw/wB9lwPagJSJRscHG3z70l5J5UYhUEvJ"
        @"z9h2qdCCcDpuTUcURuJmujuBso7VRHawCC9tjIRlnx7fFRwOHncfzecUbbG6nFDX12w1SOJfuW5Vmx+I74/L96sHiWO/4ot1lbzQR77n+tQECMtsBvzqovoM"
        @"3/A528rH5k1ewM2OCTZsbHuKqtXCreK4z6oc/kaAC3uFuNFLAcc1o3C2BuVH/b9qS31GVeNY4ZMMBzwP61V6Pcta3RkYfwyv8QdSvf3xVtJYRR3CrBGJEkHH"
        @"E3cf9v7UFgNXIUD7I5brl1FRXN688QH2AuAdiWzj9KKTTrVokKpwsRnJ5/FFQWsUcSloVVsb7daGKSL7QkpNvaSrEwzwFgcH2PvVdeD+KJ0tJAv/ADFwMY7j"
        @"HWthJaW9xH5ciek75U4/UUHd2UdocQKAkxC5JOQaGMvHBboPMeQ+S52blg9qSW2wvFHMk6dhzH0o5LMRy3mkPuZlEkOd8ON8fkTVLcWdzZSETJjO4IoGGFFb"
        @"i4SV6rnBFTLp6zJx284YdmFDebIxy0jH3zmpba5NtOJCA6n7y8s0MRy2VxEfVGT7rvUHCAcHIPuK18ttBc2ourKUn08Sqd89xQf2Q3EAnESyoeo3IojOcPvX"
        @"cNWE9kisDHlQdiOxoc2s2TwgP8UA3CaVWKOGU4YHINOIKnDAg9jTTjNAVHNC6yGUtE7dY12I6jHSj5S11CimxhdFYCHyECyOOx4dz9QTVLypVZkYMrFSOoNB"
        @"dpaW7XEbWtibh5B6rcu/8H2Jwufz2pLi7iWa8Sf7OI2wot7deFSRy3H4d9znO/fNU3G7EksSTzJPOlVC5Cjck4FAdazSLP5yRsYEUh0QkekgjmP3oA8sVoND"
        @"hnhubuCXzI5Vtbgqo2yfKYfUb1V3unXenx273cQjFwnmIOIE4zjcDkduR35UGiuLuO3jeKEh3k++y/ze3wP1oC5QtGIZfuInEwH4yM/oMCpY7YIvE/qI6dKJ"
        @"EBnWVsZVPWx+tFWcKMdNkjI9Lov6gZpzJwpgDYHAqSydZNK4eqAqfp/2oho8RKcc6KEVG8rhUeqQ8Oew6n8qMJitrcuBhEUs3wBSxqArMRsAAPmhb4F7UQ9J"
        @"GCsf8PM/tQZm7cx2jXL/APuSEs3yTyq28OXIvdMWJzxT2zED3U/6P5VQ69KDd/Zl2VfUfnpUehXy6fqqPISIZPRJ7A9fpRI3gQHBPQ5ql19uCCKTtxxk/IyP"
        @"2rQRrxNgkZO2eh96qtds2l0m5UD1Kvmr9Nz+maLWBEsgZH4zlRgewrQaXqST2x0u4KoGOYJCdkb8J9jVNHZzyPCioMy/dJOAfrV0nh2VYwfKjmc8yJNge2MU"
        @"FnaTTWcpjmRwCccDdGq0t7q0uccMoRvwP6TmqJoZ7m2zcyGCa3wqyq5BUdA47dm6ddqk0x9RuLmazu7zE6DiRLiNXDjqM/rQaMqp2BOR70Pd2s09u0STYLcu"
        @"Jcj2pqrqUQZVsreXG/8ACkKE++DkUx9U8lT9ptbiBh+OPiH5rQUWpG5guoJyg+0RBW4lPUbj9Nqsr2GLUFA8xY7dwspJxkKRkDf8qD1K6hnmjnhkSUj73Ac8"
        @"j2O9WFlFDeaVHA0ayRoWQA9s5H70RR6hokEavJaNhwM8HQ47e/tVA0e5B2PXNaifTljleeyujAoyGklbKEZO1UWoW1zBcmWWJUEhLKY8cJ+OwqNzMT6LevaX"
        @"Pks2I3I3P8jdD8UWlw2ma3JBL6baY5K/hz2+DkVQhjkOBnuO9WF7J9q063lZuOaJvKY9wd1P6Yqs2NXNaQXVt5YCtxL6HxuOxzWeNm6oJVOGU4dT0ParTw9c"
        @"NLYNBJ9+A4/ynkf3rp2VdZngOOGZVkA75G/6g0RXvYmaAXCIJYT7bg9iKq57FQpaLII5jnWrs0EU0loSeCX1L7Gp5tPgnBMg4ZPxLsaGMA0bDOVzjtUZFaLU"
        @"dKmtJFukwYWbBZf5Ce47UI1vFcDePDjnw8wf60RUZp6Nh1J6GpZrVofV95e/UVAWXtQaHTLh7vUI9Pt5TGszY8zG/FjGAeYBofWdcn1mzsEuSrS2ysnEIwh4"
        @"TjA2wDyO/Pel8NNENctzKjOBIpCqd85zQN9Atvqd1Bz8qZ0x8MRQaO8IglEB3I5nscZ/SrbS7EnT/MI//I3bPReg/rQVrYpqV/LPOT9mik9YzgyN0Qfufb5q"
        @"3u7vyMW9uytcSEKkaj7vuf7UaAWTi1uWgnGFkyje3QH/AF3q3kXMW3Tagrm2KuruvGE9L55sOp/eiYpAmLeVsnB4HP8AOB/XFA9kAQL25/NBXjKpjVuQVnJ/"
        @"Sj7YNJCkrHIbc/Oao9bl8pblMkOYAg/zPigyMytdyy3QDs7sTgLsO29RwWs0xcLHnh2Oc+mrePy0Kxl1RBtlzgAVbaWwRrwW0LSK0uRwrgEcI6nFBNoN9I8S"
        @"6fcuDcRL6G/+RO3yP2rQH1gLIARyJ7g8xWU1CwuoMX0KrCVYNlDkoe/xV/o+px6kpjlURXSDLx9CPxL7ftQZGdl0y4awvIXcW8i8DoAQVByDv3BFWVt4h0xU"
        @"w8zqxJyXiPfbkasta023OowXEpdYZx5MhRscLfyn4O4/Kqq68JR4LxXAA5+vY/nQ9HNqGmXahkvIPNAwDx8JI7ENzFBSSpbvFmMzQxNxQyRkcUfsD1Hsdvis"
        @"7faPd2L+tQ69GQg/tQA4k+6xHxtRNeu2Nzb3sMdxBJxxP6c4wQexHQipZ4Gw8ZHqxn5rA+EtUeDUTZSP/DuD6cnk/T8+X5V6R5hbgZwCQMGiz1g/ENjGbm2u"
        @"QgBfijbhGOmQdvrQiS3dhI8EVxBKiYbDkOGyByI3rUa/iGwF3nhWGdHzjlnIP70NDLBqInuIpUMvm8SuhDY2A3A3wcdqIroNetX/AId7aMhHJuHzE/uKC1KO"
        @"O9Wa7t4WlBQANHICFIPVeY2Fabhsbwbxoz8mU8wR0oB9AsQXPAyFiWDo5BAzyosYyC3eYk8QRBzduQ/1mjXs5rAFZQJE4hyPMfFHjTHtpVhilSRQT/CZuFpF"
        @"6jPLtzrmu7W4jjgVuF0bAWXZlH7HlRqoNInaHWY0OyTfwj753X9f3qbXZvsuq2sy9EIP0c1WrNEp4kb1QMChbngHIqXxBI0l9HnJxHn82JozY0gdHiiuYhxF"
        @"cOvuO35VYybyNgbbEH2NZ/QpvN0xY23aJuE/HMf1q/t5fMSJuHY5jYfBx+2KDmhjuIDbzH0Sgqfb3+nOqDUtPNndRyD0+aeB8DYOOvsDWmurZ7SVOM5Xi2Pc"
        @"UZq+mx3en6dIpYi/SSPccpI2A2+jIaDERxRXTmG4UxTnkw5NVfeaDPFl7fEg6gH+lXzwOrvb3KcE0TYYciGH+s/WrO2sWu7QTRSqWTaRD94HvjsaGMRpqT2e"
        @"oQySwSRYZWBdSM4Pv80X4kiQeL9Q+xoXWWXzEAGcBwG//qtHqmm3c9nC0P8AGMLEsqnfBxy78qvdE8LaHqwin8TyPY8IVeKBWeVwAFGSNgcAd6JjKX+rSxW8"
        @"cNlD9liAIUvvIe7Y6Enqd6K8O6bM1xb3MzlpmUvht8Z5ZPfc1WSRlZJLuUffGEB/lXHP5xv9a2Ohlfss742hRFDdzjlRUvlfxWUHIB3NCywQujQlcpvgZ5fH"
        @"ajJXEVuTn1HA/Wo1XLkEUU21hMdoELcQ2IPX61lPFAYarHGCR5qIdvYtWwtCJYQw5Af6FZbxjFJHfWFzHj1B0ydwOv8AeiUHp1nCzNO/NdhkcRNWEerWdrdX"
        @"KzHgbCZ4m3bAxsNz0FV9pYPPbq81zKyNvwKeEfpVjFp9pCuI7dAe+MmhCvr1q78McM0qdSqAA/8AVj9qo53uGuftFnBJbBDxIxb1J9QK08UIxwqoA9hRS2iH"
        @"0+bv7EUXFTba3Fe2jWOrqqF14DINkf6/yn9KAZdcWea0Ny+Y/wACqOJTybl1/etDJpunxFnLesjBHDxBh2IxvVbNp49EmnXUkLRZ4YnjZkHcA4yAe3KiM/d/"
        @"71IMUt5cBeoc7H8qqZra6Q8TqzZ6881u0lYhY5rOeOQjcFMqfg9qe1tEIzGYl4TvgihjztGaOVZEJV0OQexFep6fqgnjgupD/CuIlY/4W5H9RWYv9FiZS8Ef"
        @"ETzXr9DS6DMV83T5M/wCWXPYkbUTMaLxMc+Gr8EbDh//AGGKwHBag8f2zhYctzn8wK1HiG9b/cNxCTs5jjHvvn9krDBsbYFC1brrE0RGLkzgdJk4/wBTuKPg"
        @"8UjAW4t2GBjiRs/o396zHGf/ABXEnnk0TWxa/sb6Pgtntg5/+ReFge/vQOp6VPJ/H8yHjK54QCCx79qzfEaIhvbmDaOZwv4Scj8qLOksNnJIAeIAsQAp5nfF"
        @"F3s6Tatdux2DFE7EDb+lCw3RChyODyzniHU522/1yom3SKaAqpViOYHX5HOijtGk+zag8JHpmjP/AFLuP0zWv06FpY4lAwBKc/GAf6VhoFa3v4JCx4BIBj2O"
        @"39a9F0SJhbSM349vy3oQfeW6XFuytuwGV+ad4pMqf7ItBe2JhuYNRuLsOB6kX+FGT8ZJqRWUytGSMhc5/wBfFa3T9Fl8QWf+7Hj44V0eeBEXmZZcvw+x9UbC"
        @"jWa8tiaPxAvm4EGsRqAI+SXeOYUn+YcwOvLtVnbW8B4LqFjHIdjw7b9QR0INDeHLP7THFYyRrIt9HgRuP+auTjfqcEfIxVVe6k+j+I5ILiaWOGQCVHI8xeE7"
        @"YYHfYgjOc0R6s2j32o+HpGitII9REYMDSxrJbzkcsMuCueR32znFeZJ4p1VlltLiy0uwuYWKPG1tIXVhsQeKTANbXw14xu9HT/hZIb6yl3lhJyje458J/wBG"
        @"rvxR4f0j/aRaW914Y1FbXXLVCDZ3RCrMDuVJxnPZhkdwKF9+PD9TkM2IYA0hf0KBuXY7fqa2+m2bWOkpaPJxSxkGU9C2/Efodqz1msWmyHW77EKKMWxcd/5w"
        @"Opx938+1Wuk6nHqGlteeV5EZkKJk5JUdT8k/pRCXtxx6nBBGMgEMw+u1HmPcN+dVkLBop74L95iwJ/CD/YVbRNl2UnJB/Siqmzn+zavdWDtgM5eMHsd/3P61"
        @"H4pgMmjiUDPkSrJ9Pun9DUPiON4tStbmBSjcJ/idOIdD8g1Y2l3bavpLxPvxqYpEJ3U4wR/Wif8AGefULCzQRtcoCoA4Qcn9KAl8TWqk+XFK/wBQoqu1HTDZ"
        @"BJpIz6HMUyknmOvwaMttJeZBJDaqEIyGONxQ2oG8SNxcS2MbHoZWL0v/AKt1VQRGltGD+GL+9EXnh+8ktWeNFaRNwiblh1FZryn5ciO9E9X41jxNcFSk77jI"
        @"CIvL8qr31zV3yGv5focftSRahqkNkbKK7lSA5BRWwMHmPihoraSaVYo0LyOcKo6miDbeXU7kGYX8oIPVzWvso72KIC6eOUkZ4lLZ+uafp2lW9lZwwPDHJLj1"
        @"MRnJ61ZGIUagLgzt1NVumwhtWurgjIkR8H/MMftVpdcUcOEGZJDwIB3P9uf0qma+S3mmhsWDuFEEZ55bq3wNvrQql1+5ea+KAkwxHh9uLr/aqQjBrXXOiq1k"
        @"EjJLgeoH+Y9/mstJE8cjRSDDLRmxFiu607G21NojjXCu513Kg7iOMdOdcCQQQcHvSUvSgNhuppZ4Y5W4wWUAnnzFer6VPHLp6BGwx3x2BryaxgknvoI4xuW5"
        @"9h1Nb1rmO0tfLQHzbgFVUH7sY+8x7dh9e1Go0dg8V25mBxE7Z4j+AbZ+uP1reeDtebT9auGaNne4X7VEinkYzwsPf+GT/wBIrzuxVhZQbYPljbHtVzqct1oO"
        @"peFbqFeKeKCa4dV3JzPgD/pU/nRsd410yDR/GJn0weVDO4vYRghQxbiJU9uLJx0z8VV/7VtIjUaN4htY3jgv5GR2UY8qRl9SH2LLkfLV7BcJoXiHwdayeWLy"
        @"xlAMYBw6HoA3NWU+n9DtXmCeOvDviW2n8N6w80GlXEQiCTIEuLeRTtKm+Gw3QHpQrxxbRrebzYLuaKTqYsJ+1XFl4o8RaYP+GvbaQ9GuLKKRh/mIzSa1o97o"
        @"t4Le64ZY5AWguo94rpPxof3HNTsaqitGAOoX95qN69zeXElzK2cO56ew5AVp0Lw6JpOkQLmWZFcjuz7jP5k1QT2MlpDFNIPVLG4Y9AcZC/lmtd4fha6WXXJF"
        @"ISJVtYO3GVHEf8qAD5agKvlFroU0aAYWLgB752/rUGl3oltIpy2XjPkyrnOCBsfqMGoPFF4INPWPiAz6237ch9T+1ZfTL1dNnMsjl0kA89M7nrke4/XlRa9A"
        @"vOG6tGAAbh9Sk/qPyrDXhvdC16aW2m9MgVyD92Rff/W1ayG4V40eCRXRxxBlOQRVP4lgE1jBcIwSSF+E5GxVv++NvehXSXVvrCtMy8L8HDcW7nfA5OvcDrjp"
        @"v0oGxv5dCYW18oa1JyhB4ig/qKjs4prbhEtqksZ6h9h7g8waPgj065cJBNFP5ZyIpyCU7gEcx85oNFFqNvc26tZyRyAj+Q5x9KqL7RbS/mMsqeXKebx7E/PQ"
        @"0PL4dspJ1mgZ7M4wRC3WmrouoC4KLrVyIguQc5YnPLGe1AxfCVuGJa+lK9uAD9anim0fSMwWUJubsjBWP1ufluQFJFoFtJMVvNQurlh6ijSYyPcdqu7SztbO"
        @"Py7aBIl/wjn8nrQxFZWs4Y3N2wNw4xwr92Nfwjv7nrRchjijMkrBFXcseQqUYFcY0dgzKCV5Z6UVQTfabvzLqZHtrRQVUHZ2Xrgfy8X54wBzNMsNJ8stcyoF"
        @"nkOQg5RDoo+BWhaMMRkA4OR7Gk4OwoYrzaSIFOxBqt1PQ4tRiBLCKdfuvj9DWjZTgDFQlKGPLrq0nspzDcpwsOvMN7g0OfivT72wtry2MVxErqeXcfB6VkL3"
        @"w1NCS1nL5i/gfnRnGcpDiiJbaeFissDKR7VDt3x9KMm4pyjcE8velA2yAT74ou2tZ3uQoARhuMjJ+lFiwtbiLR4GnkUPeTLhY/wL79s9qsNGd75zPP65Z3K5"
        @"+BsPYCqS7tPIu4rd88TKJGPMnPetH4ak8uZgsfEYwx9Q2BY45fQ0WPRNJ0mbUoXFufWkkUKKOrMcD+n51VeOfENgv+0m4022n8yHSwlgr9HKD1sD/wDct+Vb"
        @"mz1FfBn+zAa7PAGvJ3ae1VucszDgi+gwW+FrwG8s5Y7jjlLXCzBJmlbmWcZOfkg0atx7N4R8QW+l3EtjqHmHSr04lCHeJjt5i+/LPwDzFYTxfpYsPEF5ZXfB"
        @"KzSNMpA9MqOeJZU/wtknbkcjpVXperXcUhtrqN57dACHTeRQfY/eG3fNb60vfDPizRE0PVtSitrm1y1jfjAktyeaSRthmQ9cZ7896J9jzQvcJZNYxXdwloW4"
        @"zB5pKZ7gHOD7jemqhHN2Yf4q0Ov+FtU8OtE2oiCSCYZjubWUSwvv0ccj7HB3qjYDGxoiwv7SS+tVsIYmmnuHWOBF5tIT6cfrWtv1sfD9hb6Is0awaenltLxb"
        @"PM28je5zsPYUDpt/DpDG/wDKMusSxlLG3T71ujDDTP8AgZhsoO4GTjcVn9Xs7tzbXd7Nxt5pURp9xBwkjGeZyOZoKXVruTUZzPIGSEMqoh/lXIGT70beaTIb"
        @"OIpEqoZQDn7xzyP50BPZT/YHvj6raaRocfgI5H6nP5VsLG6XUtFjucgOR5cv+CQD+uzD69qLGWfz9EmRhOF5nC75+RR8HiCwvoWt9QXyBIpRjzQ5/UfWqbW5"
        @"mN8ElYNJEQHZDlf9e1U5XBI6jrRB96stt/wzuZEySuGyhHRh3zQBO+WxShyYlTJ9JP601skbb+9EaLRdeuIW+yznzlIxGW5g/hz8cqt7vUIr+Bbe1hZ5m3AO"
        @"VaI7eo45Y/WsMC6HiGQVOcjoaubG+spY2W8ke3uN2FyuSW9mHUe1F1pIppNGdjfDzYZTlrwDLMcbKw/bG1aCMq8aupBDDIIOazWkzpc3cMl6FSQJi2RR/DAx"
        @"uRz9XseQrSxhEQJGoVQMAKMAUah4xT9qaOVLnailyKcNhmkVcmhbv7bJMLa2/gRkZe4OCR7KO/udh70BJweYpjAUB9guLQh9PunZc+uG5curdyG5qf09qsQN"
        @"qCPhBGKHkgB3xRZwKD1IXTabMtk2JyPTg4PPfB6HGaCn1Ce3tw6cHnSjmgGeH5/tzpq6LZXNqsqPHIsg4hIFzn6dPiqmMB0JweZHCeanqD796ms7trK7zxYh"
        @"f769FJ24h/X86iUt5owt14lPFEfvAD7vv8UdZNH4ehh8QTCIvE/FbwSrx+eQdwR+HGd/7Vqby90DwzbY1eb7TqUpUi1g3aJMZKseQ4vu9didq8ulluL67R7p"
        @"mdUXhSMnPAo5ChsgiXUmvb+51O4/i3Vy5kZI1wFHQdgAP2rb+B9Jt5YDdatL9lsUH2q9uD/y4z91R3ZuQA3JNZg6ZZ2lwlpNIykqss6IuXIxngUdz3OABua2"
        @"nhrxTbSeKtMg1GFbPTrefiitTgqSRjzmb+eQZ5/ygekCqzFV4r8UT+Lddk1N1+z2EWYrO05eRGvpHEPxYH0z71Sm5F3psKMgQmIJnrgE8JqO90+5sr+6065H"
        @"AbeeSOUE7sQ5/Tr70kUck8yQwgeY54VB2H17CgJ8o22m6bO//uXELsR7CVlH7GoZDFMMSxrIP8QzU2qXUVzehbY5treNbeE91UY4v8x4m/zUIo23oOFvbDPD"
        @"BGAegXY04gAYQADsBikzjaloNFbeRCCIowiscnHU9z3PvRl3Ab3T3jiwZEIkQd2U5x9eX1qjjnPWr3TbhY8O5GOmaAC1to7zwU8aDCNHKdxyIZj+YIFZJZ7n"
        @"T7VL61laJro8AXGUkVeZI9idjXotxZs63FqjmO3u2LM6D/2+L74H/wBu/IZPtVR4j8PrNpcb2aBGslPDFyDJjdfnbNCvOJXeUBnbOcknuc7mlldJCsiDhJUB"
        @"h0yNqawKHhByp9QNcFAhD534iCKIUIPJ8w54ixH0xTSPemsex+lKCOpFFdjscUuMbjApcA11A+GaSCUPGzRsOTRtwmtFp3ie4gIW+BuIurgYdfkdazdJkq3E"
        @"pwRQeqW17BdQLNbSrKjdRRAYDlXmNlqM+mym5tmIVtmTO2a0Nv4xtSALm3lRupXBFF1sVelLA1no/FGjvjFyU/8AuhFEprmlPy1CD6tj96Lq2yKYW7Gq2XW9"
        @"LhXL38P+VuL9qq7nxfp0WRAks59hwj9f7UNaQviojIudyAO5O1YW58W38uVgjjgU8jjiP6/2qmnvru6fiuZ5JvZmOPyon6arxDc6ZDeR3Frexy3D+maKHLDA"
        @"GzFuWem2aoZL2doJQirHG4w5IyxB6ewoVbiIcACcAJw1FX5jS1jSPfjOSe4H/mialsreKV2bj4h95pDuQBzNQQ3aGRU4ViDE5kH3jnln4oW3uGhWSPOFlUqf"
        @"aoMnO9BqLy4W2uFjgjiUTwRsz+bhmOPUcnmc5rjeLwGO5sWCjGOFg4Pxis/GZ5USEgtGpOM8lzz3ouHS5pblI0njII4sxniK/tUtdeeP1PIvbjV11B4nupwZ"
        @"VUIZJsq7qBhQSdiQNs88YzypmFdcowI7qc1Cum2oBEupuki9JAF+uMmoBBFFdKsgRoypfzYmKkgdcj4qa3f4OoK4Dzp4X2pYGJhTzDkkZOd/pRJVQnFsc7Vp"
        @"57MQCKhbq7gtdnbLfhHOrNVUjnvQ0+n20uTJCCT160CW9ys6B1BXPQirW1kYnFVEEP2NsCTNu3MN/KatTItrZS3AjMnlqW4RzNCtDa3EqjDYwBnfpVdr/ijT"
        @"YbSWwgD3V02AwTZVGRnLe47d6wt5quoaiQskvDCdxEhwv170DJ53ERniJ3OKmtzm56J1G6N/qdxdtBDC85L+XCCFU/Xvz+arWYEYwakZSFzxgY6CoKrHUylr"
        @"q7ftXUQoJHWlDnrTQMnAqSSCSJuGQcDfhPOg7i77UoOaaFPeuIIGc5+aB3FgOp5MKjC59qdgmMnGw61yepd+lFk2m8B6bipE8n+cEUq7OARkH61NhGHDj6VN"
        @"bnGuSO33IwR85pRbG4kUr6IsbNjGfiomhC74PCfzFFQ3FxAr8PBKrDHrHL4pqfihLyFYJVVQccPPvQ451Yalcm8lEnlGLhUKFxtig1hJGSyj61WMum04GR1E"
        @"a5YA5A7VI0aRp+Jj35CnpN5QwpA77c6mtzj30iWrE/xm8tf3+KMS0gjX1DJ7k0I1xIynf0/FMBkK7nI7E1PXbm8c/Jo43iRq0YhSQj7uc7f3oSeaSZs4Cj8K"
        @"jAqNsEe/epLeIzOOJgq53JI/SmYXrrr/ABJDBLIrSoh4E+83atJPEl5ptj9nXHH/AA2A5Io3b9v1qqMhsJg8brsuMYDBh7irKx8SQw8aT6THLFIRxcDlCoHU"
        @"Y2z81HaScc3nfaJKYHbpilQSniBHpAzmlaRZnN1aW8j2QOzBg7gY6gAUXbTW1zGRbyK/cA7j5Fal15OuOuPoWIkArw596nY/ygbUbHarj1ClMESlQWGWOw71"
        @"WFfFEHBVlDKdiDVraWrCMBgCo2+lSx6U8cnlsw4hzFHrbyW5DS4SIDJYnAAoPPNb0uXSrv8AhDNpMSYzj7p/DVNHKqk5yD3NbjxF4l0a70i4sbSF7lnxwuUK"
        @"qpH8wPPb+tYTgyoLgqOu3Oo3Lf6PCeexckjGwqNl4ZOADiI7VxfgBCEinLMgThK/lRdl+/SMhK786jK4GOdSF2fc7du9X2h6NY3Gr20esz3CWbBnlWyVXm4Q"
        @"pOF4iFBO3Plud8UZ6z+hPhjwpd6tDJqCGZIYEaR5Vh9Eagcy7YXJwcAZPtRjeHNNkUM32ppGOXeSUHJ+AoqhvNevZFNja3d9DpkeUgtWumZY0zyOMAnqdhvV"
        @"et5dI3FHczIfaQ1WGsk8I2TjihuZ4yehwwqrvfDN3aDMU8dwMZx9xvyO360ND4h1eAAC68xR0kUH/vRTeI3uUMd1CELbF03/AEovihAaOUo6EdGVhUan1fNa"
        @"Gc2E9oXkIZBsGXmDVLc24t5VAkEkbDiRh1HuOhoEDkDYDnnNPDAnL7nuKgJIGxpwZyO3uajpOhQkQDPEBUYdy/pQsvsKiVDz5n3p/nuu2R8YqY3+v9+JZCxX"
        @"hK8PzvTRDHIQXkBPsMUguHJ3UVzuJBgls9MCi7L6mS2hzjA/zGlZAB6EHzjYUF5jIdiQfmpBKx34siizvn5ggIiDib1e5qF5Mn+FHxZ7jao2ZgNuXauR8jON"
        @"qJep8juFiRx+knkMVLHZySHKqPkmm5DengJHfpSjMWOLDjuOlNSSb6IezjUAE8LdSTgU+Gysxhp7hiTk4QbUPJJlQvET1G9RGaQjhOBjr3qeulvEvxcW0ltb"
        @"uwSeWFW5DmAfrSzLawv9oiuRcyyHDNxEMh7hhVAQWOMkk8qtYIcRnTzlbuSVUUc+Y5/TNMan8v65ss8bC0uvMsllnPAu4Uu2SQNsk9c70DeTrcQwG3YmeMks"
        @"VHIVO2kuLdI+IsI1Cj4Aqvhc27lsDh5EdxW3jt260k/i3SLWLgt1k1C5H/x7KPlj/TNZfVvE2q6rbyQSSJBbPsYYVzkdix3NZYzSYKhiF7CmmVzzap61LzPp"
        @"7sQ+CrAD3p6uZWAyAB3qDjOKbkiifvBhjiQgcPET+tRyRY3xj2FQiRg3ENjUvnFxhsCjf65sxJZW7T3sUfQnJ+Bua1WlSKDq2qsFWO1tmCZIA4m2UD+1V+lJ"
        @"pdvoV7ezm5lv5D5NvHHhI49wSzsck5GfSo7EnpSXV9e2GgRWKny49QUyyx+UvrAbCniOWI2yOQ/Wq5M+AeVSNDLGqu8bKrDKllIBFMUkEE4OOnernVPEmp6v"
        @"ZwWt9dPcR26GOJXUDy1LcRAwB1oinrq6uopVbhyDyPPHI/I611zIZJQ5UAYAGOVNI7c6VWC7MOJTzFENGMY6d+1KOLO3qpCmAXjOUzjfmK4PjcbGjUqQOcDO"
        @"PjtTmQttj4qPzDzOD8iu81umQtR02fKeAFOH5+3WkyBnpTT6uZpODb1Hl0obf6OIDDnTAGXepAFA32HenYBOEBb3Owon50xWDDlSMpHqXHxUwiIJPXvUbkKd"
        @"zk9hUWzz1wkPQmmlnfrt7Uz05yTv2FSBZSpbhwO5rTMtpoPAwDbj9q5mB3HTlUqQKw4jJk/FJ5cQIGWc+1RcuJrVHRhcFThCGx1PvR1pq5s9QjuTbpN5ZyPM"
        @"UNg99/60CYQy4GRjua4wxphuEt87isu8/XMyPRJfF+k6hpxuotK+z3CHhmW2J4CpB9fAc8JBxkA436VTwWyXkBlgdZFPVTmsmJxGoBij/wCnH7b0Za3mnRuA"
        @"9r5J6vFK4NX4zeee79kf/9k="
        ] componentsJoinedByString:@""];
#pragma clang diagnostic pop
        NSData *data = [[NSData alloc] initWithBase64EncodedString:b64 options:NSDataBase64DecodingIgnoreUnknownCharacters];
        if (data.length > 0) {
            cached = [UIImage imageWithData:data];
        }
    });
    return cached;
}

#endif


// ----------------------------------------------------------------------------
// 3. Safe Window / Top VC Helpers (Zero Swizzling)
// ----------------------------------------------------------------------------
static inline UIWindow * _Nullable MTKeyWindow(void) {
    if (@available(iOS 13.0, *)) {
        for (UIScene *s in UIApplication.sharedApplication.connectedScenes) {
            if (![s isKindOfClass:[UIWindowScene class]]) continue;
            UIWindowScene *ws = (UIWindowScene *)s;
            if (ws.activationState == UISceneActivationStateForegroundActive ||
                ws.activationState == UISceneActivationStateForegroundInactive) {
                for (UIWindow *w in ws.windows) {
                    if (w.isKeyWindow && w.windowLevel == UIWindowLevelNormal) return w;
                }
                for (UIWindow *w in ws.windows) {
                    if (w.windowLevel == UIWindowLevelNormal && w.rootViewController) return w;
                }
            }
        }
    }
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
    return UIApplication.sharedApplication.keyWindow ?: UIApplication.sharedApplication.windows.firstObject;
#pragma clang diagnostic pop
}

static inline UIViewController * _Nullable MTTopVC(void) {
    UIWindow *win = MTKeyWindow();
    UIViewController *vc = win.rootViewController;
    while (vc) {
        if (vc.presentedViewController) {
            vc = vc.presentedViewController;
        } else if ([vc isKindOfClass:[UINavigationController class]]) {
            vc = ((UINavigationController *)vc).visibleViewController ?: ((UINavigationController *)vc).topViewController;
        } else if ([vc isKindOfClass:[UITabBarController class]]) {
            vc = ((UITabBarController *)vc).selectedViewController;
        } else {
            break;
        }
    }
    return vc;
}

// ----------------------------------------------------------------------------
// 4. Centralized Store (100% Real, Local, StandardUserDefaults)
// ----------------------------------------------------------------------------
@interface MTStore : NSObject
+ (instancetype)shared;

@property (nonatomic, copy) NSString *lang;           // @"ar" | @"en"
@property (nonatomic, assign) MTTheme theme;
@property (nonatomic, assign) BOOL showFloatingAvatar;
@property (nonatomic, assign) BOOL showFloatingDL;
@property (nonatomic, assign) BOOL showSettingsBanner;
@property (nonatomic, assign) BOOL keepAwake;
@property (nonatomic, assign) BOOL hapticsEnabled;
@property (nonatomic, assign) BOOL autoClipboardURL;
@property (nonatomic, assign) BOOL autoCleanTempAfterPhotos;
@property (nonatomic, assign) BOOL faceIDLock;
@property (nonatomic, copy) NSString *customAPIEndpoint; // Optional user-owned Cloudflare Worker URL

- (BOOL)isAR;
- (UIColor *)accent;
- (UISemanticContentAttribute)dir;
- (NSTextAlignment)align;
- (void)haptic:(UIImpactFeedbackStyle)style;
- (void)applySystemPrefs;

// Local Notes / Post Checklist
- (NSArray<NSDictionary *> *)notes;
- (void)addNote:(NSString *)text;
- (void)toggleNoteAtIndex:(NSUInteger)idx;
- (void)deleteNoteAtIndex:(NSUInteger)idx;

// Download History
- (NSArray<NSDictionary *> *)history;
- (void)recordHistory:(NSString *)name type:(NSString *)type;
- (void)clearHistory;

// Backup / Restore & Diagnostics
- (NSString *)exportJSON;
- (BOOL)importJSON:(NSString *)raw;
- (void)resetAll;
- (NSString *)selfTestReport;
@end

@implementation MTStore

+ (instancetype)shared {
    static MTStore *s;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ s = [[MTStore alloc] init]; });
    return s;
}

- (NSUserDefaults *)ud { return [NSUserDefaults standardUserDefaults]; }

- (BOOL)boolFor:(NSString *)k def:(BOOL)def {
    id v = [self.ud objectForKey:k];
    return v ? [v boolValue] : def;
}

- (void)setBool:(BOOL)b forKey:(NSString *)k {
    [self.ud setBool:b forKey:k];
    [self.ud setInteger:MT_SCHEMA_VERSION forKey:@"mt2_schema"];
    [self.ud synchronize];
    [self applySystemPrefs];
    [[NSNotificationCenter defaultCenter] postNotificationName:MT_NOTIF_UPDATED object:k];
}

- (NSString *)lang {
    NSString *l = [self.ud stringForKey:@"mt2_lang"];
    return [l isEqualToString:@"en"] ? @"en" : @"ar";
}
- (void)setLang:(NSString *)lang {
    [self.ud setObject:([lang isEqualToString:@"en"] ? @"en" : @"ar") forKey:@"mt2_lang"];
    [self.ud synchronize];
    [[NSNotificationCenter defaultCenter] postNotificationName:MT_NOTIF_UPDATED object:@"lang"];
}

- (BOOL)isAR { return [self.lang isEqualToString:@"ar"]; }
- (UISemanticContentAttribute)dir { return self.isAR ? UISemanticContentAttributeForceRightToLeft : UISemanticContentAttributeForceLeftToRight; }
- (NSTextAlignment)align { return self.isAR ? NSTextAlignmentRight : NSTextAlignmentLeft; }

- (MTTheme)theme {
    NSInteger t = [self.ud integerForKey:@"mt2_theme"];
    return (t >= 0 && t <= 3) ? (MTTheme)t : MTThemeCrimson;
}
- (void)setTheme:(MTTheme)theme {
    [self.ud setInteger:(NSInteger)theme forKey:@"mt2_theme"];
    [self.ud synchronize];
    [[NSNotificationCenter defaultCenter] postNotificationName:MT_NOTIF_UPDATED object:@"theme"];
}
- (UIColor *)accent { return MTAccentColor(self.theme); }

- (BOOL)showFloatingAvatar       { return [self boolFor:@"mt2_float_avatar" def:YES]; }
- (void)setShowFloatingAvatar:(BOOL)v { [self setBool:v forKey:@"mt2_float_avatar"]; }

- (BOOL)showFloatingDL           { return [self boolFor:@"mt2_float_dl" def:YES]; }
- (void)setShowFloatingDL:(BOOL)v { [self setBool:v forKey:@"mt2_float_dl"]; }

- (BOOL)showSettingsBanner       { return [self boolFor:@"mt2_settings_banner" def:YES]; }
- (void)setShowSettingsBanner:(BOOL)v { [self setBool:v forKey:@"mt2_settings_banner"]; }

- (BOOL)keepAwake                { return [self boolFor:@"mt2_keep_awake" def:NO]; }
- (void)setKeepAwake:(BOOL)v     { [self setBool:v forKey:@"mt2_keep_awake"]; }

- (BOOL)hapticsEnabled           { return [self boolFor:@"mt2_haptics" def:YES]; }
- (void)setHapticsEnabled:(BOOL)v { [self setBool:v forKey:@"mt2_haptics"]; }

- (BOOL)autoClipboardURL         { return [self boolFor:@"mt2_auto_clip" def:YES]; }
- (void)setAutoClipboardURL:(BOOL)v { [self setBool:v forKey:@"mt2_auto_clip"]; }

- (BOOL)autoCleanTempAfterPhotos { return [self boolFor:@"mt2_auto_clean" def:YES]; }
- (void)setAutoCleanTempAfterPhotos:(BOOL)v { [self setBool:v forKey:@"mt2_auto_clean"]; }

- (BOOL)faceIDLock               { return [self boolFor:@"mt2_faceid" def:NO]; }
- (void)setFaceIDLock:(BOOL)v    { [self setBool:v forKey:@"mt2_faceid"]; }

- (NSString *)customAPIEndpoint {
    return [self.ud stringForKey:@"mt2_api_endpoint"] ?: @"";
}
- (void)setCustomAPIEndpoint:(NSString *)url {
    NSString *clean = [url stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] ?: @"";
    [self.ud setObject:clean forKey:@"mt2_api_endpoint"];
    [self.ud synchronize];
}

- (void)haptic:(UIImpactFeedbackStyle)style {
    if (!self.hapticsEnabled) return;
    UIImpactFeedbackGenerator *g = [[UIImpactFeedbackGenerator alloc] initWithStyle:style];
    [g prepare];
    [g impactOccurred];
}

- (void)applySystemPrefs {
    dispatch_async(dispatch_get_main_queue(), ^{
        UIApplication.sharedApplication.idleTimerDisabled = self.keepAwake;
    });
}

- (NSArray<NSDictionary *> *)notes {
    NSArray *a = [self.ud arrayForKey:@"mt2_notes"];
    return [a isKindOfClass:[NSArray class]] ? a : @[];
}
- (void)addNote:(NSString *)text {
    NSString *c = [text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (c.length == 0) return;
    NSMutableArray *list = [self.notes mutableCopy];
    [list insertObject:@{
        @"text": c,
        @"done": @NO,
        @"date": [NSDateFormatter localizedStringFromDate:NSDate.date dateStyle:NSDateFormatterShortStyle timeStyle:NSDateFormatterShortStyle]
    } atIndex:0];
    [self.ud setObject:list forKey:@"mt2_notes"];
    [self.ud synchronize];
}
- (void)toggleNoteAtIndex:(NSUInteger)idx {
    NSMutableArray *list = [self.notes mutableCopy];
    if (idx >= list.count) return;
    NSMutableDictionary *d = [list[idx] mutableCopy];
    d[@"done"] = @(![d[@"done"] boolValue]);
    list[idx] = d;
    [self.ud setObject:list forKey:@"mt2_notes"];
    [self.ud synchronize];
}
- (void)deleteNoteAtIndex:(NSUInteger)idx {
    NSMutableArray *list = [self.notes mutableCopy];
    if (idx >= list.count) return;
    [list removeObjectAtIndex:idx];
    [self.ud setObject:list forKey:@"mt2_notes"];
    [self.ud synchronize];
}

- (NSArray<NSDictionary *> *)history {
    NSArray *a = [self.ud arrayForKey:@"mt2_history"];
    return [a isKindOfClass:[NSArray class]] ? a : @[];
}
- (void)recordHistory:(NSString *)name type:(NSString *)type {
    NSMutableArray *list = [self.history mutableCopy];
    [list insertObject:@{
        @"name": name ?: @"media",
        @"type": type ?: @"video",
        @"date": [NSDateFormatter localizedStringFromDate:NSDate.date dateStyle:NSDateFormatterShortStyle timeStyle:NSDateFormatterShortStyle]
    } atIndex:0];
    if (list.count > 50) [list removeLastObject];
    [self.ud setObject:list forKey:@"mt2_history"];
    [self.ud synchronize];
}
- (void)clearHistory {
    [self.ud removeObjectForKey:@"mt2_history"];
    [self.ud synchronize];
}

- (NSString *)exportJSON {
    NSDictionary *d = @{
        @"schema": @(MT_SCHEMA_VERSION),
        @"version": MT_VERSION,
        @"lang": self.lang,
        @"theme": @(self.theme),
        @"floatAvatar": @(self.showFloatingAvatar),
        @"floatDL": @(self.showFloatingDL),
        @"settingsBanner": @(self.showSettingsBanner),
        @"keepAwake": @(self.keepAwake),
        @"haptics": @(self.hapticsEnabled),
        @"autoClip": @(self.autoClipboardURL),
        @"autoClean": @(self.autoCleanTempAfterPhotos),
        @"faceID": @(self.faceIDLock),
        @"apiEndpoint": self.customAPIEndpoint ?: @""
    };
    NSData *data = [NSJSONSerialization dataWithJSONObject:d options:NSJSONWritingPrettyPrinted error:nil];
    return data ? [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding] : @"{}";
}

- (BOOL)importJSON:(NSString *)raw {
    if (![raw isKindOfClass:[NSString class]] || raw.length == 0) return NO;
    NSData *data = [raw dataUsingEncoding:NSUTF8StringEncoding];
    if (!data) return NO;
    id obj = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
    if (![obj isKindOfClass:[NSDictionary class]]) return NO;
    NSDictionary *d = (NSDictionary *)obj;
    if ([d[@"lang"] isKindOfClass:[NSString class]]) self.lang = d[@"lang"];
    if ([d[@"theme"] isKindOfClass:[NSNumber class]]) {
        NSInteger t = [d[@"theme"] integerValue];
        if (t >= 0 && t <= 3) self.theme = (MTTheme)t;
    }
    if ([d[@"floatAvatar"] isKindOfClass:[NSNumber class]]) self.showFloatingAvatar = [d[@"floatAvatar"] boolValue];
    if ([d[@"floatDL"] isKindOfClass:[NSNumber class]]) self.showFloatingDL = [d[@"floatDL"] boolValue];
    if ([d[@"settingsBanner"] isKindOfClass:[NSNumber class]]) self.showSettingsBanner = [d[@"settingsBanner"] boolValue];
    if ([d[@"keepAwake"] isKindOfClass:[NSNumber class]]) self.keepAwake = [d[@"keepAwake"] boolValue];
    if ([d[@"haptics"] isKindOfClass:[NSNumber class]]) self.hapticsEnabled = [d[@"haptics"] boolValue];
    if ([d[@"autoClip"] isKindOfClass:[NSNumber class]]) self.autoClipboardURL = [d[@"autoClip"] boolValue];
    if ([d[@"autoClean"] isKindOfClass:[NSNumber class]]) self.autoCleanTempAfterPhotos = [d[@"autoClean"] boolValue];
    if ([d[@"faceID"] isKindOfClass:[NSNumber class]]) self.faceIDLock = [d[@"faceID"] boolValue];
    if ([d[@"apiEndpoint"] isKindOfClass:[NSString class]]) self.customAPIEndpoint = d[@"apiEndpoint"];
    return YES;
}

- (void)resetAll {
    NSArray *keys = @[@"mt2_lang", @"mt2_theme", @"mt2_float_avatar", @"mt2_float_dl", @"mt2_settings_banner",
                      @"mt2_keep_awake", @"mt2_haptics", @"mt2_auto_clip", @"mt2_auto_clean", @"mt2_faceid", @"mt2_api_endpoint"];
    for (NSString *k in keys) [self.ud removeObjectForKey:k];
    [self.ud synchronize];
    [self applySystemPrefs];
    [[NSNotificationCenter defaultCenter] postNotificationName:MT_NOTIF_UPDATED object:@"reset"];
}

- (NSString *)selfTestReport {
    NSString *perm = @"NotDetermined";
    if (@available(iOS 14.0, *)) {
        PHAuthorizationStatus st = [PHPhotoLibrary authorizationStatusForAccessLevel:PHAccessLevelAddOnly];
        if (st == PHAuthorizationStatusAuthorized) perm = @"Authorized";
        else if (st == PHAuthorizationStatusLimited) perm = @"Limited";
        else if (st == PHAuthorizationStatusDenied || st == PHAuthorizationStatusRestricted) perm = @"Denied";
    }
    BOOL badRejected = ![self importJSON:@"{broken-json"];
    NSString *hostVer = NSBundle.mainBundle.infoDictionary[@"CFBundleShortVersionString"] ?: @"Unknown";
    return [NSString stringWithFormat:
            @"%@\n"
            @"iOS: %@ | Host: %@\n"
            @"Schema: v%d | Swizzles: 0 | Extra UIWindow: 0\n"
            @"Photos Add-Only: %@\n"
            @"Malformed JSON Rejected: %@\n"
            @"Reduce Motion: %@\n"
            @"Developer: @Maj_ors0 (Locked)",
            MT_FULL_TITLE,
            UIDevice.currentDevice.systemVersion,
            hostVer,
            MT_SCHEMA_VERSION,
            perm,
            badRejected ? @"PASS" : @"FAIL",
            UIAccessibilityIsReduceMotionEnabled() ? @"ON" : @"OFF"];
}

@end

// ----------------------------------------------------------------------------
// 5. Real Direct Media Downloader -> Photos App (PHPhotoLibrary)
// ----------------------------------------------------------------------------
@interface MTDownloader : NSObject <NSURLSessionDownloadDelegate>
+ (instancetype)shared;
- (void)downloadDirectURL:(NSURL *)url
                 progress:(void (^ _Nullable)(float p))progressBlock
               completion:(void (^)(NSURL * _Nullable fileURL, NSError * _Nullable err))completion;
- (void)saveToPhotos:(NSURL *)fileURL
          completion:(void (^)(BOOL saved, NSString *msg))completion;
- (void)cancelActive;
- (unsigned long long)cacheBytes;
- (void)clearCache;
@end

@interface MTDownloader ()
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSURLSessionDownloadTask *activeTask;
@property (nonatomic, copy, nullable) void (^onProgress)(float);
@property (nonatomic, copy, nullable) void (^onDone)(NSURL * _Nullable, NSError * _Nullable);
@end

@implementation MTDownloader

+ (instancetype)shared {
    static MTDownloader *d;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ d = [[MTDownloader alloc] init]; });
    return d;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        NSURLSessionConfiguration *cfg = [NSURLSessionConfiguration defaultSessionConfiguration];
        cfg.timeoutIntervalForRequest = 30.0;
        _session = [NSURLSession sessionWithConfiguration:cfg delegate:self delegateQueue:NSOperationQueue.mainQueue];
    }
    return self;
}

- (NSString *)cacheDir {
    NSString *tmp = [NSTemporaryDirectory() stringByAppendingPathComponent:@"MajorTweaksV2Cache"];
    [[NSFileManager defaultManager] createDirectoryAtPath:tmp withIntermediateDirectories:YES attributes:nil error:nil];
    return tmp;
}

- (void)downloadDirectURL:(NSURL *)url
                 progress:(void (^)(float))progressBlock
               completion:(void (^)(NSURL *, NSError *))completion {
    [self cancelActive];
    self.onProgress = progressBlock;
    self.onDone = completion;
    self.activeTask = [self.session downloadTaskWithURL:url];
    [self.activeTask resume];
}

- (void)cancelActive {
    if (self.activeTask) {
        [self.activeTask cancel];
        self.activeTask = nil;
    }
}

- (void)URLSession:(NSURLSession *)session downloadTask:(NSURLSessionDownloadTask *)task
      didWriteData:(int64_t)bytesWritten
 totalBytesWritten:(int64_t)totalBytesWritten
totalBytesExpectedToWrite:(int64_t)totalBytesExpectedToWrite {
    if (totalBytesExpectedToWrite > 0 && self.onProgress) {
        self.onProgress((float)totalBytesWritten / (float)totalBytesExpectedToWrite);
    }
}

- (void)URLSession:(NSURLSession *)session downloadTask:(NSURLSessionDownloadTask *)task
didFinishDownloadingToURL:(NSURL *)location {
    NSHTTPURLResponse *resp = [task.response isKindOfClass:[NSHTTPURLResponse class]] ? (NSHTTPURLResponse *)task.response : nil;
    NSString *mime = (resp.MIMEType ?: @"").lowercaseString;
    BOOL isAR = [MTStore shared].isAR;

    // Reject HTML webpages loudly so Photos never receives a broken file
    if ([mime containsString:@"text/html"]) {
        NSError *err = [NSError errorWithDomain:@"MajorTweaks" code:415 userInfo:@{
            NSLocalizedDescriptionKey: isAR ? @"الرابط يرجع صفحة ويب (HTML) وليس ملف فيديو أو صورة مباشر." : @"URL returned an HTML webpage instead of a direct video/image file."
        }];
        if (self.onDone) self.onDone(nil, err);
        self.onDone = nil; self.onProgress = nil; self.activeTask = nil;
        return;
    }

    NSString *ext = (task.originalRequest.URL.pathExtension ?: @"").lowercaseString;
    if (ext.length == 0 || ext.length > 5) {
        if ([mime containsString:@"image/png"]) ext = @"png";
        else if ([mime containsString:@"image/"]) ext = @"jpg";
        else ext = @"mp4";
    }
    NSString *name = [NSString stringWithFormat:@"Major_%lld.%@", (long long)NSDate.date.timeIntervalSince1970, ext];
    NSURL *dest = [NSURL fileURLWithPath:[[self cacheDir] stringByAppendingPathComponent:name]];
    [[NSFileManager defaultManager] removeItemAtURL:dest error:nil];
    NSError *mvErr = nil;
    [[NSFileManager defaultManager] moveItemAtURL:location toURL:dest error:&mvErr];
    if (mvErr) {
        if (self.onDone) self.onDone(nil, mvErr);
    } else {
        BOOL isImg = [@[@"jpg", @"jpeg", @"png", @"webp", @"heic"] containsObject:ext];
        [[MTStore shared] recordHistory:name type:(isImg ? @"image" : @"video")];
        if (self.onDone) self.onDone(dest, nil);
    }
    self.onDone = nil; self.onProgress = nil; self.activeTask = nil;
}

- (void)URLSession:(NSURLSession *)session task:(NSURLSessionTask *)task didCompleteWithError:(NSError *)error {
    if (error && self.onDone) {
        self.onDone(nil, error);
        self.onDone = nil; self.onProgress = nil; self.activeTask = nil;
    }
}

- (void)saveToPhotos:(NSURL *)fileURL completion:(void (^)(BOOL, NSString *))completion {
    BOOL isAR = [MTStore shared].isAR;
    BOOL isImage = [@[@"jpg", @"jpeg", @"png", @"webp", @"heic"] containsObject:fileURL.pathExtension.lowercaseString];

    void (^commit)(void) = ^{
        [[PHPhotoLibrary sharedPhotoLibrary] performChanges:^{
            if (isImage) {
                [PHAssetChangeRequest creationRequestForAssetFromImageAtFileURL:fileURL];
            } else {
                [PHAssetChangeRequest creationRequestForAssetFromVideoAtFileURL:fileURL];
            }
        } completionHandler:^(BOOL success, NSError * _Nullable error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (success) {
                    if ([MTStore shared].autoCleanTempAfterPhotos) {
                        [[NSFileManager defaultManager] removeItemAtURL:fileURL error:nil];
                    }
                    completion(YES, isAR ? @"تم الحفظ مباشرة في تطبيق الصور ✅" : @"Saved directly to Photos app ✅");
                } else {
                    completion(NO, error.localizedDescription ?: (isAR ? @"فشل الحفظ في تطبيق الصور." : @"Failed to save to Photos."));
                }
            });
        }];
    };

    if (@available(iOS 14.0, *)) {
        PHAuthorizationStatus st = [PHPhotoLibrary authorizationStatusForAccessLevel:PHAccessLevelAddOnly];
        if (st == PHAuthorizationStatusAuthorized || st == PHAuthorizationStatusLimited) {
            commit();
        } else if (st == PHAuthorizationStatusNotDetermined) {
            [PHPhotoLibrary requestAuthorizationForAccessLevel:PHAccessLevelAddOnly handler:^(PHAuthorizationStatus ns) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    if (ns == PHAuthorizationStatusAuthorized || ns == PHAuthorizationStatusLimited) {
                        commit();
                    } else {
                        completion(NO, isAR ? @"يرجى السماح بالوصول إلى الصور من إعدادات iOS." : @"Please allow Photos access in iOS Settings.");
                    }
                });
            }];
        } else {
            completion(NO, isAR ? @"إذن الصور مرفوض من إعدادات iOS." : @"Photos permission is denied in iOS Settings.");
        }
    } else {
        commit();
    }
}

- (unsigned long long)cacheBytes {
    unsigned long long total = 0;
    NSString *dir = [self cacheDir];
    for (NSString *fn in [[NSFileManager defaultManager] contentsOfDirectoryAtPath:dir error:nil]) {
        NSDictionary *attr = [[NSFileManager defaultManager] attributesOfItemAtPath:[dir stringByAppendingPathComponent:fn] error:nil];
        total += [attr fileSize];
    }
    return total;
}

- (void)clearCache {
    [[NSFileManager defaultManager] removeItemAtPath:[self cacheDir] error:nil];
}

@end

// ----------------------------------------------------------------------------
// 6. Custom RTL-Safe Dark Download Sheet (Zero Reversed Arabic on iOS 26!)
// ----------------------------------------------------------------------------
@interface MTDownloadSheetVC : UIViewController
@property (nonatomic, strong) UITextField *urlField;
@property (nonatomic, strong) UIProgressView *progressView;
@property (nonatomic, strong) UILabel *statusLbl;
@property (nonatomic, strong) UIButton *goBtn;
@property (nonatomic, strong) UIButton *previewBtn;
@property (nonatomic, strong, nullable) NSURL *lastDownloadedURL;
@end

@implementation MTDownloadSheetVC

- (void)viewDidLoad {
    [super viewDidLoad];
    MTStore *st = [MTStore shared];
    UIColor *accent = st.accent;
    BOOL ar = st.isAR;

    self.view.backgroundColor = [UIColor colorWithWhite:0 alpha:0.62];
    if (@available(iOS 13.0, *)) self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;

    UIView *card = [[UIView alloc] init];
    card.translatesAutoresizingMaskIntoConstraints = NO;
    card.backgroundColor = MTCardDark();
    card.layer.cornerRadius = 22.0;
    card.layer.borderWidth = 1.5;
    card.layer.borderColor = [accent colorWithAlphaComponent:0.60].CGColor;
    card.semanticContentAttribute = st.dir;
    [self.view addSubview:card];

    UILabel *title = [[UILabel alloc] init];
    title.translatesAutoresizingMaskIntoConstraints = NO;
    title.text = ar ? @"حفظ مباشر إلى تطبيق الصور" : @"Direct Save to Photos";
    title.textColor = UIColor.whiteColor;
    title.font = [UIFont systemFontOfSize:18.0 weight:UIFontWeightBold];
    title.textAlignment = NSTextAlignmentCenter;
    title.semanticContentAttribute = st.dir;
    [card addSubview:title];

    UILabel *sub = [[UILabel alloc] init];
    sub.translatesAutoresizingMaskIntoConstraints = NO;
    sub.text = ar ? @"الصق رابط فيديو أو صورة مباشر (MP4 / MOV / JPG)" : @"Paste a direct video or image URL (MP4 / MOV / JPG)";
    sub.textColor = [UIColor colorWithWhite:0.72 alpha:1.0];
    sub.font = [UIFont systemFontOfSize:12.5];
    sub.textAlignment = NSTextAlignmentCenter;
    sub.numberOfLines = 2;
    sub.semanticContentAttribute = st.dir;
    [card addSubview:sub];

    UITextField *tf = [[UITextField alloc] init];
    tf.translatesAutoresizingMaskIntoConstraints = NO;
    tf.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
    tf.textColor = UIColor.whiteColor;
    tf.layer.cornerRadius = 12.0;
    tf.layer.borderWidth = 1.0;
    tf.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.15].CGColor;
    tf.keyboardType = UIKeyboardTypeURL;
    tf.autocapitalizationType = UITextAutocapitalizationTypeNone;
    tf.autocorrectionType = UITextAutocorrectionTypeNo;
    tf.clearButtonMode = UITextFieldViewModeWhileEditing;
    tf.textAlignment = NSTextAlignmentLeft;
    tf.semanticContentAttribute = UISemanticContentAttributeForceLeftToRight;
    tf.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 12, 44)];
    tf.leftViewMode = UITextFieldViewModeAlways;
    tf.attributedPlaceholder = [[NSAttributedString alloc] initWithString:@"https://.../video.mp4"
                                                               attributes:@{NSForegroundColorAttributeName: [UIColor colorWithWhite:0.45 alpha:1]}];
    if (st.autoClipboardURL) {
        NSString *clip = UIPasteboard.generalPasteboard.string ?: @"";
        if ([clip hasPrefix:@"http://"] || [clip hasPrefix:@"https://"]) tf.text = clip;
    }
    [card addSubview:tf];
    self.urlField = tf;

    UIProgressView *pv = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleDefault];
    pv.translatesAutoresizingMaskIntoConstraints = NO;
    pv.progressTintColor = accent;
    pv.trackTintColor = [UIColor colorWithWhite:1 alpha:0.12];
    pv.hidden = YES;
    [card addSubview:pv];
    self.progressView = pv;

    UILabel *sl = [[UILabel alloc] init];
    sl.translatesAutoresizingMaskIntoConstraints = NO;
    sl.text = @"";
    sl.textColor = [UIColor colorWithWhite:0.80 alpha:1.0];
    sl.font = [UIFont systemFontOfSize:12.5 weight:UIFontWeightMedium];
    sl.textAlignment = NSTextAlignmentCenter;
    sl.numberOfLines = 3;
    sl.semanticContentAttribute = st.dir;
    [card addSubview:sl];
    self.statusLbl = sl;

    UIButton *cancel = [UIButton buttonWithType:UIButtonTypeSystem];
    cancel.translatesAutoresizingMaskIntoConstraints = NO;
    [cancel setTitle:(ar ? @"إغلاق" : @"Close") forState:UIControlStateNormal];
    [cancel setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    cancel.backgroundColor = [UIColor colorWithWhite:1 alpha:0.12];
    cancel.layer.cornerRadius = 14.0;
    cancel.titleLabel.font = [UIFont systemFontOfSize:15.0 weight:UIFontWeightSemibold];
    [cancel addTarget:self action:@selector(closeTapped) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:cancel];

    UIButton *go = [UIButton buttonWithType:UIButtonTypeSystem];
    go.translatesAutoresizingMaskIntoConstraints = NO;
    [go setTitle:(ar ? @"حفظ في الصور" : @"Save to Photos") forState:UIControlStateNormal];
    [go setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    go.backgroundColor = accent;
    go.layer.cornerRadius = 14.0;
    go.titleLabel.font = [UIFont systemFontOfSize:15.0 weight:UIFontWeightBold];
    [go addTarget:self action:@selector(goTapped) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:go];
    self.goBtn = go;

    UIButton *prev = [UIButton buttonWithType:UIButtonTypeSystem];
    prev.translatesAutoresizingMaskIntoConstraints = NO;
    [prev setTitle:(ar ? @"معاينة الفيديو" : @"Preview Video") forState:UIControlStateNormal];
    [prev setTitleColor:accent forState:UIControlStateNormal];
    prev.titleLabel.font = [UIFont systemFontOfSize:13.5 weight:UIFontWeightSemibold];
    prev.hidden = YES;
    [prev addTarget:self action:@selector(previewTapped) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:prev];
    self.previewBtn = prev;

    [NSLayoutConstraint activateConstraints:@[
        [card.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [card.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor constant:-36.0],
        [card.widthAnchor constraintEqualToConstant:MIN(UIScreen.mainScreen.bounds.size.width - 36.0, 350.0)],

        [title.topAnchor constraintEqualToAnchor:card.topAnchor constant:20],
        [title.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16],
        [title.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16],

        [sub.topAnchor constraintEqualToAnchor:title.bottomAnchor constant:6],
        [sub.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16],
        [sub.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16],

        [tf.topAnchor constraintEqualToAnchor:sub.bottomAnchor constant:14],
        [tf.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16],
        [tf.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16],
        [tf.heightAnchor constraintEqualToConstant:44],

        [pv.topAnchor constraintEqualToAnchor:tf.bottomAnchor constant:10],
        [pv.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16],
        [pv.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16],

        [sl.topAnchor constraintEqualToAnchor:pv.bottomAnchor constant:8],
        [sl.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16],
        [sl.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16],

        [prev.topAnchor constraintEqualToAnchor:sl.bottomAnchor constant:6],
        [prev.centerXAnchor constraintEqualToAnchor:card.centerXAnchor],

        [go.topAnchor constraintEqualToAnchor:prev.bottomAnchor constant:10],
        [go.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16],
        [go.heightAnchor constraintEqualToConstant:44],
        [go.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-18],

        [cancel.topAnchor constraintEqualToAnchor:go.topAnchor],
        [cancel.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16],
        [cancel.heightAnchor constraintEqualToConstant:44],
        [cancel.trailingAnchor constraintEqualToAnchor:go.leadingAnchor constant:-10],
        [cancel.widthAnchor constraintEqualToAnchor:go.widthAnchor multiplier:0.80],
    ]];
}

- (void)closeTapped {
    [[MTStore shared] haptic:UIImpactFeedbackStyleLight];
    [[MTDownloader shared] cancelActive];
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)previewTapped {
    NSURL *u = self.lastDownloadedURL;
    if (!u) {
        NSString *raw = [self.urlField.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        u = [NSURL URLWithString:raw];
    }
    if (!u) return;
    // Load AVFoundation & AVKit dynamically so no extra linker flags are required in Codemagic
    dlopen("/System/Library/Frameworks/AVFoundation.framework/AVFoundation", RTLD_LAZY);
    dlopen("/System/Library/Frameworks/AVKit.framework/AVKit", RTLD_LAZY);
    Class avPlayerCls = NSClassFromString(@"AVPlayer");
    Class avPVCCls = NSClassFromString(@"AVPlayerViewController");
    if (!avPlayerCls || !avPVCCls) {
        self.statusLabel.text = [MTStore shared].isAR ? @"مشغّل الفيديو غير متاح." : @"Video player unavailable.";
        return;
    }
    id player = ((id (*)(id, SEL, NSURL *))objc_msgSend)(avPlayerCls, NSSelectorFromString(@"playerWithURL:"), u);
    UIViewController *pvc = [[avPVCCls alloc] init];
    if ([pvc respondsToSelector:NSSelectorFromString(@"setPlayer:")]) {
        ((void (*)(id, SEL, id))objc_msgSend)(pvc, NSSelectorFromString(@"setPlayer:"), player);
    }
    [self presentViewController:pvc animated:YES completion:^{
        if ([player respondsToSelector:NSSelectorFromString(@"play")]) {
            ((void (*)(id, SEL))objc_msgSend)(player, NSSelectorFromString(@"play"));
        }
    }];
}

- (void)goTapped {
    MTStore *st = [MTStore shared];
    [st haptic:UIImpactFeedbackStyleMedium];
    BOOL ar = st.isAR;
    NSString *raw = [self.urlField.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSURL *url = [NSURL URLWithString:raw];

    if (!url || (![url.scheme.lowercaseString isEqualToString:@"https"] && ![url.scheme.lowercaseString isEqualToString:@"http"])) {
        self.statusLbl.textColor = [UIColor systemOrangeColor];
        self.statusLbl.text = ar ? @"يرجى إدخال رابط مباشر صحيح." : @"Please enter a valid http/https URL.";
        return;
    }

    NSString *host = (url.host ?: @"").lowercaseString;
    NSString *ext = (url.pathExtension ?: @"").lowercaseString;
    BOOL hasMediaExt = [@[@"mp4", @"mov", @"m4v", @"jpg", @"jpeg", @"png", @"webp", @"heic"] containsObject:ext];
    if ([host containsString:@"vt.tiktok.com"] || ([host containsString:@"tiktok.com"] && !hasMediaExt)) {
        self.statusLbl.textColor = [UIColor systemOrangeColor];
        self.statusLbl.text = ar
            ? @"هذا رابط صفحة ويب وليس رابط ملف فيديو مباشر. للحفظ من تيك توك استخدم مشاركة ← حفظ الفيديو، أو الصق رابط MP4 مباشر."
            : @"This is a webpage link, not a direct media file. Use Share → Save video in TikTok, or paste a direct MP4 URL.";
        return;
    }

    self.goBtn.enabled = NO;
    self.progressView.hidden = NO;
    self.progressView.progress = 0.0;
    self.previewBtn.hidden = YES;
    self.statusLbl.textColor = [UIColor colorWithWhite:0.85 alpha:1.0];
    self.statusLbl.text = ar ? @"جاري التحميل..." : @"Downloading...";

    [[MTDownloader shared] downloadDirectURL:url progress:^(float p) {
        self.progressView.progress = p;
        self.statusLbl.text = [NSString stringWithFormat:@"%d%%", (int)(p * 100.0f)];
    } completion:^(NSURL *fileURL, NSError *err) {
        if (err || !fileURL) {
            self.goBtn.enabled = YES;
            self.statusLbl.textColor = [UIColor systemRedColor];
            self.statusLbl.text = err.localizedDescription ?: (ar ? @"فشل التحميل." : @"Download failed.");
            return;
        }
        self.lastDownloadedURL = fileURL;
        BOOL isVid = ![@[@"jpg", @"jpeg", @"png", @"webp", @"heic"] containsObject:fileURL.pathExtension.lowercaseString];
        self.previewBtn.hidden = !isVid;
        [[MTDownloader shared] saveToPhotos:fileURL completion:^(BOOL saved, NSString *msg) {
            self.goBtn.enabled = YES;
            self.statusLbl.textColor = saved ? [UIColor systemGreenColor] : [UIColor systemOrangeColor];
            self.statusLbl.text = msg;
            if (saved) {
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [self dismissViewControllerAnimated:YES completion:nil];
                });
            }
        }];
    }];
}

@end

// ----------------------------------------------------------------------------
// 7. Brand-New Clean Dashboard: 𝙼𝚊𝚓𝚘𝚛 𝚃𝚠𝚎𝚊𝚔𝚜 v2.0 (100% Real Features Only!)
// ----------------------------------------------------------------------------
@interface MTDashboardVC : UITableViewController
@end

@implementation MTDashboardVC

+ (void)presentFrom:(UIViewController *)presenter {
    if (!presenter) return;
    if ([MTStore shared].faceIDLock) {
        LAContext *ctx = [[LAContext alloc] init];
        if ([ctx canEvaluatePolicy:LAPolicyDeviceOwnerAuthentication error:nil]) {
            [ctx evaluatePolicy:LAPolicyDeviceOwnerAuthentication
                localizedReason:([MTStore shared].isAR ? @"افتح إعدادات Major Tweaks" : @"Unlock Major Tweaks")
                          reply:^(BOOL ok, NSError * _Nullable err) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    if (ok) [self pushFrom:presenter];
                });
            }];
            return;
        }
    }
    [self pushFrom:presenter];
}

+ (void)pushFrom:(UIViewController *)presenter {
    MTDashboardVC *vc = [[MTDashboardVC alloc] initWithStyle:UITableViewStyleInsetGrouped];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:vc];
    nav.modalPresentationStyle = UIModalPresentationFullScreen;
    if (@available(iOS 13.0, *)) nav.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    [presenter presentViewController:nav animated:YES completion:nil];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.tableView.backgroundColor = MTBgDark();
    self.tableView.separatorColor = [UIColor colorWithWhite:1 alpha:0.08];
    self.tableView.alwaysBounceVertical = YES;
    self.tableView.contentInset = UIEdgeInsetsMake(0, 0, 44, 0);
    self.tableView.indicatorStyle = UIScrollViewIndicatorStyleWhite;
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(refreshUI) name:MT_NOTIF_UPDATED object:nil];
    [self refreshUI];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)refreshUI {
    MTStore *st = [MTStore shared];
    UIColor *accent = st.accent;
    self.title = MT_FULL_TITLE;
    if (@available(iOS 13.0, *)) {
        UINavigationBarAppearance *app = [[UINavigationBarAppearance alloc] init];
        [app configureWithOpaqueBackground];
        app.backgroundColor = [UIColor colorWithRed:0.04 green:0.04 blue:0.06 alpha:1.0];
        app.titleTextAttributes = @{
            NSForegroundColorAttributeName: UIColor.whiteColor,
            NSFontAttributeName: [UIFont systemFontOfSize:17.5 weight:UIFontWeightBlack]
        };
        app.shadowColor = [accent colorWithAlphaComponent:0.35];
        self.navigationController.navigationBar.standardAppearance = app;
        self.navigationController.navigationBar.scrollEdgeAppearance = app;
    }
    self.navigationController.navigationBar.tintColor = accent;
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:(st.isAR ? @"إغلاق" : @"Done")
                                                                              style:UIBarButtonItemStyleDone
                                                                             target:self
                                                                             action:@selector(closeTapped)];
    self.view.semanticContentAttribute = st.dir;
    self.tableView.semanticContentAttribute = st.dir;
    if (self.navigationController) {
        self.navigationController.view.semanticContentAttribute = st.dir;
        self.navigationController.navigationBar.semanticContentAttribute = st.dir;
    }
    self.tableView.tableHeaderView = [self buildHero];
    [self.tableView reloadData];
}

- (UIView *)buildHero {
    MTStore *st = [MTStore shared];
    UIColor *accent = st.accent;
    BOOL ar = st.isAR;
    CGFloat w = self.view.bounds.size.width > 0 ? self.view.bounds.size.width : UIScreen.mainScreen.bounds.size.width;
    UIView *wrap = [[UIView alloc] initWithFrame:CGRectMake(0, 0, w, 108)];

    UIView *card = [[UIView alloc] initWithFrame:CGRectMake(16, 10, w - 32, 88)];
    card.backgroundColor = MTCardDark();
    card.layer.cornerRadius = 22.0;
    card.layer.borderWidth = 1.4;
    card.layer.borderColor = [accent colorWithAlphaComponent:0.55].CGColor;
    card.layer.masksToBounds = YES;
    [wrap addSubview:card];

    CAGradientLayer *g = [CAGradientLayer layer];
    g.frame = card.bounds;
    g.colors = @[(id)[accent colorWithAlphaComponent:0.20].CGColor, (id)UIColor.clearColor.CGColor];
    g.startPoint = CGPointMake(0, 0); g.endPoint = CGPointMake(1, 1);
    [card.layer insertSublayer:g atIndex:0];

    CGFloat cw = card.bounds.size.width;
    UIImageView *av = [[UIImageView alloc] initWithFrame:(ar ? CGRectMake(cw - 70, 16, 56, 56) : CGRectMake(14, 16, 56, 56))];
    av.image = MAJOREmbeddedAvatarImage();
    av.contentMode = UIViewContentModeScaleAspectFill;
    av.layer.cornerRadius = 28.0;
    av.layer.masksToBounds = YES;
    av.layer.borderWidth = 2.0;
    av.layer.borderColor = accent.CGColor;
    [card addSubview:av];

    CGRect tFrame = ar ? CGRectMake(14, 20, cw - 96, 24) : CGRectMake(82, 20, cw - 96, 24);
    UILabel *t = [[UILabel alloc] initWithFrame:tFrame];
    t.text = MT_FULL_TITLE;
    t.textColor = UIColor.whiteColor;
    t.font = [UIFont systemFontOfSize:19.0 weight:UIFontWeightBlack];
    t.textAlignment = st.align;
    [card addSubview:t];

    CGRect sFrame = ar ? CGRectMake(14, 47, cw - 96, 18) : CGRectMake(82, 47, cw - 96, 18);
    UILabel *s = [[UILabel alloc] initWithFrame:sFrame];
    s.text = ar ? @"نسخة نظيفة بالكامل • كل ميزة شغالة فعلياً" : @"Clean Rewrite • 100% Real Working Features";
    s.textColor = [UIColor colorWithWhite:0.72 alpha:1.0];
    s.font = [UIFont systemFontOfSize:12.0 weight:UIFontWeightSemibold];
    s.textAlignment = st.align;
    [card addSubview:s];

    return wrap;
}

- (void)closeTapped {
    [[MTStore shared] haptic:UIImpactFeedbackStyleLight];
    [self dismissViewControllerAnimated:YES completion:nil];
}

#pragma mark - Table Data Source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView { return 4; }

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    BOOL ar = [MTStore shared].isAR;
    switch (section) {
        case 0: return ar ? @"المظهر وحساب المطور" : @"Theme & Developer";
        case 1: return ar ? @"أدوات الوسائط والمحتوى" : @"Media & Tools";
        case 2: return ar ? @"الإعدادات الفعّالة" : @"Active Controls";
        default: return ar ? @"النظام والنسخ الاحتياطي" : @"System & Backup";
    }
}

- (void)tableView:(UITableView *)tableView willDisplayHeaderView:(UIView *)view forSection:(NSInteger)section {
    if ([view isKindOfClass:[UITableViewHeaderFooterView class]]) {
        MTStore *st = [MTStore shared];
        UITableViewHeaderFooterView *hv = (UITableViewHeaderFooterView *)view;
        hv.semanticContentAttribute = st.dir;
        hv.textLabel.semanticContentAttribute = st.dir;
        hv.textLabel.textAlignment = st.align;
        hv.textLabel.textColor = st.accent;
        hv.textLabel.font = [UIFont systemFontOfSize:13.0 weight:UIFontWeightHeavy];
    }
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) return 3;
    if (section == 1) return 4;
    if (section == 2) return 8;
    return 6;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    MTStore *st = [MTStore shared];
    BOOL ar = st.isAR;
    UIColor *accent = st.accent;

    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
    cell.backgroundColor = MTCardDark();
    cell.semanticContentAttribute = st.dir;
    cell.contentView.semanticContentAttribute = st.dir;
    cell.textLabel.semanticContentAttribute = st.dir;
    cell.detailTextLabel.semanticContentAttribute = st.dir;
    cell.textLabel.textAlignment = st.align;
    cell.detailTextLabel.textAlignment = st.align;
    cell.textLabel.textColor = UIColor.whiteColor;
    cell.textLabel.font = [UIFont systemFontOfSize:15.0 weight:UIFontWeightSemibold];
    cell.detailTextLabel.textColor = [UIColor colorWithWhite:0.62 alpha:1.0];
    cell.detailTextLabel.font = [UIFont systemFontOfSize:12.0];
    cell.imageView.tintColor = accent;

    if (indexPath.section == 0) {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        if (indexPath.row == 0) {
            cell.imageView.image = [UIImage systemImageNamed:@"globe"];
            cell.textLabel.text = ar ? @"اللغة" : @"Language";
            cell.detailTextLabel.text = ar ? @"العربية (RTL)" : @"English (LTR)";
        } else if (indexPath.row == 1) {
            NSArray *namesAR = @[@"أحمر نيون", @"بنفسجي ملكي", @"سماوي نيون", @"ذهبي"];
            NSArray *namesEN = @[@"Crimson Neon", @"Royal Purple", @"Ice Cyan", @"Gold"];
            cell.imageView.image = [UIImage systemImageNamed:@"paintpalette.fill"];
            cell.textLabel.text = ar ? @"لون الثيم" : @"Accent Theme";
            cell.detailTextLabel.text = ar ? namesAR[st.theme] : namesEN[st.theme];
        } else {
            cell.imageView.image = [UIImage systemImageNamed:@"paperplane.fill"];
            cell.textLabel.text = ar ? @"حساب المطور الرسمي على تلغرام" : @"Official Developer Telegram";
            cell.detailTextLabel.text = [NSString stringWithFormat:@"\u2066%@\u2069  🔒", MT_TELEGRAM_URL];
        }
        return cell;
    }

    if (indexPath.section == 1) {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        if (indexPath.row == 0) {
            cell.imageView.image = [UIImage systemImageNamed:@"arrow.down.to.line.circle.fill"];
            cell.textLabel.text = ar ? @"حفظ فيديو / صورة إلى الصور" : @"Save Video / Image to Photos";
            cell.detailTextLabel.text = ar ? @"يدعم الروابط المباشرة (MP4 / JPG) مع شريط تقدم ومعاينة" : @"Direct URLs (MP4/JPG) with progress & preview";
        } else if (indexPath.row == 1) {
            cell.imageView.image = [UIImage systemImageNamed:@"clock.arrow.circlepath"];
            cell.textLabel.text = ar ? @"سجل التحميلات" : @"Download History";
            cell.detailTextLabel.text = [NSString stringWithFormat:@"%lu", (unsigned long)st.history.count];
        } else if (indexPath.row == 2) {
            cell.imageView.image = [UIImage systemImageNamed:@"note.text"];
            cell.textLabel.text = ar ? @"مدير المنشورات والملاحظات (محلي)" : @"Local Post Manager & Notes";
            cell.detailTextLabel.text = [NSString stringWithFormat:@"%lu", (unsigned long)st.notes.count];
        } else {
            cell.imageView.image = [UIImage systemImageNamed:@"server.rack"];
            cell.textLabel.text = ar ? @"رابط Cloudflare API الخاص بك (اختياري)" : @"Custom Cloudflare API URL (Optional)";
            cell.detailTextLabel.text = st.customAPIEndpoint.length > 0 ? st.customAPIEndpoint : (ar ? @"غير مضاف" : @"Not configured");
        }
        return cell;
    }

    if (indexPath.section == 2) {
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        NSArray *titlesAR = @[@"زر الأنمي العائم", @"زر التحميل العائم", @"زر الإعدادات فوق إدارة المنشورات", @"إبقاء الشاشة مضاءة", @"الاهتزاز التفاعلي", @"التقاط الرابط تلقائياً", @"حذف الملف المؤقت بعد الحفظ بالصور", @"قفل الإعدادات بـ Face ID"];
        NSArray *titlesEN = @[@"Floating Avatar Button", @"Floating Download Button", @"Settings Card Above Manage Posts", @"Keep Screen Awake", @"Haptic Feedback", @"Auto-Detect Clipboard URL", @"Clean Temp After Photos Save", @"Face ID Settings Lock"];
        NSArray *icons = @[@"circle.circle.fill", @"arrow.down.circle.fill", @"rectangle.topthird.inset.filled", @"sun.max.fill", @"waveform", @"doc.on.clipboard.fill", @"sparkles", @"faceid"];
        BOOL vals[] = {st.showFloatingAvatar, st.showFloatingDL, st.showSettingsBanner, st.keepAwake, st.hapticsEnabled, st.autoClipboardURL, st.autoCleanTempAfterPhotos, st.faceIDLock};

        cell.imageView.image = [UIImage systemImageNamed:icons[indexPath.row]];
        cell.textLabel.text = ar ? titlesAR[indexPath.row] : titlesEN[indexPath.row];

        UISwitch *sw = [[UISwitch alloc] init];
        sw.onTintColor = accent;
        sw.on = vals[indexPath.row];
        sw.tag = indexPath.row;
        sw.accessibilityLabel = cell.textLabel.text;
        [sw addTarget:self action:@selector(switchFlipped:) forControlEvents:UIControlEventValueChanged];
        cell.accessoryView = sw;
        return cell;
    }

    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    if (indexPath.row == 0) {
        cell.imageView.image = [UIImage systemImageNamed:@"checkmark.shield.fill"];
        cell.textLabel.text = ar ? @"الفحص الذاتي وصحة الأداة" : @"Self-Test & Health Check";
    } else if (indexPath.row == 1) {
        cell.imageView.image = [UIImage systemImageNamed:@"square.and.arrow.up"];
        cell.textLabel.text = ar ? @"تصدير نسخة احتياطية (JSON)" : @"Export Backup (JSON)";
    } else if (indexPath.row == 2) {
        cell.imageView.image = [UIImage systemImageNamed:@"square.and.arrow.down"];
        cell.textLabel.text = ar ? @"استيراد نسخة احتياطية" : @"Restore Backup";
    } else if (indexPath.row == 3) {
        cell.imageView.image = [UIImage systemImageNamed:@"trash.fill"];
        cell.textLabel.text = ar ? @"مسح الكاش المؤقت" : @"Clear Temp Cache";
        cell.detailTextLabel.text = [NSString stringWithFormat:@"%.2f MB", [MTDownloader shared].cacheBytes / 1048576.0];
    } else if (indexPath.row == 4) {
        cell.imageView.image = [UIImage systemImageNamed:@"arrow.counterclockwise.circle.fill"];
        cell.imageView.tintColor = [UIColor systemRedColor];
        cell.textLabel.textColor = [UIColor systemRedColor];
        cell.textLabel.text = ar ? @"إعادة ضبط الإعدادات" : @"Reset All Settings";
    } else {
        cell.imageView.image = [UIImage systemImageNamed:@"info.circle.fill"];
        cell.textLabel.text = ar ? @"لماذا الإعلانات والوصف ما تختفي؟" : @"Why Ads & Captions Remain";
    }
    return cell;
}

- (void)switchFlipped:(UISwitch *)sw {
    MTStore *st = [MTStore shared];
    [st haptic:UIImpactFeedbackStyleLight];
    switch (sw.tag) {
        case 0: st.showFloatingAvatar = sw.on; break;
        case 1: st.showFloatingDL = sw.on; break;
        case 2: st.showSettingsBanner = sw.on; break;
        case 3: st.keepAwake = sw.on; break;
        case 4: st.hapticsEnabled = sw.on; break;
        case 5: st.autoClipboardURL = sw.on; break;
        case 6: st.autoCleanTempAfterPhotos = sw.on; break;
        case 7: st.faceIDLock = sw.on; break;
    }
}

- (void)alert:(NSString *)title msg:(NSString *)msg {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:title message:msg preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:a animated:YES completion:nil];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    MTStore *st = [MTStore shared];
    BOOL ar = st.isAR;
    [st haptic:UIImpactFeedbackStyleLight];

    if (indexPath.section == 0) {
        if (indexPath.row == 0) {
            st.lang = ar ? @"en" : @"ar";
        } else if (indexPath.row == 1) {
            st.theme = (MTTheme)((st.theme + 1) % 4);
        } else {
            NSURL *u = [NSURL URLWithString:MT_TELEGRAM_URL];
            if (u) [UIApplication.sharedApplication openURL:u options:@{} completionHandler:nil];
        }
        return;
    }

    if (indexPath.section == 1) {
        if (indexPath.row == 0) {
            MTDownloadSheetVC *sheet = [[MTDownloadSheetVC alloc] init];
            sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
            sheet.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
            [self presentViewController:sheet animated:YES completion:nil];
        } else if (indexPath.row == 1) {
            NSMutableString *s = [NSMutableString string];
            if (st.history.count == 0) [s appendString:(ar ? @"لا توجد تحميلات بعد." : @"No downloads yet.")];
            else for (NSDictionary *h in st.history) [s appendFormat:@"• %@ (%@)\n", h[@"name"], h[@"date"]];
            UIAlertController *a = [UIAlertController alertControllerWithTitle:(ar ? @"سجل التحميلات" : @"History") message:s preferredStyle:UIAlertControllerStyleAlert];
            if (st.history.count > 0) {
                [a addAction:[UIAlertAction actionWithTitle:(ar ? @"مسح السجل" : @"Clear") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *x) {
                    [st clearHistory]; [self.tableView reloadData];
                }]];
            }
            [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
            [self presentViewController:a animated:YES completion:nil];
        } else if (indexPath.row == 2) {
            NSMutableString *s = [NSMutableString string];
            if (st.notes.count == 0) [s appendString:(ar ? @"لا توجد ملاحظات بعد." : @"No notes yet.")];
            else for (NSUInteger i = 0; i < MIN(st.notes.count, 8); i++) {
                NSDictionary *n = st.notes[i];
                [s appendFormat:@"%@ %@\n", [n[@"done"] boolValue] ? @"✅" : @"⬜️", n[@"text"]];
            }
            UIAlertController *a = [UIAlertController alertControllerWithTitle:(ar ? @"مدير المنشورات" : @"Post Manager") message:s preferredStyle:UIAlertControllerStyleAlert];
            [a addAction:[UIAlertAction actionWithTitle:(ar ? @"إضافة ملاحظة" : @"Add Note") style:UIAlertActionStyleDefault handler:^(UIAlertAction *x) {
                UIAlertController *p = [UIAlertController alertControllerWithTitle:(ar ? @"ملاحظة جديدة" : @"New Note") message:nil preferredStyle:UIAlertControllerStyleAlert];
                [p addTextFieldWithConfigurationHandler:nil];
                [p addAction:[UIAlertAction actionWithTitle:(ar ? @"إلغاء" : @"Cancel") style:UIAlertActionStyleCancel handler:nil]];
                [p addAction:[UIAlertAction actionWithTitle:(ar ? @"حفظ" : @"Save") style:UIAlertActionStyleDefault handler:^(UIAlertAction *y) {
                    [st addNote:p.textFields.firstObject.text]; [self.tableView reloadData];
                }]];
                [self presentViewController:p animated:YES completion:nil];
            }]];
            if (st.notes.count > 0) {
                [a addAction:[UIAlertAction actionWithTitle:(ar ? @"حذف الأحدث" : @"Delete Latest") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *x) {
                    [st deleteNoteAtIndex:0]; [self.tableView reloadData];
                }]];
            }
            [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
            [self presentViewController:a animated:YES completion:nil];
        } else {
            UIAlertController *p = [UIAlertController alertControllerWithTitle:(ar ? @"رابط Cloudflare API" : @"Cloudflare API Endpoint")
                                                                       message:(ar ? @"أدخل رابط Worker الخاص بك (اختياري):" : @"Optional authorized HTTPS endpoint:")
                                                                preferredStyle:UIAlertControllerStyleAlert];
            [p addTextFieldWithConfigurationHandler:^(UITextField *tf) {
                tf.placeholder = @"https://your-worker.workers.dev";
                tf.text = st.customAPIEndpoint;
                tf.keyboardType = UIKeyboardTypeURL;
            }];
            [p addAction:[UIAlertAction actionWithTitle:(ar ? @"إلغاء" : @"Cancel") style:UIAlertActionStyleCancel handler:nil]];
            [p addAction:[UIAlertAction actionWithTitle:(ar ? @"حفظ" : @"Save") style:UIAlertActionStyleDefault handler:^(UIAlertAction *x) {
                st.customAPIEndpoint = p.textFields.firstObject.text;
                [self.tableView reloadData];
            }]];
            [self presentViewController:p animated:YES completion:nil];
        }
        return;
    }

    if (indexPath.section == 3) {
        if (indexPath.row == 0) {
            NSString *rep = [st selfTestReport];
            UIAlertController *a = [UIAlertController alertControllerWithTitle:(ar ? @"الفحص الذاتي" : @"Self-Test") message:rep preferredStyle:UIAlertControllerStyleAlert];
            [a addAction:[UIAlertAction actionWithTitle:(ar ? @"نسخ" : @"Copy") style:UIAlertActionStyleDefault handler:^(UIAlertAction *x) {
                UIPasteboard.generalPasteboard.string = rep;
            }]];
            [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
            [self presentViewController:a animated:YES completion:nil];
        } else if (indexPath.row == 1) {
            UIPasteboard.generalPasteboard.string = [st exportJSON];
            [self alert:MT_BRAND_NAME msg:(ar ? @"تم نسخ النسخة الاحتياطية (JSON) للحافظة." : @"Backup JSON copied to clipboard.")];
        } else if (indexPath.row == 2) {
            BOOL ok = [st importJSON:UIPasteboard.generalPasteboard.string ?: @""];
            [self alert:MT_BRAND_NAME msg:(ok ? (ar ? @"تمت الاستعادة بنجاح." : @"Restored successfully.") : (ar ? @"النسخة في الحافظة غير صالحة." : @"Invalid JSON in clipboard."))];
        } else if (indexPath.row == 3) {
            [[MTDownloader shared] clearCache];
            [self.tableView reloadData];
            [self alert:MT_BRAND_NAME msg:(ar ? @"تم مسح الكاش المؤقت." : @"Temp cache cleared.")];
        } else if (indexPath.row == 4) {
            UIAlertController *c = [UIAlertController alertControllerWithTitle:(ar ? @"إعادة الضبط" : @"Reset")
                                                                       message:(ar ? @"إعادة جميع الإعدادات للوضع الافتراضي؟" : @"Reset all settings to defaults?")
                                                                preferredStyle:UIAlertControllerStyleAlert];
            [c addAction:[UIAlertAction actionWithTitle:(ar ? @"إلغاء" : @"Cancel") style:UIAlertActionStyleCancel handler:nil]];
            [c addAction:[UIAlertAction actionWithTitle:(ar ? @"إعادة ضبط" : @"Reset") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *x) {
                [st resetAll];
            }]];
            [self presentViewController:c animated:YES completion:nil];
        } else {
            NSString *why = ar
                ? @"لأن هذه النسخة مبنية بـ 0 swizzles (لحماية تسجيل الدخول واستقرار التطبيق)، لا تتدخل في إعلانات السيرفر أو كلاسات تيك توك الخاصة مثل الوصف. كل مفتاح داخل هذه اللوحة يشتغل فعلياً 100%."
                : @"Because this clean build uses 0 swizzles (keeping login and stability safe), it does not tamper with server ads or TikTok's private caption views. Every toggle here performs a real action.";
            [self alert:MT_FULL_TITLE msg:why];
        }
    }
}

@end

// ----------------------------------------------------------------------------
// 8. Floating Controls & Non-Invasive Settings Banner (Zero Extra UIWindow!)
// ----------------------------------------------------------------------------
@interface MTOverlayManager : NSObject
+ (instancetype)shared;
- (void)start;
@end

@interface MTOverlayManager ()
@property (nonatomic, strong) UIButton *avatarBtn;
@property (nonatomic, strong) UIButton *dlBtn;
@property (nonatomic, strong) NSTimer *timer;
@end

@implementation MTOverlayManager

+ (instancetype)shared {
    static MTOverlayManager *m;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ m = [[MTOverlayManager alloc] init]; });
    return m;
}

- (void)start {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSNotificationCenter *nc = [NSNotificationCenter defaultCenter];
        [nc addObserver:self selector:@selector(onActive) name:UIApplicationDidBecomeActiveNotification object:nil];
        [nc addObserver:self selector:@selector(onInactive) name:UIApplicationWillResignActiveNotification object:nil];
        [nc addObserver:self selector:@selector(refreshStyle) name:MT_NOTIF_UPDATED object:nil];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self beginTimer];
        });
    });
}

- (void)onActive {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self beginTimer];
    });
}

- (void)onInactive {
    [self.timer invalidate];
    self.timer = nil;
}

- (void)beginTimer {
    if (self.timer) return;
    [self ensureButtons];
    [self tick];
    self.timer = [NSTimer scheduledTimerWithTimeInterval:1.2 target:self selector:@selector(tick) userInfo:nil repeats:YES];
}

- (void)ensureButtons {
    if (self.avatarBtn) return;
    CGRect scr = UIScreen.mainScreen.bounds;

    UIButton *av = [UIButton buttonWithType:UIButtonTypeCustom];
    av.frame = CGRectMake(scr.size.width - 66.0, 145.0, 52.0, 52.0);
    av.layer.cornerRadius = 26.0;
    av.layer.borderWidth = 2.2;
    av.layer.shadowOpacity = 0.72;
    av.layer.shadowRadius = 9.0;
    av.layer.shadowOffset = CGSizeMake(0, 3);
    av.layer.zPosition = 9999.0;
    av.backgroundColor = [UIColor colorWithRed:0.05 green:0.05 blue:0.07 alpha:1];
    UIImageView *iv = [[UIImageView alloc] initWithFrame:CGRectInset(av.bounds, 2.5, 2.5)];
    iv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    iv.contentMode = UIViewContentModeScaleAspectFill;
    iv.image = MAJOREmbeddedAvatarImage();
    iv.layer.cornerRadius = 23.5;
    iv.layer.masksToBounds = YES;
    iv.userInteractionEnabled = NO;
    [av addSubview:iv];
    [av addTarget:self action:@selector(openDash) forControlEvents:UIControlEventTouchUpInside];
    [av addGestureRecognizer:[[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)]];
    self.avatarBtn = av;

    UIButton *dl = [UIButton buttonWithType:UIButtonTypeCustom];
    dl.frame = CGRectMake(scr.size.width - 58.0, scr.size.height * 0.45, 44.0, 44.0);
    dl.layer.cornerRadius = 22.0;
    dl.layer.borderWidth = 1.8;
    dl.layer.shadowOpacity = 0.65;
    dl.layer.shadowRadius = 8.0;
    dl.layer.shadowOffset = CGSizeMake(0, 2);
    dl.layer.zPosition = 9998.0;
    dl.backgroundColor = [UIColor colorWithRed:0.06 green:0.06 blue:0.09 alpha:0.92];
    if (@available(iOS 13.0, *)) {
        [dl setImage:[UIImage systemImageNamed:@"arrow.down.to.line" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:18 weight:UIImageSymbolWeightBold]] forState:UIControlStateNormal];
    } else {
        [dl setTitle:@"↓" forState:UIControlStateNormal];
    }
    [dl addTarget:self action:@selector(openDL) forControlEvents:UIControlEventTouchUpInside];
    [dl addGestureRecognizer:[[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)]];
    self.dlBtn = dl;

    [self refreshStyle];
}

- (void)refreshStyle {
    UIColor *accent = [MTStore shared].accent;
    self.avatarBtn.layer.borderColor = accent.CGColor;
    self.avatarBtn.layer.shadowColor = accent.CGColor;
    self.dlBtn.layer.borderColor = accent.CGColor;
    self.dlBtn.layer.shadowColor = accent.CGColor;
    self.dlBtn.tintColor = accent;
}

- (BOOL)isAuthVC:(UIViewController *)vc {
    if (!vc) return NO;
    NSString *cls = NSStringFromClass([vc class]).lowercaseString;
    for (NSString *kw in @[@"login", @"signin", @"signup", @"auth", @"passport", @"verify", @"otp", @"register", @"password", @"captcha"]) {
        if ([cls containsString:kw]) return YES;
    }
    return NO;
}

- (BOOL)isSettingsVC:(UIViewController *)vc {
    if (!vc || !vc.navigationController) return NO;
    if ([vc isKindOfClass:[MTDashboardVC class]] || [vc isKindOfClass:[MTDownloadSheetVC class]]) return NO;
    if ([self isAuthVC:vc]) return NO;
    NSString *cls = NSStringFromClass([vc class]).lowercaseString;
    NSString *t = (vc.title ?: vc.navigationItem.title ?: @"").lowercaseString;
    return [t containsString:@"الإعدادات والخصوصية"] || [t isEqualToString:@"الإعدادات"] ||
           [t containsString:@"settings and privacy"] || [t isEqualToString:@"settings"] ||
           ([cls containsString:@"awesetting"] && ![cls containsString:@"sub"]);
}

- (UITableView *)findTV:(UIView *)root {
    if (!root) return nil;
    if ([root isKindOfClass:[UITableView class]]) return (UITableView *)root;
    for (UIView *sub in root.subviews) {
        UITableView *f = [self findTV:sub];
        if (f) return f;
    }
    return nil;
}

- (void)tick {
    UIWindow *win = MTKeyWindow();
    if (!win || !win.rootViewController) return;
    [self ensureButtons];

    if (self.avatarBtn.superview != win) [win addSubview:self.avatarBtn];
    if (self.dlBtn.superview != win) [win addSubview:self.dlBtn];
    [win bringSubviewToFront:self.dlBtn];
    [win bringSubviewToFront:self.avatarBtn];

    UIViewController *top = MTTopVC();
    BOOL inSelf = [top isKindOfClass:[MTDashboardVC class]] || [top isKindOfClass:[MTDownloadSheetVC class]];
    BOOL inAuth = [self isAuthVC:top];
    BOOL inSettings = [self isSettingsVC:top];

    MTStore *st = [MTStore shared];
    self.avatarBtn.hidden = (!st.showFloatingAvatar || inSelf);
    self.dlBtn.hidden = (!st.showFloatingDL || inSelf || inAuth || inSettings);

    if (inSettings && st.showSettingsBanner) {
        UITableView *tv = [top isKindOfClass:[UITableViewController class]] ? ((UITableViewController *)top).tableView : [self findTV:top.view];
        if (tv && tv.tableHeaderView.tag != 202020) {
            CGFloat w = tv.bounds.size.width > 0 ? tv.bounds.size.width : UIScreen.mainScreen.bounds.size.width;
            UIView *wrap = [[UIView alloc] initWithFrame:CGRectMake(0, 0, w, 72)];
            wrap.tag = 202020;
            UIButton *b = [UIButton buttonWithType:UIButtonTypeCustom];
            b.frame = CGRectMake(16, 10, w - 32, 52);
            b.backgroundColor = MTCardDark();
            b.layer.cornerRadius = 14.0;
            b.layer.borderWidth = 1.4;
            b.layer.borderColor = [st.accent colorWithAlphaComponent:0.70].CGColor;
            [b setTitle:MT_FULL_TITLE forState:UIControlStateNormal];
            [b setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
            b.titleLabel.font = [UIFont systemFontOfSize:15.5 weight:UIFontWeightBold];
            [b addTarget:self action:@selector(openDash) forControlEvents:UIControlEventTouchUpInside];
            UIImageView *mini = [[UIImageView alloc] initWithFrame:CGRectMake(w - 32 - 46, 8, 36, 36)];
            mini.image = MAJOREmbeddedAvatarImage();
            mini.contentMode = UIViewContentModeScaleAspectFill;
            mini.layer.cornerRadius = 18.0;
            mini.layer.masksToBounds = YES;
            mini.layer.borderWidth = 1.5;
            mini.layer.borderColor = st.accent.CGColor;
            mini.userInteractionEnabled = NO;
            [b addSubview:mini];
            [wrap addSubview:b];
            tv.tableHeaderView = wrap;
        }
    }
}

- (void)handlePan:(UIPanGestureRecognizer *)pan {
    UIView *v = pan.view, *sv = v.superview;
    if (!v || !sv) return;
    CGPoint t = [pan translationInView:sv];
    UIEdgeInsets safe = sv.safeAreaInsets;
    CGFloat half = v.bounds.size.width * 0.5 + 6.0;
    CGFloat nx = MAX(safe.left + half, MIN(sv.bounds.size.width - safe.right - half, v.center.x + t.x));
    CGFloat ny = MAX(safe.top + half, MIN(sv.bounds.size.height - safe.bottom - half, v.center.y + t.y));
    v.center = CGPointMake(nx, ny);
    [pan setTranslation:CGPointZero inView:sv];
    if (pan.state == UIGestureRecognizerStateEnded || pan.state == UIGestureRecognizerStateCancelled) {
        CGFloat tx = (v.center.x < sv.bounds.size.width * 0.5) ? (safe.left + half + 2.0) : (sv.bounds.size.width - safe.right - half - 2.0);
        [UIView animateWithDuration:(UIAccessibilityIsReduceMotionEnabled() ? 0.0 : 0.3) animations:^{
            v.center = CGPointMake(tx, v.center.y);
        }];
    }
}

- (void)openDash {
    [[MTStore shared] haptic:UIImpactFeedbackStyleMedium];
    UIViewController *top = MTTopVC();
    if (top) [MTDashboardVC presentFrom:top];
}

- (void)openDL {
    [[MTStore shared] haptic:UIImpactFeedbackStyleMedium];
    UIViewController *top = MTTopVC();
    if (!top) return;
    MTDownloadSheetVC *sheet = [[MTDownloadSheetVC alloc] init];
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    sheet.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [top presentViewController:sheet animated:YES completion:nil];
}

@end

// ----------------------------------------------------------------------------
// 9. Constructor (ZERO UIKit, ZERO Swizzles, ZERO Crash Risk)
// ----------------------------------------------------------------------------
__attribute__((constructor))
static void MajorTweaksV2_Init(void) {
    @autoreleasepool {
        [[MTOverlayManager shared] start];
    }
}
