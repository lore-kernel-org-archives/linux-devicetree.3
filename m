Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760686;
	b=qAn3yt/zc0+8v2elW5pJZMdehJ6CjHdT0tx7Basai4ClOVRdpm4b20B0O+/jwRYtGL56
	 ZlscX+sT98lje12BvMn2nff12wePCPxDP3H3PdJmvhqlJAbvnp36QTT5iYvG1JXhjekwA
	 ampOW5MwQdewokWldbLEj3h3KRRIY7VVOzS+VZJiSb5YvO0wURINXiSBok32phChwMBK2
	 wYTZuenAklm92LV3U8OPuqOw0GoF5H1oiML2tgcSXtK9DuT3rUJO/VPIEEpwwSOAp13U1
	 X3S1+E209upVo7jKVl/XRUEAJWauzENDImxSUgKUz0TfAfxI/OwUEo/SQP4zXVKjJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760686;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eIVlE75G5aAPJtEN+9tfDWbw0uZ6K13ABaY38Wh+jgA=;
	b=bg45X1x5so42QOiMEm/Kp//tWwIw4KA+YIFqK9YdHHHnyroZQJHASzECiSdxSPfeRpMh
	 zwGeWnca1qVejN+E7s81UHW0BPbq/6wZwBc5ckWUqkGmEPag6eZrb5o5xcOFfZG0j1Nqf
	 lFrn9KUzCrKPKmyGA5+XHLQ9aTfJC6vIF5KKs+lRJoGOasY53ZHnEr3snPhWRgq3uP1k/
	 PWDMu5jj/c0K111To3kjBlJkvlpWRKwZItnhOFNiUAfYSWtZRw+bttJDWOd0mqD0jM0lW
	 IkazaoPOMYgevVbtzjBzA1nsR2sVdRTAAvT2Er+TXFi9uvG5nntS3vvECUzvk9eJ3xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M++w2Tmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F45606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 09:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M++w2Tmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E1E81F000DD
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 09:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760686;
	bh=eIVlE75G5aAPJtEN+9tfDWbw0uZ6K13ABaY38Wh+jgA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=M++w2TmtMdFclDBR6Kiw643o4ASrfech3rgec614+1WIYbXlhrR/SUzBIidhu35MX
	 1BmnuKP8NQq1peiraeVtcmQKvHkwTOdDpl6cZR2OlWGLLms01BZhPhgkGe+Cotp/mP
	 eGE1pKFWt0b/OUMf1dHwyhS9i5w5Ga0wXFiVL+2VntZSLJ0WvO8hjILn1xvkIFawUl
	 20LTbGHcmMgkXMj/B/niDfrIGqcARM+yw5XbNopGSIrC07qfpLa+BMfELX9oBd/eB7
	 vuA+1yxkpd4Y9PEO/6alP5vevr6qcjQM2hP/50sZRg5hKAU6fR2zJyFp7Kv1+tgadH
	 /HBEQdw8PnDdA==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso19334931fa.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 01:58:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGTC4q7Goe1DGo12lyOCXeMAzZzmHHQRDbf68uwlvWAWAItoP+SV/FicYs2yAB45bhNbpnZYaTmUv+V@vger.kernel.org
X-Gm-Message-State: AB4q+uFes/E6l+xmzWe1XNPhIt6zhsZ9mVTvrMaIdOoBvQ2iWayVjdsA
	i5OshiLVh9gsgFYdYTvQ4e4eJHEjN+Ksv+XlPdVemV1dXca4l74HJM1PAfxpZ3mpYwYyn8Xp6L0
	+Ze+l1JCkRGEeVU7uHCVNxFkXqV1N1e4=
X-Received: by 2002:a2e:be0e:0:b0:3b0:2ea:3cf4 with SMTP id
 38308e7fff4ca-3be7cbaab94mr9001041fa.8.1797760684791; Sun, 20 Dec 2026
 01:58:04 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
 <20261217-a733-dma-spi-v1-1-6c4db198b44e@baylibre.com> <sashiko-outbox-276177@kernel.org>
In-Reply-To: <sashiko-outbox-276177@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 17:57:50 +0800
X-Gmail-Original-Message-ID: <CAGb2v66gBJy=nz1R+UN0-cZmyk8=b=tkKM9B7yXwCNeOt=yFew@mail.gmail.com>
X-Gm-Features: Aa3M54oNEY_TEVYav52H17QEAAcVbAx7tapveS1yelFQ7hfz_rU2Z7nyI78bskw
Message-ID: <CAGb2v66gBJy=nz1R+UN0-cZmyk8=b=tkKM9B7yXwCNeOt=yFew@mail.gmail.com>
Subject: Re: [PATCH 1/3] arm64: dts: allwinner: sun60i-a733: add dma support
To: sashiko-reviews@lists.linux.dev
Cc: Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:23=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: allwinner: a733 dma-requests exceeds 6-bit DRQ max
>   in sun6i-dma
> --
>
> commit 15c5c7821aac3ae2cb9fe5007684c1c935f73b3f
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
> arm64: dts: allwinner: sun60i-a733: add dma support
>
> This commit adds the main DMA controller node to the Allwinner A733
> devicetree and wires up the DMA request lines for the UART and I2C
> controllers.
>
> > diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm6=
4/boot/dts/allwinner/sun60i-a733.dtsi
> > index e2222379765c6..108eb31031095 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
>
> [ ... ]
>
> > @@ -546,6 +586,18 @@ mmc2: mmc@4022000 {
> >                       status =3D "disabled";
> >               };
> >
> > +             dma: dma-controller@4601000 {
> > +                     compatible =3D "allwinner,sun60i-a733-dma";
> > +                     reg =3D <0x04601000 0x2000>;
> > +                     interrupts =3D <GIC_SPI 111 IRQ_TYPE_LEVEL_HIGH 0=
>;
> > +                     clocks =3D <&ccu CLK_BUS_DMA0>, <&ccu CLK_MBUS_DM=
A0>;
> > +                     clock-names =3D "bus", "mbus";
> > +                     dma-channels =3D <16>;
> > +                     dma-requests =3D <64>;
> > +                     resets =3D <&ccu RST_BUS_DMA0>;
> > +                     #dma-cells =3D <1>;
> > +             };
>
> [Severity: Low]
> Should dma-requests be at most 63 rather than 64?

Technically the value given here is what matches the description in the com=
mon
DMA binding: "Number of DMA request signals supported by the controller".

But in the past we put the highest DRQ number in this property instead.
It allowed slightly more efficient memory usage.

Also the DRQs only go up to 63.

> drivers/dma/sun6i-dma.c treats dma-requests as the inclusive highest
> 0-based DRQ port ID: sun6i_dma_probe() stores it in sdc->max_request and
> allocates 2 * (max_request + 1) virtual channels, while
> sun6i_dma_of_xlate() checks port > sdev->max_request.
>
> Because sun6i_set_drq_h6() masks DRQs with DMA_CHAN_MAX_DRQ_H6 (0x3f),
> port 64 passes translation and is silently truncated to DRQ 0 (SRAM).
> It also allocates 2 extra virtual channels (130 instead of at most 128)
> that sun6i_dma_tasklet() scans on each DMA interrupt.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-a733-dma=
-spi-v1-0-6c4db198b44e@baylibre.com?part=3D1
>
