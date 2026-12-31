Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692153;
	b=Fg68e08E4TNJminm/mmHCmqNqGx9Go2JCMA1U6qQOGqq7UOyiVnM1OHjuOzjVVtyUDv/
	 IA/q05vTbcuygrIhghbjCWbFUB6z+hwJKR65F7JcgwdsYhkd4SqmtEIuORU5arZX8p79v
	 6WON5Vs1Pdbr2UVVTrDXxLooO+ge0DyusHzCK0FIyHyKGQN3kLsRi8RKFoxbcE1sGMPDF
	 Bnoi5MdJSk0TMJMtLs5EKmEXQGeEC4W8UL45g0s61jrmaYUC+mEjTenDZ/ehj/cedRVDl
	 +C4m7XGGw46BDQ2cJzawTCR/ELif5gMvUOPa5659QxFq8gY4PFpBroDktSI2ihdcdkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jFwsqzDQEKNQK3fRowTNT+1RBl+zxJ257HoZCdbvk+w=;
	b=PI7dk2tRFHN+aLE9UjPUeFRETv2fERwJHzEVry+cMDbLoPMIGfSmBldaPupQoBKHcEeU
	 QDYdlRo/ShdhQUyueuY1Y+m+23OzNG07M4MPPLJH4ZvA0WBY05dM6lyeJKhrOXnhdLCub
	 ozYiLf/n8aqHCgvId+lCCljHUsfXbZyDOYKy32foLu4K66m4zTQ73pHawjsxNBb7+K+Kz
	 jHiFbsV94vR5/01bY1JiJykPsTig3gRh1Tg5Pg9ZMUY4mjzSWKQYjGBahK5v6x5J6KQZC
	 ibES3USK2qQx47Nq/bTKA2ab+9esHbpe00wm0/DXLsUdqzaDET64ti7Gt91sLNCm1Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b9+/38wT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6682606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9+/38wT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FD21F000DD;
	Thu, 31 Dec 2026 04:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798692153;
	bh=jFwsqzDQEKNQK3fRowTNT+1RBl+zxJ257HoZCdbvk+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b9+/38wTnowC6Lp4l/KVG5nqrGea+Jg6tBnSZ1UzJFnmbnbwO1U/4KFlZ3VGE3zZn
	 SOW8qepi8GpUnLfIirsmopt4dG8AtXhdmix/gqPrgP8FL8EOHaJKUFVNlP4UIsAwgL
	 ebzEYKcsJL8LJLFpuK3BcDy0voSIc/Y0933j5Bo8qWjbIs5KgxUu0xBaL85SLI9/oq
	 8gOfdv+CNuutoXUx7tT0Lzp2wEw0cLT9q2rIyRJodHP4WZICdOH8N4PqfnQroWq2ub
	 MS3j5AfPYD8obErYSwHeRyp64Nt+A3cJyhM/ktDSK6ngS0pxm8bwJn4ic7w9DfTcqN
	 7Ry0k3/s9I2sg==
Message-ID: <sashiko-outbox-293585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 12/19] spi: cadence-quadspi: enable PHY for direct
 reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261231042344.2052320-13-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
 <20261231042344.2052320-13-s-k6@ti.com>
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
Date: Thu, 31 Dec 2026 04:42:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] spi: cadence-quadspi: PHY direct reads omit K3 UDMA 64 KiB
  and buf alignment
--

commit 53d881dc35ac0f3bf6ad58bf91a35fc0d13468e0
Author: Santhosh Kumar K <s-k6@ti.com>

spi: cadence-quadspi: enable PHY for direct reads

This commit adds PHY-assisted direct-mode DMA reads to the Cadence QSPI
driver, toggling PHY read configuration around eligible transfers and
falling back to the base clock rate when PHY cannot be used.

> diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-=
quadspi.c
> index 9a32384ffd888..787224d1ee88b 100644
> --- a/drivers/spi/spi-cadence-quadspi.c
> +++ b/drivers/spi/spi-cadence-quadspi.c

[ ... ]

> @@ -1598,14 +1720,47 @@ static int cqspi_direct_read_dma(struct cqspi_fla=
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

[Severity: Medium]
Can a PHY direct read of 64 KiB or more, or into an unaligned destination
buffer, break the 16-byte alignment and 32-byte minimum-length constraints
once K3 UDMA splits the transfer?

cqspi_mem_ops has no adjust_op_size or dirmap_read, so mtdchar_read() ->
spi_nor_read() passes len >=3D SZ_64K directly to dmaengine_prep_dma_memcpy=
().
udma_prep_dma_memcpy() then calls udma_get_tr_counters(len, __ffs(src | des=
t),
...), which clamps alignment to at most 8 bytes (or 1 byte if buf is odd):

drivers/dma/ti/k3-udma.c:udma_get_tr_counters() {
	...
	if (align_to > 3)
		align_to =3D 3;

realign:
	*tr0_cnt0 =3D SZ_64K - BIT(align_to);
	...
	*tr0_cnt1 =3D len / *tr0_cnt0;
	*tr1_cnt0 =3D len % *tr0_cnt0;
}

A 64 KiB aligned read becomes a 65528-byte TR ending at src + 0xfff8 and an
8-byte trailing TR (or 65535 bytes plus a 1-byte odd-offset TR when buf is
odd-aligned).  On DMA_TYPE_UDMA SoCs using ti,am654-ospi (such as AM654 and
J721E), udma_prep_dma_memcpy() also sets CPPI5_TR_CSF_EOL_ICNT0 on both TRs.

Those TRs violate the 16-byte alignment and CQSPI_PHY_MIN_DIRECT_READ_LEN
requirements for OSPI PHY direct reads, risking corrupted flash reads or bus
stalls.  Should PHY direct reads be capped or split into 16-byte aligned
chunks below SZ_64K with destination buffer alignment checked?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231042344.2052=
320-1-s-k6@ti.com?part=3D12
