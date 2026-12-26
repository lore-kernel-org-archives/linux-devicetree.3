Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314664;
	b=tjZpEGSBzOYF1amVwu05m6k0tXv51VGLqxITwHUAJtEctWEpnyhcyh/+aoYpd24VZZKB
	 P96MxmcsRAHinreZ+JOPyNkxABAbW9Z/79mOHnBdY3K4Z0UufF8EU4qgFjiZj9KGfHIR2
	 tMo3X46k2BS1QCTYGf+SFC5f41jtubtBNCpKX1G+pOGFJ/7g++7pJF94BVdxv7hI8r+E3
	 /loTwVE5grNE0YaVLJZZpYYVNPlvROPPGwhXEIaWd74igGiI8Wj0JaBV6gpV3JLY9DKZF
	 eSB90p3gWDtcNzGm68JNePMjVJPwLFEpWq2GmaPTfBFp7LiStk133/FZpUW5JiwnUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=09UvTBFCZLnlHH9SS0zWuVkFkDSFfHRQNL9r0IKf7Uk=;
	b=evYXnZQycbfbvqGIQbBBh6lqxgh85o+0Fxd2c7CYUQkUkU7KSimiapEvHpGjx91L6Y/j
	 18G/Bm7o8i+TSAo1rWO3ZJYLILH0MlXoPgvIG94G/6KMtLpF2jgqjf5TgDjPyDSQLk7yM
	 FcK5BXVlzHRczv7zxJRE8xrpl/te2yVgLKQaVbdbSWWfRFMQ28R3M+5tv8/3qNCh3mB+o
	 N6DQRcThCtmjNzJzdiyCgoYU11YkA9D6H9yhOeDRzJgCYADe5dWISNeOz4WPg2XMIjfdO
	 SHqIAml23chr/kydyGqDFBFPrO3TsrxU67lhDp3fdBMQ3jWoOc2sLuZKwJOgPsVMEag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8h2EfFJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D6E606A31A;
	Sat, 26 Dec 2026 19:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8h2EfFJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A13F1F000D9;
	Sat, 26 Dec 2026 19:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314663;
	bh=09UvTBFCZLnlHH9SS0zWuVkFkDSFfHRQNL9r0IKf7Uk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8h2EfFJKU2GwMz7D9dZTiOvFAB6xVixadQkg1VJ4cdxLMak/J4i/Lrc2W6LNcKlS
	 XldWU8uhrOUJl+BCgq4PYVY83bCuaIoXi2hicn1nPyKzvh6bjd/ae0dAedatMpSZ2a
	 6cNtly+ybgPHpGCWw+YAgLdzcbdN2c/6h8fru/zxHlm/D71YUTDTRl7f78VPYLDg5k
	 RJtTNtpmcq63VrXE80+R5hcJ68c23UoVmvHRMQSs7laQjbDCONNDknLGzhlgTAifI9
	 1w3X5Z2MceRy1JcphGraJyY3Z1dz8GYIcZRaFSS2a10hAusX5ltBq4FNsH3neVbgcl
	 cSaYMf7TtQtCw==
Message-ID: <sashiko-outbox-289221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/5] mmc: sdhci-msm: Rectify DLL programming sequence
 for SDCC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Monish Chunara" <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-sdhci_dll_presets-v7-4-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-4-d1dce62f3ddd@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 19:51:02 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] mmc: sdhci-msm: sleeping readl_relaxed_poll_timeout() under
  host->lock
- [High] mmc: sdhci-msm: raw dll_config write clobbers DLL reset/PDN
  before 52us wait
- [High] mmc: sdhci-msm: HS400 tuning selects HS200_DLL_PRESET instead
  of HS400
- [Medium] mmc: sdhci-msm: parsed dll_config_2 preset is never
  programmed to hardware
- [Medium] mmc: sdhci-msm: unchecked xo_clk division and sub-100MHz
  rejection in DLL init
- [Medium] mmc: sdhci-msm: hardcoded 50-60us wait in
  sdhci_msm_dll_init() fails <160MHz
- [Low] mmc: sdhci-msm: missing core_major and offset checks in
  sdhci_msm_dll_init()
- [Low] mmc: sdhci-msm: in-place clear breaks CORE_CLK_PWRSAVE restore
  in DLL init
- [Low] mmc: sdhci-msm: unused DLL_CONFIG_3_POR_VAL macro duplicates
  existing define
--

commit 72363bf2f82546536d8bb5bd706abb30e1a648bc
Author: Sachin Gupta <quic_sachgupt@quicinc.com>

mmc: sdhci-msm: Rectify DLL programming sequence for SDCC

This commit adds sdhci_msm_dll_init() to implement the artanis DLL
programming sequence using the per-mode presets parsed from
qcom,dll-presets, and routes DLL initialization and HS400 calibration
through it on hosts with the artanis DLL.

> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 3e7bca2635169..fa90dd3d5c995 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c

[ ... ]

> @@ -119,7 +120,7 @@
>  #define CORE_PWRSAVE_DLL	BIT(3)
> =20
>  #define DDR_CONFIG_POR_VAL	0x80040873
> -
> +#define DLL_CONFIG_3_POR_VAL	0x10

[Severity: Low]
DLL_CONFIG_3_POR_VAL is unused anywhere in the driver and duplicates the
existing DLL_CONFIG_3_HIGH_FREQ_VAL define (0x10).  Can it be dropped?

[ ... ]

> @@ -813,6 +819,176 @@ static int msm_init_cm_dll(struct sdhci_host *host)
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

[Severity: Low]
Should this version check also inspect msm_host->core_major and verify the
register offsets are non-zero?

All other version checks in sdhci_msm_probe() check core_major alongside
core_minor, and msm_host->core_major currently has no readers.  Checking
only core_minor will skip programming these registers on a future revision
with core_major > 1 and core_minor < 0x6e, and if qcom,dll-presets is ever
used with sdhci_msm_mci_offset (where core_dll_config_3 and
core_dll_usr_ctl are 0), these writes would hit offset 0
(SDHCI_DMA_ADDRESS).

[ ... ]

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
> +
> +		if (dll_clock < 100000000) {
> +			dev_err(mmc_dev(mmc), "Non standard clk freq =3D%lu\n",
> +				dll_clock);
> +			rc =3D -EINVAL;
> +			goto out;
> +		}

[Severity: Medium]
Can this DIV_ROUND_CLOSEST_ULL() divide by zero if clk_get_rate() returns
0 for msm_host->xo_clk?

In addition, rejecting dll_clock < 100000000 with -EINVAL will fail valid
SDR50 tuning and runtime DLL restore paths whenever actual_clock is below
100 MHz, because sdhci_msm_is_tuning_needed() enables tuning for SDR50
regardless of frequency.  This check also runs after the DLL has already
been put into reset, power-down, and clock-disabled state, so jumping to
out leaves the DLL disabled instead of validating the clock before
touching hardware registers.

> +		config =3D readl_relaxed(ioaddr + msm_offset->core_dll_config_2);
> +		config =3D (config & ~GENMASK(17, 10)) |
> +				FIELD_PREP(GENMASK(17, 10), mclk_freq);
> +		writel_relaxed(config, ioaddr + msm_offset->core_dll_config_2);
> +
> +		/* wait for 5us before enabling DLL clock */
> +		udelay(5);
> +	}

[Severity: Medium]
Why is msm_host->dll[index].dll_config_2 never written to
core_dll_config_2?

qcom,dll-presets defines DLL_CONFIG_2 as the second entry of each preset
and parses it into msm_host->dll[index].dll_config_2, but
sdhci_msm_dll_init() only reads and patches the existing hardware register
(including deriving cycle_cnt from whatever CORE_FLL_CYCLE_CNT bit was
already in hardware).  Any board- or mode-specific DLL_CONFIG_2 setting
from DT is silently ignored, and stale bootloader bits are left behind.

> +	config =3D msm_host->dll[index].dll_config;
> +	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
> +
> +	/* Wait for 52us */
> +	spin_unlock_irqrestore(&host->lock, flags);
> +	usleep_range(60, 70);
> +	spin_lock_irqsave(&host->lock, flags);
> +
> +	/*
> +	 * Write 0 to DLL_RST bit of DLL_CONFIG register
> +	 * and Write 0 to DLL_PDN bit of DLL_CONFIG register.
> +	 */
> +	config &=3D ~CORE_DLL_RST;
> +	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
> +
> +	config &=3D ~CORE_DLL_PDN;
> +	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
> +	/* Write 1 to DLL_RST bit of DLL_CONFIG register */
> +	config |=3D CORE_DLL_RST;
> +	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
> +
> +	/* Write 0 to DLL_RST bit of DLL_CONFIG register */
> +	config &=3D ~CORE_DLL_RST;
> +	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);

[Severity: High]
Does writing the raw msm_host->dll[index].dll_config preset here clobber
CORE_DLL_RST and CORE_DLL_PDN before the 52us wait and prematurely enable
the DLL?

In the QDU1000 presets (0x000f64ec and 0x0007642c), CORE_DLL_RST and
CORE_DLL_PDN are clear while CORE_DLL_EN and CORE_CK_OUT_EN are set.
Writing that value directly clears reset and power-down and turns on
DLL_EN and CK_OUT_EN while CORE_DLL_CLOCK_DISABLE is still asserted,
making the subsequent clear of CORE_DLL_RST and CORE_DLL_PDN a no-op and
pulsing CORE_DLL_RST while DLL_EN and CK_OUT_EN are already enabled.

Also, both here and after the second usleep_range(), the code modifies
and writes back the local config variable after dropping and reacquiring
host->lock instead of re-reading core_dll_config.

[ ... ]

> +	/*
> +	 * Wait for 8000 input clock. Here we calculate the
> +	 * delay from fixed clock freq 192MHz, which turns out 42us.
> +	 */
> +	spin_unlock_irqrestore(&host->lock, flags);
> +	usleep_range(50, 60);
> +	spin_lock_irqsave(&host->lock, flags);

[Severity: Medium]
Will this hardcoded 50-60us sleep finish before 8000 input clock cycles
have elapsed whenever dll_clock is below 160 MHz?

For example, SDR50 at 100 MHz (such as SM8650 SDC2's 100 MHz OPP) needs
80us for 8000 cycles, so asserting CORE_CK_OUT_EN after 50us risks DLL
lock timeouts or unstable sampling.  Deriving the delay from dll_clock
(e.g. DIV_ROUND_UP_ULL(8000ULL * USEC_PER_SEC, dll_clock)) would cover
all supported frequencies.

> +	/* Set CK_OUT_EN bit to 1. */
> +	config |=3D CORE_CK_OUT_EN;
> +	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
> +
> +	/*
> +	 * Wait until DLL_LOCK bit of DLL_STATUS register
> +	 * becomes '1'.
> +	 */
> +	rc =3D readl_relaxed_poll_timeout(ioaddr +
> +					msm_offset->core_dll_status,
> +					dll_lock,
> +					dll_lock & CORE_DLL_LOCK,
> +					10,
> +					100);

[Severity: High]
Can readl_relaxed_poll_timeout() sleep here while host->lock is held with
interrupts disabled?

With a non-zero delay_us (10), readl_relaxed_poll_timeout() invokes
might_sleep_if() unconditionally and sleeps via usleep_range() between
polls, triggering a sleeping-in-atomic-context bug on every DLL init.
Using readl_relaxed_poll_timeout_atomic() or dropping host->lock around
the poll would avoid this.

[ ... ]

> +out:
> +	if (core_vendor_spec & CORE_CLK_PWRSAVE) {
> +		/* Reenable PWRSAVE as needed */
> +		config =3D readl_relaxed(ioaddr + msm_offset->core_vendor_spec);
> +		config |=3D CORE_CLK_PWRSAVE;
> +		writel_relaxed(config, ioaddr + msm_offset->core_vendor_spec);
> +	}

[Severity: Low]
Can this CORE_CLK_PWRSAVE restore ever run?

At the start of sdhci_msm_dll_init(), CORE_CLK_PWRSAVE is cleared in-place
in core_vendor_spec, so this condition is always false and PWRSAVE will
never be re-enabled if it was set before DLL initialization.

[ ... ]

> @@ -935,6 +1111,21 @@ static void sdhci_msm_hc_select_mode(struct sdhci_h=
ost *host)
>  		msm_hc_select_default(host);
>  }
> =20
> +static int sdhci_msm_initialize_dll(struct sdhci_host *host)
> +{
> +	struct sdhci_pltfm_host *pltfm_host =3D sdhci_priv(host);
> +	struct sdhci_msm_host *msm_host =3D sdhci_pltfm_priv(pltfm_host);
> +
> +	if (!msm_host->artanis_dll)
> +		return msm_init_cm_dll(host);
> +
> +	if (host->mmc->ios.timing =3D=3D MMC_TIMING_UHS_SDR104 ||
> +	    host->mmc->ios.timing =3D=3D MMC_TIMING_MMC_HS400)
> +		return sdhci_msm_dll_init(host, HS400_DLL_PRESET);
> +
> +	return sdhci_msm_dll_init(host, HS200_DLL_PRESET);
> +}

[Severity: High]
Will HS400 tuning select HS200_DLL_PRESET here instead of
HS400_DLL_PRESET?

During eMMC HS400 tuning (mmc_hs200_tuning() -> prepare_hs400_tuning() ->
sdhci_msm_execute_tuning()), ios.timing is still MMC_TIMING_MMC_HS200.
sdhci_msm_execute_tuning() switches the controller to HS400 MCLK/2 mode
and clears SDHCI_HS400_TUNING before calling sdhci_msm_initialize_dll()
(and before any retry), so tuning runs with HS200_DLL_PRESET and the
resulting saved_tuning_phase is then reused with HS400_DLL_PRESET during
sdhci_msm_hs400_dll_calibration().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-sdhci_dll_=
presets-v7-0-d1dce62f3ddd@oss.qualcomm.com?part=3D4
