Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601834;
	b=NteKko5jvWwU54CD1t2lCv0KaBuTwkAZbd7ZvFfKpa9XewrxE6m1nNX84qzi6ICGLkF0
	 DGTKu6Uoac/QEEzX8j/jCKRot5IXyPG7jdJ3WuHVT3TlZK5QMjDpfVBTMix7e2wt+BXMh
	 4dNQZAhuNr0WvNdDTX+icUHQR1QUtLNqrUb4E2VudRjamD4YwQb4FuPXD7k4SosrtbHvG
	 xVsc+pt9y/wZ64cEjnHtXNR+ZaEGLi6e9o9Eu1eba3EjoOVtgiHNgDCnMLeouY/Ntxvwl
	 YEc8r7UkbCUI8Mn8vn/SDLEZhP1ObEjwTFctkc1ZiyPVWSZUWOSNRawed5J0GOZxPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
	b=Wpyrj9rtbv5TAy4neoG4qpaDuf0hy5fDpfYN6MF5Uu2dPxY5Rou9PyZykC8k8+9ZrN70
	 TKT5Ps48Rp1glyWPkKKTZO/jcUtmhofo9D9FbKPZrei5ns0iSbvMcfR1XiOUzNAz+x7mV
	 uBQ5s3wJGSZ25JNKuAr1zLHL/MxlQ+PXIEVadzd4+K7YvhlSg9f/jZl4pNoJx5S1VKrbI
	 kAs8AHOiRq4TTUi5ES1V9IuPCu/XuXt6gWtOFJiFnmEDrmDkXlTGJCQOYtBZ+PLNGYajL
	 xiql8QXZ1SW9Wgi7pKnd1/VROAgBHMnNPjoACXBzq77cYBQhjdHNOwgBAyDMr/NBKaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="pImH08J/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA02F606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA02F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pImH08J/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5880365e9.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797601832; x=1798206632; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
        b=pImH08J/Ralo8gxH6vPEQ68hbFhodGuo2HBs7/12zU3UbcrlEE+N6DhfeH8+ud1DUV
         sU6+O7jYtizEMctyMNtkHw+cPIe/uewcbmdtfxCv2qWh7Dq3zfm8MVMPSaoDM2mGxhX/
         NVMMEMK72SsllxzBneLk9L5BaqLuo+wqkPt+QZmMNu9Hmg6HxHlusfepeLsLOe0y9UD/
         xoTUrPszyy0E85xEIn2RWuE5YgJ1Un54mnZpD3DEmcQ/6OEQA+krU8qI6PTJnUazMaGr
         WM+LnHxdw7XEav0x0FFX29beC5tmzZkPOcD5qR7aY+3wKJ3GvCDZV8h+BFPT8+Yx2yDs
         ZkSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601832; x=1798206632;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
        b=1HS1VAC/5qHvGcDzLvNXYCH15TzdGIe2G0HUdBjIee7wR0h0YF0aDnBtD2UxAop8aW
         7cAEh78L08WXA5WoPfF/MXzeC80NO4yY1h76BYe+aRYmpRWx6jAizK/CML/mByNYg1PU
         4Iw7dRss+XgfXcoZCNfNBjh7N3d94Er8e735X/Y2zr/nYT0N4aqygZISl1ll+37ZH0Vd
         aKZEGzPbyfjhGHYxnN9p1cZJ5TRPnKpYHwUB1wQqBfWZuRyIu7RBUA9PZdzPJ21bxcEA
         hk6k9DLdtOeRnpTSo+7bGYZy7VmyUB0NkNg0kvA4RVI0Zq9pZMMeFy0Uh7O3FTer7dhV
         pXmQ==
X-Forwarded-Encrypted: i=1; AL+hErGHV1T+sCbBrSo4nAYDg0tBCwlDd9bWS7JQ3Yb2dpJIExSXIh7jvJ+e5EZfLXpgOBzjwTKD1LoMcVT8@vger.kernel.org
X-Gm-Message-State: AB4q+uHalXv+69J47aXin9+tlqiE4HanILvJQ+Tif+r/2F5ifA4YEA1H
	yLH4FDGA9yPhmeu0ceRF9g1a59slOM85KF4PZaTYSKjnRZnWBNshpD9xTAxQzqeKdhE=
X-Gm-Gg: AZFdTZejo0fbMoW6e+AUzvG8NlxBtuWpeZVyaUHhAGHWH5rzD3EX2AQqeGFABwWtDnM
	+o/VY/qFAawleD+Vobx46h1Z1KEmkDNUcztK7IFdg9hNhXut9Wo3ElaXf+KjqS7kLJKm4kw9FJJ
	dr9lTlmQO1shUlo7qPKrq2E0L+4pe8NjSNGGlRSHNx8+npI3aFJunGPqVg5SmH65SCe1esxiNbw
	p+Hea7FEw/AHvZGKRyQaYASU2llfpvCmAZamnxDvij5T/BdW6fJqvCMZC96Ud/rYe2MKNAgQAd2
	/JoheJqMEC6tHu4NGUX5MtKpSCYcFhW+/llNWB8Uf/yBCXch6lvgIUo7NGBCxVG+6ooO7g/2Ea4
	DwUzi9R6Zquxkq9bvEa00Om4ERvESk6vnyfpb7xLd+DkakiUPMCTX2pu/NHSes6hTavmNVwpazS
	MkxhP3XJq0xJKfXK7pTxUdlQDxMFxG7UlUFbTUiJP83Tm6UvWDcQsuUZU4zKvfojMvF1LZNRlkV
	xcU8wfRDzgj+N1wXSWpJ3ifUI4U0JAWko3gSsCaNrqOuODybLXgQLH6BRWl1nDu2ZAB5bOCiBad
	Hn1eGo0W9vbXmL57hON9jJFoNHWHQZJc627448HOF8u6BcRbsfyVbEw=
X-Received: by 2002:a05:600c:3acf:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd9e0f34d1mr99346185e9.4.1797601832121;
        Fri, 18 Dec 2026 05:50:32 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm35400465e9.3.2026.12.18.05.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:50:31 -0800 (PST)
Message-ID: <f02c6bef3409ced5335d356a43060c38de054c4e.camel@linaro.org>
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Fri, 18 Dec 2026 13:51:12 +0000
In-Reply-To: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
	 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tudor,

Thanks for the review!

On Fri, 2026-12-18 at 09:47 +0200, Tudor Ambarus wrote:
> > probes colder than ~10 =C2=B0C is untested). Give slot 7 the hot trip's
> > hysteresis, and unused slots 0 K so their falling comparators do not
> > wrap to the highest code. The thermal core has no callback for a
> > changed hysteresis, so a new hysteresis of the hot trip takes effect
> > the next time the thresholds are programmed.
>
> The hysteresis of DT trips is read-only in sysfs (thermal_of only sets
> THERMAL_TRIP_FLAG_RW_TEMP), so the last sentence doesn't apply here and
> could go.

Right, good catch =E2=80=94 I'll drop that sentence for v5.

> Nit: FALL7 ends up at hot - hyst, the only falling comparator
> inside the operating range. That's harmless today (INTEN bit 7 is clear,
> and pending doesn't latch for disabled sources), but parking it like
> slot 0 (hysteresis[7] =3D threshold[7]) would make every slot follow the
> same rule, and would matter if bit 7 is ever set for THERM_TRIP.

I tested this suggestion (hysteresis[7] =3D thresholds[7]) on Pixel 6:
- lowering the big cluster hot trip to 58 =C2=B0C (triggering hardware thro=
ttling)
- while checking throughput while cooling back to 48-50 =C2=B0C
to make sure hardware throttle release doesn't depend on FALL[7].

Throughput recovered identically to the 5 K hysteresis case, so parking slo=
t 7
is indeed safe and also simplifies the hot-trip lookup.

I'll include that in v5.

> > RISE[0] enabled. If any threshold, hysteresis or interrupt-enable IPC
> > fails, roll back via acpm_tmu_restore_hw_state() (clearing INTEN first
>
> I wouldn't do the rollback:
> 1/ thermal_zone_set_trips returns void, the core does it at best effort.
> There's no other driver doing a rollback.
> 2/ the core has already recorded the new window when .set_trips() fails,
> so rolling back to the old one doesn't match the core either. If a
> recovery is needed then it is better suited in the thermal core.
> 3/ firmware IPC failures are exceptional, I doubt retrying would fix
> anything.
> 4/ it is unrelated to the storm, the threshold/inten path was already
> partial on IPC failure before this series
>
> I'd drop the rollback, has_hw_state, the INTEN-first ordering and the
> threshold/hysteresis copies, and keep the v3 error handling

OK. Dropping the rollback has the allows dropping ~130 lines of code and
also makes patches 6 and 7 easier to follow.

I'll switch back to the v3 error handling for v5.

Cheers,
Andre'
