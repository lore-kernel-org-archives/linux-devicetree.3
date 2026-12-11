Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998130;
	b=gouCurOYDjiVVLRi8EbLLACElvSv8+9bd4KFx6mvigijSxrqK4VR8wqSjBNpcw0dULtY
	 Z91DR8taKiE+oPZ6LloowR7e0EaQXnVsIVBAChAHi+Y/riNJo0DKAscydfPfv+ldJOH0x
	 78ZLIV1jE0PmLKtY00f88H+yOTklSeFkLTccBzuapdpAL9oWPXKxgHGOXjsxxFxalNfJT
	 GBWNY/wPgcUDlRFMloX5SCVBTDjDgkFfO3N6/uXiWwsvPjCFqWo2vYi87DRqIeRjGWFIF
	 Ob+SQ7kXD90RECb/hl3A308pXbgQOmBnnxV0Tq3xgUSItw64MhzQB7qUUxkT3VWRFFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Awuxv5Rxmnw+Q6lxCOAEnmCdI2tBNpQn04GYoF+fICY=;
	b=yTTaP6/00/+/r1jXp+f0OHrG9okPTzrgMi6cxkyrdYSFMVGmwuanRZhYxQ6ikxAvvYY8
	 K3M2vlkID12bfZYrwp5aXl9GC9DWhsDslL3QNKSAy2khkKRgWWgjWO0l15vwbr518Xr+f
	 r6hV7K3Grak6SQ+Ueo4eCu9D7HUHtDISvXIZt2i4DtMFMLgvDcDeFByERGqogKz3SRJj3
	 tiUODYLclt+xFla1stPUAiKIyDQn2KRQWAGWESKPtNLL2n4iAY2E1F9RT67M80Yr72RXt
	 FfQzftWCJoeqAtcsUeq7sftVTwvjjiCxIBfDxzY3Ca8JPOjJPIiYrAgkxn+pD1B4kKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy3dmSa5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D32D606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy3dmSa5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9071F0092B;
	Fri, 11 Dec 2026 14:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998129;
	bh=Awuxv5Rxmnw+Q6lxCOAEnmCdI2tBNpQn04GYoF+fICY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zy3dmSa5QLNjhHmyUbwtW3oFtQuWhMkqvMPYd+7Fgn0cSoQ1PBCWFyZl3ZG3jgZqg
	 Fd+jYS8lJEwbbqsTccCJooTKL/7amrbc92W872TW3wqWC1QVu8qJpCNaCGWkoO/Y+n
	 rt8oDfD0gkohxTJAVd5K1B9uNE29YXhWXNJxh4JCvI53gDtCbq3/Azq6iz1YKk76fV
	 MZ3Fy6dC4wYOZEymJSefgao2hkpkdj4kI2sIswi4q/sjJUFgOmUBS4nkDGFBzQ8DHc
	 DW8ymQUgUxwzwhzaT7vOSnp9ICKk8CoCEzfGya3UgmdxEDL+MmeqqbBGqCJiYlbnC5
	 WPTnBddUpuxBg==
Message-ID: <sashiko-outbox-263619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 3/6] remoteproc: Introduce optional release_fw
 operation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaud Pouliquen" <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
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
Date: Fri, 11 Dec 2026 14:08:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] remoteproc: missing rproc_release_fw() before reload in
  rproc_boot_recovery()
- [Medium] remoteproc: out-of-order rproc_release_fw() in boot error and
  shutdown
- [Medium] remoteproc: unpaired rproc_release_fw() on early
  rproc_fw_boot() errors
- [Medium] remoteproc: unpaired rproc_release_fw() on attached rproc
  shutdown
- [Medium] remoteproc: missing rproc_release_fw() on request_firmware()
  failure
--

commit 2593c82527ce8230109d7d03a6394c71ab186164
Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

remoteproc: Introduce optional release_fw operation

This commit adds an optional release_fw() callback to struct rproc_ops
and invokes it on boot failure, recovery start failure, and shutdown.

> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/re=
moteproc_core.c
> index 49ea577cae812..390d68470c7c7 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1869,6 +1869,8 @@ static int rproc_boot_recovery(struct rproc *rproc)
> =20
>  	/* boot the remote processor up again */
>  	ret =3D rproc_start(rproc, firmware_p);
> +	if (ret)
> +		rproc_release_fw(rproc);
> =20
>  	release_firmware(firmware_p);
> =20

[Severity: High]
Should rproc_boot_recovery() call rproc_release_fw() after rproc_stop()
and coredump, before reloading the firmware?

During crash recovery, rproc_boot_recovery() stops the remote processor
and calls rproc_start() -> rproc_load_segments() without releasing the
previous firmware in between.  Any driver that allocates resources in
ops->load() and frees them in ops->release_fw() leaks or collides on
those resources on every recovery cycle, and a remoteproc_tee backend
that requires release before reload will fail to reload a clean firmware
image.

Note also that rproc_boot_recovery() does not re-run rproc_parse_fw(),
so sharing a single release_fw() callback for both parse_fw() and load()
resources requires defining which state survives across recovery.

[Severity: Medium]
Does rproc_boot_recovery() leak firmware resources when
request_firmware() fails?

By the time request_firmware() runs, rproc_stop() has already set
rproc->state to RPROC_OFFLINE.  Returning without calling
rproc_release_fw() leaves firmware resources allocated, and later calls
to __rproc_shutdown() (including from rproc_del()) return -EINVAL
because the state is already RPROC_OFFLINE, so rproc_release_fw() is
never reached.

In addition, when rproc_start() fails in rproc_boot_recovery(),
rproc_release_fw() runs without rproc_resource_cleanup(), leaving
carveouts, cached_table, prepared hardware, and the IOMMU active in
RPROC_OFFLINE state.

> @@ -2020,6 +2022,8 @@ int rproc_boot(struct rproc *rproc)
>  		}
> =20
>  		ret =3D rproc_fw_boot(rproc, firmware_p);
> +		if (ret)
> +			rproc_release_fw(rproc);
> =20
>  		release_firmware(firmware_p);
>  	}

[Severity: Medium]
Can rproc_boot() invoke rproc_release_fw() when neither parse_fw() nor
load() has succeeded?

rproc_fw_boot() can return an error in rproc_fw_sanity_check(),
rproc_enable_iommu(), rproc_prepare_device(), or rproc_parse_fw() itself
(after parse_fw() has already unwound its own partial allocations).
Calling rproc_release_fw() unconditionally on every rproc_fw_boot()
error triggers unpaired or duplicate release calls, risking double frees
or refcount underflows.

Moving rproc_release_fw() into rproc_fw_boot() under the
clean_up_resources label would ensure it only runs after
rproc_parse_fw() has succeeded.

> @@ -2072,6 +2076,8 @@ static int __rproc_shutdown(struct rproc *rproc, bo=
ol force)
> =20
>  	rproc_disable_iommu(rproc);
> =20
> +	rproc_release_fw(rproc);
> +
>  	/* Free the copy of the resource table */
>  	kfree(rproc->cached_table);
>  	rproc->cached_table =3D NULL;

[Severity: Medium]
Is rproc_release_fw() called too late in __rproc_shutdown() and on the
rproc_boot() error path?

In both paths, rproc_release_fw() runs after rproc_resource_cleanup(),
rproc_unprepare_device(), and rproc_disable_iommu().  Since
rproc_disable_iommu() detaches and frees rproc->domain without clearing
the pointer, and rproc_unprepare_device() tears down clocks and power
domains, a release_fw() callback that unmaps IOMMU carveouts or accesses
prepared hardware will hit a use-after-free on rproc->domain or touch
unpowered hardware.

The state seen by release_fw() is also inconsistent across callers:
rproc->cached_table and rproc->table_ptr are already freed and NULL on
the rproc_boot() error path, still allocated in __rproc_shutdown(), and
untouched in rproc_boot_recovery().  Calling rproc_release_fw() before
rproc_unprepare_device() in both __rproc_shutdown() and rproc_fw_boot()
would restore reverse teardown order.

[Severity: Medium]
Does __rproc_shutdown() make an unpaired rproc_release_fw() call when
stopping an attached remote processor?

When a remote processor enters RPROC_ATTACHED via rproc_attach() (or
crashes from RPROC_ATTACHED), neither rproc_parse_fw() nor
rproc_load_segments() ever ran.  Because rproc_stop() overwrites
rproc->state to RPROC_OFFLINE before rproc_release_fw() is invoked, the
callback cannot even inspect rproc->state to skip the release, risking
double frees or unexpected firmware release errors for drivers that
support both attach and firmware-boot modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rproc_tee_=
v23-b4-v24-0-d447103b16aa@foss.st.com?part=3D3
