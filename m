Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114984;
	b=uGIvIUDqUhdBhWTTBmr98Ipa4kb8N4l13kKstsP8FKYlx081MrMsv78RdSSbWqftJaM6
	 /XAFxTGBk8rNQzSyIsOPUul88pDx2QesQzVavwXl8V7JGlWQpELW/qqRaRTUgWP9eXkOl
	 Tw/9dKMFGE0+XmJuQJnEmlXlxm6RsPrmJFaJu8Xj+8h/JLtHhNgTaxE26knYJ6G0+h/k6
	 ntsZtnUuCWqykqVkPHsUFppAGMHJazyxumaW3Sf2PMbtZaXk34W1tlRVRPqucO/aQJ2bb
	 dxPSzmX4hbsPsCSrciIMBZArT2pf4BUtLYtQiTpWDJ9SvfkyGoFiBXwhiQHKVnrH1BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
	b=n+g4yGVFs6MFYcHQ13+wy+eOZ1z5gZtMmmH+Wu1WcuBoNb+Vd6Ij7P0hXtxxf2ubUoTZ
	 6d07Q7c/I7pedrptdOe8jltYQ1ylrlzpNin0coRYM7M2+f07rUBgmmZoGqeTExo67Pefj
	 rCzarSMWsXA7/lgDBFmx+bGMM8qJNAJIdZFVWfJc+uFArVP5P6pibZFTvQnBQhbKpN2BJ
	 X+2lD9NxYYh5xgbgKC04ZzCudtb5RtPJ/p9rHO9dGX4Du4eGET07rMAeVWa4JZmev4MAm
	 qgOht8VEG/Zfn8McH1FxisRDthC1rfy660+fMVl+n6+NYghRp4F3txMkixfy8yTgCqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uNF+KRrV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A887E606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A887E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uNF+KRrV
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1551158666b.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:49:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114982; cv=none;
        d=google.com; s=arc-20260327;
        b=KJsDNQWxbYiSVErKzAcnKL3IrwXk+3uUOBtWrFDAyt2pPViSbBNGZDTWddscZtOYDm
         qSEGid8iiluKQJdzCUQtrXgohL5r560W38//19wgVcYj8+bPAQGLqdJPrtY3Hor/LLxY
         NJsSVkHnLDBJMCdvUDqFVWeDRRX2FHa06WyV2c5+5BF9vU0luhPUA2c4PKnKm1K2yOe9
         7EQXhpBqK21CRLXUdL7srDan2mobV/qqL0dcE7RXrAjZyPKFnm0XdAITIIfNfjSo2a7p
         2nvGh/X9I07foedZAQuVGk6yFvt9hjgL+2QYTHrPtXaiYLCjgA+JFZTtVZ9FpNdM7qaw
         sVlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
        fh=qya+HJBAcPd6CKoaFJ6z+pfG2hHfACDDIMmpy9/8dQA=;
        b=IgHjP83lpF/++8hh21R1cZuDriI+nzFVxyOMH2ADJrmkb+rTdTHAYbtnUJdYN7GTSm
         BIN1Y9Ikm3sYkjycZN0FTsNET3DYHcVDre1DP88r4kV4yD70ntfjonFIX2xnxC0noNww
         i7N3mBTlIS0p5IuPtpppjqc2e8sOZ+Wt3xiahD5DCPpuFP7n5IHfNuBjtTY5TroNf8Ld
         7fA2i+BhCuvD+WNrTRFIgEHX4VP6Wo9jjq4NMhIFzIwzC1MUxxelDhXDF5yf2pqT3wXL
         kKy/J4L3tbJDIe/EPyiMOt0EdQ3q4ykxcvc3BaL3Xx1zW6kicVqgh1aMIsJ6oIpEWbfB
         m53w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796114982; x=1796719782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
        b=uNF+KRrVB0iCx8jjBibG1n/98/OuS4FaIIWcfe4nj5y3cWk/ANwaUppd6fY5rO3dLQ
         Rc8uCzqCFaJ8Ak6n7rcmgioZze+eBYXrVHLnOf433Y/DtayeZk5BfKaKEkTOv5gIUuuF
         MCLQ0Zx4rjQJt+p4tlrzhl9TCR/KPpwjM6N2XwQPYZibjD1IlV4vEIEXfgvjxe18M8O2
         5teP5tdZICV0dP9DO98PHOzkMVdOK1KlxMcZUIB33V7ijwmpZIW0vcikVaSVHBYvyWZL
         sWFbOlbnFzctd8jzr4euu4Hv646WnDYILtFnUl6M7Q0oRx7nYTrHN2AJ6LRnlmmt4QXi
         JumQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114982; x=1796719782;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
        b=IulCfCWVYsi71CYoejcCH/wTe1dgEPmipCGicn37vMLcjQij01Zq8tyQbXh9825NEa
         /w/YVeeGPMnpJFnrxkQMnpC7x/3fdiMJk5linW9ng1OIVhvBaopFtezCF8001xI7Bp3u
         B0tQfsaUgLAM2Aum3gH7eqTgveqXs1Xc2HBp6ARqULNNDxXbO9Dqj+l4kAMgplbpTdDr
         uYDUjUsd/CvmvhFldhaloP8BlAfu4bLOuNDqnTF69vFmvDO/WhpXBhKiedVUe44UCQbt
         UWH6vHp92cFsr7vWKt2x16WR3Ej2wc2ozWa1u02tvFBjk19Tw7KGJLso4NRaMfg47e3Z
         8NZQ==
X-Forwarded-Encrypted: i=1; AL+hErGIkchI8ZMiH99HHXeZy6XvjLEi9iq+6KSU4qXiRcoiW8bezVAZe/5utN3VQF/HyIqOQPqFg4qvk0DD@vger.kernel.org
X-Gm-Message-State: APuU4Z87sNcBpwIoX3fdj+68K58WvyVxJYqXiAw42qBK0gGn5ncWAluD
	ZuUltfs0NVLnF2Moq4E+dEjxNev7nwIQLVNYyKRZSrx5yzmIf4uOoUzXHZAZQmAr7nUBtAqspap
	oqLqcKTVSaXqMLJwuqyYJUNOdxwHtmoVc+irN7ejiaA==
X-Gm-Gg: AZFdTZfadvxYfHauJ9q0tjBpMkgoW0S8S65W53kUBBU+lvaenNPdYLWh8IMYomPIRWe
	EQvMbvEzJBm1yocyufcOUMzyWsBl7Lmqe6SPjVn1vCplkfgwcDEwI5GQNz0ZCVnoht1ugIxyqOf
	o9UkiBTiVmupNROr7M7k2UJdRixHc9xBNEOmBqH++FnOChSzxoEkSRSN5mOrYIcn2M7MUr0Ejhu
	HszlJ4VK5fcgjdY4IRqk3Lmx69+DXe9TDLbwlpisj7pG3Hr4HHy7RB7SPC3n2ieeJN8rlQxwHi6
	/4QKyLHsXt1xJyqX2+F3A18I8zA1dz63U7x2c4m0YAV3O4YB4n6oyKitHhQSHdofzvrDA8OWliF
	z0ASQvEE4qQEEPPzymfKmTN0KTX23Az3JQePmJ0ndikqnv0gNcc4vR1NctVGKYZfdByE+oInb2F
	8G9AIHXZXB8yNY9YIF
X-Received: by 2002:a17:907:ea8e:b0:c49:a235:8e0c with SMTP id
 a640c23a62f3a-c513aadb22dmr2791555466b.22.1796114982089; Tue, 01 Dec 2026
 00:49:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-ina4230-v6-0-6b389e3b48bd@flipper.net>
 <20261201-ina4230-v6-2-6b389e3b48bd@flipper.net> <sashiko-outbox-242857@kernel.org>
In-Reply-To: <sashiko-outbox-242857@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 12:49:32 +0400
X-Gm-Features: Aa3M54pGpwRwvaUAN8Gm_M3Ty9RpvmCBAsQVnx_635-A_DdA521lLe6q-N7nqsg
Message-ID: <CAKTNdwGraDoFei71HYEmEP_+eOXa-E71ZP52b31K2=-XUSG6Kg@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] hwmon: Add support for TI INA4230 power monitor
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:37=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] hwmon: ina4230: missing regcache_mark_dirty() in
>   ina4230_restore()
> - [Medium] hwmon: ina4230: wrong regcache error assumption in
>   ina4230_write_enable()
> - [Medium] hwmon: (ina4230) missing power-down in ina4230_suspend() and
>   destructive reset in ina4230_resume()
> - [Low] hwmon: ina4230: duplicate dev_err_probe() and DT-only regulator
>   enable
> - [Low] hwmon: ina4230: positional initializer in struct i2c_device_id
>   table

All findings seem valid, I will address them in the next version. Thanks bo=
t.

Best regards,
Alexey
