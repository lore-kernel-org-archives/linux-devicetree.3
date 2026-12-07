Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633778;
	b=sB6nxlRF0fvrd41fGJrLpVzTFtGydIv97oNxFJtzWo2W4OgB7DJoh5tJLna1fX+iVmHz
	 D0icCaYnyGIwP+DEG9gMIBvNXwMEC4gur44O3G1CSvHTkhDkZAekkE9mx/z2/v6ok/YP3
	 a+oRHfjdrYqpJZeO4kI/Bc/a6xuNjvgRJcXy1vzO0BgO3GLJoPj/KQzyWAugcHpQm7LuP
	 48q2MG+YZk6w0nhMaXHIwWG316ctwjapSukl6eY4yAWQ5wXYHcUJbRA02e1e6oXsF0/bP
	 Q0juqIHdHAaS+ktW2z774Xw9WbVLoPIdozGeHmDc4TQWP1jIhoZJPihsxTdQvphD85g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mK6mXGjiAwk/QBQwn53vVoj9B37D3DYp7rfJE0htZl4=;
	b=wOjhdtAhiHy3Dz8y3DvDRnExhPQMFy2cLAZDOsXXYGZ+ijpLjSk3ZZA3QF8XDZFnBnXl
	 UnBdIO2LY2Tw522tA8w5Be0QpDiKU9IgK3OOYebzg9hnTac5Z7vAgp+GH4xJSg2IWLt//
	 3zHcq7WA6CI1JrAfZIry113RTqX5BR4NYxoXdbj24eT/lK9WIJJ5pZyptzTVbTCw2Hv3E
	 wjN8csD4+NvrtynvP8wOMbeSZCobXeVJ3IfERWHe/O43v8y2cc3EQqh5Hb1rRqKgtguPa
	 mkrf8/Z1U3c4QYyGYBz9qv9ig5bdBZY641A5AfF2/PnkeW29AOK8gxf1MzKYGU4BL7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vA3QtbTD;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954DA606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954DA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vA3QtbTD
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2286651f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633776; x=1797238576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mK6mXGjiAwk/QBQwn53vVoj9B37D3DYp7rfJE0htZl4=;
        b=vA3QtbTDK6619qH2HxsMsPB4iUkdBuAB0yKk2NdQUQr9bLNjJCrHT9f0ccu8rRZLCZ
         B/b8anf5qc5Idm//kFRyrp0sH30aOKDAJZ2i+eu+SWqRHBGUXckW+smBK03dr3noOGCn
         ntEgKN8l0242U8YFWIhSxe56MQOzBZ4kkcWW/mu2GX+tQvjxb8QRM/M+Tl3DTApy++PP
         3AjcES1g14Z+mj+LuZwIPUt6ObPs1s32x33/h6S/HoYSV+7AV3KYuH8SPCntV5CxwJAK
         5Kd4m3+spXeAHW6tA0w5YdXfXmJ62N7/xdId4HEBzTQhLFZL7tYYd3cNcHkIrzyLKIW1
         l2vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633776; x=1797238576;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mK6mXGjiAwk/QBQwn53vVoj9B37D3DYp7rfJE0htZl4=;
        b=LKQYnxXX5IxEj+wbyD/xcl6jBK5rOeazOICbmTi8ei4nzutXK+sK/ZjN9nUT+pbye3
         vAnBijvAnI7IFnFQfmFCOVLtXVMf7hLmLHRp9KgI5ciPhLo95uhJBUsbpziK24K0zz1r
         LNZy47NQ8YtDvSkwfSmHuO9kufKNVqw8ZR+Tu6j4OoeFZSm4wHEzxDPqS+Hat43f+WQG
         T/YWFo6yI2hNUbmb95Cjmn/JkA1YjCqCar5Bt+fnx7OM9Jya2nstwcpyFG+Dapn24kAL
         d6W35ASwGaitAsnM3Z588BTjx0OxG23wvG3CTLA7qDCl/XmPQfiPnbUIiSVCIujjKC1G
         RmRg==
X-Forwarded-Encrypted: i=1; AL+hErFCIJR6WbJNi9RNGSsBXeGjxv45m1J0q7uzTvHRtf2KyeYqsjOm0/Dsc4fuFgdgWvgytOPjOUsdEVrX@vger.kernel.org
X-Gm-Message-State: AB4q+uGSCmiczdRiGn0HIIeGQTUKz9ltr9pW1plg+3T52nJWQlcyfPRW
	S/bajLk351mhr75ALPV7LkRh+OeS5+sMUl2rV9S71sEiwHRavIJ2A3RdDM1z3kExxHk=
X-Gm-Gg: AZFdTZcIM9/gG3xu9qyyKBc68crdSnC6JqUExYZuY0PstH37HWoo9VxD9BtF78W4l7i
	NKmASn7JMBfPNIzxDRvX21+FqVysa60m0tYpRIZH2+Op1MdI1jqFY5oHuSwYgpM/YpZB6J1sL08
	GlTPdO2wUo772YYtCUI6lZ/ZN9pWNrp2yXONN+A9a3rkHT+xO42FjyzQb0AboYIois16aIc6D66
	9G9DdYUhNvjZe4IUPpiSnL/vjAhX5/+mOWFokzZ0lWJ1gwgs+SDK6KI13r1S3+vsMRxo/mQ39NO
	T+b7BT5a5Odfehd6T2PZkkvwdv1hVXcjy4CutqR6nXRErwRvXtqRiE/k+R8EhadmPhVIRBJupMj
	17xfnUpPNvMTzshQ53PCCro8PLbii3hil6YomFR3VGoLuXBL+Ho7qV88PmL/vEoJ2QC6y5JD6kW
	l3bU8spyjkGjbrlKMJSXjjvfB+7NsgAt9jlmjDiGoHJks4IbxIKVDUbliVndmekb3AGZdUmCdr/
	DsrxxplS33hocRX//mE7tZjLyxctFc8RgTNoV+YCPasRmG0tAfhM3KJfm2Wnn9/IBA7qeWIGmfW
	6ps5IxCZglBCCsybpByN9p+JlA4b8u1XQWeQfO2emW/FAhn6mSzMFc8QPdWIuzrn1SgDVsLwjAK
	6C3WD
X-Received: by 2002:a05:6000:384:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4d1ead4fa89mr18450692f8f.35.1796633775879;
        Mon, 07 Dec 2026 00:56:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm23548079f8f.51.2026.12.07.00.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:56:15 -0800 (PST)
Message-ID: <240fd06f-8b27-41b4-a0b9-10f78a5c8700@linaro.org>
Date: Mon, 7 Dec 2026 09:56:15 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 13/19] ASoC: qcom: lpass: support mapping I2S ports to
 multiple LPAIFs
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-13-8384ef0ac751@linaro.org>
 <sashiko-outbox-250270@kernel.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <sashiko-outbox-250270@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:10, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ASoC: qcom: lpass: unconditional RXTX/VA mapping conflicts with
>    MI2S LPAIFs
> --
> 
> commit 1fdcb9a0baa93e845c8500569ac8ec46f6dbb9c0
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs
> 
> This commit adds an optional mi2s_desc layout table to struct lpass_variant
> so MI2S ports can be mapped across multiple LPAIF instances, probing only
> the LPAIFs that have a port described in DT.
> 
>> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
>> index b4620fc99e264..902ad65545108 100644
>> --- a/sound/soc/qcom/lpass-cpu.c
>> +++ b/sound/soc/qcom/lpass-cpu.c
> 
> [ ... ]
> 
>> @@ -1340,11 +1369,25 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
>>   		drvdata->va_cdc_dma_lpm_buf = res->start;
>>   	}
>>   
>> -	drvdata->num_lpaif = 1;
>> +	if (variant->mi2s_desc) {
>> +		if (variant->num_mi2s_desc > LPASS_MAX_LPAIF)
>> +			return -EINVAL;
>> +
>> +		drvdata->num_lpaif = variant->num_mi2s_desc;
>>   
>> -	ret = lpass_cpu_init_lpaif(pdev, 0, "lpass-lpaif");
>> -	if (ret)
>> -		return ret;
>> +		for (i = 0; i < variant->num_mi2s_desc; i++) {
>> +			ret = lpass_cpu_init_lpaif(pdev, i,
>> +						   variant->mi2s_desc[i].reg_name);
>> +			if (ret)
>> +				return ret;
>> +		}
>> +	} else {
> 
> [Severity: High]
> Can lpass_cpu_init_lpaif() fail with -EBUSY when DT combines a Codec DMA
> port on one LPAIF with an MI2S port on another?

This is the whole point, for every LPAIF it's either MI2S _or_ VA/WCD/WSA,
they share the same pins so they are physically exclusive.

> 
> In of_lpass_cpu_parse_dai_data(), any RXTX, VA, or WSA Codec DMA child node
> sets codec_dma_enable, while only WSA has its own enable flag (wsa_enable).
> Earlier in asoc_qcom_lpass_cpu_platform_probe(), codec_dma_enable claims
> both lpass-rxtx-lpaif and lpass-va-lpaif unconditionally.
> 
> If a board uses Codec DMA on one LPAIF (such as RXTX or WSA) alongside an
> MI2S port on lpass-va-lpaif (or lpass-rxtx-lpaif), lpass_cpu_init_lpaif()
> requests the same MMIO region a second time and fails probe with -EBUSY.
> 
> asoc_qcom_lpass_platform_register() hits the same -EBUSY conflict on IRQ
> registration, because the codec_dma_enable block unconditionally requests
> both lpass-irq-rxtxif and lpass-irq-vaif without IRQF_SHARED after
> lpass_platform_init_lpaif() has requested the MI2S LPAIF IRQ.
> 
> Gating RXTX and VA LPAIF MMIO, regmap, IRQ, and dmactl initialization on
> per-interface enable flags like wsa_enable would avoid both conflicts.
> 

