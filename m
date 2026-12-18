Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602192;
	b=4pqUUjsCOG2Ni+sMGYeMLt1QJAWqv1Pj8DezOYprFuGrl51APn8StWOffSYIYhdJ1xFF
	 9hHUdqSu6gQ1X0mMC1hsb2GfNTTVSbxqQXmT4PeNwWiXrfnksDmZ8MITuUZkpDTuweFyR
	 AJBe+sxxJlUCPuI9SaDfJtCzxMLMaV3Ci4q8oOt292T+SDXZmUbHcTjEQbdSJ6hewY++u
	 iwiv5gyBwWiPh2fEd33HZDZmR6qas3kfa0EW4gJWXBQXTwtHOS2Cv9/yR7xBOOcr5h7vs
	 h2RnaxxsJ/wnUm/DBsXt50uZEYd7nNTNuoSWC6aAG5v1D7XXQz+7oYrc0uGWAcLpRuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
	b=j79f/Yspe/Rv84i099aTPdNttS4BsvyU9WnrK3sPlwPuihP/I/4PJKxQZ/HDD2mQMO4X
	 Vy7z+T/G2aKRmW4cZeCM9w3dx7eBEFJkCxsmbYMbxG5s1qZSQdG99WVSNcfDcpCTzo+kB
	 5tvjLs8fnpNtVsnaWP6T26AicLjQwLM8sYvO0s+rhRSnA0UJZo9jI4p9qLQIDiuJQeXly
	 G7W4OSdSQFL2+pJAstY2Xg41OIljyDj1lewrU5zYloPMxTupLczX4tBvcioxH9wu11woF
	 tBdSOcayrlT3vtznny4lDjXx5Z2kaYO9SIhxutjy3ol3snn47EgJVtPL0eOkWEesGcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NDgI+iWh;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115C9606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115C9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NDgI+iWh
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so15305275e9.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797602190; x=1798206990; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
        b=NDgI+iWhlIVcf9fu/vfFiDHN2v00UxvKD5TvDUKctqBuDOoL1hZKdKa5GJR4mrtvFf
         nxvvBI5JUlpsVsaDJ4EMSjQE8lXX5wW06RsFqJyR0Gr1Qx1M7I1r4GVhhX2h8KGWNr3X
         hhpsBJR0B8hUQr+4C9Di7WgsFKp10iTWAOKnXlSzlfCKfqC9LEZQ82+M45zYEy84TqZO
         fker3gk0t5554WtjF7mYiIbqzTmpBgnOpxsw7XhvyiekJGDDBftNouVSPpm11pijP8hv
         uOUEoyCsPmu+4lkSzFvGrjGQMLq17ZWvfVqMeg8gFyn0MtjHeYH7/GG9rH7AFGEIKSDw
         KYjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602190; x=1798206990;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
        b=v146rpu8wNfC1TgNnWL+O86Wxdp/v4svjw8Zp5IE9L9VlpCdMOusXHJWMcIzTRovzn
         Y0hx1Peeb2m3cXtMYePXVaYZe0HVEJtqFMkRU3aX2VHZzNYOaJQCvnythfgbMyMle1Nb
         rVFo0QorqVQjszXV73rHVDlupa6CdJ/ANEsGWEgaOzWBECYsO+NdvRy/uBa/OfiqcfCk
         GiyymPCKkSziyjsfuKPOL9HXgHgynq8TpKYyQMJrbwM5OObqyw3R9/r8pRsFP15Gfm7Q
         MIu+CLdcXB33ZiQDQCvmyM79GrdW8U3R25QYO7medsdde3iPbnF3X+Xd0/3wBjfA8cCv
         tahA==
X-Forwarded-Encrypted: i=1; AL+hErH2+se131jkSeh7AB/r++27YnMhroDlgwd+NLGffGf88PMeNRyZq+7E+8tg5cI4mZhgA2j70++v3MBO@vger.kernel.org
X-Gm-Message-State: AB4q+uGHdwzH4oqoia2WHOuJ3kRtRiNQ7aS1eE0eMKspDSuG8yBApm8/
	Z3xFOzGI2ucHG0HtbgYTtHc1jlGO8RYbb82fkGj/x+pcBP7v2xUiv+5dHbiljmF2FfA=
X-Gm-Gg: AZFdTZfrFINezvG28YU7wGX6YA9db+yXxD3fPurFBJUL9J1OoU7LBrm4RjbvGCHNHxA
	ZFdATq15cyRbCeSglJWSsy3cg2tcghjHngS8/4n6yI1Ier6J9Jsq6vQsFNJoF4DLPn3P0n1n69L
	TtPrmXTmzUluvC9BCLNIlTWaUUgkgGOIo56T+n4Mb2lznXd5btFN4qoXgjI8BRRURvArSSVtNTP
	xLMACohIdopvSog5hnGDtKzST6p17tiSpPH4jTS3hncK42V10ShyGiGOyH9RqzrIgMJ9cINxgvV
	intmxKPg6t2RTbKBz89xRIhMlx9IjHw2cZimX50DZhOChiYCS0RweykVHMJG11rH4ymQJ0sJVXb
	/7gCmv/xcyGWwJ/xNelySJT53vMlusTFjRUnjIqF2iyZLq+33BHn+G547iDl4g/5IXvI2l59Kn4
	rl6s2qQ3FmHcpTCWCT8l+WC8sm3rhD9dvJoVCqYqE5k7Bez3YThANQ4uAFYH+Q7ILvfT0bp7FyO
	ErGlEIgVWiRLIWK5GEdBjB27kq1WwLhjUMXMp47ataPntF6Nfgq2PhDe+xybd27AUzBoHiuT8oT
	vX97hQXJAnqbBfDkN21oXdbEuO2OqXe9rFbmukafK4Kum/tk2dPdEc7WEMuFHLJzxhVMGJXGp6y
	R
X-Received: by 2002:a05:600c:3e19:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bd9e0f7d1dmr85957255e9.33.1797602190416;
        Fri, 18 Dec 2026 05:56:30 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm252567785e9.5.2026.12.18.05.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:56:30 -0800 (PST)
Message-ID: <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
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
Date: Fri, 18 Dec 2026 13:57:09 +0000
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

On Fri, 2026-12-18 at 11:38 +0200, Tudor Ambarus wrote:
> > Arm FALL[0] only if low >=3D 0 and the zone is not polled
> > (next.unpolled =3D !thermal_zone_is_polled(tz)). Store fall_low inside
> > struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path i=
n
> > acpm_tmu_update_thresholds() keeps it synchronized with the programmed
> > hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
> > load unchanged.
>
> With the rollback gone (see my reply to the previous patch), I'd
> update sensor->hw from next even when an IPC fails. The core has
> already recorded the new window by then, and the IRQ filter should
> compare against it: otherwise a failed set_interrupt_enable() after
> FALL[0] was armed leaves fall_low at -INT_MAX in the cache, and the
> cooling that FALL[0] then reports gets dropped.

Good point.

I'll update rise_high, fall_low, and unpolled unconditionally under
sensor->lock in acpm_tmu_update_thresholds() for v5.

> > - Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
> >   restored the window 1 K below FALL[0], and user-space thresholds gave
> >   12-16 TMU interrupts/s while the zone stayed at 44-46 =C2=B0C (1079 o=
f
> >   1090 were dropped FALL[0]), each costing one READ_TEMP.
>
> Correctness beats silence :). It's probably acceptable. An alternative
> is to have a driver "soft poll". While unpolled with low >=3D 0, a delaye=
d
> worker calls thermal_zone_device_update() every P ms instead of arming
> FALL[0]. Do you think it is worth it?

I think keeping FALL[0] armed in this series is the better default:

- with a fixed soft poll, the TMU wakes every P ms for the entire time an
  unpolled zone has low >=3D 0 even when temperatures are far from low
  (on oriole, 250 ms polling keeps the TMU runtime-active ~25-40% of the
   time due to the 100 ms autosuspend delay and cost ~24 mA in earlier
   tests, while FALL[0] stays completely silent, resulting in 1 IRQ / 10 s,
   99% suspended, when no cooler probe is hovering right at low).

If hovering on user-space thresholds turns out to matter in practice, a
follow-up patch could temporarily back off FALL[0] to slow polling only
while a burst of dropped FALL[0] interrupts is actually happening,
leaving the quiet case interrupt-driven.

I'd like to keep patch 7 simple with FALL[0] armed for v5.

Cheers,
Andre'

