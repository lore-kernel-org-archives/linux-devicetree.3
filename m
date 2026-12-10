Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919323;
	b=XsvAAhFopKqXO6A2sFBr5vJdp1Kk11hoJ4eVHqDaNOILFUFAzbo3D09nGm3emok8yIZo
	 90JuMdyhwKHlBRvY21mf6JgDj1fy+Mk91MAM47UFKd2IPeD5j8IF9jJY3PUt/bVJgGEgV
	 4RSfqBqLqhSj83A6sXHbV23vr584YaOuq5x44Vo1CTPwni0GCcZl16j+jgU7fh43HPHO+
	 OhIK/IaH5nQavJchBOakhO7TEs6E/51KvpZQa8UVAJuBLHQ0i39Zcv6enMJYVGR2WMjEc
	 GC1le5nkADGfWsYVf/F5zoj8J2yk8ftsDpxUXzjrjy3ppXdfgN27LzLHU/SiDHEhc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bVAi7LUKOd0+q+Zah3f2A6QVMrulfhQ5lbvutW9L+pg=;
	b=EjNfUhhUjTUZAy6UNxRfBoZFD8/PO9e5ZgJ+avffiP2P83da9zL5yJoZVAY5QzPlT8Rd
	 Ng23445pA31Y9oSq+if/ZxtvJa3pEPud8YoO8EeTCeADYq1q/0amDpp2atfxaFeiL4gi2
	 zs6IqQxfsk3iyR1Ipy+OKEuOBm7zWc8aP7n/lRc4z4tGuQ7/ZZMExAujYDohw2EOp9eZw
	 6dbJg14TA47UDpIrt1xlZy9IpJiDudpaSmgEs3xfKISYMFnqDXYG6b5BiQ8a+rbqcazy4
	 s18Srm3FpOdJkge6XDwWSg8XPSQXOOFLjsl2Yadxsn4HHnpG++2WTEUTYuk8Gyu9mMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvVjwmtk;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FA9606A32F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FA9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvVjwmtk
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14806645e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919321; x=1797524121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVAi7LUKOd0+q+Zah3f2A6QVMrulfhQ5lbvutW9L+pg=;
        b=rvVjwmtkL56GovMIoHgYXf7B6QtXXPLayiEAOqi+Sv3Jr6Wu8hFrnS1z1c1LUsuxiA
         kvv3XNEnD3xc/GyfXORBGMil5MLAEgmu8E6rHZ8UfFhIyJaJ3EBf5LE1sKynh6jVWWfA
         2cwvKUE6YHf8hkt6Kywt7tkI3s2SR+uUAylHl63pVBUyDvPyyovGtARHTkdgtDwC16mg
         hhTJN4EvUKiUiNBvqQjvlykJTTENotKQK8HzB+fO0k4CFcF/gwYaipRgbyMQafN/oDiY
         rd0HKe62yNOzy5Qu1jSRh4s2WEgIlF/6kl2s2J13yUy91ehWqi828QAsCfEQk8OvJIs+
         t0tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919321; x=1797524121;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVAi7LUKOd0+q+Zah3f2A6QVMrulfhQ5lbvutW9L+pg=;
        b=j32KRB5VGZOvNZ+5AcgyyW5ImJ4+DzsZCwuBrCR2tvH9G/BSg91W9JZ8Bm+NwcNeCY
         feitSNSGDyoTEMjf5T4KyAhiH/kdFCEJBHOtBHo0I2F1AohTfvSjc1CSU5WvySUuoBMh
         VIRaIol9fgmr0pJVZ5Ay7G9QNh3K12K9cMfdRivSEd4hT3qey4cqCSG34J1XZ3NY+WkR
         U/3pKqaB4bDs1v7lqAUAqKAIqUPuVj0sI9vSf+sKp+Z5FNZa3uZvTgaoH4V34+WWwymP
         lScJUITxUnowCCmS6RlmJhe27cvOBmdg+UzHxbEF5rAyvvkquEOYu4oDUTZaDJInsrGq
         YuYg==
X-Forwarded-Encrypted: i=1; AL+hErEr7jmsUU4LJ2oNFAwSPcR3FRuPkQ0VkTkJ3Qx9gIzButugOygjdFvA7/UR9gNSRcp1H+wnEGfozUku@vger.kernel.org
X-Gm-Message-State: APuU4Z/nAXG6ki1WaA3+HWuCgZYfVrsgQfnx/pq7e8SMlnpMp5fKeG19
	sJPF4e503Yrcj05ut0vixW0t9Lpdg5c/j/Pr4HN16JyO9tNegWEAKC/lEeIbGTy9b9w=
X-Gm-Gg: AZFdTZdSL/6W/D34Nl8MUxNSO8UwE662pBtqemvic9vn3agX5ajne5F5vWSH/b4mmDf
	LbD4rB8syLMI43Hg4+8BO4kc+PRqoz+suup6gUVn6o4GXJp8RqGZPk6c4/5RGxHlTBvHHrvKjJ6
	fSxoKTbT3m7LA6f/HMg6kBvOZNO6hQCeOXG0wlEA6P57ozhdGHAZ/m6zsp40YRGphdvpUr/2lkm
	2u30k1e1M2QI6ZiF125E0kATwpxazDLsqRjY/KsCHkTz9ykAKk8PL47oauQHw/aDxVK+fONr6Vu
	X6uFLOJ3qzT+7ouU6Ulr+UZU9Ry3CUcX0POgR47kR1I+LK7uf89wOotH25It/xmCQAe9HBTtAGs
	VP9o+w8T/y5TTZUAmW/jMYzQwxSF9z85MN1Bxt9A2OLgZcpXfxxvCVvIRaELHTS6iK1ypu0aEQ7
	a8JLIH5+qtXfmT9Be1Ri9Ai7X/VW3k2DgYvVuYokSQa8nYdg4Qruj2DfVhe4z924MG4memb6bfc
	dVTjeRd9wRSaT7gDuxHLi0FddYGi0bGJSY930chd91H0wd3V/aGtwxEelelfGJEe0bUzRhITiaf
	EuP3+Lga0i7BSoTzaiW5FVpFN79dt8Vq3TLulwRt8ZpwArU2fzvrZsWWwhXTcIovAGT9abij5yE
	7kQlYh9+h4A==
X-Received: by 2002:a05:600c:83c7:b0:4bc:1ec2:10a3 with SMTP id 5b1f17b1804b1-4bc1ec21176mr34753085e9.14.1796919320568;
        Thu, 10 Dec 2026 08:15:20 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268? ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a905444sm41058595e9.0.2026.12.10.08.15.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:15:20 -0800 (PST)
Message-ID: <90f3977a-e7c5-47d4-ae2b-83dd3f169f58@linaro.org>
Date: Thu, 10 Dec 2026 17:15:19 +0100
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
Subject: Re: [PATCH 02/14] ASoC: qcom: sc8280xp: cleanup the WCD headset jack
 on exit
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
 <20261210-topic-sm8650-lpass-cpu-fixes-v1-2-b90ed214e5f3@linaro.org>
 <sashiko-outbox-261385@kernel.org>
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
In-Reply-To: <sashiko-outbox-261385@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 16:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ASoC: qcom: qcom_snd_wcd_jack_cleanup() calls undefined helper
> --
> 
> commit 28278701ae8d0e5e74a20ff8237e6ae2d4766a5f
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit
> 
> This commit adds qcom_snd_wcd_jack_cleanup() to detach the WCD headset
> jack and reset jack_setup, and calls it from sc8280xp_snd_exit() for
> links using WCD jack setup.
> 
>> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
>> index 9116297429ec3..5a4c4dd1cb1cc 100644
>> --- a/sound/soc/qcom/common.c
>> +++ b/sound/soc/qcom/common.c
>> @@ -521,6 +521,15 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
>>   }
>>   EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_setup);
>>
>> +void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup)
>> +{
>> +	if (qcom_snd_is_wcd_jack_link(rtd))
>> +		qcom_snd_headset_jack_cleanup(rtd);
>> +
>> +	*jack_setup = false;
>> +}
>> +EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_cleanup);
> 
> [Severity: High]
> Is qcom_snd_is_wcd_jack_link() defined anywhere?
> 
> It is neither declared nor defined in the tree, which breaks the build
> whenever CONFIG_SND_SOC_QCOM_COMMON is enabled.  The link matching logic
> is still open-coded in qcom_snd_wcd_jack_setup() and can be factored out
> into a shared helper.
> 

Exact, a change is missing in the previous patch.

Will fix

Neil
