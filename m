Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586734;
	b=I8r4URf47ZfoAp6VSEfmj4+LpOQYq5FD7oqc9HLt9gSPbtVFUlx1RVfdZXekQ7Niv1r6
	 Vwm2sTkFSCnWOmJSflmJgjYEzX59THp54LHUlKOgQEyrzTWyYJxH/c/QOCA+ONYlzRHe8
	 n2wTaifR3VW6bPeUG0N0Ll0K9ZpE5xHYdE2+9hGIARh2Ymlnb+5JWydXjr4Xp8dxyKTST
	 6ekMziXiFPBoNGAPHKwAeSjZVXr2zYmAWFn13Tq4eoqG4ZJYpeIj9A0BfGDS3S086hZd5
	 voPUAEW/zEco6QnWEmBAcruF43BJP1ZuwCojt7w/6Sil7CpuJekxr2VdLLojvtSYYHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
	b=stEf1s1Mfo10m/WfcBPSeoEIE99PV3/YIvm/wwdENFpISvIoVEsL83j/qZdY/QjdtBQ2
	 4Xub4PH/1HKaLcwyO0x+Yma5xwWlL3wF6HxCkzcbN8gKY4AnHQa+VfQYblwa36WSVjYf2
	 Wo2eUFHHZb93VUcqEOMRWlnIXZc7mtY0mmKL8xX5sm5p9RVuoFl1QVRVzyfnKtqlX8cmz
	 ew6vIXI6OKlleJxVUEFySaGvEuyEh9+Rp+OjcqGjVlCfQNV1LCNAT7ilOErITHDSWmJRM
	 y7bnRBKVek1jFz453OzbJ5lWo+ArUGPvoTpx+wvj52Xd5eh2NZbeXR+1BYyeQC2Jiyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qqdd00rV;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CA1606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CA1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qqdd00rV
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so10220935e9.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797586733; x=1798191533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=Qqdd00rVsaXnvySwEiWuk33jiEWXfYU2dJAng8TSUJbcc1pL4WPs1rPxVSZR13tQ+m
         IQ03Gjg82iLOZQdypzn2vz8/infPGMvOUCfT46g1q2pW38t9lQtunYIyUaLgJNQ1oG/f
         vp6Hgn8b1Foju9F9B2pFhicOCZkcaKycWSVOt7hkknasisWRDdCExSDyLcU0bbk1KaKD
         gjYlJE8nYKYGUM0qhHpao3HFhol6toVkBB7LIH04UFmU+i5auYr9HAnoXcHYEsm93CIw
         /Vjrr2tcDxoTthV43zHDo2ayZtQcujasx8yp5jkiTB78XXSWV407HEePh8B5CREW6C/x
         Mb8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586733; x=1798191533;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=p1wD1GayGHKbAS0Q48J/lDdw4Yy8Vv/C31hGwHaLk7AEm5cQxCp+iCqlwO8ps+5O0A
         8yEq2Fl+E6IdA4JBYma+FJpf0z2aoUePGLKKIUa5/st1htPAmFZNtu0CzKwKxaNvgOzf
         PW/ek/PqhDvpiqM9UmgOZVB9W89br1jk+FLswDHFWch1+xZPva5eU7bPPvm+qSAQOkbr
         mXPlbD2BTSUrzvKZoshVUjwMeGUN4htPnBzxOjL2dVNIB+Cj8WoHOWe3ZOzuu24u0yiz
         z6yMZHFAkQUMH32URIE5J0w5RTLz21rsJ46eUZsFXBE2Ocq/LY8Jx2waYPwyBgz++PHJ
         WuyQ==
X-Forwarded-Encrypted: i=1; AL+hErEVE6N+BT2ZbM/zZ5QLPqTpTBXwmNtftV22VFOB9CX7gHGb9y9FlHu99km9KMQa86vbjq+X4ZgejsvT@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Dr1JY1om/Fg0waDm5ys2BXyVbfOWm8n07mLLX29Irtk5frbY
	qA449634QbdacGirobWj+T9M3iB8BDTnn69HGqbHMvbIIGywWf9NALo3plqB7PNhu8Q=
X-Gm-Gg: AZFdTZe9pZ+QHwDSFtD1u5H5MsO4rhjJbtALedhB/vHBxSWqEV/cuXXhhumFdPQnjx3
	ng6ULsVn9y1lntlOZl1/7iaL08kerbvHnJnV9xTCTytE78fkKCD+lkgd5TjY+JR2VESQaA1nVhu
	N5j4/sG2kI45G7EysksYkk/boYr7ENCT7cIZmA6g//uFdBOv4FD/aWIeROR7TzHd6/1+goaLbji
	uNjvzNzW93egYXBF6E0Vuhu5Dg4bHay3SNkiGtvqsd1lOF9aCL+vKCto9r8DT38WZg77ApZdbS/
	bwSHgQeH+HlbA0wu4cAv9p8fVCzcE/4awZz7bZLT5lxfWef46s9j2E2ig8lT/vl1x4kpZp/y4zB
	HZjnxJP2uf11cWS/9K+eXJVMY+1iB3aFBYPDPdZulWBXAQoo6CqGkOI8LswssIsaHQI8V/M0fMS
	qHF3k0mEF+0FGqdwqNlD3sU3r2uDCsTLsLaVajiZedDL9WSdOFE3gFskxwNMmJhQlkGdBhPN/JL
	sbRc0lLh0BAMG2uVgA51wRNxyWhRKVcW3UWe27InpTEmUL5rE1O1T9YnWrOe3OWrFat4y6OayFX
	q0J2XudiSUTQG//y+FLHvIiXFDKNF2iBZDu2qAvKTU3EZuhACiVRNUgXOWog
X-Received: by 2002:a05:600c:83c8:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd9e0efe8emr75484255e9.11.1797586732792;
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm282535875e9.9.2026.12.18.01.38.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Message-ID: <ac7bddf8-e57c-4e2a-a4e5-0d7db5906520@linaro.org>
Date: Fri, 18 Dec 2026 11:38:50 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Arm FALL[0] only if low >= 0 and the zone is not polled
> (next.unpolled = !thermal_zone_is_polled(tz)). Store fall_low inside
> struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path in
> acpm_tmu_update_thresholds() keeps it synchronized with the programmed
> hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
> load unchanged.

With the rollback gone (see my reply to the previous patch), I'd
update sensor->hw from next even when an IPC fails. The core has
already recorded the new window by then, and the IRQ filter should
compare against it: otherwise a failed set_interrupt_enable() after
FALL[0] was armed leaves fall_low at -INT_MAX in the cache, and the
cooling that FALL[0] then reports gets dropped.

> - Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
>   restored the window 1 K below FALL[0], and user-space thresholds gave
>   12-16 TMU interrupts/s while the zone stayed at 44-46 °C (1079 of
>   1090 were dropped FALL[0]), each costing one READ_TEMP.
Correctness beats silence :). It's probably acceptable. An alternative
is to have a driver "soft poll". While unpolled with low >= 0, a delayed
worker calls thermal_zone_device_update() every P ms instead of arming
FALL[0]. Do you think it is worth it?

Cheers,
ta
