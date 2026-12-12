Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071987;
	b=Xyz2SGJbLEGs/CzOtdNI5J/22H4gGqKeB3WhcKxoTTS7jfZXPirz5Y16H06p9/88PqB0
	 piRVzdjjngEmMkNIpq1jS8wjUGJ2TbnqxpZ0licL1sVtLAOWsBsRBCHmw6MvewY74ctjw
	 m/1hmE05qxH05GORwcNb7jpLSqkhdxbUVV4y8ZAfNCqpPvFNeimvuayx/K7cqQ0QPX12B
	 gA93PEu4y5IhncQIxTdTHykDYjzovUfY7r/VgY8ZCQ7ANkPz36oXZtvgirnv9J3JMp1Y9
	 vT0+HYK6QVXJZiaMTbIY12o6Kl7rxQoPmbuaPSUTx+5gDCxNy3iqMbsQGvpqd5CAIEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
	b=UkZaudGusLqqzgsNAjNscTRmADYmjHG2PV/CPn95rqxuNqQ0DEPoHlQ7ow8IsjX1NuS8
	 sZmfGhYamgYRaYXNcqb0xEpwC0BNmem6FaBO63iz8Jm4Ep0TLnkRgD5UyDzfZeAm8WAMU
	 tC3unTojgyLJWKdWUmqHP1WnhYiqw8WzzTX47t2GJ5A7GEpwbjSdWfrVDSnZncI2LmBA/
	 PENzHGQFtCXHhhb5luJQLjvTk/nOwWf69sFLPEmKN7JjneaU6zpW2R11pSbrKqI5Sqwoj
	 4LrNQZZI3JRGn37O4ImaC5HC0UVHLPDQhFAqG7e+bQcwHbXV7Mn+vZPWgFF8+s0bdvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q+FUuUAH;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E39606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E39606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q+FUuUAH
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so999458f8f.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071986; x=1797676786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
        b=q+FUuUAHY7+pxYAR+EwjV21uBy/rJBUW4ocRFIWT/CMVnwh+MssAEqNYmMqZ4w+4iC
         Oqy2PElauViaecBd87jPTo03vq36WBg4+E1qxEcG0H3k0cCXYSGNGrmAT1f5xOBt5fmp
         XJYJiwSWqh8erXoh+Bmxt6YudApmuVhsDEIDJ6HXdq2oXpQ4Po2WapUvhBDc3gMg6qkW
         F23GHKrMJeBTscRJ35T74/NsC2K1E2Sco8ggEmp+TtILnHo1Bi3zlP3NFeOI8AJSBzsa
         DW+UvKX7jTM1R6nkC26vCHZF+gKNLZAZ1H3nHZTD8+486YphX/rNMIuFS5Usct7dqcav
         r+jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071986; x=1797676786;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
        b=pt+VZ3PcC8n3sLO6maeJdwXbYomWk6vpUJ7S5pQR+pT3uDYKCeNzCn7rZdLZdKCatl
         mqHPoD9JGFDCSqpKiVrvH0D0S3oxfRI8XrtM+rdqM41oASfBcHVHK2eKw/lSMRIP0KnI
         KMbdwj6lCDyMcxjwFAc/xSe60whlVBUaQ1TSykaMmwkodGiHao1ZHbpQkD8JprChzlt7
         2DfAK9ZytoTYJquJ/1l7dXo0AFFC16ldm8LKKUZ/2r3woea35gIJWO9gaN2xMNpFxB51
         nFq/R9dyuTgIPkbNYrxdHLQT/Hvf/RmXBQaEraeG+osXIwkILMVX/KGtcOs8bWTfHI/c
         OZwg==
X-Forwarded-Encrypted: i=1; AL+hErGyOwFp+fY9MLtD+esqJkZk8ZYmHsUsgm7Gh6s/oIVxlIX8c+i3vJZ0qo5XQkFUkCvu983Sa9Kfad7C@vger.kernel.org
X-Gm-Message-State: AB4q+uFQCrNvrSiIO+8eysyRCqf13gH3rOGU/rqNkJziwj7biaIlcs5e
	kkRBeOpALbK/qE5yhXaK4ekDemZwa9OjRVbrNvfs8jfllDQyiOYjIiRMcmQDnfoo6iudcyf+IJ6
	c5071
X-Gm-Gg: AZFdTZfwRLeGa6uHjKMS7O5FU9UwYubbpitCzMoIAmOrPfRMGvuR8M4tOmkninhAUPK
	mPgCu0cvN+/PxhMcRi//1lE7ihuLVZj50wWOPRAUgeEgnZR+PWMdA99z9r6/q9VLAqgK7IKEUbD
	FZOFRjG2oVvbSOVw0UhgGCtIAq1FGhIbpQoXvqnGM6DN/xSFEIorQz8Q1mgGazbXfJPaTp5z/zm
	vL0gYZM/Z0P6tG/WmhCOwvrwnNVP3e7z2gav78VqWtUfJF+iUNYqyFjkc8DjIVIODwq1s4EDOjB
	+QdOn2Sk4dL4iaLacqOPwye/eMggIA9iIdWH9xiVPC3pwNpo1TvGY029CMlaEWq3iA+sgkfGc0e
	7e+MWMfRq7k/6FO/U8wqyW9B+upmJEUMNEQp1xL930Zlmn5YcF6tinrMDi08Fv/hfdJfwA8XYET
	RBgnq5ieZgrkm4EQuN+Em5uGLVk2Xk9/qAZ93+5fX9954FZoaV1pHPY+J/IhOIrTJCsdq4JnXiT
	5KegjnY8oUp3toxPo9a8YiX3doBT8oZrb9opSFNKrkHAptkjYmU+TGdA0Tq7eHYAhORLCTjiria
	BMFCa3GXRV893HnJPSWM9GeZhSKFTI3XBz2Sfuy6qk4h/sQ4Piqnp/p0UdlbRSeU2d9eUnzlIig
	HIgf9D8Sdz2b76vMaZFmRsxk/2XvRbw==
X-Received: by 2002:a5d:5850:0:b0:48e:88e2:fe6a with SMTP id ffacd0b85a97d-4e4e8475487mr2575074f8f.49.1797071985515;
        Sat, 12 Dec 2026 02:39:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290babcsm11117811f8f.45.2026.12.12.02.39.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:39:45 -0800 (PST)
Message-ID: <9c62343a-de1a-4aaa-84a6-b9b71da1ae09@linaro.org>
Date: Sat, 12 Dec 2026 11:39:44 +0100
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
Subject: Re: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
To: Lucas Tanure <tanure@linux.com>, Kevin Hilman <khilman@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-5-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-5-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:30, Lucas Tanure wrote:
> The USB controller of the Amlogic T7 reports 64-bit addressing but uses
> only the lower 32 bits of each address. On a board with more than 4GB
> of RAM the command and event rings can be placed above 4GB. The
> controller then reads from the wrong place and never answers. A plugged
> device is not detected, and the only message is "Error while assigning
> device slot ID: Command Aborted".
> 
> Only the host role of the controller is supported.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   drivers/usb/host/xhci-plat.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
> index 94ab45c10c16..4a5065193e39 100644
> --- a/drivers/usb/host/xhci-plat.c
> +++ b/drivers/usb/host/xhci-plat.c
> @@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
>   	.quirks = XHCI_RESET_ON_RESUME,
>   };
>   
> +static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
> +	.quirks = XHCI_NO_64BIT_SUPPORT,
> +};
> +
>   static const struct xhci_plat_priv xhci_plat_brcm = {
>   	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
>   };
> @@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
>   	}, {
>   		.compatible = "brcm,bcm7445-xhci",
>   		.data = &xhci_plat_brcm,
> +	}, {
> +		.compatible = "amlogic,t7-usb",
> +		.data = &xhci_plat_amlogic_t7,
>   	},
>   	{},
>   };

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
