Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424169;
	b=tzTsAhdjASCAcaxJeZ98PY/C9edTYfvKIc9S/kvaC9tI5p3jyUZFnSL6ArvUEmQdc3Av
	 f9+2fEx6xaPyxX0NUt0yChGJIugWPHaSuPPV8sIeGbOFSae6pkAXuTequTG4voS2QFM3H
	 MLdGYcihNOB2v9rmIHBqM1+mR4ny424HXaM1tip07cewAj7Fyu40Bb1p/8NWgHgfT2xQM
	 Z5ElGyi+Wi/vEQR7HPVgEAtUJqZyxJjZPpB6wuscXeG9vEAvb9UV+36+8qfJUTQrbK4rV
	 +IEsXYDSyRVSiA6Vi4CE2/+d5LMPvsvw1o+kSJ+5mqPRkliXW7oaKYuLlYfjf/0p2lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
	b=qzsH+hppTdwwJGIUyXqsk7mmHA8iU7XeI5bD9B1VMZDm3BgBuCuLtwElqgwAxtQmw3bZ
	 6h9G/t8scGDqwOmKZW9yQN6X4oi56gp8hkPnT/4EXNm7tk+yhu6730mPl9M+mxeU8jSK9
	 QXW0Kc4ndwbQJpnMvTrQGkRju0k5EVl5N1puetNFmb6vq68fIvjZzPyI9KmIxiWOGddg6
	 CqrFIxhY063m6Xs9AbnYB7aqo1Nw1bkvpuR/h901UFeCPovxNTjnqHQ/Qe4E1h1bMZDg9
	 bf9YG2gA3z6hFf7o2y4OMmk5fRFS5HsUYRTH4pUzKPlBg9lqZ9E4r+RXON8xYx8Ruzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152A5606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152A5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso11472585e9.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 14:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796424167; x=1797028967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=u+Oag4YAkcr18XF0BaFWeYTpY/3IWAq4DmjRvjuREEvCAoqiu3adyYmK0pDvgc80EX
         WMsYOWdC6Bk5F7fZ3FSaCt0VIOQUg5CkSLg82Rnnn1j2WlWnV67vaGlUHhh0uUEpYKwd
         lq0IcZ8eXtkQmz6mxHIrOP8J2lzXupv1NtfqoCMNdKdS9HvFtohJsCg33c7/Z7GP9/8l
         UPE7ZEXMcUK3zstKh0SD7BJN1r2kV+FRhmdOaCvOxwONqpioaSVXZEuo95n8htKPC9Ox
         rj1hZDS58Z3q+QRGrEiBIssRDB75k+4kxgGJD8HA+cwUzRyGulzbUoWPsPtc9osnVK2X
         nfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424167; x=1797028967;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=2JOAEjSyau9h5dFG+2Yeeq3fU3LIgUqKXShogb+rliZjBWfDepdSzKDo1as2GnYlSZ
         0arux38nWFokaNYySW7vPq2aHtrCVEwZpSFMweK11wUwacW86xPGylmjbeHh/ldx9L+s
         qev/VM6MFTnamjGF3SXKjh6GAQ7YqmPcS8kxIyUa3eNY4ZXxBz/gynnGqHk3v4LTaA4J
         EK80L93BjPjk7UK7PDfrV5vT/rNv4RnpsFj+rLCTenTPVH27OMU5PF901N34whvLthYq
         p+xEnLkbd8LIdidU0Zj2YlCMpV4j9BOHCv7vjC9HYnNzrQao5uE+wjkNio25pGNhV+q9
         HNYQ==
X-Forwarded-Encrypted: i=1; AL+hErH8OAOGgMpZWk7M17Lq3VJb85Ohc8N2EtxK+4lrB0ogWb5T638HHXvJj3UZLZ3EP2GCMUpkNL4wTUXz@vger.kernel.org
X-Gm-Message-State: APuU4Z9v9yltZQrdQQBb5i/1dTLarvZFq4UVrmkKaDCNK9tChj5FsS7a
	KoGoFExsIadja1B54szBnP5gIXbFhE6CU0QWjI6wQw+gnZuU+bSx1Y1YQwhO7c+GzVjzi/Zgo4D
	2rOjBzZco8w==
X-Gm-Gg: AZFdTZf6c7GS9z4R/QskIRtEzA6xKirqKzH5A24b0zZE/PoVI2kL4S7dUkAKK1u5OBt
	u94KrsIWI/gQ4xGy3k5SlQECgUs7C8OYYFPXaGBqHC0t80LQVQTU3kdLPa6h9lq1vDujs6iA71N
	oJQYSIf9DT2hVb0rkHzgW2MaqL4U31FWOFGpUQco6xiDlYnVBkNEAPNzxc7XQ2k2w0xmujn2cuH
	nIszCBVFuVYNgR4It0xmOsUF0EbZyPWCFya54Z05SeDtzqoKV4WVtJXlFwiC70RIYRlUXEQ11AW
	F7nk2iwuti9vJVdgL+tr1VncJuTRby1OkYwXR25kfjfHL2OebxCXNmDhpEy3//t7bh/8aM2n4af
	Q9xgpfMakEo+EBlCBdcCJXgQIEU9+CGuOLwp887/nbDpO55unr2NQrU04TmVhZp//yHlTiOM9SW
	iEmwBvevMeJH7tmeLTdGif45/gtor/J5oFITRYvAVfTadZ4qHXsCsIRpnQQwBSEWQAmxtQMiiuk
	c7oElpxGWgws6QSb6XhY8P8UrIl9KLMm/Eue3LfcoxwKdorcDIXFac8J/YftAOZkk1JU1V3GMHS
	Q5kao5tzlixBUXfiBpzcen/k9XP1n9EreMj0k3lZ
X-Received: by 2002:a05:600c:a0c:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bbeb8c97camr67023875e9.16.1796424167408;
        Fri, 04 Dec 2026 14:42:47 -0800 (PST)
Received: from [192.168.0.167] ([51.37.247.239])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm180852025e9.15.2026.12.04.14.42.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:42:46 -0800 (PST)
Message-ID: <ab5b9790-26f7-4cb5-a278-5f54657e36b9@linaro.org>
Date: Fri, 4 Dec 2026 22:42:44 +0000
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
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 13:49, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.
> 
> Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
> Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
> ---
>   drivers/clk/qcom/gcc-msm8953.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
> index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
> --- a/drivers/clk/qcom/gcc-msm8953.c
> +++ b/drivers/clk/qcom/gcc-msm8953.c
> @@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
>   };
>   
>   static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
> -	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
> +	F(100000000, P_GPLL0, 8, 0, 0),
>   	F(200000000, P_GPLL0, 4, 0, 0),
>   	F(266670000, P_GPLL0, 3, 0, 0),
>   	{ }
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
