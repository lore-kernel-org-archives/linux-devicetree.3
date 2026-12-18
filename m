Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590303;
	b=DmjpZUcFgccP2ztNRAYarF/LwzscfdQ7J9Xynbl7EtrEk549UHqP820G6jutBMmOss4j
	 p0/Xx/51zc94M1/ErzBbL8RuNdfRO06Nj0f8O7J0g7QZAymQU9nAY8a2xM7Eur+L/DK4p
	 B8OPrio+0T6lebtyyqWqC9pxL6gBYEhrUhKHpNdb1nGUNxuFv35wMb5utgYs9HQFduvyL
	 ewA67qiEZNrxiXexGFYzXtUvjOzrET7Tlb6wh60Y+Ryz1KN7rFBHSO4Pb9kRH3UU0BkiS
	 SHVLRmrDcj/H5+hmYJzU2h3oVIWBRk/tfmGpSA1JkA+Yw3xMtVdooxbsoAuT8whiTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XVcJagTI1Ne51sAX1wycikd61t8p5RZxN8n7CBqS2Ns=;
	b=hcdpjvQ/NDEIpB4JiDKYXrmXPzayIqSr9nSrQCwW9k/QROPW3EwgyQgzflodpI3lLE50
	 2UbjIMC+mXAHhQUEpLTOrvQgNp07Jo8IwjTq/cSZmM63mwxd5/so/347teURytH2WOC21
	 xZboJUd7rLPcWWMiRdeEgQMk47YUS/G8zLz4luSTt4mM1HgofLhC9trystUhdyCrL/FHb
	 d6Jj/Of6d8pTdpJHYna/IgIYYy4O9zG+yzMPXWQSNpxY25XmDV60ogKE8jS2cTzH2kAFw
	 lxnWEWMHKvmSnkr3vQ7EbT0o4WH62C1tl/mW6qS9oWqW5oyENU7lxAD8ZQHSYd+GJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eT3wYI2r;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C86606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C86606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eT3wYI2r
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so16050285e9.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797590302; x=1798195102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XVcJagTI1Ne51sAX1wycikd61t8p5RZxN8n7CBqS2Ns=;
        b=eT3wYI2rNwxDmBPuo/dg4Y/cZ7jZQf1eB8DUSFUknslU6QEJMSGrTgqxhXzMCGt0Un
         tFJe8ccpg5YhkvRmFW+uqmysl9+RlUJtuuviem4NgVs+tgM8ejx01plaqSLTOu/rH5NJ
         XTY74643kP2k8x6NvEnexynrS79ISDsXcfhA1l/x2tPtGQYKnvcwQtMpLnjS8q426V29
         1ULovdV7r7u3sYigjzNX61GKHfc72IrYKymw0AfcAvXmUONTffOHOcok+1DdXxWZhiaa
         nHlHUMHvQGM7CqDuNeq/6nsEfFShEGQm9PAmVJadV4YVO0BURQEltLe5zKnjtgoY13tT
         AfTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590302; x=1798195102;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XVcJagTI1Ne51sAX1wycikd61t8p5RZxN8n7CBqS2Ns=;
        b=rhbhPlOtAC1C2C9ALkM5B2c2QCTe/p4jiviX5l6ToGlpQBrCcfHuditwWCYhovc1wD
         QUbpsxz4UlPk02/R4KeUhvxeV1SxkmkDVA2eIYVqL0JNrnaslFQAiwG/kl2+NCP9aIhZ
         Or29i6sGMMRX40VMJKiqD47WCLNqyg3gizYo1EKP1ertiXvIe0cmmlu8s/BQ2rjVEReV
         gQkRktbiSV/mn8mhnU2VrnQm5JEyS7ykSoZmsi1YJh1FqtV3JS3X8hgPk9CimY/ZlMyW
         b7ctJvoEtxpx5Aib7/fnFPLIgWFEezZOgYi61nh72j2sNHY7SfHpjwbz9DkqzfBvufKD
         r9DQ==
X-Gm-Message-State: AB4q+uHCsn4qbP+rSZL7eSYNdxYhWnwK63A9eZuUicCMk6/HDH4D7X4K
	pS3Es0hEyHpOrREKXDISzBRtkyCO/I8aYjbuS5e/SctSjR1GiI7G1xKBiMpxh7PDkkE=
X-Gm-Gg: AZFdTZdL0BgcQ0zrll19zKMW+qmkekBH8c4moCTYrNFLkfSHwXunfSlYw+5qwweAanZ
	LVRTXPIwPNIrkZLsxkraW+ZE0M8Oql43/pv8U2kAzvUhi8akNS1LkM2uKaqDogxL/pZ0+VDlh6V
	VHCT5sm8bqOAu3kQ+23snom7m3XLLsgcENRRpr1TdFtqG/CVnzluAaga6BDCof7fzsRXTVtf4JW
	hhYVD2/agJBELENTybsugOIa5fNKdI72P/QYz0HuwZQEOt8UYl0ec72JuNtMYpMdMDn1UDwHPq3
	tJQ6lIu8cbz4B+MWV07gxoozrmpBKjhaNGFZLTbhO1mIR3wQweOviUuKBrsd9lTj+jG+Lbqdl2g
	iGiIIMEA0xdITFPtC3G+f84vlmL93M4vGNiuSFZC6RXTXRXFoJV+v1IQdy49h4jyZTbfadTJw75
	UhLD8mMtRKIC8+GkqDGgVnWwpU6YIm5ULupsK0+fn/hYr5rkq0Ja1dDxWv5UMkroTwm3uQloKqd
	Z9df55Ja0auSFxTMVmVFmDU9I2iIEHrrZGJiLGldd724xuAKvFRh1fbYiTfrWrxAEDv4FPUG1km
	8hO4o1Zs6tkYd7hCgk6d3jnOKXQcBpkJusSX+nS3kot9MSfJ0hUlmVQNJCPbd0lJGMsJH2Kj3UI
	Na4i65qxc9kqJioM55CnuMTUpcFBWrGdDspiPwHNA87bEp5oDBOk=
X-Received: by 2002:a05:6000:2c05:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4ec2001b1cdmr8902909f8f.39.1797590301575;
        Fri, 18 Dec 2026 02:38:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:a95b:9013:66ee:65dd? ([2a01:e0a:106d:1080:a95b:9013:66ee:65dd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm20500105f8f.4.2026.12.18.02.38.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:38:21 -0800 (PST)
Message-ID: <1adfb9ee-25d7-40dd-8adc-8aa35714e8f8@linaro.org>
Date: Fri, 18 Dec 2026 11:38:20 +0100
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
Subject: Re: [PATCH 3/5] arm64: dts: qcom: sm8650: move Gunyah related nodes
 to sm8650-gunyah.dtsi
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
 <20261218-topic-sm8650-deckard-audio-v1-3-4ea2d74eea09@linaro.org>
 <sashiko-outbox-277334@kernel.org>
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
In-Reply-To: <sashiko-outbox-277334@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 11:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: qcom: sm8650.dtsi uses LPASS macros from missing
>    binding headers
> - [Medium] arm64: dts: qcom: sm8650.dtsi leaves dangling video_mem
>    phandle in iris
> --
> 
> commit 2e6a13b7d0f33f64ff23d24e424f01b8de15e727
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: sm8650: move Gunyah related nodes to sm8650-gunyah.dtsi
> 
> This commit moves the Gunyah-specific reserved memory, remoteproc, SMP2P,
> IPA, GPU zap shader, and q6prm LPASS clock definitions out of sm8650.dtsi
> into sm8650-gunyah.dtsi, and switches the LPASS macros and lpass_tlmm in
> sm8650.dtsi to direct hardware clocks and power domains.
> 
> [ ... ]
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi b/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi
>> new file mode 100644
>> index 0000000000000..d002b745da582
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi
> 
> [ ... ]
> 
>> +&iris {
>> +	memory-region = <&video_mem>;
>> +};
> 
> [Severity: Medium]
> Should memory-region = <&video_mem> also be removed from the iris node in
> sm8650.dtsi?
> 
> With video_mem moved to sm8650-gunyah.dtsi, the leftover reference in
> sm8650.dtsi breaks dtc compilation for any non-Gunyah board that does not
> define a video_mem label (sm8650-valve-deckard.dts only compiles because it
> happens to define one), and makes this &iris override redundant.

Not an issue

> 
> [ ... ]
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> index ad4d2d3cf482d..4f89e77c70af1 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
> 
> [ ... ]
> 
>>   		lpass_wsa2macro: codec@6aa0000 {
>>   			compatible = "qcom,sm8650-lpass-wsa-macro", "qcom,sm8550-lpass-wsa-macro";
>>   			reg = <0 0x06aa0000 0 0x1000>;
>> -			clocks = <&q6prmcc LPASS_CLK_ID_WSA2_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> -				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> -				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +
>> +			clocks = <&lpass_audiocc LPASS_AUDIO_CC_WSA2_MCLK_CLK>,
>> +				 <&lpass_audiocc LPASS_AUDIO_CC_TX_MCLK_WSA2_CLK>,
>>   				 <&lpass_vamacro>;
>>   			clock-names = "mclk",
>>   				      "macro",
>> -				      "dcodec",
>>   				      "fsgen";
>>   
>> +			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>,
>> +					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
>> +			power-domain-names = "macro",
>> +					     "dcodec";
>>   			#clock-cells = <0>;
>>   			clock-output-names = "wsa2-mclk";
>>   			#sound-dai-cells = <1>;
>> +			status = "disabled";
>>   		};
> 
> [Severity: High]
> Are the dt-bindings headers defining these LPASS clock and GDSC IDs missing
> from the tree?
> 
> Neither include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h nor
> include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h exists in the tree
> (included by commit "arm64: dts: qcom: sm8650: add the LPASS audio & clock
> controllers nodes").
> 
> As a result, building any sm8650-*.dtb fails on these LPASS macro and
> lpass_tlmm references until the prerequisite binding header patches are
> merged.
> 

It's a dependency listed in the cover letter

