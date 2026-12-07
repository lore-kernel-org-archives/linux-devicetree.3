Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662759;
	b=uYCXBXO5olOiFDHcW31ekXZykfsjzEi9qKL4kjswAoEv+OiT9/1KFIdNINz1Cw+W465g
	 geN9ch/DVBnJ/Bo9Kz0pY/FGarNLqLBj/TH7ZoxLSP25N/SWtOFSPRHkvQjrnuxpUQRbZ
	 GK3mSolCqqE1VgvpEmIhhkq75gugpyqlufl2VtJ33vW5RfQLvn5ICYlYsxjQwiDql7WGf
	 0P9MdwngRCT3U6yQaq5e270f236BYJE1e2pgcXFZt1m9PHhfWHy5YHp19neNNQ86OFhq5
	 n1TkG2G/Rwp+hBPbe0PPaNLOr0HSM0F5K2pCs3hWJWrlGmSgf3cC9iNlhCRgtZzX+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sli20TbZ7t1ZgMTp/9iOcMBDU6OKv/3rfodv7+AaTII=;
	b=W5XnubfRf5DKdZD+yHTdumHpLr4Os7EQ8kt3RdWX3asuVIknit3MgADKINtVW36ldbkb
	 JfrfUJzIFIQkFfjCUcArm0Hr6skg/LQTHtgAv/m2I1X8VBc9MGBhuJCzIfNJe09AFK6L4
	 6GZ8B2+O7qJOp3nS2tle6vEXxRhsIQTru/sgbU8cntGjIQQp6yex6ksq5Rqoj+EOiGMRW
	 QhmU/effM5hifRPgq0mJI5fY0XobOdD+FtSkxKcuiPWh2wjAiPuTQo5zCj8xi4tsV721T
	 PMzhd+P3FY6w4YHla+6F04UHYK1a/EHbUBlof23xWD707sANlVonClTf0Z4TIGnvYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWkQEhjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D16E606A33E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWkQEhjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39031F00936;
	Mon,  7 Dec 2026 16:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662758;
	bh=sli20TbZ7t1ZgMTp/9iOcMBDU6OKv/3rfodv7+AaTII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bWkQEhjyXaRjGrMUtJasJD3BwrD+UAS+I5V9QXlxzCa6uANXMNypHheheNzfrsRos
	 KRqeT9qauwIMn1GzgN3dgAKU/SKfAT9xtDBJcgtqiyzTvZvfXV0KGkno+6oATooZug
	 +YPqobsp7JBMWXTMNKGxLEvw7T7it1EZIu0HTCAMA0fpbbtDEmXnvfv+lwsHG6RhCl
	 7qcyv75Jg6lu9/dmyt35WH/S9XLy+LxefZoglhxMtai7msWfKVp40zMJxO64+9OTJy
	 BNASbnWK//CQq6yZ3hbw5Txo1+Yw4DeximcyNtJby8/qTVVgcypKIdC/2ZfeYWs+eq
	 S7w1zbRr1ofhg==
Message-ID: <sashiko-outbox-254532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Mergnat" <amergnat@baylibre.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-mtk-mfg-thermal-v2-2-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
 <20261207-mtk-mfg-thermal-v2-2-794816882aa8@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:59:18 +0000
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
- [Medium] pmdomain: mediatek: unlocked genpd status read races in
  mtk_mfg_get_temp()
- [Medium] pmdomain: mediatek: mfg: thermal auxdev outlives power-off
  and genpd removal
--

commit 0c02ebdb730c57beb16072cbf113e0074845eb0e
Author: Alexandre Mergnat <amergnat@baylibre.com>

pmdomain: mediatek: mfg: Expose GPU temperature

This commit creates a "thermal" auxiliary device during mtk_mfg_probe() and
exports mtk_mfg_get_temp() so a thermal driver can read the GPU temperature
from GPUEB shared memory.

> diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdom=
ain/mediatek/mtk-mfg-pmdomain.c
> index 1417ffc22b3e0..28f6d84a27744 100644
> --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c

[ ... ]

> @@ -908,6 +910,28 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mf=
g *mfg)
>  	return 0;
>  }
> =20
> +/**
> + * mtk_mfg_get_temp() - Get the GPU temperature reported by the GPUEB
> + * @adev: the auxiliary device created by mtk-mfg
> + * @temp: the temperature in millidegrees Celsius
> + *
> + * Return: 0 on success, -ENODATA while the GPU is off, as the GPUEB doe=
s not
> + * update the temperature then.
> + */
> +int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp)
> +{
> +	struct mtk_mfg *mfg =3D dev_get_drvdata(adev->dev.parent);
> +
> +	if (READ_ONCE(mfg->pd.status) !=3D GENPD_STATE_ON)
> +		return -ENODATA;
> +
> +	*temp =3D (s32)readl(mfg->shared_mem + GF_REG_TEMP_RAW) *
> +		MILLIDEGREE_PER_DEGREE;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_NS_GPL(mtk_mfg_get_temp, "MTK_MFG_PM_DOMAIN");

[Severity: Medium]
Can reading mfg->pd.status here race with genpd power transitions and return
stale temperatures?

mfg->pd.status is an internal genpd core field updated under genpd_lock()
with plain stores in genpd_power_on() and genpd_power_off(), so a lockless
READ_ONCE() from an exported helper causes a data race.  In addition,
genpd_power_off() runs mtk_mfg_power_off() before clearing genpd->status:

CPU0                                 CPU1
genpd_power_off()
  genpd_lock(&mfg->pd)
  _genpd_power_off()
    mtk_mfg_power_off()
      /* GPUEB powers off */
                                     mtk_mfg_get_temp()
                                       READ_ONCE(mfg->pd.status)
                                       /* still GENPD_STATE_ON */
                                       readl(... + GF_REG_TEMP_RAW)
                                         <-- stale temperature
  genpd->status =3D GENPD_STATE_OFF    <-- plain store, data race
  genpd_unlock(&mfg->pd)

Throughout the GPUEB shutdown sequence (and between the status check and
readl()), mtk_mfg_get_temp() sees GENPD_STATE_ON and returns stale shared
memory data instead of -ENODATA.

Tracking the power state in a driver-owned field under a driver lock
(cleared before powering down in mtk_mfg_power_off(), set after powering up
in mtk_mfg_power_on(), and held across the check and read here) would avoid
both the data race and the stale reads.

[ ... ]

> @@ -1024,6 +1048,11 @@ static int mtk_mfg_probe(struct platform_device *p=
dev)
>  	if (ret)
>  		goto err_power_off;
> =20
> +	if (!devm_auxiliary_device_create(dev, "thermal", NULL)) {
> +		ret =3D -ENODEV;
> +		goto err_power_off;
> +	}
> +
>  	ret =3D of_genpd_add_provider_simple(dev->of_node, &mfg->pd);
>  	if (ret) {
>  		dev_err_probe(dev, ret, "Failed to add pmdomain provider\n");

[Severity: Medium]
Does devm_auxiliary_device_create() leave the thermal auxiliary device live
while the GPUEB is already powered off during removal or probe failure?

During removal, __device_release_driver() runs mtk_mfg_remove() before
devres_release_all() destroys the auxiliary device.  mtk_mfg_remove() calls
mtk_mfg_power_off(&mfg->pd) directly without updating mfg->pd.status and
tears down the genpd while the thermal driver is still bound.

The same happens if of_genpd_add_provider_simple() fails and jumps to
err_power_off.  Until devres_release_all() runs, mtk_mfg_get_temp() still
sees GENPD_STATE_ON and returns stale temperature data instead of -ENODATA.

Registering the auxiliary device after of_genpd_add_provider_simple() and
destroying it before mtk_mfg_power_off() and pm_genpd_remove() would keep
the teardown order consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-mtk-mfg-th=
ermal-v2-0-794816882aa8@baylibre.com?part=3D2
