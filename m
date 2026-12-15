Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375421;
	b=X8vzaZSfvVnXnkQYYqz6c/GDweKGBqKNRolCqy7mXrfZIDJNz7u4zQKnLIVwYndHFGIF
	 YCupnzUvD1itUM8VIl8Z4HB8TL6x5AlqIl6gb22ia6yCmG1sr0nS68Yy41cT54J4R44Li
	 zuLCEYS7MB0QW+u0+j1Szxb5Mh+BAW6ednnvNF42MTo0AhJm1l9mTRvEzWmC32yjruF7x
	 ZH58sRUKmu5ZLv9hfKjGpLSSi2Yhb9o1kDdbedPVJaC52aAa/mOmHUs5y2Miko2HEeyxL
	 pl1Gs/3EAQpE884Sgl68eLBqLkL1BnB3JIYlFazNUsr8jOmnODgpuTpmLZ/bjGUW+Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CHtNHDNBDiA1mmgLuf2YS2K+Oxp+IVrWi6SnMndeRQM=;
	b=hfEyTJ3QOqpblGCa9vFAdmMMQgRhl6/3z2dN6BT0dbEW8Hkp1Trgr3NjrTF9FDTLPgUY
	 aN43RicqcitZyR72YmmGnDjJ8880/ePZJKSKf/AwvuDR0av/O8kLXwMcOjqU2Dkl+2U+p
	 AmeK3QpHrqCNjmFrfAQjJbEMbfFNEyNVfPvlRd+Oa00L2qk7sOtSEdTzyZiCmY7C1OzJq
	 aoxF0JNaSkabQDbn+Q3xaFPvzOCErANyiL/aLkwLrsUjdy6RhZphJdKVueHJAa4wQQtYs
	 44bK/17mCZ61XvrPrpI0ZTHsCKOZMe3IscYmC92UG4JnJsIwfEQhj+YZHQ9/gG1wnnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y++NIyMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045E4606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y++NIyMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75AD81F00936;
	Tue, 15 Dec 2026 22:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375420;
	bh=CHtNHDNBDiA1mmgLuf2YS2K+Oxp+IVrWi6SnMndeRQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y++NIyMIrWh9UotX7z0xP8PxdBZ05UtYDUq5MVol/+RtYgqCYDOAt3HlOjn7EjQWB
	 UxnxNHwPqX7uzUxN5pJO432YpqutT0UZnNbZ6DbluPMq4zhNmBcowNXrGoD1yhU7ul
	 u0UZ5QrmSVizgpeDkOyMndpns+6kOF7dARbAFHj8gr4OVE998YHctXzqyH+MPYleOm
	 aLRNv/+ISdKhQT6gHcVUoUu89N9cRbz38sQAexgJAvFMRvlh2HQ8vWANhMrnniB1ch
	 rQP/XIcxfKjPHMiuFHKvmWikeZyAmi7zzvM6WYjiQauzEm1eXdrRG3OlOkKKGg1P9p
	 zvdJZ+1zaPaKA==
Message-ID: <sashiko-outbox-271555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] mmc: meson-gx: support HS400 on the T7
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215224031.292008-3-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
 <20261215224031.292008-3-tanure@linux.com>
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
Date: Tue, 15 Dec 2026 22:56:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mmc: meson-gx: meson_mmc_set_hs400() modifies SD_EMMC_CLOCK
  while ungated
- [Low] mmc: meson-gx: unlocked SD_EMMC_IRQ_EN RMW and IRQ_EN_CMD_SETUP
  clobber
--

commit caefb8fa816a25ec406fa672d1354887546231cc
Author: Lucas Tanure <tanure@linux.com>

mmc: meson-gx: support HS400 on the T7

This commit enables eMMC HS400 mode on the Amlogic T7 by configuring the
data strobe, clock phase, and TX delay registers and adding HS400 data
strobe shift tuning.

> diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-=
mmc.c
> index d2b9b5df9596c..9c5ace8475862 100644
> --- a/drivers/mmc/host/meson-gx-mmc.c
> +++ b/drivers/mmc/host/meson-gx-mmc.c

[ ... ]

> @@ -575,6 +583,89 @@ static int meson_mmc_resampling_tuning(struct mmc_ho=
st *mmc, u32 opcode)
>  	return -EIO;
>  }
> =20
> +static void meson_mmc_set_hs400(struct meson_host *host, bool enable)
> +{
> +	u32 val;

[ ... ]

> +	val =3D readl(host->regs + SD_EMMC_IRQ_EN);
> +	if (enable)
> +		val |=3D IRQ_EN_CMD_SETUP;
> +	else
> +		val &=3D ~IRQ_EN_CMD_SETUP;
> +	writel(val, host->regs + SD_EMMC_IRQ_EN);

[Severity: Low]
Can this unlocked read-modify-write of SD_EMMC_IRQ_EN race with
meson_mmc_irq() and lose updates to IRQ_SDIO or IRQ_EN_CMD_SETUP?

All other runtime updates to SD_EMMC_IRQ_EN go through
__meson_mmc_enable_sdio_irq() under host->lock, including from hardirq
context in meson_mmc_irq() whenever MMC_CAP_SDIO_IRQ is set:

meson_mmc_set_hs400()
  val =3D readl(SD_EMMC_IRQ_EN)
  <hardirq>
    meson_mmc_irq()
      spin_lock(&host->lock)
      __meson_mmc_enable_sdio_irq(..., 0)
        writel(IRQ_EN_MASK, SD_EMMC_IRQ_EN)  <-- clears IRQ_EN_CMD_SETUP
      spin_unlock(&host->lock)
  writel(val | IRQ_EN_CMD_SETUP, SD_EMMC_IRQ_EN)  <-- clobbers IRQ_SDIO

Even without the race, __meson_mmc_enable_sdio_irq() writes IRQ_EN_MASK
directly instead of preserving other bits, so a T7 host with both
cap-sdio-irq and HS400 enabled loses IRQ_EN_CMD_SETUP when IRQ_SDIO
fires.

Taking host->lock with spin_lock_irqsave() here and having
__meson_mmc_enable_sdio_irq() update only IRQ_SDIO would fix both.

[ ... ]

> +	val =3D readl(host->regs + SD_EMMC_CLOCK);
> +	val &=3D ~(CLK_CORE_PHASE_MASK | CLK_TX_DELAY_MASK(host));
> +	if (enable) {
> +		val |=3D FIELD_PREP(CLK_CORE_PHASE_MASK, CLK_PHASE_0);
> +		val |=3D CLK_HS400_TX_DELAY << __ffs(CLK_TX_DELAY_MASK(host));
> +	} else {
> +		val |=3D FIELD_PREP(CLK_CORE_PHASE_MASK, CLK_PHASE_180);
> +	}
> +	writel(val, host->regs + SD_EMMC_CLOCK);

[Severity: Medium]
Can writing CLK_CORE_PHASE_MASK and CLK_TX_DELAY_MASK in SD_EMMC_CLOCK
here glitch the bus clock?

meson_mmc_set_ios() calls meson_mmc_check_resampling() before
meson_mmc_prepare_ios_clock(), so meson_mmc_set_hs400() flips the core
clock phase by 180 degrees and jumps the TX delay between 0 and 16 while
the clock is still running.

The same happens in reverse during retuning: mmc_hs400_to_hs200() lowers
the clock to 52 MHz before switching timing to MMC_TIMING_MMC_DDR52, at
which point host->ddr and host->req_rate are unchanged and
meson_mmc_clk_set() bails out without gating the clock at all.

Such glitches on a live clock risk command or CRC errors during HS400
entry and retuning downgrades.  Updating the HS400 clock settings inside
meson_mmc_clk_set() while the clock is gated and CFG_STOP_CLOCK is set,
and checking host->hs400 in its early-return condition, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215224031.2920=
08-1-tanure@linux.com?part=3D2
