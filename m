Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692176;
	b=mey+ycan9qjBu4AuKXPs/Tv2TXxaSCuD9BbrXPtPHrDUSeT1u4MbRWgJcvMXlNFiO4fP
	 fG7bG3Fsd9ve7m8R1Bv/TCwlh03IAfUHjXnG3slWrQsxOcsqVHdMy7O334Lkwb/OwdHbY
	 OWdWstaw3O2bi6981YoZ1xA35Wz404AzdqVboJAMTqxMuOairx7b6O/g2FdJj3afhptTe
	 TW2Yu1UplE0KyoAfRlb7pm8umACxDQMDHqbIdz3oRC+s6VNlP2xCp4JgKuE7a9BEnzxTG
	 qhudTXK1r/PJqWXzSDcy/U0WzwTV2QqI2IYz2DWla6fUGK0hIliTbNs94DkhLXDuUWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Y8LZUaTrwJGPbSsx3eraBy7zjiHKOQMIOxUCt/B/HQ=;
	b=FLzeGAnfVSnvhLNvpsLXIfiEMxMBD53OnXOyt+BCTzpOUhwlr/f9uLsZw1Ng90i1gFyl
	 TXmAP0fwA9FXBTUXa5WGwnTWcVscmP9bxdBdJMt247g7MOaYwcfXVs69/hDHJ17HjjbuT
	 chPRbYcdrkcdn6DHbAJN1j4DfRJaAz38WfwgPzAqVGbU/sZMjxe0CEszNK93QmNwyJkjj
	 4VZYjFJW7muWOIYpcktgjLitTw+kQ15xDRYT7WnfI6KWS9/T3Ee17Tpnhfo5HivMtdu1h
	 1EWmjGoSlYJu2GqioxxTV+EKhAFN4bg5Lf3DnsPypGK7ovM0fBWBMK20Hik0TVmp0fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HN+F099g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120E2606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HN+F099g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCAFD1F000DA;
	Thu, 31 Dec 2026 04:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798692175;
	bh=3Y8LZUaTrwJGPbSsx3eraBy7zjiHKOQMIOxUCt/B/HQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HN+F099g+Hm1G/2R0eXM1sWDoILx0H+hvtqfCqEK0v+CrZJ3Y70bbAwyw/h+hev5Q
	 X7PiEsOmgH4VyKd/Vj9wgJxu4maP2L9XG2nbJgXunDRAqk0qZPRFCIYJDErqtgbFXJ
	 BRKhs2240rvBWSKRi9rBBFW4BjHgP9zamTlUYa6i064FC4SAtiCe6/6PF5VCoj4lXg
	 DmEHdyUcX4jrxnIIbTfJ/AepPjHm/c1HS6vO5zcouKmBrRmEpZR7e0vDT0hdQv9llI
	 9N6hOCuUeE0PPBG89VtJiOQBS4d14VyNqcWzcwnSE+QduiZXVr0GaPnqzlWbh2Rf5s
	 BF1cLZ2/oxauw==
Message-ID: <sashiko-outbox-293586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 09/19] spi: cadence-quadspi: add PHY tuning support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261231042344.2052320-10-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
 <20261231042344.2052320-10-s-k6@ti.com>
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
Date: Thu, 31 Dec 2026 04:42:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] spi: cadence-quadspi: PHY helpers write registers while
  enabled or busy
- [Low] spi: cadence-quadspi: wrong PHY pattern offset for nested
  fixed-partitions
- [Low] spi: cadence-quadspi: leak internal -EAGAIN sentinel from
  execute_tuning()
- [Low] spi: cadence-quadspi: cqspi_set_dll() sets RESYNC before DLL
  reset/lock
--

commit 0f605b72de40fec328f6c48939f52d1bc71a7cac
Author: Santhosh Kumar K <s-k6@ti.com>

spi: cadence-quadspi: add PHY tuning support

This commit adds delay-line PHY calibration support for AM654-based Cadence
OSPI controllers via the spi-mem execute_tuning callback, covering both 2D
DDR and 1D SDR delay sweeps using a 128-byte tuning pattern.

> diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-=
quadspi.c
> index ad9fb6f40b675..b85a36a11d4dd 100644
> --- a/drivers/spi/spi-cadence-quadspi.c
> +++ b/drivers/spi/spi-cadence-quadspi.c

[ ... ]

> @@ -914,6 +1008,78 @@ static void cqspi_controller_enable(struct cqspi_st=
 *cqspi, bool enable)
>  	writel(reg, reg_base + CQSPI_REG_CONFIG);
>  }
> =20
> +static void cqspi_set_dll(void __iomem *reg_base, u8 rx_dll, u8 tx_dll)
> +{
> +	unsigned int reg;
> +
> +	reg =3D readl(reg_base + CQSPI_REG_PHY_CONFIG);
> +	reg &=3D ~((CQSPI_REG_PHY_CONFIG_RX_DEL_MASK
> +		  << CQSPI_REG_PHY_CONFIG_RX_DEL_LSB) |
> +		 (CQSPI_REG_PHY_CONFIG_TX_DEL_MASK
> +		  << CQSPI_REG_PHY_CONFIG_TX_DEL_LSB));
> +	reg |=3D ((rx_dll & CQSPI_REG_PHY_CONFIG_RX_DEL_MASK)
> +		<< CQSPI_REG_PHY_CONFIG_RX_DEL_LSB) |
> +	       ((tx_dll & CQSPI_REG_PHY_CONFIG_TX_DEL_MASK)
> +		<< CQSPI_REG_PHY_CONFIG_TX_DEL_LSB) |
> +	       CQSPI_REG_PHY_CONFIG_RESYNC;
> +	writel(reg, reg_base + CQSPI_REG_PHY_CONFIG);
> +}
> +
> +static int cqspi_resync_dll(struct cqspi_st *cqspi, u8 rx_dll, u8 tx_dll)
> +{
> +	void __iomem *reg_base =3D cqspi->iobase;
> +	unsigned int reg;
> +	int ret;
> +
> +	ret =3D cqspi_wait_idle(cqspi);
> +	if (ret)
> +		return ret;
> +
> +	reg =3D readl(reg_base + CQSPI_REG_CONFIG);
> +	reg &=3D ~CQSPI_REG_CONFIG_ENABLE_MASK;
> +	writel(reg, reg_base + CQSPI_REG_CONFIG);
> +
> +	cqspi_set_dll(reg_base, rx_dll, tx_dll);
> +
> +	reg =3D readl(reg_base + CQSPI_REG_PHY_CONFIG);
> +	reg &=3D ~(CQSPI_REG_PHY_CONFIG_DLL_RESET | CQSPI_REG_PHY_CONFIG_RESYNC=
);
> +	writel(reg, reg_base + CQSPI_REG_PHY_CONFIG);

[Severity: Low]
Should cqspi_set_dll() avoid setting CQSPI_REG_PHY_CONFIG_RESYNC?

Its only caller, cqspi_resync_dll(), immediately clears DLL_RESET and RESYN=
C,
resets and locks the master DLL, and then asserts RESYNC again.  Setting
RESYNC in cqspi_set_dll() triggers a premature slave-DLL resync against an
unlocked master DLL (such as on the first calibration step after clearing D=
LL
bypass) and adds an unnecessary MMIO write.

[ ... ]

> +static int cqspi_phy_pre_config(struct cqspi_st *cqspi,
> +				struct cqspi_flash_pdata *f_pdata,
> +				const bool bypass)
> +{
> +	void __iomem *reg_base =3D cqspi->iobase;
> +	unsigned int reg;
> +	int ret;
> +
> +	ret =3D cqspi_wait_idle(cqspi);
> +	if (ret)
> +		return ret;
> +
> +	cqspi->phy_tuning_active =3D true;
> +
> +	cqspi_readdata_capture(cqspi, bypass, f_pdata->use_dqs,
> +			       f_pdata->phy_setting.read_delay);
> +
> +	reg =3D readl(reg_base + CQSPI_REG_CONFIG);
> +	reg &=3D ~(CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE);
> +	reg |=3D CQSPI_REG_CONFIG_PHY_EN;
> +	writel(reg, reg_base + CQSPI_REG_CONFIG);
> +
> +	cqspi_phy_set_dll_master(cqspi);
> +
> +	return 0;
> +}
> +
> +static int cqspi_phy_post_config(struct cqspi_st *cqspi,
> +				 const unsigned int delay)
> +{
> +	void __iomem *reg_base =3D cqspi->iobase;
> +	unsigned int reg;
> +	int ret;
> +
> +	ret =3D cqspi_wait_idle(cqspi);
> +
> +	cqspi->phy_tuning_active =3D false;
> +
> +	/*
> +	 * Clear the EDGE bit set by cqspi_phy_apply_setting, then restore the
> +	 * READCAPTURE register to its non-PHY state (bypass, DQS, and delay).
> +	 */
> +	reg =3D readl(reg_base + CQSPI_REG_READCAPTURE);
> +	reg &=3D ~BIT(CQSPI_REG_READCAPTURE_EDGE_LSB);
> +	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
> +
> +	cqspi_readdata_capture(cqspi, !cqspi->rclk_en, false, delay);
> +
> +	reg =3D readl(reg_base + CQSPI_REG_CONFIG);
> +	reg &=3D ~(CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE);
> +	writel(reg, reg_base + CQSPI_REG_CONFIG);
> +
> +	return ret;
> +}
> +
> +static int cqspi_phy_apply_setting(struct cqspi_flash_pdata *f_pdata,
> +				   struct cqspi_phy_setting *phy)
> +{
> +	struct cqspi_st *cqspi =3D f_pdata->cqspi;
> +	unsigned int reg;
> +	int ret;
> +
> +	ret =3D cqspi_resync_dll(cqspi, phy->rx, phy->tx);
> +	if (ret)
> +		return ret;
> +
> +	f_pdata->phy_setting.rx =3D phy->rx;
> +	f_pdata->phy_setting.tx =3D phy->tx;
> +	f_pdata->phy_setting.read_delay =3D phy->read_delay;
> +
> +	cqspi_readdata_capture(cqspi, !f_pdata->use_dqs, f_pdata->use_dqs,
> +			       phy->read_delay);
> +
> +	reg =3D readl(cqspi->iobase + CQSPI_REG_READCAPTURE);
> +	reg |=3D BIT(CQSPI_REG_READCAPTURE_EDGE_LSB);
> +	writel(reg, cqspi->iobase + CQSPI_REG_READCAPTURE);
> +
> +	return 0;
> +}

[Severity: Medium]
Should these PHY helpers clear CQSPI_REG_CONFIG_ENABLE_MASK before modifying
CQSPI_REG_CONFIG, CQSPI_REG_READCAPTURE, and CQSPI_REG_PHY_DLL_MASTER?

All other reconfiguration paths in this driver disable the controller first
per the Cadence OSPI specification; commit c0b53f4e545e ("spi:
cadence-quadspi: Disable the SPI before reconfiguring") fixed DMA timeout
failures caused by updating CQSPI_REG_CONFIG while enabled.  In
cqspi_phy_apply_setting(), cqspi_resync_dll() has already re-enabled the
controller before CQSPI_REG_READCAPTURE is written.

In addition, cqspi_phy_post_config() still writes CQSPI_REG_READCAPTURE and
CQSPI_REG_CONFIG even when cqspi_wait_idle() times out, and
cqspi_am654_ospi_execute_tuning() calls cqspi_phy_post_config()
unconditionally even if cqspi_phy_pre_config() failed in cqspi_wait_idle()
before touching any registers.

[ ... ]

> +	ret =3D cqspi_phy_check_pattern(f_pdata, mem);
> +	if (ret) {
> +		dev_dbg(dev, "pattern not found: %d, skipping tuning\n", ret);
> +		goto free_buf;
> +	}

[Severity: Low]
Can cqspi_am654_ospi_execute_tuning() leak the internal -EAGAIN sentinel ba=
ck
to callers?

cqspi_phy_check_pattern() returns -EAGAIN to signal a pattern mismatch to t=
he
sweep loops, and the final calibration checks in cqspi_phy_tuning_ddr() and
cqspi_phy_tuning_sdr() translate -EAGAIN to -EINVAL.  However, this initial
base-speed check (for example on an unprogrammed NOR pattern partition), the
bottomleft and topright corner checks in cqspi_phy_tuning_ddr(), and the
first midpoint check in cqspi_phy_tuning_sdr() return -EAGAIN directly out =
of
execute_tuning() instead of a non-transient error such as -EINVAL or -ENOEN=
T.

[ ... ]

> @@ -1600,6 +3318,18 @@ static int cqspi_of_get_flash_pdata(struct platfor=
m_device *pdev,
>  		return -ENXIO;
>  	}
> =20
> +	part_np =3D of_parse_phandle(np, "spi-phy-pattern-partition", 0);
> +	if (part_np) {
> +		u64 size;
> +
> +		f_pdata->phy_pattern_partition_valid =3D
> +			!of_property_read_reg(part_np, 0,
> +					      &f_pdata->phy_pattern_partition_offset,
> +					      &size) &&
> +			size >=3D sizeof(phy_tuning_pattern);
> +		of_node_put(part_np);
> +	}
> +
>  	return 0;
>  }

[Severity: Low]
Does this compute the wrong flash offset when spi-phy-pattern-partition
points to a nested fixed-partitions node?

of_property_read_reg() reads only the local untranslated reg property of
part_np, so for a subpartition nested inside a parent fixed-partitions
container it stores the relative offset instead of the absolute flash offse=
t.
Tuning then reads the wrong flash address, fails the pattern check, and fal=
ls
back to base speed.  Walking ancestor partition nodes up to np to accumulate
parent reg offsets (and confirming part_np belongs to np) would handle nest=
ed
partitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231042344.2052=
320-1-s-k6@ti.com?part=3D9
