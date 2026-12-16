Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419820;
	b=4hFIWQ13KOM9YnKY7D/6WWbtINzosjW9JN701rmkrNjQYSta2R+Do78xVzsLOdW1XPeU
	 pZNbSUOnt5xXs3Rk8J16u1W0lDtBLVleHZvAMP4+qV1RaW6zm027ZwM3N5PlvUze01VbR
	 evG3XIBvOtenypZUjUMfskMfmxbHBd3tWySoSAa3m/WM5dMHl32zvVFGE/X+QepnwkYud
	 aTDWeVcVBQAJKydEViqUvuhrLBggkilF8QrONVBWH5UFdgzhBIZdwufUQELGCwZnXxTek
	 xsWWNDEdnwQVpiw7ZwdV3D2hYucrvYxB8YqkJgQxiRgGkdDEbhs642cHDuvLZ4qQEVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
	b=QR4ExINkEj+oKhcyWj4b9vmPvtKeL56s2HZy9Oj5uc5es9Qg6l61BGh9D1YjC5qakf9h
	 GHm6j5XLdsUxA1PE1dAuM5OtgLUylmVUBFo5ua4p/9zomIY5z0mH3tWGw5KHPhijIA+U6
	 w7JBiKQsnsBodWctOvd77uEvjPSpDvLLPR/1AivEwPyqjYlXnz+nzijjGdYBGNuDpFOXK
	 G8nA6vsy9sYBppr72XyNp2Bk8RsK8MIr7zBQNOsWeAwxIuT/JN11m27fnFt+s771axxST
	 H+wfAJcHCEn+N6B2aJcZ9pbG/Y4EN2xC+5pNB4GT1k2pIfEpeps3cLsAHBWAyzhE2IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yYtH/kfS";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44ABC606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44ABC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yYtH/kfS
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso16281325e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797419819; x=1798024619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=yYtH/kfS9vNVgT6yqJpoHG5CjAqM7X7SH4zca9RUz2JgKiAd+zBTQe2C7zirwQGvio
         UC7hYo7Fp6Zqhw1XBQ+Wmy42400m+tfpEsiRBxv//avDveMyAvcp+v0PiSMPMP4BGePf
         hPRARBKg7pEwqXR/Np++fMAuJZ/MVsJkVXbYnRQJWCd7ByG1PxMwf9CfEQObyu4TPPih
         JYRGICY7G7hopFvqPnwMewK/L/bjSZiAxCpqOsPww1fVlpHh0Jg5a9zRNiKCAWagDhRL
         jK0NYFpTy2UlEw9r1f1JYwYf8QPikk30Fvpz6fOPwqVM4KbDKXH/UQEAJlmumwtOVoxP
         IoYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419819; x=1798024619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=JuMrU/KpuVBPd8eZ/kP1veHR9PRXt3qjqzOFGvJvQXo42f9hWO/Cj1E8J7U5p/kNL/
         rQLeCrq4dmg5FVsE4KZoUsfv5De6D8qhnQ+DWqRNjv9+mwbjJG3pZl+PsDt5wQiP3t62
         B7BJgwXRqa6M8SBHi0e993G+i7Jp+NOvqXBYIJDZJcn/442i6JJHT7+/SMzBWreWQKtB
         s4Y4c5QRNVYA9hn+EUFi91/X12edxS58HSNSYQ9OYLp1+cJKSLlaBvRSOjL2wipQ7nBG
         p6shjiVR8qKSYmDiqycVuRkVEG3wMVBgmuAC8ncT9XXa+GpwdJ2HZVXgXqUE5LLG2+xh
         v6UQ==
X-Forwarded-Encrypted: i=1; AL+hErG+j9/X+j4nwl8KsgRkYDRjFdc5KC/uoPHbvrJbaIV+82/6vZLqTze1ZRx7vOwIKhFTKKUpqDLqWsRX@vger.kernel.org
X-Gm-Message-State: AB4q+uHlsl9R8+KPvRkaWiDaLPCvqvEz2KkIWiISdNbP2rTWxl+dN7Do
	BKPLraZzCOcmyPM11tYlIPUKdSEOF5h+/LVVsavYXGMeQn4tjVYe4xiRWcC5hW3Ye4s=
X-Gm-Gg: AZFdTZd+v3WM8ZvcGM1Flyd+B2M6TwPdXU6hUdKt+KAdNnbE2ldGcbHubMoMf9ndPQu
	HIxjUR4bm2q5W8qJVJZcX4/X3bnoudOUBn/MCW5BBQPZYp/ez8E+jQTk1lQgVU3fd5x+AQGeQ0A
	pNqWCmQD/rPSczRyulLdLxESvxk4m5Ozutg+qKXVMJQVGPrQ5AMP/vFVi1pNRdyQzekhussZ88C
	BoeZwdiBiZ+YuYbsZACHooCo0DieObRFujoL44rkuHbdoad+3Ukal8twwplEZ2Wktby5f53Ct1G
	ppTV+iyl2aDzNkq6SqI8k+lK779z/14pVsRjwEFgTdnqkrloK/3Lj3shpvEEdQPpguof0ySJ7lg
	P+/ZTQWt4TItQWHJnKe+ViAJnhxkKI3hJINKSwWeT7AlLfkAgtTaiVonUATOAFf1KnRAsfHnV/S
	lYYQWNjBx/51kmuWlEBONgnZhYW9lZmA77qOAwAVB6S6658YIF6x/ruBv4r/BZkQ9XhCLC5Ky87
	O5f4nirpGGtwsBn4soT5wQi7HCMEek+P/QEmLHaYWfiPCQ13+8sKRUL6bvoeBz3fjxwKJqhz/tA
	oxDD6R1n2Qn9rpxUwudELuqJEOzFNDaA1u0RWnp5BvkJBsm1A7gLIk8Pu3gk
X-Received: by 2002:a05:600c:628c:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bd9348e6b8mr36546535e9.1.1797419818630;
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm108700965e9.4.2026.12.16.03.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Message-ID: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
Date: Wed, 16 Dec 2026 13:16:54 +0200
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
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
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
 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


> +	bool enabled;

nit: unrelated change

>  struct acpm_tmu_priv {
> @@ -230,6 +231,30 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
>  		return ret;
>  
>  	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp = *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp == THERMAL_TEMP_INVALID)
> +		return -EINVAL;
nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
runs after a successful .get_temp() in the same tz->lock section. Fine
to keep as a guard.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
