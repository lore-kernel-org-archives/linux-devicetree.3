Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340192;
	b=lDJrW99tFyUAxcRyHr7vKbEwnlOGqkWXdPg753BASqApptE0J1An3HERvDG7Y13NuDvv
	 XQ4zb45Ov4gBa/xtXWlHEQEg9JM91RiVkIUIYKlKaYfM5tZv0ifdPp6taRYQCT6xvXNLN
	 K8liOUMKDS20WNkPiJ5z5yePKu+wSuFijpBqW8xsaB0RH/7vZmYdlETL/SOgljHra7X6I
	 XqOSqvMhZVKwbT7731I2NIIsEdXieuU3evg9sS0RiFRE99EVLqutH6BAaoeWDVw66td4H
	 KPc4sUpn4wc1DlllOeDFUqQpmzcPZ8xag7TOZYtbVIhyAdI+FJVh3fNTfTtLawgsdNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
	b=iDTyMj2Qcm2lVygK7Yhd7mLWUuyaXg5s/sdBdjPCWvZlHrN08TGC0jC8pxG1A8CypTNv
	 z09EewnhD1lM8neIuuZblseCva6xyL8U3Zk1pWr9DUEkr6ZxU4v796py80XvMlu+6wvHU
	 37ASsuHSziixqC9BAIPvGt8JDrOeKox+s9PYeQN9WRJgE3r3WHt8s04ze862B8nYCyBqv
	 x1k7uy166+O01U7c9fOc1orAMOpWLo2Xc4VnSpmzl8S/+R5UBL6IhhxMckYuUvkpYciD3
	 yQ0Y2o7AzuoWz/FH38NLMOvlJS48nltab2e1mnVov/PMXxNx+hVVRHqO0vS7rdheIpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3ICJrQM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18301606A33A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18301606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3ICJrQM
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b30ed75a1so419924eaf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340191; cv=none;
        d=google.com; s=arc-20260327;
        b=K8x+Vmn1mJgi9VXnJbQyvDnleTsM4LCX0QjP1BG/t791KcfzXYmFfPTo2FCycpUhl1
         DZFv+X64ORevvAsY4x0LL1UNsZbx29RUwy1aKGD0muODMdBPyymW1INZhxuY7Alv2d5A
         gUZwh3cn9kNmfTyyC7fE+plRuU5Q9kfPfQAi15jGk363eJ6ehH9Q+nnl7xQkWe9V4Afn
         3N5/yJeykQTyymGNOnNMLiNoiLbF1KLdmkAau4KAMs6fMsOU4ALvH4K04SG8ojOyfcb6
         FPtXoolF8JSm8igmNvwFzFnXQ45zLhgNu3zO9kOKnGgVp3U7KL2wkmIKHQtSIO0s8N/j
         Bxog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
        fh=QdeOPjw1MYU1rSMhBeSRZ+FGTDaBHE91/5LnPPGOF2U=;
        b=dSg7TIk640ofV4yiMWD6zYNnLtfaY2bzFbpKSQraME2VKhwvK2i50OhDhl27MOxf+x
         JeuRwQvvgKDAm9TpmIZxI6Xq1ZakVFBFfw2RHQx3aqUiIUOqsLY4LOt6WcaUp2QndkDq
         5wa3zDhk4yecA8MOg3pRE83K3FGcY1ofiRAW4OmUWv474dS4+57Lywlv2u/tGPlYRlEn
         200ps6BUlQcVrzeZe6zfeGK1cr2AVnQ5ABaPKaVXL/dbraX9XTZoNLq5ksoEk9CErPBi
         /09eR61Zh2oAu2InCs5jMUAdBoIu1xvfcPPNndCPnqilvazGmleni4IrzVPREc75Q2+a
         PAeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797340191; x=1797944991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
        b=q3ICJrQMW/G75q3AdZVtTc/jV39k6eiwenGtGkuwNZlwbTcSscKKweg8dnvCJ+X4WF
         qSArvhyoWSEHQeq9ZWKTqssQ+PZ2Sm0SZmmDgEFK54sbQ328SmJrpTACBGauV0JLC42P
         7vvNC0Frq8Kv0MnK+pBZDFhU1J1BJ8Y7H8vIbseKRBmqjWFpHXUshnalF0cHWanH5U5t
         R41GSi3ks6mxzWM3dYFxm6arF3+3T9cM2nc9iBV8s+lnAuKWFGlNk/x5q/U0Ev8aBngx
         UAqayx1FX9+9roWwWO07NOvBKFOO7cXFnO2xMoB1TKJFahbesuFAL0vVlKcoASyrkihl
         cpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340191; x=1797944991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
        b=PrgG//RCWwIJe6LTHhJ3l9qyQJ94N1/UB95Hfka0Y4Xcqitsq3Y1pb1KiLF5NIQN1g
         TSA4IAdpAR03hopOTgZLVaTsUm2q5QbRtrTe7yRvUQBZVkommLuqJANAmBlEniKAcSIQ
         QPD8km9F8URnOxkUYOTbUTf1s+4NhI+kWf9yquhjvCSJZFwJ3b6bYhevRgJyZC97GBNn
         +UrDTxKldKGr2wZWTbcPHjt20GMqarllHU+Kc7qBMEGuyW5GpMVM8OzX+xm04/t0HkgC
         hlAA7KKquRq71oknDKf8oiTfSOKk4HhGMz3j64M1grihujy+GMWhXoH5JxqW1s/sNKzf
         RVFQ==
X-Forwarded-Encrypted: i=1; AL+hErGwhKM/9l43Vk8KbFkyagcycbfD0f/3/vjiGMdv+yxBh1dVbquAlrzbQKF5l9HQ4joLFATjOdsee8FX@vger.kernel.org
X-Gm-Message-State: APuU4Z/fAoy39adAjzMHvxLMdkozWF030K5yA+goDOS/Y31n8TBa3PSc
	8DE40IntFVhJT2tnRaS8uWNN4KEbujL9T6QGCZewRuwYP0CqeOOTONMW0oQRsg7DyWH/+1arzry
	iRH9xq/AgbZUd0jetQ3sn6m4iHsIF/CQ=
X-Gm-Gg: AZFdTZcxTpPmdYS2eWG4++UORwDwDrZEK2QfgGyAQK71SpTEOEtdmx12IccS0AVhn/S
	zym294gxWzcR4cn5nCoRfd6hX3F/9zbs7CY1GWvQjjLKyzmWeLkUXfYef3OFo2WXbiT7XzC2XVo
	S2tcNg3F3ynkcVZlOOp2FzrYwWFGTTNE7pxK/Se4alk4jRuLSbusZUKx4LDYNzGUqI85c8CosUF
	ZnyH2G6s40lPm5Nv2D28+0KH52yFL6Fy4UQAtZKJ+Rw87Rg+UmgRAS5kv2T6aWG7ZtD3uqNIhoB
	FgQ82JyP/tqqF1e9RnPURFIrTlsFPJYYZhKhKbTpWOGI297G9U6Ht+C0ms3u4MGEioWSo88fHx5
	21i4if4X3wOViJ3C07iUsMrRPP7AX9eUJIZG9qAh9NcR7/aVWWp7Ezxz3Nd812gVbDcqzRUvX
X-Received: by 2002:a05:6820:81d3:b0:6cd:3ffc:ad01 with SMTP id
 006d021491bc7-71c624012ccmr9041387eaf.81.1797340190957; Tue, 15 Dec 2026
 05:09:50 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-7-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Tue, 15 Dec 2026 21:09:13 +0800
X-Gm-Features: Aa3M54qapvws_LCu9LaFn56glFc6Yl4PHmWuIEXnEipE2Rw6G6lenyqy0roBXYk
Message-ID: <CAAXyoMOwx4wgnFfUFiLiBy79VRf7bCKkKAWbSpw-iL9TVxmPtw@mail.gmail.com>
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:

> +/* yt922x register lists */
> +#define YT92XX_PAGE_SELECT     0x1e
> +#define YT92XX_PAGE            0x1f
> +/* CTRL: force op to make soft configuration effective */
> +#define YT922X_PORTn_CTRL(port)                (0x80080 + 4 * (port))
> +#define  YT922X_PORT_FORCE_OP                  BIT(14)
> +#define  YT922X_PORT_CFG_TX_EN                 BIT(13)
> +#define  YT922X_PORT_CFG_RX_EN                 BIT(12)
> +#define  YT922X_PORT_FC_AN                     BIT(11)
> +#define  YT922X_PORT_LINK_AN                   BIT(10)  /* CTRL: auto ne=
gotiation */
> +#define  YT922X_PORT_LINK                      BIT(9)  /* CTRL: link sta=
tus */
> +#define  YT922X_PORT_HALF_PAUSE                        BIT(8)  /* Half-d=
uplex back pressure mode */
> +#define  YT922X_PORT_DUPLEX_FULL               BIT(7)
> +#define  YT922X_PORT_RX_PAUSE                  BIT(6)
> +#define  YT922X_PORT_TX_PAUSE                  BIT(5)
> +#define  YT922X_PORT_RX_MAC_EN                 BIT(4)
> +#define  YT922X_PORT_TX_MAC_EN                 BIT(3)
> +#define  YT922X_PORT_SPEED_M                   GENMASK(2, 0)
> +#define YT922X_PORT_SDSn               0x400
> +#define  YT922X_SERDES_MODE_M                  GENMASK(6, 4)
> +#define   YT922X_SERDES_MODE(x)                                FIELD_PRE=
P(YT922X_SERDES_MODE_M, (x))
> +#define YT922X_SERDES_MODE_SGMII       YT922X_SERDES_MODE(0)
> +#define YT922X_SERDES_MODE_REVSGMII    YT922X_SERDES_MODE(1)
> +#define YT922X_SERDES_MODE_1000BASEX   YT922X_SERDES_MODE(2)
> +#define YT922X_SERDES_MODE_100BASEX    YT922X_SERDES_MODE(3)
> +#define YT922X_SERDES_MODE_2500BASEX   YT922X_SERDES_MODE(4)
> +#define YT922X_SERDES_MODE_USXGMII     YT922X_SERDES_MODE(6)
> +#define YT922X_PORT_NUM                        9
> +#define YT922X_PCS_LINK_CTRL           0x11
> +#define YT922X_PCS_LINK_STATUS         BIT(10)
> +#define YT922X_PCS_AN_COMPLETE         BIT(11)
> +#define YT922X_PCS_WRITE_PROTECT    0x4be
> +
> +#define YT922X_LAG_NUM                 4

Do not mix constants within the register list.

> -       /* Ports with integral GbE PHYs, not including MCU Port 10 */
> +       /*
> +        * internal_mask marks ports with integrated PHYs,
> +        * excluding the MCU port.
> +        * YT921x integrates 1Gbe PHYs
> +        * YT922x integrates 2.5Gbe PHYs;
> +        */

Just "integral PHYs" for short.

> +#include "chip.h"
> +#include "mdio_bus.h"
> +#include "pcs.h"
> +#include "smi.h"
> +
> +#define to_device(priv) ((priv)->ds.dev)

yt921x_priv_to_device().
