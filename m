Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859610;
	b=en6iT/Gw5KTMVa8GO6rZ0QhseC+3YczyX/kpppI1cmDy+W8ijwahEK1wdq9RfLhBlibQ
	 q6co+7dWg+RV4DCCYhUzHrlTWsbhKWY945B022a78g0SZ4ILSJ7881bxbJ8u2bjiGAzp6
	 fHMeTdobBXV56uaL38XGjEyPJuPYDr88VYsTiHo9CqDImFhyNOPM7hqcvQMOFLWs9dCwV
	 yBAhDC/SJifM7WBeJzRjBrK+pnNMXTHGMzzCQHUaPW60EccXWSTDMKJ+GW0ztnwFyt0T0
	 /0GkM0O4rcqs13i73W6JAclUfgXkUxT1BimSJgTlks5qmbADm8iwavAy5Z8CIdFo7Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
	b=Mssr8Q3tIufFMPpyzDTU9AuOz8ePn2rAffEuFHp1zrMmzc217Hx8iGDkvYDttpm9mb3C
	 3DWMWR/MWHD1ry8H8eaii53Hjy005EOkCK+mxJP2r/AmEkI9I4ZFj8wvf3pZOYOducQ3w
	 0Ij6wamWrAtgiXV5Eik+I59z+LjcA2jwdDdv8LxkeSVz8NV9LK4WD6mqqA48HjQMPhGVF
	 i8RgRujYpDW7GezC+zbuv5xjEj4hC1bbj0DHhKOAxoCmVUMpxTTH44UzrKSaZAa5KJYr9
	 WaBegoNSJtV6ncvK2enI3SvjRkmAQOKFPP1+YbkUhHAVuZI2k6BTh6JjpfKgI540Sgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc81sPt0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467A8606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467A8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc81sPt0
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c56afafd76so151690e87.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797859608; cv=none;
        d=google.com; s=arc-20260327;
        b=A4ViuUB/IbVUF7aMmADpYnmEDLv3EYeH30g1/zICI3EzjFFU/gAAyOMo7Qoce0WBII
         n0uxAPeljQ4L0kZTMVrNRX3SxtbsfMNUsGqOty1HyctjFc/fAPUABzH0md9WbZTA71BD
         he0274OzSpq9ZMxbeukP3jAb/rOwvhfrpBerIX/wMk2a5hna5HYmaOQoLMeWB+4CLiz8
         banqmvJSY9BV96KVwQAmQZY6Zv1pYUQzIzPKSa3mA6vu7IFIPSUnVBlLhtWqYe0ft6o2
         B8OGhqwUv48Akb99grX1ISbFS+QV4R2JN6PchTD0+551kNqEGTNArlJpJaWFNY8vAZff
         JS0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        fh=liBWz28TslvAB447MeKX2PvV1MBxedMUP/y+LMmCeKw=;
        b=NhRZmv84oF0Bx9W8O3gdLHkiSIBTsdCqNyOvMBI3GsyVG9CB2cw5YGEutxPxYlGOhP
         5EdYipKMX8hDc0Q4ZQiqhTsB3rVHiIpmqmSzzV/RUdI9fNS6ip24QTqKxXuM2sX1Vz21
         iksZmdQFo4PWOJxZgDzLCEcMbvvb8DAIg4Qm+J1WZM+w8hH8KiRjClsyS9qkmL4Lnfv8
         txPOJNMwZBflyqnZ5tJEsZFglLCh+qVbyMIATHhA3EKIaUpo/Y6O/OqgWK1VSiKpAxjT
         MER7noAnFUezNlG2CVcTpyDNcTZJOJyjY1zxDhQuGD/OIbr5Udx3peGlkHQqX64isrcm
         K1VQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797859608; x=1798464408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=kc81sPt0CFWwlb3NEw8zdDFsgloOSZ5oboPjstq9sVQEl9tFAXpQiRSN3vPKux2WTB
         qe8NzUqDpkS+Hm/ao7twv9SODSCbPFqqanb5IAUvkgrjjePU09bDoCvsmS/riSOYAXvE
         +yUf715tttRGWuYQf9cAIQT5YJPKyUOWJWt9MmXAngHltV4vu5HpAckmmIeoVIFpeO7+
         fLjFJkITdC+a3SnMeoRpjy1jg71cIY8fHkhyfeyFB5wDVH7G8mMbwqOzVJvatPZT9iyQ
         qoS+qCnJgMLkERhD6IEYXPpnQLdar7OjlAolubiRT8K6LgokuIJYpq5Wpt9bFHvKdeuq
         Oe2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859608; x=1798464408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=bDaCNvVec6PFGcC+SRn/501zEquUgorNdQlGRf7jacTg509shDrL8QAizRjB4QL//5
         qKFREAzkkD6cAysBMQ5zumGID+8EO6SWwd9axEtqnmX3Ipq9dvyPPeyknhF4exY09ZKv
         zi6z6wum6gf5m49GjSAKNveeCk6DZ0o1mazXfeUpC9gibUh0mVrWMmu0eVgT6uZT5V4P
         j07Qqi65tPn4KJtwDtq7ir/FV4t4TcogArQyOsUrNk/WG1MxZFhUKyEwxqZ9OWiWPnV5
         FcSyYE+AfgOT635LNq1V1XDr+DQfqoSdOqUKprzOSO6xfDKPmnu/fLsGgL2qRa7u9vgZ
         E7Og==
X-Forwarded-Encrypted: i=1; AL+hErHztPaSnU8ZNo7yOmLJY/fpqc9V3Nrsvs/Uw6nU1X4sl/AQiUTbGOAvbp5qTRuowhyJm7NFzNekX6lo@vger.kernel.org
X-Gm-Message-State: AB4q+uEWiPGGHfa+kzg3BGSfKKeqD+SfQnziZmegAv8icGM8U95lc26M
	ziTH7WjbETRHUj/wDzkKVXNhMJoSr9rEJX9Gdyw1+ZxKCOVJaGZxHpkRSkW7VK3zhuUsMeiuRsF
	l2yYxGLZh/4BvLq6+eWyMEGreJqY2GhgB6IyebRM=
X-Gm-Gg: AZFdTZeBORwWgsI0r1p/WaALHFYvCjDO+z+/odHoDUO7xM5r8TTT609vOzo85mhJkqS
	j+K3kheUgfjzFk7+EjgXYbc33LSdAuQ7ZO+rnPKWOUtI8W+kykH1QuBsN2lDKLz7Oqge9wEAczb
	3bX8IP3wxE1LCgKWJtSIb1TR+qeSAZ9cb4nxTA7cdoLrj3Yc6afyWtiZ21fnUo+Z3qwAswLDhc6
	NfR3LaOaEYr3hmEPYRZCZDRYkivI4FErNhPKZpMR/457Ne27cuh/uO3XEZ/M9BIZU5cxzTIUa/B
	qKuHh5D28SVgPXQljXzivfllce+OGs2c7SBMy6QRxAAfxLpJpSMBDLhVBJ3Hiar4iIvVt5YOel/
	FUAiSAdvPakIrQosdC2TI6yAngxuhf+V5dWU70asdMR3IKSfSqo5YrbS8wPUIwHG8B2D/QpZ4zG
	2xGtN6YpPF04C6QuUQ
X-Received: by 2002:a05:6512:2306:b0:5c5:827c:5e4d with SMTP id
 2adb3069b0e04-5c5827c6061mr1160285e87.38.1797859608078; Mon, 21 Dec 2026
 05:26:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
In-Reply-To: <20261221105315-GKA342804@kernel.org>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:26:10 +0800
X-Gm-Features: Aa3M54pWs9VJw4FbRvSHHT-xlWBq1oTzS68R1u3duhi6McTdrcZ1Eb-L_Dcxm5k
Message-ID: <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Yixun Lan <dlan@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yixun,

> Could you clarify the actual reason behind to choose clock source 0,
> or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?

I did some experiments on CAN0 to check this:

I switched the functional clock between 20, 40 and 80 MHz and tested
both CLKSRC settings, keeping the same number of clock cycles per
nominal bit. I also verified the CLKSRC bit by reading back CTRL1.

The FlexCAN TIMER counted at approximately 250 kHz, 500 kHz and
1 MHz respectively with either setting.

I also removed fsl,clk-source from the live DT and verified that
Classical CAN, CAN FD and CAN FD with BRS all passed internal
loopback with the driver's default clock source.

I haven't confirmed how the two inputs are wired internally, but
I couldn't find a reason to override the default. I'll drop
fsl,clk-source in v3.

> No need to repeat above, I think it's a default policy that to have
> device status set as disabled, then enable at board DT level.

Sure, I'll drop that paragraph too.

Thanks,
Peng Shun

On Mon, Dec 21, 2026 at 6:53=E2=80=AFPM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Peng,
>
> On 16:35 Mon 21 Dec     , Peng Shun via B4 Relay wrote:
> > From: Peng Shun <pengshun2007@gmail.com>
> >
> > Add the five FlexCAN controllers in the application processor
> > domain. Each has a 16 KiB register window, an APB bus clock, a
> > functional clock and an APBC reset.
> >
> ..
> > Select protocol clock source 0 as in the vendor device tree. The
> > driver defaults to source 1 if the property is absent. Leave the
> > functional clock rate unchanged and use the INT0 interrupt for
> > each controller, matching the vendor configuration.
> >
> Could you clarify the actual reason behind to choose clock source 0,
> or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?
> Not we do like this but copy from vendor.
>
> > Keep the nodes disabled so boards can enable the controllers they
> > route to a transceiver.
> >
> No need to repeat above, I think it's a default policy that to have
> device status set as disabled, then enable at board DT level.
>
> > Signed-off-by: Peng Shun <pengshun2007@gmail.com>
> > ---
> >  arch/riscv/boot/dts/spacemit/k3.dtsi | 60 ++++++++++++++++++++++++++++=
++++++++
> >  1 file changed, 60 insertions(+)
> >
> > diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts=
/spacemit/k3.dtsi
> > index e89d2cc5ca8c..716c7515d777 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> > +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > @@ -1276,6 +1276,66 @@
> >                       status =3D "disabled";
> >               };
> >
> > +             can0: can@d4028000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4028000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN0_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN0>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN0>;
> > +                     interrupts =3D <161 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can1: can@d402c000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd402c000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN1_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN1>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN1>;
> > +                     interrupts =3D <163 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can2: can@d4034000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4034000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN2_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN2>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN2>;
> > +                     interrupts =3D <165 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can3: can@d4038000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4038000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN3_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN3>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN3>;
> > +                     interrupts =3D <167 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can4: can@d403c000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd403c000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN4_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN4>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN4>;
> > +                     interrupts =3D <169 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> >               spi0: spi@d4040000 {
> >                       compatible =3D "spacemit,k3-spi", "spacemit,k1-sp=
i";
> >                       reg =3D <0x0 0xd4040000 0x0 0x30>;
> >
> > --
> > 2.56.1
> >
> >
>
> --
> Yixun Lan (dlan)
