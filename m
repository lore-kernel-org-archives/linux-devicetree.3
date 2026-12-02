Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218075;
	b=ohr07X2oO5foJW6feYqILrqETFHW7gd6Q7O8gXzmUJuF977hdnDvvuPHvbQH5tdv4EK7
	 5Bupco3yClL5PhEvdkLwHLHswUpyZOUCoJAuDj5wDpjpIUUP42QiLaOBMcjxK8okmJqvX
	 UEsOZREv8F3yQdBzmeIWJvhouZXxg10GzKHgnWxsKlX+PBg285LnxfL8iC/KtdfgVBqil
	 wx7LNZ5OrYMPV/BEATNQtBoBIuxfJnCw6aM1yEq3FFSrMqmEmyT9UPsaWf7MYzd+3Lk5I
	 io2ai6QKvMcGPTtVn48y44/q9OY+oXzEARWivWUs7eCcUciTo2LkZWIUHISv3Xhd/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6WEpuUfVK2230cipxvX0ZtEWF1J4F5cxCiRRNdrXyow=;
	b=BTrZAg7MV+DEFgAtaTN6SaAWQnz2RaBFnX0H+wDMiV+mYHlS92fnUijVMR+DLcmHDkGU
	 m2wo14/7Z1f0I3gi0wkMZffGMWpQSlgG+E6XheVIpPsoZHKdtoC8+yIIgJVi8wir7+OO1
	 PNaDGEPN4AXPxHMsD/M0AZwDa1pglsyiq2ALmjE1gDoAnDw5cKOfeCxpFcDNh6cJ6Bhws
	 4rra/Pw3n5mL0MG6bHgfmF1SFwdZfe7Sawd+poIKlQ8GP2NL2p2R07qpgJKY/ZlLRkSMK
	 Pa4TeGb2tupKCG+KDTJsyE60hmQGllKPKbKS6ZvpT+GmNz/MyUHvNttA8H+LNZ3eHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbpaBewb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804EE606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbpaBewb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B88E1F00893;
	Wed,  2 Dec 2026 13:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218075;
	bh=6WEpuUfVK2230cipxvX0ZtEWF1J4F5cxCiRRNdrXyow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MbpaBewbGDWWP6dKPTDh+WFIBR9cZPWvBWwHPZmeEBD/+Ejcgr3jPPRF7bv5kFI5f
	 l43KwM616/VE9yzM3NtY+vtJ/BVDpBA/b11Fr/cIdIdMhx65t/kWsINCRjBZnssDOS
	 0SmqFDC3X2ICLmBDd8maFas+B+Kq/S3S6AkB6PwRCBBHyjJ6uiogLscBm6t1l2G9rM
	 c8HAWV0UlCBpwNmQYGJP/jTWtF9R5hQva4QFWLhKDcz6jSwntvPu0dLzGALBuLR5Ww
	 n6rU330PJqU8J3FJMCvK9AU/wY/hRh7OOFZEH916to61pT4K6TPOxR8TfeFDxq+yeE
	 fbpxYI27T3yOA==
Message-ID: <sashiko-outbox-245877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] spi: cadence-xspi: Handle SDMA errors in
 cdns_xspi_is_sdma_ready()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202132135.470814-2-paul.cercueil@bootlin.com>
References: <20261202132135.470814-1-paul.cercueil@bootlin.com>
 <20261202132135.470814-2-paul.cercueil@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:27:54 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] spi: cadence-xspi: uncleared SDMA error bit in
  cdns_xspi_is_sdma_ready()
--

commit 122949242af56dfda1b41fa7001f1b06306596ab
Author: Tanmay Jagdale <tanmay@marvell.com>

spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()

This commit updates cdns_xspi_is_sdma_ready() to poll for
CDNS_XSPI_SDMA_ERROR alongside CDNS_XSPI_SDMA_TRIGGER and return false
if an SDMA error bit is set.

> diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xsp=
i.c
> index a42fab719b7af..f5106df933552 100644
> --- a/drivers/spi/spi-cadence-xspi.c
> +++ b/drivers/spi/spi-cadence-xspi.c
> @@ -1236,12 +1236,17 @@ static bool cdns_xspi_is_sdma_ready(struct cdns_x=
spi_dev *cdns_xspi, bool sleep)
>  	if (readl_relaxed_poll_timeout
>  	    (cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG,
>  	     ctrl_stat,
> -	     (ctrl_stat & CDNS_XSPI_SDMA_TRIGGER),
> +	     ctrl_stat & (CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR),
>  	     sleep ? MRVL_XSPI_POLL_DELAY_US : 0,
>  	     sleep ? MRVL_XSPI_POLL_TIMEOUT_US : 0)) {
>  		return false;
>  	}
> =20
> +	if (ctrl_stat & CDNS_XSPI_SDMA_ERROR) {
> +		dev_err(cdns_xspi->dev, "Slave DMA transaction error\n");
> +		return false;
> +	}
> +
>  	/* Clear the flag */
>  	writel(CDNS_XSPI_SDMA_TRIGGER,
>  	       cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);

[Severity: Medium]
Should the error path clear CDNS_XSPI_SDMA_ERROR (and
CDNS_XSPI_SDMA_TRIGGER if also set) in CDNS_XSPI_INTR_STATUS_REG before
returning false?

CDNS_XSPI_INTR_STATUS_REG is write-1-to-clear, and polled callers such
as cdns_xspi_transfer_one_message_b0() run with interrupts disabled and
do not clear the status register on error unwind.  Leaving
CDNS_XSPI_SDMA_ERROR latched will cause subsequent calls to
cdns_xspi_is_sdma_ready() to immediately see the stale error bit and
fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202132135.4708=
14-1-paul.cercueil@bootlin.com?part=3D1
