Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531378;
	b=rDOIzqtr95mqiBmxUp0hqDZjWvNj+xqkaKlPtR0U/Vm+Mg0slRt+OKya7vQkrbTcPajK
	 fbScfLipRflmazFHyeLjL7WSZJ6gW3swJVjrpDPqLqvnaEcTlqZ95D4giRz33k1t8FtRX
	 DCI11sW1F6rqlIpf4k/aHzugzpLhdrpH91v/rW9ewwpFqLoSgG53hDFiGhjQcZUhYCxS5
	 FlJtTCH/r83yyrdq60PxPJRlfF0f1wv7+jDs+fJudNT3LVNPWTAQJiqiPMHOXQc0TOEvs
	 cO2GLpv9uEueUrfl6d75aZSmHfe3BG4yr7Uuir4qTi3roW5Jaws/E8JQ+Ads6AQObRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
	b=y45CnPufTPdj3N0k9NuFAMJUHPeU9jfYX8d1BXCXUbe6WaUZaKL2onJwceEgu/dlGwYZ
	 WfRSKwj8l2fEFihN2mj4ZVYTfwgokJLdRKryl3Q+vzTiMgAs3HGMN7bUIA9AMbSqWw2L7
	 y5OfGoQsfn4Rp3nnu/GeCicP0VTwlSSl+PJuPNuzgrzggXyiraR85EANKtKGPNzMA9dwq
	 3MN5bkksJIADFqLaQZbwsihc3TUQ14IW+ya/DnqgcVJOh2RKmZu+AvasVjtZqc/XitCtS
	 whr0UJLmmjxd+QuxGM0c3ZvzhFWwr7cHZ0ZU0Xzml+POg2lY9ywsMXJEMOyMWdPPwUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hUjIzKua;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E8F606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hUjIzKua
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso622950f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531377; x=1798136177; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=hUjIzKuabglaJOOYIn4/hUTDzwD+UKjF8ZJK4qCGUaV/QtJ8++h0L/9mQfRc4771V2
         jHhKfglOnDVnr+ISrHHtSagIlcBNSOCkFgmHRg5iJ9+GyoI05boYTOMMNorHj5DiAJ2w
         eeCc6G2HauA43HY/GmmYcokuYIgurVCdD8OmHXVKe2QqJAQdHB6dz/RQAwwurIZsOoff
         F1gjSkCguFru8Ip0Uxxq1gOuj+HaurRrnpvQb8QdfFnyQNUqHKZkF8dX31CpPLR7gMsY
         YbgbyqATViQNZp6GgopbBAoTR7lF1HThDSkeiQNDKTusabkMLkwAFK3s9NpYPYLBDyls
         bb7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531377; x=1798136177;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=SJI7BvT87lyNqMar3uvLMZT1gk60Hhvs5XBG5b+WHwF2fY2qxKfWvfKbBED4TTCip9
         Us2Rj50iLyKq/KY3R3bXWAheYFtt4rBm2BtZ9Mbjv0SjD1Hp+l+IndVc39teWlDtaSTq
         sc4ooCy1uqN2Dp9A8yfXcLX4DNoNzdZE47VSVChXbpiRwA9lUYnPTUm1P3B5BSenuKxI
         lyJbc3E4KBcv4nRohkKIP7OhbH6qsGl93SG7ZhJGT2nw0a4WIb2tzeCAexX8aK+tuyeQ
         5SThty12K9uFJQ09cPpkPkamw8euMw5JbfR0IfkZ1Cg7yaDC8vuvrJ9WTX0aCReHyiwj
         LK0w==
X-Forwarded-Encrypted: i=1; AL+hErGobkvs1QD5UWoqWbMb6Jm67S82VMS6KGm4EYShoZ0wCjOR5TBukY2BreJCiIkaYeX1SoOH8/nm26K+@vger.kernel.org
X-Gm-Message-State: AB4q+uFw7icmRXLKFcIv+M8Qggs4259gqhSaYrmmfnGV4OnEkPnpaz+N
	LeKu0MR6X908Rfz6cbh5jbFwGTtKZuKEaIwi7FgVxlBXPQfZjQyUzgSUgXieDF4Yams=
X-Gm-Gg: AZFdTZdfAZEUopVG0kg8iGUIjFXu7XPEhx+tRoFOucHBTAS3VGhbBtOuk7LPT6se879
	kXnoCup04LRsGnQFlRECod/Dl3dzPXsIp5xvQ5Zz7Bpzgn8qN6omksIcLFQHLuNGqK5MFP3fiHE
	NfBINf+DBV3rsr1MxGgxTJxWxGltXkYlQeJZWhWnIIf2QcHhNKs8qq59ZAepsTKzKp2mKneIrlK
	TMHl9qrRmukLQBxc4ptxeNPbvMIEzWeuFYEQV5GNFJJpOyiHXcNfioYOxYTkPjc6QquNvthprUQ
	FrTL966EojLfTCrAzadjznREBBLEGWvQL3p3nplL7Dpzdxt3twEiVlyAgW3iCVhLWP62Yuz1cBV
	KNTZj3YYPbeoWQALerYbBVlcvNdxPgsCGOprkNtPOkAuEjtJW5XRXxWNrVbtRld2xyqcKCXrwA1
	d8+nXY+MuvHwIzHOUjdIS29RRVhvfcLrilZ87f8ogaxm0Z9mBI6Bza+l4xJ7RZV7NK5B5aSkgZN
	HS3nFeZSeIBa05wiwFBGK13DcPSP++5z8Ut5Gtqm9JOERVCUPAhBFmB2NCJtESS1W4lPS+iRD1a
	SDSMuARASN8mLSr+vHx/eqf7vUnAmvd4K3tXON5+ukFhR7rr/i0o8fo=
X-Received: by 2002:a05:6000:2012:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ec1a883bc5mr4921030f8f.1.1797531376644;
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm14128589f8f.41.2026.12.17.10.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Message-ID: <5aa613dc64c9086d37faef1380fd03c321a2ba9e.camel@linaro.org>
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending
 bits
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
Date: Thu, 17 Dec 2026 18:16:55 +0000
In-Reply-To: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
	 <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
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

On Wed, 2026-12-16 at 13:43 +0200, Tudor Ambarus wrote:
> > -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> > +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>
> nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
> would say so

Good point, I've renamed it to acpm_tmu_get_and_clear_pending_irq() for v5.

> >      ret =3D ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
> >                  sensor->group->id);
> > @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acp=
m_tmu_sensor *sensor)
> >          dev_err_ratelimited(priv->dev,
> >                      "Sensor %u: failed to clear IRQ (%d)\n",
> >                      sensor->group->id, ret);
> > -        return false;
> > +        return 0;
>
> nit: if the clear fails, the bits are still pending, but returning 0
> makes the handler return IRQ_NONE. The level IRQ refires and retries,
> which is fine for a one-off failure, but repeated failures get the
> line disabled as spurious.

Right =E2=80=94 that preserves the existing `return false` behaviour, and f=
or a
level-triggered interrupt (IRQ_TYPE_LEVEL_HIGH) I think it is what we
want here: a transient clear failure refires and recovers, whereas if
ACPM permanently fails to clear the interrupt, returning IRQ_HANDLED
would defeat the spurious-IRQ detector and leave the threaded handler
spinning forever.

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Collected for v5, thank you!

Cheers,
Andre'
