Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283609;
	b=vwOZQYyBIU9b9ef4VoBVnTE2eXHiLFyUVmCI/faxyQiOQI7tyW6wY/XPMW7kUK2GTWf8
	 QF3TEpjuSnq89QytIn8EGmlsAjQHw/+ojSVbkRogxxh7II/WuBdgdVqwfs4Ww4UPMdLeH
	 fdYVKzGCUhWxCWlMAlIQM+zFp/FI18hcDxUfrXP1zeAnqbVYPftdMCzCyy5WE4Usobca9
	 H7OqpH5vY6/dbF97z/rMthGs8QZuIHrhIssOo+eTW90jaoo+aE3kjl2eSb7SMtHnjLGpQ
	 ExuTtGFNDqJCXj85scepBnXlxfCLx7IockGxVnWV2FcyR7QOpq+7LhrQX/RCzQsO/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T4HQHMgdeW8wVsDai/FkK4yb+fCxOWxgJXeam0rZzG8=;
	b=WAuJp/M0DW24y/IG5yvt9f7QpNXxWd5nUSpiOPLpJX5cdIV9zCAqGhwBr9NjK+vq9tWP
	 karVLIgiwOLGaWZk9oB9O2GZitfr4TBBEUQrkuCLYGkkqAzKV64GDWcv/Gbf5/RGWcxzY
	 OglyV8wew+n6hApWYR15/JLS1xSVvAEFp+CnYablqsUucxoRAC2Sd7SuMmWAg/2eTQ8W0
	 IirLY6FeQxcYfiHfEnL0+jBI4RkpdyN9Ht/OlQBAbUU9oeJAPLAyW9DBYgdlPxFQQxg2y
	 Rhx9SI9o8v0LqMtn+2ibqYNcapV03RLW3OwihnK4wrKZiz1FrNq5IT1NLGDctyQzmFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU78sKr7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9143E606A31F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9143E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU78sKr7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso868095e9.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283608; x=1797888408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T4HQHMgdeW8wVsDai/FkK4yb+fCxOWxgJXeam0rZzG8=;
        b=OU78sKr7gmHFknohGAdUmc9upOp6RLAxwPxz//umqIXNLgnOEk7JYq6K6w06KS+arc
         Ee1AsHkZd4/lufluEMXDlqleGi1ayZbHJluhLCOHsV/KlCqVhBb4HacRG622jl6gmGmZ
         Zi4SLUWfy+r+Ol3N/gcMRnvAbmVXeseqyF82FuGmZB60pIdIT7/I/3uometJMOR24+UQ
         nTC4HVKXgfJHUBflKkBdWQALLV8YgRZCxRAuBAzVnM2JO4wFtv+mYVs7ArMg5HZU3c5o
         cFvOOcZc2SZYyCoxY8cUfxaiIqQMnxVGH+YuXrS8qtxHSdglUj7xkprE6UFylEww7WhB
         fV+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283608; x=1797888408;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T4HQHMgdeW8wVsDai/FkK4yb+fCxOWxgJXeam0rZzG8=;
        b=DrYQE5lBq5zDrLUjOCRGd87ey2y3oe7xYEssyWrwFm8r61jLgxR88OBeLqYb5lpvB1
         YDypIAbuLUZHoC276cI/5bP0Wgf1ea02peSE7Epwtx6OFsX1iqJqdA1ZvyKMl2SmNe8A
         wMTdJpAnx+4lyw4mM2ogWMyJUQhNrh0It5D7+npOCLQpaQBavFWlLsl0UzfjbMiiVjZk
         3MzitOLRTDnIgov0GH/1Kqv9VFkz+Da0rVe9sTyBrKHwDw/etqyWqKaGS07owLFDKNhA
         M46rf3EM6P2aLm2e2pyryOoJ/3yS9a+NmzZk8tjpNX9eqnI4uAN9t3GitAxxaWn52lAa
         m+TA==
X-Forwarded-Encrypted: i=1; AL+hErFMFEMsEy9gc/E4wr3Na41JLhTEcto4e2wYf1Opp4QZS/GojO1nwmOl/vd7IlBcGRh7oawsjCDdFzez@vger.kernel.org
X-Gm-Message-State: APuU4Z8aYLZCPwsl955xqoNJxz58HXtQDYnIYAy/0vG4Drk+ZdFWFwkf
	n2eLyZ8LBJ9x9ZNyAvlpVg6jXXDywNO78kHdHtYm0bcAbm3jiybTC5Y=
X-Gm-Gg: AZFdTZewjzGebrBpWZW0BaTfQgOAD4UYncduYl3icXAA4731Z4BKJWIg/stqLLePuvd
	6iWG6hjk7UPPCoxAsclt2t1oXTK4TsBftrxGb/KR1CZYf2tx/SxsIBep9tSHbzNEEcAywPARf6n
	jnhZyMDyO32UNroTmbdZXxHCyp9kFJTfMtg+nC4/HYE4xYOOgXWFumQhwlKB2B+ruX9YUP2aw/k
	dki75ih7fPExGgmRW5j5Ray8sIQY4Z+Wtq1EB8usZD1dwCMasAvGySc6DvnEgFJ4LNr6heyWfl9
	LlUwWFu8tLwyFQFbtc1X4pYmBm1TzCF59n+vhZ5g85hVvXR1xZlNSat65HVuu4mb0Xo5EopTT72
	TzQ/z+HHNBfnYbw7OXCiACgcgQ7vL/qbsDEwpV5UOJudt8HT12D49aL0UUbPcG8Sak3korLrVDo
	gaEgvQy6Blpn16Bb7Snb0S0sBBuph+mgrTZ+2HNSDz5Sg8wSa6hijeLrUhsRd1TjYVcK+Tbi7/I
	yyBo/UUyRrHf31k3Ao/U7K+wOZws5aF7CQee0C84X3SRrH2pE455daXDSH6rIipRAfuPH17dYcP
	tVgy78te2XmwtLlv9BN1ihBgUv9Db8IAc/EKOoZeQjxT8yLCgutkEQR3wAdMaA/x3GTJ+Q==
X-Received: by 2002:a05:600c:8b55:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bd81fab14cmr79466555e9.20.1797283607825;
        Mon, 14 Dec 2026 13:26:47 -0800 (PST)
Received: from gm-5411 ([94.32.51.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm906045e9.14.2026.12.14.13.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:26:47 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: sashiko-bot@kernel.org
Cc: conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	robh@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Mon, 14 Dec 2026 22:26:35 +0100
Message-ID: <20261214212635.149556-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-269313@kernel.org>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com> <20261214183334.133780-3-gianfranco.mariotti94@gmail.com> <sashiko-outbox-269313@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 06:54:48PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Is it safe to power down and reprogram CPLL while CLK_CPLL_MODE in
> CRU_MODE_CON00 is still in normal PLL mode?
>
> On RK628F, CLK_CPLL_MODE resets to 1 and rk628_cru_init() leaves it in
> normal mode, so powering down CPLL here can glitch or halt CPLL-sourced
> clocks (and stall I2C/APB access if pclk_logic runs on CPLL).  For the
> same Rockchip PLL layout, rockchip_rk3036_pll_set_params() switches the
> PLL to slow mode before changing parameters and restores normal mode only
> after PLL_LOCK asserts.
>
> In addition, regmap_write() to the non-hiword-masked CRU_CPLL_CON2
> overwrites bits 31:24 instead of updating only PLL_FRAC_MASK with
> regmap_update_bits().  Also, PLL_PD(1) is written before the divider
> search loop, so if no divider matches, the function still programs
> fbdiv = 0 and clears PLL_PD instead of aborting before touching hardware.

pclk_logic is clocked from GPLL, not CPLL, and Rockchip's rk628_cru.c
reprograms CPLL without touching CRU_MODE_CON00. Moving PLL_PD(1) after
the divider loop and masking CRU_CPLL_CON2 with PLL_FRAC_MASK makes
sense though.

> [Severity: Medium]
> Does rk628f_hdmirx_phy_write() need to wait for the internal I2CM transfer
> to complete before returning?
>
> Writing 1 to HDMI_RX_I2CM_PHYG3_OPERATION starts an asynchronous I2C
> master transaction to the Gen3 PHY.  Without polling for completion (as
> dw_hdmi_phy_i2c_write() does), back-to-back calls or the immediate
> GRF_SW_HDMIRXPHY_CRTL write in rk628f_hdmirx_phy_power_on() can overtake
> an in-flight transfer on a fast host I2C bus and leave the HDMI RX PHY
> misconfigured.

This is the same sequence as hdmirx_phy_write() in Rockchip's driver,
which doesn't poll either. Each register write already goes over the
external 400 kHz I2C bus (~300 us for the three writes), so the internal
PHYG3 access finishes long before the next I2C transaction arrives.

> [Severity: Medium]
> Should the RK628F YCbCr path also set SW_Y2R_EN(1) and clear SW_R2Y_EN(0)
> in GRF_CSC_CTRL_CON?
>
> GRF_CSC_CTRL_CON is hiword-masked, and the RGB path in this function
> explicitly clears SW_R2Y_EN(0), SW_Y2R_EN(0), and SW_FROM_CSC_MATRIX_EN(0).
> Because this write omits bits 0 and 4, SW_Y2R_EN remains 0 after reset or
> after an RGB mode, which can leave YCbCr-to-RGB conversion bypassed and
> produce wrong colors on LVDS output.

SW_Y2R_EN and SW_R2Y_EN are only used for the fixed CSC on RK628D. On
RK628F, SW_FROM_CSC_MATRIX_EN(1) enables the programmable 13-bit matrix
instead (see rk628_post_process.c in Rockchip's 6.12 tree).

> [Severity: High]
> Can unbinding the I2C device while the bridge is attached cause a
> use-after-free of regmap and the other devm-managed resources?
>
> struct rk628 is allocated via devm_drm_bridge_alloc(), so it stays alive
> while attached to an encoder after I2C unbind.  However, regmap, supplies,
> ref_clk, reset_gpio, and rk628_power_off_action() are tied to the I2C
> device devres.  devm_drm_bridge_add() only calls drm_bridge_remove() on
> unbind rather than drm_bridge_unplug(), and the atomic bridge callbacks do
> not guard hardware access with drm_bridge_enter()/drm_bridge_exit():

Most I2C bridge drivers currently just use devm_drm_bridge_add(),
though I can switch to drm_bridge_add() + drm_bridge_unplug() on remove
and guard the hardware callbacks with drm_bridge_enter()/exit() if
preferred by the maintainers.

I'll address the remaining findings in v3.

Best regards,
Gianfranco
