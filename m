Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797179537;
	b=ZyvF9LvixIyHKWTYzJ3xFMa22zbDy5QidNyKQ+QqsdtvXAD1p1wYsyYpMAOTs9MacfT3
	 gFiB6we41lvdm3IBZjeS1x23ibklsLsllab1+ozBEiiWeQCGq1+1SZC/S+Pa4qcteArEx
	 mX88rZBhkYKKqICeWEM+wPmqzlR0Uot69fwZDfQQOeLLSr2b/fD7uOqr3rQdVQufAbwVO
	 NTbpxahri0xgOEWlEDb4mlXKLbVmFAxcxtkxYmB5H4zq6W2bR/hnUYyv/GNJ/aldcSXOn
	 w9yPaxoHMS8pBpVIFNQrXO2Vz6PqQDG7Sy+lm6o9ZITUPfxbrUqyN2meymlw7/kWT8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
	b=As6bf3ggFHZn1+5FPMUFDeuG9L36m1BL/LmRS5GPvEa0xjakc/+zzX10bcUjlyBlguRn
	 1n+WvFGNZIOGpIcv+LYUIWF4JXmM6iPQWL4XMyQXTCvsKS6nnKu7O9YCYdcMsGyGVbC/i
	 peyMmHpGzatBWUJVRLl+rvEC+1GN6WFtPbsMOiHtRo132S0iNSsLiobQ3dYx3ZiQtnXX0
	 wlQJmghEoDayLB/8KkwZGPSPClVrUVn1tF0f1+ziWY4xUIE73s50uZ6sQI0VtTqPLJTqQ
	 X+y8y3oSKDYiHPlwgcmQrq0/bJU7Vq7a7I8pkrw3U3+meCkcAY2zxAi6rt2s17nF/nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hjeO/rrl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8800606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 16:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8800606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjeO/rrl
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so3304152eec.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:32:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797179535; cv=none;
        d=google.com; s=arc-20260327;
        b=CtoHz3v/aPaWWYNsCqOIl0sETQm/RWcoxID7h8psiogMwix4liBuQ9iF7n5AGBoImn
         PB7RAcH3VaTmU8tMagch4A+ttfxy8PUzCCj/3tWphpd8H2D7ZCfYN6H3WNrYRbPn75rj
         jaJy26RPJwLRJclagLZiPb9uDpvMtvZ5uk38T3pG9G1U5URn5nZMI32XqOtcFe2uaeWp
         Z1QK0gKLJjH5sbEtc6OBaS8+rQ90yLJHTmz48o70TmtTXlWx6oNg2611X0wAc+i0aCXj
         EpOYDQMfrOthUoRDae1gYTeztyv8eXWz+8eW6UYezrHH9IqbGBp6b2VX9GZKl7vm0fFV
         RYKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
        fh=WfcjM6QOPuJYCxCtfpSqJ3S1D3+njjPM9OWdDNeF7R4=;
        b=XCVJ/wCCTL9dfwyaHYxQ9INX2yBc6O7noQljt7hljy80r/fhaM3K/O+RlOp40uRFCw
         RwQfsBvmF6T0ml4TSXsaUNUNZv6oJgfsSL07FAlSjb9fqposeXPxQDXOFKDegNbxRkt7
         19jU+hZK1SFxPIK3sUUtYDFRIn/2sNseiON5W+lCnVKeQh2tNCNXqdL9f0lfSK8nm7R4
         RatjLVNxPVEinzBdstAgEqK1jbDxlk4ETrB0c91jZ9+Momprxpx49A9F+odZD3aD8ebO
         yYrjKMI+JD25zfQGhY5Sio5hwuF4I7nfLLX1vSo/AXY9Ey9S7X2aeyMipuySl3AHmjTd
         s1PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797179535; x=1797784335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
        b=hjeO/rrlwer8dLdi8oXo5T5Aob4VeI3w0c0LO0xHHfqIX03dpNXr0CijGU7cOBN50B
         HIugIqTfw+CZzPEwwRg+VaeolQSzATvWaO/9Q+yJcj4Uq1gp3Il7C9TAdZub+V8VA90i
         sTm30jNCpsYr7VDSSZr/nT7cg/p5hfnWtVUdLBt+FaqimM2PYxg8UQJJLQqnruS1+I9g
         mNKoP0WHbfETM/hDTvGyyffHZkJy0h7z0l0IwbWmNQOnw/rK3on6yclSMxzw1YY8Uy7M
         Vi0UZKsYxg4LuvRK84IVogA5TSWMyTllEP7+JjtnCTk5oyiQDt5OxwvYnCAjpHpcyqF0
         a6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179535; x=1797784335;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
        b=Mnm8IcYS20PJt0ak25qfNad/FWE8RwxyZ2k/amdpDPrzNa4OtSYVTBn6IhtynLVeQe
         36GpWCIk3OlVXsLQ/5/EufcAaP0rNMEz0E9VLPcueIGIdxnasFwnXJlzAcBOmz8FbZLi
         N6NLfmiwsH7y+24j8IfZPS3n6D9LoZBK9/4WsG+X2S09nBWDDnbAzhDPyojViHmRgpf/
         7jjk1sa3EW4dSpHojydSf1t6OlPmFrBJjpn69hYgGjXb3DPB4FWGR0/3eociwJfJuAKe
         tQulJTPIZPvvPq8K3lMo0zUzKRgydb//WC8f8OvDRcL958RHkR6xGZJyiZHKa0uwQ0qU
         rK6A==
X-Forwarded-Encrypted: i=1; AL+hErHnRfIW9OX2XiAJdH1eOvEcT8gbqH2LHUvkDRdBpk9a1YH6zeygFMCnUcSLmrrkHYwz22KBAszFbtBZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGlet77CzUPU3fnY+ZsWMf2o3+TqOZdGWGDfadgLo/v/c2a3cRx
	Htiu82J4P1bzzjll/oM6msUEWAHVPRox8ifdu1vhTyRCN+ae+8LPVPFeCxxwK4/JFadkc6he0hi
	edggJl6icTs5Vgupludgp2T7w0/rQ3W4=
X-Gm-Gg: AZFdTZe882OySCr7ee1DCqhJWd1MS0HVMRUgmmTJ+gFSpaRZMsd5ouJi6a6BrSXPLIF
	lZXYzsRz1NRu94BGNiwR+acC3LzGbuDHLPu1JRyl8siwA0Kk/Uh/KLmOqKcAqOmIOk8pPWKI0U/
	btWEHoXY45KjC94lirq/BVGIgfdfYi5FzHUFMrDVlX7IrzNIIQJhaetnxoYKoB2S9yuUVLknsKG
	dAhu93LLqnmlb3r1wfWTacSDY2A17Vte7WSHUE956nuaRbXlke6y+N6hTxWOcg1XQSP2cGpxiyp
	SHWE52fxWhZRVvUD0SDIBd7liU7jd5uady5wy4w1oBdh2FaUxI1XoqgK6cBy+3yGQdmaaQpY2Mm
	oZNhimESelmFUSdfgbaMLXYzN1q8LIDbeaqKwtfNHXT+AGp6WJZv/zi3j+ywP544Yi7rY7Yt3Ee
	e3MTiC5yKIJ19lFV4BPY+Po/fno8jZTg==
X-Received: by 2002:a05:693c:2d92:b0:386:c5b8:960b with SMTP id
 5a478bee46e88-389f6343912mr5712382eec.17.1797179534667; Sun, 13 Dec 2026
 08:32:14 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154802.5990-1-sidchintamaneni@gmail.com>
 <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com> <CAE5sdEgCBdX9xnYrfYBY90DZfYae46x4uEeuSJJ7p3_+4moiBA@mail.gmail.com>
In-Reply-To: <CAE5sdEgCBdX9xnYrfYBY90DZfYae46x4uEeuSJJ7p3_+4moiBA@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 13 Dec 2026 18:32:03 +0200
X-Gm-Features: Aa3M54oBlZb83NXa3qOAYtrBmMsyXIMmT8J6A-37vZwUaUrvJa_vy6HaYYllGKo
Message-ID: <CAPVz0n1nrMYKjugpavMya63kB16kK7rWj76r1fq2gGHeynL8uA@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to
 the DFLL node
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, linux-tegra@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:1=
2 Siddharth Chintamaneni
<sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Sun, 13 Dec 2026 at 08:03, Svyatoslav Ryhel <clamor95@gmail.com> wrote=
:
> >
> > =D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE =
17:48 Siddharth Chintamaneni
> > <sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
> > > clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params(=
)
> > > if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
> > > property, so any Tegra114 board DT that enables the DFLL without
> > > providing its own nvidia,sample-rate fails to probe it and gets no
> > > DFLL-backed CPU DVFS.
> > >
> > > Add nvidia,sample-rate =3D <12500> to tegra114.dtsi, matching
> > > tegra124.dtsi. Existing boards that already specify a board-specific
> > > value (such as tegra114-asus-tf701t.dts) continue to override it.
> > >
> > > Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in t=
he
> > > board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
> > > scale up to 1.9125 GHz.
> > >
> > > Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114=
")
> > > Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
> > > ---
> > >  arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/d=
ts/nvidia/tegra114.dtsi
> > > index a5958f3a965b2..74c35fa3a4187 100644
> > > --- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > > +++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > > @@ -987,6 +987,7 @@ dfll: clock@70110000 {
> > >                 reset-names =3D "dvco";
> > >                 #clock-cells =3D <0>;
> > >                 clock-output-names =3D "dfllCPU_out";
> > > +               nvidia,sample-rate =3D <12500>;
> > >                 nvidia,droop-ctrl =3D <0x00000f00>;
> > >                 nvidia,force-mode =3D <1>;
> > >                 nvidia,cf =3D <10>;
> > > --
> > > 2.50.1 (Apple Git-155)
> > >
> >
> > NAK, nvidia,sample-rate was now added deliberately since 12500 rate
> > may damage other Tegra114 devices if they do not overwrite it. See
> > here https://lore.kernel.org/lkml/12734451.O9o76ZdvQC@senjougahara/
>
> Thanks for the pointer. I'll drop this patch and will it be ok if I
> keep sample-rate
> in the Surface 2 board DT instead when I submit it upstream.

nvidia,sample-rate has to be defined in the device specific DT, so yes.
