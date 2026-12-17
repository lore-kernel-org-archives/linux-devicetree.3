Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501024;
	b=Ct5F7MG51QxRjbCULIBSudbdlViu3yFCMgSs9bvj+7IE+AgsVfhHfE9ANd2cLGv4Wbih
	 AkBt6uBVH2flRPnKMvfpjOQ1L7uQSSrjK0pO4MCaJzAbiQIxT4Fp1NMP6XgOuhfyZEAsA
	 A/N/hXlQytXTmUZSv78Muka9e5W8A5YvSV3tUPc0zkQCHu0qdPc/TG1Arg4CC74Ereg8i
	 Vz7hfw4SVi4g9qiZKxH5PQn0MqjAiUww9wVqIT94R4SFxFB4hA28YHPptxYKGwek9FNpO
	 wNqNO5JRnQBgjaE227fjAtnO0neqxzHZuayALs0XitGnnFpyqv7+0Uk3MdOzcAInm2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ECuDUoh4Cyal3FTWYtxWWc8kTabUkoZ+Ivojyst+X/4=;
	b=jmzixcvpmR570wRGrtvBCZdCKmkgxYrgBV3lzbuCq9nRPGa1HkC300mVbShb8HTsdyDJ
	 w19gsnY+DQcpOIfR60mHLExq/Vq9qFRnoARfyXlpHK32KwVZtAgzty8JT6aV8kZReThqj
	 ZyyFPt2Cdg3xrjoe9frksUeV497ov4eImUrbnnBFsKC7WkfiLfbEwk2lZcPjCy2FyXVNI
	 QFhrDvnbddmhc2KEyYntcxOjPAPA1cX78B5Ed9j99A5ZNY9jG6XlxkxNcO6jzefyOn31p
	 eZjlUEoA2ndOeBwemH10uMnPoK374nZVDk6ubGSGr7vsqqHw11FjJC3S9sJtWA+S0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IUl6Yk+D;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C953A606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C953A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IUl6Yk+D
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa5103so275202f8f.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501022; x=1798105822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECuDUoh4Cyal3FTWYtxWWc8kTabUkoZ+Ivojyst+X/4=;
        b=IUl6Yk+DUX7p288MANyst6Z6Y2ryiTBRzIuEE9Qy6YL45PmdzxqcK7IOifkhMwj+ug
         rF1AIh9lyDDthBO5cfxSeG+sJluq6TCoWFLAiEAuexWIRpyMd2FUA7DjWKvAdQk7G2uT
         EBizHZCzbRnCQrTGZTZW1dmbZJiwaHur2o6ezNSRdC2MDXPRIFSwKkZZzCRw4siyLuzJ
         IilPCID9l0/e8baQZhgd+Wx+DnNA/tDs4X83JMymtBQMP1U6NnUBRCloe5kncCJR+J1t
         NAwu9tAoTwBHTeXYmZdM7qIcMTuSHH8QMZ6t1F8y6lMjn49kSLqDjCXxX6oYUzDPGN1t
         WRmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501022; x=1798105822;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ECuDUoh4Cyal3FTWYtxWWc8kTabUkoZ+Ivojyst+X/4=;
        b=wBAH3vfDJzzSbxzAXvNUdlkrl5TVoBchySadIJhSMZELZphkjeyTqKeUexs7ny8AHS
         2dEz1JecLnsRAuOwaLPGF1+G604EEe2RnSJBj6RAybe5u6Pbw4HmEOCfdWGmAZKEYRJU
         qMk7v1k9Q6bm6XoQRkQTXmraOz7n/8w4ODV01HkHOYH3axJlg+afOTOzkU12NF0F8o4h
         8hViJ7RD0DlGzsmuJOWTrjmfDi3TNxN6LenUpw51Vo9284lJyaGtaxiCeZam3knfAzE6
         i/SQMdRQrLdZe/EDobIurwMG11MeeBxi+bw5o193eeRDBD3dJY2jKrUBdnFRI3x4Y2gC
         WLrQ==
X-Forwarded-Encrypted: i=1; AL+hErFthPfWSs5KmNI27bOxzNhUCTyP9gzdch+MW3BOd7HYDSQKc1z8exWFA6teoO2dWGtK9gGEWp7ER4mX@vger.kernel.org
X-Gm-Message-State: AB4q+uEv5rGpY9keU/jjynw2CVP+jo/0dqS+So63/tKohm6gTl3XyIg8
	Me70xbgU0XnlW1xSzhXFmE9uAWy3rV5q8gs9HOsEUkZyJGtkWNlDUzuRLfVI+nmB1BU=
X-Gm-Gg: AZFdTZdpK6D0FBv1L2at9Df32a55pUKurAhLrgxOD/Jq4nyn1mOOfWdqPNZlML1iyRS
	+Qrs754CYRNOQ8O+WVCA/Y/XxVdF0wPPySGvtRz6/+xcxuxQgwcicqLSLdHBv5WM/EPLdUSLN4D
	XtcBjV+OqGhqIVhJJDMzxTjymwtRFCx4G8MzqdM++BSaW4L0DVXe0Dp/tPFNRkpL2ZbA3nCKOIl
	1EUrddkXJq4NeZ48cTjbzU17tr86luVuGoq/uGi+yjWGGPRrjxz8l2rzaw12RZjSryfJHwWJfV9
	64oUoLAgQ/yLGuBIvwdFi73bzf4hqsQB4iWGWW18Ek+HCygkos4zO3Fb4ogjlIfUuaheBtuB59X
	Ez6aVWOWPTjiyA54xX22se4iHANsXMzcAkWrILyDACL/NQUr/W4+D6zlNE3nYPam0B8owf4xvuG
	yqQt52bbqVKv2aAvQcZ9+kMIWuE4htloyjXrlhhRV+JZgXriEcJmWaKnCuQcfs70TzixDHvZB61
	ilFG/UTGHD9euvrtGI6tx5FsOE3PLtUny8B7OMiV5WXNPBcpguXrLMP0P1YsGf/5/iwlra6RYh/
	0vhXwUYiOVygVFcEyYkvOZCWADiGWOGQlqc1sc2SUwsUWACkXkh7VrGfNmzjga3HHwEbD5P/vdg
	6DbQdOSI/qauYGmk79VrJNfLebBBI5HTp0jmu5gro8JddMiOvcho=
X-Received: by 2002:a05:600c:3107:b0:4bd:971f:b858 with SMTP id 5b1f17b1804b1-4bd9e0dd1a2mr22402205e9.26.1797501022004;
        Thu, 17 Dec 2026 01:50:22 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm188715165e9.5.2026.12.17.01.50.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:50:21 -0800 (PST)
Message-ID: <a0b096f1-255a-46b1-880d-36596b0f6070@linaro.org>
Date: Thu, 17 Dec 2026 10:50:21 +0100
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
Subject: Re: [PATCH v2 07/15] ASoC: qcom: lpass: only map the RXTX & VA LPAIFs
 when used
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-7-e7923adc2ccc@linaro.org>
 <sashiko-outbox-274896@kernel.org>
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
In-Reply-To: <sashiko-outbox-274896@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 10:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: lpass: missing probe guard for unenabled CDC DMA
>    DAIs
> --
> 
> commit 1396e6037c09538ce159794be3455ef3b987e605
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: only map the RXTX & VA LPAIFs when used
> 
> This commit adds an rxtx_enable flag and only maps registers, requests
> interrupts, allocates dmactl fields, and reserves LPM buffers for the RXTX
> and VA LPAIFs when one of their DAIs is described in DT.
> 
>> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
>> index a68ca4d4d63c7..a49ffdbca0b9a 100644
>> --- a/sound/soc/qcom/lpass-cpu.c
>> +++ b/sound/soc/qcom/lpass-cpu.c
> 
> [ ... ]
> 
>> @@ -1342,14 +1344,19 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
>>   	of_lpass_cpu_parse_dai_data(dev, drvdata);
>>   
>>   	if (drvdata->codec_dma_enable) {
>> -		drvdata->rxtx_lpaif =
>> +		if (drvdata->rxtx_enable) {
>> +			drvdata->rxtx_lpaif =
>>   				devm_platform_ioremap_resource_byname(pdev, "lpass-rxtx-lpaif");
>> -		if (IS_ERR(drvdata->rxtx_lpaif))
>> -			return PTR_ERR(drvdata->rxtx_lpaif);
>> +			if (IS_ERR(drvdata->rxtx_lpaif))
>> +				return PTR_ERR(drvdata->rxtx_lpaif);
>> +		}
>>   
>> -		drvdata->va_lpaif = devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
>> -		if (IS_ERR(drvdata->va_lpaif))
>> -			return PTR_ERR(drvdata->va_lpaif);
>> +		if (drvdata->va_enable) {
>> +			drvdata->va_lpaif =
>> +				devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
>> +			if (IS_ERR(drvdata->va_lpaif))
>> +				return PTR_ERR(drvdata->va_lpaif);
>> +		}
> 
> [Severity: Medium]
> Does asoc_qcom_lpass_cdc_dma_dai_ops need a .probe callback to reject
> unenabled RXTX, VA, and WSA DAIs?
> 
> asoc_qcom_lpass_cpu_platform_probe() still registers every codec DMA DAI in
> variant->dai_driver, even when rxtx_enable or va_enable is unset and its
> regmap, dmactl fields, and LPM offset are left uninitialized.  Unlike MI2S
> with lpass_cpu_daiops_probe(), CDC DMA has no probe or open guard.
> 
> If a machine driver references a codec DMA DAI omitted from the lpass DT
> child nodes, lpass_platform_prealloc_cdc_dma_buffer() runs memremap() at
> LPM offset 0 (aliasing another LPM user or physical address 0), and PCM
> open succeeds with NULL regmap and dmactl pointers.
> 
> At this commit, lpass_cdc_dma_daiops_hw_params() fails with -EINVAL.  After
> commit "ASoC: qcom: lpass-platform: restore the codec DMA registers on
> resume", the hw_params error path calls lpass_platform_pcmops_hw_free() and
> hits a NULL pointer dereference on dmactl->enable.
> 
> Adding a .probe callback to asoc_qcom_lpass_cdc_dma_dai_ops that checks
> rxtx_enable, va_enable, and wsa_enable would reject unenabled DAIs cleanly.
> 

No, the configuration in DT is supposed to be correct
