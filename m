Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980331;
	b=h2nRnejfDAy/8TruXlXqqsMCl/dyXYH9o1lDu/YgbMNwuqZEbjjlVgKYHmUwDBsz20ZR
	 kBoSiLAWLBNpCUBCStScGQ9MDpCloRarN7O0ZojCujzZv/O7ZZwolzvhbnDKUyVCLKJeP
	 ro73PloASIEJqqCBFIhmom33vF7LdGuXq7475bq6ACucHOJj0TLDnz1le5W4KBOjG7+G/
	 +UvJz+jspSQ6MHY4pb83Nu/nuJd/driqCrPdMQxMY9OlonCjQRn4kp1GagAkCIfWhNpXW
	 AkH/ZhZYdqx3L2mhBJtX3rvbh0PC7Vo28dXlfJx0lf4pAhgtpb4IEucdRD5nr24yqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=s0b5yAjKA8FURbX4CricGZau0Ci1Ym8TWlgisIycH/0=;
	b=as3lcigt7TqLdM0kLM7P5FEI1k7t0yKFvsiRYs6C8JadLjyhP49v78p7ndEywsUa/LWm
	 F6AU6K12DMzDypeFRCysfig1Zs2xGpaQlApllbe0bRbCnKulKpKhJHS8hf1AxBktvMHsc
	 2xhGqlN9LpK3BpDhe2U0ZhTivO/m7QneRaefx+xPAgHfH8NbhFNr9P5xGUr2PScAUzZ+2
	 4aLLAgjW4PUk2+TVKwQJ40iUAFcI4s/Q1jmlKaKHhzCfgTqObh2O/adezI3WzWG2Owamt
	 cT9Zm9ejvuQsA0mdmIthT1wBSh7ZhhZtsW/VOgmYVfd1lZHyBUGhuSg0CkJqDq4SHew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mJ2lPLte;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0ED1606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 22:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0ED1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mJ2lPLte
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so11917015e9.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797980329; x=1798585129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0b5yAjKA8FURbX4CricGZau0Ci1Ym8TWlgisIycH/0=;
        b=mJ2lPLte0z/exjbX7nwZXvTOcAHRjOGshRxvI2Vbnxm5rc2Es29guxS6xxDY4D0NnV
         l8d/5km25lKvFAzLgaXwp8OUXT/LJ2OqJoPLgP6l858ZsyOgy2yjnokmRDDaahvxPvMz
         mAurD4wTPTgXhcGttz6uH3CcnNnHIrdGOipmq9mG68OgqcIXO36PciL1SubTjTWJM1rH
         Pq6RxP7IlBLZi95pxvHQ73AzjG1rxqihw6kQ7ktcav/SuJk/8jmDD+rfxAK2F4yrfOk9
         3qmqH3Klpbqt01ZVI9apQtZdI2CqsS7mrDli7v/wcuJ031yF9qYpOMu/AAkHwCd0q9+N
         rvOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980329; x=1798585129;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0b5yAjKA8FURbX4CricGZau0Ci1Ym8TWlgisIycH/0=;
        b=FWu7/MEu+V+bU2DRElF4CvIKylGunyFNctN89DrteVyuD7ZwtbezjR5Ne9TZAtR9Jh
         y1Qf79iUVddIF/XD52fuLNjSm7o+a04ktXLaG6wDikC/xOIjyVu0dz+QvmcLDK0W9ij2
         q55gsNAYAEfDXO6Ycs5oxYcf/2pITIxSo2kqHdvH/7R4ejLT40QH5FoOxFGoPYS1TShq
         k3u7FfH8OfL3XgzETicmOc1RHOtDsfreFiFAQ4w+GLv8nG7z2hxq/il+5WOqdadF4+03
         HXeuPo3yt4bLt4vrfiIwWsICfpe8Ha+HD2J693krAvNARYPt8dk6L8EOj0fjyNf31yfw
         ZICw==
X-Forwarded-Encrypted: i=1; AL+hErEgSNc0/V2rQneR/ipS8zOMCWr3tBq+cM4dsFal0bzXYxob7NSy1URZiCd74L7gvfZYFAtCJ3yakV8v@vger.kernel.org
X-Gm-Message-State: AB4q+uES6zDvFJiLBFv2WifLtnUIsBkCwJKKKk4eyWX9n1/vBe1DLLjR
	GvmB46iOWshjlJ0PhjkTJud1ocsLzMopzSf1YUsCWfKF1ROUtTW/O7el7jxeu9VApVo=
X-Gm-Gg: AZFdTZfelMV577G0pBBajz+olNaaA0hzBR7yOCywqMLygaaZgjEXh4NYuYIbUYNViow
	7Jc9UEFo0dgpzjEaBhOyIm8bgS7EmiLWHWn/J58nk38rncEuyWaWeFRmmznNUQZOlt+rAq0iHp0
	A6uP/7YWV6IAtZiNQTqRGPSvsWG8wDNLNfAY+sKfDO8LH7DE2ArqkXwrnXcUXgObid0pl4GQrgF
	eyC4tBsEDj77f6ctjUZI8Tkc63mumkAmKhcPMaMFErzgh9I65VSpJJufnC4O/UNWeGQyEZ5hnAm
	p05uZX7po+vF1pxC2xERN4+bSNckrPJ5wg0BKEFfEgSNkCRXtIqLc2ptzAfg5rurQoN0Pji4TCJ
	01uNMjbwba+Pmqj1wgN9ugdBnWUOiz7AYFkTnZA4syIiZMy9RnCRnnJZdsDzK3bLqeTOH4K/5du
	3BeGeObYu7CFU0A/sYfj0V+eZwbvMChWwVeaP8lpJGngJEP3co4ngTmf076FrQUipakXnSuCUHi
	r1JdAybDell6RO4T/bhhw7Rp/hAcCKjXw14FrUREh314IKXb+VNFevHO8Ytkmj2mdK0NXA0npXp
	AipUdJvICJrTfFRIyd6vx0H7nBOFsDiyylQ63fP8H1IZrUWPjx1fPpz40iPlz9ki4N2ogka0UVx
	YIkNtBLVYL30pzh4ElenDEnjQjAJW
X-Received: by 2002:a05:600c:1d20:b0:4bd:c375:cc13 with SMTP id 5b1f17b1804b1-4bdcf8b8af8mr63404565e9.27.1797980329096;
        Tue, 22 Dec 2026 14:58:49 -0800 (PST)
Received: from ?IPV6:2a01:e0e:1002:96a3:604:184d:309d:5b88? ([2a01:e0e:1002:96a3:604:184d:309d:5b88])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm89543295e9.4.2026.12.22.14.58.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 14:58:48 -0800 (PST)
Message-ID: <0ddf3136-afc7-4b13-b021-ebf0b1e0f51e@linaro.org>
Date: Tue, 22 Dec 2026 23:58:46 +0100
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
Subject: Re: [PATCH] ASoC: dt-bindings: qcom,lpass-cpu: allow up to 4 iommu
 entries
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org>
 <20261222-devout-mamba-from-lemuria-0d9da6@quoll>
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
In-Reply-To: <20261222-devout-mamba-from-lemuria-0d9da6@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 11:54, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 11:06:24AM +0100, Neil Armstrong wrote:
>> The SM8650 LPASS HDMI DMA uses a separate IOMMU SID, allow
>> up to 4 entries to allow the HDMI SID to be declared.
>>
>> Fixes: 72a680046576 ("ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS")
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
>> index f431173a0e88..eee805b96f12 100644
>> --- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
>> +++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
>> @@ -57,7 +57,7 @@ properties:
>>   
>>     iommus:
>>       minItems: 2
>> -    maxItems: 3
>> +    maxItems: 4
> 
> You should rather list the items as the order of entries matter.

The items are currently not listed for any socs, and AFAIK the order doesn't matter.

Neil

> 
> 
> Best regards,
> Krzysztof

