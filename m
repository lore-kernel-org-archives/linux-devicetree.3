Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740041;
	b=kNxYR3+k8eYkMfaMKqMjPum2/jyD3AZNsBu7DJwrhbPHFvyubefpm9EThARhzdVo59KC
	 ASj+KnQIOpazwsoOapwWlNhZNV2/efjuPfSI3bp+9ioo5jSGLDtDgkYOjU3F30hAIBQqX
	 nhZGGZ/f1Tmj5GYDYKbZczGln+dgrKfMyMLBLB/ufmCGSXh9EVT5jgwyA3Dni/Wx9/VsZ
	 8zGlLlVhrgMkZQtJJY5grdIeuQhL8/wmbJYBxBR5nqnr82GW0LiOLpuYRHWHkiN9wtNaf
	 KWcaJealkHNQrAhsGaOiHSLoa5KEJlA4AHnYIRyXtalcTYbs+tRmTLLwitYOoV0y1aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FIOpidkWLUP0mA9A8rhnwnfbAkYS/l2NzgtU5xyEG1M=;
	b=PAz3dOk8jCMravzr0NYZwemycmFVN241WIgiwu76BI2QSqeZgigp6sxZvD8Z6gYKMfKE
	 VYmqUOuagyYx1jqlnguQTBbD2o7SnZkD0WMxNwqymbYrKHMzc7dmUN75P3va2ayXxPEam
	 M2D3S+d/oVgk7dD781Ex4OE4mZdZSLnh15XRO+tAHtCbf4jIIsaeRIkH2zDHfw6aJ4I3f
	 sXvxcI0Wc7S5j0eWlTXApSo77PmqO7Pfg+RBWi0nu7o7D2BboFlT8Ub7dlebO2Z7uDQZX
	 xHmmbzZw61YxvSU4RVc3yK75k/ZkDfz0XFaNjoIG7UXeynFMQpoFVX60iDpIcOUOpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpIFnk8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF90606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 18:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpIFnk8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DB8B1F000C4;
	Thu, 31 Dec 2026 18:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740041;
	bh=FIOpidkWLUP0mA9A8rhnwnfbAkYS/l2NzgtU5xyEG1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WpIFnk8X2rjWR/1dbPKWNEVzntmiK7QrYYuN92v7sASyPHlWS/T2zSi9aGyBf7Td6
	 +z+I++YD88Sm7A+2p3bXQVeeO062eDr9rCfpFw7tkOL2Ft2hYsAXoPjlll2aF6Pozi
	 FsCYA2QiemgCigoCrpKJ913UTNlzvn3LbLsuZAgF4n/ui6kOiCxhzxN96LmIP/z6Fg
	 Mb5MHvVAvfHfuWX2gd8FvnHYe5DBjly239sLuSULqyiQNgbaQoGHgdCYpO7AvaLhWN
	 dyrDqbJDMd3ddbvCKRWFUQQO5qyOCuDMpdlnuz+/ln3TBWSfNc6BBcrz5vCh6jeS7z
	 7b3Pr2hjMC9UQ==
Message-ID: <sashiko-outbox-294149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] mmc: sdhci-of-at91: add LAN969x support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robert.marko@sartura.hr>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231174601.1011498-4-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
 <20261231174601.1011498-4-robert.marko@sartura.hr>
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
Date: Thu, 31 Dec 2026 18:00:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mmc: sdhci-of-at91: unbind and probe error still gate LAN969x
  gck
--

commit d28812745cee3a2389ad261ac8891adf91bad987
Author: Robert Marko <robert.marko@sartura.hr>

mmc: sdhci-of-at91: add LAN969x support

This commit adds LAN969x SoC data and a DT match entry to the AT91 SDHCI
driver, using the SAM9X60 clock layout while keeping clocks enabled across
runtime suspend.

> diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of=
-at91.c
> index c0e73deed3d96..f7cb10edc616e 100644
> --- a/drivers/mmc/host/sdhci-of-at91.c
> +++ b/drivers/mmc/host/sdhci-of-at91.c
> @@ -160,9 +160,22 @@ static const struct sdhci_at91_soc_data soc_data_sam=
9x60 =3D {
>  	.pm_runtime_disable_clks =3D true,
>  };
> =20
> +static const struct sdhci_at91_soc_data soc_data_lan969x =3D {
> +	.pdata =3D &sdhci_sama5d2_pdata,
> +	.baseclk_is_generated_internally =3D true,
> +	/*
> +	 * Gating the clocks can prevent subsequent software resets,
> +	 * similar to the SAMA7G5 "GCLK cannot be stopped" erratum
> +	 * (DS80001016).
> +	 */
> +	.pm_runtime_disable_clks =3D false,

[Severity: Medium]
As reported by Adrian Hunter on v2 [1], does keeping clocks enabled only
during runtime suspend still leave driver unbind/rebind and deferred probe
broken on LAN969x?

pm_runtime_disable_clks is only checked in the runtime PM callbacks.
sdhci_at91_remove() and the clocks_disable_unprepare error path in
sdhci_at91_probe() (e.g. if mmc_of_parse() returns -EPROBE_DEFER) still
unconditionally call clk_disable_unprepare() on gck.

Because the LAN969x SDMMC generic clocks in drivers/clk/clk-lan966x.c are
not marked CLK_IS_CRITICAL, that stops gck in hardware, so a later rebind
or reprobe hits the same reset failure until SoC reset.

[1] https://lore.kernel.org/r/2d7a6e8b-029a-4b9e-b7d4-8b7e96ea6aa0@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231174601.1011=
498-1-robert.marko@sartura.hr?part=3D3
