Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633151;
	b=e8X9EyBvLH3/OqCg9TMT//wVEPhgeXF8ooD8a+dtBX7ilge1+UcldFQv7W3iUXb8EAia
	 pEdxXnqPCEb9Qi07h9ChUBeP3YoaoTv/B4XCDy6twuZkV2jyWzSbq8XOIC2xaJ/OIdjEC
	 lcU10HZiSC9ZGak47NXjTVrelX5l3Zx8Wpc/KfAFQ4TlyAe/Xx8C68wnkj8A341NOuVI0
	 vfocFLiQyCP3LaK8ezH20E6cNE37jNLVs1D+4YcLwobPE+j4WzXSzWz8wU+EagEKzj9Ms
	 XXTk97rSwuMtIYdAdhMHJep4G0HDMF8qGdre8aoTy1Yfr+r9g3Ibe1m6OrQjoGkwFOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xOoz/21fg1C7pLJfHDeIR+lmqZkiaz6UY/ANh4x20kE=;
	b=X8kqQJFe+gA3YTwFsbPTR6GhFULXNnmbH3iOHCW/DAAUgkomiKE7el8ioHgD9Ej641+b
	 SKHnx/fHlIHyyAMUomIDsLFDBORIeUcZRmsJal9GXWGSJXi8rDMqnOfKxHQMPDsLW/4SB
	 R1dAfp5gyHkobFhAY9vf8/t4Py0YlhdLDI+XRf+1dmI0pIQwb78Ffqa37hUKax6AvNyM6
	 Osa1mEcOygsXOj5TetkWh7vgTN4SLcLAx3uSqYwjzlSUiKHGhwqBlroqDs2jeD5u2Oatj
	 Cbxkazp9bCZ5MLWUmB/9EyKzTRTHwML960coWZ05CdPje2sfomiqy3WE+GYf5z8PZbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X2tJLnSQ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C9C606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X2tJLnSQ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so30974625e9.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633150; x=1797237950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOoz/21fg1C7pLJfHDeIR+lmqZkiaz6UY/ANh4x20kE=;
        b=X2tJLnSQg3ogs8Gc6D6hOE1zlnwEs/RuquLCH+pWhGtD+AP+1OO6y5qdgrdH5DSmkm
         IB9mmGm+uisz4gpk4A+iOXJFkAqhyZpE5vzk+Qgmv1TMpfSsHlaPvYW+z09xm1aPASEs
         W/2mtNF9x07PZYjH0aXy9MuNi9UD85yx1lqqDNALgGj2J4DXy586+yqIi3rYYoHKE3F1
         6mK2gvagJsBZDVy68z0W+lTksSTEG/WAEGg050Mwr9/uHo5F2O6WNH93+oflURCQc+0g
         zTKYIeCEWmmfrrWyf+ziXm9Aa/Q5eIixu5qQ7rf/YLcRg0dM5drYXOzwOqTofzO+awlO
         1leg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633150; x=1797237950;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOoz/21fg1C7pLJfHDeIR+lmqZkiaz6UY/ANh4x20kE=;
        b=bkW5vTkJAorCwG0NIEJf2HpoZnMxYRoiXhFr6/qAhaMBDfN6C+OReFOv/B973pZcAU
         xlIrQsNo/mOZG7YdngfEm2n998G1xxXNMBhzDgZTqe7SW4n1ShA6WVrGtQA4sfn8mb74
         olqzxbsCURCaqdGqNWDq65/TjQu8/Vef3zMWMV4U9hSKcU6zEREwgBXxak3cUFlgjaWL
         XTt0jdVtUa6HRMCiGZHwV2BbRGr4HTA085zb4dLGTYspnuYCwT5wy0Ot15Vzx7VaWzQF
         dXmvvdSob/Vga6ihlLjqcBCd0sA2BL/zTYE+Wuv40v10K/5sw+1adfV1cBnkCVOi4w2A
         cLig==
X-Forwarded-Encrypted: i=1; AL+hErEM8SAuWUyrzXGO8O39t++Wdm6jEDSL81lP1HmOBKoyyXN/ftPqO8Qh3wm8PVKBpfYSLtRTSXDuHTYg@vger.kernel.org
X-Gm-Message-State: APuU4Z8grfgKU6c0fFa3iwrZrSucNvdFosSZHdSMYL6ONU3J9im8ph96
	8wMwvHE/kJwEpghU+BaQnWX371fvwSIWnjRuL0OCS9jkjPfUjrCD2kpqN8pjJ8Ex3Fw=
X-Gm-Gg: AZFdTZdYjPdiGe1M5yWM+YSkPyUa61FRwm3xr7QGd4Iq7NlR9Ipa+t2ynxEqlPCEE3+
	7e9esrnYkkbZU2cQ2rx12oHb/wH6HaligX/wlVaUDtG9pKOiR7WoUK1CWsaMyhPa4GkhI7BnEXR
	A6Hz1nb246ZjCEObWnH3d+x1CVQsx8+M17ZsselPEVgf/SR6KAOt/eacIMhP6KatngqA1so9NMO
	4zs1NQM+qjKaTB4LmQq9NaHLCvQhYEk+FmNRvWP7miToINjW4Hp3xQeFH0R20qCmJoW4+Mjy7qn
	VkPK4NCX6ZbC9atdxvWJJT2aSvmka+VHCzG+8pYmkvXbNJOFCW0Soluq+Qcf1j5rCWF4AmgbLZ1
	vhVRCFxLerkrY3ldrXWcV4pMVq4DUiTACgpXDVSouOjToyeyMJrC/wy1bWniodzdKVrqlij/SWq
	N7BSQjaVci/DXmsR7r1Fa+EGU1GPYKY1sBYj4Mh8laMUCl/aagAvgCn5vehZFZxodv5Y5hzJ18s
	ufxVNrX949+4nsgr3k+4yzcXLaYaSRvUAmTGrEQM1jNBSt0Pd/Ox1uLWreOHWZZwe2nMFB1eOkY
	fCJ0N7grSb/DaPjmjjaxaAtBr1tRFvzabhlaQ0SC8BzQYKhSc7OgdTPQirhX/K4KL/VNW/VIU2b
	gJ19fnpemrDDPol5OeB/bskQAA+U=
X-Received: by 2002:a05:600c:3488:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bbeb8f992emr186072945e9.34.1796633149527;
        Mon, 07 Dec 2026 00:45:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm262574075e9.3.2026.12.07.00.45.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:45:49 -0800 (PST)
Message-ID: <48c8a9bc-3fbf-415b-8187-cc94a515c448@linaro.org>
Date: Mon, 7 Dec 2026 09:45:48 +0100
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
Subject: Re: [PATCH v3 10/19] ASoC: qcom: lpass-cdc-dma: add support for WSA
 codec DMA
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-10-8384ef0ac751@linaro.org>
 <sashiko-outbox-250218@kernel.org>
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
In-Reply-To: <sashiko-outbox-250218@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 17:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: unchecked clk_prepare_enable() in
>    lpass_cdc_dma_daiops_startup()
> --
> 
> commit ff90ba0facc4134cb0b60ca59d61de202064760a
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA
> 
> This commit adds WSA RX and TX codec DMA DAI cases to the LPASS codec DMA
> driver, wiring up their DMA control handles, interface mappings, and
> codec_mem1 clock handling.
> 
>> diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
>> index 2dc8c75c4bf08..d7f85a4f9d999 100644
>> --- a/sound/soc/qcom/lpass-cdc-dma.c
>> +++ b/sound/soc/qcom/lpass-cdc-dma.c
> 
> [ ... ]
> 
>> @@ -184,6 +211,11 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
>>   		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
>>   		clk_prepare_enable(drvdata->va_mem0);
>>   		break;
>> +	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
>> +	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
>> +		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
>> +		clk_prepare_enable(drvdata->codec_mem1);
>> +		break;
>>   	default:
>>   		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
>>   		break;
> 
> [Severity: Medium]
> Should the return values of clk_set_rate() and clk_prepare_enable() on
> drvdata->codec_mem1 be checked and propagated here?
> 
> Because lpass_cdc_dma_daiops_startup() always returns 0,
> snd_soc_dai_startup() marks the DAI as started even if enabling the
> clock fails.  On close or open-path unwind,
> lpass_cdc_dma_daiops_shutdown() still calls clk_disable_unprepare().
> 
> That unmatched disable triggers clock refcount underflow warnings or
> prematurely gates drvdata->codec_mem1 while another WSA stream is
> active.
> 

This is global issue, this will be fixed in a separate patchset.
