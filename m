Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211158;
	b=gcIENwhCqWcgBRATWjDPopVLb6Dn3KJci6F829eYcJfKKxau/32ISxpaXbV0EwAgFpTX
	 FSjlVthbGcFEdqg+990cA1I/X7a4Bsx8kPax8anakQpUlHZvaBPcbYYeJJqVsf5GjkQ8E
	 ZatXLIlqzZtW7aCkI7KXGi4pOGgVNdu1PktC02fXpBqKALOhT3P/RVY0H5O7lred8IV26
	 yHOEW6IHFMtht6yptni34x0PSPuXHX+A+W4EcTDdmfklpqEfSKoKjrosgRCU7Fyt457z1
	 joyL6gV/IxlpLxLxMdUnTmPbB1XL4+0SUYINr2xr5BEoxG/w3ZgsNXocD8nyJYLDAwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0XJLdVmSINGeGqscE5GeJkQmMmDLQsNEsJ5ZWDkM52I=;
	b=Sf7X76nXyqrBcIIHeF/B7qaIQ3/603V4zPXLywE50W6aFL5pqhh+wJdqzTWSn49/IFuO
	 Y9WcBg55WsbLGx/ujYiSF9UMFzh2CBW31ICzTSkXK8XJ7X36O5x/9vPOBdUOXOPQsa9RW
	 bQMvrZktUrdTpMkEFuXg4pibE2pBNrAgPVRm/EB4F9qobRkWDIZPZ4Xu2TTF80o8dXINr
	 LuW05BFJXFfe3aiRz/C8SFrNJeQkwbt637p133S6d/YxrFnJXmewtLjojCgUIRCwuTR8H
	 pXWkn7mOSB8dHGY3cmBaqGZHCXuOwJTgNBRmM3Iq1NoN2QS/LKIOVj+vA7cSBbptnVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tliZWOKI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11104606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11104606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tliZWOKI
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e6cf94434so31918031cf.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:19:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797211157; cv=none;
        d=google.com; s=arc-20260327;
        b=WujFdFiIrH5AGVBKFmNipYEdXBwZZslEeZqvsPKz+hHr4dJQvRHBLRMv9NW9hoqCpL
         qOxzFDUsC25nm8A2h9WZrBMFbkd+mqPzpZyzgNbSXKVEUO5DLA3dkbkTmhHydWQA4xSP
         ukaOAKUx9/W3AN0opVMSb7Fmbm3rQU7/Ij6SKHZ93qpmykyM+hLl/pC1DKFD9z2eNCRa
         BJ4HeOZTuS5gPfUqZO0LmPvZV0yc0ZauuR6nSwmuzEuYWBFJZbeHamjBhXHDl5Vz4O8J
         8o2BL2f4sH4zhLWyWURuTAxQa05760e20s5WY9sxO+IWZUznozvtdzt+j8v0gjd7GBmC
         FqQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0XJLdVmSINGeGqscE5GeJkQmMmDLQsNEsJ5ZWDkM52I=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=Q722bO3YU6WeXbTWAZhe6DiW7RaFPmNTkpI8AMbsbW9WnuxUSkOtqqWUZzsFqFC6J4
         xfKhc1Vq5qbb2MLg58oSgnkgGxSIY3vnzABREJ2DzP0258mX+hMOHD6qzQOS4XelOkL+
         2gKUUQcWDNGNSP0aIoLdC4cTldI6a/Tse8TSas5nHYZLEnUmIEL0x8mz+8r23w5BRzel
         s0VE6K7YZ0lrr7uvdEh0xKkpeF8xfob5wKYuCrs2rf8TelDu2pUe3o2n9gSK93VUbciw
         wj5pxyBQ+RIFQoyMQQmydb9+EZjFhV5Yn62q/dUzEREYV/uYFkuhvQ2dGVhv3TtqQf/6
         iJ1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211157; x=1797815957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0XJLdVmSINGeGqscE5GeJkQmMmDLQsNEsJ5ZWDkM52I=;
        b=tliZWOKIT2YS3Mr1+Ojihyq5k+9nHBE51e+iFUKrtIH45OJgHOknMKPQfxa859/BX7
         /tHahlVxPeLWaDQzzXoYmZStUoUP0fQtzYVie8D/AAKsPppuOnHPmPnNfmjWZz8gyUG+
         PTDnC642hbhWpWvUgCR3eAt4sV3rcig8r30gHztPiMjuJWGfD76ojp22/z+SFOjeQcIS
         xTqiVXnS7Clug8x+ZhOAs146PClvReyWy2BlrEfwQrbinOwdZYioYbG0N7ksweXDMNnQ
         LMzXP0qUqF0UdzCg7FKhxfHRspa2/IFCJmJrcmsPdrq7+m8p35ggEKG1vixgSR6ukKu1
         7rNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211157; x=1797815957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XJLdVmSINGeGqscE5GeJkQmMmDLQsNEsJ5ZWDkM52I=;
        b=l2YtovtQezNWA/UGh/h9fA1IvZ8fJ0296jd9vPHixRzfjrGAo/ieQmXUtoMQdqoaIi
         UhGh2J8akQn15A/x5HrgKdzJNEascfU9jfQWsfXksjjfwiE5Cah4/jYPDr3uLV7ZiRMi
         TKJmFmlsO/BtJyNzx86PwwlY87ydG3zTZJitKCTBp4H9pAq0/KNym7QeH+b8MusQt9b3
         BQsr4dreTWQvdl+cZSermvdt+pJyyld+mXk9RmT0LcAyHng9BZ7KyQVFwZnxYgerMX39
         nwZ8LlPrY1zySdq2sN8eOqxbkIbC3LMApgDNoSR4894G11X9Ah4td0jpZqW229ib3zd8
         msvQ==
X-Gm-Message-State: APuU4Z/wP32sC4Wap5CWUk/OApv1XzoaISmNB5OJ99JrrIjOI/+o4/PZ
	DzPrYkruginrfYfmk3dJhMn1QfiJlEVy7P8hCiT7d8OXMAQt3pZ0hBUw1HhSGbbhzNZPZHPut/1
	2N481gdFDoaSbpKK1sOcmfotfb8Z/2ss=
X-Gm-Gg: AZFdTZe3kxQ8uhqN3fDA1NC7Nf70FHIjLipJ9cX121T8egoXWIhONOC2lQG8dsiWpWL
	TRGMgRtEQlQnbY1LzxiE7b0cVaiQzApTiPisWMMKgWf54ouHHIutR23pO7/JB5lyy6cMaqgKnfy
	qfUJLtoy1Rf72iBdTtNXkH2E40wWhdoJShquYjR1phQlkex6ChzFgmFOlkmNF28HPWxi5HmrkRw
	LGTapoZlk0+b+CR8tsPKhDJLqskJGOSgQMT66iFJ8zgmvpStvPVXUE8qmlvNpFWrNDO3p7oBf+G
	jqPSsWSPHqwo/8Rhva6uIAwqWom6Zn9c0JvjdORTpdEIbokLelker44ucKWeIcsKiKxfv4WkvAN
	fqiVmrgIvBsOSeJDLPY1nQPdct7g9BDOD0jQcV+Y=
X-Received: by 2002:ac8:6101:0:b0:560:2272:5937 with SMTP id
 d75a77b69052e-56022725d42mr28395141cf.31.1797211156975; Sun, 13 Dec 2026
 17:19:16 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
 <20261211102821.1874867-3-peteryin.openbmc@gmail.com> <sashiko-outbox-263188@kernel.org>
In-Reply-To: <sashiko-outbox-263188@kernel.org>
From: Peter Yin <peteryin.openbmc@gmail.com>
Date: Mon, 14 Dec 2026 09:19:05 +0800
X-Gm-Features: Aa3M54qLcTlOHaaO9ND4Jw62IvbgCZpM4UDtnCYrs3JThVetQoDLxT4EU6L2klM
Message-ID: <CAPSyxFRUp7j6EYKj9Q4-mVUcMEjJsaAvyeUrac6B3SeWszxsGg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8811=E6=97=A5=E9=
=80=B1=E4=BA=94 =E4=B8=8B=E5=8D=886:57=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] ARM: dts: aspeed: i2c1..i2c15 use clock-frequency instead of
>   bus-frequency
> - [Medium] ARM: dts: aspeed: i2c4 mctp@18 lacks mctp-controller on bus
>   or muxes
> - [Medium] ARM: dts: aspeed: mac2 rmii3 pinmux conflicts with GPIOC0 and
>   GPIOD3
> - [Low] ARM: dts: aspeed: standby-power-regulator uses deprecated
>   non-generic name
> --
>
> commit 43ccfd439058afd4ef61093ce0d6639ce2f1393a
> Author: Peter Yin <peteryin.openbmc@gmail.com>
>
> ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC
>
> This commit adds the AST2600-based device tree for the Facebook Baliislan=
d
> BMC and registers it in the Aspeed DTS Makefile.
>
> > diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dt=
s b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
> > new file mode 100644
> > index 0000000000000..98a21271e3f73
> > --- /dev/null
> > +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
> > @@ -0,0 +1,1232 @@
>
> [ ... ]
>
> > +     standby_power_regulator: standby-power-regulator {
> > +             compatible =3D "regulator-fixed";
> > +             regulator-name =3D "standby_power";
>
> [Severity: Low]
> Should this node use a generic regulator-* name such as
> regulator-1v8-standby instead of standby-power-regulator?
>
> Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
> non-generic node names as deprecated in favor of the regulator-* pattern.
>
> [ ... ]
>
> > +&mac2 {
> > +     status =3D "okay";
> > +     phy-mode =3D "rmii";
> > +     use-ncsi;
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&pinctrl_rmii3_default>;
> > +};
>
> [ ... ]
>
> > +     /*C0-C7*/
> > +             "SGPIO_I2C_MUX_SEL-O",
> > +             "", "", "", "", "", "", "",
> > +
> > +     /*D0-D7*/
> > +             "", "", "",
> > +             "UART1_MUX_SEL-O",
>
> [Severity: Medium]
> Does pinctrl_rmii3_default conflict with GPIOC0 and GPIOD3 on &gpio0?
>
> In drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c, the RMII3 group claims H24
> (GPIOC0) and E26 (GPIOD3), and aspeed_g6_pinmux_ops sets .strict =3D true=
.
> Once &mac2 probes, any GPIO request for SGPIO_I2C_MUX_SEL-O or
> UART1_MUX_SEL-O fails with -EINVAL in pin_request().
>
> Switching &mac2 to pinctrl_ncsi3_default avoids claiming H24 for NC-SI,
> and the E26/GPIOD3 conflict with RMII3RXER also needs to be resolved to
> match the board wiring.
>
> [ ... ]
>
> > +/* I2C2 */
> > +&i2c1 {
> > +     status =3D "okay";
> > +     clock-frequency =3D <400000>;
> > +     multi-master;
>
> [Severity: Medium]
> Should &i2c1 through &i2c15 set bus-frequency instead of clock-frequency?
>
> aspeed_i2c_probe_bus() in drivers/i2c/busses/i2c-aspeed.c only reads
> bus-frequency and ignores clock-frequency, so all 15 buses remain at the
> 100 kHz bus-frequency inherited from aspeed-g6.dtsi instead of running at
> 400 kHz.
>
> [ ... ]
>
> > +/* I2C5, MCIO Buses */
> > +&i2c4 {
> > +     status =3D "okay";
> > +     clock-frequency =3D <400000>;
> > +     multi-master;
> > +
> > +     mctp@18 {
> > +             compatible =3D "mctp-i2c-controller";
> > +             reg =3D <(0x18 | I2C_OWN_SLAVE_ADDRESS)>;
> > +     };
>
> [Severity: Medium]
> Is mctp-controller missing from &i2c4 or its subordinate mux buses?
>
> In drivers/net/mctp/mctp-i2c.c, mctp_i2c_adapter_match() requires the
> mctp-controller property on each OF-backed I2C adapter before
> mctp_i2c_add_netdev() attaches a netdev.  Without it on &i2c4 or any of
> its mux child buses, no mctpi2c network devices are created for mctp@18.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211102821.18=
74867-1-peteryin.openbmc@gmail.com?part=3D2

Thanks, I'll address this in v2.
