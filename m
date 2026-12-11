Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991793;
	b=sl3kpzgj1AKs+gDLgKTwfaHq90hHFBMAoNHbKX05bQrwRX7zIrFh6s38L+5df/WlNplo
	 zVKiGMYgHPIgwl6zIrB+hJxdYl/qVkx8doufLLPopBvZwRc5jGuf5LbM/yBKtsof9Ne0v
	 ggOAQVe+rYj121HdCwdaTrexs1qgOpJBAXtG+CqWk2nEvizndy5yaMs6urWtkp00kQTjO
	 eCbHbHe4GVXhsmDY3Kdsopqq7YKxKLjeshbXKApao9epQPoQzY8ahsU0vZw7uAmea27FK
	 Nqk7n1ZGG+NXv2lruz9meZVBy6BsZkPaO8T2P4hiwKe9Hc2+YRdptbDgr+/urtM4Ohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lODL3AoRwwV1xiLaCSHz1c1442NasL1JgxJ0xfBW9Z8=;
	b=yqGLno0uYnRDgUz+EBXyYnBTFicemIhDtZitXbJtSwZKopdV6opcQtaBr6HuMNeXFLnC
	 Oygto1kcbNzvL/MaUfTlRPZakjcJ2NvfBToZ0LCBDQcSmWAffIsXsvjUi/xRDD/fEP0jl
	 CmtK5/JA6J1aR+qqaNTW7lrlu+y8AjdN6C0FDnkF+SwSPG94sMGS1uNejnN7MrAImW70C
	 9mPsxhlO9sDDFNKspbNQgiGTSfv1dmcBjDU1mlNJUKpa0hYxUnwiZWlT+4V//t2sCpkg7
	 20jMJhzd1Y/IKU9cylH81v/XcbEkwMSmFOKREjZeYDc38zVF3VEcyu5D0CxvO47a2hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD30TQKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A50606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD30TQKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 039071F0092B;
	Fri, 11 Dec 2026 12:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991793;
	bh=lODL3AoRwwV1xiLaCSHz1c1442NasL1JgxJ0xfBW9Z8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LD30TQKB2ShlsfHNEYimTx+Z0hJlGFup0LzdlwrNBPoAND7QztUkhjRq5q3uusDgO
	 IWAv+LVnayGc5Bj/ORhH1KVKRcLwfLjMuJgYz0KDpNxWmCC72uhCH4MCcoQqm5hOvy
	 DiYSi1gFTF9tjNrJ4I2pxdcTMHzbMHFhIfAferCZJc35FYBdRVo1XEL6jPucoyn/wm
	 p1xFY2dTKLHtr3UT/EvXFZxjA2QmC5DusDyKO8cWdjasqlHI6g7gdx78aWeXM9zwKf
	 +KuGJ0hCoT1U2EoPY4Vuo1wr1djoAgZFDEa3a+EsAyQzFwTecKZVQxDCtlpT1RcMnF
	 PvDuAh0NyRhaQ==
Message-ID: <sashiko-outbox-263375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/7] EDAC/versalnet: Guard against NULL drvdata in
 rpmsg_cb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shubhrajyoti Datta" <shubhrajyoti.datta@amd.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211120936.1762656-2-shubhrajyoti.datta@amd.com>
References: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
 <20261211120936.1762656-2-shubhrajyoti.datta@amd.com>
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
Date: Fri, 11 Dec 2026 12:23:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] EDAC/versalnet: unsynchronized drvdata race and dual endpoint
  in rpmsg_cb()
--

commit e54725ad579c712fb0949750eca09d6ab0b525f5
Author: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

EDAC/versalnet: Guard against NULL drvdata in rpmsg_cb()

This commit adds a NULL check for mc_priv in rpmsg_cb() so messages
arriving before rpmsg_probe() sets drvdata or after rpmsg_remove() clears
it are dropped with a ratelimited warning.

> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 729cf66c5c793..6965c7bdc9195 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -597,6 +597,12 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void=
 *data,
>  	const char *err_str;
>  	u32 *adec_data;
> =20
> +	if (!mc_priv) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Dropping rpmsg message, driver not ready or being removed\n");
> +		return 0;
> +	}
> +
>  	if (*(u8 *)data =3D=3D MCDI_RESPONSE) {
>  		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
>  		return 0;

[Severity: Medium]
Can the plain dev_get_drvdata() in rpmsg_cb() still race with
dev_set_drvdata() in rpmsg_probe() and rpmsg_remove()?

rpmsg_recv_single() calls rpmsg_cb() under ept->cb_lock, while
rpmsg_probe() and rpmsg_remove() hold device_lock(&rpdev->dev).  Because
dev_get_drvdata() and dev_set_drvdata() are plain accesses, this is a
KCSAN data race and lets the compiler reload driver_data past the check:

CPU0                                CPU1
rpmsg_dev_remove()
  rpmsg_remove()
    rpmsg_destroy_ept(mc_priv->ept)
                                    rpmsg_recv_single()
                                      mutex_lock(&ept->cb_lock)
                                      rpmsg_cb()
                                        dev_get_drvdata(&rpdev->dev)
                                        if (!mc_priv)
    dev_set_drvdata(&rpdev->dev, NULL)  <-- data race
                                        mc_priv->...  <-- NULL dereference
  rpmsg_destroy_ept(rpdev->ept)

Both NULL windows stem from amd_rpmsg_driver setting .callback =3D rpmsg_cb
while rpmsg_probe() also calls rpmsg_create_ept().  The core then creates
an unused rpdev->ept before probe and destroys it only after rpmsg_remove()
clears driver_data, which device_unbind_cleanup() already clears later.

Dropping .callback when managing the endpoint manually (or reusing
rpdev->ept and removing dev_set_drvdata(&rpdev->dev, NULL) from
rpmsg_remove()) avoids both the redundant endpoint and the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211120936.1762=
656-1-shubhrajyoti.datta@amd.com?part=3D1
