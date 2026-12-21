Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846423;
	b=vXeSLXyhSj/eCtFv9sDe4N2FPAY9AlHjryfFwhiJXcBO7JMdN4ZxS+LmaMx8I9+Cuc3w
	 Yc4BAVX98+dZPSj1DwZV0hEc9b9BDkQiGdXhl7Is1gBoNarqHJKoJMD+tW/QgV1P0iiuX
	 o1q74rKMGBnisfHz4bbfA8scfVH8ztx/brKA8QLkO1FGsWJ4vuK0eYaTv9HHlGj9xuhsy
	 h64Bleb+YN7MskHKVtGWZ2B0mIqa4kLMG2aJwWrWaKNb8gXEk1M6KyQplRXMVjziEVhUf
	 zDnQLmYCVfNuaWRw6J9LDUrxv6Kb5WN30rU9cUzaJ8i5SV9cOJOAvIgJrZhXs/gsihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=icDNvgr7taMSp+96o2s2mQiB3+WOoMJBXQ7lV8lUcQc=;
	b=tOEyJN86Y64rn4liYFJRYO0ziMyFTmlcUMDCgXsaSz/sNtpXzJSwZfTjLyLH5H4ywlal
	 jeQglkuMfiaaxSu+BUEyGrZog37YcfYuecFO99LRRRkEFoc4JPwCmvu+Q+kDC0Lr27+P8
	 yqRyTNI/mB1Ki+IxWTNaPH784xeAOnp7bzaaQxzcNLWISuWramWZyVZmFkN9Va2MA5l+P
	 DiYT61l1NuSV42g28IkC/L5tetBugGQI4eTCfIwZ3kJHjF2LiRANfCrHMlVKKA+8T/rWK
	 T+30++iHaEZCl9o+H9Ydlpmb6VFem3q9DDNOXCZBYbYOC2nE973+B9rXChPK/XxOeVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEmtEr0Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C801606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEmtEr0Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73EB01F000D9;
	Mon, 21 Dec 2026 09:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846422;
	bh=icDNvgr7taMSp+96o2s2mQiB3+WOoMJBXQ7lV8lUcQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UEmtEr0YLLvhYYenjeWPu0F40r9rHaVtsBWwKgLaa21dmjS+t4ESamnI04gwDUymg
	 CZ4a74NIlsfPmD/gf57noqcxdngcw04PXZdPDsQnZtbu0NgBmRSbDoyxOWmWTN9zIR
	 I9iVxmm2FrAtLUPByvHkWdepY7aS0yPcmnvCHWwKBA5fCp33mh/H1aPOsvE4+wSXRC
	 n9HTRwnkqk3nB2YDdHRmTWN0oBRPccyj4jkWQWpmKPMC9CuvRgvXhq40nPYG/fg2S/
	 LiCUZuNW7uc89K6IOGnO2icS6Si1+42LsRfW4f/wZx3j9tq3PPsO26zzXSTx/SxDpJ
	 R2tPDB56L6Paw==
Message-ID: <sashiko-outbox-281366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 3/6] remoteproc: Introduce optional release_fw
 operation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaud Pouliquen" <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-rproc_tee_v23-b4-v25-3-4d6ee8c549af@foss.st.com>
References: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
 <20261221-rproc_tee_v23-b4-v25-3-4d6ee8c549af@foss.st.com>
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
Date: Mon, 21 Dec 2026 09:47:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] remoteproc: rproc_boot_recovery() breaks release_fw() lifecycle
  on recovery
--

commit a745e5c39cb04fef3e6c55a97c4ee6f1b6d019ff
Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

remoteproc: Introduce optional release_fw operation

This commit adds an optional release_fw() callback to struct rproc_ops,
called from rproc_resource_cleanup() when rproc->fw_release_pending is
set after a successful rproc_parse_fw() call.

> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/re=
moteproc_core.c
> index 49ea577cae812..b79e0a987e90e 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1328,6 +1328,10 @@ void rproc_resource_cleanup(struct rproc *rproc)
>  	device_for_each_child(&rproc->dev, NULL, rproc_unregister_vdev_pdev);
> =20
>  	rproc_coredump_cleanup(rproc);
> +
> +	/* A detached remote processor still runs the loaded firmware */
> +	if (rproc->state !=3D RPROC_DETACHED)
> +		rproc_release_fw(rproc);
>  }
>  EXPORT_SYMBOL(rproc_resource_cleanup);
> =20
> @@ -1480,6 +1484,8 @@ static int rproc_fw_boot(struct rproc *rproc, const=
 struct firmware *fw)
>  	if (ret)
>  		goto unprepare_rproc;
> =20
> +	rproc->fw_release_pending =3D true;
> +
>  	/* reset max_notifyid */
>  	rproc->max_notifyid =3D -1;

[Severity: High]
Does calling rproc_release_fw() only from rproc_resource_cleanup() break
the release_fw() contract during crash recovery?

release_fw() is documented as releasing resources acquired by both
parse_fw() and load(), but rproc_boot_recovery() runs rproc_stop(),
ops->coredump(), request_firmware(), and rproc_start() ->
rproc_load_segments() -> ops->load() without releasing the previous
firmware in between.  Backends that hold firmware state across load()
will either leak or collide on every recovery cycle, or fail to reload a
clean image after a crash.

There are three related gaps with fw_release_pending on this path:

- Recovering an attached remoteproc without RPROC_FEAT_ATTACH_ON_RECOVERY
  runs ops->load() in rproc_boot_recovery() while fw_release_pending is
  still false, so release_fw() is skipped on shutdown.

- If request_firmware() or rproc_start() fails in rproc_boot_recovery(),
  rproc_stop() has already set state to RPROC_OFFLINE, causing later
  rproc_shutdown() and rproc_del() calls to return -EINVAL in
  __rproc_shutdown() and permanently skip rproc_release_fw().

- When ops->parse_fw is NULL, rproc_fw_boot() still sets
  fw_release_pending after the no-op rproc_parse_fw(), so a failure in
  rproc_handle_resources() or rproc_alloc_registered_carveouts() invokes
  ops->release_fw() before either parse_fw() or load() has run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-rproc_tee_=
v23-b4-v25-0-4d6ee8c549af@foss.st.com?part=3D3
