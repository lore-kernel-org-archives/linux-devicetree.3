Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633627;
	b=MKdZSO2Eyd+TqUOx9eDlmmDZgXY3i8eekAtIx/tL2Gqi0Mr3ObGzpn62xDln7LqWlIN/
	 +8zxbcQeoVgK3aKntmqRd2JKpVYFIruFq/rBvqG6lUZFCPnACDQhEOcKlxhlTF+wHp09C
	 iuiqBIbBAqYVjIaU8Xy+zct98rsNDldFjvk9BEf5CfMnwwzub8AStMe0vcmiTGKQZU6c4
	 +MNaVHYp9GqbbmaC+wb3ul+P3m/QFjxQK2c6R94aUBIBP4slBSp45nSsCN3BdcKCyDs0h
	 T5vvVGnk4mF6aEuZcSkrAxtM8RVdtUyjhFQxx2QEtD+TJ7EAHea4M74aCIfe/1vZi9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8yBO03Lx4m7rglcKa51TIIFKDDNwy7jCL9LhY7paXMM=;
	b=pkG/dMfYV0nnPNljmwaKLHBQRFYeGkP0jYycgkGof7AIpoob/S0A6I9krYaMR4Q2UCvZ
	 WHvEQSTc1yt4zygjiSKF9PDWeObi8Cv8tWo3zz8GZbyvO4SxhsuauF3c8yM+nBo/ZZ0eq
	 bOEjMQuWnvOSjc2seO3GhHkr6ZPsbM/c9Zl5VjDP6/3SnkHoS8WRW91Y8ET8Xxa9TQn3m
	 ii/RfWkpH0ayI63S7mzL97lB4/Yr1xkmgcB639pN3my980/byZi5/++oepKcohfPX6+0b
	 Ej3eWw++m8HOkAzxpl1qBtuG4YQfeYCeGB8Vvd0/Cmbu3PM8K94k8QhKiNEvzj3sHPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lL3BkwIJ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5D0606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lL3BkwIJ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1795163f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633625; x=1797238425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8yBO03Lx4m7rglcKa51TIIFKDDNwy7jCL9LhY7paXMM=;
        b=lL3BkwIJryferxpKdOVlx9W8RtikkRRhSZ8+pXrLGwsurePRN9X9vi2MrckpQVOa9W
         6n8YgoRoFCrykMHU6oblPC9BHmYA3ZSM2mcgy7W91xd3V3ki09+Ool5FfQ5/6jzLEF/m
         FpKoNWsS6s7ax0JWXupqATSbBc629Yce8/7pf+Dq2MI4fUnubjRjVotoKh7LxbOkyO9G
         MvAoxp3RylgzZqobQZ8UWdy50TBXMZow38NAiO/KM87OcKELl29SHcYhzotCG0GwLCz7
         3rFxDCnFv9lCK4milKLbLI03Gqry6quI5Zu5kakvoylZn6MCIOhBlrqZeVvCI5tlh0nF
         pFaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633625; x=1797238425;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8yBO03Lx4m7rglcKa51TIIFKDDNwy7jCL9LhY7paXMM=;
        b=nts7weI86SetuBdCeehARWkGnDzYTTjktEWeGCgt5rNBaxzsce7Hv6eYqeCSxbjiWJ
         KdjJpA4TZRsnp4HipM34cGztr2P24I+B9JU5Fc9iGASw7sQ8hE5zV/mHAOcFc4KHndar
         UBpCSIYKrYdwaXIPyct1aKu88mV4cxgGdLz5o7ZLEdwo1GzFzhV31CoBBCii7vjKQub2
         9Dmkd/knwZO9DTTxSJQTr48faOsLB1+OS1/6ueCsFLU2xXDHolSDVSJyldFVp1xNElTx
         L1lbTUe3n4doDWR5V4dwmhb8XDIRrOITnZqrhonMkan8eAV4rZIqTCXVmW+feQtQ3aSq
         cuXw==
X-Forwarded-Encrypted: i=1; AL+hErF9W9gyo4BNnCAHBhWIPNJjqUD5sAkrCqH6oGkO6ceOnGsQLgqgUcgfdKzupJXPGvtJzeBQ7ZgMJ2aR@vger.kernel.org
X-Gm-Message-State: AB4q+uHACiLwj0nGKTYLqpS5kLB9dA0uZwY5Id96QVvtIThchjW0dvRh
	sr39PELokqQjLQsgxS4XprBJ6wHJQN+Nzfts/fGyxFeDDMrwZPwUvn2XJgjVEnYsr50=
X-Gm-Gg: AZFdTZdsna3rGysjbSGnteROsUPuuVg8mjTY52I7L57a85F7T+QwQCpuyoE/cetlGh+
	4fcgehyK1/IeQp8eqagCb7thdMchL0ziJiOuapMHuCqSfdizrNmV0IfwZzxycoxVmM3fEc6oa1M
	QB37emXoJOdQieJ4wROer0SlSQnTn1/JFuqX1bcQ9tnHLxJU30c9Luf/TNNaonsJNwMhhhpYaY7
	vnf90EbPSZj5/to2I9BJ7e0DJxm2y5R1DhINgNfH5rYQTgAE6tfUS9OmPWSps6OF1KRcfWZTi24
	0glUkdsbPgTj8cYXhWSuv6Hl85ND0/ZszFP3xTz1vXtejHrkqMsDQaXMpveAijFC5vNPOe6VmxG
	tbVKckGbHGKQAsULuLGk6i+RSklc6t98Om4caqM+1C1a9T5RsDVBY4YooSg/el5JqRhTIdjuGm+
	odln9dvgjAGyGTArjNFO7dsW3a/93aWdYEfTY0qF2o2FzFS33keFR62gqiZgyjStiYA+BRNDtCp
	oT9xodS9ImgOOAyqqAGXoJxHl1qxfy0vYE8z9PpUvhxb8OfYlSelAj3qEqaLOtQe3nDw5+bs0lJ
	KeLA7s6U6b8+iUWxgMHHCbSTxBn0lVVsdr7TDpjNQA3UWSBcgKwiiMNBanbiKRQXp+FV0rePhWJ
	/cY7E
X-Received: by 2002:a05:6000:2f88:b0:498:88f:14c8 with SMTP id ffacd0b85a97d-4d1e9b2085dmr22585653f8f.9.1796633625002;
        Mon, 07 Dec 2026 00:53:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm22496971f8f.26.2026.12.07.00.53.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:53:44 -0800 (PST)
Message-ID: <1213fe24-6485-4498-b162-9278f1f72a66@linaro.org>
Date: Mon, 7 Dec 2026 09:53:44 +0100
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
Subject: Re: [PATCH v3 17/19] ASoC: qcom: add SM8650 LPASS CPU driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-17-8384ef0ac751@linaro.org>
 <sashiko-outbox-250333@kernel.org>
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
In-Reply-To: <sashiko-outbox-250333@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:42, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] ASoC: qcom: codec_dma_enable MMIO/IRQ claims collide with
>    SM8650 MI2S LPAIFs
> - [High] ASoC: qcom: LPM memremap() mappings leak and hit
>    free_pages_exact() on teardown
> - [Medium] ASoC: qcom: u32 underflow in lpass_platform_allocate_lpm()
> - [Medium] ASoC: qcom: unchecked memremap() in LPM prealloc causes NULL
>    dereference
> - [Medium] ASoC: qcom: sm8650 WRDMA channel range exceeds
>    LPASS_MAX_CDC_DMA_CHANNELS
> - [Medium] ASoC: qcom: lpass: missing CDC DMA regcache sync on
>    suspend/resume
> - [Low] ASoC: qcom: commit message omits Quaternary and Quinary MI2S
>    DAIs
> - [Low] ASoC: qcom: unsigned underflow in lpass_platform_allocate_lpm()
> --
> 
> commit 7cec95248eea9dc0ea78ea2e92f97a7dcf6185dd
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: add SM8650 LPASS CPU driver
> 
> This commit adds the SM8650 LPASS CPU driver variant with MI2S, DP, and
> codec DMA DAIs, their LPAIF instances, clocks, and LPM DMA buffer
> configurations.
> 
>> Add the SM8650 lpass-cpu variant with the Primary, Secondary, Tertiary,
>> Senary & Septenary MI2S, DP and codec DMA DAIs, their LPAIF instances,
>> clocks and LPM DMA buffers.
> 
> [Severity: Low]
> This isn't a bug, but the commit message omits Quaternary and Quinary
> MI2S even though sm8650_lpass_cpu_dai_driver[] and
> sm8650_lpaif_mi2s_desc[] define all seven MI2S interfaces (Primary
> through Septenary).
> 
>> diff --git a/sound/soc/qcom/lpass-sm8650.c b/sound/soc/qcom/lpass-sm8650.c
>> new file mode 100644
>> index 0000000000000..53c155e1b6396
>> --- /dev/null
>> +++ b/sound/soc/qcom/lpass-sm8650.c
>> @@ -0,0 +1,653 @@
> 
> [ ... ]
> 
>> +static int sm8650_lpass_dev_suspend(struct device *dev)
>> +{
>> +	struct lpass_data *drvdata = dev_get_drvdata(dev);
>> +
>> +	clk_bulk_disable_unprepare(drvdata->num_clks, drvdata->clks);
>> +	return 0;
>> +}
>> +
>> +static const struct dev_pm_ops sm8650_lpass_pm_ops = {
>> +	SYSTEM_SLEEP_PM_OPS(sm8650_lpass_dev_suspend, sm8650_lpass_dev_resume)
>> +};
> 
> [Severity: Medium]
> Will CDC DMA streams lose their hardware DMA register state across system
> suspend and resume?
> 
> lpass_platform_pcmops_suspend() and lpass_platform_pcmops_resume() in
> sound/soc/qcom/lpass-platform.c only cache-only and regcache_sync()
> hdmiif_map and lpaif[i].map, omitting rxtx_lpaif_map, va_lpaif_map, and
> the newly exposed wsa_lpaif_map from commit "ASoC: qcom: lpass: add
> support for optional WSA interface".
> 
> Because the CDC DMA descriptors advertise SNDRV_PCM_INFO_RESUME, resume
> calls trigger(SNDRV_PCM_TRIGGER_RESUME) without prepare().  After LPASS
> power collapse, LPAIF_DMABASE_REG, LPAIF_DMABUFF_REG, and LPAIF_DMAPER_REG
> stay zeroed in hardware, breaking stream resume and pointer calculations.

WSA is handled like VA and RXTX, so it will work the same way.
If there's something to fix it need to be fixed globally in a separate patchset.

> 
> [ ... ]
> 
>> +	{
>> +		.reg_name = "lpass-rxtx-lpaif",
>> +		.irq_name = "lpass-irq-rxtxif",
>> +		.lpm_type = LPASS_RXTX_CDC_LPM,
>> +		.port_desc = (const struct mi2s_port_desc[]) {
>> +			{ .intf = 0, .id = MI2S_QUATERNARY, },
>> +		},
>> +		.port_desc_count = 1,
>> +	},
>> +	{
>> +		.reg_name = "lpass-va-lpaif",
>> +		.irq_name = "lpass-irq-vaif",
>> +		.lpm_type = LPASS_VA_CDC_LPM,
>> +		.port_desc = (const struct mi2s_port_desc[]) {
>> +			{ .intf = 0, .id = MI2S_QUINARY, },
>> +		},
>> +		.port_desc_count = 1,
>> +	},
> 
> [Severity: High]
> Does enabling any Codec DMA DAI alongside MI2S_QUATERNARY or MI2S_QUINARY
> fail probe with -EBUSY?
> 
> of_lpass_cpu_parse_dai_data() sets drvdata->codec_dma_enable for any
> Codec DMA node (RXTX, VA, or WSA).  asoc_qcom_lpass_cpu_platform_probe()
> then exclusively maps both lpass-rxtx-lpaif and lpass-va-lpaif via
> devm_platform_ioremap_resource_byname().
> 
> lpass_cpu_init_lpaif() then tries to map the same region again for
> MI2S_QUATERNARY or MI2S_QUINARY and fails probe with -EBUSY, even on
> non-conflicting boards such as WSA Codec DMA with MI2S_QUATERNARY.
> 
> asoc_qcom_lpass_platform_register() hits the same -EBUSY conflict by
> requesting lpass-irq-rxtxif and lpass-irq-vaif without IRQF_SHARED
> whenever codec_dma_enable is set.  lpass_platform_allocate_lpm() also
> unconditionally reserves 16 KiB for rxtx_lpm_offset when RXTX is unused.

Yes and the DT config is suposed to be exact and reflect hardware,
you can's have the I2S lines on RXTX and VA and have the WDC and VA DMIC
at the same time since they use the same IO lines.
So this won't happen.

> 
>> +	{
>> +		.reg_name = "lpass-wsa-lpaif",
>> +		.irq_name = "lpass-irq-wsaif",
>> +		.lpm_type = LPASS_RXTX_CDC_LPM,
>> +		.port_desc = (const struct mi2s_port_desc[]) {
>> +			{ .intf = 0, .id = MI2S_SENARY, },
>> +		},
>> +		.port_desc_count = 1,
>> +	},
> 
> [Severity: Medium]
> Can rxtx_cdc_dma_lpm_remain underflow in lpass_platform_allocate_lpm()
> when the DT LPM region is smaller than the Codec DMA reservation?
> 
> In sound/soc/qcom/lpass-platform.c (added in commit "ASoC: qcom: lpass:
> allocate LPM buffer memory to DAIs"), lpass_platform_allocate_lpm()
> subtracts LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2 from the unsigned u32
> rxtx_cdc_dma_lpm_remain (twice when wsa_enable is set) without checking
> that enough space remains:
> 
> sound/soc/qcom/lpass-platform.c:lpass_platform_allocate_lpm() {
> 	...
> 	if (drvdata->codec_dma_enable) {
> 		drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
> 		rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
> 		rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
> 	...
> }
> 
> If the region is undersized, rxtx_cdc_dma_lpm_remain wraps to a large
> positive value, defeating the subsequent LPASS_RXTX_CDC_LPM capacity
> check for SM8650 MI2S ports and causing memremap() and
> io_remap_pfn_range() to map physical addresses beyond the LPM window.

No, VA LPM will only allocate either I2S _or_ VA, never both.

> 
> [Severity: Low]
> Can va_cdc_dma_lpm_remain similarly underflow in
> lpass_platform_allocate_lpm() when drvdata->va_enable is set?
> 
> The subtraction of LPASS_VA_CDC_DMA_LPM_BUFF_SIZE from the unsigned u32
> va_cdc_dma_lpm_remain is also unchecked, so an undersized VA LPM DT
> region wraps around and bypasses the LPASS_VA_CDC_LPM bounds check for
> MI2S_QUINARY, assigning out-of-bounds physical addresses to memremap().

No, VA LPM will only allocate either I2S _or_ VA, never both.

> 
>> +	{
>> +		.reg_name = "lpass-aud-lpaif",
>> +		.irq_name = "lpass-irq-audif",
>> +		.lpm_type = LPASS_RXTX_CDC_LPM,
>> +		.port_desc = (const struct mi2s_port_desc[]) {
>> +			{ .intf = 0, .id = MI2S_SEPTENARY, },
>> +			{ .intf = 1, .id = MI2S_TERTIARY, },
>> +		},
>> +		.port_desc_count = 2,
>> +	},
> 
> [Severity: Medium]
> Can an unchecked memremap() failure for SM8650 LPM MI2S buffers cause a
> NULL pointer dereference in lpass_platform_copy()?
> 
> lpass_platform_prealloc_lpm_mi2s_buffer() (and
> lpass_platform_prealloc_cdc_dma_buffer()) in
> sound/soc/qcom/lpass-platform.c store memremap(buf->addr, buf->bytes,
> MEMREMAP_WC) in buf->area without checking for NULL and return 0.
> 
> Because lpass_component_driver supplies .copy = lpass_platform_copy,
> ALSA's pcm_sanity_check() skips its !runtime->dma_area check, so a
> subsequent PCM read or write passes NULL plus offset to
> copy_from_iter_toio() or copy_to_iter_fromio().

This is a pre-existing issue that need to be fixed in a separate patchset.

> 
> [Severity: High]
> Do the LPM memremap() mappings leak and trigger free_pages_exact() on an
> I/O mapping during PCM teardown?
> 
> lpass_platform_prealloc_lpm_mi2s_buffer() and
> lpass_platform_prealloc_cdc_dma_buffer() set buf->dev.type to
> SNDRV_DMA_TYPE_CONTINUOUS and assign an unmanaged memremap() pointer to
> buf->area, while lpass_component_driver provides no .pcm_free callback.
> 
> On teardown or unbind, snd_pcm_free() -> do_free_pages() hits
> WARN_ON(card->total_pcm_alloc_bytes < bytes) and passes the memremap()
> address to free_pages_exact() instead of memunmap(), leaking the mapping
> and risking page-allocator corruption.

This is a pre-existing issue that need to be fixed in a separate patchset.

> 
> [ ... ]
> 
>> +	.rxtx_wrdma_channel_start	= 5,
>> +	.rxtx_wrdma_channels		= 4,
>> +	.va_wrdma_reg_base		= 0x1a000,
>> +	.va_wrdma_reg_stride		= 0x1000,
>> +	.va_wrdma_channel_start		= 5,
>> +	.va_wrdma_channels		= 3,
>> +	.va_irq_reg_base		= 0x9000,
>> +	.va_irq_reg_stride		= 0x1000,
>> +	.va_irq_ports			= 5,
>> +	.wsa_irq_reg_base		= 0x9000,
>> +	.wsa_irq_reg_stride		= 0x1000,
>> +	.wsa_irq_ports			= 5,
>> +	.wsa_wrdma_reg_base		= 0x1a000,
>> +	.wsa_wrdma_reg_stride		= 0x1000,
>> +	.wsa_wrdma_channel_start	= 5,
>> +	.wsa_wrdma_channels		= 4,
> 
> [Severity: Medium]
> Can these WRDMA channel counts overflow drvdata->rxtx_substream[] and
> drvdata->wsa_substream[]?
> 
> With channel_start = 5 and channels = 4, sm8650_lpass_alloc_dma_channel()
> can allocate channel 8, exceeding LPASS_MAX_CDC_DMA_CHANNELS (8).  Four
> concurrently opened DAI links on LPASS_CDC_DMA_TX3 then write past
> rxtx_substream[7] into va_substream[0] (or wsa_substream[8] into clks).
> 
> In addition, lpass_platform_rxtxif_irq() and lpass_platform_wsaif_irq()
> only iterate up to LPASS_MAX_CDC_DMA_CHANNELS, so interrupts for channel
> 8 would never be serviced.
> 

No this will never happen in practice.

Neil
