Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972716;
	b=L0lKSnetDhcAZOVyqmcs6T30YD5DhOSTbDSr/VuWKg/Ye6hYo+LxvaAXQtew7XRu6pPY
	 akzCAa7fywh9pvgKB0Zrow4VuN4W84PYaz9CTaBrpaP8EasjFEMyXHfkX38LX/oHg+sIb
	 H+ESzALTlsepBdFjZgyAlqm8toj4oBoWI6uQraX8dDNV7XSpSVUvqgpm/Q/1/wuJMhu1J
	 OQI5K8virQ/UfnqNYbU6JTDk6jPlzVum28ltpfuYYhTaWV86hE9rr+4ZC1ylM7rh0OpTJ
	 bxswxcTltUQSNh07zNJYvfMXxdyq/a+erKjpncwDQDAUscIo9w4XiFru9fO2n8uiMUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SgrwG2IKF1kkzjqQXQq8kTiFvL4PRqQOtNb4Fb13XG4=;
	b=pNQAcMtBkKXEeOv3SqzS9zstb8rwDChEKOR8jF2eK13jZ92gP5jJbf2zCxXCVqNTrPIf
	 2i0AlUh8+lbsAHanWSOvZYylj6/Dr9AGdJjUrIFOLe5si8RslG6OIAEPKvsz/c/eSx1Jj
	 PSil/6mmhHMMiUsddWkephigJ9bjfzP8toldh0hjZKwLxwHp0MPLcEUsuClVnm5kfb5dM
	 s8YgxiDpM0cYkdfJYx3J15xOwzVACcSL3XcxCeA+dbH7kzUyRPciPdnD3ygv5VrA24P4O
	 jY1LXU38LjuuxkaBZ2ao0SBHi+Jquvm4/Bc9p1RYJxlmFHrzoV59TGDeCXj0QMsN6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wwb7Myw9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32467606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wwb7Myw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200A51F000D9;
	Tue, 22 Dec 2026 20:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972716;
	bh=SgrwG2IKF1kkzjqQXQq8kTiFvL4PRqQOtNb4Fb13XG4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wwb7Myw9tDs7/Ds+Ewj6Eb/gFjReZHXZbJ1gjTfrGCygv2Q5R+ZyLylOwbWmhx26G
	 KDS/ztielC0chBjfsm8emVdrAae3RaHe/wYuyQwRXu2caRe4y+qWPQE51MUKsBb7Uv
	 JmVDb1LApQsw/gHohCfJ0dsnf5D0rI4upv0kwwE+Oiw4s9O4sMQe47m6YpyJMeD6x5
	 /8ZJQ1l2t5JDKrW44FYEoolYjUek7gr4TFcimtoC2z73g80MT16NdPVrkJ4BDJqpSi
	 Pfw44b7VC1ESteu5Xc6pgg9w6cYIxCJDdBbVCEF4Mx/iQ9ks/o4yZ3EtTR0rtqaLBQ
	 VkxesbUK058ZQ==
Message-ID: <sashiko-outbox-284973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 09/19] spi: cadence-quadspi: add PHY tuning support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, grmoore@opensource.altera.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261222203126.648930-10-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-10-s-k6@ti.com>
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
Date: Tue, 22 Dec 2026 20:51:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] spi: cadence-quadspi: cqspi_mem_op_execute_tuning() omits
  refcount/inflight_ops shutdown guards
- [Medium] spi: cadence-quadspi: PHY tuning search loops swallow fatal
  and timeout errors
- [Medium] spi: cadence-quadspi: PHY helpers modify registers while
  controller is active
--

commit 98554f39ff259a5fb60c626b9cdf25685bc372a1
Author: Santhosh Kumar K <s-k6@ti.com>

spi: cadence-quadspi: add PHY tuning support

This commit adds an execute_tuning spi-mem callback for am654-based OSPI
controllers to calibrate the Cadence QSPI delay-line PHY for DDR and SDR
read operations using a 128-byte tuning pattern.

> diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-=
quadspi.c
> index 56875563f923e..cc66a000ad823 100644
> --- a/drivers/spi/spi-cadence-quadspi.c
> +++ b/drivers/spi/spi-cadence-quadspi.c

[ ... ]

> @@ -1568,10 +1733,1549 @@ static bool cqspi_supports_mem_op(struct spi_me=
m *mem,

[ ... ]

> +static void cqspi_phy_pre_config(struct cqspi_st *cqspi,
> +				 struct cqspi_flash_pdata *f_pdata,
> +				 const bool bypass)
> +{
> +	void __iomem *reg_base =3D cqspi->iobase;
> +	unsigned int reg;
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
> +}
> +
> +static void cqspi_phy_post_config(struct cqspi_st *cqspi,
> +				  const unsigned int delay)
> +{
> +	void __iomem *reg_base =3D cqspi->iobase;
> +	unsigned int reg;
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
> +}
> +
> +static int cqspi_phy_apply_setting(struct cqspi_flash_pdata *f_pdata,
> +				   struct cqspi_phy_setting *phy)
> +{
> +	struct cqspi_st *cqspi =3D f_pdata->cqspi;
> +	unsigned int reg;
> +	int ret;
> +
> +	reg =3D readl(cqspi->iobase + CQSPI_REG_READCAPTURE);
> +	reg |=3D BIT(CQSPI_REG_READCAPTURE_EDGE_LSB);
> +	writel(reg, cqspi->iobase + CQSPI_REG_READCAPTURE);
> +
> +	cqspi_set_dll(cqspi->iobase, phy->rx, phy->tx);
> +
> +	ret =3D cqspi_resync_dll(cqspi);
> +	if (ret)
> +		return ret;
> +
> +	f_pdata->dll_locked =3D true;
> +	f_pdata->phy_setting.rx =3D phy->rx;
> +	f_pdata->phy_setting.tx =3D phy->tx;
> +	f_pdata->phy_setting.read_delay =3D phy->read_delay;
> +
> +	cqspi_readdata_capture(cqspi, !f_pdata->use_dqs, f_pdata->use_dqs,
> +			       phy->read_delay);
> +
> +	return 0;
> +}

[Severity: Medium]
Should these PHY helpers wait for the controller to go idle and disable
CQSPI_REG_CONFIG_ENABLE_MASK before modifying CQSPI_REG_READCAPTURE,
CQSPI_REG_CONFIG, and the PHY DLL registers?

cqspi_configure() disables the controller before cqspi_readdata_capture(),
and cqspi_resync_dll() waits for idle and clears
CQSPI_REG_CONFIG_ENABLE_MASK before updating CQSPI_REG_PHY_CONFIG and
CQSPI_REG_PHY_DLL_MASTER.  Here cqspi_phy_pre_config() runs right after
cqspi_direct_read_execute() (which does not call cqspi_wait_idle()) and
writes all three registers while the controller is enabled, and
cqspi_phy_post_config() does the same on teardown.

In cqspi_phy_apply_setting(), CQSPI_REG_READCAPTURE and cqspi_set_dll()
(including RESYNC) are written before cqspi_resync_dll() waits for idle
and disables the controller, and cqspi_readdata_capture() runs after
cqspi_resync_dll() has already re-enabled it.  Updating these registers
while active can glitch the SPI/PHY interface or corrupt read-capture
and DLL state transitions.

> +static int cqspi_find_rx_low_ddr(struct cqspi_flash_pdata *f_pdata,
> +				 struct spi_mem *mem, struct cqspi_phy_setting *phy)
> +{
> +	struct device *dev =3D &f_pdata->cqspi->pdev->dev;
> +	int ret;
> +
> +	do {
> +		phy->rx =3D CQSPI_PHY_RX_LOW_SEARCH_START;
> +		do {
> +			ret =3D cqspi_phy_apply_setting(f_pdata, phy);
> +			if (!ret) {
> +				ret =3D cqspi_phy_check_pattern(f_pdata, mem);
> +				if (!ret)
> +					return 0;
> +			}
> +
> +			phy->rx +=3D CQSPI_PHY_DDR_SEARCH_STEP;
> +		} while (phy->rx <=3D CQSPI_PHY_RX_LOW_SEARCH_END);
> +
> +		phy->read_delay++;
> +	} while (phy->read_delay <=3D CQSPI_PHY_MAX_RD);
> +
> +	dev_dbg(dev, "Unable to find RX low\n");
> +	return -ENOENT;
> +}

[ ... ]

> +static void cqspi_phy_find_gaplow_ddr(struct cqspi_flash_pdata *f_pdata,
> +				      struct spi_mem *mem,
> +				      struct cqspi_phy_setting *bottomleft,
> +				      struct cqspi_phy_setting *topright,
> +				      struct cqspi_phy_setting *gaplow)
> +{
> +	struct cqspi_phy_setting left, right, mid;
> +	int ret;
> +
> +	left =3D *bottomleft;
> +	right =3D *topright;
> +
> +	mid.tx =3D left.tx + ((right.tx - left.tx) / 2);
> +	mid.rx =3D left.rx + ((right.rx - left.rx) / 2);
> +	mid.read_delay =3D left.read_delay;
> +
> +	do {
> +		ret =3D cqspi_phy_apply_setting(f_pdata, &mid);
> +		if (!ret)
> +			ret =3D cqspi_phy_check_pattern(f_pdata, mem);
> +
> +		if (ret) {
> +			/* The pattern was not found. Go to the lower half. */

[Severity: Medium]
Should the six cqspi_find_*() sweep helpers and both
cqspi_phy_find_gap*_ddr() binary searches abort on errors other than
-EAGAIN instead of treating every failure as a pattern mismatch?

cqspi_phy_check_pattern() returns -EAGAIN for a pattern mismatch, while
exec_op() and cqspi_phy_apply_setting() return errors like -ETIMEDOUT,
-ENOMEM, or -ENODEV.  Because spi_mem_execute_tuning() holds
ctlr->bus_lock_mutex and ctlr->io_mutex for the entire tuning run,
retrying past a 500 ms DMA timeout in cqspi_direct_read_execute() stalls
the SPI bus for up to 320 seconds in cqspi_phy_tuning_sdr() (640 retries)
or 132 seconds in cqspi_phy_tuning_ddr()'s primary rxlow sweep before
masking the error as -ENOENT.

Likewise, a persistent DLL lock timeout in cqspi_resync_dll() (which
tight-polls with sleep_us =3D 0 for up to 600 us per call) turns into
hundreds of milliseconds of uninterrupted CPU busy-waiting.  In
cqspi_phy_find_gaplow_ddr() and cqspi_phy_find_gaphigh_ddr(), ignoring
fatal errors also steers the binary search into the wrong half instead
of returning the error to cqspi_phy_tuning_ddr().

[ ... ]

> +static int cqspi_mem_op_execute_tuning(struct spi_mem *mem,
> +				       struct spi_mem_op *read_op,
> +				       struct spi_mem_op *write_op)
> +{
> +	struct cqspi_st *cqspi =3D
> +		spi_controller_get_devdata(mem->spi->controller);
> +	struct device *dev =3D &cqspi->pdev->dev;
> +	int ret;
> +
> +	if (!cqspi->ddata || !cqspi->ddata->execute_tuning)
> +		return -EOPNOTSUPP;
> +
> +	/* Tuning programs registers between ops; keep the controller resumed */
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D cqspi->ddata->execute_tuning(mem, read_op, write_op);
> +
> +	pm_runtime_put_autosuspend(dev);
> +
> +	return ret;
> +}

[Severity: Medium]
Can cqspi_mem_op_execute_tuning() run after cqspi_shutdown() and either
wake the stopped controller or trigger a second cqspi_runtime_suspend()?

Unlike cqspi_exec_mem_op(), this callback does not check cqspi->refcount
or track cqspi->inflight_ops before calling pm_runtime_resume_and_get().
When the controller is runtime-active at shutdown, cqspi_shutdown()
stops it directly without changing PM runtime state to suspended:

CPU0                              CPU1
cqspi_shutdown()
  spi_bus_lock(cqspi->host)
  refcount_set(&cqspi->refcount, 0)
  cqspi_runtime_suspend(dev)
  spi_bus_unlock(cqspi->host)
                                  spi_mem_execute_tuning()
                                    cqspi_mem_op_execute_tuning()
                                      pm_runtime_resume_and_get(dev)
                                      execute_tuning() -> -EBUSY
                                      pm_runtime_put_autosuspend(dev)
                                        ...
                                        cqspi_runtime_suspend(dev)
                                          <-- unclocked MMIO & double
                                              clk_bulk_disable_unprepare()

If the controller was runtime-suspended at shutdown instead,
pm_runtime_resume_and_get() wakes and re-enables the controller for the
autosuspend window across reboot/kexec.  Omitting inflight_ops tracking
also leaves direct register writes between nested exec_op() calls
unguarded against cqspi_remove().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222203126.6489=
30-1-s-k6@ti.com?part=3D9
