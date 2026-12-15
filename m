Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375180;
	b=EYuBXE1hwtM8jVmK515ct5vgmCogMQ4396+2n3PNwhxxB88xGr/TaOS18SJnNZ3HPgYt
	 ChQ2PMvCUNMLJgMAwS2XdIgnIpH+1tEVR/tCIIgyWUMqEpQ5WEbxFATpzMwe1JuD9H/fw
	 pWjM4106tBn9JsZ4iEpKjVsuJphxEhMIkfrk5UteBmhVQrSAaMfgZd1PA9DLA/2Vtpv8+
	 mEPllb+6GHIFrLHntK6A0EiuLyg2OBq87kTV9Z/Hr/aNWkkq9M451Dfye6XQsilXNiG4r
	 ODqV2O9p/w0WRPN4VK6zBuGHnfCQlI3HLZh0VLJi6RPo+sB+jnqK6RluONG0hvsJMVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=umBUJAf+hewYeeFjnOXxZ8W4vqtUUgIQSW7Tu83hJFo=;
	b=f580AMOGj4V81IEuy8+/n//tuxM+q+nOOc7NqE6vCaeITMtjBE4/mNmvtjqjDlQ8yFta
	 VFxn+O5rIY/ysvpKRLrEbSj641ASs3AbxVpscURF0xcshCXBYqFRH/uudcNFais9In7Vf
	 /thscb7hWcNRhqA13KU6SBK2DJEAorFhu3f4AYaPQmG2vXwEumjm3NC5s5sgmkqIqSkUo
	 EAen5iNMhfpk/DFL5TeyUxgLzwuIzFH4XYQzttC/NHxU7TWASaEdGvA9fjRIUBS//xGrg
	 ZnEfj34nHKYmzsBeo8p1uBi43guBB/Izgvdldloc8r6Ys3TjWw71GjL69CdGk90WBVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KewIAavR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F38606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KewIAavR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F801F00936;
	Tue, 15 Dec 2026 22:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375179;
	bh=umBUJAf+hewYeeFjnOXxZ8W4vqtUUgIQSW7Tu83hJFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KewIAavRmY9BRvZVK/scnK9883sO/NDtWQLvAIDYGFOW7m309OvZaQ3AbgCmwrxND
	 SXPKd957fMKFJNeQQzjU9fa9V8bop544nMLVAMTPOl2gTyyRoyoy099ONbQPviMW2+
	 vpYBV6LR6XI/fw1YsPrMJGhV4djZIzFyu4yzHDq9aBH6aVl5tQvuKj2ZDwxDvgf4Dc
	 tvb3hrFQZ6QpRG5iNuhUZPNMuX4A9UD3ih09J1G6r+XOIPdbnCE4WbOfP70dDntHAH
	 Azf5cYhJpZlBiYkChQulrQCn6kh1osn112aCVLIZtMHUjtFwfFjNjQAQZfrEuWpmYa
	 2iVFy81xDrvBg==
Message-ID: <sashiko-outbox-271552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] mmc: meson-gx: run HS400 at 200 MHz on the T7
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215224031.292008-5-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
 <20261215224031.292008-5-tanure@linux.com>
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
Date: Tue, 15 Dec 2026 22:52:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mmc: meson_mmc_clk_set() bail-out skips clkin0 update on
  hs400 toggle
- [Medium] mmc: meson-gx leaves clkin0 at 800 MHz on power-off and
  driver remove
--

commit b70743844eaf7a3078a669d5fd9fb40a2b3431a7
Author: Lucas Tanure <tanure@linux.com>

mmc: meson-gx: run HS400 at 200 MHz on the T7

This commit saves the initial rate of clkin0 during probe and switches
clkin0 to 800 MHz when HS400 is active on T7, restoring the saved rate in
other modes so the controller can reach a 200 MHz HS400 bus clock.

> diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-=
mmc.c
> index a0655e04e028e..bccc84fbdef76 100644
> --- a/drivers/mmc/host/meson-gx-mmc.c
> +++ b/drivers/mmc/host/meson-gx-mmc.c

[ ... ]

> @@ -410,6 +413,14 @@ static int meson_mmc_clk_set(struct meson_host *host=
, unsigned long rate,
>  	writel(cfg, host->regs + SD_EMMC_CFG);
>  	host->ddr =3D ddr;
> =20
> +	if (host->data->hs400_clkin0_rate) {
> +		ret =3D clk_set_rate(host->clkin0, host->hs400 ?
> +				   host->data->hs400_clkin0_rate :
> +				   host->clkin0_rate);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can the early bail-out in meson_mmc_clk_set() skip updating host->clkin0
when host->hs400 changes?

The bail-out only checks host->ddr and host->req_rate.  During HS400
retuning, mmc_hs400_to_hs200() drops to 52 MHz in HS400 and then switches
to MMC_TIMING_MMC_DDR52 at the same rate, where meson_mmc_set_ios() clears
host->hs400 while ddr stays true and rate is unchanged.

That leaves host->clkin0 at 800 MHz during the DDR52 commands, and stuck
at 800 MHz if mmc_hs400_to_hs200() fails before switching to
MMC_TIMING_MMC_HS.  Tracking the applied hs400 state in the bail-out check
would avoid this.

>  	ret =3D clk_set_rate(host->mmc_clk, rate);
>  	if (ret) {
>  		dev_err(host->dev, "Unable to set cfg_div_clk to %lu. ret=3D%d\n",

[Severity: Medium]
Does meson_mmc_clk_set() leave host->clkin0 at 800 MHz on power-off and
driver removal?

When mmc_power_off() runs (including from meson_mmc_remove() ->
mmc_remove_host()), it calls meson_mmc_clk_set() with rate 0, which
returns early at "if (!rate)" before restoring host->clkin0_rate.

That keeps clkin0 running at 800 MHz while powered off, and leaves it at
800 MHz after meson_mmc_remove(), where a later probe without DT
assigned-clocks re-applied would sample 800 MHz as clkin0_rate and break
400 kHz card initialization.

Separately, if clk_set_rate(host->mmc_clk, rate) fails here, the error
path returns without restoring host->clkin0 to its previous rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215224031.2920=
08-1-tanure@linux.com?part=3D4
