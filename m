Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235161;
	b=wyZ30C+MkxALJxklY12vD3f65n5qSMzLAj3B66qQFb40R9shLkwjeRpdQ4rIMLqh6phJ
	 5CSVdofbs/tL9krc+NfUgRpf3MyQGms19ThfSvWMlxiyLexGuwJtGNUe9X/4vTF1jddL8
	 7fj3vuQ8/qGCvuJwcmQ4bN7MnD77xqJvLHsa4tVq+fQFgKkSreOKJJXosSNRCs4cD6obH
	 UzcmwA14NeitApjnPqSHWYTp9S+6vD1p3j9kO1NrWG4PImRUK0C/xTqXNC31gmwpv3MUS
	 nlykYqqPc2lAJLChGOi2DdMegsOe8zK8XzBvmte0NDHpPd92/fe3LaQt7u5SdpeOs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ILM5fifmv5GyQeO4uEYK8vq3++p8ROrOTFKJM61ySzM=;
	b=aL59P01htC8Nabl/X1xbK54YPisdjd7ka84EdQoai/IrDlkLmA6BCJwZsKUlq7Wa+JQg
	 LxF+OjNuRMT8x8vb/1NKkZeRgxBGIFaHZVIfVvydPLvI84XFauXfp2e1oS4aT/R+5Mueh
	 M6qtSP0IjofgrC18vPBtfeuu0eojwdkkYEg+AwDvsIzU7gqcw5ZKR0xKuE8fml7mY101n
	 yVQCyQvwUwUHyUwKA3jFWUx269sLDpvXbxfQe/3La7JW0lDz9O5Ltfz2DpvlLyaQeVteX
	 0LnstT43giSxIxXahAp8AEAAmdIdpyMKth6cail1chp56XEobX17pOcH4EYlhus1GPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L93T77G+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BE0606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L93T77G+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE0C1F00936;
	Mon, 14 Dec 2026 07:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235160;
	bh=ILM5fifmv5GyQeO4uEYK8vq3++p8ROrOTFKJM61ySzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L93T77G+UEROAdYQH5w4ccERlTAvhIFN887hKVDS2bb1IIuRZxJihYoXXHZkzH3NB
	 ObTXhNtAlSUcnCZjbSgnBeY+ZBObYpFCcdYyrUVfAZTMFJUn1ApYivD//d3ME929Lx
	 cgxzp4B+c5arK7/Co9z4KEdkg4+b2vizhbJv29P5wjzcr9UXHS/LTyzc01JSi5iYEN
	 Vo5XqCev1hM3/qqTW49dNsC91ebEHktOWq5Hn9zGQCPowhLWxgMLFw5uEEt6iS9lRN
	 YLYtD/9totcWiVUC30I+T14IuhAehm5c0BbwY0IDJETb9ozCz7aaGKPFRGrCRWsCEh
	 sV3ap/ZgaA7uQ==
Message-ID: <sashiko-outbox-268050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] interconnect: qcom: Add Camano interconnect
 provider driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-camano-icc-v1-2-c033a3a011a0@inferno0230.in>
References: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
 <20261214-camano-icc-v1-2-c033a3a011a0@inferno0230.in>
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
Date: Mon, 14 Dec 2026 07:59:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] interconnect: qcom: camano: missing qos_requires_clocks on
  clock-gated NoCs
- [Low] interconnect: qcom: camano: regmap max_register set to MMIO
  region size
--

commit fd1b576d5318fe95c33a8681a60792237a3b0f71
Author: Aditya Choudhury <mail@inferno0230.in>

interconnect: qcom: Add Camano interconnect provider driver

This commit adds the Qualcomm RPMh interconnect provider driver for
Camano-based platforms, along with its Kconfig and Makefile entries.

> diff --git a/drivers/interconnect/qcom/camano.c b/drivers/interconnect/qc=
om/camano.c
> new file mode 100644
> index 0000000000000..4f34e1b8d66f5
> --- /dev/null
> +++ b/drivers/interconnect/qcom/camano.c

[ ... ]

> +static const struct regmap_config camano_aggre1_noc_regmap_config =3D {
> +	.reg_bits =3D 32,
> +	.reg_stride =3D 4,
> +	.val_bits =3D 32,
> +	.max_register =3D 0x14400,
> +	.fast_io =3D true,
> +};

[Severity: Low]
Should max_register be 0x143fc here, and similarly reduced by reg_stride
across the other five regmap_config structs in camano.c?

In regmap, max_register is inclusive, whereas 0x14400 is the byte length
of the MMIO region in the DT binding.  Dumping registers through regmap
debugfs calls regmap_read() at offset max_register, performing a 4-byte
out-of-bounds MMIO read past the declared window.

> +
> +static const struct qcom_icc_desc camano_aggre1_noc =3D {
> +	.config =3D &camano_aggre1_noc_regmap_config,
> +	.nodes =3D aggre1_noc_nodes,
> +	.num_nodes =3D ARRAY_SIZE(aggre1_noc_nodes),
> +};

[Severity: Medium]
Is .qos_requires_clocks =3D true missing from camano_aggre1_noc,
camano_aggre2_noc, and camano_pcie_anoc?

The Camano DT binding requires clocks for these three NoCs, and all three
define QoS boxes.  In qcom_icc_rpmh_probe(), QoS setup is only skipped
when num_clks is 0 if qos_requires_clocks is set.

If a DTB omits the clocks property, qcom_icc_rpmh_configure_qos() will
perform unclocked MMIO accesses and risk an external abort or bus hang
during boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-camano-icc=
-v1-0-c033a3a011a0@inferno0230.in?part=3D2
