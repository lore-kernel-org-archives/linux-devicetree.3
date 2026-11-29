Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795995002;
	b=F6duJErSiTfsQw4eel/lDVS8Wr8E0m5rHTqJOp/ziJNR8peuKhKYE8SBXdk7Wptm6MXm
	 UUtvkLRaKFb/fB6w4txLYp0tz6cPmeWidotrYNXVNN/ewRlSaDztK4OQbTpxjjy3LsAcU
	 7/jjIwaqJEaV8wJAa03uHlY5SdExKHPnq96ls8Yu+YjJctzlOrFfrW0miqpyGTIzefdtV
	 9y0hxXAJAVzes5TrdWPLXviEeANdKLg2TtF9YNPwFt2OjoB2TPsIQZU4WvgFxSr/gyNhE
	 rqdOvJzi9B3uT/93Xz1sDUrC+SBs4fF9XmM1r6DbZE2z2w8bfRZCTtdLzmMb4IdWU6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
	b=JdwplQAe1kes2j6uMLX/hTJB287rXSppbMTrl99Y37yi+GB6W4Hre5mtIrl6XWcc4URZ
	 ShnwS8Q5RvaVOO4vNN4b0KiPLaN0ckI7yHclo7+gYfVUHkj9euQPxPeLBXxa8htwHkNqT
	 V+4K1KUuQO1x22XEhTNC0p0bkWh8yZvApcma+Gqwh2wNWh6TTITZLUNp8BHTXVky5CHKA
	 /tip06+OWi5tT7GPPpu0osB69w92zrRz/M1YyqSsCMUL0MxPeFIdW1G7kparQ3Rujj4Z5
	 ceKi3KElKEhCadeyZU9MLFjqJvfIbToE0/NdqzW0usUPbsPEKlaHSvX74BdtvOBIDOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuzP3w97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03489606A327
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 23:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03489606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuzP3w97
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso725558a91.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 15:30:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795995001; cv=none;
        d=google.com; s=arc-20260327;
        b=Xn+RdueCmx9An6uIDEf+N/31RhJ4ZojGOXdsxZibKYlZLvrC5JxjtwXkxyHtHEMs6e
         7CINcydpytL2mSI7hwAHX0Lt6AJMYIxokyH7RAOeEdVsBjmO6cAXiJmQyXU+eDH7ti4W
         P+SbWVwuox/Cjftpud/O56bp7ol27Tdjc0AWgN3+d0g1UmBYFcqPpBMDD9Qq9+K8Tmkk
         PZ1wjBEBRDXY/MhAqLpCX+uDO5cGcm7FdcVs81V6x6ZjDOdfKydgqf8aSJSQtXghyRK8
         kHijDD+Mp4shwLUhlmzH5HmebMrqVPFAmvRsBFi1tJm2gr4ztnadoZcADlP4cWTfxKaj
         ZeYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        fh=VbQ1voGcgwdF9E74/dkAXt0QfxqSYRzIjyREnCX9uNk=;
        b=U7hMogCSjUh6wFkZmB65fBSB5/I6bV7vgM8/HBYOJav8gzJTqJzIutjpc1H0e9JNWP
         HFhUGwBiBp8Do/nEx6/UaxnYpF2xAywMnhKikz0shbqkD/pNxJ3241/blbPC1CjA6pFg
         r1UOdFuRC9DQr9YEwKPo+DFeJ1cM8tRsmUiurvsXLGV3wNFL6GKtp0x8w+Mv0BhhdumE
         UYsYYqKF8tsL52MYze69ri0en5ju135ds8pbyhevZ6WOEpAlQf9c3mWKmiN9NAhs4K3M
         mihWvGLX3HWZmRLZo+zpvr8G6msyoFmGm2kaobBICoXYNYR/1QXsJ3hvLs4vsTdjX+Tg
         p0pQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995001; x=1796599801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        b=BuzP3w97GMFVl1PCtxnjZlvPkGnFhCbg/C3V1YRLk5BTbk5UeWCL3l8aFr+159XN6C
         isUn+bYKF+tns2dtPGeC8MX9v0E74Ypic0yG1XKuzFmFjyt5b4SPnYzOXMti7lX/N7Zv
         LJhgMu07LPUye6laJsHjzpEl2DeRUTA8Avz/50lMHviRWk8f0FHKtdqLt0PoLEjksG+v
         xaNAzmLQ2hYxD7xvwXwSQahFJqVETy+p/KrTheRWp9VMI8n5AhkNiopgFMqlK4Ajys90
         L++7nNjuNE+J0PZR17hwTF779Wr6EKTxYAQL2f8vXbguvaEXlspZzAxEZm5cGtWDSm2e
         N/HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995001; x=1796599801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        b=HMu0sgW20e4EGGrV5HXJi0YGJgaM74qg0OStSjvUrAfcTMH2BwOV30c0evFFKiy2Oh
         Sr1Qy6cQA44uRs5qCJH+DPN07XW7NxL9OMSAFBCAI3+saRR6E8fHWkMgqZyDu1wIL8Qd
         5wbipPaecCmmvkK0MugFZ4nq4ICSUbIMV9TMl/VbDHyUeOuu1H0c/fUESCFvXD+MScWe
         paUVwl4mtKoDUPKnDvPxmVx3B1UY++Z35TedXHWU0bygRX24Rv5GdFUA8Tqi58HcpSWK
         ziNuekcayKp6zBvKq89NKQb2FFZxkiEZkR+bufzyxjv/oDzqj5va69rk5GqpLnFi1lKu
         My0g==
X-Forwarded-Encrypted: i=1; AL+hErEk6LdYqk2CfDu3xcolVhvSpvH224HUrZLV+gudUzHsJx/4O3Rz29DGuHWK56goyOTXhg3ZG55jK5b5@vger.kernel.org
X-Gm-Message-State: APuU4Z+040yjw94Db7vanVbjtA2LCrDQBzhxb5bjA0WmkSntfPpWrtyA
	xoC5JLuUTNiYEbqvd7/wyOXKy4+/rNvuRKWy338PSley6oFX0py/qzfs4A5R1fjsx/TlfBLnRF/
	XhDDKYRZviV894pJFNZClQEaWO7ObkXw=
X-Gm-Gg: AZFdTZckX4zvUd9pMd8NTbNEtjIETnijlvx+ho+wcHC0K0XqBM2v/fZEzvFsFaUIB5g
	WHW0iWfkoP+kJhk0IuBQs4WoQUXRYYUc5ylCnxXP7c4O6+gwBSlkBAIL521+lnr/LFPmx/C5cg1
	zq0DQusST+OOuiiwhoPWeiqyJKivQA0luhVYCxwGD+0dBf/et0Um2C3s3AkUsBStx98MvrnRxge
	y1lEEBaVYOyJ2RZkAHv3C8LdqkG+YYPRu/T5eaMKVmzEzxK9eMzfBtN/kEWB4URNO61HzgVEQSY
	caMIx3d3c5syPUSR8T5W1tAqNYel93RCPWbQn1Je4AkwIig1L4sl4AqTE8i18X0kO8xs6S2kwX9
	/ECAWOofwOtTuDsFOft88HSGJWxWFmKHDnxTT3EephIRlHzd1E7ZI
X-Received: by 2002:a17:90b:3148:b0:3b4:9a2:9a45 with SMTP id
 98e67ed59e1d1-3b41c92eb40mr33738585a91.45.1795995001266; Sun, 29 Nov 2026
 15:30:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <20261124215048.42074-4-pmazzini@gmail.com>
 <1eb33e7a-38ba-43c1-bf8d-477d75071e7a@arm.com>
In-Reply-To: <1eb33e7a-38ba-43c1-bf8d-477d75071e7a@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 29 Nov 2026 23:29:06 +0000
X-Gm-Features: Aa3M54pi1yg-loozNxx8ThrV-hhdP2rvoQcAu6qc60Mg9aWbfdqQZjPkvGPYZyc
Message-ID: <CAAxh=jvRgZMXVNQXiYU7QtcwFKn5=KcnU6W0wgM1B1n39OHt5Q@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 3/3] arm64: dts: allwinner: a523: drop the PA
 GPIO interrupt
To: Andre Przywara <andre.przywara@arm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 11/27/26 17:11, Andre Przywara wrote:
> I think that deserves a fixes tag.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interru=
pt")

Thanks,
Pablo

On Fri, Nov 27, 2026 at 5:11=E2=80=AFPM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> Hi,
>
> On 11/24/26 22:50, Pablo Mazzini wrote:
> > The PA IRQ bank is not implemented, and the driver now numbers the IRQ
> > banks from PB. Drop its interrupt.
>
> "the driver" probably refers to the Linux driver, but DTs live in a
> different world, and are independent from any driver implementations, so
> this is not a good argument.
> The real reason is that the binding changed, to only count implemented
> banks, even though this is not explicitly stated there.
>
> > This reverts commit 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add
> > missing GPIO interrupt").
>
> I think that deserves a fixes tag. Backports are somewhat questionable
> for DT patches, but it helps for U-Boot, which would import tagged DT
> changes only.
>
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
>
> The change itself is fine:
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Cheers,
> Andre
>
> > ---
> >   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
> >   1 file changed, 1 insertion(+), 2 deletions(-)
> >
> > diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm6=
4/boot/dts/allwinner/sun55i-a523.dtsi
> > index 85ef492ffeae..fc4d714a96ea 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> > @@ -129,8 +129,7 @@ gpu: gpu@1800000 {
> >               pio: pinctrl@2000000 {
> >                       compatible =3D "allwinner,sun55i-a523-pinctrl";
> >                       reg =3D <0x2000000 0x800>;
> > -                     interrupts =3D <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
> > -                                  <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> > +                     interrupts =3D <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
>
