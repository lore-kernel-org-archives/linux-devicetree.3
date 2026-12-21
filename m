Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846679;
	b=aAYV5VFZUWEeEkA4o6b8sksS0eNX5DzvkOuSL8F5JOr43D0r8J0asacSuXzdTR5JDWOM
	 bviuUGMZZDrE1QekoWPy1k7xW8G0mkOLg5zlilUglVX8L6ZP0yxrRDBB7z/ztyp6hTa7t
	 Nd/BobD0WADavfwnSWNnLdne1xjLhRNQgVBpi1Fj2Wv0YUqlRiJN2HIsKXdGeFo49lSZm
	 T6olYLtp7MHNBkfhPMdi2NCflDjNnz4vaS8D3opicTwuv6V2AFIVdvbVfPQXndnBL9qpb
	 5MNRTCTJ1Qn9an8Rf6FF47tmMrdUg1AmNK4+Blu5s+M6y7jo7fzJjDmLOOEpiYKlNFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t7d4ABMfkYU+ElfY68VAW8oLaLIk9yZ0rcs1m7/VClQ=;
	b=qL5MWri8JFcp22QXYHsmxssJ8sB5L/omcgxaJIInsiacAuDS/YrwudXIrpLMSub4Ficg
	 RY3sT75GXMidDhFk94m0FPhbJd0yVP9eXjbNwW/NNMAZ/8Ny9yQJc6HA6He/CiMYg8Y23
	 lskepxScw1t7WLIKQ98NoWuWF8J72fhULxoBtyv8LKxrk+wxoVdXCC4u3Twf2EZjU/Kg6
	 f2mWfrW8BZzhXl+xEIujMUMtLfqBJpakPZcUkt32iZ7V3j3NtOQG/zZADvQM5rVz22GNf
	 tQzFe3OesVkHfvSGy0HAgH+7XGcDM91GrkCCN116zh4kPMnI4S36NpallPF5907o3TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwSzsiv4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D59606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwSzsiv4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B031F000D9;
	Mon, 21 Dec 2026 09:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846678;
	bh=t7d4ABMfkYU+ElfY68VAW8oLaLIk9yZ0rcs1m7/VClQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QwSzsiv4hFXmM2NFce5gqtl4TZIZRogj1OabLN2r3hAxuFja0ceF/9BjWNINnXXU8
	 MlCNy8kdF6dGUS4qAPYs4r1VNj4aFHUtW97Ib2x48aJwgtBCSikZgqHONVBPXphC7a
	 eiGOT/zUSIikMg2EzTiXoKH6qvN7TAXxWvYFdM4LsDb/QAAwm4gRtkChr7ByCmtq5p
	 cudffVOY8luEO8aE5wtPFd954yI7XgxhiT81EfQ+Z0ZpgF1BVuwCTdB5uEVWhbSr93
	 AAZ/+b0tmKjdZ7AouiQHi26U9hITPcACncl/UfNQ4v4dFYR/tsa4cgtuDoHwhg0IEn
	 Pg73ybZmrfp1A==
Message-ID: <sashiko-outbox-281375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 4/6] remoteproc: Add TEE support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaud Pouliquen" <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-rproc_tee_v23-b4-v25-4-4d6ee8c549af@foss.st.com>
References: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
 <20261221-rproc_tee_v23-b4-v25-4-4d6ee8c549af@foss.st.com>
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
Date: Mon, 21 Dec 2026 09:51:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] remoteproc: tee: rproc_tee_open_session() leaks -EPROBE_DEFER
  to userspace
- [Medium] remoteproc: tee: supplier unbind race in
  rproc_tee_get_device()
- [Low] remoteproc: tee: missing table ver/reserved checks in
  rproc_tee_parse_fw()
- [Low] remoteproc: !CONFIG_REMOTEPROC_TEE stubs return 0 instead of
  -ENODEV
--

commit 38e727a4a290a516341075cac704e51b7daced53
Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

remoteproc: Add TEE support

This commit adds a TEE client driver and helper API for delegating
remote processor firmware loading, authentication, and lifecycle
management to an OP-TEE trusted application.

> diff --git a/drivers/remoteproc/remoteproc_tee.c b/drivers/remoteproc/rem=
oteproc_tee.c
> new file mode 100644
> index 0000000000000..a74120041a5ab
> --- /dev/null
> +++ b/drivers/remoteproc/remoteproc_tee.c

[ ... ]

> +	/* Make sure the offsets array isn't truncated */
> +	if (struct_size(table, offset, table->num) > table_sz) {
> +		dev_err(&rproc->dev, "resource table incomplete\n");
> +		kfree(table);
> +		ret =3D -EINVAL;
> +		goto release_fw;
> +	}

[Severity: Low]
Should rproc_tee_parse_fw() also check table->ver !=3D 1 and
table->reserved[0] || table->reserved[1] here?

Unlike find_table() in drivers/remoteproc/remoteproc_elf_loader.c, this
accepts a resource table with an unsupported version or non-zero reserved
words.  rsc_table_for_each_entry() does not check those header fields
either, so malformed or zeroed table memory would be silently accepted
instead of failing with -EINVAL and releasing the firmware.

[ ... ]

> +struct device *rproc_tee_get_device(const struct device_node *tee_np)
> +{
> +	int ret;
> +
> +	guard(mutex)(&ctx_lock);
> +
> +	ret =3D rproc_tee_sanity_check(tee_np);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	/* The backend may unbind as soon as ctx_lock is released */
> +	return get_device(rproc_tee_ctx.dev);
> +}

[Severity: Medium]
Can releasing ctx_lock before the caller adds the device link race with
TEE backend unbind?

If __device_release_driver() starts unbinding the TEE device while a
remoteproc driver is probing, device_link_add() still succeeds with a
non-NULL link:

CPU0                              CPU1
__device_release_driver(tee_dev)
  device_links_busy(tee_dev)
    links.status =3D UNBINDING
                                  rproc_tee_get_device()
                                    get_device(rproc_tee_ctx.dev)
                                  device_link_add(dev, tee_dev,
                                    DL_FLAG_AUTOREMOVE_CONSUMER)
                                    link->status =3D SUPPLIER_UNBIND
  rproc_tee_remove()
    rproc_tee_ctx.dev =3D NULL
    tee_client_close_context(...)
  device_links_driver_cleanup()
    WARN_ON(AUTOREMOVE_CONSUMER)  <-- driver-core warning
                                  device_links_driver_bound()
                                    WARN_ON(status !=3D CONSUMER_PROBE)
                                      <-- warning; link forced ACTIVE

The same problem occurs if rproc_tee_remove() completes before
device_link_add() runs: the link starts in DL_STATE_DORMANT, triggers the
WARN_ON() in device_links_driver_bound(), and leaves the consumer bound
to an unbound TEE backend whose context is already closed.

[ ... ]

> +int rproc_tee_open_session(struct rproc *rproc,
> +			   const struct of_phandle_args *tee_phandle)
> +{

[ ... ]

> +	guard(mutex)(&ctx_lock);
> +
> +	ret =3D rproc_tee_sanity_check(tee_phandle->np);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can rproc_tee_open_session() leak -EPROBE_DEFER to userspace when the TEE
backend is not bound?

rproc_tee_sanity_check() returns -EPROBE_DEFER when rproc_tee_ctx.dev is
NULL, which is only valid during driver probe.  rproc_tee_open_session()
is called from rproc prepare() during rproc_boot(), and both sysfs
state_store() and rproc_cdev_write() return the rproc_boot() error
directly to userspace.  Returning -ENODEV here (matching
rproc_tee_invoke() and rproc_tee_load_fw()) would avoid exposing
-EPROBE_DEFER.

[ ... ]

> diff --git a/include/linux/remoteproc_tee.h b/include/linux/remoteproc_te=
e.h
> new file mode 100644
> index 0000000000000..89ce7416fd658
> --- /dev/null
> +++ b/include/linux/remoteproc_tee.h

[ ... ]

> +static inline int rproc_tee_open_session(struct rproc *rproc,
> +					 const struct of_phandle_args *tee_phandle)
> +{
> +	/* This shouldn't be possible */
> +	WARN_ON(1);
> +
> +	return -ENODEV;
> +}
> +
> +static inline int rproc_tee_close_session(struct rproc *rproc)
> +{
> +	/* This shouldn't be possible */
> +	WARN_ON(1);
> +
> +	return 0;
> +}
> +
> +static inline int rproc_tee_parse_fw(struct rproc *rproc, const struct f=
irmware *fw)
> +{
> +	/* This shouldn't be possible */
> +	WARN_ON(1);
> +
> +	return 0;
> +}
> +
> +static inline int rproc_tee_load_fw(struct rproc *rproc, const struct fi=
rmware *fw)
> +{
> +	/* This shouldn't be possible */
> +	WARN_ON(1);
> +
> +	return 0;
> +}
> +
> +static inline int rproc_tee_start(struct rproc *rproc)
> +{
> +	/* This shouldn't be possible */
> +	WARN_ON(1);
> +
> +	return 0;
> +}
> +
> +static inline int rproc_tee_stop(struct rproc *rproc)
> +{
> +	/* This shouldn't be possible */
> +	WARN_ON(1);
> +
> +	return 0;
> +}

[Severity: Low]
Should these !CONFIG_REMOTEPROC_TEE stubs return -ENODEV instead of 0,
matching rproc_tee_open_session()?

If a caller ever reaches them when CONFIG_REMOTEPROC_TEE is disabled,
returning 0 causes rproc_fw_boot() and rproc_start() to treat the
operations as successful and transition the remoteproc to RPROC_RUNNING
instead of aborting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-rproc_tee_=
v23-b4-v25-0-4d6ee8c549af@foss.st.com?part=3D4
