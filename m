Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972612;
	b=YMc9UxXJxJzQPtr1YdV04Du82tgK3gFc981VUGH7uQHKIEOHOJ3Qf/R6u3OoK0YR2fwF
	 fvGfTEbbIRj6blP0F/Sqs9QRfhRDIma7go6bSpjSRXzzyixP5gcWZkWl2+YXPkgrdXGZ3
	 7oiKTzVaWqS1ot3FDSnApg3iV03y1tD5mAkY6wevR+cy7uSt3lFjp3El/Fx6ZMxzbraUq
	 OZyco8EvWgjDbGpPBnnZeiTTA3fRl9gfwBm3AFwk00WPWmpAY4HdAPvH7ujskToHt32DX
	 uUy+UdOlYDbpw77ytjiSICUCrLpB2gqjCnnVgxo+aFBaq9tsCapSimaJciRiwu5wHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=794RdAwgg30btxEl7RmMOPAp+KBeC8Z4O3S6Qf8O2mc=;
	b=KTv+iqnPC9ltS3PNNkZ9BBjeNRhBKgc/gD751wvWzfoyuYWCzIh8ebk2SWxgVktYeYrn
	 Pl4zw237wnF7dL8tDKjUSXEH/2Ecj4AAy9e85Zq1bkuF9A8jWsRCYjyjoZn0TQ8BUS4H5
	 Af6QRkNPHPxV79zEtWmieONqXCa9DwQta/67hlTaw08ftNHmirM0NUTmji+rnXeR5M+nH
	 9rp84J7k1mOM4JKG2mCHsQNtVW0VqzuKoW1tyNOQiNI8r+/LkAkO1iJ15wCGi/qwp7akU
	 jT/HmhYwfINcrYe8rKxqySYMZHIUwdZaxLbpw2JXWOl5kxUrwwK52Ax/Fb/uS3OfLLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWwHopI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E187C606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWwHopI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDFAA1F000D9;
	Tue, 22 Dec 2026 20:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972611;
	bh=794RdAwgg30btxEl7RmMOPAp+KBeC8Z4O3S6Qf8O2mc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TWwHopI+0RR/suEd/ONXqR9Yod7hGXx5FM+VtdsJcdygWVvYYKTXdE+hyC+Wz0umO
	 f8/hoB6TUPTNbfvLW8i/XMwp4jcNDRUyHGIg5B1r/t+PQ0EPBIPJLzD6FQnEWcsqCZ
	 o8NGknrXklTYbBVfN/e7kJEZVA8v+snTH+nW9TrmJnZU0dvSkSJ0mEB3fjdf7kAO89
	 KDZILJCqmslNP4lZa2Eo0qghVmM7eWyxQTlmnfoO4gyr8YoRgcBWrX5n1bE6ONdJWL
	 0ff6zbONIyLO1VQMPlws/L11JCy7kV0N6QQk2/lGk3ApmoBiO8PQxXgdpeL3x3jOme
	 fydEw6oDVEtbw==
Message-ID: <sashiko-outbox-284970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 12/19] spi: cadence-quadspi: enable PHY for direct
 reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, grmoore@opensource.altera.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261222203126.648930-13-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-13-s-k6@ti.com>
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
Date: Tue, 22 Dec 2026 20:50:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] spi: cadence-quadspi: unsafe reclocking in
  cqspi_direct_read_fallback()
- [High] spi: cadence-quadspi: PHY direct reads >=3D 64 KiB violate K3
  UDMA alignment
- [Medium] spi: cadence-quadspi: global PHY DLL lock state tracked
  per-CS in f_pdata
- [Medium] spi: cadence-quadspi: double reclocking on indirect and
  fallback reads
--

commit f3a7bfe29b02956a15d00f31139408a8523fccc5
Author: Santhosh Kumar K <s-k6@ti.com>

spi: cadence-quadspi: enable PHY for direct reads

This commit adds cqspi_tune_phy_read() to enable the calibrated PHY around
eligible direct-mode DMA reads and restore the untuned configuration
afterward.  Reads that cannot use the PHY fall back to the base clock rate
in cqspi_direct_read_fallback(), cqspi_read(), and cqspi_mem_process().

> diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-=
quadspi.c
> index 0e2f8203422ca..3befc0ff75761 100644
> --- a/drivers/spi/spi-cadence-quadspi.c
> +++ b/drivers/spi/spi-cadence-quadspi.c

[ ... ]

> @@ -1079,6 +1083,123 @@ static int cqspi_resync_dll(struct cqspi_st *cqsp=
i)
>  	return ret;
>  }
> =20
> +static int cqspi_phy_reprogram_dll(struct cqspi_flash_pdata *f_pdata)
> +{
> +	struct cqspi_st *cqspi =3D f_pdata->cqspi;
> +	void __iomem *reg_base =3D cqspi->iobase;
> +	unsigned int reg;
> +	int ret;
> +
> +	/* CQSPI_REG_PHY_CONFIG is global; resync if it doesn't match this CS. =
*/
> +	reg =3D readl(reg_base + CQSPI_REG_PHY_CONFIG);
> +	if (!f_pdata->dll_locked ||
> +	    ((reg >> CQSPI_REG_PHY_CONFIG_RX_DEL_LSB) &
> +	     CQSPI_REG_PHY_CONFIG_RX_DEL_MASK) !=3D f_pdata->phy_setting.rx ||
> +	    ((reg >> CQSPI_REG_PHY_CONFIG_TX_DEL_LSB) &
> +	     CQSPI_REG_PHY_CONFIG_TX_DEL_MASK) !=3D f_pdata->phy_setting.tx) {
> +		cqspi_set_dll(reg_base, f_pdata->phy_setting.rx,
> +			      f_pdata->phy_setting.tx);
> +		ret =3D cqspi_resync_dll(cqspi);
> +		if (ret) {
> +			f_pdata->dll_locked =3D false;
> +			/* Calibration fails the point instead; otherwise stop using PHY */
> +			if (!cqspi->phy_tuning_active) {
> +				dev_warn(&cqspi->pdev->dev,
> +					 "PHY DLL resync failed: %d, disabling PHY\n",
> +					 ret);
> +				f_pdata->use_tuned_phy =3D false;
> +			}
> +			return ret;
> +		}
> +		f_pdata->dll_locked =3D true;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Should dll_locked live in struct cqspi_st rather than per chip select in
struct cqspi_flash_pdata?

CQSPI_REG_PHY_CONFIG and the PHY DLL are shared across all chip selects.
When cqspi_resync_dll() times out, it has already cleared DLL_RESET and
RESYNC while leaving the written rx/tx delays in CQSPI_REG_PHY_CONFIG, so
the shared DLL is unlocked.  Clearing only the current CS's
f_pdata->dll_locked (and leaving other CSes untouched on error in
cqspi_phy_apply_setting()) lets another tuned CS with matching rx/tx taps
skip cqspi_resync_dll() and run PHY reads with an unlocked DLL, risking
silent read corruption.

[ ... ]

> @@ -1598,25 +1727,88 @@ static int cqspi_direct_read_dma(struct cqspi_fla=
sh_pdata *f_pdata, u_char *buf,
>  	return ret;
>  }
> =20
> +static bool cqspi_use_direct_read(const struct cqspi_st *cqspi, loff_t f=
rom,
> +				  size_t len)
> +{
> +	return (cqspi->use_direct_mode && ((from + len) <=3D cqspi->ahb_size)) =
||
> +	       (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE);
> +}
> +
> +/* PHY reads need a direct-mode DMA transfer with 16-byte aligned bounds=
 */
> +static bool cqspi_phy_read_possible(const struct cqspi_st *cqspi, loff_t=
 from,
> +				    size_t len)
> +{
> +	return cqspi_use_direct_read(cqspi, from, len) && cqspi->rx_chan &&
> +	       len >=3D CQSPI_PHY_MIN_DIRECT_READ_LEN &&
> +	       IS_ALIGNED(from, 16) && IS_ALIGNED(from + len, 16);
> +}

[Severity: High]
Can PHY direct reads of 64 KiB or more violate the 16-byte alignment and
minimum-length requirements on TI K3 UDMA?

cqspi_mem_ops does not cap op->data.nbytes, so a standard 64 KiB aligned
SPI-NOR read passes len =3D=3D SZ_64K straight to dmaengine_prep_dma_memcpy=
().
For len >=3D SZ_64K, k3-udma caps alignment to 8 bytes:

drivers/dma/ti/k3-udma.c:udma_get_tr_counters() {
    ...
	if (align_to > 3)
		align_to =3D 3;

realign:
	*tr0_cnt0 =3D SZ_64K - BIT(align_to);
    ...
	*tr0_cnt1 =3D len / *tr0_cnt0;
	*tr1_cnt0 =3D len % *tr0_cnt0;
    ...
}

For a 64 KiB read, udma_prep_dma_memcpy() splits this into a 65528-byte TR
ending at 0xfff8 (not 16-byte aligned) and a trailing 8-byte TR from
src + 0xfff8 (neither 16-byte aligned nor >=3D CQSPI_PHY_MIN_DIRECT_READ_LE=
N),
risking corrupted reads or bus stalls.  PHY direct reads need to be capped
below SZ_64K or split into 16-byte-aligned chunks under SZ_64K.

> +static int cqspi_direct_read_fallback(struct cqspi_flash_pdata *f_pdata,
> +				      const struct spi_mem_op *op,
> +				      unsigned long max_speed_hz,
> +				      u32 post_config_max_speed_hz)
> +{
> +	struct cqspi_st *cqspi =3D f_pdata->cqspi;
> +	loff_t from =3D op->addr.val;
> +	size_t len =3D op->data.nbytes;
> +	u_char *buf =3D op->data.buf.in;
> +	unsigned long configured_sclk =3D cqspi->sclk;
> +	bool reclock =3D op->max_freq =3D=3D post_config_max_speed_hz &&
> +		       configured_sclk !=3D max_speed_hz;
> +	int ret =3D 0;
> +
> +	/* Drop to the safe rate for this untuned transfer; PHY isn't used. */
> +	if (reclock)
> +		cqspi_configure(f_pdata, max_speed_hz);
> +
> +	if (!cqspi->rx_chan || !virt_addr_valid(buf))
> +		memcpy_fromio(buf, cqspi->ahb_base + from, len);
> +	else
> +		ret =3D cqspi_direct_read_dma(f_pdata, buf, from, len);
> +
> +	if (reclock)
> +		cqspi_configure(f_pdata, configured_sclk);
> +
> +	return ret;
> +}

[Severity: High]
Can the AHB direct read here reorder ahead of the posted APB register
writes in cqspi_configure()?

cqspi_read_setup() has already run, and cqspi_configure() ends with an
unflushed writel() in cqspi_controller_enable(cqspi, 1).  On TI K3 SoCs,
where the APB register space and AHB DAC region sit on separate endpoints
as described in commit 1ad55767e77a ("spi: cadence-quadspi: Flush posted
register writes before DAC access"), the immediate memcpy_fromio() or
cqspi_direct_read_dma() can execute while the controller is still disabled
or still clocked at post_config_max_speed_hz without PHY.

Also, neither cqspi_configure() call here nor the indirect-mode fallback in
cqspi_read() waits for cqspi_wait_idle() before disabling the controller,
which can race with a still-draining DAC burst after the read or after a
DMA timeout.  Finally, when this fallback runs after a DLL lock failure
cleared f_pdata->use_tuned_phy, the trailing cqspi_configure() still
restores post_config_max_speed_hz even though the PHY is now disabled.

[ ... ]

> @@ -1647,22 +1843,32 @@ static int cqspi_mem_process(struct spi_mem *mem,=
 const struct spi_mem_op *op)
>  {
>  	struct cqspi_st *cqspi =3D spi_controller_get_devdata(mem->spi->control=
ler);
>  	struct cqspi_flash_pdata *f_pdata;
> -
> -	f_pdata =3D &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
> -	cqspi_configure(f_pdata, op->max_freq);
> -
> -	if (op->data.dir =3D=3D SPI_MEM_DATA_IN && op->data.buf.in) {
> +	unsigned long sclk =3D op->max_freq;
> +	bool is_read =3D op->data.dir =3D=3D SPI_MEM_DATA_IN && op->data.buf.in;
>  	/*
>  	 * Performing reads in DAC mode forces to read minimum 4 bytes
>  	 * which is unsupported on some flash devices during register
>  	 * reads, prefer STIG mode for such small reads.
>  	 */
> -		if (!op->addr.nbytes ||
> -		    (op->data.nbytes <=3D CQSPI_STIG_DATA_LEN_MAX &&
> -		     !cqspi->disable_stig_mode))
> +	bool use_stig =3D is_read &&
> +			(!op->addr.nbytes ||
> +			 (op->data.nbytes <=3D CQSPI_STIG_DATA_LEN_MAX &&
> +			  !cqspi->disable_stig_mode));
> +
> +	f_pdata =3D &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
> +
> +	/* Tuning inactive, or STIG (no PHY handling of its own): use safe rate=
. */
> +	if (sclk =3D=3D mem->spi->post_config_max_speed_hz &&
> +	    (!f_pdata->use_tuned_phy || use_stig))
> +		sclk =3D mem->spi->max_speed_hz;
> +
> +	cqspi_configure(f_pdata, sclk);

[Severity: Medium]
Does clocking up to post_config_max_speed_hz here before checking PHY
eligibility cause two controller disable/reconfigure/re-enable cycles on
every indirect or fallback read?

For consecutive indirect reads, cqspi_mem_process() switches the clock up
to post_config_max_speed_hz and cqspi_read() immediately switches it back
to max_speed_hz, repeating both cycles on the next read.  Consecutive
direct-read fallbacks do the same because cqspi_direct_read_fallback()
unconditionally restores configured_sclk afterward.  Checking
virt_addr_valid(op->data.buf.in) and cqspi_phy_read_possible() up front in
cqspi_mem_process() and dropping the trailing reclock in
cqspi_direct_read_fallback() would keep steady-state fallback reads at zero
reconfigurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222203126.6489=
30-1-s-k6@ti.com?part=3D12
