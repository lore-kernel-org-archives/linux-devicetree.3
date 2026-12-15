Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356628;
	b=cpxZ3flVOqivnRRie2DeLLTOzm9Xo6tDzqf6EZ8DJpcNFu69MszZkRjsy6i4x5KiwDbT
	 /rr7s5uMxtoQEpK3IC1mt9BPPOAYN8fiCxAYUOYhe96KqUsOpxcNUGYWQ1AaHIGzW8/hw
	 r0oLOix3joR96TkiJyEWpEnfxTuWSNVtIdFxwsXDLEfXzNwSkpJWgVR4vethkG7zaAYm4
	 CZyAmFhXK+XeGkCuIOogfLV4ntdHvxR4AddhpbypVyMtIG5ts2AvvrteiSThe3KUeH3GN
	 GyBRg6jWIPWPQRZGm3+LAY1wthoZ35F6nECfw8gQJ3kaTXKfwJ8ZggXhvFBKlnlnlWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
	b=kz6FwrntLhbOIcNm+DPFlXbACz+hEsZR6E69vnJFZ2eiIxFPIB8C++arsbdOv8k1wFAs
	 iSQdjhHMxM+1GsAea6gHgXHfyzC6EeKaYNF/cN31pYhIsTXDdoch9ln8ERWCg5qNJwwyp
	 2AFZlyXV7Rc9QVjY2wZEUMD1dMF5eo7aZL5UkfRR3BCqwwNZSRSeLRSCBYt2rlGBYIQst
	 KTu/W7GIt+H4AHh0gSU39ABKs8sYlvp0GVsuWYQFzeGDPRXBa6SHk/xdKhEaiCyW7Kd0p
	 Qd5Qp4t6yKl1Ls8UXxe/4onYXVKDNHMMHy29Reu7V+scbKKNN/gBf3VLjpvFJNf6iLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qkT2awlC;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8534A606A33B
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8534A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qkT2awlC
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7259425e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797356625; x=1797961425; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=qkT2awlCX+gAhEv8wZBhQwYoHNmdxFIClRQWGNSh3wdVhzoYLo9BqQKrw8H6sTcF+T
         2Azc2Ka08A/lEmPynmh88t0BApkPrpbMU5BJ/m8ou/RwhnUruBhma4hDDcH2W0ahQ/iP
         aMDOQfLYTN8hCdpAJJP8Mw2KH2jTI0HeweLas9qSvIxD/2mh0kJfZTQJt/f9jNFrKyCy
         IowR30DOXPm/6g1L31uoKlU2ndJ5qhBBm2FdZ+jcDXpGaNAIY0ipI72mjmg16BVY2b8g
         qCRE5aM1PrHU/Daj/kivPA6mSZ6QXyJnVMLj4K4pr+jgo+bOZxNKQ9xWRMZyT9vWLxkf
         uqUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356625; x=1797961425;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=bd3gPSUPg1NHIwcH0gqOsgT5LxyRJswb9C3vjMLmDCIIet3TCMo627b1xcE4/lLcYD
         fxCOLk/S05SuY8jjnF5qgwZhrz3eietlJbtb5ctnxDFD0apG+KFoipe64h3wXatj3g7k
         3rK+cdjO3enDgLMgZSSYC2O0WPIaC088J4a/EgKch5PKtKyF3FJSgummWDm9Cy/Qdvcz
         afhGQX04UV3/lcckX2LQUunU5aU+MZt49MA1Zoxb1KXsq+OENvIQ7b7jY1IICt4sapaP
         KVBXLAizglIQIjWvQ0Avjm3mzSYhluT5t8UhgMJwn9BMyQKOXmhffBbSk+zUDmCwUggm
         mc7Q==
X-Forwarded-Encrypted: i=1; AL+hErH6FMIuKNEG2qSYv5rQHMBVyzrpkJ7j0HbB8HEhtnA+nAWAQEhVbVj6ZlkDv/rjrHfdV8b7dKytpYRR@vger.kernel.org
X-Gm-Message-State: AB4q+uHhDcp4X/1wNw2z0GgnMXpHQI+SkQQtn+VcWBDHe4e2P+Hy5eQH
	C3VPD7xbEH9GLVTxht8ynm9dwR2NoDqg6nLQO/Ne/J5jUnweiUrnV3lXBVapo5LwAyo=
X-Gm-Gg: AZFdTZdLKRnfSfR5rJ9OLAcWtueOxb3k4exFu8q516RowURBfox23nIwY5E6xwh9Npi
	ZJWQEDHaFmHfCx/84Qp1sdRY27l1M/Vb/38qGx8byLRaN2NiLfdJk0hIhCpU6BOs/V+HgWYOtJK
	jutWm4BoQFiQbDKL7AV/3+tne0HefgxgtwOi5bJ+lUYOl+TW4iYNHjYlNcT5r1xIsait0vsw1e6
	rRTMMo/uE0HoarTJD6e84q6o6apxFBZu7sVLAUIH20wOvBCZhY9UJjMX7oIed49P26GMy2qJcUU
	XqknPMhGcl4JyAjfoWXupGq7J58/MlOdHDqeCkcWy7fqR+gMMGaDl5fwL2srYrD7hyfHML5FOYw
	aGVGWIEV3sj2SF0w9t9tvJCiXN2jrXtORuoWTuhBGm+oO/dL4+yl+9r7x1gSLl8UsX3fcGsMOQ2
	q/xiFx7mG2y298fxsNdiO4vxWTkzBtPh7ho0d3qd3Q43HsjkNIkNGDlZ53WDme4gCLndluQxY5c
	avr/3SbNhGgMzkP/xKHDlub/gKBQawQ53nz0L14xU+tBKQwBLmCJkv9DNejg9dll3JBALVvdDBK
	H57NIhSVYPVHRwOvYzas7o03Nxy7UsPXFVOn2p4z/pvFPX9sjNthLfA=
X-Received: by 2002:a05:600c:540f:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bd46dde6f3mr157213125e9.1.1797356625059;
        Tue, 15 Dec 2026 09:43:45 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm65675455e9.1.2026.12.15.09.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:43:44 -0800 (PST)
Message-ID: <a619809a450218bd8119e0db2d11b83817764e52.camel@linaro.org>
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis
 op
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
	linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 17:44:20 +0000
In-Reply-To: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
	 <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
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

On Tue, 2026-12-15 at 15:41 +0200, Tudor Ambarus wrote:
>=20
>=20
> On 12/15/26 2:57 PM, Andr=C3=A9 Draszik wrote:
> > +static int acpm_tmu_set_data(struct acpm_handle *handle,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int acpm_chan_id, u8 type, u8 tz,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 const u8 *data, size_t len)
>=20
> nit: const u8 data[8] would match the ops prototypes.

Updated in v5.

>=20
> Fine by me to go via the thermal tree, but I guess it's
> Krzysztof to decide:
>=20
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thanks,
Andre'
