Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851261;
	b=Wb7I3GDGYcW+QnVIBBcH3QD9CSE6iM12x3b3sv0CrhGmVyCC1HgJWg5SIqQuC7JMQxEL
	 SBaA4ybExyArWW12I65/OGB+C30FQX0phZ/d7srrUiMUQe/PRs6ELc2HBIDcf2ryHrafx
	 tSnE+0jbqLQCPr6A+a7oTrog6GsUTu1muZXRJRm5s7n9ljP11IOh/dVFwjZEgHqbYKdt8
	 0F9/toPjcjoQZcJYvmUYpFWca/eJIvDfQYdeySE+O+dyuhXrN3xv8zaCsDd2ksQaJofNW
	 kU/jF6vYixC0vV5lBo07mru/bl7zVSh8PA8+qwbmLvCWji1BU2Giv8LJXryyzemaYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=e+KinlLS8cm8RayWQ1PXudhfsKFiY6ZFm17SDaUtQzQ=;
	b=C8y9mun9qJifofMsJx3a20lQ3spdPH2w6Q01PsTgd6fTTzIQvzwIqckxjWm1f5PEqXMV
	 iaO7HPEPghYEdM8ueWVjw4H8n7ZYPehAi28XB0021TZOVCoNHX/bps5ZO9xHVz64jCuzD
	 Ouus5j1GaLMCd5dNWCBaaJlaEjjgTOctDdmU0ulY9fAtAcS/JWRypcrkMBs6yZRVyRHmZ
	 vB8NrGDUusF0IEHhgpzoMnG8R6dMck49+KDeeqxnAoN0tZzQ3uJrG1uaA7/o+789uBHUh
	 j16WyOBik/tAtiK07aihTMla+HmvW/Kvw2gNRbxYLF2OBYu9YDcKJOQnIZla3JS7Awg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g5jwWkcP;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76DB606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C76DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g5jwWkcP
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so35551565e9.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797851254; x=1798456054; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e+KinlLS8cm8RayWQ1PXudhfsKFiY6ZFm17SDaUtQzQ=;
        b=g5jwWkcPII+csfERJ8XrItdsZZDK+4if8pNA+enMDbk4Cv29PXMekPrSSyMF9p5ARJ
         7lV7ELs7aG88fwro0klg11nt0SbVzpXSXea6JUYtozjUAXTEYBGHgH/wggprFTS0PAFs
         UHdY2xCnfsUxQK1sLCFOciC2i1nLrk19ctVAeBIaBZRlM+5Sa4H3O59Z25aOKgCqJzZs
         iB7PMCGIDl8RIuyVUnTBVRUV4hNJ7s7A8yqOVHJKo8WfEwMePyZgo3wqeVb8FzA+A/Nz
         EoP0VC/9zy1JT4affhutsM0fpZWuvD5PBhtvz0rN65hYwh4g9++j33+SgT+Xto9e2qvQ
         mFtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851254; x=1798456054;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e+KinlLS8cm8RayWQ1PXudhfsKFiY6ZFm17SDaUtQzQ=;
        b=pbf9cU/qGwgmbB4na85dK32gkCYqzoJfCJB8UUR+t5+I9Eb2ZxhYDz3qEoMIN/UPvf
         jas/905DXvaXY+kTBJfPnZVuqEAVhykQRYVCrUWKE/pbagNpEZVjER1keIWBYvrMikJJ
         R44aIj5+vrwuwpcSIhiu3FfFJxjLgUxTkf3qwJ7f6rK/XXQ5JZFMZhIXvcI583BcrRu5
         7s6Q6CPjuaF4k0VaPH7iPsNrCu5khRGkQD7O6OMsuyxEMtKBNlKLM51+yc1teSXY+5U2
         DvGXyQ+nkDCVqkZOSa0q2wxoA4CvVxbBiVoqsn9seHSScwK2C2KREchxVMkmsBTsFVGz
         3bbg==
X-Forwarded-Encrypted: i=1; AL+hErEukPfqSqKN3Ti5SezVchQeJABT9XG48i5y2FcwLdx6K7DTUEm4m9sKODU1FEoCXw66JsF/dfGpET3y@vger.kernel.org
X-Gm-Message-State: AB4q+uEX186IcIK5QDKsUu7Gas+3JknbyYDcMpgimyuXPOqpl8hjRJW0
	6wt/13Fn1aszYNr//26eagOOmGWcl2dXQ1eqKgM2lw0/zCBuGC0/lPTaga/xf8aHFg8=
X-Gm-Gg: AZFdTZfnd6SEJE/EP1lBD99WvQ/vAhrDwbyMtsQadQIouIzjkw7C/bgwtP6wVCG74H6
	gYkL7dBI+V1WJg02RY7hKBapbFVwgSTycGUDxpgBEAp5myL+HsjYjLUZmewLD+/CmmBtGByzjHN
	I2EqIgoj+Zo2xiteoPzm54zJkkQumhFlbVQdadk3LLU8UzSJK9yOcgTi41XxBRkzH8AtB5rbkc3
	q7w+vH2/Dv5waqEVVNWxC+l5UfFyPQI+aoUPSm5IfxKKLFWsAkKGduUEWbAAT8hGdTqTuMzcb/e
	nM5bhISJLcEHkqqIoQZQtiUW4roMy/Qy79/kYiFXIyTestWEy5lP1gGw/abH4JrGk1WU92g/e5z
	B3vI5ynlmVG4lLoYKYYQns8HL02EfJ4xDs0Oy/g0XQ/UOiRpfxMOpx4Hjrj+8Ff1FmXLBeh1GRD
	qavmEvXqwKCSpGGYKC3atZ8lIADNjg6AEWCjtBqUs6DA3yppbrVq0XfYhGyOUn7LK+RMcUUC1Hy
	Fjg0X/+xyoja3giRWvk7poVGdG3THCogJTG9uMj+t01+8gB+yItg6fZzj6y9rSeuEUoxAR9wNTL
	N/JSFZ1ftjGnLlxWkskeIf439y2I+bVsSIWZ38iK7V/dEgWkLsaxhuE=
X-Received: by 2002:a05:600c:8b56:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdb24f090dmr118093955e9.1.1797851254128;
        Mon, 21 Dec 2026 03:07:34 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm206951895e9.11.2026.12.21.03.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:07:33 -0800 (PST)
Message-ID: <154a721e48550437abf7d62ecb7706c161aebfc3.camel@linaro.org>
Subject: Re: [PATCH 5/5] power: supply: max17042_battery: Read the
 temperature from an io-channel
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 11:08:20 +0000
In-Reply-To: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erik,

On Mon, 2026-12-21 at 07:48 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> When the gauge's CONFIG.TEX bit is set, the gauge does not measure
> temperature, and its Temp register holds whatever the host last wrote.

This is important. With TEX=3D=3D1, it actually relies on the host writing
the temperature regularly. As-is, this leaves a mismatch between the
MAX17042_TEMP and TEMP_ALERT_MIN/MAX registers as this patch only
overrides reads of POWER_SUPPLY_PROP_TEMP and
max17042_get_battery_health().

* The hardware compares MAX17042_TALRT_Th against its internal
  temperature register (MAX17042_TEMP)
  POWER_SUPPLY_PROP_TEMP_ALERT_MIN / MAX are exposed and writable and
  they program MAX17042_TALRT_Th.

* ModelGauge's own internal temperature compensation (TempCo, FullCap,
  RepCap, RepSOC) also relies on the host writing MAX17042_TEMP when
  CONFIG.TEX is set.


Still supporting POWER_SUPPLY_PROP_TEMP_ALERT_MIN/MAX gives a false
sense of safety with the patch as-is.

At least, the commit message should state the limitation. Maybe
a follow-up patch should write the temperature regularly when TEX=3D=3D1.
Something like:

* at probe (and after any POR init, which resets Temp)
* on resume
* on max17042_get_temperature() calls
* on external_power_changed / SoC IRQ
* periodically and more often than AvgTA

Cheers,
Andre'
