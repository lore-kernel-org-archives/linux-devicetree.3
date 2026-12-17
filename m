Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501623;
	b=L25lTLUlNltSeItRhY/bEELMY7A3btDoc0YHSa/utAKH2DqC82kVZGl2dvInKkeBNKUl
	 sE9bJHvP/PMgLVkX1ZqtH4TfRZegh7m8Bffvy+z2zq4nIydlUirxoUaW5MxfOhK1n6DzI
	 C+0lBFqD5PFuU7sZdcNiny/EGDBuZlmIIdughlu6vp1f42hxsS4gzjt+PRF53i2qfcwmT
	 dpHHHa9ps9w28rRZU3HmEt/C19sCWACf+P/bR1z7C8gEZEdDmvQYh9KeRQCqepiic8Zgy
	 2HBXaYSbzK91AaC7EDFqG3+UaWRg5by/LinJQDQEaIVhYpRUPKzPuakpw8Sb5Brmszw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
	b=0afGuUVTvPrgIXP4+NElh7B4l6JmOuEL+ZeTE8ejN5IdajdWlLThm5kxKsEqhMHYVBO2
	 qyZjXnkRqAAFc211nAB70SdgHsBt5MKPiKVRP1FhFPHP5EP2Pb5KZ2X2xHS7v+Z9tuGRi
	 GJjyuetQp1bW7J+d6IN3Cl8jqMCJ0vqoG/WhEycA6oz+LEC8V/o/RTCf0m/lgp0P42B3T
	 wGR46nmy2lU1aZk4GLtevWkdn6L49OHTcV/QAr5wTx0/wFrhY/S0QDhONtNXuC1iZgSw6
	 PCd13lEOOKKG95iaT18ZkeaS8muJiqe2cPmSSu1BmoRenf3VvwPKwZ82d62LWkh75wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GBR3OtNM;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B82606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GBR3OtNM
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso627886f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501621; x=1798106421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
        b=GBR3OtNM+ArampAz0e4Y4YAEYqnChZRHZB2G8BEcB3ilDGoHwOH7O1Rt8woab2AwpO
         VCW2wH3vbJOxqvEC7RfQrJ7z1q8B1MVZInjLa+wM/ak1NupnHlKSVaM7Eu/LhB9kgMIF
         0cDa+i9rIDE/dUCdKqKPzTJ29YbqY3asWnamsvBXPu0LDuBfzoNFnz9NyHmJaiMrhthx
         5q12Lih3Ot9WuvJNYgZcb7pBL3qexjXh0Vf9EIbpGABb7NLuLBahMhYgt4rks8dGhqWA
         zBjFOD5KEL4J5IESEqb44ULJYWq+ws0ZuuSCiITE7nOa4mR3CQFdtBO8A11rEGVi1KMd
         A+LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501621; x=1798106421;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
        b=b7pd5potnCzzWFHFugJuwYQJBtJ88AHptiEFi2QEkpUBNOpfNGtriTSklkrwO8dAid
         R++XMD7EHPEECoEGAPiDxvdXAoXxBnjF7W1b8VXaSIpos8vy38a+q2tnQXQxpRcDJwaj
         ZZaNPAfPytAaoowVzdepY1fC21ZAPShbHPrzGFkDPoU/WHhHQWuTg7aDAE8KFR8OCChJ
         6xMUE34RYiHDUar5eUf5Ryner/wKVGHDNpTkZdWyvQQbHbOXqfyBsku89PqcYh88xTYd
         oDTllViVBuBm8Fgy1a5OE/BV1n653Mn+I1RXYW12J4vFDIY8hQUytGZTUfetsTLgJiZb
         /L2g==
X-Forwarded-Encrypted: i=1; AL+hErFSqBFl3yzwlozZvTVNi2rehGvNuuKmwQla4xZccWsasu/8g5JlRNLPgiXZx43wJ2vz0f6cBFzpcL1i@vger.kernel.org
X-Gm-Message-State: AB4q+uHwAWAPiMIK54DGVYPXpcRv5NZ4ai8FnEHOLTspKLjx2HmN+s9s
	R6TvFjzfBr7qxEDDeW8QhZT0Xl5Tada7+DYaYuzC6Izt7gvzTEM5yjxCvq61ZWGhDXI=
X-Gm-Gg: AZFdTZfYNOkRVAJSiL1fes040g3EZWrTv/sd3SoJE8AO3TL+TLiSqeLGS7+7So3wpEV
	0hV+BYt8pUt6bq+tArhgCkL0x2QN7CeGFALzcmu3uGel5S0mE203wDprgm0W/UeGqI/wtF9gZ5d
	/qGdSoCxGlJALggsO1jYIm96ivtclBaA16BN1qEy76xtkUJqo7lOqqTCnqY0vsFFgiSAQgXBzrK
	iXSzvJ4Mvry9PyLkIv4eQuAOgiPlzbZ+z0jxeJZjAaoKwZMcEpHDeWb08Za3RMamH5dfw80mZF8
	WHPU07hAXZpZwR8y3uWJQtI49nNmKo86+Xm7TqRY4wUtc6c2ehqsqU2faD8TTNUf9nDlFZm0ux4
	Y7wZQaOwTWfICR3n76gYwl6wYnocMJP8KE5bkOmPwJwUh7D+VF/AxXJgDm+8l91dmI/XUwzKRWs
	tY/kn3D2zUSm2Hb933HQ7ZdLw+l+Fv2/ygUzcSOkCaP6BUkVE+JxcfDNq6oHdEhfbuZuEy9dRAw
	0I+AIcKM88PSqM7J/eFotvNHeTawnqvngz2kZGBQNGdII34t0RUuMylAR2M7/vmuZtdtbYbJb8M
	5Qz7NUg4/pEzRRgkCxes0+/BdWguQRbL8CLABV+uq1Q1L/akDi1pq2kiPqgpZHn3jKtcl1N5lHV
	4yHH2VscizLZJqD4=
X-Received: by 2002:a05:6000:29d5:b0:4eb:4194:3f4d with SMTP id ffacd0b85a97d-4ec1dc6d2a3mr1610730f8f.15.1797501620325;
        Thu, 17 Dec 2026 02:00:20 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm12214624f8f.53.2026.12.17.02.00.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:00:19 -0800 (PST)
Message-ID: <80b36cd1-3388-47f8-af20-bb7db594b675@linaro.org>
Date: Thu, 17 Dec 2026 11:00:17 +0100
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
Subject: Re: [PATCH v5 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
 <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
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
In-Reply-To: <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/15/26 13:01, Abel Vesa wrote:
> On 26-12-14 18:44:58, Neil Armstrong wrote:
>> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
>> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
>>
>> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
>> controllers, the HM, audio and AON controllers. With the audio
>> and AON keeping their iface clock enabled while in use.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> 
> I'm a bit worried about what Sashiko is saying about the CCF
> prepare_lock related ABBA deadlock.

Thanks for the review, I've been analyzing this issues which is
not specific to this driver but all driver using the same pm scheme
and it's not an easy one... I'll try to work on a fix.

> 
> The patch itself looks good to me otherwise, so:
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

