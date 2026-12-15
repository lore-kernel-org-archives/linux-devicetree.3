Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344867;
	b=PttmKZOT/y7j0d9ZBV/VqjVFCjVdL4joC0OYuTWPHVurzC1W3sGH29CG/8H3YESesX5d
	 cONpT7ITGv37D29X0UKBfIfnLox28NvnxfSbKC+IruJxeRLNMLtvGHN3v0UWoAiOJeE75
	 t7Z5+5bKJv4txPNFFyBR2WusDbfkiBTOjl4W3te4qv5axgf/TAptUTz+NSIhjjYBNf93Z
	 sFTJNQUXlCJSqPe13kNkibNU+TRC6NW094BT4sk+PF8BLqwfEZslxbLwL8iLCafl51Ux1
	 9MjMsUwuhSIHTtGhW9voGYU9GeVVcF1wrrxNf0wMUOcRiCAe4IGaTUn1zEcgwsrCI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rrUDWWlYcrLMeMqhbWU/wRrSQd5NjkKbm0oKPm81Wlw=;
	b=ieS4kPXePXGEbsgDWAWFut3bR0Yuwrsf/Y7jryzUOs1U3Mt0MaDj2GyXv4c5X1AlkceB
	 2HWS1Sev/7tY7QB2JOhYl9sLXsB5PinuOKTJiNWbr3ndV4GqDMjIShFYwSdMqMrMNztTP
	 iDPJMxLCxVtnJFBZv3p49HPpRwvhTWRWla2nTYnhQqtQNimb0VzWGXhxRivvdMkdmuxUs
	 ynX6sbTRBYwWxCY3aQWKISSUMBKv0kjD0FTLfXpkEcW7xo9NvgFRndmsCjZOj3cunlUnt
	 HPFvF04n+a4+6AIgaIkLEjzFiCch/4fhV8m+8Fdr87k3InbIwgtuE0E4EZci19NH/4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxWbqZwX;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1F2606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxWbqZwX
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492690dd5daso677372f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344865; x=1797949665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrUDWWlYcrLMeMqhbWU/wRrSQd5NjkKbm0oKPm81Wlw=;
        b=zxWbqZwX7FO7jycDN+oWAarHOGvHOVWdpjFXwANlBPymkWcfDwORK8fWyI5YNU7w5V
         GKgxCsLaEV0E9FTfGzQH6e+dUiL6JcFSKTcg4TjPxMMW+fapuosn+l+ktt5EVCjoqgyt
         v3tGthKuQjkpa63+4u4rFEmFKf6XcL8CuhAlyt73KA+1ydvS/Ccsq6HV72IDKuZeRxp7
         Uah2qHE+1I5npTf6B4QuY3EQXBaEhyyPG047f0gaRYUene1uO60Y909c1EaM6pZSsT7k
         rqZ07a69C4XDDP3YcSTkXH+H0LwBpfSGpr4xQf7ckpBZ0nUu12raDtBkWAwlGtQp4wOH
         V47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344865; x=1797949665;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrUDWWlYcrLMeMqhbWU/wRrSQd5NjkKbm0oKPm81Wlw=;
        b=V31VMv1J8GFa+5vFhkF6KKhJR8Tz5D3CDTnSy85I2eDUX9f+kV5cE9iXfSSDVC87af
         rZ2xsCj1THGAwE71WuEdug7WPMZRGkdXpeHUma6tH2w/fEnP0/R6Je0Ri/wLS1n8WqID
         kvpA2Y19H3kYsg6QZy/LtXcEC93qvC00vwze7xWExryMiS0+4M+fNUYr0aDNldHNQsu7
         W3n9SEO4txAYbF7Us3dW/KgxvpRKHwyL1js31Rzkfvu2bKZZ5KgaMwh/meCmigIZgOh6
         VSHDZhmMK/IL61zW1MWSbGF5rUvRYYdep/8Ndq1UmbAoQ6n8uFH5OGQBoff/pBYRo6Nr
         mEqw==
X-Forwarded-Encrypted: i=1; AL+hErG8PmNj8Fz5+vxxoHeZo10rPVLCLHTcv2R7rhczv/fcmJL1BULbzXUAENSeiFdrbBiPDxCl9YtlIZAt@vger.kernel.org
X-Gm-Message-State: AB4q+uFPFwmCZfwZBPCkPF71mPhmSzk3FaQUhptG0jjAyoADZ5HJQPno
	OquZiIa7Q7N4l7BL4qN5LitEHDY9z/inCTE7fBWluzsBi4aQtjBrOYFi
X-Gm-Gg: AZFdTZe/wrrtzs3ccWAo9N5yoGA0fGhzFLU4xKQrrLXqftvbGR9HtqH38CLtCFOzYE6
	uxGJzHynwW4GDtJ3HSnuKx89L/N+LL6DrYQvlBwIPGAvh6QsDfFIT5uHC1rFK0ES+xE0pXtf2gs
	hg+oQyfVb1Zu+ID1FmbxZTpO22+EhK4/yMgxSYG+M/4bpKVyYHcncDvUiIDI3/HTj7+8qqOH4Is
	aHcTL5XrcNO7SAJPArbs3dEO9iQMQQsShXBQtVLfELEcodA/thudjN+IWERfXwt8UzdTsHUlLth
	B9cutlzuukrpVmG6R7vXEfWz7NPt3HFpLZYd8qpgMlK/oho4w70CFioxU+XKdWjbbmatU/G0HXT
	VEWFntrekNVgY01OOvDQeaeKK8ErDRljlqzBTnyd/ZgwOAYSWHQfX4oyVWNOOFSgK/Gkx1O3Zv0
	043o0pK2Fq1nxu2oDiEjQO7Lordt2oX8qdfx1BfqCdsHjSSZ9nnSGIB/yLhpA34dtEJc7P94e0U
	y7UzxsL+ASWB2A4hFCI98n/5p9ZcBtzuLp1+G2l40lqBZUqIzZajVcVZlymCSJUf45aHPOmJoNP
	FWEuklzMzwpI0k6IpxltNijK46MfolcJZzbr9NrlDSbUOqA=
X-Received: by 2002:a05:6000:230f:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4e55532f2acmr17317376f8f.4.1797344864751;
        Tue, 15 Dec 2026 06:27:44 -0800 (PST)
Received: from [10.25.209.85] ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69e9sm3975259f8f.35.2026.12.15.06.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:27:44 -0800 (PST)
Message-ID: <9136d0fc-5863-457d-b440-0189e9a3ca5c@gmail.com>
Date: Tue, 15 Dec 2026 16:27:41 +0200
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
Subject: Re: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Shengjiu Wang <shengjiu.wang@gmail.com>,
 Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Nicolin Chen <nicoleotsuka@gmail.com>, linux-sound@vger.kernel.org,
 devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
 <20261215105811.704-3-laurentiumihalcea111@gmail.com>
 <179734231025.5619.2118020483690926953.b4-review@b4>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <179734231025.5619.2118020483690926953.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/2026 3:45 PM, Mark Brown wrote:
>> As opposed to other NXP WM8962-based boards, the WM8962 codec on the
>> MR-NAVQ95 board has an external XTAL tied to the XTI/MCLK pin. As such,
>> the PLL ID should be that of the XTAL and not the MCLK.
> 
>> +static const struct fsl_asoc_card_pdata fsl_asoc_navq95_wm8962_pdata = {
>> +	.codec_dai_name      = "wm8962",
>> +	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
>> +	.codec_mclk_id       = WM8962_SYSCLK_MCLK,
>> +	.has_pll             = true,
>> +	.codec_fll_id        = WM8962_SYSCLK_FLL,
>> +	.codec_pll_id        = WM8962_FLL_OSC,
> 
> The sashiko reports suggest a probably accurate bug in WM8962_FLL_OSC
> over system suspend, that should be fixed in the wm8962 driver though.
> 

ACK - are you OK to have this fixed as a follow-up?

This seems to be an already existing issue with the codec driver.

I need to send some follow-ups for the GPIO patches you've picked
up yesterday anyways so I can try to fix this one too. Will need some
time to reproduce the issue.

