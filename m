Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836630;
	b=hgazHW4+C3t3iiSBMPmRnfBwSa4up4WfX8vfxMwOXtoSeIMIUTQAl3chJaIAlQCCdCCG
	 LH8dRoVB1NPqcId7hylfKZdrgeHHwLDRU9cS/sVPm9HuqeOhnwr0H7KPgiUoZosKFGIlM
	 CZgdYTMAE0XOI6B/lnfOpDA78hKs5Qb4PvrqjMLnitX15XiIVJsmqPpDEt5bAClfkndm7
	 a4chDRqaSDRn6uNGaxAa+Uqfx0uxexftzqV5ivuwxyYI8AVXLfTLr8Joaf5zGzbL/a3Rs
	 wXKRWFEX35EQOvKYYdmiILYmucKv2TNUnv8vhAKKjm2FXi2I7Z2DVwB5kEfQYP+ljcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
	b=JYJ1cJO9N72l9MgLLoQNLyrHdgqqALLjXltJnUKPBJf5uj3tnXmPz+ZXIShVlqQwdmQu
	 AwMisyGJxzZY7PolMwdKw1KTqHmf1gqr7yBRPg2qx9bPXLMtP+Qr4g3Y2WTlPmtZvOwzv
	 PcltoF0j1rjRxvWUh27f9pI9BmRKumvtFGs8TsHEe+vYAWhYKN5IedOtWWBF5z3IXC927
	 LQlBLz5bq2LelGt/2ffF84Q9lUd4fq4AA76RDYeYROApU5rVBsftKE6T/ygyI4C0bKXLi
	 codZuDqjlzemOum4TMDLiqaw6i0mNK2aXgaGLXAyOGBTL3iu+FS5pD0ghHrTx+lwOQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wTcI/3Fq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB01D606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB01D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTcI/3Fq
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so580740a91.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796836629; cv=none;
        d=google.com; s=arc-20260327;
        b=TXXkRiY+gzU6CuhYgrrfJje4g3uN83iTyXUitB/zv0gf3g0zxso6YRscKYbwpGC09/
         DykxjhagoyzceGMQ4Xm9rJosDOVbZvlYApXNmux+QBRlle1j2z3xjFPJ1LwtN2ZxjobN
         dIfTlLrfPrJvMIHKzStWH+2lpZHaUy3Q2EZF5THSOUbP4ve5269JB6GDjZs6j5I3Op+O
         F8ehLfRrA7Ub1h5y4Of0W0rI49O8Yki33b325dwhZXaPNcC0kIPplY3JksF24sABMls4
         OMhDCgZOMQ1tJjDHxDtsbdI4Q2TpKo39LCLC2YUryaijiAk2EjtnfNrwdEQdqEqA+80u
         NjAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
        fh=x5PoqJf2+VGDEs83DurPJmWUGgovlP0Q/058oEv+6O8=;
        b=mT/6epL6i6Au0QIrwJz1ybCn41eKpMC9/h+0SUQGysnoNLRtUI/pQ4nHnTjnjJJFt9
         zuMjvjXJqDK08TJrIVbFEW4Aw5l4uNDqoEhqm/ho6icPZKNwnM4tkI7JdyOx4bSCIArB
         OR4SwvFtX6g8GlKxABSfd8E9fdufZVlY3UvKPQvGnFKgw2uhtLlChFFHhlrvGqqniXZp
         MK7aiQla+x2k8qeysFRlzZQwpEPqkp7jrYUdiSx/t7JHokMSDzU+1o70TgcIGlx1NF7a
         SIqix6VkyWlWJoPwHAmPohe4+cEIO674uvugGwcg0Df+cX/dZcdr5AGNYONHMWjI3hR6
         DAJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836629; x=1797441429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
        b=wTcI/3FqxRdndObxZQ3As6sCoe7eRnLutC5twIf0Y8/fJfYd06ZrfH8vLDie+es2y+
         LR0yDrNa1Tjxsoab2EaR4liX7KY9rwPhh2U0Z2GzLHB8YmH8ScuESlzTOmTlaSPRTic0
         algW5VkU+1Ao3DJ/SSJjI2co9K4rRhiE4eiYL3pTwx7XKGaetKFTa69UXL7fPUbB8gU7
         Txb3S3ulODBzH8dAt6V+idk1RLS7WcT21AFzUoM6tzaqovTnBMTSzT+c+ecU9e0ZaDIz
         LzKSIsyIarGfsvFLI0KDB6fgGdEkE7Mc6I86ozFiZVYXalxzHGynR/AQu0pceYS4PWhT
         Q0cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836629; x=1797441429;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQjNrbCHcIAZdIYKtBvjit0oJv8N4xUsFzxAwIuDoY0=;
        b=Q670PqXP+lpG9jKUCWqcmhos1b0VJ863Nig6CciLJmEr5XS2RmvBhfiSoQcYBVQsPz
         uO1YD/erXH9Ai2YnvfdggHqVATIVqwOB94jtmiaryzdrddRtmQWgDchXGUAPOxH3B9AR
         ABD6Cp36PQgSJp87BZyS0nuN6epBWFrW8sRvEo4qnkDKFTMKchm2QUwCRvA1mwJU9kFR
         KTeDm2OPlwwWWY1pz+MwXzGM1vcS2tdwLNZQF9iYhIUrDdwr2SpdCMCYuej7W1H8MWYi
         vmP3b41ME8aA/SKiMtWSKVF7ynmDDr4et0W623boph3d2G8ej5veWZAFUmmsI0s5cIvo
         e6mw==
X-Forwarded-Encrypted: i=1; AL+hErFHkN/kTDr9KnMIgSIHKdrcFpZs3wBzHhBQrybfPQorwpAMMtSKtOguKHex+FAxu9RBi4IEBrzKpamQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGULr03h0i6nxyq9FaD+ahlpYpXaK8wHK/kvOj0dMRD4KmiHcNN
	S6p1WZbPzZ7jEMbRnfIpXAMbyGODqIfwJkf6QJKpyJh4mCnoXOvNCt2i+77Fm+W7qOopbVqzodz
	ZJaZRq5eIJji8tgDOrnPjapkLZ8MwzNk=
X-Gm-Gg: AZFdTZdpnnYllMGNU4UA4l/E5sZtBmWAh5nnO0HaR+9qtjCbI3PLbOWEijFtxUv35IH
	AHceKjb4GPB7uFsDpCNWY/GvtFku4Ffb2L/bQgiVLNm1PVrWRmzdL+KFbWmvxmOSGugaAQZFiCH
	GWAnrwdNXDx2ssvMHSI5x5St+OHJKvyq/E14FqYQ3hzCzp/LKHMnxw5fh/EbfQsidh8AOvD0Sby
	8h8iDWz2+GFI0JGt0P5qVZtsUZtXP6aBtGz/JedUs6W7ytuWeAg6sCij1Hxe2+GMjPFEUpH+3pw
	68FlC7IB3Eg7/TqVoPgKvpamEeHzLZTdCiszJp2RVIOi2p0s9mm21pkf7QqwtsXBtTkJduqLkBr
	PCADcHIwrFkrfDbuBMbEirEuoK0un6sPLFI7AHNkSaymAJ2G/dv2IPjDh4kT14t1B4N0YDPrSMV
	zdMnZbaeynN/Fw7tFf3HIe//lo3AnSz2odMvsRyMIUcRZM4d/JHqnqoDCtmVHOr+1gEhINB59zN
	j4kF3IXhto9v5eibZg/BZttKdc+oC2tZoKhdJWD
X-Received: by 2002:a17:90b:1dc4:b0:3b0:e2a9:3466 with SMTP id
 98e67ed59e1d1-3b86f59701cmr3460199a91.16.1796836629170; Wed, 09 Dec 2026
 09:17:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com> <pog4hyl6QQitKUftOCKfUw@sntech.de>
In-Reply-To: <pog4hyl6QQitKUftOCKfUw@sntech.de>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 9 Dec 2026 18:16:57 +0100
X-Gm-Features: Aa3M54rNc6bsmGs70tCnVOnKRHJR53ImbJNb3cHM5SJgLAww5SKJtOHydnD5Deg
Message-ID: <CAPSPb=uX8A0Q2WwXYSqxU=oEnBEDc04FWz5KzqdjnGJpO6bPqQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
	Viktor Oreshkin <imselfish@stek29.rocks>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Heiko,

On Wed, 9 Dec 2026 at 15:36, Heiko St=C3=BCbner <heiko@sntech.de> wrote:
>
> Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Joachim Eastwood via B4 Relay:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. Wit=
h
> > pull-ups enabled reading EDID works fine on two tested TVs. Exactly why
> > this is necessary for this board is not known. But there must be some
> > kinda design flaw.
> >
> > Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box base=
d on RK3588 SoC")
> > Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch=
/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > index e869f7ecf93ce..8833d04480da5 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > @@ -348,6 +348,14 @@ hdmi {
> >               hdmi0_tx_on_h: hdmi0-tx-on-h {
> >                       rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_pu=
ll_none>;
> >               };
> > +
> > +             hdmim0_tx0_scl: hdmim0-tx0-scl {
> > +                     rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_l=
evel_5>;
> > +             };
> > +
> > +             hdmim0_tx0_sda: hdmim0-tx0-sda {
> > +                     rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_l=
evel_1>;
> > +             };
>
> hmm, not sure if that won't cause problems down the road. With this chang=
e,
> the board has two definitions here and in rk3588-base-pinctrl.dtsi .
>
> And if for whatever reason the node-name in the pinctrl.dtsi changes, all
> hell breaks looks ;-) .
>
> So I'd think the pinctrl override should do it via
>
> &hdmim0_tx0_scl {
>         rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> };
>
> &hdmim0_tx0_sda {
>         rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> };
>
> to prevent any such conflicts.

I agree. Sashiko complained about this is well.
Will change it as above and add a small comment on these overrides.

Sashiko also complained about input-schmitt-enable being removed.
Currently there is not "pcfg_pull_up_drv_level_x_smt" define, so I
guess that needs to be added as well.


best regards,
Joachim Eastwood
