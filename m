Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931534;
	b=Dv5hPldiaIzq33Ka4Vf1FH17rbbVyxV6NihfC55Y2jDkSTTlt97Ix6TYXrTH40ehF//6
	 6C/xHdsm+Nkx4Dfu5PEpAh0j2Et3lypYvDvpVZNleiXXDWPHoLcPzO92Srnlpdy4LwEfJ
	 gEV6ElPvSYY3XU52E+OSreeeMwz87/Raip6iDOFzN9j/wORDpDnDOUAhq3qTb+n2yWs1h
	 O0LpKPjrjOGaW1DMEaEyE4v3514d0Qs1ATrmjG1um0OSwck5XqhQQwnbJaxkYi5dTVmaq
	 pqZVOX295MPTN//Xl9uQa8G5Kz0z61FOKo2+fjyzXgU3N6pdsLwD0rmAPhz7N7e894g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uGvkWjv9hFXJmAhniUglYS11/K7x/I6BcJ9FB1oY2ZY=;
	b=RKv/DzXo9Bvp6vABCJGtayvIFXa6XKE5OpxPNaCyohMX20wqgneT0nbPG4gxtwn/Q2GI
	 PRQsL9U3rIFR7EEzqAkg1xkGVyEM2LO51lYdQvDbtJlSauFfXUuccE09KG8rnAB7IJ8v5
	 DusKNllSskX66VoRKu8EB1eDWg/x9v+zkoCuFrnzS2m6t+O/f7w8KmQXrYhlVNNV4wjed
	 Pfj7dQ66N6EZMPuqBvHmhm4bqHwaEBWzCsADBml+LpAY7DIuNQ9keBMSaJWFblh+Rp6Gd
	 SwlYL4FsVnCtta5zWyL7H2zeSWuRsmHetiGSSV5EjnyoMFWj5W1GCPuxlQzwretwxDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKxct5lB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FD9606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKxct5lB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 223EE1F0092B;
	Thu, 10 Dec 2026 19:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931533;
	bh=uGvkWjv9hFXJmAhniUglYS11/K7x/I6BcJ9FB1oY2ZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iKxct5lBadQ5tFOWgce3c5Q08T0aervq+xdcfLmNTYv9XcbknzkxNe6XOexj+22Hv
	 uc7bpCOQXcUhNamnv9fIZzg/KRWr+zwKpi1f21rDfsaj3BM9PQ3cizXCrGXyM7B11E
	 pcjjoeD8OrKgTdPiIsUOT/z5RWRrykxUbpoyjTU6E4acb3CTO+xo460fh+H2nWfpHr
	 vzbdTSmt+4gFJxeF0ap/Gdx6pMBsXR7tORbYtXEvaDGwndWot0VWoeYVWL6inpjQTk
	 vb9WwTUdZgQciGqoyGvtRwsWpsPS/s5+6VVebgpCwbFVAhjbY+y89ZyYq6qmlKzIuC
	 adVzLrxXz2yfg==
Message-ID: <sashiko-outbox-261937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 21/21] phy: cadence-torrent: allow forcing a PHY
 re-configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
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
Date: Thu, 10 Dec 2026 19:38:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: cadence-torrent: force_reconfigure omits APB/CDB and WIZ
  reset
--

commit 15b9641c81fa8a1dcb9bcfa997ed410743ec4439
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: allow forcing a PHY re-configuration

This commit adds a force_reconfigure module parameter to
phy-cadence-torrent so cdns_torrent_phy_probe() ignores the
already-configured state and runs the configuration path even when the
bootloader has already configured the PHY.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index fb5bacdda3afa..984d89b34df57 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -5132,7 +5137,12 @@ static int cdns_torrent_phy_probe(struct platform_=
device *pdev)
>  	if (ret)
>  		goto cleanup;
> =20
> -	tp_data->already_configured =3D tp_is_already_configured(tp_data);
> +	/* When forced, ignore a configuration left by the bootloader and always
> +	 * re-configure the PHY from scratch.
> +	 */
> +	if (!tp_force_reconfigure)
> +		tp_data->already_configured =3D tp_is_already_configured(tp_data);
> +
>  	if (!tp_data->already_configured) {
>  		bool ref_clk_changed =3D false;
> =20

[Severity: Medium]
Does forcing already_configured to false actually reset the CDB registers
back to hardware defaults?

When tp_force_reconfigure is set, cdns_torrent_phy_probe() asserts lnk_rst
and phy_rst before tp_configure_links(), without pulsing apb_rst.  Those
resets do not clear the CDB register bank (tp_phy_off() asserts both and
tp_phy_on() deasserts them without reprogramming CDB registers).

tp_configure_links() relies on power-on defaults and skips registers not
used by the target setup, such as unmatched lane registers in
tp_find_cfg_write_lanes_reg() and unused PLLs.  If the bootloader programmed
a different protocol or PLL mapping, stale values remain in those registers.

On TI K3 platforms, drivers/phy/ti/phy-j721e-wiz.c:wiz_probe() also checks
P_ENABLE and P_ENABLE_FORCE independently and skips wiz_init() (including
the por_en reset and lane mode setup), so force_reconfigure leaves the
parent WIZ wrapper unreset as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D21
