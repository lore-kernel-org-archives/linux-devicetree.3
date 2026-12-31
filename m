Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721340;
	b=S6B6GbiuLvd83VeKduvqc98J9Ex7AIqHPEboiFx5uvtaPZXhtkwyGcma3qeHuMHhkN2V
	 RtDaBC8P1O5yHwzgkpY/BcMFXZc/Q8H0uJWpVu6TT8OFBhvFIQYfabwHzNUUjErIUCzuI
	 OzpcEer0Hfije0ZyoJAU//abt2JKBZsOki57QoyRLk+cGHWIC4WTxNbrvL2UP2NYnbUZ9
	 mgZ3M8CX0mQVtMAnOx0RlfTXCprxHCEGS2CEXuEiLTTWXHIwBWjwROU7zu90uHMjudWcF
	 54CuunR/1O/liNmCJqEXQErYC2NKbTa8iEqDIc9c7C7DKo760zFnzC9w3NBrS/mHkKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EZBhT/SH+NlWJLw0l6ZRJaC4KCdEnrb+H7bGfTmmsVg=;
	b=ui5iLEcbFPOtZq2hligI6/ffIh+QXtS6Ubg/y/iicmpQUkICqeq8FVbaiMfYG4NUS8Pq
	 cXATEx3LhoinoT0oDvXgjubH6rjdVZ62Wi9laCYhMTE2dLqoyklptLoLnSG6dtNxQ0Wg3
	 YcLXV7VPo8hrNZTezogFAd23Itp3QYXjGk9gcqbBHwEvjtuDPcqFpNFu+yeapA5TFd4bs
	 LLQ0mt0YakFFUhBeKUCtDp7eCa/f0W1MJPP8sBWs5c17UlA+uy3/fj4GA2GC/W6RjTdAK
	 y2tXKmyWYmWtI7rjG8A5tl0f3xwgtcZ46PkR3rDcK3cL2ePOpIdUeYe2iR5FBM40ifw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0peaMxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF71D606A31F;
	Thu, 31 Dec 2026 12:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0peaMxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543DF1F000DA;
	Thu, 31 Dec 2026 12:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721339;
	bh=EZBhT/SH+NlWJLw0l6ZRJaC4KCdEnrb+H7bGfTmmsVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g0peaMxPXYZlGP0yjnlt5W9KR4DUMB9jOoVueejzDvX5q7BBs/8RR6WAyiKln5LXx
	 YMMfFeLR3fljhnVcaF8/ETe21Eusfx1a1XGAxmXg4wT2rASqw8mXntdXCckvbGg1gU
	 YdEgv7HAmaV9R0Pvj9JBY2TdoaxnEUdJl9+BWCCEtBn7yR6nWLsjUP3o00SoSXG0q4
	 Bb8kg8AXukZ3djYRCJ+Y9iA4odlkM2MmioiWj4eh/O+2RavnP8cYFRRqHMwPb9YO37
	 IyTPkUjM1vXDdjZtHYxGm0sFjU24KNiT2Kskv4jxOVO6lyzLPb1Dj7s22aNrKNIX9j
	 ZpnxqIYyZUudQ==
Message-ID: <sashiko-outbox-293938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/4] mmc: sdhci-msm: Rectify DLL programming sequence
 for SDCC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Monish Chunara" <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-sdhci_dll_presets-v8-4-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
 <20261231-sdhci_dll_presets-v8-4-e74ed06bbc97@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:48:58 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] mmc: sdhci-msm: dll_config_2 preset ignored in
  sdhci_msm_dll_init()
- [Medium] mmc: sdhci-msm: hardcoded 50-60us DLL wait under-waits below
  160MHz
- [Medium] mmc: sdhci-msm: CORE_DLL_EN not masked when loading preset
  during reset
- [Medium] mmc: sdhci-msm: sub-100MHz rejection and late error exit in
  sdhci_msm_dll_init()
- [Low] mmc: sdhci-msm: missing core_major and offset checks in
  sdhci_msm_dll_init()
- [Low] mmc: sdhci-msm: unused DLL_CONFIG_3_POR_VAL macro duplicates
  existing define
- [Low] mmc: sdhci-msm: in-place clear breaks CORE_CLK_PWRSAVE restore
  in DLL init
- [Low] mmc: sdhci-msm: unguarded division by xo_clk in
  sdhci_msm_dll_init()
--

commit 4348f609604a921cec0db972917a0e8f0b14f373
Author: Monish Chunara <monish.chunara@oss.qualcomm.com>

mmc: sdhci-msm: Rectify DLL programming sequence for SDCC

This commit adds sdhci_msm_dll_init() to program the artanis DLL using
per-mode presets from qcom,dll-presets and wires it into the DLL
initialization and HS400 calibration paths.

> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 3e7bca2635169..4755cd1110015 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c

[ ... ]

> @@ -119,7 +120,7 @@
>  #define CORE_PWRSAVE_DLL	BIT(3)
> =20
>  #define DDR_CONFIG_POR_VAL	0x80040873
> -
> +#define DLL_CONFIG_3_POR_VAL	0x10
> =20
>  #define INVALID_TUNING_PHASE	-1
>  #define SDHCI_MSM_MIN_CLOCK	400000

[Severity: Low]
Is DLL_CONFIG_3_POR_VAL used anywhere?  It has no references in
sdhci-msm.c and duplicates the existing DLL_CONFIG_3_HIGH_FREQ_VAL
definition (0x10).

[ ... ]

> @@ -813,6 +820,184 @@ static int msm_init_cm_dll(struct sdhci_host *host)
>  	return 0;
>  }
> =20
> +/* Initialize the DLL (Programmable Delay Line) */
> +static int sdhci_msm_dll_init(struct sdhci_host *host, enum mode index)
> +{

[ ... ]

> +	/*
> +	 * Configure DLL_CONFIG_3 and USER_CTRL
> +	 * (Only applicable for 7FF projects).
> +	 */
> +	if (msm_host->core_minor >=3D SDHCI_MSM_MIN_V_7FF) {
> +		writel_relaxed(msm_host->dll[index].dll_config_3,
> +			       ioaddr + msm_offset->core_dll_config_3);
> +		writel_relaxed(msm_host->dll[index].dll_usr_ctl,
> +			       ioaddr + msm_offset->core_dll_usr_ctl);
> +	}
> +
> +	/*
> +	 * Set DDR_CONFIG since step 7 is setting TEST_CTRL that can be skipped.
> +	 */
> +	ddr_cfg_offset =3D msm_host->updated_ddr_cfg ? msm_offset->core_ddr_con=
fig
> +					: msm_offset->core_ddr_config_old;
> +
> +	config =3D msm_host->dll[index].ddr_config;
> +	writel_relaxed(config, ioaddr + ddr_cfg_offset);

[Severity: Low]
Should this check core_major and validate the register offsets before
writing?

Checking only core_minor >=3D SDHCI_MSM_MIN_V_7FF skips core_dll_config_3
and core_dll_usr_ctl on a future controller with core_major > 1 and
core_minor < 0x6e, leaving msm_host->core_major unused.

In addition, sdhci_msm_mci_offset leaves core_dll_config_3 and
core_dll_usr_ctl at 0, and sdhci_msm_v5_offset leaves core_ddr_config_old
at 0, which is selected whenever updated_ddr_cfg is false (including
core_major > 1).  Writing to an unpopulated offset targets ioaddr + 0
(SDHCI_DMA_ADDRESS).

> +	/* Set DLL_CONFIG_2 */
> +	if (msm_host->use_14lpp_dll_reset && !IS_ERR_OR_NULL(msm_host->xo_clk))=
 {
> +		u32 mclk_freq;
> +		int cycle_cnt;
> +
> +		cycle_cnt =3D readl_relaxed(ioaddr +
> +				msm_offset->core_dll_config_2)
> +				& CORE_FLL_CYCLE_CNT ? 8 : 4;
> +
> +		mclk_freq =3D DIV_ROUND_CLOSEST_ULL(dll_clock * cycle_cnt, xo_clk);

[Severity: Low]
Can DIV_ROUND_CLOSEST_ULL() divide by zero if
clk_get_rate(msm_host->xo_clk) returns 0?

sdhci_msm_probe() acquires xo_clk without enabling it or verifying a
non-zero rate, and this block re-checks !IS_ERR_OR_NULL(msm_host->xo_clk)
instead of xo_clk.  On a zero-rate or orphan clock, do_div() executes
with a zero divisor while holding host->lock with IRQs disabled; guarding
this block with xo_clk avoids it.

> +		if (dll_clock < 100000000) {
> +			dev_err(mmc_dev(mmc), "Non standard clk freq =3D%lu\n",
> +				dll_clock);
> +			rc =3D -EINVAL;
> +			goto out;
> +		}

[Severity: Medium]
Does rejecting dll_clock < 100000000 here break valid SDR50 tuning and
leave the DLL in reset on error?

sdhci_msm_is_tuning_needed() allows tuning for MMC_TIMING_UHS_SDR50
whenever SDHCI_SDR50_NEEDS_TUNING is set regardless of clock rate, so an
SDR50 card running below 100 MHz (such as the 50 MHz OPP on SM8650 SDC2)
fails here with -EINVAL.

Because this check runs after clearing CORE_CK_OUT_EN, setting
CORE_DLL_CLOCK_DISABLE, and asserting CORE_DLL_RST | CORE_DLL_PDN,
jumping to out leaves the DLL powered down, clock-disabled, and held in
reset.  Validating dll_clock (and xo_clk !=3D 0 before the division above)
before modifying DLL registers avoids leaving the hardware in a broken
state.

> +		config =3D readl_relaxed(ioaddr + msm_offset->core_dll_config_2);
> +		config =3D (config & ~GENMASK(17, 10)) |
> +				FIELD_PREP(GENMASK(17, 10), mclk_freq);
> +		writel_relaxed(config, ioaddr + msm_offset->core_dll_config_2);
> +
> +		/* wait for 5us before enabling DLL clock */
> +		udelay(5);
> +	}

[Severity: Medium]
Why is msm_host->dll[index].dll_config_2 never programmed into
core_dll_config_2?

qcom,dll-presets provides five register values per mode including
DLL_CONFIG_2, which is parsed into msm_host->dll[index].dll_config_2 but
has no readers anywhere in sdhci-msm.c.

Instead, sdhci_msm_dll_init() only read-modify-writes the existing
hardware register, leaving board- and mode-specific fields such as
CORE_FLL_CYCLE_CNT and stale bits like CORE_DDR_CAL_EN (set in
sdhci_msm_cm_dll_sdc4_calibration()) untouched.

> +	/*
> +	 * Program the DLL_CONFIG preset while keeping the DLL in reset and
> +	 * power down. Keep CK_OUT_EN cleared; it is set only after the DLL
> +	 * has been running for 8000 input clock cycles.
> +	 */
> +	config =3D msm_host->dll[index].dll_config & ~CORE_CK_OUT_EN;
> +	config |=3D CORE_DLL_RST | CORE_DLL_PDN;
> +	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);

[Severity: Medium]
Should CORE_DLL_EN also be masked out here alongside CORE_CK_OUT_EN?

Existing Qualcomm DTS dll-config values (such as 0x0007642c in
qdu1000.dtsi and sm8650.dtsi) have BIT(16) (CORE_DLL_EN) set.

Without clearing CORE_DLL_EN here, it is asserted while CORE_DLL_RST,
CORE_DLL_PDN, and CORE_DLL_CLOCK_DISABLE are active, violating the
power-up sequence and making the later CORE_DLL_EN write a no-op.

[ ... ]

> +	/*
> +	 * Wait for 8000 input clock. Here we calculate the
> +	 * delay from fixed clock freq 192MHz, which turns out 42us.
> +	 */
> +	spin_unlock_irqrestore(&host->lock, flags);
> +	usleep_range(50, 60);
> +	spin_lock_irqsave(&host->lock, flags);
> +
> +	/* Set CK_OUT_EN bit to 1. */
> +	config |=3D CORE_CK_OUT_EN;
> +	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);

[Severity: Medium]
Does usleep_range(50, 60) wait long enough for 8000 input clock cycles
when dll_clock is below 160 MHz?

At 100 MHz (for example, the 100 MHz OPP on SM8650 SDC2 in SDR50 mode),
8000 cycles take 80 us, so waking after 50 us asserts CORE_CK_OUT_EN
early and risks DLL lock timeouts or unstable sampling.

Computing the delay from dll_clock (e.g., DIV_ROUND_UP_ULL(8000ULL *
USEC_PER_SEC, dll_clock)) would satisfy the 8000-cycle requirement across
all supported frequencies.

[ ... ]

> +out:
> +	if (core_vendor_spec & CORE_CLK_PWRSAVE) {
> +		/* Reenable PWRSAVE as needed */
> +		config =3D readl_relaxed(ioaddr + msm_offset->core_vendor_spec);
> +		config |=3D CORE_CLK_PWRSAVE;
> +		writel_relaxed(config, ioaddr + msm_offset->core_vendor_spec);
> +	}
> +
> +	spin_unlock_irqrestore(&host->lock, flags);
> +	return rc;
> +}

[Severity: Low]
Can this CORE_CLK_PWRSAVE restore branch ever execute?

Earlier in sdhci_msm_dll_init(), core_vendor_spec &=3D ~CORE_CLK_PWRSAVE
clears the bit in place, so core_vendor_spec & CORE_CLK_PWRSAVE is always
false here and PWRSAVE is left disabled if it was enabled on entry.
Writing core_vendor_spec & ~CORE_CLK_PWRSAVE without modifying the saved
variable preserves the original bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-sdhci_dll_=
presets-v8-0-e74ed06bbc97@oss.qualcomm.com?part=3D4
