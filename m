Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356556;
	b=KL1G9CvJaw7eC7+YDDFgfaF2AxLGNqEkoUPDoKkTCSbf+/eMgxfqdEGt/zrvC4PNohHP
	 nTqoSVOv2/S58EaEqJJNn7KDEqDZs/9K5MBtkn6bF7UzsEIX0siThZiQeJWA7nzuC8Za1
	 7mERcopNcb7ZxSy3y8agTQY2iSoHGy/+oSAnGZ+dVQkRbHrr7sDpemy72kPMt8R1SWw4Q
	 jVHK4aYuUUJMGTkREwtEfuyaQl6/PdsSBRKcLCiwT9FMNa2Kgu010yw6sRB5dvk46XUTp
	 Hyc4Bmja8cYo9CYfjHdOc5B+BgQeRdBYy5GjSRc/irkqKuX7FJ/tGfbaS+APOQb6npA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=2rFdJAyThN+HaMmRclPNrQcA8peImyBLmH5waNnSHjE=;
	b=yplV8LvunkCdUElHH82bY/4TLHOENqZvtg1KkVtyjkRgrmCvysM87QxuRbFvI9pnrscO
	 xj7J0xd0+BwqvdI6UCeYPJCLaTsJq5FLOswqCl6dKD2KEW3ec6Wp5iWCZRGXvtPYnIdWt
	 QIOm+As7dUOTpwVD54RT+WKfvMWoor/9PU5gk7cdDv8jg9GyDf9NjoFWv7zU88r52juIF
	 9HllOtpRRgfUr4HHZs82YfGsIDwY8fwBVb1hL8AgKankndMRNwGieeSTG+ZpjGFn4kWEj
	 tkbVNG5q/2TKAc0B4DFfJ7gUxosQTuUwNcb5/G0FWzLuAc05s/rp3c65CqGtQaI2row==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KycuQtAq;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC53606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KycuQtAq
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so908067f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797356553; x=1797961353; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2rFdJAyThN+HaMmRclPNrQcA8peImyBLmH5waNnSHjE=;
        b=KycuQtAqIW9COQMlebwhdLNGaPVxRHGO76X8qkRRr7rT31evBHizGWGMB+dJtjiZwT
         QbtzqhpbJ/peb3McOhFbPrrfuglK8xLecaCiShayS6V5WAweoTbPNTqxF6igbUPANeqU
         vISRnumZ4cQoTaMLGwrUkqx82/2KnP8SmPIbkcFoyHakaUqA3LgcGpXp9B22BbOUeyn9
         0O4KX7ItXFWda2w900pcaYCJPNCyzApYCwplIY3RWz+qbpSrVa1/FyXb4gdsfx58tRm1
         /0ZtqxiZKE5dTMNFHAgWG6x4sVUsqoeILTdH2Wfg30LbeP1zwu81oIQVVCnz/tjfFZiE
         dIqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356553; x=1797961353;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2rFdJAyThN+HaMmRclPNrQcA8peImyBLmH5waNnSHjE=;
        b=qMlK8aZfUpoVPFbdQyuVuXwGYliIOnGUYRNtU3JdEUZxD/caWijSZFB8H+6KjBSbTI
         K66/chOPMF7TMD/kozc2A3uqEf8n5lxyA7jf3KKp+GCO4RxcMZF7oeD0Sh0qE+55lqDs
         8ImbWIOPCbg+9JA+5A1P/mh5uQZvjHR6me8nTWYU3/LZEjaLL9THsqwy8/iOXek0o1nM
         MFDR184Zh7Q4ngh7lyAGF9Wr70NtMDxLUzUYx9NvdxCVK1kQ80GgjcNSSfn5tarjZzWq
         TmlnLfmf3Vuk+67G7OZh7n6AKN8t+l8B6mu3U4jGe7xuzaUk21lxdzZ+t3v6v2vSzQ+x
         kIZQ==
X-Gm-Message-State: AB4q+uGpRfcpWHga6yoVoJi1/bjog81D6QkZ8aaGw7pRVPcprINdp5OT
	ky2YqWYhH6N29IYxjvDoYK4JXZybMxYEHQnjC4lpaL+z2EtZ5sShpraczijdVjW3kSQ=
X-Gm-Gg: AZFdTZdvYkE7d14YaVvqf1nKg3WH6xhqncLTV8BY94ldTRVj+Lz884wBT77UhTJaaxE
	+RnhUyoQWA69XDM7iKRCx+ctgq1nloEAs3xHZhvMRvt+S1/KWhY0t7iWlXFn51Td6hbe4E6rEP7
	2JaDoLDU0s0IsDBp97efP1yg1t+f0U8c1mq/NmuXrq9kLSNblsREThO1uGZ4nVYWznGLjUHGNpJ
	ER8mDSHerRs3hIy6QbqoKfCECTLmJhuQxr2M/kxPve9k7XA476O/rKHFLIwnylWTGfW9CbxAbT7
	dGgZdebsodTJ6x1Tv/vORDsptqE944yYC1T25PBaicpGLA9UFnc9PLrHDUkngwcmVguTkvuq2j0
	evrS6Tj981zg2Nk2WkZQfnFURSMGV8aujfnIJboWMynUrf9jHcNlJqUrwshb01rJ2c+aX+mH9tT
	XthAy80T9tlLe3x32fay34s6tZ3ERXdTuePqU66CyMEnc50B8UCEK86ca1LrcDTT8wmwVIEgOLX
	Sd2E1+/XUnt2QcRUgtyJdECLwLJA+XwFQeNcI7/PAGGrXJTRPdamfEUxKxP1twHFO0TKjBV2RCK
	Z44t4lyWNGxwQh7JsY+dFF60LkgqS3Q0uvTTRCDrlYqmZpPBGz6Ny/g=
X-Received: by 2002:a05:6000:4308:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4e921964553mr5895424f8f.4.1797356553507;
        Tue, 15 Dec 2026 09:42:33 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295914sm4659947f8f.53.2026.12.15.09.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:42:33 -0800 (PST)
Message-ID: <35708262e48ff4d4812986af169bf209b1e0e798.camel@linaro.org>
Subject: Re: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Date: Tue, 15 Dec 2026 17:43:09 +0000
In-Reply-To: <sashiko-outbox-270643@kernel.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
	 <sashiko-outbox-270643@kernel.org>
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

On Tue, 2026-12-15 at 13:09 +0000, sashiko-bot@kernel.org wrote:
>=20
> > @@ -522,23 +525,28 @@ static int acpm_tmu_program_thresholds(struct the=
rmal_zone_device *tz,
>=20
> [Severity: Medium]
> Can arming FALL[0] on unpolled multi-probe zones cause a continuous
> spurious IRQ stream that prevents runtime suspend?
>=20
> On GS101, each CPU sensor group shares one INTEN mask across multiple
> probes while reporting the hottest one.=C2=A0 When an unpolled zone stays
> above low (e.g., user-space thresholds below the 70 C switch-on trip),
> cooler probes keep firing FALL[0] at 12-16 IRQs/s.
>=20
> Each dropped IRQ wakes acpm_tmu_thread_fn(), runs two busy-polling ACPM
> IPCs (ops->clear_tz_irq() and ops->read_temp(), both spinning via
> udelay(20) in acpm_dequeue_by_polling()), and resets the 100 ms
> autosuspend timer set in acpm_tmu_probe().
>=20
> At a 62.5-83.3 ms inter-IRQ period, the 100 ms timer never expires, so
> acpm_tmu_runtime_suspend() never disables priv->clk while the zone stays
> above low, causing sustained idle power drain.
>=20
> Extending acpm_tmu_handle_irq() with sensor->hw.fall_low > -INT_MAX also
> adds the extra busy-polling ops->read_temp() IPC to firmware-forced
> BIT(8) interrupts on unpolled zones when high =3D=3D INT_MAX.

Yes.

This only occurs on unpolled multi-probe zones with a lower bound active
(such as a user-space threshold below switch-on).

I'll add a back-off (something like park FALL[0] after a dropped IRQ and
poll via delayed work at 250=E2=80=93500 ms until temp <=3D fall_low). I ha=
d dismissed
that before due to then delaying low detection by this back-off window.


>=20
> [ ... ]
>=20
> > @@ -673,18 +681,21 @@ static bool acpm_tmu_handle_irq(struct acpm_tmu_s=
ensor *sensor, bool *notify)
> > =C2=A0	}
> > =C2=A0
> > =C2=A0	/*
> > -	 * Ignore BIT(8) (forced enabled by firmware for slot 7) and parked
> > -	 * FALL[0]. clear_tz_irq() clears every pending bit of the group,
> > -	 * including any crossing latched after the regmap_field_read() loop,
> > -	 * so on an unpolled zone check the temperature to catch a cleared
> > -	 * RISE[0].
> > +	 * BIT(8) (forced enabled by firmware for slot 7) and FALL[0] land
> > +	 * here. Every probe raises FALL[0] on its own, also while the zone i=
s
> > +	 * still above low; and clear_tz_irq() clears every pending bit of th=
e
> > +	 * group, including crossings latched after the regmap_field_read()
> > +	 * loop. On an unpolled zone, read the temperature to filter FALL[0]
> > +	 * and catch any cleared crossing.
> > =C2=A0	 */
> > =C2=A0	if (sensor->enabled && sensor->hw.unpolled &&
> > -	=C2=A0=C2=A0=C2=A0 sensor->hw.rise_high < INT_MAX) {
> > +	=C2=A0=C2=A0=C2=A0 (sensor->hw.rise_high < INT_MAX ||
> > +	=C2=A0=C2=A0=C2=A0=C2=A0 sensor->hw.fall_low > -INT_MAX)) {
> > =C2=A0		ret =3D ops->read_temp(priv->handle, priv->mbox_chan_id,
> > =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0 sensor->group->id, &temp);
> > =C2=A0		*notify =3D ret ||
> > -			=C2=A0 temp * MILLIDEGREE_PER_DEGREE >=3D sensor->hw.rise_high;
> > +			=C2=A0 temp * MILLIDEGREE_PER_DEGREE >=3D sensor->hw.rise_high ||
> > +			=C2=A0 temp * MILLIDEGREE_PER_DEGREE <=3D sensor->hw.fall_low;
> > =C2=A0	}
> > =C2=A0
> > =C2=A0	return true;
>=20
> [Severity: Low]
> Should the RISE[0] check right above this hunk gate on
> sensor->hw.rise_high < INT_MAX instead of sensor->hw.inten?

Makes sense, fixed in v5.

