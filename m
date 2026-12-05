Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460254;
	b=4jtuejnw9rMsdfNRd1PoE5hdW8tFz3Hpr1xuF9Cp4JD42fVwGIlLhGFJENqyeUI2078X
	 I4Y6/QQV3H+KEN4EBhJdie+Q2WCV+KowLUanUaL6Co/4DsH1q4KFrejTtV9VYvYyppD+I
	 YflNNiUd6Tf4om718PbsTDTtvNiSd6ZtQUl25RT65Kil2D67vfkEVXgYzoFQ9NBlNmrw5
	 3arvQ0s8hBQks+VQIqytWvtQUUOsqiwOlt0lffF1gTaVxMqNClGlQk4fNJ4b13W7iNpyN
	 MeqardxDlxwVuyCY6rD9jtYcNbFnH71GN4ed2ojgB5T2pSrv9W0T6lD/zFiUxyq7E1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
	b=eWs68MYVOos18/hUvjrk0TVlFhM+h9UVjk0UswmgNC0+fzIhbCVA6T4e7z6MiiZoxITm
	 QkPYO1TxZTyGQxD6cYEdOeaMJVDBvkfv5xgI+qrPlhPkMb2Fu7Z3ECDmr5CwfZeNzW1t6
	 Kq+LCqI27Vja0Tzv2PESloLoSkccdSvgixlSgDsUM8qWhP9q3ncjOB+FPx4RYZq3x/JkZ
	 x4btXM7eUx2bYvJuTmAUMab0SupU/rtCxlaLWaDF6uNvgPePxArd8X8CpQwG+vq7JfSoA
	 y1yojGc+AxPTYfcJfe9XP2Vh6WGrrd+RlMLCrlYiOCJf4hQi2AYW9eUB3/8coTDFOog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tO80+Kvm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A7D606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A7D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tO80+Kvm
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1784051c88.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:44:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460253; cv=none;
        d=google.com; s=arc-20260327;
        b=E+PtFMIPnrQXtDFEsVOAsg8p1YCnhXEYGd8Or3YKL/9VfGWVNhCqHuQuW0FJk4H/uT
         AyDawDEZXDpxxDlLMXvuQRIhE4MUwnuZx0W/dDxhXvDbaZvHNdhNdaHMMEMsdfwKfSx1
         mznwrg4fQCxecT1YdfoZy62SxQ+YoD/1HmCdNnRWl9XPr7qb1PepRgqpfYoJaBfa8FVB
         ctz+nIGHg3zrHLapmFg+wFz//uGq624YCSF9gZ//ucO3qvAyMmcxJ5V7KRFXBBeUOZQB
         rja+QiWbjiFRbLt7UfJAWcwbVp+0pBL0ljRSbTxQf8DNSSIdEzLBQMmUBg2VC3GaIHSM
         Y+bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
        fh=bcErC7Jv0uAzP35LKA5MIZ44qNGsyLNMHlo55GPWxJs=;
        b=k9UOr0QY5LhfV5HdrrVnuSYSvxMewWzCSux/kiqaMiX/DcsRdn3P3nuZv8hGRl7zqv
         J+u8yzVngRMZMZLfFpmhi5HffWPe2BKxTwsukaStZR22nECIeifwxtwwPLSL/Q6hnQVe
         pwdB/dpw8ywHWUSJaAGQ23eX0krDoYwoqIrkPFwTtsCLPwPz9FYMuiIMDZ6gWaNow4bK
         WLClzWeuQ8EPDEZSr0NNRCdO2e9WMdLkXTT964zEcBq46WacOwkCkuRQOeKAlNnjby+e
         o7tlXIJFiSJQDYXkwO7LNwQWU5Ycb4PdHFLXTHZ6wuAftKuYWtUnwffsfP0Sw+RNBBxN
         0+/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460253; x=1797065053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
        b=tO80+Kvm9MRQ+HBAVtsabxWQ6KLSCL+XL/MlpKIicgKx4d50kX3BOmixgA+VTtEv1t
         6Yr9rIrwY9Y98MMoW7G34lNwtS9rbJRPI1EOqPRvWjsnsAWGiLwZZV6nA58Ctx/p+cOe
         389yffuWro3+PwMA4lRsea1qt77yAEI4tcdPZrL/GHbQAexP40AzkqCnojbsS19ctN/f
         YXBxfYGMqMEp9lOF5i1uSLcMF3300sYPMRiROon7yattAfSzO+LC6uvgoVXix8gAqdqT
         OhrFVntnFkXWAh83lQmLzDTzWjb18+rqVk7BHuSgSMZst3SmfP5abdUfyrrZxla9Al3M
         +eeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460253; x=1797065053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
        b=sSz9+zzwqN/qXI/rm03tW8Y5jx/mIs24qvtT0sHB2U9BGdW7XaE34hPjDZaxQyIVnh
         6t47yJF1NKNhD9DUYu7S7xFKUMVURgViphuljQpN1fw+eTttK2+1XtJG7+7eo+G4Iv/n
         q9Ici9AerqmjrfRSs1xmOU7R3iDkZawUc4pg/hZU+RxaBIS/LaW04qvmxrHi1I9HLh2b
         ijj8wO4r0N7gqiWb8J6khdrEWfBvEihZMYOg/ZKXxiAzWFXbcPvKeMZxFKLEiapdAd2U
         I4PXNIE9z0bRg7qgG0tGiDHCBDCNecgdWBVW3LRONYw3Ky6JDIOK6KpvNKvEAafaajBl
         BIiw==
X-Forwarded-Encrypted: i=1; AL+hErF4QpzypJarN2ZFBzH9afcN/93Rnf66qGDutFKZoVvZrayfhzwNVQdgQ+ufJnIeeWfg68jtEKDxHfE3@vger.kernel.org
X-Gm-Message-State: AB4q+uG1GQ/90Daf1Z0fysO2rJe6mFNvjJBZBcFLqrm6WKjqhRCIkpzs
	KGCNcMXVUtn5X/XmZMR+EUkHSGU3Q3TnOEFe/KMB/jIOp+3BnPY4IazzVK+F3/MfE6Uy68AaAqW
	KjDIx6zC4U46WZBrJM7ecZxpQlkUzmJU=
X-Gm-Gg: AZFdTZdZf34rKbTABWk0iXTRAEVRfHjm2yFNuucfAKvtqVUfCseL9GcSPgsY3iVv1ZA
	PWa8/Fdpt6qgmMTMyXaVx5p595GTynqMjjcpkdynm0szkazAuyiOWd+8I0LrTmh0smFBOZSjhwM
	cxzaBuWfYMuz9F1roqGmJIff2GOmb95xbI5CityK3b3tpplHXFvuY0mDwuMkeF67pyfq68E/16+
	8xvDNbE62MlwvDjkIu5FLwErR2RwmMU9JOZLuuKEAcz4vlnvAj64S3SuDT0FXNGtyXH0G5sSGeg
	/gLfKTSJJs9t9b5Efj1lV5mOmerfEs15xnpQuqEWyQ8ugYGfeHDE4Jr7tViR7fPF8DdVbEgdC6H
	PTw2w6fyC8ku+k8HLplO24u/CX88Ct8cPY3CDWErZBWCjFplw3sRFoFL3u4Y0vfjzHrC+cHBpbU
	H/mF1y2i1biPZknpM564SUud+z9EacuA==
X-Received: by 2002:a05:7301:10c7:b0:387:4c27:ccf4 with SMTP id
 5a478bee46e88-38751fe211cmr6070567eec.4.1796460253322; Sat, 05 Dec 2026
 00:44:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204060605.20688-1-clamor95@gmail.com> <20261204060605.20688-5-clamor95@gmail.com>
 <sashiko-outbox-249205@kernel.org>
In-Reply-To: <sashiko-outbox-249205@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 5 Dec 2026 10:44:02 +0200
X-Gm-Features: Aa3M54obz-GemfAjNUW0ccutuA1bCu_vYYLX1NLNIYqntBYy7rEpCjB_QKe2-CM
Message-ID: <CAPVz0n2noF_zfce5VEF3iDcQEZkP=cxCSGSi+1TgdgsH_GCaUQ@mail.gmail.com>
Subject: Re: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 4 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:19=
 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mfd: aat2870: combines MFD and regulator supply changes in one
>   commit
> --
>
> commit 2458ac83db273f6f53662923eee50f2fd8a3f3f6
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> mfd: aat2870: Add support for VIN and IN-LDO power supplies
>
> This commit enables the vin supply in the AAT2870 MFD core driver and
> wires up the in-ldo supply for the AAT2870 LDO regulators.
>
> > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > index f5409dd91efb3..9017960ee73b1 100644
> > --- a/drivers/mfd/aat2870-core.c
> > +++ b/drivers/mfd/aat2870-core.c
>
> [ ... ]
>
> > @@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *cl=
ient)
> >
> >       aat2870->reg_cache =3D aat2870_regs;
> >
> > +     ret =3D devm_regulator_get_enable(&client->dev, "vin");
> > +     if (ret)
> > +             return dev_err_probe(&client->dev, ret, "Failed to enable=
 regulator\n");
> > +
> >       aat2870->en_pin =3D devm_gpiod_get_optional(&client->dev, "enable=
",
> >                                                 GPIOD_OUT_HIGH);
> >       if (IS_ERR(aat2870->en_pin))
> > diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/=
aat2870-regulator.c
> > index c2d67f99498e5..aea9a5526a110 100644
> > --- a/drivers/regulator/aat2870-regulator.c
> > +++ b/drivers/regulator/aat2870-regulator.c
> > @@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] =
=3D {
> >  #define AAT2870_LDO(ids, match, vsel, vmask) {               \
> >       .name =3D #ids,                                   \
> >       .of_match =3D (match),                            \
> > +     .supply_name =3D "in-ldo",                        \
> >       .id =3D AAT2870_ID_##ids,                         \
> >       .n_voltages =3D ARRAY_SIZE(aat2870_ldo_voltages), \
> >       .volt_table =3D aat2870_ldo_voltages,             \
>
> [Severity: Low]
> As reported by Lee Jones on v7 [1], should this commit be split into
> separate MFD and regulator patches?
>
> The vin-supply lookup in aat2870_i2c_probe() and the in-ldo .supply_name
> entry in AAT2870_LDO have no build or functional dependency on each
> other.
>
> Even though the regulator hunk depends on commit "mfd: aat2870: Convert
> to use OF bindings", splitting them lets the MFD and regulator
> maintainers review and take the changes independently.
>
> [1] https://lore.kernel.org/r/20261126124719.GJ38590@joneslee-macbookpro.=
roam.internal
>

As I have answered in v7 this patch cannot be applied cleanly without
patch 3 of this series. So there is no point in splitting it into 2.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.20=
688-1-clamor95@gmail.com?part=3D4
