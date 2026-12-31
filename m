Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692395;
	b=i5UgUSjiaIh5DqrE7v/VlxMVDXM2rTbpgVBHj9iyd3ZshU8xQd/tdGbg3lAHgHpqfe8t
	 EzByQcoyUhISf/4QUqNZYv02+Y/TamGXBWa2anfmqXtMLQgInueG/cMaYk1vDfx1b2f5/
	 30KcDKsfzUsoUKvLsMzetvLbFcUVX8j+LHsN0ECKJHQ/dCV+IoRRQT4kTqoDxCT2HkTEw
	 8GmR4JHSjXWgulxw1SxeIMfdiGX5IK57dhBdbhBpS1Pg6bzm5hU+FCo/lnYNrkF9mEER/
	 btHU9UN5dUxxQNiO9HwgQG0VPUPOHD4EGkImSKEJOnytINhaewA48Q9ud3ZkEKpuUcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TAEEenFsERVOzWcRz+22qTtmfvu/5wJS0hS5CDqWQvE=;
	b=yCbHF2PmHRx5WCAgRzJ2ONO/AEI59XPDsDg+R7u/3Ib8oGTt9DZQnM0+gkT/xf68IjcJ
	 kL3F3E1l/EvRZLkEbRM9F3KSDiNqG8zoA9CQ7D8WShdFfruCKndB7IKTi33VTcaOHWTSN
	 4/1pb+ZxMnOr2rMp/Zc3VJWfqcZqetRB7iHrC8iiSvPSYbN/vIe/YLA5BxScxOyta0T7S
	 /diOJuOsBB0NV0aeZFpaECqfoIlzpd4TcFWgHYXLI/JSinogN/KkqIJvYsjQnUezj/5C6
	 /GXVUlH7iBQWRXFZMYMuJ5xTCBItbCdXrj5Ip+LCaPTrmc4TSdKxHi42SVjSeJhU/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH2SsG4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0498D606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH2SsG4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3DD1F000DA;
	Thu, 31 Dec 2026 04:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798692394;
	bh=TAEEenFsERVOzWcRz+22qTtmfvu/5wJS0hS5CDqWQvE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gH2SsG4fbAUAXsEIer8sSCxQlmdS0XtRn5Ijou1BK7Z6wvuo0TOi+6qjrumLPIknV
	 c/WNLF4hl7vFVmPQKJ9eLjrELvUf6fa/Dmz398Kq+cFyFlLyJ6GUiA2WfhcinvWD+d
	 4hzt0absBnZAVwLAgjFVsOtECRXBlmw5Kk/HIKVA+m/gwZNKF5mHeN7HhiP1RZ6rnu
	 JGBVcyPJopdyDMgzasVr+JHb+ijbm/1P5/g5fotkZ6QsnBIzeh1OGiuijq6FYIkRcz
	 t16Ew39MXB0ZMcCx+rOpBB6l+Pfbdu6JtCMmswnS/K6vD3PHMJbGNXgVFk0lLSx0EH
	 6LdJI3KZYWlvQ==
Message-ID: <sashiko-outbox-293587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 16/19] mtd: spinand: negotiate optimal controller
 operating point before dirmap creation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261231042344.2052320-17-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
 <20261231042344.2052320-17-s-k6@ti.com>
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
Date: Thu, 31 Dec 2026 04:46:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mtd: spinand: spinand_execute_tuning() leaves write enable latch
  set
--

commit 6930e4f0941b11af936ffea7692722b490db5045
Author: Santhosh Kumar K <s-k6@ti.com>

mtd: spinand: negotiate optimal controller operating point before dirmap cr=
eation

This commit adds controller tuning negotiation via
spinand_optimize_controller() before direct mappings are created,
trying ranked read variants and falling back from ODTR to SSDR if
needed.

> diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
> index ebd34903f7f88..8cedb87dfdac3 100644
> --- a/drivers/mtd/nand/spi/core.c
> +++ b/drivers/mtd/nand/spi/core.c

[ ... ]

> @@ -2080,6 +2174,400 @@ static void spinand_cleanup(struct spinand_device=
 *spinand)

[ ... ]

> +static int spinand_execute_tuning(struct spinand_device *spinand,
> +				  struct spi_mem *mem)
> +{
> +	int ret;
> +
> +	ret =3D spinand_write_enable_op(spinand);
> +	if (ret) {
> +		spinand->max_read_op.max_freq =3D 0;
> +		spinand->max_write_op.max_freq =3D 0;
> +		return ret;
> +	}
> +
> +	return spi_mem_execute_tuning(mem, &spinand->max_read_op,
> +				      &spinand->max_write_op);
> +}

[Severity: Low]
Does this leave the flash write enable latch set after tuning returns?

spinand_execute_tuning() calls spinand_write_enable_op() unconditionally
and never clears the latch on exit.  Even when tuning succeeds, a
controller like spi-cadence-quadspi only issues a program load to cache
without a program execute, which does not clear the latch in hardware.

Because spinand_init_flash() has already unlocked all blocks, the chip
is left write-armed after probe, including when tuning is skipped or on
read-only devices.  Issuing SPINAND_OP(spinand, wr_dis) before returning
would clear the latch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231042344.2052=
320-1-s-k6@ti.com?part=3D16
