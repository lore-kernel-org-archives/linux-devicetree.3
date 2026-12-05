Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463422;
	b=G5wceHGY3y9sRYu/dD1ZQ2Zjeeb82cIm5zlvM1huifg6zEtcKmWsIl6x+ZzNMJFVhRwM
	 SBPAoePNmOHm2HmPBwA2DrFRc5IOMrIrf4A4gCtdygmIOt64bYV6ZLqsudww4oUyj9Ly+
	 L40kBLMHDSm3HZJvglHPx+Xkul41qBJ4ux304Xv6BMTN5Qnnx07zZaxfaPs7AxuMwSPzw
	 akl1Gx+xgyqeVb5gNvmiL51OH3KUXEWMqQfM6K7f5aWLWyCYmV0j13v2CoXm5URNpMFkO
	 IYkeECgxxYfESEHyoVgwI14zG3YkWQjzrQj1SrHB+t0mT4qMlsUGh8EwzMv5eAHAAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+dlCkAq7duKnn+oUE+PgLMuwrFGnFhQXEpIKGoQzibw=;
	b=tytvVagUfJe5aYmT0J8XyO4FtBNF/2NzQB22carteOfVRzrdzD1oEBRrqkrnIBj4ORJd
	 SuGrd7ncHArirXRDY6dPp9DYtgXLPlhlAnBQ5iCKxBdOQCKVCF9H+sxTvYfA53zXUiQeZ
	 sg8OHkOVu9sdKOQcXynrQpDcRjtPHjb25vc5PZItq4uUX5yqv5GHROrweuaHt5L/z3TkO
	 qmJOk4Cg8MjEmS0hWTcCaOYtgjtbnKwPtvk8NZgnHSRjGoJeIO/TxD5eiWR3nwyGgPPq1
	 t9B844/85WLS1cNmCFaPAq8Ac53YNaOcWIiHNxuSQbSAgDxKEjR7D2IWsmxLZBgsu/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sJPhkxi3;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF7B606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 09:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF7B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sJPhkxi3
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so1390737f8f.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 01:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796463420; x=1797068220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dlCkAq7duKnn+oUE+PgLMuwrFGnFhQXEpIKGoQzibw=;
        b=sJPhkxi3o8xYGJnvd+janfDIFAtL42MgTwxOzGy9LrZJtbUY0G8v3LZiZei5YkKW2f
         /c7rvQgI6rGWYVGQTAGHN5cflleHY5EGDoEGN74KW80GaKBH+sUR9MKseyqSbkJTiv3a
         nis0JlvNSBinUhk94dU3zGEy4BFd2hyI4RmjAFDJ/5oUHrzCfCYZU5uNejlDMBnHUGPA
         8AgFiUc3bZ0f1TqeXnOr6GsabouVLpbKYehGk/V4EAWKTxs9lgfL6u6h5BS8QIi3qmL8
         ULJEHN4+qtyUcf3nNlWpxxWrfpJO8ZPJvwVMe16D7QoQ6CkqGXJ2cqo7IRqXhmRakJBg
         1nmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463420; x=1797068220;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dlCkAq7duKnn+oUE+PgLMuwrFGnFhQXEpIKGoQzibw=;
        b=qGFL4xEvMKSzTtPFx72dnqbIQcfLEF/H0eKhX/yAUG4bgzl3nJrdf8xL+npViGJ7Oa
         j/0FSdNvkUfQDCUDf+3gxIKQVuhlw0WNpumm+J5pkn2psJYHIPFVAA8x68Dly492JxwW
         sCPnCnkH3QC6qmUuYQnE1YQ+qcAADO+xMNTM7oWgkpe5s+O+2zyQeL8P8OEfCepAUsBK
         HS50kHIKadnbTxiVoWpIUCZuz31yjlkQYJLTAuk6arJ2+b+CkMnsBKUITfRn8d1CT1lD
         4qwSwa5rnLkW8Sdu3Xh31uubA5BFm5yJCmxpAo1EBoJLrxX899a5jfbyzSXa7O9El7Mg
         GZQg==
X-Forwarded-Encrypted: i=1; AL+hErHIdpctsWtpDEQjatWVLDCvHGcLbfwOg/juXm2Mhhn68TOhkxgsLCj4xkdGrkxE+l23Cj7bM2jW7Vpp@vger.kernel.org
X-Gm-Message-State: APuU4Z+d6zgam8LaDQ4qegOsKolFlpjKFhTzwuZQEBrnnSJsBNC7/zpH
	Aq+ewQBQs2A+gyqDIc3Vou+Cm9w8M0iEucXBBfXdMC7pYBJ6cVg7URBXw5ViF7G+BjY=
X-Gm-Gg: AZFdTZf+T2NZ5wZQcseD9UZdew2Pf5YGRDzT+dV1H05Q1FySIonyopt1KkAsG9CC5Da
	HFU3WaphMtqLijzTs3VTpmhFRKpW5rOzb8YD2hQN+rT3B+8rZSycjbulK8RF1lAZkmu2mJxuNo2
	abbwN16S1L34UEvMZvu0He83Q6tGFPZNkHiq7Kq0JVV0nRLlUU7oOdMApH76V3gdTCE60/GqXiv
	PaOmjYsXQhND4/bVNhP8ffpnJXaG1y+TJkGRdop4ZeUWpzEqneXLffdUc9rbP+rK0qN/7EOtgBS
	4H6gvqHwrwpnqAy0LFLADo8kUsa6d/KLo/9/9aWn07otynocb4heAE5rN7aTgNTUWp/xxstcRGN
	GSH7tztZZAniBBuExjPL4Vv+r26VcoIF4axuE78ampEb7+xUqJhtpVE9NtFjl/E/MRsmMh1tzmo
	2xQNocONjN1HWQfUElWz2IIFTdagBmfGQwuep6ZCO33/LzTN0H5jJeTF6G00sI2QdEQBOVuAzHL
	/iU1s2BVeqrDu/T7d1B9e84nmWezQMMloDnhO2Y9e0TZb8wCycnxfgSuxZGtbAzfouLADKF+FHZ
	VqLWIQM4ltGLfd2zsKiyDUXaKOGy3ZgPr3biEDQh7vnpYwuMV/YQoO8mq119xowhgnMiQLfwl/5
	+8spUy/wU
X-Received: by 2002:a05:600c:37ce:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bbeb8e95f1mr88119175e9.25.1796463419458;
        Sat, 05 Dec 2026 01:36:59 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:3b8b:1116:906e:ab5a? ([2a01:e0a:106d:1080:3b8b:1116:906e:ab5a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm211368405e9.12.2026.12.05.01.36.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 01:36:59 -0800 (PST)
Message-ID: <23f52f0b-3d5c-4973-ac69-eb86aa460e25@linaro.org>
Date: Sat, 5 Dec 2026 10:36:57 +0100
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
Subject: Re: [PATCH 0/3] arm64: qcom: sm8650-valve-deckard: enable Type-C
 controller
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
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
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 12:54, Neil Armstrong wrote:
> Describe the PM8550B OTG VBUS boost and the Type-C port controller,
> set a regulator as always-on and enable the Type-C controller and
> PHY on the PM8550b for the Valve Deckard headset.
> 
> Depends on:
> - https://lore.kernel.org/all/20261125-topic-sm8x50-pm8550b-tcpm-v1-1-f54040ccbbaa@linaro.org/
> - https://lore.kernel.org/all/20261120-topic-sm8x50-pm8550b-usb-vbus-v1-0-bbda7b708359@linaro.org/

Both dependencies were merged for next.

Neil

> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
> Neil Armstrong (3):
>        arm64: dts: qcom: pm8550b: add USB VBUS regulator and Type-C nodes
>        arm64: dts: qcom: sm8650-valve-deckard: set BOB2 as always-on
>        arm64: dts: qcom: sm8650-valve-deckard: add Type-C connector
> 
>   arch/arm64/boot/dts/qcom/pm8550b.dtsi             | 47 ++++++++++++++++++++
>   arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 52 ++++++++++++++++++++++-
>   2 files changed, 98 insertions(+), 1 deletion(-)
> ---
> base-commit: 392248352ef971b473b50349ca834e5942bc404e
> change-id: 20261125-topic-sm8650-deckard-tcpm-434796951239
> 
> Best regards,
> --
> Neil Armstrong <neil.armstrong@linaro.org>

