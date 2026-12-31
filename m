Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720945;
	b=BOHH1+THJl9BHQHkdZsFb29Up6Y2fg/Wl7ZgUuYRhK8Nz749A7dhfFQGGfWgQ1NtwehQ
	 0t2gAowrCCIagJuxDaQVDwWvkmq8M1xIxOC/e7hcdpEt/048gsS21fZtDazQxz108d5MQ
	 1MdnQiEwpHRMjUTDQe9zOiLTqgy4TVMwxmxGz14+enxNr/VxMteD06xz8m1f6RzC/hkOy
	 PZBnOQn1Hzld1O0bSNOrgVKmy2IBY/QHwm5tuZT3qHFRpMI+z7IFkNJX2n6u2W7HDtkZH
	 jonfVEvKemXZf4CKidOifsEls8rBS50U0h/WLEPPeca92f9sQQbwV3dKuLyjMnJN2jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F+9WsMoOQrAY8hY56M6CtzhTDj8yXM/C5ig9L8bW78k=;
	b=nNyNXTmZ0LAF/z+xxrl9HnrCTPveBmlujwIJwCZjQ97XdOSy4EgR88hs6UnBcTWi9PE5
	 77uv/2ejPlzZf0Jcsbiua3cXV1rtC7FZH/1+cYl1j/PsfPn2IDhhV+Mgjlo9cNjLTwQ0R
	 Bl3o5TlPFUFc9BjGzolUeKKopUGCVEmYwqEL5oSWUxvpU6yzocnyK4kmoxVnOKUK1mSo6
	 r7zMAU/tfz3lcaSfEC8gMIJJAgxw5E7d/Dj1cETHJbnUFIoBZnYjvQRsrQk1ImX+nE1A3
	 iMpnz9M8DeoVJQulNPs1uLGMEIUuWFOFPDjnOO9MAMZlVcWn6vj2L/JGbFGfe/XZnAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzN4V0+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84495606A31F;
	Thu, 31 Dec 2026 12:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzN4V0+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7981F000DB;
	Thu, 31 Dec 2026 12:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720945;
	bh=F+9WsMoOQrAY8hY56M6CtzhTDj8yXM/C5ig9L8bW78k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FzN4V0+tVxezblY5W5kywqPH1g8GvcTC2bsmreQTpnFtrxFyAgWieF6tqs8/Wy5qj
	 rgUQX+UHHMGOVkmnZEK+L6evu8cFv4NsPiRz5a2lhC1luiJDCOE1Tp1NvgiZImz5OQ
	 O/HyApHJCjKTz79aBEPUGYyXs06oP2Obs4+pgz9ljzWxQC0VyqrLwOLlbdY5+fW3xk
	 wkIyfplaX0AbhIGOcrZgd44Sm0gqbC2ivICFv688ltwneZcjKCEXatT/oE7y5TeUbo
	 GWS892JQA2copPWHmqEpXvBpdgE75lThI3Zm2VnnKszkJIryBhmhb0SqL4HoJtRcxh
	 jwOeiOSzxeRbQ==
Message-ID: <sashiko-outbox-293931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/4] mmc: sdhci-msm: Add Device tree parsing logic
 for DLL settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Monish Chunara" <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-sdhci_dll_presets-v8-3-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
 <20261231-sdhci_dll_presets-v8-3-e74ed06bbc97@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 12:42:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mmc: sdhci-msm: subobject OOB write in
  sdhci_msm_dt_parse_dll_info()
--

commit d2187cfdfdf36087582c09bf035b2e3d022ba917
Author: Sachin Gupta <quic_sachgupt@quicinc.com>

mmc: sdhci-msm: Add Device tree parsing logic for DLL settings

This commit adds Device Tree parsing for the optional qcom,dll-presets
property in sdhci_msm_probe() to populate per-mode DLL register presets
for controllers with the artanis DLL.

> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 364786d95661a..3e7bca2635169 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -277,6 +277,15 @@ struct sdhci_msm_variant_info {
>  	const struct sdhci_msm_offset *offset;
>  };
> =20
> +/* DLL registers which needs be programmed with dll-presets. */
> +struct sdhci_msm_dll {
> +	u32 dll_config;
> +	u32 dll_config_2;
> +	u32 dll_config_3;
> +	u32 dll_usr_ctl;
> +	u32 ddr_config;
> +};
> +
>  struct sdhci_msm_host {
>  	struct platform_device *pdev;
>  	void __iomem *core_mem;	/* MSM SDCC mapped address */
> @@ -285,6 +294,7 @@ struct sdhci_msm_host {
>  	struct clk *xo_clk;	/* TCXO clk needed for FLL feature of cm_dll*/
>  	/* core, iface, cal and sleep clocks */
>  	struct clk_bulk_data bulk_clks[4];
> +	struct sdhci_msm_dll dll[2];
>  #ifdef CONFIG_MMC_CRYPTO
>  	struct qcom_ice *ice;
>  #endif

[ ... ]

> @@ -2654,6 +2665,23 @@ static int sdhci_msm_gcc_reset(struct device *dev,=
 struct sdhci_host *host)
>  	return ret;
>  }
> =20
> +#define DLL_SIZE 10
> +static int sdhci_msm_dt_parse_dll_info(struct device *dev, struct sdhci_=
msm_host *msm_host)
> +{
> +	u32 *dll_table =3D &msm_host->dll[0].dll_config;
> +	int ret;
> +
> +	msm_host->artanis_dll =3D false;
> +
> +	ret =3D of_property_read_variable_u32_array(dev->of_node,
> +						  "qcom,dll-presets",
> +						  dll_table, DLL_SIZE, DLL_SIZE);
> +	if (ret =3D=3D DLL_SIZE)
> +		msm_host->artanis_dll =3D true;
> +
> +	return ret;
> +}

[Severity: Low]
Can passing &msm_host->dll[0].dll_config to
of_property_read_variable_u32_array() trigger a subobject out-of-bounds
write?

dll_table points to a single 4-byte u32 member, yet 10 u32 values are
written through it across msm_host->dll[0] and msm_host->dll[1].  Writing
past a scalar member violates C subobject-bounds rules and risks
-Warray-bounds warnings or miscompilation under CONFIG_LTO_CLANG.

It also couples the layout of struct sdhci_msm_dll to the hardcoded
DLL_SIZE with no compile-time check, so changing the struct later could
silently overwrite adjacent fields of struct sdhci_msm_host.

Reading the values into a local u32 array and assigning each named field
of msm_host->dll[0] and msm_host->dll[1] explicitly would avoid both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-sdhci_dll_=
presets-v8-0-e74ed06bbc97@oss.qualcomm.com?part=3D3
