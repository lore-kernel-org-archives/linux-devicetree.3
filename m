Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590720;
	b=kUq7CPU5SEuePftphOMB3m//1u2ZO+K6TlXgXDPwfaxju8LhBX5R9kg6O+zXnkGumips
	 nEc13ec/Sjy9k49KAO6k2OzA7JeCC2Z5r00zeFHAHEyToEyY0HjReBKarzHfwr4mi25Dt
	 1WxgMa7MU2nCyYhGYQtXhDUvObXpeZvkcrYCTEb5V2ttbmasJSG4LZb1O3JN3wXm32veh
	 xxDlNoVz/QtiIj6jkWWiZYb5PTIxIZKK5LoI5fZmCMLpgIle+oONbfsZc2U8V71Hx+BZb
	 zu5V3E9yPRitQL571W/t7/IHfe4e72O6KL8h+83JaDEVYxRqLCirMEOALNJrFIlu6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=c/Abb+bS/FdP+sROjk3YvlcMtNGQORls+Qosf/bPBvA=;
	b=iv0odSwCtZsWEuHmtbx6SxLYP4Wu4j+OSrdM6Iv5Hq/V76wfe4+E2BT+SwyowDBcWB9K
	 +InVNlVAAtpD8jTh3cymTdwTKej8A3tpPRS707vPley+dlVGxacRNBmuIns4B8hRhNp+8
	 +Sw83HIK/4LCqyuhGlmtixZ6ytC2BZTPzUwNXa5MnSnXTBH6MzJmJ+ZVHtd+2aF3RyTVu
	 NY8FpW/ElwZLlzQDMvKwXtbbmJmAd8dmsjFXxJ1TZfh07lX0UbaAw4mKOwdXLcKzp2DYU
	 86VtbptCHALdA8gnWkuIuRU6V1DKBavv0owDS0ORB7KUMPqY59yniz3Ptwdr3I6v2jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EJcKqI8W;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2357B606A334
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2357B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EJcKqI8W
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so17581765e9.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797590718; x=1798195518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/Abb+bS/FdP+sROjk3YvlcMtNGQORls+Qosf/bPBvA=;
        b=EJcKqI8WtD04AKVMyt7MwgMWB59A8+iZqOHu0+MkOEmKCV6NDKgLthvLW+dYAYWvzO
         1WUw9wtGmLiVgLIgkE4DfmoIQqBDeG6xviqJoa8hJZLUe2joA9w9ORNlpPjV3KgPJreD
         iOa/D4ZuD4Jz4EIlsSNjgIcY9hhiXcq3AZPZqSSR60bUw1aABGDs8xN6PBG15pAnZVnX
         XJQm1Dee2aztIGlgURnOgEduqPhOZs2TCIKz2tiNM50jAjXK2pwsw2+fdAQ1q87MiaSL
         8OCA1pysDJKuoLNNwOC9U07H73ZCBFnpUkBZLjXyWc7VLJLeGVJ2lpbedGDcSxsOxiBo
         rV5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590718; x=1798195518;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c/Abb+bS/FdP+sROjk3YvlcMtNGQORls+Qosf/bPBvA=;
        b=ypHIp3vzf9ozvXR63VH0hmban9j69ZyePFmznlBFhu/2e4Cg+S4ICfKWNU/m6Tty0H
         KDZOOPYrtqKTuOxuaMjQjt1/Qh7e55jHwQlHuYDFr5njQYt79iPBBGFJm1VpvlCxy0OP
         pqHClSFlCmffkZHdowAtn+z/obMriGGZzXWzx1/iEiQ5pREkR5z8GMHbgrxhYuIGdac9
         p8IyiHzn2Ez2E7yHQrEEkZ7L4a7vB5ZsO9um7pOtRtYcyQvL33Y5NEUO7/gExpR806ns
         zkWQvlDz97AVzxo6IfARl3y0SytwLaaJK8r8ivthcXX54i7jGN4j544YC4P0AFED2iP9
         PRdg==
X-Gm-Message-State: AB4q+uFYlp6dYoGOxvYdm7nKY2CT4vQ8Qe0d/HEvlhSSW1TTV2nf4Yyh
	LgNf435PS91XsJ42ECB8r3eDIW1habZZ2I7REsU7wuef2urp10Xu5nhErLEE0wSuNvc=
X-Gm-Gg: AZFdTZcp8En36sTD8ULJSkoip/oT7Skqx5ICiYkd7en1YYxLKiPPQcQ8ka2nLn70Ux3
	Ge7OXWaCMATb28eYvJrYmCBMl2k7oXvF6o69YuXxuqGw3/pG0mPixWd8ll+GvTprDBGlFatFrCQ
	UJtk1+BdG2Y4C7V/BUxluAij5HaVm+G14ApkfwgwN9VM/VUSuImGwtDe6JHqWXUJGDyGoA7UaIu
	aoa/NlW9uwixd/QfHHZxlTI3R5aJ6hVAfcwXbgQS+W2y1S47BAWmK0YMV+Phv4wbeETWeXtZib9
	W5RWvFQ3uMs0Jvq6thwjmTCZRJ/jJwZ29/GrHwjp+4ltkqlPfV8NVa+x42GGmeSPHJ7uvn9fkUA
	Tfsc+AvSo3n2Gz+epdg+G+GVokP5Y0oHaUKisyprvXR+1cUFqjtMO6Qrlt8r4LKsw5ESiS1UXTB
	SNbJnn2fotNuBm/qzIbcip99iNu8wMfd3HZtqYAsmNkyzpoYWIncx/cIrCN29iWCqMyEQS8+DQI
	LEgFCTd/4Ikkv6moYQbuSMU4Wkj8Z4OhNQ2YD36gQKVjNrCUmr4XijAB4Tj+6AeUcHu+++If3Ew
	lGsbAUjIoiQvAIIsIhIif4F2B0wWIS/6noMONqUf7ZzUkmm0wllk0gaD410clr22wo91er+MAAt
	vTTBuGWMnKnQOpq1lsFs88A7f6tvNqA==
X-Received: by 2002:a05:600c:19c6:b0:4a2:1612:637a with SMTP id 5b1f17b1804b1-4bd9e0bf089mr77785375e9.16.1797590718286;
        Fri, 18 Dec 2026 02:45:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:a95b:9013:66ee:65dd? ([2a01:e0a:106d:1080:a95b:9013:66ee:65dd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm14561345f8f.47.2026.12.18.02.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:45:17 -0800 (PST)
Message-ID: <7d40e49f-f3df-47e9-b699-58ff159d9c91@linaro.org>
Date: Fri, 18 Dec 2026 11:45:17 +0100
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
Subject: Re: [PATCH 4/5] arm64: dts: qcom: sm8650-valve-deckard: enable audio
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
 <20261218-topic-sm8650-deckard-audio-v1-4-4ea2d74eea09@linaro.org>
 <sashiko-outbox-277345@kernel.org>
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
In-Reply-To: <sashiko-outbox-277345@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 11:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] arm64: dts: qcom: missing SM8650 LPASS clock headers and clk
>    drivers
> - [High] ASoC: qcom: dead branch in sc8280xp_add_be_ops() breaks Deckard
>    audio links
> - [Low] arm64: dts: qcom: lpass_cpu iommus exceeds qcom,lpass-cpu.yaml
>    maxItems
> - [Low] arm64: dts: qcom: commit message claims nonexistent
>    sm8650-lpass-cpu.dtsi
> --
> 
> commit 017e3cd6bf4b453e8b44aa2193273f93dba554cd
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: sm8650-valve-deckard: enable audio
> 
> This commit adds the SM8650 sound card node with speaker and VA DMIC links
> and enables the LPASS audio and clock controller nodes on Valve Deckard.
> 
>> Include sm8650-lpass-cpu.dtsi and add the SM8650 sound card with the
>> speakers amplifiers on Senary MI2S and the DMICs on the VA macro.
> 
> [Severity: Low]
> Does the commit message need updating?  No sm8650-lpass-cpu.dtsi exists in
> the tree, and this patch includes dt-bindings/sound/qcom,lpass.h and enables
> the LPASS nodes from sm8650.dtsi instead.

Good catch

> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
>> index af434a9d0c645..d6cc2c73ca25a 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> 
> [ ... ]
> 
>> @@ -221,6 +222,38 @@ framebuffer_mem: framebuffer-region@af400000 {
>>   		};
>>   	};
>>   
>> +	sound: sound {
>> +		compatible = "qcom,sm8650-sndcard", "qcom,sm8450-sndcard";
>> +		model = "VALVE-DECKARD";
>> +
>> +		audio-routing = "VA DMIC0", "vdd-micb",
>> +				"VA DMIC1", "vdd-micb";
>> +
>> +		speaker-dai-link {
>> +			link-name = "SPKR Playback";
>> +
>> +			cpu {
>> +				sound-dai = <&lpass_cpu MI2S_SENARY>;
>> +			};
>> +
>> +			codec {
>> +				sound-dai = <&left_spkr_i2s>, <&right_spkr_i2s>;
>> +			};
>> +		};
>> +
>> +		va-dai-link {
>> +			link-name = "VA Capture";
>> +
>> +			cpu {
>> +				sound-dai = <&lpass_cpu LPASS_CDC_DMA_VA_TX0>;
>> +			};
>> +
>> +			codec {
>> +				sound-dai = <&lpass_vamacro 0>;
>> +			};
>> +		};
>> +	};
> 
> [Severity: High]
> Can speaker-dai-link and va-dai-link ever reach sc8280xp_lpass_ops on
> qcom,sm8650-sndcard?
> 
> Both links have a codec subnode and no platform subnode, so
> qcom_snd_setup_dai_link() leaves link->no_pcm == 0 and link->dynamic == 0.
> In sound/soc/qcom/sc8280xp.c, the first branch catches !link->dynamic and
> makes the LPASS DSP-bypass branch unreachable:
> 
> sound/soc/qcom/sc8280xp.c:sc8280xp_add_be_ops() {
> 	...
> 		if (link->no_pcm == 1 || !link->dynamic) {
> 			link->init = sc8280xp_snd_init;
> 			link->exit = sc8280xp_snd_exit;
> 			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
> 			link->ops = &sc8280xp_be_ops;
> 		} else if (!link->dynamic) {
> 			/* DSP Bypass link, neither a DPCM frontend nor a backend */
> 			link->init = sc8280xp_lpass_snd_init;
> 			link->ops = &sc8280xp_lpass_ops;
> 		}
> 	...
> }
> 
> As a result, both links bind sc8280xp_be_ops and run
> sc8280xp_snd_hw_params().  Because MI2S_SENARY (34) and
> LPASS_CDC_DMA_VA_TX0 (25) collide with Q6DSP TDM port IDs,
> sc8280xp_snd_hw_params() dispatches to sc8280xp_tdm_hw_params(), which
> returns 0 early when no TDM slots are present in DT.  Neither
> snd_soc_dai_set_fmt() on the max98390 speaker codecs nor
> snd_soc_dai_set_sysclk() on lpass_cpu is ever called, breaking playback and
> capture.
> 

The fixes for that are in the cover letter

> [ ... ]
> 
>> @@ -988,6 +1021,54 @@ eeprom@50 {
>>   	};
>>   };
>>   
>> +&lpass_aon {
>> +	status = "okay";
>> +};
>> +
>> +&lpass_audiocc {
>> +	status = "okay";
>> +};
>> +
>> +&lpass_core {
>> +	status = "okay";
>> +};
> 
> [Severity: High]
> Does enabling these LPASS clock controllers break DTB compilation and fail
> to probe at runtime?
> 
> Commit "arm64: dts: qcom: sm8650: add the LPASS audio & clock controllers
> nodes" added includes of dt-bindings/clock/qcom,lpasscorecc-sm8650.h and
> dt-bindings/clock/qcom,lpassaudiocc-sm8650.h to sm8650.dtsi, but neither
> header exists in include/dt-bindings/clock/.  In addition, none of
> qcom,sm8650-lpassaoncc, qcom,sm8650-lpassaudiocc, qcom,sm8650-lpasscorecc,
> or qcom,sm8650-lpasshm have drivers in drivers/clk/qcom/, so lpass_tlmm,
> lpass_vamacro, and lpass_cpu will defer probe indefinitely at boot.

Dependency listed in the cover letter

> 
>> +&lpass_cpu {
>> +	status = "okay";
> 
> [Severity: Low]
> Does enabling lpass_cpu fail dtbs_check against
> Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml?
> 
> Commit "arm64: dts: qcom: sm8650: add the LPASS audio & clock controllers
> nodes" defines four iommus entries on lpass_cpu in sm8650.dtsi, while the
> binding enforces maxItems: 3 without an override for qcom,sm8650-lpass-cpu.
> 

Dependency listed in the cover letter
