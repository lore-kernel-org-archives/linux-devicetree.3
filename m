Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311877;
	b=SWyNmQ7NGnqw00gR4vJMo4luX0p9n16wEDfuXt+X0cLuMgsohAsTbmLd8SYyrBg0408P
	 Fj2sa6Jjd5lmAHtmkuRzzkhPIQl47i0w5rN1AvduaE6pf2p4TyUoMZeuXr1rM3QQKnrTZ
	 hjXCfee6LeqpO1l9VspPTESgC8QkUdNzAnxSHotTxSEAyadRS3YcIvN8pKIrwknhtekUX
	 r9r68uDTBo+2TAAltmx/FVOGOZna09caZCLUvYAU9nHOGbZfhJjO6Gjkt8JTKUV5yO5b8
	 QHzFoDENC7SPiFDOekRoMqv4MwK/9poJYFTRzQbi644KbALFPh1OXZB32o9bFxIB4fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=exn6w08qMoqoFd0e9jf/Bkd5N15S5LzYQrCBN3tku00=;
	b=lajgJINaCLFUQ2jFMRLukQWbbqq0eLqcDCULrZBZL3f98HUylQxNrFLfvES155kcSHIG
	 9THrIgH7ATUwIotwA93oXwa1X0oJ6wNe1KXRummh2OcwE0QBtdUsJ0+4aVH3xZoa/T5uM
	 sPef0Ppc+ef9ZoK6dSX5VKHyq62Rc2Li3XkCYBG1SLM5AcuA+8qoN6KwbOpssQwbQlR7Z
	 I/M8IB460MscAatJwYteg5An/mCvDopzcFfjg3CAgUz8j+7wIa09TIHxIUYlc0vP9oZpN
	 cTKEtMQKmhk3irxM6WFsUdeXoqJBZ7Tf5IKj422f7Gg+qc1CzPjJ2Lp6yZCw9P5/w+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BEa3O2R2;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65496606A684
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65496606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BEa3O2R2
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so125538535e9.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311876; x=1796916676; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exn6w08qMoqoFd0e9jf/Bkd5N15S5LzYQrCBN3tku00=;
        b=BEa3O2R27QH8iiR4FSRBln7MGLePGeyw7eawavrMolKffoAJ114BXJsLf0g0dpOxgJ
         nE2guezs8SCsFgejxlLpWjuBm/2SOhKv68h72zNu/hbGvtTqIskl9ovYJ90s9mdqDqum
         R7FTKuzMOM6tc3doiJ0ErUH52d/2obmQ2xPpno6RPC2XxWx6jzZtxuPXhRnFy/mLGX9P
         DuDicSkKVU8efvy+YZeanCH60/zsGhJTmYeEOj0HBJydWXZtjP3yVU5tQdw382q6f0g4
         SMQvYcVvY9jnb0rq/VcGKjhv55hwiSAiTCFz2ww++zOn5ajnJE46Dcf/+N5pUvJf+puR
         PlcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311876; x=1796916676;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exn6w08qMoqoFd0e9jf/Bkd5N15S5LzYQrCBN3tku00=;
        b=MatgyOY8DAd3vX5QBrUI5zOKjFsNY0vC5VO9y2rElhpR23Dcn/dZNgRamQ1b0xwXJH
         s0GtbOzdmhdtY3labDbwpSapM0ACaIJ9VNUmtUXMWWOSd2Q917uxRPPcWonk5e+84blG
         MtastW1gkSFAV4FPnrEiK5/G6enDQabiAdWfc8PVdnfwMy6AB0M6eOl3Eu7mXnp3sLJU
         vTwPt7GCHKqRkOV0/BrdKZp/xqNPVLE8FY+cP+taqf+PcXnDAaTc47eRBAloQulFKgdN
         Hp+cnFw2K0WXuh/iO5W5idjGMVVIZFwnxQ3dvTCPtHdbSnxLaJQ03/XDeQRqiSma8inB
         9dIQ==
X-Forwarded-Encrypted: i=1; AL+hErGVigFEh4HADAsi5DyITBEzpHMQnE94b1+H9J6RezsGV5ZRtATC2ubVfwe/0SIclZt25xeZw+wCCSef@vger.kernel.org
X-Gm-Message-State: APuU4Z9bWACcETTNnt6E6D16c4awiBxyvY9Ni/jWoCk5/MAupPOahot9
	/wzmjO17kQIXjFDxNohxKq8DaZQ4UbxwknhrFW9xzRj3eOEK+YoRUNun2PAq930Wtds=
X-Gm-Gg: AZFdTZd6hlyosgN4XQ1kXv4ioLAf/s4bSpiDyTaBc8VI+3jgkn639udMlzmQljQOTVY
	/qr36yENwOGsBU0w3nP+BYo5lY8mde/sevngQYZvseYT0Rqq1TBRaKUEy6Rxuz9obSelabYRTra
	XJz9VkgHus0w/0uCkaCWug71MBJ1whVda5dV438ZuPK413kk7Bx3tM/VBNdqIDX1O7no4X2JKp1
	5RzNO8NQuQd8tbbROx0PagG2zITbogzaVdpidiOrLvxLLDwJctgZT+/vnfJQ7jryKSiQ++3cDha
	bU3yNq4y0VvBTbxjodtHcw7TLuIZn/I6Yyhu8r0B3/09qqGKNVfuLQizE/heNSFxzVy61ooF19J
	WRhtIurF2zpdXIgEovo2H6wMFujI2Jub+6GC7PaWFzBQNz2E07D80aFzKQ2qxbwdy3kUcsamCZK
	xnateksl83MypxYEIKrXAAe+JfPzfnIuNAnwrHxmG0pyCLvQdJyAQpRVXi3iti3Nw+dJ4wtpCaA
	gF8dhxAvR2QgyG2FAiaI2JKeIv4Fmt/GWMrw2qvahPOKscVkhbVlq/FwQropSkJCCTxL4rQjwIk
	BMjsqucmgu7g54Jv9Kh9Vn+o6GdvTZW5kONQGPEpm9nJOlCa
X-Received: by 2002:a05:600c:19d0:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbc483edc0mr251708035e9.4.1796311875800;
        Thu, 03 Dec 2026 07:31:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe007079fsm89417325e9.15.2026.12.03.07.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:15 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 09/13] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-9-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-9-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.520557412389051118.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8451; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=b6A6TTqc5NZS5/jPLzXt7sXWPOmvVbJej5zOFC6V3pg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZ9lyZXX7fWijq3a9HP0oXXy75KWxTyTfFsWZDf8
 erDRb9ZHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZjIqv8Mf/jN+lyvcLEs95zk
 39GlVr/C+uVEk33V+TwPd/UfUdJi28vwV64uv63TXkXY88sB3v25YZ8q76V5HfNZs/CO2bHExKc
 dbAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.

Martin, you've been the most active meson8 user. Any chance you could try this and
let us know what you think ?

> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/meson8-ddr.c |  33 +++++++--
>  drivers/clk/meson/meson8b.c    | 153 +++++++++++++++++++++++++++++++----------
>  2 files changed, 144 insertions(+), 42 deletions(-)
>
> diff --git a/drivers/clk/meson/meson8-ddr.c b/drivers/clk/meson/meson8-ddr.c
> index 0f93774f7371..4bf40fb86dbe 100644
> --- a/drivers/clk/meson/meson8-ddr.c
> +++ b/drivers/clk/meson/meson8-ddr.c
> @@ -23,6 +23,29 @@
>  #define DDR_CLK_CNTL			0x18
>  #define DDR_CLK_STS			0x1c
>  
> +static struct clk_regmap meson8_ddr_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = AM_DDR_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 1 gives a divisor of 1 and the PLL
> +		 * input is not divided. The hardware keeps this pre-divider
> +		 * at 1, which minimizes the PLL jitter.
> +		 */
> +		.flags	= CLK_DIVIDER_ONE_BASED,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "ddr_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap meson8_ddr_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -35,11 +58,6 @@ static struct clk_regmap meson8_ddr_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = AM_DDR_PLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = AM_DDR_PLL_CNTL,
>  			.shift   = 31,
> @@ -54,8 +72,8 @@ static struct clk_regmap meson8_ddr_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "ddr_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8_ddr_prediv.hw
>  		},
>  		.num_parents = 1,
>  	},
> @@ -79,6 +97,7 @@ static struct clk_regmap meson8_ddr_pll = {
>  };
>  
>  static struct clk_hw *meson8_ddr_hw_clks[] = {
> +	[DDR_CLKID_DDR_PREDIV]		= &meson8_ddr_prediv.hw,
>  	[DDR_CLKID_DDR_PLL_DCO]		= &meson8_ddr_pll_dco.hw,
>  	[DDR_CLKID_DDR_PLL]		= &meson8_ddr_pll.hw,
>  };
> diff --git a/drivers/clk/meson/meson8b.c b/drivers/clk/meson/meson8b.c
> index bc029c6ab622..ae2bab501597 100644
> --- a/drivers/clk/meson/meson8b.c
> +++ b/drivers/clk/meson/meson8b.c
> @@ -119,6 +119,31 @@ static const struct pll_params_table sys_pll_params_table[] = {
>  	{ /* sentinel */ },
>  };
>  
> +static struct clk_regmap meson8b_fixed_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_MPLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 4 gives a divisor of 4.
> +		 * The hardware design sets the division factor of this prescaler
> +		 * to 4 to produce a 2.55G output.
> +		 */
> +		.flags	= CLK_DIVIDER_ONE_BASED,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "fixed_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +			.name = "xtal",
> +			.index = -1,
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap meson8b_fixed_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -131,11 +156,6 @@ static struct clk_regmap meson8b_fixed_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_MPLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_MPLL_CNTL2,
>  			.shift   = 0,
> @@ -155,10 +175,8 @@ static struct clk_regmap meson8b_fixed_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "fixed_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> -			.name = "xtal",
> -			.index = -1,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8b_fixed_prediv.hw
>  		},
>  		.num_parents = 1,
>  	},
> @@ -185,17 +203,42 @@ static struct clk_regmap meson8b_fixed_pll = {
>  	},
>  };
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table meson8b_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap meson8b_hdmi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_VID_PLL_CNTL,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= meson8b_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "hdmi_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +			.index = -1,
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_fixed_factor hdmi_pll_dco_in = {
>  	.mult = 2,
>  	.div = 1,
>  	.hw.init = &(struct clk_init_data){
>  		.name = "hdmi_pll_dco_in",
>  		.ops = &clk_fixed_factor_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> -			.index = -1,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8b_hdmi_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -247,11 +290,6 @@ static struct clk_regmap meson8b_hdmi_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_VID_PLL_CNTL,
> -			.shift   = 10,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_VID_PLL_CNTL2,
>  			.shift   = 0,
> @@ -279,6 +317,7 @@ static struct clk_regmap meson8b_hdmi_pll_dco = {
>  			&hdmi_pll_dco_in.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -318,6 +357,26 @@ static struct clk_regmap meson8b_hdmi_pll_hdmi_out = {
>  	},
>  };
>  
> +static struct clk_regmap meson8b_sys_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_SYS_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		.table	= meson8b_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "sys_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +			.name = "xtal",
> +			.index = -1,
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap meson8b_sys_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -330,11 +389,6 @@ static struct clk_regmap meson8b_sys_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_SYS_PLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = HHI_SYS_PLL_CNTL,
>  			.shift   = 31,
> @@ -350,12 +404,11 @@ static struct clk_regmap meson8b_sys_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "sys_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> -			.name = "xtal",
> -			.index = -1,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8b_sys_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -2035,6 +2088,32 @@ static struct clk_regmap meson8b_mali = {
>  	},
>  };
>  
> +/* The GP PLL needs pre-divider 3 to achieve the target frequency 364Mhz */
> +static const struct clk_div_table meson8b_gp_prediv_div_table[] = {
> +	{ .val = 3, .div = 3 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap meson8m2_gp_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_GP_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		.table	= meson8b_gp_prediv_div_table,

You are going to divide by 3 an extra time with table unmodified

-- 
Jerome

