Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884835;
	b=YvPOLGDrJd/Z+9By+SmjbTIwDyk0tb3krVE6zCOSaHVXptG+Lr/aW+DCFr7g8rzTKyvt
	 YxGMywavbLRezETYxArS5QEBr8FcKcf6mR8dEMtcupqW7yEuY7KOKtt+bMMzbvXNeMDp9
	 5BXJnLbWcg4QURFiJT5NGSwQZkExOD1xUpZ385R5WaPiK0Osi5+hLoxDtFQcWt2mpYuqt
	 sPjRpBGnHDjTpos00VRp9CQIfy/7GkcDGwx6BjTCq+nRpZj6JxKPcttTQCiinVlW0XAti
	 t/1W0msSYDuBEta59h54qCgLMv6G17Y8TgqNpAU7aA1C80FJPi92noZsx6DymHOQXFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JSSXzEtfQGJXq5a9oQmgV77pYyo6kafCPez575gQotI=;
	b=TEUuJr6iXeuxOQXeqQtA+zOTxF5Xx7T4j3800fWAIwzW7OU2ROjAPUe9hPuynTDg4Hq5
	 PqcEewj7llfnDVNhLnUssziDR+q36kLsfEwWn9Vn97tNRj8WxFF1/R5M4/B1Pha+y80Kw
	 mFeq/lXfcLA9rW99J9p0XzRBzqgQ5ucHORv8mlOWHky6YjNamgvCfkzc3Z6y3evk4FLh2
	 EoHYIfTqqmwHdgv5iPVJZ+TtMxKCqOFjeN00qO6RdqEbOQPIsfTTpmUiRMQ8wrZGJ6bZY
	 NjhrNoEJ02SrHlmyn+7EmmG2HjnQ18253MOqexARJ68GWqGbwlABwujY4gNFiPq5SVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvZ1vaoq;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E626606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E626606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvZ1vaoq
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso3335461fa.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 22:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796884832; x=1797489632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JSSXzEtfQGJXq5a9oQmgV77pYyo6kafCPez575gQotI=;
        b=gvZ1vaoqpwfNQIhygZ/8MNAEBAMgy9JS6fJw2mnh/0EQiu5gZT/Y2g0Fj3eV7lrJJj
         XUJs1FDuebZFqojjpWQ7Dg0bobkWum1LypjwIkcPvhkikJjiYRQzKsFutNHDMTxhT/tw
         +RXbZqIMsEVNdRIuN98EedrGmTDIlojO6gOA5ilIdfpZuphuZ14Fq0JuZDy/NdPHflmc
         WHRCF0V2bu/DPYBLq3NMvvsblmdzBzQIgUr74Mxq1EnzaLkoaQp7PRkeX3m7LwZaOlQ+
         UTdsKMhVrkLHYHRUV4vDuKvlzIhGItFMHDWDUbYA3N87MPCz0u5Rp8rvF68DauESx6co
         YchQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884832; x=1797489632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSSXzEtfQGJXq5a9oQmgV77pYyo6kafCPez575gQotI=;
        b=ZXjLVOPbqjZYH4VoayZQXQ8T6PDdTq64CXQbCjFio7F96FoxBuwx0DiK72OyiExA3X
         Z1v8cHaybmXBqPfALG+PUF2Qrm5OOsY7iMIaxDYO/cYlVPLKcge+wtbFbWxLTrEvaIgP
         GOS2Sanjx6CK0x8v16XREKDLueqDwcyhD3tK6WgLBVoe4dm+unoSX1dXAx7WOn775ClP
         6Jbnav7VjTdKQORtx8EBQxShNMM9RvgOWXyMbd6Tyd+mbQMg132metblMkM2h5vbrCeA
         nFENmcEQowznb03D2X5VyHfFe98uTwM+FBFFllexYlLm0JATozM3CO6QCl1SCvcE9vam
         +dKA==
X-Forwarded-Encrypted: i=1; AL+hErEPVlEdYeNKI1lLkw6UzmWvsWxFyZzHlCoo8ZahKiqAdFWLRPhjIMzuL9MiHSaeSLR2lDXEVtqSsCIM@vger.kernel.org
X-Gm-Message-State: AB4q+uFn2j3EzwL3fmfHdQe0AuSuXSx4hMR4oxJqsuK0bcKOShvRab+f
	eaDqYIYoF3Qz7HCfbxg3CB7c0aYOVigaUn2VZCYt6MN1UzrQ5Z/Lm3O7
X-Gm-Gg: AZFdTZflc12okuobBOIbPDUc+3rfAjuCJRRIWTXiprkASU+1MTZRB5BF43AP40KWIqh
	VP269Dq/jlMeZIJNvMSQmGeaVkBZU649QXiKf5rvVuXfYTY/Fe1zzt1reNa7p8k6iM8APDZjC7p
	mEC589sGOWebFU6Wh0efXmKEsCDD6WGYTrwd8QLqmqr2LWdFqc8hk8ZixkLA+DzAps7bJWpT4re
	ClROHn5pCt+3Txo3iIlbp9CwP0oDvtMmOr+OcqhkJJ1OZETCvFmcGlpWGDUOK6HooI+RGEofBLr
	PVsWDnFxFSM7ZRTsSmy0mvRY3sK1s9CLz2pIbXJnanleRYFaWNbAhWKK2HFyomrvqQhVp5ttSD/
	Pb8ZvDTfIOogy4lhmNAQlre4IDuuSkmA9Cis5pAnJNrDrn09P5CfW6TqRtXGaIAHhw3NPBo8CJn
	GZHqIj1azg8ZI9rxP1JrRB2mDEQAnssKu3wQxf5e1bTGRLioFAGMbBBdpGHaDRgwd68olAW2pVA
	kHMPtYCGwnoBTut8w6OJTLJZoFJdfYWdncmcmE8q5xcyTxY3E5e0DPz77b1yD/EDIGXytX2/O/u
	FMZZPRMJejZ0LUfpaahikks1TZRO0dlCJcfexUMXbLS2HbrJ2+Jbuee7fvesQtRVyWygfWJExw+
	6H9SdO6RQ9sU=
X-Received: by 2002:a05:6512:39c9:b0:5c3:abc3:305f with SMTP id 2adb3069b0e04-5c3b4a7199cmr1266664e87.9.1796884832130;
        Wed, 09 Dec 2026 22:40:32 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b459630bsm1052120e87.15.2026.12.09.22.40.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:40:31 -0800 (PST)
Message-ID: <328308de-a7f8-41db-8d02-ecaf137c5633@gmail.com>
Date: Thu, 10 Dec 2026 08:40:30 +0200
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
Subject: Re: [PATCH v7 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: robertijtsma@gmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@intel.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209-iio-tcs3430-v7-0-f38e5faac109@gmail.com>
 <20261209-iio-tcs3430-v7-2-f38e5faac109@gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261209-iio-tcs3430-v7-2-f38e5faac109@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 20:52, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add an IIO driver for the ams OSRAM TCS3430 ambient light and CIE 1931
> XYZ tristimulus color sensor (found at I2C address 0x39 on devices such
> as the Microsoft Surface Pro X).
> 
> Unlike the older TAOS RGBC drivers (tcs3414, tcs3472) that use the 0x80
> COMMAND-bit SMBus protocol and RGBC channels, and unlike the banked
> MAZeT/JENCOLOR as73211 driver, the TCS3430 uses ams's direct-addressed
> 0x80..0xdd register map and exposes Z, Y, IR1, and X tristimulus channels.
> 
> The driver exposes:
> - Illuminance (photopic Y channel) with lux/count scale
> - Modified intensity channels for CIE 1931 X, Y, Z, and IR1 with
>    per-channel (nW/m^2)/count scales derived from datasheet Figure 8
> - Per-channel scale and shared integration time controls via the IIO GTS
>    helper across 1x/4x/16x/64x/128x gain and 50.04/100.08/200.16/400.32 ms
>    integration time settings
> - Regulator management and system sleep suspend/resume support
> 
> Tested on Microsoft Surface Pro X SQ2 (SC8180X).
> 
> Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

...

> +
> +#define TCS3430_REG_ENABLE		0x80
> +#define   TCS3430_ENABLE_PON		BIT(0)
> +#define   TCS3430_ENABLE_AEN		BIT(1)

By the way, I forgot to say that I don't think I have seen this kind of 
indenting the masks related to a register before. I've often thought 
what would be a good way to denote which defines are related to a given 
register. Nice! I like this!

> +#define TCS3430_REG_ATIME		0x81
> +#define TCS3430_REG_CFG1		0x90
> +#define   TCS3430_CFG1_AGAIN_MASK	GENMASK(1, 0)
> +#define TCS3430_REG_ID			0x92
> +#define   TCS3430_ID_MASK		GENMASK(7, 2)
> +#define   TCS3430_ID_VAL		0xdc
> +#define TCS3430_REG_CH0DATAL		0x94
> +#define TCS3430_REG_CH1DATAL		0x96
> +#define TCS3430_REG_CH2DATAL		0x98
> +#define TCS3430_REG_CH3DATAL		0x9a
> +#define TCS3430_REG_CH3DATAH		0x9b
> +#define TCS3430_REG_CFG2		0x9f
> +#define   TCS3430_CFG2_DEFAULT		0x04
> +#define   TCS3430_CFG2_HGAIN		BIT(4)
> +#define TCS3430_REG_CFG3		0xab
> +#define   TCS3430_CFG3_DEFAULT		0x0c
> +#define TCS3430_REG_INTENAB		0xdd
> +
> +#define TCS3430_DEFAULT_GAIN_SEL	2	/* 16x */
> +#define TCS3430_DEFAULT_ATIME_SEL	71	/* 72 * 2.78 ms = 200.16 ms */
> +

...

> +};
> +
> +struct tcs3430_data {
> +	struct regmap *regmap;
> +	struct iio_gts gts[TCS3430_NUM_CHANS];
> +	/* Protects device configuration across multi-register updates */
> +	struct mutex lock;
> +	/*
> +	 * Current gain and integration time selectors. The regmap is not
> +	 * cached,

Oh, I missed this during my initial review! Obvious question is if the 
cache was beneficial? Oh well, I suppose cache can be added later if needed.

Thanks for adding this comment.

> +	u8 gain_sel;
> +	u8 atime;
> +};
> +

...

> +
> +static int tcs3430_apply_gain(struct tcs3430_data *data, u8 gain_sel)
> +{
> +	struct regmap *map = data->regmap;
> +	int ret;
> +
> +	/* 128x is AGAIN = 64x plus HGAIN, which is only valid at AGAIN = 64x */
> +	if (gain_sel == 4) {
> +		ret = regmap_write(map, TCS3430_REG_CFG1,
> +				   FIELD_PREP(TCS3430_CFG1_AGAIN_MASK, 3));
> +		if (ret)
> +			return ret;
> +
> +		ret = regmap_write(map, TCS3430_REG_CFG2,
> +				   TCS3430_CFG2_DEFAULT | TCS3430_CFG2_HGAIN);
> +		if (ret) {
> +			if (data->gain_sel < 3)
> +				regmap_write(map, TCS3430_REG_CFG1,
> +					     FIELD_PREP(TCS3430_CFG1_AGAIN_MASK,
> +							data->gain_sel));
> +			return ret;
> +		}
> +	} else {
> +		/* Clear HGAIN before AGAIN can drop below 64x */
> +		ret = regmap_write(map, TCS3430_REG_CFG2, TCS3430_CFG2_DEFAULT);
> +		if (ret)
> +			return ret;

nit: If this for some reason gets delayed to the next cycle, and if you 
need to re-spin, please consider using the regmap_clear_bits() to make 
this more obvious. (With no regmap cache it probably causes an extra 
transaction on bus though. I still doubt setting gain is performance 
critical? Unless there is something I don't see here - which is quite 
often the case. :) )

> +
> +		ret = regmap_write(map, TCS3430_REG_CFG1,
> +				   FIELD_PREP(TCS3430_CFG1_AGAIN_MASK, gain_sel));
> +		if (ret) {
> +			if (data->gain_sel == 4)
> +				regmap_write(map, TCS3430_REG_CFG2,
> +					     TCS3430_CFG2_DEFAULT |
> +					     TCS3430_CFG2_HGAIN);
> +			return ret;
> +		}
> +	}
> +
> +	data->gain_sel = gain_sel;
> +
> +	return 0;
> +}

All in all, this driver looks very good to me.

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
