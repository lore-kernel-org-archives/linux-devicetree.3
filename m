Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421426;
	b=WdsSJQivqOl6wZhdtcJ/dsSgwv5CpDZOvhRuikk+z0CkOFaxdxwnAs1QDtWKdJHHBz8i
	 O9kxshM9nfuCuV9DgTwuGg+oBPhCBeyArYXw5oCXayOyiVB5dWcvQgqlHTQjXpsmv1DSr
	 FJXqAfslfjX840hSITF/a/ZCbjSm9SlrE8cmpiZN/3gvEFMJX4M4oYXpZYcosmysxZtz5
	 E1LYhOxMCsPOk8EtdsuryssUSvs86XWjWdKsdvu/tSw6rZEWqeYVOQKUZw/8Z5Yrgb+qh
	 Gc/s7cThnBwM7RpwJx+xNNOz+qLdLg07/lTFDNKJXSM8Zw+v3woGXlOoeC2IgUpKh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
	b=S3GQZpLvr8VDlcc7ajcq/CfEDuj64oKv2HvHzWHIJqMBDKAdFnO9dLKDbdCdcOecATKb
	 g2+JxufBuY+jULu7ksKkUP4O5SdS07+81/beIyDzwPYCLqhKWV1ue41+JD+nRJ5bssgC4
	 7xWNSXr0R54rkodru5no9/vnvUaSCovegitdnTOoO1gLwRoMnEVhhG+SS95Tz0PSIz1K3
	 5ZOYsnLxAQOrBaAIKteDWGD+/l5VlaQpo7mPHQ8u97hVEwPbSAW/ftMt8O8LstOPMk2QQ
	 prwT2h5H1Kvt5Q13/5qB21O3VWCdajvi2+fIdmj2pH34e44Cjg8qSNriaRcQUnglVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IdebG6Ml;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF745606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF745606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IdebG6Ml
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1469576f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797421424; x=1798026224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=IdebG6Mljv0NE6DGiZU4h3KZmZIZ4f97B7KCApy6p6M3CPAHA2HSEFobNSJ5tSKDLa
         5nECa5wDTVrt2tRDbqE2jYT61uYLGX9RkHQ2JdEeTFj4eJclnP2WfLI7HacHEw3qwWuU
         bvKy5A8eVtk6nnaFCz4gPMFiptVAAIo8KCDP1P62nz/4sRJdY3KDZAzADEDy+CClbHvF
         sgZK9B65wuuAzby2tUrkjymH/ZHU7vHjwjEZ8rCwu08jpvj1Vg2xgEjx+IolYoZU7Svb
         mMnTfQ/80Qz7+V40dEENaMNfcbWrbN+AcuhrI1RdRWq48sIFB8aWZ3CMcQruzkz39o6N
         wnqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421424; x=1798026224;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=ju0W1IVsh//nPL8eDo9U2SxzonjeJoG5xMYzfVN22yDMOSkDr7gRbFyea3bIhl0nVN
         niRNPCwXDJCvCjte7oOpGEbEJRufR+dNuC35pX0zjYQeE2KkC6nj8NOoMblMUgS4qdSm
         jMiDHm8i9RD74aUZvcHdGB4lzkVmIxVg7dRx/Z4gf35XZuVMHYq+MJqOV+qPwwOz5xh1
         /7/VQQTyaVULw1pLD0WnL5z5LhlNbjBROgOXUZguEVMJwnXQcTEl5Ivhynn5n1JRHp7H
         qMe5cRZOgOIxyDjQw0LLtPU2090TzTml3M8Vy0120FjrZ/+H1m989/AbbLC00BmOsgqx
         mBKA==
X-Forwarded-Encrypted: i=1; AL+hErEpWp14PxvZ3ZKXuGAnmA1/q3UUJMj6WzABsJDYaNARW3fTI5o4buBA0JLr+n7QzKolXoanFb22/5D4@vger.kernel.org
X-Gm-Message-State: AB4q+uG+lCkIXrGqyCwBkCsACd4BBXR1zlO+dkMjZeGefXeU+rtTXEQY
	IjfCzSldf1Ggb6Tx7m3wqF8VaaJj8+BcsOFRluvM/Dih0wORgG/YSmzwQKpdL7baoHw=
X-Gm-Gg: AZFdTZcNrYqV3WCSbAIhJ1C9uvIw0KK++nA3x7v5NgTrkvlEKXpgZvyymKZ70CT+Q8Q
	smXTsLHrJpOjXJ+WSwL/oSXQBY2oPvsV8OGN9sPRvOYUx+EkAuftGy1aoj4HfrJldYnUXsDmCUH
	U9CmVjVrwQM8wMOEhrn+7QXz9Gwn/1xyRVQTHbn2D7o/koivqW4Xdd/ynUPwlkID9Ra/Sb3e46g
	GqDOJXHQK/9S9BrzzcKs+1t2qQPjVXhZLPpYJoj2TmBVc5ECdVnaui3JA742YGjNIabgdTrW4J2
	txqJggrDOf1BNtMsNEaVK/Ojxd8rRGjpGr0qNP8P+BRkISfE3UyP0nfkmsolZ84xFduRZ0kq/OR
	+V7kd3F8Tq9sMXloF4E1mRQ5hN3APQGqxo+M3PrWIiBCd2Mf0bIcjXm0lhdAZKy++a6sG64pTX+
	5asgWFQiPSMB/tqrcGuWdksuOHn5BmMDVcwERh1t3JokOipsALhggvnfBU+E39fvThMp8EQhh+r
	gJ9Qb3VfTjlM4ZU+SkYBvqFR4ZlOL4caalwT6oDyrXGPH/T8kjx4+gTyrdo+AbUPflLYf6jrrjI
	Dy/oskRJEJchSmu1HkEfSAe60nQzfIfsSuVznDoJRf6TA4AChkEEpO8XaZEBaxskzqqt6T4rDN+
	5RGft
X-Received: by 2002:a05:6000:4b1a:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4ea5cea91a0mr4767218f8f.54.1797421424333;
        Wed, 16 Dec 2026 03:43:44 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm4626922f8f.43.2026.12.16.03.43.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:43:43 -0800 (PST)
Message-ID: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
Date: Wed, 16 Dec 2026 13:43:41 +0200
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
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

 
> -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)

nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
would say so


>  {
>  	struct acpm_tmu_priv *priv = sensor->priv;
>  	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
>  	unsigned long mask = sensor->group->mask;
> -	bool pending_irq = false;
> +	u32 pending = 0;
>  	int i, ret;
>  	u32 val;
>  
> @@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
>  		ret = regmap_field_read(priv->regmap_fields[i], &val);
>  		if (ret)
> -			return false;
> +			return 0;
>  
> -		if (val) {
> -			pending_irq = true;
> -			break;
> -		}
> +		pending |= val;
>  	}
>  
> -	if (!pending_irq)
> -		return false;
> +	if (!pending)
> +		return 0;
>  
>  	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
>  				sensor->group->id);
> @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  		dev_err_ratelimited(priv->dev,
>  				    "Sensor %u: failed to clear IRQ (%d)\n",
>  				    sensor->group->id, ret);
> -		return false;
> +		return 0;

nit: if the clear fails, the bits are still pending, but returning 0
makes the handler return IRQ_NONE. The level IRQ refires and retries,
which is fine for a one-off failure, but repeated failures get the
line disabled as spurious.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
