Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125072;
	b=Dl1+OChz6Cc4P4MAQxWUEt6wFrhpD8hWUTPnPfl6kNHhWWtORuB4h5ILbEtgd34z620T
	 X0tHZOjK3TKvfe/Pspm9I+1hRhF/ptgn8M8oUXva/OUdDLdPOnxEQ5xhtqbN3ywjQXZuk
	 3Oo3atgW//QU279BSFD7gRZcRipGJAn/hDh0/xuJDAJd41VaCtpxKjlzgvZHPjoVHM9FJ
	 jEfHTntzK5jm3mzL1jU5iOVXooNrNJ3Xu+VHTIHvEB0FPn4VESw/57WtfhLrnpKE5lWgg
	 RW0sTEdLMYbl8qZrsAHwkk/gi7HGyebkYQT4/fVsFYSdX4O/su3upYBl/GakvpMoRAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
	b=5jEE8NX6qN9YAxlBIXrNdZ0E0ELv+r2Qc10R8aI2QoXIpmfdfpl3gOSWB+ESF1wXByg5
	 6QgOM0UpXyptr6q39HXJTDNa1xjut31wehHlz5MEkdZvG8tGnAd5Bdr1aYNIDyxhJZ/pe
	 aRVI0oPcDNlFoazL5Zyv8aDXkFGM+Pg5dAJKPu3/dybFMw5Avtz4MYfaMKtsFSa+dQPYC
	 tAkcWmZsFXTa+WGNif4I0YZCJ2OQdSEhJJ89Ol1nfvO49V/7/3RDZCffK+kE+WHGPOyX2
	 fH7ZbMtmaHP3a6nvwwTXCVNMitJ+07haF9O/HzzaTTzBNzVbvGbGoXGJDAtUuOwZTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=baqqsZxM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909BD606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 909BD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=baqqsZxM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so7409205f8f.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796125070; x=1796729870; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
        b=baqqsZxMuHPtvHzTLAZ3PlMD5gKTqLC1bispYoadlNYdw/h0OiABKjOOr0h5BE9hFK
         cVQ2TbgcpDjLtVhc004uitpoagZDYdNgZ1ubAD0EOZ31wuBmCwlmk5sQjbhnriG8b+XM
         EapmuHO0fZZFBX5Adjas9f0DWXb/VMoYxrvcK0yR+TkKz4mFSnC5aznmkyyA9NTvk+xh
         Of+cdCEgDUAhpXtykgY9LO3qitVOAM2LfvuwqnCBAHiqbKWWcsQ65D9Vkc+YSD7DoWpM
         DABtGinHh4/ccxfBcVbGp18GpkxQpKDk5chct6jzJrlstXqTQLv9CGoKy1293lujEEZf
         A21g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125070; x=1796729870;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
        b=mwKkprw/7+tPwh4YmmyUeTvf8xE3TNaWr6+SzoKQpcCzgJSU8uPgm1mGqjLt/MWzZ6
         n/3jsXlXSC23LkaMH92bdJp8MfXr7Cp4HxN9+dhx3uMCI1Ln/PJ+dtL+7xfLFLV2WC9K
         V0Xzt2I5j1/lcnB8dkoApRbLpy11IBWFz3mxbFYqqR74ozupluhETArSXEzJ6INV+d7M
         Z6NssH+ygHZjrA8NISVL1Mqr6ZIKuO/QHlRobMXNUp7Cq6xIdIx0zZuXl3xQRPpH9IuK
         r/UPdvUjWbmkmCeZqVg8wnyVy1HMCst01iG7zIzY0p+NhQHDzVpsCjiIcFFshfVfLU5J
         iseg==
X-Forwarded-Encrypted: i=1; AL+hErEI4iU4e/WmNW4890XCLv2ZF51BVgcWOs0ejhrgGRq40S2vLt0JZvhUHfhMsecMsOtbmE6+YQSdoZwZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+myQdrPG73vNQdP61VhaJ5RBdMWSFtkQ8Q8VQd6QWVNRpXElMy
	1ip4tituFoT9pxE3jBut0GppRXZXilGCBy06SNj5VBugOnIOb53gL4mlwJ35LYO7His=
X-Gm-Gg: AZFdTZdyPH+rSz/0hE9kQ7YdLcux5zShn8ig+kPwK5ylJwUjghohFJigFIS48YCTXCU
	+LsjeIG5tzmZ8Yj4NSz5T+Pq6iS1/sHOITXlv/MPxseozXcbvX/ZKU/n2fLkzPovAz8vkRd+4Sr
	H3I/KMnpNAaIHy8sNKCmjtBBfiKUVgW405BsgZvWWl8QA8va0VYXEaed5yoWr4t1HflLmCiXk3q
	na8HJZVm4BA3+DQIM+cPAOZApR9AeGNsdCnkJJE/2E3My2k2/5iL2hMBBVzzkmzIH3vmCSN5zn4
	Maf4g+AaLnNAP/GwHtmumOXNCnEsjVuZt2A2rlrwcAhh0GN5Iuos6AiFt5stP6YPFmjEGp9CC/h
	2/DGx3LsXS782xvJvOx8EoZUaTR+LCSZHf75joq9YqwIr1aNz6uLBpTALJ1gVAxxNwLD9znMY9E
	Fu1BdnIeV64yJZpi7arcLo6a9YxYJz/5fNoLoSW9AXbP16qlw+Atf+ohJs47FqAW+3DUTGkGtZN
	PLrmUSJn8ZfjQqW6CMVoGbh2RVYFZYjDpGeF3I2SMU5/B++4orUKN4XFcr2z5rQZIiYyfne3ifo
	wh3VDN23+cononD971K/6FnzwADesh9cwK8zGhDu4GDK76DTrSdT3WgXUfk1Y+nS1uhjoJOHosf
	0esTmv61ldV4=
X-Received: by 2002:a05:6000:61d:b0:4bf:6241:aac2 with SMTP id ffacd0b85a97d-4bf6241ad61mr29725325f8f.33.1796125069825;
        Tue, 01 Dec 2026 03:37:49 -0800 (PST)
Received: from macbook (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm72427405f8f.16.2026.12.01.03.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:37:49 -0800 (PST)
Date: Tue, 1 Dec 2026 12:37:44 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: jian.hu@amlogic.com
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH RFC RFT v3 11/13] clk: meson: s7: Model the PLL
 pre-divider as a divider clock
Message-ID: <aw6wbLqTpp1mrPf0@macbook>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-11-f85a4460fd80@amlogic.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-meson_refactor_n-v3-11-f85a4460fd80@amlogic.com>

On Tue, Dec 01, 2026 at 16:56:24 +0100, Jian Hu via B4 Relay wrote:
> From: Jian Hu <jian.hu@amlogic.com>
> 
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/s7-pll.c | 33 ++++++++++++++++++++++++++-------
>  1 file changed, 26 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/clk/meson/s7-pll.c b/drivers/clk/meson/s7-pll.c
> index 5b115c3ff35e..0387c25082ac 100644
> --- a/drivers/clk/meson/s7-pll.c
> +++ b/drivers/clk/meson/s7-pll.c
> @@ -38,6 +38,29 @@
>  #define HDMIPLL_CTRL3			0x1cc
>  #define HDMIPLL_STS			0x1dc
>  
> +static struct clk_regmap s7_fixed_pll_prediv = {
> +	.data = &(struct clk_regmap_div_data) {
> +		.offset = FIXPLL_CTRL0,
> +		.shift	= 11,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 1 gives a divisor of 1 and the PLL
> +		 * input is not divided. The hardware keeps this pre-divider
> +		 * at 1, which minimizes the PLL jitter.
> +		 */

Nit: the firmware runs the fixed PLL with N=3 (FIXPLL_CTRL0 =
0x92091bf4), so fixed_pll_prediv is 8 MHz here. The clock is read-only,
so I'd just drop that sentence. With that:

Tested-by: Carlo Caione <ccaione@baylibre.com> # S7 BH201

Thanks!

--
Carlo Caione
