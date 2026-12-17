Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500941;
	b=lRrvIPPlgDFafQneM9vZAtf5nfMwI/0hqD3z3saSggbWY/zoIRfu52sWU5na4CA0UVND
	 8rpeAFQU8jWvAmbfEKEe2/c1Jdl2qvCN27JpTWPd3yWJpKC3KqAHfS7mczwW6bo3O4c1M
	 h4nic9BnumNjMqA2/Y1kvT0EuQOx/pDUc5Uf0gGxV2hVClx6w5Esj/eFpOJntVa3bg6fh
	 XTrVsYEfMggRhaUXegJvu/LkNxz3xJhNQGn/o1j3Daq8u+yxEuyjgu2uYp+VW4CsGK15d
	 JABszfhivwzQYRA4FQiKvChAZXQIZtGC1jRBYeDDTvoARolpZVN9lwT09Emyz46OIvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Sq7pFeFoOO32QAi2ycDxJVkTDP+6z69Jdijp7yC7FQ0=;
	b=a2fSPHzGCHnheZKMBTAODt5wUaJW0G7AlyYodIqllmJhvBWEo0QH0cZTE9/VYgAsjIGu
	 50KfUEzWt9tlZx1ihSblTBdLtrYVXXkmuxszspgIT5LX0WiKyCgqt/ZpPk8J7dws1ItBK
	 FDZc2mFUOBt4WFt04H74RBq/3r9rM4UqrYPZSuU9nw5JbxXNUxRZrNMWLerTix2ydRCpF
	 s3x9dOfGLBQ77OMM8C/wwlezSJVojWsc8ZWwsZ8CGeWfKoItNoMLeU0CDliVmMmHtSil0
	 gu6kKiClQ1d4+Xt2iOh2u0pp6dZOM9Ld5sdTdCPGNQzKFz01We3qEETqDh6aMr29UDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nTo0ECcd;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31BC606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nTo0ECcd
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so3594045e9.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500939; x=1798105739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sq7pFeFoOO32QAi2ycDxJVkTDP+6z69Jdijp7yC7FQ0=;
        b=nTo0ECcddmjn58kncxEfwcTiSLGgtMtU9Fl68h2Dlcv3zj/rTfW1qwqKEFrmWl/odH
         GPa5SNyB+di63Apfp7kG9ZyoPRE35sVMtBlwGci/vvvUIeB8aoBIH2KwZSOAVHyo33le
         BlCn2YJmQ/s3fRCuX/kZR/KpaHyfoXrLWc15s+6eRQ/rDUY2mHneEQ1lBC/z5Goc6dpl
         e0w5zrOhD7jmJM20kzFR81M6r4W81kJVRWyU0g2osDIy8bwMLF7qvQY42LFfeHZfmL2+
         Ey9y+lfuMt7E9lu1eC9q0aKIDkHobSpmlO7cKCZNcNaf8yTc57NteUustAuD6566d7ld
         WLKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500939; x=1798105739;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sq7pFeFoOO32QAi2ycDxJVkTDP+6z69Jdijp7yC7FQ0=;
        b=R8WGg6jxsTa+dW1EaQfoTAkHHgsO9LSe8G46ad1w2HPzYfKXFhWxEjKjzCeD67GegH
         NN9jrdshVvQia4fN68A7RJjX9jDRfDsLjd/x2zQqtmY1HLCx0pqFeQaLjj/Z+9IMLZsj
         0zJ5aLmDjwbpgCI+i+OALzrK9s74/Cf7+YuAblsTBWLwYcZvlz4F3ZhFt3KnmOI6Y5by
         Po72ZkDbVtW1+o/A/UU1pZC3lkLMvMKp4ZErgYuS1CdQmfP8smpbDUTADM50a7AoWCTL
         QmR+OA+TDTTt9seFzxp3MJZcXT4Sd6ibLFUALm3MNIvq5JrjoUDuVNIp1qUGohVuQT5I
         8Wuw==
X-Forwarded-Encrypted: i=1; AL+hErGuKYyxhuqgjCcN+7zAu/yL/TtbASKtnQ8MT0ieSYYW+un6YoKZvlDfLfAmfhCejROFJe45hpVckGZJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHvgbtttcFyz46T6BvEPvPK+8qkZssMrJQRHnJLlJpwIZUWDO0Q
	XrqXkVu7GaazTh9P0zNg31FNHFprgCftU3BDJ2N1ONth2eJFUiJbXoFXLmeZg9f63OI=
X-Gm-Gg: AZFdTZd6UBE28P4ZLHwKpe+oLD2hnsFtI94GAICfSTvdYJHadMbcmCKP97kn4Tt+ewL
	++BOiBsNjJA381/cxc7Ntxa2gUIbkqIluDPAsJ8/5vQmh9/NN+9JOYp+npRDFESwjxeOpCCk5al
	BBlUOkNFE/2gCQQF64nLguRpLGOJpz0z1NRvi5xbSlS0dXlPaX9yhiqVsgcoe3LsdMNi/1LDwPZ
	mFIMq8lVy6bkS4995UjNSG61j0RXw98TLYTSwar5oUcybZBVYItxBJ3kwaC7eFsPN2rcS4rPERS
	sTMN175WdvKtzoQY4J5KxnbEhZogmJRrZXEXzX3qecvxp3CwZLECc84y49V4Ui1mRoh71gfYpLf
	DquOhCnKLVe93YnarXMi4lDozaIEHZrCQ3mTYcbqAQ5yxO3cioxvJXBrwlsTXon96EfUlZOCo8I
	90Nv9kX6yLbtp15p0rGcBcHsNelzJq9HHqsnMp4Gd1R8MQ1I7dZXk5C29PqnRgGYpku18GE9G8X
	syReCgEUZBaVB/fb2gIaiJ5itkz48aE2QdzPwwQTqsOBS+9AqxdX+84OuyDXzfSSklsi+cUr16T
	U035sOFIhO0N+x1+y3cPQ1Pv1SCsQDXmDcDGsTRIJCf4ksnKZigzTRjqz6AS6bnpUIzEDAr/tGB
	5/nlSv99IeeQ95Dn9ZfeaKKCsSWfyNQ==
X-Received: by 2002:a05:600c:5247:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bd9e0ec4bamr22286395e9.32.1797500939082;
        Thu, 17 Dec 2026 01:48:59 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm230480085e9.7.2026.12.17.01.48.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:58 -0800 (PST)
Message-ID: <74a44ee4-428e-4316-88a9-78d3b3d3890e@linaro.org>
Date: Thu, 17 Dec 2026 10:48:58 +0100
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
Subject: Re: [PATCH v2 05/15] ASoC: qcom: sc8280xp: fix the lpass-cpu links
 handling
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-5-e7923adc2ccc@linaro.org>
 <sashiko-outbox-274895@kernel.org>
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
In-Reply-To: <sashiko-outbox-274895@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 10:33, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] ASoC: qcom: common: omit qcom,lpass-cpu-apq8016 in lpass-cpu
>    match table
> - [Low] ASoC: qcom: duplicate lpass-cpu detection with hardcoded DT
>    compatible table
> --
> 
> commit 441042a11fcdcc681d89fbdf7ce1f567dad6924c
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: sc8280xp: fix the lpass-cpu links handling
> 
> This commit adds qcom_snd_is_lpass_cpu_dai_link() to match the CPU DAI
> node compatible against known lpass-cpu compatibles, and uses it in
> sc8280xp_add_be_ops() to attach the lpass-cpu callbacks before the DSP
> backend condition.
> 
>> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
>> index aafe12981cced..5d1cfb195dd0a 100644
>> --- a/sound/soc/qcom/common.c
>> +++ b/sound/soc/qcom/common.c
> 
> [ ... ]
> 
>> @@ -366,6 +367,26 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
>>   }
>>   EXPORT_SYMBOL_GPL(qcom_snd_parse_of);
>>   
>> +/*
>> + * Match the lpass-cpu cpu dai node compatible instead of looking up the
>> + * lpass-cpu component, which can be unregistered at any time, to keep
>> + * the result stable for the card lifetime.
>> + */
>> +static const struct of_device_id qcom_snd_lpass_cpu_of_match[] __maybe_unused = {
>> +	{ .compatible = "qcom,lpass-cpu" },
>> +	{ .compatible = "qcom,apq8016-lpass-cpu" },
>> +	{ .compatible = "qcom,sc7180-lpass-cpu" },
>> +	{ .compatible = "qcom,sc7280-lpass-cpu" },
>> +	{ .compatible = "qcom,sm8650-lpass-cpu" },
>> +	{}
>> +};
> 
> [Severity: Low]
> Should qcom_snd_lpass_cpu_of_match[] also include "qcom,lpass-cpu-apq8016"?
> 
> lpass-apq8016.c still binds on that deprecated compatible in
> apq8016_lpass_cpu_device_id[] and probes through
> asoc_qcom_lpass_cpu_platform_probe().  Omitting it makes
> qcom_snd_is_lpass_cpu_dai_link() return false on legacy APQ8016 DTBs,
> disagreeing with qcom_snd_is_lpass_cpu_link().

It's deprecated and has it's own audio card that doesn't use soundwire,
so let's leave it alone.

> 
> [ ... ]
> 
>> diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
>> index 2fdde4d2da37f..5287c0d57c2d8 100644
>> --- a/sound/soc/qcom/sc8280xp.c
>> +++ b/sound/soc/qcom/sc8280xp.c
>> @@ -676,6 +676,18 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
>>   	int i;
>>   
>>   	for_each_card_prelinks(card, i, link) {
>> +		/*
>> +		 * lpass-cpu links are plain CPU <-> codec links like the
>> +		 * Shikra QAIF ones, but their cpu dai ids overlap with the
>> +		 * DSP ones.
>> +		 */
>> +		if (qcom_snd_is_lpass_cpu_dai_link(link)) {
>> +			link->init = sc8280xp_lpass_snd_init;
>> +			link->exit = sc8280xp_lpass_snd_exit;
>> +			link->ops = &sc8280xp_lpass_ops;
>> +			continue;
>> +		}
> 
> [Severity: Low]
> Is a second exported helper with a hardcoded compatible table needed here,
> when commit "ASoC: qcom: identify lpass-cpu links by their cpu dai
> component" already introduced qcom_snd_is_lpass_cpu_link()?

qcom_snd_is_lpass_cpu_link doesn't check the compatible but a driver name

> 
> Maintaining a separate compatible list in common.c means any omitted or
> future lpass-cpu compatible silently falls through to the DSP callbacks
> with overlapping DAI IDs.  In sc8280xp.c, sc8280xp_lpass_ops and
> sc8280xp_be_ops only differ in .hw_params, and ASoC only invokes
> be_hw_params_fixup for DPCM backends (link->no_pcm == 1).
> 
> Could sc8280xp_snd_init(), sc8280xp_snd_exit(), and
> sc8280xp_snd_hw_params() dispatch via qcom_snd_is_lpass_cpu_link(rtd)
> instead, avoiding the compatible table and the new exported symbol?
> 

No at the probe time the driver name may not be available, as reported on v1
