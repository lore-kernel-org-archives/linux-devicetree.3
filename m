Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404804;
	b=TYoKAyPes7mGz9WgAOydT6NJIdjpVQ6yjvOrEQ94jEK90rIa7G8swpflLZxiVOXbZ+hH
	 +DStbMPDzewH3t3xtYtHPkkMgZFFdWETsmpiLEfI6irIifbKkVEUOXq0IJCezJJbqLOQE
	 skdFbA7Ira3yumbRJG4NnFK2Eqs5SwGj0oHgrKdkM/pskei2mO50rWiUxuFWAUW/TpZny
	 MTq+Ueq71c79QEKXbNsp4e5dU9Tx/1QPKvgcF8m2GNb7w3qRyaVXRH+UdJgWYTXop5SxG
	 MFjG0J08T1p2WuAUNbROi4aOro4HPnJ1KnWX1Lm7fI8B6Fcxr9EBHMYXQeQnzB4gXoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
	b=EAzqZ7coMW7I+A1gHhWUiImDLR6dnvHzjKzryGqFj0sSgss+82QL/3UDyTu8vE+CUcpW
	 HiQLuSmO4/ZeIzyVwh6t4ZjIArpVi2+IbcMVsRdmleERtfYs4uKqA8ZEwCqsatP+gQewL
	 izR+0SJJRch7iD0fUP0nA1htzvpAkYLJIbb15bTwyIL2rLRMRLQC269KLyVW1C306zj+b
	 jZYOIGOcgw1moeHqr4ifn3RfiF5NYrYEpBcjbncLSqG6vIMYx9ksao1nNXK9Qsw7YAZyy
	 RnGWd2ABEiG/BFQxshBQzUQOsl2pHssViLkPbxQ74UN32XorZsCitCFuEzk8ROjrz6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PcFHP9CW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86918606A33B
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 17:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86918606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PcFHP9CW
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so1271029a12.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 09:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404802; cv=none;
        d=google.com; s=arc-20260327;
        b=Z8Y56i5/nyRQoQwlJEw2ix2+57Uj/PvWyTXHSZWQ+ySDpjU+4C7klm+9f38/eQ0f+U
         434RUqh9EjkdkeyJ+JFBh1/GJXMsuStaW2B6o0fUS6i2VduNkFWbpuVghiH2kOOWyBHl
         3EmKnn2jDsuLMRt79XCU9h5QPr111DvtSleWvE+/SqP8D/za3vFpnj7v7WlYLwLRGJHe
         30vrGKMFoCiOTF6TUQn3TfMb5pmXrLFQpDMkXQWajjdNGTHxYFyxUmFo2SOQsS3UjgBW
         sst89hr6jI0DLyx1zx5BlxVVBOR0U8fexiPsqNAim+WaKjPVXHn8jcYmC/DHuG762zCq
         yqjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        fh=9UEog4mbvH8LuZ4nJpYyVH6QltGvF+FpTGpb6j9lu6U=;
        b=lA1P8oOdsHhHOpskk9UyI7jhJQ4H/bFVsjM91fG44M44UTVQHExXD2LDZUhYG836hS
         2hJhnOquY4NYh4XWdqXxDrhOgjgqUt42/Ou3AxwniNgxT/rw+nrBzFeoDCT58EgRFt34
         kL2PPsNktHpbFh4qESFE7AJ111uRMgsjXyMaWYfsvtVBapRe0EcveOrLgmxlbNcHcigL
         AsODTSLAhLex+eII3SREseYfL60zt+We6EZSIreigpjRZVpb0FXp55IowV+3V16HVd5q
         BKt+smGk47rEeDNH+ysAFktA/0qm6oV4GfZKamjd/QpDg9K8oLOCcxrQW1ZSaIh2FGST
         rYJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796404802; x=1797009602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=PcFHP9CWj2NP1iKplgqqmg6tdWOuhxKkvccsQZPVt2flZld7n5DWcViqYpyVx67r6i
         QxDqZqhhj8AKJfh5T3K1z88nCHAEJkW37wkZJXrDof9X2jXfIQJZIo8XvxJ/gOSeSDcv
         ZssTFaxURjJf9IHXkBdAvEQd/wqCfazufCv7ynwOI6kwOQCK5Ds4/LJrRtn7dl2YGP8M
         RzEkjVxh0snsA4IZZGGusN98hePbmo0qDnB/ZnuOm5Zn4A2UfvojXtKva+P6eqfnDbQl
         wj1E9nkl59NWdGiYoKC2NYp2i8ge9W84CSv1p6uYHzV/tg1lo7IpwQa07P7775GjlEv8
         lVMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404802; x=1797009602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=SEvUl+JmNdF7eo7kjZwxbWDNiEv1LcV8owo54e0yYY4Y+hE17ynVHcYSAyWEZl9nN9
         qGeIKPoNQYo5mi7cUcB5sS3LOuWjOV+K0F3ecDUQj19CJmM6VccE5hkp9msAV473ZbH1
         jZ+GdrCfC9tuz2+u1g1BKI1VXHd+/7tIMT2qvNv1P3r2MsFdNl+F08RreEnXT1vgojSQ
         cPijkYZs3Y7I7EUMNfgpbyYgeYqweB2okuHyjQQGR+rvoOCQRxNiAyuDVy2mRkRB/pwD
         GiW9ebFbSzXDJfglm2z3nTDo7IIZLDaP9v6taDPZYizMC+b1S6eGUBaSS6DovHjj5hka
         r3zg==
X-Forwarded-Encrypted: i=1; AL+hErGM3HdUrJbfURyBpAIoht0RqMyuhixkR3Y/zrhovwt4oV4nN6h4hJGEM57WVHdk5CXkRSIk7oWe145N@vger.kernel.org
X-Gm-Message-State: APuU4Z/8IbsYkeDafTc4D3lLe9ls260amDejp6TVPCjdqEGatGlIcotg
	ApeVM6agfk1op3bjxzy55DvIx+DeDIsqsvgx61xaX6dJvKkdbuiKzz3uupPq2iE5HquAq0JeO4r
	2Y+pKs9S7xvgtS0+sQd3fgb1tEuyfiloGZcJXCmRS2A==
X-Gm-Gg: AZFdTZfvkwT7YKvCxVGXd8iMWsChuC2X5qlGFphWfdfR95OIOFUe1JVfXesjK4wxv+B
	3ENcIWvkUwvJyzibjIIwUkvbcQpC+ye4rqFRHn8JVXJ95dSw7thh+ZajhPW0H+8l4GAhrpnxerQ
	bZNFTUGlniE3UZ0iIr3EVM/O8wJ6H3k5YejkljpswoAYJFSgTJ07dI9YtrZw9TPFwCRUKpXIYrf
	tfGuaz+yq2ElcZmRYPtuOfD8v1oP3qPM8w3APfVTSqif+ZPoYyh96Kvf4Icp6uNyehZCm7Fg+/j
	wNe5STIEOD2qze+o7uPdPdgtuZ6lBk4vLVZ6uWzNHWvoc9eJNJP7B+ZdGchfEmSuTn0+hSa5sQ5
	bIqAVfkrrSzP3XA1vkZfQQQKRtTJAYRs/W5HoxYYBW7J2WHvY/6SH+imQDW84YBNEAyXJfoJ0
X-Received: by 2002:a05:6402:5d2:b0:6bb:db98:d963 with SMTP id
 4fb4d7f45d1cf-6bcc135670emr1763122a12.7.1796404801861; Fri, 04 Dec 2026
 09:20:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203145336epcas5p15df887955fa75c8fa2d41fc0790703e2@epcas5p1.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-10-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-10-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 17:19:49 +0000
X-Gm-Features: Aa3M54qIf3opMFUC4rRDRHP3-Ml8ORH5OAmPCN9xbzyzS2Cg7yE2FM6VlA-Qf4I
Message-ID: <CADrjBPpt+LngE_8VKbHHeGuDi9wQB7tBBfVc7bbUHos=j8fh1w@mail.gmail.com>
Subject: Re: [PATCH v4 09/14] clk: samsung: exynos8855: add block hsi clock support
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"

Hi Raghav,

On Thu, 3 Dec 2026 at 15:12, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> Register compatible and cmu_info data to support clocks.
> CMU_HSI, this provides clocks for HSI
>
> Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---
[..]

> +static const struct samsung_gate_clock hsi_gate_clks[] __initconst = {
> +       GATE(CLK_GOUT_HSI_CMU_HSI_PCLK, "gout_hsi_cmu_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_CMU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

This patch doesn't seem to follow consistent name mangling. The above
gate looks consistent with gs101,  in that "ipclkport" was dropped
from CLK_GOUT_HSI_CMU_HSI_PCLK and gout_hsi_cmu_hsi_pclk.

> +       GATE(CLK_GOUT_HSI_SYSREG_HSI_PCLK, "gout_hsi_sysreg_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SYSREG_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI, "gout_ufs_embd_aclk_hsi",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_d_tzpc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

However, "ipclkport" is present here and in many of the other gates.
Can you please make the name mangling consistent throughout the
driver?

I prefer following gs101 and drop ipclkport part (leaving it only for
the register offset macro).

Thanks,

Peter.

> +       GATE(CLK_GOUT_HSI_ECU_HSI_IPCLKPORT_PCLK, "gout_hsi_ecu_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_ECU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            "gout_hsi_gpio_hsi_ufs_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_aclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_pmmu0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2PC_HSI_IPCLKPORT_PCLK, "gout_hsi_s2pc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2PC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_SPC_HSI_IPCLKPORT_PCLK, "gout_hsi_spc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            "gout_hsi_ufs_embd_ipclkport_i_fmp_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI, "gout_ufs_embd_unipro_hsi",
> +            "mout_clkcmu_hsi_ufs_embd_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_CLK_UNIPRO,
> +            21, 0, 0),
> +};
> +
> +static const struct samsung_cmu_info hsi_cmu_info __initconst = {
> +       .mux_clks               = hsi_mux_clks,
> +       .nr_mux_clks            = ARRAY_SIZE(hsi_mux_clks),
> +       .gate_clks              = hsi_gate_clks,
> +       .nr_gate_clks           = ARRAY_SIZE(hsi_gate_clks),
> +       .nr_clk_ids             = CLKS_NR_HSI,
> +       .clk_regs               = hsi_clk_regs,
> +       .nr_clk_regs            = ARRAY_SIZE(hsi_clk_regs),
> +       .sysreg_clk_regs        = dcrg_memclk_sysreg,
> +       .nr_sysreg_clk_regs     = ARRAY_SIZE(dcrg_memclk_sysreg),
> +       .clk_name               = "bus",
> +       .auto_clock_gate        = true,
> +       .gate_dbg_offset        = EXYNOS8855_HSI_GATE_DBG_OFFSET,
> +       .option_offset          = CMU_HSI_CONTROLLER_OPTION0_CMU_CTRL,
> +       .drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
> +       .memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
> +};
> +
>  static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>  {
>         const struct samsung_cmu_info *info;
> @@ -2344,6 +2516,9 @@ static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>
>  static const struct of_device_id exynos8855_cmu_of_match[] = {
>         {
> +               .compatible = "samsung,exynos8855-cmu-hsi",
> +               .data = &hsi_cmu_info,
> +       }, {
>                 .compatible = "samsung,exynos8855-cmu-peric",
>                 .data = &peric_cmu_info
>         }, {
> --
> 2.34.1
>
