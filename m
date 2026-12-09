Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809391;
	b=dI+FqQlo2ctY3R6pf68oRSM8IjgivVluBGoRmaGCRUvt+p51h5r/cfTg//cjODJ88xlh
	 /8D7itIzpbnomPTszPXCOQpv1qPJA5gPlzxoCk9VrMj46udRaHTXtke0g9B76uQC9B1Ch
	 suGzNACzY7MDVUanuOIwIb7foyh5sHP9YQesPSq6Jak1o5ZAJDTBUAEC2HQcl/mbZU7xk
	 xUbMycgUScoVIrf4phHBkEh5sMioINMXikRmnCzleRfVoe6cleZTPRl/gU0l+W474gFVd
	 6s1tq7X63a87jEk/8PrjBnovlwWouJpiwU/pm57FkVnWUplLWlY5TRqe58ElxbJIjsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=73EXKnATHzzMWH3iPU4Vzr4dHiyPYqdliko6FmdhNRw=;
	b=06Sf93WTfVng5HgBTqhE+EHmAArqeKTvCFsw2surKogK8SRYNJKy/Oo5IEDtRgW+c/Xq
	 Vj1WEoenLWT+422lj/AwzUHGHtI6h6HEVQEUfKeo4pIp72bwJRcFkZp5l2zrcalt1BS34
	 kYkNe6GIwS2G4vbfXHaHzMi4KYdKDTb8Mr1dvrupnn5PvAotRrqlqJFjyzmQyw+NsQFTJ
	 bLxDe7guvxk0aJPlSTW0Iee4S2429xN85k0yD5VOcW8zQUt/4NNqpKK/lnNgTRiwIIv8G
	 ZtpmpCwveTVYKiyIspQxiTkvGBopAIZ0nB8ebWGK0UFeUqkAIbeJzAjiqrDD6IJDTYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdzuG7v4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A20F606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdzuG7v4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7341F00A04;
	Wed,  9 Dec 2026 09:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809390;
	bh=73EXKnATHzzMWH3iPU4Vzr4dHiyPYqdliko6FmdhNRw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PdzuG7v4TNMVn9lN8kBmsb2tUR2JTXLi7dKBiUDfdOCN6NFZDyWgF/fFHfdEEslyf
	 mOPxonTeIwmGKOEkrXNpIMnt7UdEDs1dVeyKjTDDMegOKB7PkO06J5LeA4uXvlUEN9
	 pMT4RX0RobQsnbobys9oHLTIWvjoSSu9GYsm1gLPylFt+2P3tRb6ZhhanrgqZ6olS+
	 N9c1Xkp6kCYWVQYuPl4WrGEck9qQw2KQ4rKWp6c+Qp5kMGQRFWypw4n7Dp/JBPjD4v
	 KPCwzI7WK0JKuqPvKBeHvnsV6VPlqGyKw0BMCq8AJ9CKbHzKppOJQY0tH3GYaIv6Q9
	 e8wowg/VxlmwA==
Message-ID: <sashiko-outbox-258427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] thermal: qcom: tsens: add hardware-bin
 trip-point filtering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaurav Kohli" <gaurav.kohli@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-thermal_bin-v4-4-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
 <20261209-thermal_bin-v4-4-5edbbcddbca1@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 09:43:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] thermal: qcom: tsens: silent 0 return on -ENOENT for secondary
  nvmem cells
- [Low] thermal: qcom: tsens: unnecessary devm_kmemdup() for probe-only
  hw_bin_info
--

commit bf7c78d274f89a91065e121523403c5b89b38bd6
Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

thermal: qcom: tsens: add hardware-bin trip-point filtering

This commit adds per-SoC hardware-bin fuse reading to the Qualcomm TSENS
driver and passes the resulting bin information to
devm_thermal_of_zone_register_with_bin() so thermal OF trip points can be
filtered by hardware version.  It wires up descriptors for x1e80100 and
sc7280/qcm6490 and registers their compatibles in tsens_table.

> diff --git a/drivers/thermal/qcom/tsens.c b/drivers/thermal/qcom/tsens.c
> index bca3fb1d2bf99..827bd828c70ae 100644
> --- a/drivers/thermal/qcom/tsens.c
> +++ b/drivers/thermal/qcom/tsens.c
> @@ -71,6 +71,170 @@ char *qfprom_read(struct device *dev, const char *cna=
me)

[ ... ]

> +static int tsens_populate_hw_bin_info(struct tsens_priv *priv,
> +				      const struct tsens_plat_data *data)
> +{
> +	const struct tsens_hw_bin_desc *desc;
> +	u32 fuse_vals[TSENS_HW_BIN_MAX_CELLS];
> +	u32 hw_versions[THERMAL_HW_BIN_MAX_LEVELS] =3D { 0 };
> +	unsigned int hw_count =3D 0;
> +	int i, ret;

[ ... ]

> +	for (i =3D 0; i < (int)desc->ncells; i++) {
> +		ret =3D nvmem_cell_read_variable_le_u32(priv->dev,
> +						      desc->cell_names[i],
> +						      &fuse_vals[i]);
> +		if (ret < 0) {
> +			if (ret =3D=3D -ENOENT)
> +				return 0;
> +			if (ret !=3D -EPROBE_DEFER)
> +				dev_warn(priv->dev,
> +					 "failed to read nvmem cell '%s': %d\n",
> +					 desc->cell_names[i], ret);
> +			return ret;
> +		}
> +	}

[Severity: Low]
Should -ENOENT only return 0 when i =3D=3D 0?

On a multi-cell descriptor such as tsens_hw_bin_desc_qcm6490, jtag-id can
succeed while feat-id is missing or malformed.  nvmem_cell_get() converts
non-EPROBE_DEFER errors from of_nvmem_cell_get() into -ENOENT via
nvmem_cell_get_from_lookup().

Returning 0 on -ENOENT for i > 0 skips both the per-cell warning here and
the fallback warning in tsens_probe_common(), leaving
supported_hw_bin_count at 0 and silently disabling hardware-bin trip
filtering.

[ ... ]

> +	/*
> +	 * Store a copy of the hw-version array in priv->hw_bin_info so
> +	 * tsens_register() can pass it to the thermal OF parser while trips are
> +	 * parsed.
> +	 *
> +	 * Use devm_kmemdup so the copy is freed when the device is unbound.
> +	 */
> +	priv->hw_bin_info.supported_hw_bin =3D devm_kmemdup(priv->dev, hw_versi=
ons,
> +							  hw_count * sizeof(u32),
> +							  GFP_KERNEL);
> +	if (!priv->hw_bin_info.supported_hw_bin)
> +		return -ENOMEM;
> +
> +	priv->hw_bin_info.supported_hw_bin_count =3D hw_count;

[Severity: Low]
Does hw_versions need a permanent devm_kmemdup() allocation and a field in
struct tsens_priv?

priv->hw_bin_info is only read in tsens_register() during
tsens_probe_common(), and devm_thermal_of_zone_register_with_bin() consumes
it synchronously without keeping the pointer.

Since THERMAL_HW_BIN_MAX_LEVELS is 4, keeping the array and struct
thermal_hw_bin_info on the stack in tsens_probe_common() and passing it to
tsens_populate_hw_bin_info() and tsens_register() would avoid a permanent
devres allocation per controller, the unused field, and the -ENOMEM path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-thermal_bi=
n-v4-0-5edbbcddbca1@oss.qualcomm.com?part=3D4
