Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534785;
	b=yMYjdiv00CrjdFGW1llAsP/s+gD7bbHHrQAPyAXx9HOvGiOiATBjxzjbtGN8VfxF0rn8
	 mPgs2QX3fi6HHrFE/b2CTJwqoYjch0i7Pm8mmANNAMX9uB+ZEpUmR6g0lWu3Mgb9Uspmj
	 RvjO9JfGUuodY02EDJblEYm4pOTEGhSMIDlgdkHYqxzHS8nKX5pw5pnN2nnZRbCmuTd+v
	 2buAUKrCwbiyEB9XrEPfK20m0PCYzhhLZi5DhvC9Q7Aj5HK0RZuZcAc68TnLADwh7m1T2
	 3btDxo6izkIueZZdCADUISDu8tPe3zj8RvE125VSKe7AX3amIV8g637O1ypr/w7flUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5STifXI4QtMy6LNQ3GK/XY24nZJbhNDJEGTRxNqvS1Q=;
	b=eGe1YbR2dXg+AO8dn5cCPZb32o3G6noTcN8AFBg+v7SbU1d0MAJAsHAxdqe9841EOZib
	 X7qVxD/O3ci36/iuttzIMF/s/q8BZmStCRIyYr8aeRU5dE9RlaxsGEt6hbQAIrSIzl25+
	 OknHBMnBXbg3LmL8dKee+00LnVzI51DEwiejz1e6nY4VOZ3Mc8sFFAazJ3mW6r1ahXw0D
	 AGeJB62F9C0qJEOEtHEZbUPaLqs93FmiXSbP2PW450QkFPIdOKhdLWZs3d9R9oTLUWv3O
	 WCtg3qIninVmCOHJAVva0JdDzOwwTGYJRRFh9iEFsG+9UI15372b2e3NJRPbGin3d9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgZrXQXH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6CD606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgZrXQXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 303781F000D9;
	Thu, 17 Dec 2026 19:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534785;
	bh=5STifXI4QtMy6LNQ3GK/XY24nZJbhNDJEGTRxNqvS1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NgZrXQXH6bJ+d2Axx7+fzlbry0IYikgRURmkna9qsiNU5tM7dH6FJLk/ouplcIJbd
	 0N44lPH5VYfuWgdOD75zusQayzL5qLVVI91LdclO4590yUIRVh6xH4RWGWYz0ayxXw
	 uIeS/1s5MuFkn1bXzdh8JLjJX8AxqDkWDZI3WiZnJqYp7Uon63S96D91j07A/bu+Vk
	 PEJVbcyPgbeZOBEGxNRwYpMohoRWLm+kr08mvvEhdFWWYLdePdHY5x/YSDvDZbiSed
	 3Z0FTP5sYHhSbVmSwU5yJ4+EAxFFONeEcU/PYMyTSONdQ/vSXA6BJVk78PxHzOXs+Y
	 P8gRD4dRLPXjw==
Message-ID: <sashiko-outbox-276016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/36] media: qcom: av1e: Power the core on at first
 open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-9-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-9-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:13:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: qcom: av1e: av1e_disable_power_domains() drops OPP
  before core GDSC
- [Medium] media: qcom: av1e: av1e_opp_set_rate(dev, 0) selects lowest
  OPP instead of off
- [Medium] media: qcom: av1e: use-after-free on core->dev in av1e_open()
  error path
--

commit 59195ccdc417605d4bb5672cdd2efb40cc6431ef
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Power the core on at first open

This commit adds resource handling and powers on the AV1E core on first
open, keeping it powered until device removal.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_resources.c b/drivers/=
media/platform/qcom/av1e/av1e_resources.c
> new file mode 100644
> index 0000000000000..3cc90ade16b6d
> --- /dev/null
> +++ b/drivers/media/platform/qcom/av1e/av1e_resources.c

[ ... ]

> +static struct dev_pm_opp *av1e_find_opp(struct device *dev, unsigned lon=
g freq)
> +{
> +	struct dev_pm_opp *opp =3D dev_pm_opp_find_freq_ceil_indexed(dev, &freq=
, 0);
> +
> +	if (PTR_ERR(opp) =3D=3D -ERANGE)
> +		opp =3D dev_pm_opp_find_freq_floor_indexed(dev, &freq, 0);
> +
> +	return opp;
> +}
> +
> +static int av1e_opp_set_rate(struct device *dev, unsigned long freq)
> +{
> +	struct dev_pm_opp *opp __free(put_opp) =3D av1e_find_opp(dev, freq);
> +
> +	if (IS_ERR(opp))
> +		return PTR_ERR(opp);
> +
> +	return dev_pm_opp_set_opp(dev, opp);
> +}
> +
> +/*
> + * MMCX/MXC are linked to the device (PD_FLAG_DEV_LINK_ON) and on while =
it is
> + * active, the OPP votes their level. The AV1ECC core GDSC is switched by
> + * hand.
> + */
> +int av1e_enable_power_domains(struct av1e_core *core)
> +{
> +	int ret;
> +
> +	ret =3D av1e_opp_set_rate(core->dev, core->soc->max_core_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D pm_runtime_resume_and_get(core->pd_dev);
> +	if (ret)
> +		av1e_opp_set_rate(core->dev, 0);
> +
> +	return ret;
> +}

[Severity: Medium]
Does av1e_opp_set_rate(core->dev, 0) actually disable the OPP table?

Unlike dev_pm_opp_set_rate(), this passes 0 into
dev_pm_opp_find_freq_ceil_indexed(), matching the lowest OPP instead of
passing NULL to dev_pm_opp_set_opp().  This leaves the OPP table enabled
and MMCX/MXC pinned at low_svs on both error unwind and power-off.

Calling dev_pm_opp_set_opp(core->dev, NULL) directly on power-off and
error unwind would disable the OPP table and drop those votes.

> +
> +void av1e_disable_power_domains(struct av1e_core *core)
> +{
> +	av1e_opp_set_rate(core->dev, 0);
> +	pm_runtime_put_sync(core->pd_dev);
> +}

[Severity: Medium]
Should av1e_disable_power_domains() put core->pd_dev before dropping the
OPP vote?

av1e_enable_power_domains() votes the MMCX/MXC OPP first and then enables
the child AV1ECC core GDSC via core->pd_dev, so tearing them down in the
same order lowers (and once fixed to pass NULL, drops) the parent rail
vote while the core GDSC is still powered on.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media=
/platform/qcom/av1e/av1e_vidc.c
> index a749f1241c73f..62c11391b6b26 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
> @@ -288,6 +288,12 @@ static int av1e_open(struct file *filp)
>  	struct av1e_inst *inst;
>  	int ret;
> =20
> +	ret =3D av1e_core_init(core);
> +	if (ret) {
> +		dev_err(core->dev, "core init failed %d\n", ret);
> +		return ret;
> +	}
> +
>  	inst =3D kzalloc_obj(*inst);
>  	if (!inst)
>  		return -ENOMEM;

[Severity: Medium]
Can this dev_err() dereference a freed core->dev if av1e_remove() races
with av1e_open()?

v4l2_open() only takes a reference on vdev->dev, and
video_unregister_device() does not wait for an in-flight open.  During
av1e_remove(), device_del(&vdev->dev), v4l2_device_unregister(), and
av1e_fw_deinit() synchronously drop all references to core->dev:

CPU0                              CPU1
v4l2_open()
  video_get(vdev)
  av1e_open()
                                  av1e_remove()
                                    video_unregister_device()
                                      put_device(core->dev)
                                    av1e_core_deinit(core)
                                      core->removed =3D true
                                    v4l2_device_unregister()
                                      put_device(core->dev)
                                    av1e_fw_deinit(core)
                                  platform_device_unregister()
                                    /* frees core->dev */
    av1e_core_init(core)
      /* sees core->removed,
         returns -ENODEV */
    dev_err(core->dev, ...)  <-- use-after-free

Logging the failure inside av1e_core_init() while core->lock is held and
!core->removed would avoid touching core->dev after removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D8
