Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925047;
	b=dWMbygg3F5dLY8gvKjUNWniQDl6TiuUOOP9Vfjz54qm0wT95RiRQG9u1GUL4DOIDBT9o
	 AMLYDEAcy5JfRDLnlYzsQsrNqqslNn4moWh3P7DAa9gn49T2NNOD0lWtZTYl4GxSAwTyQ
	 6b/RuYGTHpKqIB3e6G1tzBR8T3cbXRHptvE96OmnM9lfFQ8yMmSpGMkAjy78UYDjmAUxb
	 NxsIK1pK34ycudTBKg/6mxnCNbMOYSIMJZlnJU5jYeOiHcyTaV+QMcWYlIij+8ubuHWaf
	 E+IPD7v71toGKb43jxPoRhZBL15wtjq10CM72HzqPZogMICZZ+8uu1fiagWPpNKUkpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925047;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l4SWdB9vPHv/+nH+JR7oJB+2IeqWCg7OW1hMQS+GXTg=;
	b=5djQmqcj94kyxfZXfeXKernkkuDO39vxSHkX+Z8r6ymuY+rpqz2UDjPUtl2HaeGNtMjn
	 bU8zyVeRK0JloypFGGDNwGZq3M12HGUzEKytlTO1nnw32ZgvkC947uPqlMK0g1lPmdoY1
	 UVVO+vQZTOHtGcREvGoVKEe85z98J+YUaftoU2KXzTdM1UTEIoY5AMuM78xjvfA70R50P
	 MWchN/k7SmnrEbEdE3YAD+lO3QPAx326tf+ObE4BnRQ/uX6Yg7sMsYnQZ2MBpAFv1EzfH
	 NIHt/sfSx658AAS0erlGg80FfaZ4cTy85cR02vLfnwUF8pB5nyXeIax5N87U9XdWpNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2noVGqY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B72606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2noVGqY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C702D1F00A04;
	Thu, 10 Dec 2026 17:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925047;
	bh=l4SWdB9vPHv/+nH+JR7oJB+2IeqWCg7OW1hMQS+GXTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c2noVGqYpZbErfuKCiw7nIPGEXi7Zruieh3R1/4A6ibavtSFDKwhbyJSrYTPie6LU
	 bFfnEcdv3IRwsEU98aaehAbd6c9iuAbH4xgLdkTPFUr5U99EOmDonIFiKP+hB6MNmk
	 8VcTP0D1CZQPH0tVOHGveSgh/BROqny+elXxdbUji0N68k95X0diZL/4jmd4kpiIK9
	 wT26zULsXWTKhJOMMFJozr9AGIUwaIa5n97dNuinQZYbvvJ4WorkOU6loSdk0AvWmg
	 EPLE4tUAZ5R14wiukZ9RRHWA8nImx2HVHqpCU5Mf5bW+UnSwAF9L8JRybXpKhghpCg
	 e7ES5P2InG6XA==
Message-ID: <sashiko-outbox-261782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/3] net: pcs: rzn1-miic: Add resets to rzn1
 info structure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Hendry" <khendry@reliablecontrols.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261209-miic-reset-consumer-v2-2-6fb77b895200@reliablecontrols.com>
References: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
 <20261209-miic-reset-consumer-v2-2-6fb77b895200@reliablecontrols.com>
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
Date: Thu, 10 Dec 2026 17:50:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: pcs: rzn1-miic: miic_reset_control_init() swallows reset
  lookup errors
--

commit 7b76cb2ab3071a06d06855cf83325551ff3276f5
Author: Kyle Hendry <khendry@reliablecontrols.com>

net: pcs: rzn1-miic: Add resets to rzn1 info structure

This commit adds reset IDs to the RZ/N1 MIIC SoC data and introduces a
reset_required flag so miic_reset_control_init() can succeed when resets
are absent from the device tree on RZ/N1.

> diff --git a/drivers/net/pcs/pcs-rzn1-miic.c b/drivers/net/pcs/pcs-rzn1-m=
iic.c
> index 682a73cf5a87d..af9c6f2a48d84 100644
> --- a/drivers/net/pcs/pcs-rzn1-miic.c
> +++ b/drivers/net/pcs/pcs-rzn1-miic.c

[ ... ]

> @@ -766,9 +773,12 @@ static int miic_reset_control_init(struct miic *miic)
> =20
>  	ret =3D devm_reset_control_bulk_get_exclusive(dev, of_data->reset_count,
>  						    miic->rsts);
> -	if (ret)
> -		return dev_err_probe(dev, ret,
> -				     "failed to get bulk reset lines\n");
> +	if (ret) {
> +		if (of_data->reset_required)
> +			return dev_err_probe(dev, ret, "failed to get bulk reset lines\n");
> +		else
> +			return 0;
> +	}

[Severity: Medium]
Does returning 0 here swallow real reset lookup errors on RZ/N1, such as
-EPROBE_DEFER?

When DT resets are present but the reset controller has not registered yet,
devm_reset_control_bulk_get_exclusive() returns -EPROBE_DEFER.  Returning 0
skips reset_control_bulk_deassert() and lets miic_probe() proceed into
miic_init_hw() while the MIIC hardware may still be held in reset.

Using devm_reset_control_bulk_get_optional_exclusive() when
of_data->reset_required is false and always propagating non-zero errors via
dev_err_probe() would handle absent DT resets while preserving probe deferr=
al
and other failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-miic-reset=
-consumer-v2-0-6fb77b895200@reliablecontrols.com?part=3D2
