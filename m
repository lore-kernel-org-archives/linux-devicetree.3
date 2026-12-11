Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023522;
	b=TgYEou2RwzsXcIsaFwU0IfTUub7pI4PuxttYMnVsUwbz8yaLw1OfveFA1yORby3M5d48
	 WGhP9mySA1QvvcU+Wz3iZOTUqu3LUeuUBW8AqqFgYyhgIUBdr0xU0cU65uY7pAxcZvdqA
	 XoApWx6ERB/upeORbM1XpJuSDMZf/FcPp/KXGfXrAPyXe3dXlHVWi86Ny8vuyptAzNtZP
	 Qc6Eco+GXJhnl/neBY7fRRhY6+4wiftrupzWzjHYXdHWRFgkE5f88b4Tjnch/omPkAnZL
	 lUOujAsMDZt6TicAjr0+O3eR8Qmg8JY8lPDB6BFHySy1oHkGGZr1IKR90x6AxbHWiow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pH9adccoUu/jw8RMenSczxjnul7ATOpYV2bSIV3XtBk=;
	b=bcmzhT0etV1xWllkFhgpqm3o+5rr0dIc2jNIEX5LdNzx6GzhCoM/PcUTRSRIUp2GvjpT
	 OfgvwIr2AUxlruW5CS0U9eTkrfGQHvviw5Se+Cl62W0F8p7V2Xh8ZyH9fn9ZTkSt3rH0Y
	 hMSNMGXLkgz3FSLoVcoOEmvZzIWBgHBMSbnXHfG0LNmPLL2hqOmFHgWpp0Qd2AO9NxjAp
	 jsOlBNcC5ZyE6PFR/9qMH+pW0YrjnEGnua3JXlNbvd2fuQIMCAHTcfB36s8tDtaLOkvGx
	 +G4gdUPoT1y4EDpETcTfr2sFvIhgV8hwASmnXX0ixP68tKN7jt4jM9vqZnjdjiRhT5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Poo2LwUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7500D606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 21:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Poo2LwUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD34D1F01562;
	Fri, 11 Dec 2026 21:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023522;
	bh=pH9adccoUu/jw8RMenSczxjnul7ATOpYV2bSIV3XtBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Poo2LwUPOeLfbXg6tGRYFyCzanGVoSCW0yeNVA3Je9RruS8j+DTXeHrN/c95R07tI
	 GOzcLsgtpUTUYBUZHQ4QtMVUo3GXxLhcTcwVTCR9c/r/bp7aZZQZ8QGZFA43uPNKFJ
	 ZY1yROV9FgfrOcZ9sc+K6PhY57LQmE3KbB4QyhD4vzSezXLqhguXdfpjyDy++1yiF6
	 3lgwhPD+0l1PVbXdfzrBbk7MAC6JiTiD8/dp7EnKdwM4MRqiQ67ceCKU5zQaMhicXD
	 GbnyC3MUdmqudKqfAwlPMSlxVACaAq3qby5/lZ/8LR2t4evRakXCtfbWX73A74HFo3
	 SrZRSVCH8Kdtw==
Message-ID: <sashiko-outbox-264597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211204902.2497797-3-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
 <20261211204902.2497797-3-angelo.compagnucci@gmail.com>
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
Date: Fri, 11 Dec 2026 21:12:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] spi: missing MMIO readback before memcpy_fromio() in
  msc313_qspi_window_read()
- [Medium] spi: msc313_qspi_supports_op() bypasses checks for
  zero-length reads
- [Medium] spi: msc313-qspi: supports_op() misses window_size check for
  dual/quad reads
- [Medium] spi: msc313_qspi_fsp_exec() lacks FSP reset and stale done
  clear on timeout
--

commit b7c82453109bebced770cee96ed9e43cde1f6f01
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

spi: Add MStar/SigmaStar SPI flash controller driver

This commit adds a spi-mem driver for the MStar/SigmaStar SSD201 and SSD202D
boot SPI flash controller, using the FSP command engine for general operati=
ons
and the memory-mapped QSPI window for 1-, 2-, and 4-line reads.

> diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
> new file mode 100644
> index 0000000000000..57f9297e2b9c6
> --- /dev/null
> +++ b/drivers/spi/spi-msc313-qspi.c

[ ... ]

> +	msc313_qspi_fsp_set_wbuf(qspi, buf, wlen);
> +	writew(wlen, qspi->base + FSP_WSIZE);
> +	writew(rlen, qspi->base + FSP_RSIZE);
> +	writew(FSP_TRIGGER_GO, qspi->base + FSP_TRIGGER);
> +
> +	ret =3D readw_poll_timeout(qspi->base + FSP_DONE, val,
> +				 val & FSP_DONE_FLAG, 0,
> +				 MSC313_QSPI_TIMEOUT_US);
> +	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can a timeout in msc313_qspi_fsp_exec() leave FSP wedged or desynchronize t=
he
next command?

When readw_poll_timeout() expires, FSP_DONE_FLAG is still 0, so writing
FSP_CLEAR_DONE has no effect and FSP is never reset via FSP_CTRL_NRESET.  If
the timed-out transaction finishes late, FSP_DONE_FLAG latches afterward and
the next msc313_qspi_fsp_exec() poll returns immediately with stale FSP_RBUF
data; if the engine stalled, all later commands fail.

Resetting FSP via FSP_CTRL_NRESET on timeout and clearing FSP_DONE before
writing FSP_TRIGGER_GO would avoid leaving stale state behind.

[ ... ]

> +	writew(func, qspi->base + QSPI_FUNC);
> +	writew(mode, qspi->base + QSPI_MODE_SEL);
> +
> +	memcpy_fromio(op->data.buf.in, qspi->window + op->addr.val,
> +		      op->data.nbytes);

[Severity: Medium]
Is a dummy readback from qspi->base needed before memcpy_fromio() reads
qspi->window?

On ARMv7, writew() places __iowmb() before the store and memcpy_fromio() on
little-endian ARM calls mmiocpy() without a leading barrier.  Because
qspi->base and qspi->window are separate MMIO regions, posted writes to
QSPI_FUNC and QSPI_MODE_SEL are not guaranteed to reach the controller befo=
re
the first read hits qspi->window, which can return data read with stale
opcode, address-width, or bus-width settings.

Reading back QSPI_MODE_SEL with readw() before memcpy_fromio() would flush
the posted register writes and issue __iormb() before accessing the window.

[ ... ]

> +static bool msc313_qspi_supports_op(struct spi_mem *mem,
> +				    const struct spi_mem_op *op)
> +{
> +	struct msc313_qspi *qspi =3D spi_controller_get_devdata(mem->spi->contr=
oller);
> +	unsigned int hdr =3D msc313_qspi_hdr_len(op);
> +
> +	/* Only data in can be on more than one line (see mode_bits) */
> +	if (!spi_mem_default_supports_op(mem, op))
> +		return false;
> +
> +	if (msc313_qspi_is_window_op(qspi, op))
> +		return op->addr.val + op->data.nbytes <=3D
> +		       msc313_qspi_window_end(qspi, op);
> +
> +	if (op->data.nbytes && op->data.buswidth !=3D 1)
> +		return false;
> +
> +	if (op->data.dir =3D=3D SPI_MEM_DATA_OUT)
> +		return hdr + op->data.nbytes <=3D FSP_WRITE_MAX;
> +
> +	if (op->data.dir =3D=3D SPI_MEM_DATA_IN && op->data.nbytes > FSP_READ_M=
AX)
> +		return false;
> +
> +	return hdr <=3D FSP_WRITE_MAX;
> +}

[Severity: Medium]
Does msc313_qspi_supports_op() skip validation for zero-length read
templates?

Because msc313_qspi_is_window_op() rejects !op->data.nbytes, a zero-length
SPI_MEM_DATA_IN template falls through to the FSP path, where the buswidth
check is also skipped when op->data.nbytes is 0.  On a <=3D 16 MiB SPI NOR
flash that uses 4-byte addressing (for example via SFDP 4BAIT),
spi_nor_spimem_check_read_pp_op() falls back to 3-byte addressing and picks
1-1-4 reads, after which spi_nor_create_read_dirmap() validates a zero-leng=
th
4-byte-address 1-1-4 template via spi_mem_dirmap_create().

That check falsely succeeds and registers an MTD device whose every read th=
en
fails with -EOPNOTSUPP in spi_mem_exec_op().  Checking window eligibility f=
or
SPI_MEM_DATA_IN even when op->data.nbytes is 0 and gating the FSP buswidth
check on op->data.dir !=3D SPI_MEM_NO_DATA would reject unsupported templat=
es.

> +static int msc313_qspi_adjust_op_size(struct spi_mem *mem,
> +				      struct spi_mem_op *op)
> +{
> +	struct msc313_qspi *qspi =3D spi_controller_get_devdata(mem->spi->contr=
oller);
> +	unsigned int hdr =3D msc313_qspi_hdr_len(op);
> +
> +	if (msc313_qspi_is_window_op(qspi, op)) {
> +		op->data.nbytes =3D min_t(u64, op->data.nbytes,
> +					msc313_qspi_window_end(qspi, op) -
> +					op->addr.val);
> +		return 0;
> +	}
> +
> +	if (hdr > FSP_WRITE_MAX ||
> +	    (op->data.dir =3D=3D SPI_MEM_DATA_OUT && hdr =3D=3D FSP_WRITE_MAX))
> +		return -EOPNOTSUPP;
> +
> +	if (op->data.dir =3D=3D SPI_MEM_DATA_OUT)
> +		op->data.nbytes =3D min(op->data.nbytes, FSP_WRITE_MAX - hdr);
> +	else if (op->data.dir =3D=3D SPI_MEM_DATA_IN)
> +		op->data.nbytes =3D min(op->data.nbytes, FSP_READ_MAX);
> +
> +	return 0;
> +}

[Severity: Medium]
What happens when qspi->window_size is smaller than an attached 3-byte
addressed SPI NOR flash?

spi_nor_spimem_check_read_pp_op() probes dual and quad reads at addr.val =
=3D=3D 0,
where msc313_qspi_supports_op() accepts them without checking that
qspi->window_size covers BIT_ULL(8 * op->addr.nbytes).  Once a read reaches
or crosses qspi->window_size, msc313_qspi_is_window_op() returns false,
msc313_qspi_adjust_op_size() falls into the FSP branch without checking
op->data.buswidth !=3D 1, and spi_mem_exec_op() immediately rejects the op =
with
-EOPNOTSUPP instead of falling back to 1-1-1 reads, leaving the upper part =
of
the flash unreadable.

Rejecting multi-line reads in msc313_qspi_supports_op() when
qspi->window_size < BIT_ULL(8 * op->addr.nbytes) and rejecting
op->data.buswidth !=3D 1 in the FSP fallback of msc313_qspi_adjust_op_size()
would prevent selecting an unsupported mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211204902.2497=
797-1-angelo.compagnucci@gmail.com?part=3D2
