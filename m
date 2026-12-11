Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003768;
	b=J60mXK3/OdZzc8H2zTyyGYAt6KFmdQjqQmVL/vxWEwRevpQzahUe73zdKji0N144W7Ze
	 ME5W+3AynQTxcdMMebj4tYzCr67caRuR76X54707X47UQmpi/9gRtIPcQdSS32bFCaaXo
	 dgFwW6twiy1yBE81vqPCQ5Dl+3ytg/4FhoguIHj56mxu30uZk/ovYtI6C89puNpGIfExo
	 +L/X053mjFJm+xHn6w2EBjVBOWSULibZenjsWmyV1F5vsshbpA97c8nAFsS7wq4S1g/xQ
	 0l8KV2tNynA3q0cUyCOhtO36Yd0AVFBClp2kxQ0jPu9VahQrkfc3MLze9tIDXTadizw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CC2QJ9TIVSzGBs6GgnxF6kvjCb/BKT3ycivtKB3AccM=;
	b=p1YRUxyPxhE1BOEuPUdV/5h9EoqsCNSdML2MaE2WL9TTHy/UuPiEhoUL+BKn4Bi8U0s1
	 nuIrBEKkJTGwj+BVQ9iHsGm027HJ28474fggAFLsDJPGhRookkOUA9QMqQu2iZJHP/Uu1
	 Rj0+IZENSuNhT2hyO6R5r4Jf2Aud3C50rUo6YrGbls0Q6bFniRmLAkccibuZeVdxjn3DT
	 NwZeofZ5JMVyufN58dV7AXAGMblranTmx2joGNJLOr+lNrRy2ST5OFB6uylO81cED+B3r
	 tAeTVDv4gtmyBRettthxFPIYcdcKptmzTJJM4Z+LajmoM36kTfTUwzWXzDdTBk+YftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=bETHunTy;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D4F606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D4F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=bETHunTy
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ad2c6491fso418018eaf.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797003767; x=1797608567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CC2QJ9TIVSzGBs6GgnxF6kvjCb/BKT3ycivtKB3AccM=;
        b=bETHunTymFNSopMbi6ngoEnhwpuuJL4As2AGVM1hUyAg9yK3uU7R4v32HXIVoChDcC
         PD04X395wmj0Mhsb0BhMqIc0zi+CcqB9L1HkrUENVnbAshEquMbTAzqXoNxe4qxUGJhl
         EYiVwwODGSLA0VXUooJIYwY37oTQcRo6RBNcJvpXqtCQV9FiIIA9uOjmAR7TE2zyzW0i
         6MWaOdw4NiLeV1r7I0M9aN1jbvpJhLhBfJvpVuNZzEngGipzLNaMGOCBFx/L2//IYjZB
         vJsnwj2StTWKtcRjrkuSO469nyAqjDnIBGFLDzFZwQ+0B4pG71h5bVw3R/f3YZqfUXss
         sU5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003767; x=1797608567;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CC2QJ9TIVSzGBs6GgnxF6kvjCb/BKT3ycivtKB3AccM=;
        b=k+zmmLz76KWAVA1A6Bukuyic3GVt7g2nMIaNr0BhhZj2RfOo8+dzF5/jqp4AgJ60Sf
         djwSDA/I1HIyBNV+cbqikDAi84TG3YRUiZyuLraPhfvrEXWVBgEMV98FvH46MntyZNeZ
         /I1uvB9hBuzqSA11QVhHfhSyKFmRxpnnCz+VHfh2iwZLTz6Gs/+bkSqL/02c5whMzl/K
         2V8CgaiD+7KFTpN6tpvVXUmUaoH4Ke6iedEFDsW0oXsN/7o4ijc08hH2UYoJsnlP/qJx
         AEJsXVhSSy6DduJTSaXy8H8O+wKL3kXliR1jxx7rtBz4vZKm3KNunPtldg1YzXRapueq
         7A4g==
X-Forwarded-Encrypted: i=1; AL+hErFG1+9oHem4GwbIcxk1NnWlOlt08xCWHuBwmndisIkCwFP1A4DD6gGuBa0D2ADAO7EJMZ7oBHJ0ostO@vger.kernel.org
X-Gm-Message-State: APuU4Z9x/2Ess9KOWMKmUfWflpadE556VF3BkQ3o5wdRVNgMcGMCWL9U
	46k6HKdMW5ieu0yHaKe6/I4FgzBPeFHItoWDrG7P+/stI+e9n/LlJses5UV/MGXKp44=
X-Gm-Gg: AZFdTZd6MOnHdu11nrlQzoJCd4NVkVP58ZtVvXFP0RShjTuurycxoZICyXhO7fIOWVc
	9ZaD6tASUGwpMJTBiKZO5CXj4ZpiRjGajLX3S2vDE7ZhwDhJRVbUV40Ph2mqMJqwjg8R3hlwb26
	0GeGSbedG2hy2Jrd26E3dOFUf+naWa08a9UlwVUzeUQFTWBkly/bL9cXSNvBh3qjd2/axBznhZ2
	szAsik32+/90p3BtKN4z0V/N/hPUO12Yc1Bi5IjNXaDsi7PwdV5LQcd4TtS16msU2TpBWbtx7as
	81QN0qHzWpTAtEGtEXi6fT/DSMUySvMLvyUgMcTQcnpujqetU8tHyE/TFEHlGAu7uxAgiXv7hqO
	B1GgBxo5HcwYkAzRi104hHwjNoKwwZRGqQJ+lCkkQ9biiaJCSf9PsDggo5uaM/M/gUm6I/HCLeQ
	U6KeYsMv7MYu4HIcdgGwNSiVd/dkOcr7EVqXRWeyEixm6O3oyseqbBbtxOIq+NIPlok4ZoHJMji
	Wi6egfXWWcLJh4X5fJXAQbHS4t7qkS+Pyb1ubgc0k0tkP8Nv7pTFb1LzjnIGMugHYJmUfMj5qTY
	44zRGTvHFGUR5ykZcU4VF5PjfsttINCa
X-Received: by 2002:a05:6820:168a:b0:6d3:abd1:9b87 with SMTP id 006d021491bc7-71c5148e95emr1100633eaf.45.1797003767125;
        Fri, 11 Dec 2026 07:42:47 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad8d32917sm2253764fac.2.2026.12.11.07.42.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:42:46 -0800 (PST)
Message-ID: <2e05c978-f47c-45e8-bd13-207793514672@riscstar.com>
Date: Fri, 11 Dec 2026 09:42:45 -0600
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
Subject: Re: [PATCH v2 2/2] irqchip: introduce TC9564 SoC MSIGEN support
From: Alex Elder <elder@riscstar.com>
To: Thomas Gleixner <tglx@kernel.org>, radu@rendec.net, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, p.zabel@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-3-elder@riscstar.com> <87bj6ti456.ffs@fw13>
 <a9f13c42-2d4f-4e24-a3ef-20c1cb0f9bc6@riscstar.com>
Content-Language: en-US
In-Reply-To: <a9f13c42-2d4f-4e24-a3ef-20c1cb0f9bc6@riscstar.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 7:26 AM, Alex Elder wrote:
> Your handler loop explicitly checks for a zero status to make
> the point that we might not need to write the MSIGEN EOI.
> I've looked at the documentation but so far haven't found
> anything indicating whether we need to do that in that case.
> If I can force the "0 set bits" condition somehow I can find
> out emperically.

By just blasting packets enough, I was able to make the
scenario happen (at least once).  The MSI interrupt handler
was called, but when the INT_STS register was read it had
no set bits.  At that time I checked the MSI_MASK_CLR
register, and it had the low bit set.

That means the MSI condition *does* need to be cleared,
even if none of the underlying interrupt conditions is
indicated as needing service.

I'm going to return the code to the simpler loop, and
will write the MASK_CLR register at the end of the
handler regardless of what value was in the INT_STS
register.  I'll add a comment for the reader to
state that this is necessary.

The return value will be IRQ_HANDLED if any bits were
set in the INT_STS register, or IRQ_NONE otherwise.

					-Alex
