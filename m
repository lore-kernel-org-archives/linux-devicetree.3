Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976455;
	b=IesylVuXl1WW/sttjJarcOguMLBkVBfumzMGUrShd1CDYhF+evJTn2kz5+ErBXyK+VQR
	 HlVvyFUGX/roSLzR2h1cvCbv1lq3Pb5OW8HXc9yw+yrPd5Ka4EhlTxG4537+cmZSocX0L
	 6ZJ7+8L00FECjuqirqWdMREfh9O3hZm2TbS0lxnL2YcvNboNYgPqZsdR5kOHEtDuSfiW7
	 a20OULkBo41zW4UK0Z1yE3zN4Conc9iY8CLqOC7rOGMkGap8rKqk1fFgf9oIPSLHXuksP
	 8PJDc5bEkvikt6/M+TeKT+U2eY1woYaqBcyahvQ2GpAH0opFQOXyAR+Vj8iZ65YWtYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
	b=s9GCcl2SDeysR5HysdvF62IEsFc93qpFJ4s4hMzSDiZm9aYRbokIeOa2UlhgIz+11two
	 8lgGstom+ie46MAjTSG7Lp0icnJ/g605+zaKjQxSvQCTIeiFeSa3A33yNz2ZwJMF+K4+8
	 98Ej0QHnjIFVy/gYWY1/wdUnPzZidUzGVK7EMERYpsQ9dMPPZGtv8/5e+zCMqX+pPT9u8
	 mmRJFym8SWw7auoID2xgCtwVGSP7rblgQagdsd0RV47eLWO+udvmxL6xge/sKJoJOAFXz
	 mvcJs9hHh+rFNOMwq44zr9gJ3g0p28rtNc+SsOhhS9z5vzbAR47S3y79rdhAZfAwxsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SHYYTjEQ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27DA606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27DA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SHYYTjEQ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso471061f8f.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796976453; x=1797581253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
        b=SHYYTjEQgpgLRXfVBkx2ivktw3cGCFDFB58cSUy+cmKTU6Y4J2VxHdtlDh8Tztt+2R
         Qi2UbhMwrZYkKO7wspWLltnwxsRG4qGgR1bAI3KUL51Z46n4owrDzBMCdIEi2VLn5e/+
         DsWsLUkG38h0FaSCsaFHpVuHf1xVQ7jRpujO4mtBpN07f7Dr7mDZtDDfpJmyMDzYO43B
         5p23J0J9R7L/bMu2bHtoNQnT8Yyal4cQNHr8VVwJzzeLR1R/FjHC6yknm8Eef9MU20DX
         O7hHuwQ6wZmpc5Ejj2e7EQYlKg8+M/iVx0fbEUIJvM4pSvDWFAnA63DvDfR4EPi8JBgY
         HITA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976453; x=1797581253;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
        b=QH/WpdmqVex7nsQf8QEr4ASuSenV2cvq7lrp25+1brQ2CLvldydNToksiOYy2U7AN8
         FEEZM6idzwl3eJvWIOECQim7PlAQXN59XexeDohZ50c6VuwdzECn5g90jGhYtiZ6lO59
         m+V/1RTAndc3kzbCKJzu+eDXtTj6Y2m6M6L/gMkQQ5OFKPBWsZOD8mU8ZE2/w0HhwNOS
         IsWTahX3sv0EarwDjxt6/ClytQ1p/3EWwb+u5Q8JOuvyyXLEv5CWK6826MgZ5i28+19f
         +cOYq8KdWnElbIF3Xp3HRK3Sgbfb/z5HOZiue5AulqUjWlOb4aBUEi7NsZWTjHiBvOjs
         5o5A==
X-Forwarded-Encrypted: i=1; AL+hErHboGOb/FdSZlDjIE96hcQsiCW39fxtkTDAtEqzaT962JT+g2EWovBpSNk142e6VSPTxycC5bWzLRaS@vger.kernel.org
X-Gm-Message-State: AB4q+uHJsjlE7gRCtUM8w6YNFhnKuebAjKKrviKyZP3Bj0dj2/hL9bQo
	pm1Ht9A4DrjPFOGefINoZNf9mbrL5ayrjEVWPeNnk6UhkV/96LgIyKBPx79QqCk1eh0=
X-Gm-Gg: AZFdTZfiwpKvWRfUBUw4kDf1p+3xx9i6Yh50/KMO5QrYK2157n27vdDXlnykCklsspf
	W5FYM/CExSUeqZQjjRqB4oEKcJMqTSPCtNnsx2MH6iW8A4T+JhtF5m45/KG1eAK5jZM3zVo4kFR
	UkQTPKGMmlNHy5QKcCJ3lFdChKvKSFwoTOAFBBpRYb/uR0zr4+MdZeCPQ5yRPv/FB1pnhcxkBSi
	iy4jJeODIcb0e56w1ulqZ3HINsn/itzE8IKqZbOrTF/W3b7QY3DBLcMaPJyiDhY7/qeTgHtpEQr
	Z2hP7xuATowqtGwyaui2mJvUfgkmVpdvzZ//JnwxHbiFsX+ygFJo1S55VuOKEnkde76LJYyNu+w
	YsQgquXHhOtUm0NhFXw2OCOoFrR0NUZamCoWjQ7EhV/VaEwePQ/bMnnG1RzaIVlWjrhVjKeevRD
	BP83fgvqKBybgVsdEAPh9HwSG+XTN7B9dkkVKMo9DeqfdALxljNY5pDsVkHq6lP7e3TNDcb5oxL
	xtATNX6QxqaFzL2p2Dp8GofNduVRXFKmqL+Z8R7Zdbnuh9rTTfLbFF3sTf2iBTakCiyMCBidll7
	A37c4r2tplDCCSJKS2lquG9nESX8414OHKoHM3L30K2kLPlhNUPpyrVi/hCqZ9mx6bHjEICi8ua
	+1qvlpD66WoB3OKd6Tf9zt4cAibJxjw==
X-Received: by 2002:a05:6000:2992:20b0:48e:b62:d133 with SMTP id ffacd0b85a97d-4e339d66508mr1927450f8f.5.1796976452688;
        Fri, 11 Dec 2026 00:07:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:4f13:b985:acb:4d4c? ([2a01:e0a:106d:1080:4f13:b985:acb:4d4c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm3253081f8f.8.2026.12.11.00.07.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:07:32 -0800 (PST)
Message-ID: <a6c1ac3f-dd4c-45e7-aa33-c0863e185dea@linaro.org>
Date: Fri, 11 Dec 2026 09:07:30 +0100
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
Subject: Re: [PATCH v3 0/4] Describe the Amlogic S7 clock controllers
To: Carlo Caione <ccaione@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 08:54, Carlo Caione wrote:
> The S7 clocks come from the firmware, over SCMI, and from the PLL and
> peripherals clock controllers. Add the SCMI node and the two clock
> controllers to the S7 device tree.
> 
> This series depends on the S7 clock controllers series [1], which adds
> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
> 
> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/
> 
> ---
> Changes in v3:
> - Add a patch pointing the UART B pclk to CLKID_SYS_UART_B, its bus
>    clock gate, instead of the crystal, so that the gate has a user once
>    the peripherals clock controller is described.
> - Link to v2: https://patch.msgid.link/20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com
> 
> Changes in v2:
> - Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
>    clash with the clock controller IDs of the same name (e.g. PWM_G to
>    PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
>    don't change, and neither does the DTB.
> - Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com
> 
> ---
> Carlo Caione (4):
>        arm64: dts: amlogic: s7: add the SCMI firmware node
>        arm64: dts: amlogic: s7: add the PLL clock controller
>        arm64: dts: amlogic: s7: add the peripherals clock controller
>        arm64: dts: amlogic: s7: use the real UART B pclk
> 
>   arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
>   arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 83 ++++++++++++++++++++++-
>   2 files changed, 109 insertions(+), 1 deletion(-)
> ---
> base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
> change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
> prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
> prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
> prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
> prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
> prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
> prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
> prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701
> 
> Best regards,
> --
> Carlo Caione <ccaione@baylibre.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
