Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797178355;
	b=ql3GuXTtNE8Ze9t+GIyUAuIFBvteKsPhZ7/1lgWPOHfYh8iJpGUfK/NQJD6hhN5Vx0Us
	 EdaVYseIJeyMmCGbS3s0C/RAYI8+LXx6iH30XDO2mjVqska7tp2Ht8+za+hoiJmxhRN22
	 jNW9RPGpU6d8LMCpV/CCZriCgpJDaSBD3uRMqjvpcjrOMIbrhem4LrMLfrl8hNg8HYDIW
	 Y2pGncjRV/CuN+VzOP+my+g+QtQ6CpFFPCwmblVSN4NnyXdjQVqirgEQiEUjpstHXzbB6
	 EEAGC0IFj9ryoa9vT+oAU75/F06HEp1GGEvM1FwDTRXSbVT7Fd3vkhZ1qcJYvZsVI5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
	b=kdkujXfzVUSIlNIhUNuC3RUF6tJ9kqA/lc9DTLwcbaPDdSZm4CzqHUwSTv9UuCxrHRvv
	 6X9EkFQwknpw2ccjIyniumBQpo3A6GcRHn7+2BvfuwGAvjxOiqW4ui35pGPM62AbOiEZM
	 aGKUJU4hwCXKaNWvxZai6QLqY1QwbcNt/CwbR56Juk9mNr99bTnnTKMS62h6HCRzKztc7
	 sE8SW/p7ob89hP1BWNmEXLjSlOtudaSARJsF+gk4OtLJRg6CP93qJ3xuYoX0wjLEG4A/f
	 mlAK53w7EyBBv2TXcf7bTrVQvHmME2mUSOrq/hZi6xbbznNLMB2CoiB/yvCR8SYU3kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knYe+WG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437FE606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 16:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437FE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knYe+WG6
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b0d126f631so21216787b3.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:12:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797178354; cv=none;
        d=google.com; s=arc-20260327;
        b=YpR9nZE0/ca+teOTVqZCGDFi56WOTmcH7+UC7X5J4y6X/N1h5ZM1kXWNaihx/BnMQY
         04RMIEXrpmcyD4bmPQDusFdwkdsgXs5FiITtCt86jLJHphBmontcA2XcvmkR87ny6kNq
         wW++HxkJ/pukX2l+Rjl7ijwZdNg5y/0ZAtl1dqNhnsd+l+yrz0D5K8D9aK/GJudY1hZW
         3CGz2wFRgALA2J3YJ/Yd3W77GUwez2EJ9V/fNWxcEEShBWQMXsA4+e9pYsYLU56a0WHy
         N87uiJHzkYYC+8CiT0Z+5oJrtlRpBz3Y3oO8Kg59HGkbrByO2FLZWu2hTq+UldKfov3n
         Fakw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
        fh=8sce/P+vQgEBwnbxD+vQtclikCRkrXzAKyIEh+G3W8M=;
        b=Bn3B0SjKWgOEjCHOrmCfszr2FatlmCL6NKhMaL9k6k/X33W1FMssM4Sr4G7STti4Z1
         rBQkIRIZtlUipaBXb7K8FSyM5ikWxtMib7TFKY5WRBz9gVnEp3/veEQcyIGYQ6ZygrZT
         p3DtcckCHOBrazmOYymYfE/nk+HSUiz9eIzoCwUHWVxohsmcJnmFbgXwF9xzdxKoTHtm
         eeS1gbY50RImCJN6dUvoG4jk/mQiz5A4rZlQ+GdiL3/BMRH5sz5QEHxmbWLS5bAWb6R7
         XZcfmMylFSUcrqK/VrWXJ3Q9rnS6JsMw67BNtN//FnlQvY3wNRUhcq99Q2Wz7TDeflwY
         rx1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797178354; x=1797783154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
        b=knYe+WG6zWi6SiU4bTgGIaCctE5D50FWcqY0YnBaVAabuHc2LzMni3PIGVTjeVah+h
         DGua6H8TAbhzA0gUrePMvTdAciUXYNikDuQCpciX8Pp+UDyvFI/G5GNzrisOSzpW35HM
         Zsm7L8IaOefGw/OmtgIHTNrXfiQyrAg0nTr0akoluSUoni7baV7O7eUJKRotDceLwQ3o
         GDSkj/HWdfr5i+ZoJaqKkRvUemLWIm34mtdWPTuMOKwTvEeNMPpKHcO6NUGOk53eH7tL
         dwlA6fnb9G5MmLLEhdKJKW6/QZkypxDC43jns1+2N2geITXDe3oRurVaHW7cN8o+e6xB
         VrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178354; x=1797783154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
        b=Qh7qMe0hQbslzMOui2NnbgFJfLByZwrlDjvz8ZxrLfpzozZO/E1ZX1kdT6OwzkF92I
         vg/f+EXiBo64qzj1bOMbDAHmJcxQsuoodrBJVb7al/TETZEdNeHDmgRb3bGyEY2wGvGq
         Fpa9QG0m/8o5kv0AxmD5kWy/540ffYGkpgZzeI7h1xr+Wo9yqVYhNUV9EBHr9nqCaJFP
         cpCYKFhmHlcLiAvutNtZEeC4bijqQxo43pbTW4RX9ojmcWNJMxqADlqpYWyinIBWvDlZ
         c30eagktSj8yVq2D7TQqtrJQ30lnQpmLCytDF3r1AR2ph8MdK7OYYHCVw0dypmRMJ2pV
         eNXA==
X-Forwarded-Encrypted: i=1; AL+hErEBcPNVTWz5CdGzDqy+/MAejBwPFLoxlU6Db1mBxfKsCLhhTeEs00AmriP8oq4txIXsfD3WaGC/i2UH@vger.kernel.org
X-Gm-Message-State: AB4q+uF4rjBL68bm4XhOH3mNy4Cl6nDZrfRi3H//CLu6hgC8uAGDSRvZ
	aGiwY5HPGJ36/t5v00XJ4quAtUzeAO47LVmLKPSNUkiX21NSx7PRVlQoV/Bd12Egj6WklRybisi
	xLtRDc97lkYeB6Q1MgKSBMvi5dE9r4bk=
X-Gm-Gg: AZFdTZdx13cWssZtWGmzx9lMxQeDQ6Sk7Il+3z3F1smmf6g+OltC0nVVe3yRy1nfNX7
	RIMWYMwajHPbz3KglP7wUy2SYlTpH1Cl3ehnApkaOmwmQS1r3+F3X37oKMs7eB4j4AMVtAdotjQ
	GyaWSC7UzQfkmqVcqGBNCjYIHpTAcD3XaKrRHNpp90V30af9bef937nBHi6bPOJ/NC/RCoicZft
	LU1QVVYkOuTBQGuX4F7ZtPCJQp4cCcScWYv2HLtJxjkQ6mbFBdZciq2CsXSzBeE91mVcGfLSihx
	4Y4t+rtSIdBMn5RoECzsWbdsT8VBNBwcSXOf3XxgOnhWrWE0lKiEs8MvumqCJfgXAeHLmC6EYS9
	NFXID2OLf2IJcevTgaTfAZuJ0AlI7pNNBMEbb/6VDx/PrRx/QOat7EvDy7ohy2Vj/vBw4K9aLN5
	i8vnzqrjDK09oTRffkGgABqdQ5iYddvvUH1un6pIaHXecCjJDLbjvEtRVFCyyXZDfft/BxyyxNB
	BI5VZZbwlR5SKMtm2HRCUC4bQ/7pNMIUDjxfKtlbm/LG6z03bq8sSqZnk+1hXOm6SvTQUISZ+Vj
	KwPPyIAqZ3pJ
X-Received: by 2002:a05:690c:f09:b0:8b5:2fa8:a678 with SMTP id
 00721157ae682-8b77779bcebmr15737337b3.14.1797178354223; Sun, 13 Dec 2026
 08:12:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154802.5990-1-sidchintamaneni@gmail.com> <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com>
In-Reply-To: <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com>
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Date: Sun, 13 Dec 2026 08:12:23 -0800
X-Gm-Features: Aa3M54rdSObJoZ00t1SSIBhOHuLxAWoOe6SlOHEl21ye0QnOraS8TfA0wDYP6gw
Message-ID: <CAE5sdEgCBdX9xnYrfYBY90DZfYae46x4uEeuSJJ7p3_+4moiBA@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to
 the DFLL node
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, linux-tegra@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 13 Dec 2026 at 08:03, Svyatoslav Ryhel <clamor95@gmail.com> wrote:
>
> =D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17=
:48 Siddharth Chintamaneni
> <sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
> > clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params()
> > if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
> > property, so any Tegra114 board DT that enables the DFLL without
> > providing its own nvidia,sample-rate fails to probe it and gets no
> > DFLL-backed CPU DVFS.
> >
> > Add nvidia,sample-rate =3D <12500> to tegra114.dtsi, matching
> > tegra124.dtsi. Existing boards that already specify a board-specific
> > value (such as tegra114-asus-tf701t.dts) continue to override it.
> >
> > Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in the
> > board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
> > scale up to 1.9125 GHz.
> >
> > Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114")
> > Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
> > ---
> >  arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/dts=
/nvidia/tegra114.dtsi
> > index a5958f3a965b2..74c35fa3a4187 100644
> > --- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > +++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > @@ -987,6 +987,7 @@ dfll: clock@70110000 {
> >                 reset-names =3D "dvco";
> >                 #clock-cells =3D <0>;
> >                 clock-output-names =3D "dfllCPU_out";
> > +               nvidia,sample-rate =3D <12500>;
> >                 nvidia,droop-ctrl =3D <0x00000f00>;
> >                 nvidia,force-mode =3D <1>;
> >                 nvidia,cf =3D <10>;
> > --
> > 2.50.1 (Apple Git-155)
> >
>
> NAK, nvidia,sample-rate was now added deliberately since 12500 rate
> may damage other Tegra114 devices if they do not overwrite it. See
> here https://lore.kernel.org/lkml/12734451.O9o76ZdvQC@senjougahara/

Thanks for the pointer. I'll drop this patch and will it be ok if I
keep sample-rate
in the Surface 2 board DT instead when I submit it upstream.
