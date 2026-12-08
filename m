Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740568;
	b=lpLcWI+/CtMamjmO+2RTFMEUES/a+7IRQw35vQBv0Zo/31+GykJO+zqq3QMYqS9+30qy
	 FoxPKOna6VsuZ84kFKCXir9PtHDlI+A9Xilx7S99rm7yC5AiQ5HAn3nHHbGRnn08G8wCA
	 DXqrfwp2WiatTEVtlSt3w+ORNxiuJZve+P15gDFC4rYlbVRV1mL/D3aI/8kN2XaIwR24d
	 IdTZKAQzJplVXDSHtweNPeDvJNEvVP9NuzdQqcjbTZlbQUFoY8PtVzq/q8CX+dzLMxlW2
	 AngQ88PgCa3mQRtAVQrcj+apxNITzoTf5hsNBNyYyev3p2a1CQ5WPap3SqJBXASf5YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740568;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=emzOpmrFS4zr0edf5ws2NWPZBM4i6VT3WkXwYLbQaR0=;
	b=cnQclaJZv58QeN4Pewbc03ByWVGX+vrttGCwx4OJn5jt/CeFfVTBrzMQFuw0jPvNZSxG
	 MmGJBhvj/9AfAdCKbitVUUy/9GtgAEN8FTqWjl0qPojW1WeD+DAMjXogjSFIB5V0Mt3N7
	 TAc8G5bM5+17tIuXIvAltkTAB7+qnDU0K0ks4pGJObfT5iRlXZ5e1koZcPvpMjeJeUvhY
	 XH/J6VjlGAU3yunU16Hnn40sD7IBKY8jgDd8JiaTU7L1G3cQkz1+ok96Y4WAS9hLFR2Ml
	 h+zaUt0bO+XIWTLvNspKSzRG+LjZhejGEreGEWVYfW/WTw9+LkSaOQjslp/mWkiBHwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=og1EtHNe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393AF606A690
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=og1EtHNe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46F81F00936;
	Tue,  8 Dec 2026 14:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740567;
	bh=emzOpmrFS4zr0edf5ws2NWPZBM4i6VT3WkXwYLbQaR0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=og1EtHNeS3eNL0UFdX05s8qRnC6MKgjUik7G6WNqJMJ6ZFrEXKfH5WEgFPsfrDr06
	 6vEgbtg4JFoW0a+ytCT32abqT7gotgr7VbRiBLxcdJCFGrr8VZoIu6UmJbQ0jgmoQC
	 GmC8aenOCX3pVCNV548CCDCD4zBy8cBx1cIzOBi6VjFRLn5dP9xeidOCpfT7S5fiAz
	 b4Kw3DM+sSEDqyud/tMdXdIEnNsiFvW61/yPCCgvggxZIAE4SE7ee8oLpHJBLaL2v4
	 1Y3vCk+7XedRE1noTKXOASozV+HrkcU2sCg5hh5wlIVVSf60QIq5SDIU5tZHZTMXOg
	 S5f4z26C4Aimw==
Message-ID: <sashiko-outbox-256761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/10] nvmem: stm32: add TAMP nvmem driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-upstream_nvram_reworked-v7-3-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-3-d525bdd0b66b@foss.st.com>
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
Date: Tue, 08 Dec 2026 14:36:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmem: stm32: redundant probe allocations and swallowed regmap
  errors
--

commit 92a89453995dce7fe5b976e90d2a9392c447704c
Author: Simeon Marijon <simeon.marijon@foss.st.com>

nvmem: stm32: add TAMP nvmem driver

This commit adds an NVMEM driver to expose STM32MP1 and STM32MP2 TAMP
backup registers as NVMEM cells while enforcing hardware protection
zones and RIF compartment access rights.

> diff --git a/drivers/nvmem/stm32-tamp-nvram.c b/drivers/nvmem/stm32-tamp-=
nvram.c
> new file mode 100644
> index 0000000000000..c2ee753fe7ad4
> --- /dev/null
> +++ b/drivers/nvmem/stm32-tamp-nvram.c
> @@ -0,0 +1,695 @@

[ ... ]

> +static int stm32_tamp_is_compartment_isolation_enabled_mp2x(struct stm32=
_tamp_nvram_priv *priv)
> +{
> +	int nb_compartment_enabled =3D 0;
> +	struct device *dev =3D priv->dev;
> +	u32 cfen;
> +	struct regmap_field *cfen_field;
> +
> +	for (int i =3D 0; i < NB_COMPARTMENT_STM32MP2; i++) {
> +		cfen_field =3D devm_regmap_field_alloc(dev,
> +						     priv->config_regmap,
> +						     stm32mp25_tamp_nvram_rxcidcfg_cfen_fields[i]);
> +		if (IS_ERR(cfen_field)) {
> +			dev_err(dev, "Can't allocate field for reading configuration\n");
> +			return PTR_ERR(cfen_field);
> +		}
> +
> +		if (regmap_field_read(cfen_field, &cfen)) {
> +			dev_err(dev, "Can't read field for registers zones\n");
> +			devm_regmap_field_free(dev, cfen_field);
> +			return -EINVAL;
> +		}
> +
> +		nb_compartment_enabled +=3D cfen;
> +		devm_regmap_field_free(dev, cfen_field);
> +	}
> +
> +	if (!nb_compartment_enabled)
> +		return 0;
> +	else if (nb_compartment_enabled =3D=3D NB_COMPARTMENT_STM32MP2)
> +		return 1;
> +	else
> +		return -EINVAL;
> +}
> +
> +static bool *stm32_tamp_get_compartment_owner_mp2x(struct stm32_tamp_nvr=
am_priv *priv)
> +{
> +	struct device *dev =3D priv->dev;
> +	struct regmap_field *cid_field;
> +	u32 cid_per_zone;
> +	int isolation_enabled;
> +	bool *compartment_owner;
> +
> +	isolation_enabled =3D stm32_tamp_is_compartment_isolation_enabled_mp2x(=
priv);
> +	if (isolation_enabled < 0)
> +		return ERR_PTR(isolation_enabled);
> +
> +	compartment_owner =3D kcalloc(NB_COMPARTMENT_STM32MP2,
> +				    sizeof(*compartment_owner),
> +				    GFP_KERNEL);
> +
> +	if (!compartment_owner)
> +		return ERR_PTR(-ENOMEM);
> +
> +	for (int i =3D 0; i < NB_COMPARTMENT_STM32MP2; i++) {
> +		if (isolation_enabled) {
> +			cid_field =3D devm_regmap_field_alloc(dev,
> +							    priv->config_regmap,
> +							    stm32mp25_tamp_nvram_rxcidcfg_fields[i]
> +							    );
> +			if (IS_ERR(cid_field)) {
> +				kfree(compartment_owner);
> +				return ERR_CAST(cid_field);
> +			}
> +
> +			if (regmap_field_read(cid_field, &cid_per_zone)) {
> +				dev_err(dev, "Can't read field for registers zones\n");
> +				devm_regmap_field_free(dev, cid_field);
> +				kfree(compartment_owner);
> +				return ERR_PTR(-EINVAL);
> +			}
> +
> +			if (cid_per_zone =3D=3D CURRENT_CID)
> +				compartment_owner[i] =3D true;
> +			else
> +				compartment_owner[i] =3D false;
> +
> +			devm_regmap_field_free(dev, cid_field);
> +		} else {
> +			compartment_owner[i] =3D true;
> +		}
> +	}
> +
> +	return compartment_owner;
> +}

[Severity: Low]
Can these probe helpers avoid allocating and immediately freeing a
devm_regmap_field on every loop iteration (also done in
stm32_tamp_nvram_get_backup_zones()), and propagate the error from
regmap_field_read() instead of returning -EINVAL?

Both functions discard the actual negative errno from regmap_field_read()
(such as a syscon clock enable failure), and on STM32MP25 the three
_TAMP_RXCIDCFGR registers are each allocated, read, and freed twice.

stm32_tamp_get_compartment_owner_mp2x() also heap-allocates a 3-byte
compartment_owner array with kcalloc() only for
stm32_tamp_get_access_rights_mp2x() to immediately kfree() it.

Reading each configuration register once with regmap_read() and
FIELD_GET(), propagating its return value, and using a stack-allocated
bool array would eliminate the churn and preserve the underlying errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_n=
vram_reworked-v7-0-d525bdd0b66b@foss.st.com?part=3D3
