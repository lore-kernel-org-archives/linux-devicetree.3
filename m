Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797139025;
	b=n4otsJ4UA5ELJhX+G3zvJ/oxm6mE2BzoZHWCXZKXEUqOWTgwlt/rm6Vyz0l6caL6N8jD
	 fVmOwQgTpIQYtV3bxlAh00nZMwYC8OrJXlpod0GvqdY4s0vRX81Hj56zNgG71tzGgyOuc
	 SEBFgPikppG1IIQd2g0b0AbanV6U1HnHzjXjkw9oIVtckL/Abv4u9nXNRdlUG13GLaAFm
	 +UBnohALZIfHIh2GzQJ/TT8SqitkOa8Y7AXTJhvUOJBISyaZH4mMVyjxAtOu7yGvMDq40
	 A/zVi5Xg7Oo6ke0xTKvS1ND6YZedt1qzTRiyyzaYNseWXGsmZURxopVhBNLJV2xPnUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
	b=X3Y5LXmu+NjS15CGz3bRjCWq0QecRaNnvQ6S/saNzJijn8uGif73cAnIjg/djs80l8GC
	 6ObWrY4wrT2NGGKWMWv0dIxxDNQlldCmhLf2K0ITDBwopLPZ8zCJVNZQIXjxSOYKVJi+p
	 /0XerHIlqe5z+h1T65n5Uw297f51Qx9DMb8q0Um8rvuqUM7smB1U3f+z08CLywqBIu5dg
	 Ojr7FomoZfNZ7F/7nCTZ5PeP213pv5P6mp7sPVAa5U4+KUHjzCyTmrt9JEtJwpYDagmnj
	 EV8eU1zYUDFmWHrnvzCrUJ7ekbT2PD+UpduHDyS8Co5oVtxi6LbLx/Nhyx3y2pG9h0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaqqia+I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDE7606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 05:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaqqia+I
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c2fa8129ccso1630041a12.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 21:17:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797139023; cv=none;
        d=google.com; s=arc-20260327;
        b=W3lZidvlo0wQC4Msjr9Zhfl44rLmdlQ7rg9XhKzKDts0x2V8UxU0KpsotN7EwifYEJ
         ZhqsHBtC5v7uKVzswfDZ71qvj38BKrYps7Di472V1+ubiEGVAu/6nhr+pk8KH928WBhc
         8W+0yeWBdrp6e0RBmJjcDpIA3iseV85VovX6r/GoQZVohMF6jZyGEQ2OqJWoPpVPYApp
         ysn+J0uTIRaquZCg/BKDqx691TA0RN8BHMVyqNONqa0HT9m9yfHDOHsZ/+B0SzxITXy4
         lNuWnAg+TFiOH06tqy0oo24itztuK6xM9egY15UtAeSEYXXCG2h8+lIO1777PJXtMmQV
         7S7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        fh=FbISKym1s7u+M3E2fy/p1EMZZ96ni/4UrlQThnNbTus=;
        b=IGDamAgKZ2QQBOPil6lniKV7R1Yp3Gtqqj9/6Pv86hsSm1HUQg2a2ALl4t/UxEAY0N
         njI3pxmKY+Y9a6e4advvdZ0wSMalw57kx0LudIF6QeJ/blr4Yl9+xQ71E+UteknnU+KQ
         OYdTcL2XAvGpCaoTvZsTDI9Pnyndhyvgu7wnxz2YXEfGlsorNHJ8jQL052jGZBBbs034
         QMKSdIjZ/DkZaEPcdJjnw8T6VPfE/NIZtkimkXOWytwoZd994O69JvbY13rbRekpKJ2+
         xma3kaepUbPAKgIMX2CQ48+P3WL3HvYg7Jux1/6y4NsI7BiktEg+0yh9mFOy6xdh9phE
         eoig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797139023; x=1797743823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        b=jaqqia+InYHFzdzkokkbGvPA9lv360f0KzCKOZ1XW8BbC7hYZUI83JdVimrKxsyBth
         5F+ZGQrzwseY6EUtBQY32l13luItpJwRkSB1cfUacXfV+98HvpqOLkFcTNPhQNryoJnZ
         fsloaoKCNNvdCGXR8ChY0z7qKxRiiDzViNg5EtUqKsApEFZ/rm69RpAbxHwsh2kJR2TW
         m8LmGmkSUPwRPXkET7ubxa0gmh6VhlTrhZ6IPTbjpXEjX9KzAVa1uKu7sArDEf29a1hs
         fTCLvVCFzkWeQCReBwjgK/RLtTdXJbPSN7gbyJ6n/P4iqJQNEvbySbhHgoPviTm0RtkJ
         4ptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797139023; x=1797743823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        b=ds1ecw5Up3so3T24vx9HlmAinZEjO2Tb8ZXxv+e5iUYiKr9+9OF/BPi5gCoqm56Ggd
         5pkArzLDvvVJ1Of6bhMbna9OJVvfIqHypvs6Es2DqFA4FZKfuXZSPo+SdcZEhfF5R6qm
         gK3z2TKP26JOidRR9xBKmiToxaSLDFDsAIFaybkcwrC/EbZPZD2o7TAsbL6BIVBPMf+e
         gMMvc8Nzb6lZ1npsiZNbdZGc9m9uC5GjtFrA05A2N8Yqj3Bc7YVTLM1v0f/sg0fmcV0C
         LJRSu8WCoykxvqNWJhG007KR5GtcTJboq6Vtfq3PH0CcxLutmRl6xcr+WCN7E8uDaD7J
         /+Uw==
X-Forwarded-Encrypted: i=1; AL+hErHMpVQvVtgH7aN/Md/ajnlcI3zw0VaAU1LxVXqn+4RXB8lWnUYkV7JhSREB1KMISf0g9Rc1umZWTZoE@vger.kernel.org
X-Gm-Message-State: AB4q+uFx8Cxpx8/8yPi8CKpWWFCpMdCJPCGS8Mc9pUWDOgvj1AeN9pVp
	JdlvRocHBILFRAeq3kygUpZy4uR6CWltZQJElPpOUnB9NaJMNWV6+dVWqkMsWCOScpvvV315NOM
	YHC10eDxqlIYUuSh5cIIhzqMgeZi4pdLnNUJIqiailq+o
X-Gm-Gg: AZFdTZc/Fjfhk2kXvfYNfTp4maVDJ4VF0AEd583r3+2Nm1aajBw2YMbPkMTLKS0BvZv
	bnOHAVALMoVgcNpQ235sT6Kn1a/XW0FNE4XGAskqMdIpQdFX7Yq/KctLYoI+uO/9yfoNIUxHcGE
	UKsQa7Be8amMvjS/P8ddVhUo3C16KvEyo7thVAbvwjoj2PVeKx/Ad3v8Vi5Rp++RnJKneBUheXa
	NbPMpmUD2zagpZQ8F9550U3KzD36p4VJWhcMya4vlgYFhKMB3VY833/jDCuyeDctIWbg/+wl54M
	eKmPniRLdNyzSsiNBAKbROObBkZkeU2OFoUseIR/Wq8S/I1pqiml60Y6AiIC8k27FtY95TpVPss
	PbkRtKeRHMd6tj5kU3fLLcIuv2265r2rDEa6+aSJIjcydLJYCKMyWbl37s+XcRd0gPvpmRN84FA
	==
X-Received: by 2002:a05:6402:13d2:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6c368877c91mr1582414a12.5.1797139023251; Sat, 12 Dec 2026
 21:17:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
 <20261210150003.853955-7-jerrysteve1101@gmail.com> <20261210163450.1573095-1-weihong.guan@gmail.com>
In-Reply-To: <20261210163450.1573095-1-weihong.guan@gmail.com>
From: yjun <jerrysteve1101@gmail.com>
Date: Sun, 13 Dec 2026 13:16:51 +0800
X-Gm-Features: Aa3M54q-fiuK5cTbRnxoqKpN66o0cQzjZ8rdhR0z4aXN3s69QJzwC3cJkwK_4RI
Message-ID: <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Weihong,

Weihong Guan <weihong.guan@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8811=
=E6=97=A5=E5=91=A8=E4=BA=94 00:35=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi Jun,
>
> On Thursday, 10 December 2026, Jun Yan wrote:
> > +     if (manufact_id !=3D SC8886S_MANUFACT_ID)
> > +             return dev_err_probe(dev, -ENODEV,
> > +                                  "Unexpected manufacturer ID 0x%02x (=
expected 0x%02x)\n",
> > +                                  manufact_id, SC8886S_MANUFACT_ID);
>
> A data point from a related part: the YourLand CodeBook, an RK3588
> laptop, has a charger at 0x6b that its vendor kernel describes as a
> Southchip SC8886 ("southchip,sc8886", "ti,bq25703"). Registers 0x2e and
> 0x2f read 0x01 and 0x66: the SC8886S's device ID, but manufacturer ID
> 0x01, not 0x03.
>

I've uploaded the datasheets for sc8886 and sc8886s [1].
Also, there are a few inconsistencies in them. Some sections
in the sc8886s document appear to be leftover text carried over
from sc8886 and need careful cross-checking.

According to the sc8886 datasheet, register 0x2E (Manufacturer ID) is liste=
d
as 0x00 (POR default). I think we should rely on the hardware-read value
of 0x01 instead. The Device ID is 0x66, which matches your observation.

> With your series on 7.4-rc6 (this patch's id-table lines added by hand,
> as our base still has the older table style) and the node switched to
> "southchip,sc8886s", the probe stops here:
>
>   bq257xx 2-006b: error -ENODEV: Unexpected manufacturer ID 0x01 (expecte=
d 0x03)
>
> We have been driving it as "ti,bq25703a": it charges, and its charge
> voltage register reads 0x21f0 (8688 mV), which decodes the same at
> 16 mV or at 8 mV per step. I don't have an SC8886 datasheet, so I can't
> tell whether it has the SC8886S's 12-bit charge voltage DAC and OTG
> range. Do you know whether the two differ beyond the ID? If they don't,
> a "southchip,sc8886" compatible (with "southchip,sc8886s" as its
> fallback) would cover this laptop; I can test it.
>

The charge voltage registers (0x04 / 0x05) for bq25703a, sc8886 and
sc8886s are almost identical. The difference is the voltage resolution:
bq25703a uses an 11-bit layout (`0x05[6:0] + 0x04[7:4]`), while the
SC parts use a 12-bit layout (`0x05[6:0] + 0x04[7:3]`). Therefore,
the existing bq25703a logic works fine for sc8886 / sc8886s.

The main mismatch is OTG voltage configuration: the register bitfields are
entirely incompatible between bq25703a and the SC chips, and their supporte=
d
voltage ranges also differ. sc8886 and sc8886s share the same bitfields for
these registers, but have different upper OTG limits: BQ is 4.48=E2=80=9320=
.8 V,
sc8886 is 3.0=E2=80=9320.8 V, and sc8886s is 3.0=E2=80=9324 V.

I'm happy to add support for sc8886. Based on the datasheet,
this should only require adding the chip definition and
updating the dt-bindings on top of the existing sc8886s code.

> Thanks,
> Weihong

[1]: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en

Regards,
Jun
