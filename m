Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846721;
	b=sq+jb8pNPj2U9byOYkWP85ugJhkbvV45d8qtzCyG17cHXOmK0R5M7WZwA+VIaRmxFCSX
	 5J5Ny6/qnbQrRqDkuc5PLq0gyRU19M4U1mpR7dsmyNL9QW3MRQFFf9M1msdWGpL/sX3EQ
	 aCy2pehqnT71Ust8TOuYCAs3W2bpHYlgujTnQqMEnD8sYB87LfZHK6n5VH+gcvHl0Lcpg
	 310xEoJvo7OsPMsvA9THJcyVA6xOklSV1l+w5IYhjFQtfbXSEX55QcRGL11sRKRggZ82W
	 frVFOwNvyOxjgZ0R5sEWCRUjMzECouDP9zRJ6RsQXMfoWVa2u21zYzR6Eh8VXdiBIyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q/OxjfGHLPQ6IkDvZTu0RF7lRkdLXVIwPhxp2kjExNs=;
	b=o2Ogn85vExnT94SqT9lsooA3X8kjnTEqW9UMf1Gy1fG7Nu1PLhsHffcDY5zGICppDNsV
	 jWeKqF7FvXlg/e2YdnJwfnAcT4Itre5KMZUblcG/BXC830YL9L+aDWHgzZeHo7x2wUOOx
	 BydDbafQgDN/Z+RuhhwD/um8mSBgvUqh1jtVtHFZhjn/0azu4Sr7eaOFghuQVG5pFEKFe
	 gPQn9D1krs+u5rlK4assbAUhy3DhsiWuKh1XZcrC0r1es62A02Orgyg7WibitcxzRcMLn
	 ykrj+aS6fyH3YzuXci3xhpnueEQqQGKYtlYXkV/4+h5P+qh8xqZ1R0Ig/W+nl3u/vFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nI2VU816;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77BC606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nI2VU816
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2E91F000D9;
	Mon, 21 Dec 2026 09:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846720;
	bh=Q/OxjfGHLPQ6IkDvZTu0RF7lRkdLXVIwPhxp2kjExNs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nI2VU8165fKGJOwNP7CJ+hR8GPninLDYCSlHAnQoijlA3mYWEoX8AwBv8jBFQkPYU
	 NgaGJAFVTDeDCRPCS91EhENeeVeTY/z/1ruJ74w1Nk3Fq98KThCujBx3dKKDvw+JR7
	 W34xhZalfene7cDqhZC5FziZ7icmpRQrxAZvzFVW3E8elGW9O7OU2kncBSECIQOTQc
	 fcL9VRiyF1XFYQHnRqT/Zcyjd7ZUWSopKji9f2w+JFHF+AY8YLyobtFZMn7TtyZ4kZ
	 tAD0S+DXiVtoJjLrCJQb+Amka3oHKdoy0kHUmNv1fxjrawd+1CSBDQLAkSXfO4ria7
	 fcNx+5zqHGNuw==
Message-ID: <sashiko-outbox-281377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 6/6] remoteproc: stm32: add OP-TEE backend support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaud Pouliquen" <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-rproc_tee_v23-b4-v25-6-4d6ee8c549af@foss.st.com>
References: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
 <20261221-rproc_tee_v23-b4-v25-6-4d6ee8c549af@foss.st.com>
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
Date: Mon, 21 Dec 2026 09:51:59 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] remoteproc: stm32: st,syscfg-pdds skipped in DT parse and
  start in TEE mode
- [Medium] remoteproc: stm32: leak carveouts on TEE prepare() or
  parse_fw() failure
- [Medium] remoteproc: stm32: missing release_fw and cleanup on failed
  recovery remove
- [Medium] remoteproc: stm32: TOCTOU race with TEE unbind in
  stm32_rproc_tee_link()
- [Low] remoteproc: stm32: missing stm32_rproc_add_coredump_trace() in
  TEE start
--

commit 87793d7bcfb1d5392beaf3eae9661d11de7682c4
Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

remoteproc: stm32: add OP-TEE backend support

This commit integrates OP-TEE-controlled firmware loading into stm32_rproc
when the st,rproc-tee devicetree property is present, linking the driver to
the remoteproc TEE backend device and using the remoteproc_tee operations.

> diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_=
rproc.c
> index 6edf9a99e7d3c..2f9cb428f40a2 100644
> --- a/drivers/remoteproc/stm32_rproc.c
> +++ b/drivers/remoteproc/stm32_rproc.c

[ ... ]

> @@ -278,6 +293,43 @@ static int stm32_rproc_prepare(struct rproc *rproc)
>  	}
>  }
> =20
> +static int stm32_rproc_tee_prepare(struct rproc *rproc)
> +{
> +	struct stm32_rproc *ddata =3D rproc->priv;
> +	int ret;
> +
> +	ret =3D rproc_tee_open_session(rproc, &ddata->tee_phandle);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D stm32_rproc_prepare(rproc);
> +	if (ret)
> +		rproc_tee_close_session(rproc);
> +
> +	return ret;
> +}
> +
> +static int stm32_rproc_tee_unprepare(struct rproc *rproc)
> +{
> +	return rproc_tee_close_session(rproc);
> +}

[Severity: Medium]
Can this leak carveouts and coredump segments on a failed TEE boot?

stm32_rproc_prepare() adds entries to rproc->carveouts and
rproc->dump_segments for each DT memory-region.  When rproc_tee_parse_fw()
fails (for example, on an unsigned or corrupt image), rproc_fw_boot() jumps
directly to unprepare_rproc without calling rproc_resource_cleanup(), and
stm32_rproc_tee_unprepare() only closes the TEE session.  The same leak
happens if stm32_rproc_prepare() fails partway through its loop.

Subsequent boot retries accumulate duplicate carveouts and ioremap_wc()
mappings, and removing the offline device leaks them permanently since
rproc_type_release() does not free either list.

> +
> +static int stm32_rproc_tee_link(struct device *dev, struct device_node *=
tee_np)
> +{
> +	struct device_link *link;
> +	struct device *tee_dev;
> +
> +	tee_dev =3D rproc_tee_get_device(tee_np);
> +	if (IS_ERR(tee_dev))
> +		return PTR_ERR(tee_dev);
> +
> +	/* create a managed link with the TEE device ensuring proper cleanup */
> +	link =3D device_link_add(dev, tee_dev, DL_FLAG_AUTOREMOVE_CONSUMER);
> +	put_device(tee_dev);
> +
> +	return link ? 0 : -ENOMEM;
> +}

[Severity: Medium]
Can stm32_rproc_tee_link() race with unbinding of the TEE backend device?

rproc_tee_get_device() drops ctx_lock before returning tee_dev, so the
supplier can start unbinding before device_link_add() runs:

CPU0                                CPU1
stm32_rproc_tee_link()
  rproc_tee_get_device()
    get_device(tee_dev)
    unlock(&ctx_lock)
                                    __device_release_driver(tee_dev)
                                      device_links_busy(tee_dev)
                                        /* DL_DEV_UNBINDING */
  device_link_add(dev, tee_dev, ...)
    /* DL_STATE_SUPPLIER_UNBIND */
  return 0
stm32_rproc_probe() returns 0
  device_links_driver_bound(dev)
    WARN_ON(...)  <-- splat
                                      rproc_tee_remove()
                                      device_links_driver_cleanup(tee_dev)
                                        WARN_ON(...)  <-- splat

Because device_link_add() still returns a non-NULL link in
DL_STATE_SUPPLIER_UNBIND (or DL_STATE_DORMANT if unbind already finished),
probe succeeds with a DL_STATE_ACTIVE link to an unbound TEE backend and
triggers driver-core WARN_ON splats.

Also, if device_link_add() returns NULL because tee_dev is being
unregistered concurrently, returning -ENOMEM hides what should be a defer
or -ENODEV.

[ ... ]

> @@ -653,6 +705,18 @@ static const struct rproc_ops st_rproc_ops =3D {
>  	.get_boot_addr	=3D rproc_elf_get_boot_addr,
>  };
> =20
> +static const struct rproc_ops st_rproc_tee_ops =3D {
> +	.prepare	=3D stm32_rproc_tee_prepare,
> +	.unprepare	=3D stm32_rproc_tee_unprepare,
> +	.start		=3D rproc_tee_start,
> +	.stop		=3D stm32_rproc_tee_stop,
> +	.kick		=3D stm32_rproc_kick,
> +	.load		=3D rproc_tee_load_fw,
> +	.parse_fw	=3D rproc_tee_parse_fw,
> +	.find_loaded_rsc_table =3D rproc_tee_find_loaded_rsc_table,
> +	.release_fw	=3D rproc_tee_release_fw,
> +};

[Severity: Low]
Should st_rproc_tee_ops.start wrap rproc_tee_start() to call
stm32_rproc_add_coredump_trace()?

stm32_rproc_start() registers RSC_TRACE buffers from the resource table as
coredump segments before booting the coprocessor.  Pointing .start directly
at rproc_tee_start() omits those trace buffers from ELF coredumps collected
on crash recovery in TEE mode.

[ ... ]

> @@ -710,58 +774,60 @@ static int stm32_rproc_parse_dt(struct platform_dev=
ice *pdev,
[ ... ]
> +	if (!ddata->tee_phandle.np) {
[ ... ]
> +		err =3D stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
> +		if (err)
> +			dev_info(dev, "failed to get pdds\n");
>  	}
> =20
> -	err =3D stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
> -	if (err)
> -		dev_info(dev, "failed to get pdds\n");
> -
>  	*auto_boot =3D of_property_read_bool(np, "st,auto-boot");

[Severity: Medium]
Should st,syscfg-pdds stay outside the if (!ddata->tee_phandle.np) block?

Moving it inside leaves ddata->pdds.map permanently NULL in TEE mode, so
PWR_MCUCR.PDDS is never cleared on start (st_rproc_tee_ops.start calls
rproc_tee_start() directly) and the PDDS update in stm32_rproc_release(),
called from stm32_rproc_tee_stop(), becomes dead code.

Both the st,stm32-rproc.yaml binding and the commit message only exclude
reset and holdboot handling in TEE mode while keeping st,syscfg-pdds
allowed.  If Linux still manages PDDS in TEE mode, platform Standby entry
after stopping the M4 is broken; if OP-TEE owns PDDS, the binding should
forbid st,syscfg-pdds alongside st,rproc-tee.

[ ... ]

> @@ -893,6 +991,15 @@ static void stm32_rproc_remove(struct platform_devic=
e *pdev)
>  		rproc_shutdown(rproc);
> =20
>  	rproc_del(rproc);
> +
> +	/*
> +	 * unprepare() closes the TEE session on shutdown, but a failed stop or
> +	 * recovery can leave it open: close it before the rproc is released.
> +	 */
> +	if (ddata->tee_phandle.np)
> +		rproc_tee_close_session(rproc);
> +	of_node_put(ddata->tee_phandle.np);

[Severity: Medium]
Does this fallback path leave the firmware loaded in OP-TEE and leak rproc
resources after a failed crash recovery?

If rproc_boot_recovery() fails in request_firmware() or rproc_start() after
rproc_stop() has set rproc->state to RPROC_OFFLINE, it returns without
calling rproc_resource_cleanup() or rproc_release_fw().  When
stm32_rproc_remove() later runs, both rproc_shutdown() and rproc_del() exit
early with -EINVAL because the state is already RPROC_OFFLINE.

Calling rproc_tee_close_session() directly then closes the TEE session
without invoking TA_RPROC_CMD_RELEASE_FW (leaving the previous firmware
loaded in the TA) and without freeing the carveout ioremap_wc() mappings,
dump segments, traces, and rproc->cached_table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-rproc_tee_=
v23-b4-v25-0-4d6ee8c549af@foss.st.com?part=3D6
