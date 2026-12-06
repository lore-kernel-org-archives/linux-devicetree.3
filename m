Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568866;
	b=vJViAw0bajggaoBix0lJrsSj8r+GhOCNp9kCUoI7l2p6Y53HHQC/TBQs36ySUhjCsf46
	 00G6lfDApy311G5TE9ywlzUnIJ2n8M1lhWnPlzvU5wmcJfMVVELgkY7ylYT1LQVu35XxO
	 dZEtWw7wAA5f/LVoXQqebD4TLzssFDs4aHAicRk8KFXs0iBkEP+Pv3sR3ZZNEZOEeVpZW
	 7DWN7MYJ7JZf0pFr2y/HL3BPosRBeCZoTo7NXDpmEm5qfLXuFjLP6Dcfhe2JXde8b3Kw4
	 NrE5+ky/3XeH1Xvp+dCirRfjbukap07X4ZOrmyPrsZ0Tn8erERIxQzsp+BA6jyZzhnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=j0kGETO5ZUPkUGNBQu4QDWWzmnPv6lUaHSBItvEtaeA=;
	b=uNq4i4Ch6b9n4sD1enjo3qkG+Y8bWGsfBIc7SAp/ru0IR9fsCieGV5QB3OsXdea9q0L6
	 ZCA2Y3IR7NphWOFRhk/icXXDbn5YKg6ovBVKoK+d9p/4M6sDyyckDRnscRkSoHM2CrrSD
	 2NmG2VikSkQuOD9G9t/qKZm6sRYWbSDVkvvSUoqQItgAW0ulQYZHxY1knd6MfzuAYvt++
	 xQsgJn16unBXGZkZOjnt3vTbG81Lc7u2IDiYhg/YXthszzBBzzFjoEjpQLDu779kZIRJJ
	 dMXl665Xbcmu3LziZgWk525s3zazMinfWOsvswWMjFSbuwbov5XzBrQZkpHt3QMFQdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knqPL718;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2EC606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 14:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knqPL718
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F861F0093B;
	Sun,  6 Dec 2026 14:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796568865;
	bh=j0kGETO5ZUPkUGNBQu4QDWWzmnPv6lUaHSBItvEtaeA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=knqPL7185hzwWW+mo2Nmp0SHBCF3n0bHfv9XvyivdH95IRCi01AE4MZMag6XKcCZ2
	 va8O785AdA+cWk3ZlhCzTeyoKQ8hd/pq8ipouoEt+tY0w7vYFwkLnaasi8O61pJJX0
	 Y79g3x857rNU8niP1fIwv5YnjE4uCbf2qDiVrseUNRTzfCu8JuOADx6HyBdV7Ug40e
	 AVcs4gj5x1tO11DXIjO2AwCQJbHIRtWsjxmcfT+NSb3T55w9KiW9Ht3oVXPNNcuTZT
	 hpR58yGXk5nvrOGzueZ8n8a9xpYKb7Ky8ZkcrndHNwCdIXsY+yln/+ETjEdO4jNlZi
	 EISHm91YLYMGA==
Message-ID: <sashiko-outbox-252494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
 <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:54:24 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mtd: rawnand: cs752x advertises standalone DATA_IN/DATA_OUT
  patterns
- [Low] mtd: rawnand: declare __free(device_node) flash at
  initialization in cs752x_nand_probe()
--

commit 7881c62859dd5751f3a45cbd2bfa6122a33222a2
Author: Fil Dunsky <filipp.dunsky@gmail.com>

mtd: rawnand: Add Cortina CS7542 controller support

This commit adds a programmed-I/O raw NAND controller driver for the
Cortina Systems CS7542, supporting software ECC and 256-byte hardware
Hamming ECC.

> diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs=
752x_nand.c
> new file mode 100644
> index 0000000000000..6b82f1214ed3f
> --- /dev/null
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c

[ ... ]

> +static const struct nand_op_parser_pattern cs752x_nand_patterns[] =3D {

[ ... ]

> +	NAND_OP_PARSER_PATTERN(cs752x_nand_exec_subop,
> +			       NAND_OP_PARSER_PAT_DATA_IN_ELEM(false, NCNT_EMPTY_DATA)),
> +	NAND_OP_PARSER_PATTERN(cs752x_nand_exec_subop,
> +			       NAND_OP_PARSER_PAT_DATA_OUT_ELEM(false, NCNT_EMPTY_DATA)),
> +	NAND_OP_PARSER_PATTERN(cs752x_nand_exec_subop,
> +			       NAND_OP_PARSER_PAT_WAITRDY_ELEM(false)),
> +};

[Severity: Medium]
Should cs752x_nand_patterns[] omit the standalone DATA_IN and DATA_OUT
patterns?

cs752x_nand_pio() resets the controller FSM with ECC_RESET_NF_RESET after
every sub-operation, so split continuations are not supported.  Advertising
standalone DATA_IN makes rawnand_check_data_only_read_support() set
supported_op.data_only_read during nand_scan().

If copy 0 of an ONFI or JEDEC parameter page fails CRC, nand_onfi_detect()
and nand_jedec_detect() will then issue standalone nand_read_data_op()
calls across the FSM reset instead of nand_change_read_column_op().

Advertising standalone data patterns also lets nand_op_parser_exec_op()
split unsupported multi-phase operations across FSM resets rather than
rejecting them with -ENOTSUPP.  Dropping both entries keeps parameter page
fallback on nand_change_read_column_op().

[ ... ]

> +static int cs752x_nand_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct cs752x_nand_host *h;
> +	struct nand_chip *chip;
> +	struct mtd_info *mtd;
> +	struct reset_control *reset;
> +	struct clk *clk;
> +	u32 cs;
> +	int err;
> +	struct device_node *flash __free(device_node) =3D NULL;
> +
> +	if (of_get_available_child_count(dev->of_node) !=3D 1)
> +		return dev_err_probe(dev, -EOPNOTSUPP,
> +				     "one connected NAND target is supported\n");
> +	flash =3D of_get_next_available_child(dev->of_node, NULL);

[Severity: Low]
This isn't a bug, but per the cleanup.h convention, flash can be declared
and initialized in a single statement right after the child-count check
instead of being initialized to NULL at the top of cs752x_nand_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-b4-cs7542-=
nand-v9-0-b79bd1478bec@gmail.com?part=3D3
