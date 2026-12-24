Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131789;
	b=3JtHJI9ORDcafjcXOPNrIVgFuhSPepgWay7ssUPGGsXAvdH9JlbLktHRjzzsf5uz2AJQ
	 H2W6gAc9qtF7BzSEdneIGLlAKj9gE6Lmq2eQFK7V5ZxBX0eg+UraAvxbaqclxXsqsi2AE
	 db+qAmDiN8HJj1CxNOuz2PLD7QwhPr6IZTlf+P7Y7WOw54j9CpvfPA1ofuxkzrc7mmEKi
	 p+4XyuOsv9/U0Zy3zedJve9C+k0P0Zduh6Fda64M9Ga146hAdHaiB6Ub5qnuCm6fumTUb
	 c5L5wNx8KL9gAdmkK1PSMxpV3tSjhDMSGicKNhCBeGmGSWw4fiDj4Y8zduwlNSYUW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=neVQtitz9W6ibvOnKklm5LkRh3DQXdrQ9+azTfb0pMo=;
	b=zi05Sw/E9T0DmAlezfUZxwyLhCs09KGdVnpPu5MAacD/zB7aMW9xyDhucXwUu4kVXhzV
	 RCFUU4+vh1sLsJJEPTpX/aauuJK8XdwHut+2u6adCZab6OwsGzog/3H8SrWnkUf7ZArb1
	 T64Zv/ZPq0AdcKEtypHA7MIk/un7vlaDWs9cUhRhs70T1BUXCYl4vNe1ayvvVcDuwlNHC
	 /HK6OZnjPRM4PfWadsa5qoqMll1rzQbEPyQY1fEhinpTxJjafV2XviU9+hVhJAMlBFgZg
	 wRiS9eMBDaWtZQjUftyMRo7xwFG2Jdu7hBckPH1vz1pJ8Mq7tfUNhJygZIdbDEyYuiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTtd7CVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AEC606A31A;
	Thu, 24 Dec 2026 17:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTtd7CVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D05B81F000D9;
	Thu, 24 Dec 2026 17:03:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131789;
	bh=neVQtitz9W6ibvOnKklm5LkRh3DQXdrQ9+azTfb0pMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KTtd7CVEtZ9LT+kPVyb1PIdMtWDnvhsMc6OgwM4Yi6i9sMDsachOaBJuDEz9frh3s
	 WqdbopK58o/D/z8TFdsPqzxHI0H6nVKFBWnuHDx+KR6cibI3E1UNL6/v1D0yxdQOmN
	 ZhPTJMYeOyoOieJGy+vRydE+R3PelfXeDxf/oylSkNum4JjDCzzfeYdPacmFrv9QPg
	 w+xfBCaTVvbPvON2P/wTa3C36rwTaLSD/rbS2jpAx4Fhs1bo+viyJME+CckwkSnX8S
	 LMNVojayjdPYQ+605KBsCTFHNvSmPxiP7qL/PSCcOUpEIbNVsi+xB+8CD4bA7R1l9R
	 q6YgmNfAQXdIA==
Message-ID: <sashiko-outbox-287547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/7] pmdomain: qcom: add CPRv4 power domain driver
 for IPQ8074
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224164554.970498-3-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
 <20261224164554.970498-3-robimarko@gmail.com>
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
Date: Thu, 24 Dec 2026 17:03:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] pmdomain: qcom: cpr4: cpr_get_apm() reads private
  dev.links.status field
- [Low] pmdomain: qcom: cpr4: tautological count_repeat check in
  cpr4_init_parameters()
--

commit f88b056eac8ef93930a5c1d9a5c2058df26d958c
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

This commit adds a CPRv4 power domain driver for Qualcomm IPQ8074 SoCs,
exposing APSS voltage corners as genpd performance states with fuse-derived
limits, software closed-loop voltage scaling, and array power mux switching.

Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@lin=
aro.org

> diff --git a/drivers/pmdomain/qcom/cpr4.c b/drivers/pmdomain/qcom/cpr4.c
> new file mode 100644
> index 0000000000000..8ca956c34deff
> --- /dev/null
> +++ b/drivers/pmdomain/qcom/cpr4.c

[ ... ]

> +static int cpr4_init_parameters(struct cpr_drv *drv)
> +{
> +	const struct cpr_desc *desc =3D drv->desc;

[ ... ]

> +	if (desc->timer_cons_up > FIELD_MAX(CPR4_THRESH_CONS_UP_MASK) ||
> +	    desc->timer_cons_down > FIELD_MAX(CPR4_THRESH_CONS_DOWN_MASK) ||
> +	    desc->up_threshold > FIELD_MAX(CPR4_THRESH_UP_THRESH_MASK) ||
> +	    desc->down_threshold > FIELD_MAX(CPR4_THRESH_DOWN_THRESH_MASK) ||
> +	    desc->idle_clocks > FIELD_MAX(CPR4_CPR_CTL_IDLE_CLOCKS_MASK) ||
> +	    desc->count_mode > FIELD_MAX(CPR4_CPR_CTL_COUNT_MODE_MASK) ||
> +	    desc->count_repeat > FIELD_MAX(CPR4_CPR_CTL_COUNT_REPEAT_MASK))
> +		return -EINVAL;

[Severity: Low]
As reported by kernel test robot on v2 [1], can the count_repeat check
still trigger a Clang W=3D1 warning?

struct cpr_desc declares count_repeat as u8 (max 255), whereas
FIELD_MAX(CPR4_CPR_CTL_COUNT_REPEAT_MASK) is 8388607 for GENMASK(31, 9),
so the comparison is always false and triggers
-Wtautological-constant-out-of-range-compare (breaking W=3D1 builds with
CONFIG_WERROR).  Widening count_repeat to u32 or dropping this range check
would avoid the warning.

[ ... ]

> +static int cpr_get_apm(struct cpr_drv *drv)
> +{
> +	struct device *dev =3D drv->dev;
> +	struct device_node *np __free(device_node) =3D
> +		of_parse_phandle(dev->of_node, "qcom,apm-ctrl", 0);
> +	if (!np)
> +		return -EINVAL;
> +
> +	struct platform_device *apcs __free(platform_device_put) =3D
> +		of_find_device_by_node(np);
> +	if (!apcs)
> +		return -EPROBE_DEFER;
> +
> +	/* Exclude APCS unbind until the link protects its managed regmap. */
> +	guard(device)(&apcs->dev);
> +	if (apcs->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> +		return -EPROBE_DEFER;

[Severity: Low]
Should cpr_get_apm() avoid inspecting apcs->dev.links.status directly?

dev->links.status is private driver-core state managed in
drivers/base/core.c under device_links_write_lock(), so reading it here
couples the driver to internal device-link state machine details.

[1] https://lore.kernel.org/r/20261224021409.soxEvoX7-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164554.9704=
98-1-robimarko@gmail.com?part=3D2
