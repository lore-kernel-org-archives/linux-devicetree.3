Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249076;
	b=q2mtz9OGlPNoeEzREuob7wOus43rucFOXK8AFVhl9UPO1/E/m0/9fCzoAsjU2+O4g5e9
	 yGBU1OnYhGsER9YvKL1yYMTbg28joBpje9BT5Vw01hYyv9xNjoD23WA5W3eLxT+IPUD2v
	 tOUDzp5TF1c9zd2daqEPsNSE6L5H3qwawOtPBHXfLzrVSwjnYm/6LQ/WK0skVjqTdys1I
	 C6nIKbcfHpqMtEWuIi1p0c9i25HYN+rK7wLAScQ1fjs2COyLV2M5Peg93krLDhvHzcMtM
	 HNLRWQNv9Ctgkb+XLNFYu/n9GeApSSmhDqYtYS1naSRIfxEOXJOTZYU7GHMl6OJuv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tLysUPoAETtycdbMDCntvMiKO74cmyEHnC5rBG+VhQw=;
	b=mRkxpkvz/iv0AE6mcds8SDsunRTYtpKwHIw9KFIi/3iKCED1zPb/sGR/gQuO7Wbl08nR
	 2ArjzaHMoGBuatJoLvK0kj5ctP35CW+PQ+1on5BKrJDGejAWf4wGFQuwKECqD3r3IRd1M
	 +AAZyottgMSnWEHgKLPc/BgiZpU0a6+1XlIIy9sVYP/7ywyBdzD0hAPrERIMdfI7bcc3L
	 cWli06/5eeNB+T2zMZPI/pyNTIHGAMzcFPydn8Mkg+jbU9v9MKpVxkjws6tWrwLIxl8c1
	 gfrhwVBIM2rgHT0zfHcNoUTlwc5foLSOXa4kbNqOW7ptENWeboFtYPCBsdOEf6OZlVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMtQigPe;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFC2606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFC2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMtQigPe
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2137155f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797249074; x=1797853874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tLysUPoAETtycdbMDCntvMiKO74cmyEHnC5rBG+VhQw=;
        b=iMtQigPe9Ox1Mj3ts6ppFbjssYfnhth8AgyoG8X8cl9sxp7OCXKkfKMiEetFTSdgrJ
         NSq+yQw6kR8MbvhIcpo7i8kLrWiPjo6RRHH+WAQyoI7OUGyF1RtFl2jXPZnQMzF4GGSG
         9SkKqCN4Rb/8dS1Wy68pqtqXE5sYZTvTOnA75bVrYkmlNcaDkDkhc7EvPlShsTUhTBS3
         ad9fcCeuojy9OoTUPnbwJnEJi53LYiXMeWqYx1Kcbzib089E8Diu6QGlkBbiZ/OAgzBa
         LTjWdfOixzUoN9eqHkXjosIOM6L9Ht+mNP573cf7CoM927E/Gs2jKA/PhniJ9Udb8bsG
         Miuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249074; x=1797853874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tLysUPoAETtycdbMDCntvMiKO74cmyEHnC5rBG+VhQw=;
        b=fDXuXQvY58fKWW9v6fOQe+cYK19vrKLc+E0szGkIGpcYmRkF/Nq+U2Vklc03Zn5OPO
         ulESJsRBM3B7UtdQMA9VF7lEK4Qvag9AQAZQLseVy+QUxqeNuwrRYz0ukHEklNxl+pkV
         E6MCka6PONwtJeCSZe9SKK0TqgdcVIlw7Yb5kLIcZQ43lwsuJLVFx5XLpfEea2jeqcvX
         ahgRKD1xY5ncnnHVyMl8pRhtsyBS6Q5IeXy74lHTILJYuKdUQW7xBc8XgRM1JdRz1uk2
         jEoJONK36hxhbR+loOvoK90g8L6ttsDdXg6alUxvOSaheFAaWxf4I0yywxfEHsuS6Tvi
         gjeA==
X-Forwarded-Encrypted: i=1; AL+hErGV04b3/mpw1MSz2TfMDaHPgw1V71VlsI1zuAmyreUV8I+YWWUB+pDQla26RBNoyKVJZvFhE2tGZs/y@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z8+mATZjoJH6J68zRt9BsIRxke2CUmZej/fKF8iH24ohiomim
	oaadaXzdvbhnETnOtk3kmWxRGml2BoueNneGeIpMIkDgymEIKmJ6VDvc
X-Gm-Gg: AZFdTZeF08f1aRJFrRPwYWGxvQ6kYSQF0AlKVl6R7M4KsApvoc3y2Sr1mMy/QUjQJ+W
	p1a0dj8kvpesos5VyqkfECw1z+4wfRzy8yFTy6DQ1pK5zcJluhVBfK9l+RAz0o9857ivd4pLVj5
	erIJ35Rp1DklYXxCwKdOEwCXSq3NXws5qASMA/KZIzfPGxL0POf9E+Zv0zZifzr9wHC7GL+ZAIk
	b87GjfYmwCoku1SVDGXh7ggLThhtcSM4nx79TXyrXnDHkoJmrGwsurYYmlS+HEhImEP4YXjuXXG
	ibn81+o/APsRWxLBj4naDM7osUeUsJDt7nvQe7KljKnUhUuwd7FCy+S4Ump6uyG7/QS2PmFaGEk
	fgChqpYMbeLQcqjHc74puGkRYG5mOnGmH2WkXtufoXTR8yVlyE8cCd6DUNevCQmxcjqRX4C789V
	PDmW3a+E+FD2C7u8QzpjQwAQ62FDtCV38SfereCVLNCjy8LtvyHjhHegKP/+6EXN1841wWhq8W1
	K6lB1rhXpxjinvlgNJg2dcf7zUqd5TtTxjEXq364HKDN24x8T+H16GDO0cb1Ebgq/UejXBBeqNv
	U4ueVFTl8ggZHCgCBW9bjASRrCXONk6y5EyJj3NcRM/djXRkmxBiT5GHsrTFug==
X-Received: by 2002:a05:600c:8a18:b0:4bd:848b:553c with SMTP id 5b1f17b1804b1-4bd848b56ddmr27713595e9.8.1797249074194;
        Mon, 14 Dec 2026 03:51:14 -0800 (PST)
Received: from [172.24.138.145] ([137.71.226.102])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm89018135e9.4.2026.12.14.03.51.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:51:13 -0800 (PST)
Message-ID: <159be00e-828e-4b61-a199-cb5d680aa7b7@gmail.com>
Date: Mon, 14 Dec 2026 12:51:11 +0100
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
Subject: Re: [PATCH v2 07/18] iio: adc: ad4170-4: Fix output data rate on
 AD4190-4 and AD4195-4
To: Janani Sunil <janani.sunil@analog.com>,
 Marcelo Schmitt <marcelo.schmitt@analog.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
 <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


>
> @@ -2471,7 +2476,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
>   
>   	if (!ext_clk) {
>   		/* Use internal clock reference */
> -		st->mclk_hz = AD4170_INT_CLOCK_16MHZ;
> +		st->mclk_hz = AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
>   		st->clock_ctrl |= FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
>   					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
>   
> @@ -2498,6 +2503,8 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
>   				     st->mclk_hz);
>   	}
>   
> +	st->mclk_hz /= st->chip->clock_div;
> +
>   	return 0;
>   }
>   

[Severity: Medium]

Does writing st->clock_ctrl to AD4170_CLOCK_CTRL_REG clear the hardware

CLOCKDIV reset default on AD4190-4 and AD4195-4?

ad4170_clock_select() divides st->mclk_hz assuming CLOCKDIV keeps its

divide-by-2 reset default, but st->clock_ctrl is zero-initialized and only

gets the 2-bit CLOCKSEL field set.

Right after ad4170_clock_select() returns, ad4170_parse_firmware() calls

regmap_write(st->regmap, AD4170_CLOCK_CTRL_REG, st->clock_ctrl), zeroing

bits 15..2 (including CLOCKDIV).  ad4170_sel_clk() performs the same

16-bit write in the clock provider callbacks.

Clobbering CLOCKDIV leaves st->mclk_hz mismatched with the hardware ADC

clock, halving reported output data rates and doubling settling timeouts

(or programming a reserved divider encoding).

Using regmap_update_bits() with AD4170_CLOCK_CTRL_CLOCKSEL_MSK in both

places, or explicitly programming CLOCKDIV in st->clock_ctrl, would keep

the hardware divider and st->mclk_hz in sync.

-- 

Sashiko AI review · https://sashiko.dev/#/patchset/20261210-ad419x-release-v2-0-f51041539ebe@analog.com?part=7



CLOCKDIV[5:4] resets to 0b00, which translates to divide by 2 on the device. The full CLOCK_CTRL writes in the ad4170_parse_firmware() and the ad4170_sel_clk() writes 0b00 to that field. The hardware therefore uses the divide by 2 configuration to determine the sampling rate and for the settling time calculations.


Best Regards,
Janani Sunil

