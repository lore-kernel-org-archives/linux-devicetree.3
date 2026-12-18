Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578835;
	b=y/BIMda7IUATw/49+8CDqT5lA4PKg44W5UmUEFdLkfWpTG/2okLqM2A2uSxJIiMvtxdE
	 uAr4NP6QfuWBtzbcgT6Y+5ybmYTP+Jj0x0sALbZC90YfItRGuA4cbfDDgGamIGp/4Vcbt
	 DoLnqORDKkcsyobqsvbkh+DCJj7EL7h5NHs0xbsmT/OYVwVXTTFrKF/5u/OwXbWMIhf9N
	 bX3hB+lAuxx05ITyHKtSfFJetzhH6ji99QMcALq58hsq3vQMKDuW2zsU8Y6fYhwu5jpwD
	 G3B/oo7x2rROKxyLpOx4imH6aeWxMxHlA4/m1jbF0BQa9+PpUUoaN+bjQ/TM76jJzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DSszhx9B5sFWyiVA6C+VhTAqzSVabmMzo3EmGWs/mWg=;
	b=Ycv2l/EoDF4YzUwH/VgJutvl3q5paiYT9AOgQebcHBt+wD4SouhSWSycYMSJ5NBcJY17
	 wTkTUr47a6LswPeLf0sKmnX7lNrxDRgEndzmMoSdrPjXEftuTtOwqMX3SOoeuWuzATLpB
	 szitN72w6TNhLnr9o9pvXkVnZaB1qpoPW5dOT2J3WOJ5PdDQ+yO/P0/XUww7YW/1fXnnz
	 wa86Ad9rSlb0AI36pDmtvUQ5PrqdzF/iDT7kJvJIfae0LzNpBj5PUz6IIpWgrwE0yCnvS
	 siWs9auT/fa881kcHs4cyyiO++L/trSx0vpzfltHS/AxqBNY+m4DEFLl4xt5YCrHA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFWlonkK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3E8606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFWlonkK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 632941F000DB;
	Fri, 18 Dec 2026 07:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578835;
	bh=DSszhx9B5sFWyiVA6C+VhTAqzSVabmMzo3EmGWs/mWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WFWlonkKYo/pelMN0MbzTe61e68seL5JA9NmgoC0P65cPoRiRGcRB8I+JW0NxRm1W
	 rRJCyNJyv4sx01eJErAq/UEg4lwYB1XfV/vBIlePtzTR763/GxMzkRvWqTkCDlH0LA
	 0FSnBFToOBWKT90qA4mXTu57wbbQLRXQWz18nZKHdIHKwcd2OimIfv7tubJK6PEGDT
	 MXBgtsPB1SvzrBaJxfIrwXcpr6YXjPfjEVMDaVQ4jvlNc61yG6FFXsMvj0mh06DR5e
	 WXW7j++OsKZoqDhM455ntS9VlyEWIaraO9/Z0gjOMV8YxK6XJjv0PT0R8KIpCq+wfq
	 5C/VfXuam9UNw==
Message-ID: <sashiko-outbox-276903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] spi: dw-g2: Add support for indirect read and
 write for spi-mem transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218071053.127477-4-prakriti@synopsys.com>
References: <20261218071053.127477-1-prakriti@synopsys.com>
 <20261218071053.127477-4-prakriti@synopsys.com>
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
Date: Fri, 18 Dec 2026 07:27:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spi: dw-g2: polling timeout in dw_spi_g2_indirect_read() omits
  header/dummy
--

commit e465eed7a7fdfd5ff758b70e02d2a658abdac422
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for indirect read and write for spi-mem transfers

This commit adds FIFO-based indirect read and write support for spi-mem
data transfers in the DesignWare SPI G2 driver.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> index 9e195d92ad9d3..65b933a2b77cc 100644
> --- a/drivers/spi/spi-dw-g2-core.c
> +++ b/drivers/spi/spi-dw-g2-core.c

[ ... ]

> +static int dw_spi_g2_indirect_read(struct dw_spi_g2 *dws,
> +				   const struct spi_mem_op *op)
> +{

[ ... ]

> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0, op->cmd.opcode);
> +	if (op->addr.nbytes)
> +		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0, (u32)op->addr.val);
> +
> +	dw_spi_g2_cs_assert(dws, dws->cs);
> +
> +	ret =3D dw_spi_g2_xfer_fifo(dws, &dummy_buf, 0,
> +				  op->data.buf.in, op->data.nbytes);

[Severity: Low]
Can dw_spi_g2_xfer_fifo() time out prematurely here at low bus speeds?

dw_spi_g2_xfer_fifo() computes its deadline from max(tx_len, rx_len), so
passing tx_len =3D 0 budgets only for op->data.nbytes plus the 10 ms
DW_SPI_G2_XFER_SLACK_US slack.  It omits the instruction, address, and dummy
cycles that must shift out before the first RX byte arrives.

Near ctlr->min_speed_hz (for example, a 1-byte 1-1-4 read with a 4-byte
address and 8 dummy cycles at ~1.5 kHz), the transfer takes ~33 ms while the
deadline is ~20.5 ms, causing a spurious -ETIMEDOUT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218071053.1274=
77-1-prakriti@synopsys.com?part=3D3
