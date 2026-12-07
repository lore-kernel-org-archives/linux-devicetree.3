Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675740;
	b=IuCX2z2FyIgTY7EQO4hvy16AGlDFKs0zaxVuHDwZuxZImjjGTXLJxWgSvWqXE1eNYiyF
	 JbdR01kohEB0PDocmppMhUjAmtqjXjHMJLSZoMr7Y32J86ZLgY4RlAmDPULPpc4ifDzM2
	 MBhFpIDKwOXtQH7oBTsvjcX4KgAKMoVpK1IlhfGiTMddJUXcbi1FNsNZ5DUAWWy5OFGeZ
	 IKwaCxYcj7sFvNClme1ySgYOZ7IbQ3XHh37cmIZaKWkn8vp+Eb0qxGuJwmbRtwQqrNc+R
	 bbmD/ANcwQqO3qp7fNMITFz1zOg4/w4Mj+SfqrHP1oaQD0QP4pZE1Ewl610oI9xuZ2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
	b=B4QyvvRMLNM20ADs3Jpgq843uJChsGCtI5361K0Oa5chDSDOXa9EQZPSREXSdKLS12aX
	 G/3HqH7By4N4MbnLti8GaWzmzTqdg2lz16fq2sfX8//wAZUr20XVlbzV1/d1cn4mQPaTx
	 eFIN2N/aO4mhBrCVekQTjKwhPNWtdyh4BW8K4VzRKU/bji1NI5dhbgMwhUrPLHphespIJ
	 DPIZIlhlEqEwKeWJtpBlcMDOVx+oDRnoOu49kNrDvIvxotRjvAJADErnb+FwCN+CgfiDy
	 7YU9cxfilPuZ+Gy9wUJAgwAiFA2ryewJaGI3+vz8Oigk+aURMzQKRhcX3rP4im0DOLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmAFWHpo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665AD606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665AD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmAFWHpo
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so1180125e87.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:35:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675739; cv=none;
        d=google.com; s=arc-20260327;
        b=gEGfrbHpo3M7m9hVh1S/bKcZmrJA9r7en/VtH4Q4owUTVltlSV6UThaMUtNPUPt85A
         j8/qqIK/kF7iyIZtHfGt/PiM8uP0gaqPgBu3qupizwA20TagukAKFAEimSM9cXoYILoZ
         l1p5lQ8NkJpEAHQSFNZyiqF6SAJCtxQBWheX6vkl5ZnjltaypPygaMcz+XHX6rdJX+Qp
         pOdnsJjQ7ynrNdXg6RnunUKF7l3cudKEIzhKiAZKQAUzrxti2YDMiM3Z77vyaXw1SQ76
         HXdovPqWgfSpKy6F88d9DfO+3oRaitQPfJrhmrwJzQ77n5pechqn8Pklve94oArvHLiL
         583w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
        fh=yQ2BMABZHoW+cHECR3b8ejizj09Wp1HbGnL1T3RKXUM=;
        b=O2YIKPCjLt1UUiW1QSEP4/jV+Z2ErwI7x3iEVzbv5N2zowm+qrknRk7J0WlVpCF3sz
         XoLAHmE4kGw0HLlYqpWr+pHPRDKp0WbcDJdBTnJ+jtx3ybnvbRxi+GZwvKrshryLDU0/
         Ks54uncA9bqceEZV9kbCF8pLpFtsEzjRZIUFYFgWtRy/8kHdwED/zZLeh5PenG4pBm2l
         lvmkYIwPqZe0/dxOom2PqRXxSDmdAfOz0w0vhrG0iNY2hfcruuXYSS24gMPm+eDFeHgM
         HxHIiPierrh4yFOIExF3yhi1msETFpJz4TdRAE/s6D0HkPXSbPIaJJiH4m8ZP8xAwQw6
         a6aA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675739; x=1797280539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
        b=BmAFWHpoMe5NyqAVaTdyHKOeAm74Zfs4wT/LVl3a2Yonqmhq+vB1e/kQ4LV23/pZob
         lWXMTGEnuPY2XqmiF9pgWXYSk9UiSIcrQHasflYj7iLE9fdGykqjK+qUG/cXO2E8luSd
         1FJ+Sh6hRp+xMPZLkeSyrYRhkzQHQDt3Nb49bDQ0IXaF8yOpDcq/dvNfBs4Z+F72mg47
         FcbrowsC7YpvCIUtHbXf0UjEZuSxdhGpPsBDhTQiQzN3u1AGr67nuaZWHMAvmodjnl9k
         +hnH3ENW+ovzvTU95oXEKiVLsxw4L4XsYscMkK2n6qGPHeQ2yzHcdYHMDUddNKIS7alg
         w9QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675739; x=1797280539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
        b=r35B6SYzNmvZlMbkZiDmRKN/4vse5KKaAMkMhcXE68mvVBmEpXmYcvjS24PvfDO6RC
         CkbF4VHIIts98i5vy9STA0LmcqieUU8XDrMdlyP5y1XuFPQeJBJJI+VfM+MzniOxc5g1
         pwCpHlygBChSV3DTFXe6Txc4PAvBXu8znGeoBZvvknm8WK6Kbl0XPRRQ6UlzSPCtu65b
         2uGPsMvazwoHD3ttHKsmciWav39DJLAKSNc646aQdU+rzPEkfLNF3quD/NEmIsC9sjin
         HC371jwaJmRuEfzECqwfJuNrMcPzzrvxl562koUPxonvtpfiro3OUzyG66M7QM51x3Vv
         TgEw==
X-Forwarded-Encrypted: i=1; AL+hErHkfKEXn10nnDyE+7YRknCDF0uuxDaXT5zybz4Vg+K/uGVoe5/dLj0jV6OtYyYlimZ8fjlDDJmroGo0@vger.kernel.org
X-Gm-Message-State: AB4q+uE1BUjTpiExLXig6I6b4jjuX5krro+r3UHObRN8BTyEHhAIS63z
	tKVBqO85ZHDmDP20BUjZo4L1beYglX2J5YnDzO9N94myvBjXRulIPKWxtausMq2RY9b193MNDak
	g93/w8woe3Tk9/PP6f93JF7j+DRTTrN8=
X-Gm-Gg: AZFdTZdY42ZEmGvJcf3h76oPzkEQxzq4Up82a8N/1TnTpx9NWYW3oS/AcTSUsG/V3hh
	z9kZu2c4ojJWkJBFNtJX0n+hl0IrBSSh9epI4ohSHf+flLLrOl8MyQbn/SQ3Ufa69PybK/3G1of
	Tv3C3RnRcFYK9u1Qu0Ra0OIw7Usc6iKdMO2yK2HZWX89+8x+alKlogGgGeTAPiOHqJ0rYLy2+Yl
	W9+pOEEGz9sbxyFmDfdjV+8OHMyMvxPg7fM2I8xQRic3i22rirm5qt5pGSYMnD93/IwWCrLRi1u
	wY4y0SZMGIkv5ruTlW6sKZ7eEzNbDfqN4ysDrygvIU5LjfPU8WdCvfyQb6phFoDa418trckAI5z
	Agm9J+wi52mdHE6bdhSdarjoSEZ4rlb4HsLkhnJDn2jy9dPqZ5qvQwi97+vH3EsTFuJtzRJM4p1
	TgaQOkisbyGTxT8KyaLMOlpoMtOA==
X-Received: by 2002:a05:6512:252a:b0:5c3:5fb0:8519 with SMTP id
 2adb3069b0e04-5c386165aaamr2805039e87.27.1796675738535; Mon, 07 Dec 2026
 12:35:38 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207193010.158276-1-festevam@gmail.com> <axcRKv8CICV28Zgz@SMW015318>
In-Reply-To: <axcRKv8CICV28Zgz@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 17:35:26 -0300
X-Gm-Features: Aa3M54qaX5DUB7f-CnCB6-YFXLAY0X3jbp-e1t71tIgOdEtcc-u8MkvSBbXfOaY
Message-ID: <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
To: Frank Li <Frank.li@oss.nxp.com>, Gary Bisson <bisson.gary@gmail.com>, 
	Eric Nelson <eric@nelint.com>
Cc: Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frank,

On Mon, Dec 7, 2026 at 5:04=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:
>
> On Mon, Dec 07, 2026 at 04:30:10PM -0300, Fabio Estevam wrote:
> > The 'gp-gpios' property is not document in ovti,ov5642.yaml.
> >
> > Remove it to avoid the following dt-schema warning:
> >
> > 'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'
> >
> > Signed-off-by: Fabio Estevam <festevam@gmail.com>
> > ---
> >  arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
> >  1 file changed, 1 deletion(-)
> >
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/ar=
m/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > index 308db8af7371..a94428e3c25f 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > @@ -366,7 +366,6 @@ ov5642: camera@42 {
> >               reg =3D <0x42>;
> >               reset-gpios =3D <&gpio1 8 GPIO_ACTIVE_LOW>;
> >               powerdown-gpios =3D <&gpio1 6 GPIO_ACTIVE_HIGH>;
> > -             gp-gpios =3D <&gpio1 16 GPIO_ACTIVE_HIGH>;
>
> Actaully, I want to remove it long time ago. But I am not sure that
> gpio1 16 control what. GPIO1_16 connect to PIN33 of J5. But I have not
> found camera module's schemetic.
>
> according to datasheet of ov5642
>
> F9 GPIO0 I/O GPIO port 0 / AFC port 0
> F10 GPIO1 I/O GPIO port 1 / AFC port 1
>
> Most likely connect to F9.
>
> So I think it'd better fix binding to allow control F9/F10, even through
> driver have not used yet.

I'm adding Eric and Gary in case they could help clarify how GPIO1_16
is connected to the OV5642.
