Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981125;
	b=WxryJi+Vh9YBHVxQncogcXTivuQDyH/If7aazlmBcrNSy4pRtX4XTu7HNblAIA5SXAbj
	 8ldc3iUn961yjhxQnTKo4vPdktKiu7w3+gYHaOTOpoXV6Rz4CsCPgxKZu68wt8uhxg4Uk
	 TiBy3Igwsk+ukWORz5caLw1tvSGSGNME/2w/3r7byvCCnVqWkjPmJeF2TZd5v6zmXiSiL
	 p3dKUJBex3fDqxj+AiDiwAnKXkbDO8VAUKy6RfHvg5ZM41emQ1bLlVqewCNspeHu6JICy
	 LKLH65a72TGey8vcmwEPRDSqJjEhYZ9E9daTCYrlyLZ5eOerYgmT414/lHMo4Ns2PdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
	b=tbWXRTNW7LtibjUsGIRK+DxjJ5R3DcBLfNAUnnVkUM95Szr+S1UVkmnNIPUUV16v5252
	 6RKwjNzFcGJxX1LRswtNwGJz7Z3ryS0f7z7zHMaLEXhVvP59uL7x+gT9MdfODo/KBmDcP
	 4klFToonOh8UngmTdi9NKVdp3cIk4NUTcn7x9si23febvllQY+cFedBXi9HN8ROnzblXu
	 aM4xkk29CjuqX19Q333cRys35WZx/luub8SmFhoL9x0FIXBcJgySZD41SQ6v9+LtHyAzc
	 duOWB2lKIcWjkzcyom8/hRIGbRk9NKU7oKGcFLB4fcnDm351N/3E0qImKdyQ58cHpsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQMsSDv4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EB0606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQMsSDv4
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d556c05dso4068996d6.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:25:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981124; cv=none;
        d=google.com; s=arc-20260327;
        b=AuRJgnx8yiWfmMjYdWeYFqCgDsKV5/QslTmRiox4tcO0dAtnYCJQ/X1sF24OTZmFCm
         QcdM3e/mPkqjZ4DcxlERR6bAt78eDqBUiKfcHzD8Zrzksotf4OnzCP4jSdoRLTy51lNg
         wiO/g91t00hn46R/8Tm7Yc7u76eB2T3+Wa8qshLaSYIWY5LER6duTbCiot2wTkNVwOHS
         cIq82u3mW1dEoXU3PB0o/V5m1eKfO6282cHRUO+vUMe0SRMzfxq8pPkp6MRSlTGULqCA
         Xg9LgqfWwbjZblJDgDmTYNM/0eWCNzJ1FdLjxX/BIbQ0rFB6lECNNGJLE9BacbkC1DtW
         75Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        fh=FKDYjkxy/arzuoTUbVkSGcQ7E4zvVrKXgL4UDJXFCu4=;
        b=qFqCXJpUzLAwxB9GdxgVkhbwpnmFM/7CJtz8kLKjMdbSxWogyXAdPxHsnsce7EYvnZ
         CtKns6YaHtWVeejIp9CqOYQX7170lqRmK0RjrLFgUynY6zpnCXqMCZfQjKSFhpwlTfbb
         3oaMEFGEj0cs2bqfyHi0437O0ZFfYLvJVey6LXdaQrHSx+yBHJgRqj0r3lsht9E/+Oaf
         jjXk44ZbmEwsysQoJnys6aRp7oYdisGk6+phgFJh1KG7/U660noXOUbfUWgCeuJBEjd1
         4Z+l7I+mFT9plgPUnjr8OwHtFphWo6FAVjFvsWJ5mMClzHGcy9u5/Sa7yz5oEn5h8ebG
         7p0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981124; x=1797585924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        b=KQMsSDv4yYYi9kFZYOI9P23CgyN8hYNI30UAJRwIrsQwJMdjSMRwtchE1x+PeAaqW0
         jLzdPyg6IVSZvRV/0NGrBE/Nf5fNisw8GJXjuEkDR1QBKzcwVuJEPcnAaIA+GjbBE7AV
         7EpVoOwVLdlQUo6JQvt5yhcrUSN3Sdn9zOeUHRNt6w83EW4Nf4K5VBDHbFuhhordc1kO
         G+2hxRgD4V67Ki2NOfdkvD8htMSlX8qUtSBZdPTMwViG7RUIDaRzLkr99bU4ikqhaLc6
         KP5J0nws+EnZD5Qfoku1e+nOarrkt4aCr0+PIUwyjG7bAIl6PM7b+oLoaCtnzCtDNnzU
         QDGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981124; x=1797585924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        b=WGJGCv/C6fMNqsoQFu8NAV1qoCx6eHVvcDpfp1mYp2rTy8V8tuW1p48jgaHicpw80K
         zKReHCQgsi1S10QIHuXpzq0ackpZVmxaApgNJ+XpgzKfTzIgztz8xZbFtnIrcLOgdHcz
         cTJ6Uh1y2meXie8EAwkTZ3DZ/Q+QQ7UN/AyBs/2Oul+XRxbzYUYB9TTNw1R1gJkhhVcL
         o+5IWpPJiMy5O0RDQsA3bkc85ZvaixzLkLTjQ6Jp/lThF1045+g73I9WwkD8fo4Yf4Sg
         kkgvWZua9rnoSINflPvsz3rOjVnRdb8GGnEDTbYTV9br4oFRFkFInFgb2o4sLHGOEnsW
         MDxw==
X-Forwarded-Encrypted: i=1; AL+hErG2h5obNY7PJupbgToAcfj+1hn0GAAJFmuDPx9EynZnTkbwGVyZEDXsBetoPW4/d2fKkvJxoxm3cEmR@vger.kernel.org
X-Gm-Message-State: APuU4Z8v6Z19tXmklpddCuaKXLAKbcJRNLs40YAZJjJP37rQ5e+myqRJ
	gUfPP4FQUntQUx1Izuq+TpKfHB3KB//KWd93Fptnnj5m+Ohr3kz32BdO0u1dP9452zhbj6w61Jl
	TY1nSLfv1W4IsH5j/jxYcc8UajnkKnMc=
X-Gm-Gg: AZFdTZeDxflZFN3vGaz3ohFDGumf5zXOeSWSsKPk742LYKcoa5szb0eJ1969RhP2jTr
	6ivyCe6f5HynzxasH5vXpdmXsTdEOPpqHcklnsEZPrkVnZLNdTor60rBEbcNGcZFqTbkfvbzUS0
	ZhjXLG/hp+Q5z3FPPxjJdDCxRL4hF3FR32cjFnsttydDbD5o1I8Pj1HlfoAQtiCRJyzC45+0wu7
	k6gCXoTXWyJqUnAUT5xSFPIdHPzfXUFxczkOEQ2lgLz2ugvhsF7vVeUg4gYP0nDVlgYG00Cm11U
	Lwu0usaxlk/L+eQIoOpsDBjKQYaVCX+aTizP7meghy5wWOG119TTM2PcF9UoIBfUAvl9CYpAIwD
	LhWPlqFa/FaQVQJAGaAk1sQT7SMiE+PThyR0pJgc=
X-Received: by 2002:a05:6214:4012:b0:91f:2374:9b65 with SMTP id
 6a1803df08f44-923eb44b090mr7886236d6.21.1796981123809; Fri, 11 Dec 2026
 01:25:23 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
 <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
In-Reply-To: <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Fri, 11 Dec 2026 17:19:20 +0800
X-Gm-Features: Aa3M54ozQMUWywE2d6uwh8kTC28sCDPOOTvgAiOmO_iBOCcBVbwvVdwlSLyNBng
Message-ID: <CAGfYmwW3sZ4O8F9LGrEuEnEL04DPpz-DkF3i-6yHOzyCWiz5Fw@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: aspeed: sanmiguel: Remove HSC nodes
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Patrick Williams <patrick@stwcx.xyz>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Cosmo Chou <cosmo.chou@quantatw.com>, 
	Mike Hsieh <Mike_Hsieh@quantatw.com>, Mik Lin <Mik.Lin@quantatw.com>, 
	Potin Lai <potin.lai@quantatw.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:37=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> On Thu, 2026-07-30 at 21:11 +0800, Potin Lai wrote:
> > Remove Hot-Swap Controller (HSC) power monitor nodes from the DTS.
> >
> > Due to design requirements, the HSC driver probing is moved to userspac=
e.
>
> Can you please elaborate on these design requirements?
>
Hi Andrew,

We received a requirement from another team that both the MPS and TI
HSCs need to use the same I2C address. Since these two HSCs cannot
share the same driver and their I2C addresses conflict, we are unable
to define DTS nodes for both HSC sources simultaneously.

Therefore, we have decided to remove (or disable) the HSC nodes from the DT=
S.

Thanks,
Potin

> > Removing these nodes from the device tree prevents kernel-level automat=
ic
> > driver probing and allows userspace to handle HSC device instantiation.
> >
> > Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
> > ---
> >  .../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts   | 44 --------------=
--------
> >  1 file changed, 44 deletions(-)
> >
> > diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts=
 b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > index 3cc6e772cc8c..98f224d2c091 100644
> > --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > @@ -442,50 +442,6 @@ &i2c8 {
> >  &i2c9 {
> >       status =3D "okay";
> >
> > -     pdb_mps_hsc1: power-monitor@10 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x10>;
> > -     };
> > -
> > -     pdb_ti_hsc1: power-monitor@11 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x11>;
> > -             shunt-resistor-micro-ohms =3D <1000>;
> > -     };
> > -
> > -     pdb_mps_hsc2: power-monitor@12 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x12>;
> > -     };
> > -
> > -     pdb_ti_hsc2: power-monitor@13 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x13>;
> > -             shunt-resistor-micro-ohms =3D <321>;
> > -     };
> > -
> > -     pdb_mps_hsc3: power-monitor@14 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x14>;
> > -     };
> > -
> > -     pdb_ti_hsc3: power-monitor@15 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x15>;
> > -             shunt-resistor-micro-ohms =3D <321>;
> > -     };
> > -
> > -     pdb_mps_hsc4: power-monitor@16 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x16>;
> > -     };
> > -
> > -     pdb_ti_hsc4: power-monitor@17 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x17>;
> > -             shunt-resistor-micro-ohms =3D <500>;
> > -     };
> > -
> >       pdb_ioexp_20: gpio@20 {
> >               compatible =3D "nxp,pca9555";
> >               reg =3D <0x20>;
> >
> > ---
> > base-commit: c2b9fc3f7091157518a3ac2282a0a8bc797c227a
> > change-id: 20260730-upstream-sanmiguel-remove-hsc-nodes-b99c93ec0d9b
> >
> > Best regards,
> > --
> > Potin Lai <potin.lai.pt@gmail.com>
