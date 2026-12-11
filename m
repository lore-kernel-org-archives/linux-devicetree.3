Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998700;
	b=EOn7DmF6xL6XMqnlnKkWkZhf4x71MQOGy8hXZhTZIUQLJT6JyQBTmy31CmlVweUc2YLD
	 5euBcHVdnl7hhVhmMSNyEj1fFfvywrwVM9AImK7KJyEkeF2/yC2YxihV1rVtAx+FmHWwj
	 JcFtN73jvUiBSSLw9HkkJsbtOkFN4wdG2Exk5lcSbSQmexQdhIKvqExG7JfCwJ2/KsNFb
	 FVALVsdO1UnIPsMQop4eHGkMuecA9xC0vTRtMWJ2MlLOS/NwHSNqD1b4PysyQZH0slW6G
	 MfnNRSqZEQDw0RnCqzgr3r+TJZPP/FzACyCV6O+HC/fAA/Wgw5FRS2t56pe5r8DBgzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uKNVllSRDSflnGUf7VgIkvo2CKK/8DeU86y5yZK1jn4=;
	b=0mvva1mOTuKGTx7AtZISL0HX8dWrQ/86dglRu0jr3sG61l51R/sn/++XQ3v50Ln6qttL
	 P9ReR/YjI+S4hpmIG2p/FVlNyrWT0d7EkCT5D7VCyzh7exTosbHkPPB8E00HNLdlapHOZ
	 hn6a6eszSr5fPyNsKFKM5in2ulw+HStw8yVY5F6rLcxpQQWXh8AQ98+gsQs5NFCi+9PzA
	 AQB4xASDFvdxV2lAfBkpBVT8lXCFN0AndBzeUbKN5wf+fBxHiYspJmrrnilEIXwOMI4Sv
	 rGRQ32Mbij0jiScx7G1pb9IwrXJ1f5Z/TzNTW2Wx9AH9veGYiKnCYaTDgc+MPsdPALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkpwAGys;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EF1606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkpwAGys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD0A31F00A06;
	Fri, 11 Dec 2026 14:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998699;
	bh=uKNVllSRDSflnGUf7VgIkvo2CKK/8DeU86y5yZK1jn4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fkpwAGysAEa0YYdiQD4NuTbATuOyo158kaZ/u+rzMQp4ZAAJ3ijVWuDpiDRANg287
	 G+nw71ec1TXnQMyZ4NCbB88BJGvVH9FzvRDg7bVZq6sF03HdUjn4AnYhAEcBWALWfz
	 WueOkCHYaDGBYX3GO0VLBkH4nUPRPkTA68q5cE6MB+flYnOvPVk1jpi24AV6Cl/etW
	 n7zm5bpSXlDblb1y270FAxKjbNzaC7LbZDvT31Mj4RVhUDdKwVWCwIez1DAlT/67oB
	 qxcYLeIRbE3y7HaYDI+0SbZrh+yjdZefS0IV6jxj9svlT7paoN1uk7JMXDChaMgtu0
	 9BSDmkhAQC3SQ==
Message-ID: <sashiko-outbox-263648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 6/6] remoteproc: stm32: add OP-TEE backend support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaud Pouliquen" <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-6-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-6-d447103b16aa@foss.st.com>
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
Date: Fri, 11 Dec 2026 14:18:19 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] remoteproc: missing rproc_release_fw() on request_firmware()
  failure
- [Medium] remoteproc: tee: supplier unbind race leaves stale closed TEE
  session
- [Medium] remoteproc: tee: interruptible mutex in rproc_tee_stop()
  breaks teardown
- [Medium] remoteproc: stm32: st,syscfg-pdds skipped in DT parse and
  start in TEE mode
- [Medium] remoteproc: tee: rproc_tee_find_loaded_rsc_table() clobbers
  rproc->table_sz
- [Medium] remoteproc: stm32: leak carveouts when rproc_tee_parse_fw()
  fails
- [Medium] remoteproc: unlocked rproc_tee_ctx.dev read in
  rproc_tee_parse_fw()
- [Medium] remoteproc: tee: unlocked rproc_tee_ctx.dev read in
  rproc_tee_parse_fw()
- [Low] remoteproc: stm32: missing stm32_rproc_add_coredump_trace() in
  TEE start
- [Low] remoteproc: stm32: missing tee_phandle.np check in
  stm32_rproc_probe()
--

commit 4a8caf6e7667dd3385497153b9674b9288e60d96
Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

remoteproc: stm32: add OP-TEE backend support

This commit integrates OP-TEE-controlled firmware loading into stm32_rproc
by parsing the st,rproc-tee devicetree property and wiring up the
remoteproc_tee operations and registration path.

> diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_=
rproc.c
> index 6edf9a99e7d3c..b2645baa9d035 100644
> --- a/drivers/remoteproc/stm32_rproc.c
> +++ b/drivers/remoteproc/stm32_rproc.c

[ ... ]

> @@ -226,6 +228,19 @@ static int stm32_rproc_release(struct rproc *rproc)
>  	return 0;
>  }
> =20
> +static int stm32_rproc_tee_stop(struct rproc *rproc)
> +{
> +	int err;
> +
> +	stm32_rproc_request_shutdown(rproc);
> +
> +	err =3D rproc_tee_stop(rproc);
> +	if (err)
> +		return err;
> +
> +	return stm32_rproc_release(rproc);
> +}

[Severity: Medium]
Can a pending signal abort stm32_rproc_tee_stop() during non-abortable
teardown and leave the remote processor running?

rproc_tee_stop() acquires ctx_lock with mutex_lock_interruptible(). If a
signal arrives while ctx_lock is contended, stm32_rproc_tee_stop() returns
-EINTR without stopping the coprocessor or calling stm32_rproc_release().
Both rproc_start() error rollback and stm32_rproc_remove() ->
rproc_tee_unregister() -> rproc_del() -> __rproc_shutdown() ignore stop
failures and continue freeing carveouts, the TEE session, mailboxes, and
ddata->workqueue while the remote processor is still active. Using
mutex_lock(&ctx_lock) in rproc_tee_stop(), matching rproc_tee_release_fw()
and rproc_tee_unregister(), avoids this.

[ ... ]

> @@ -653,6 +668,17 @@ static const struct rproc_ops st_rproc_ops =3D {
>  	.get_boot_addr	=3D rproc_elf_get_boot_addr,
>  };
> =20
> +static const struct rproc_ops st_rproc_tee_ops =3D {
> +	.prepare	=3D stm32_rproc_prepare,
> +	.start		=3D rproc_tee_start,

[Severity: Low]
Should the TEE start path also call stm32_rproc_add_coredump_trace()?

stm32_rproc_probe() still configures coredump ELF info and
stm32_rproc_prepare() still registers reserved-memory segments, but wiring
.start directly to rproc_tee_start skips stm32_rproc_add_coredump_trace()
(called by stm32_rproc_start() in the non-TEE path), omitting RSC_TRACE
buffers from coredumps on crash recovery.

> +	.stop		=3D stm32_rproc_tee_stop,
> +	.kick		=3D stm32_rproc_kick,
> +	.load		=3D rproc_tee_load_fw,
> +	.parse_fw	=3D rproc_tee_parse_fw,

[Severity: Medium]
Does a failed rproc_tee_parse_fw() leak the carveouts and coredump segments
registered by stm32_rproc_prepare()?

Unlike the non-TEE stm32_rproc_parse_fw(), which always returns 0,
rproc_tee_parse_fw() can fail (for example on firmware authentication or
TEE invocation error). On failure, rproc_fw_boot() jumps to unprepare_rproc
and skips rproc_resource_cleanup(), while st_rproc_tee_ops leaves .unprepare
unset. Repeated failed boots accumulate duplicate entries on
rproc->carveouts and rproc->dump_segments, and removing the offline device
leaks all of them because rproc_type_release() does not free either list.

[Severity: Medium]
Can rproc_tee_parse_fw() dereference a freed rproc_tee_ctx.dev in dev_err()
when memremap() fails?

rproc_tee_parse_fw() reads global rproc_tee_ctx.dev without holding ctx_lock
or a device reference after rproc_tee_get_loaded_rsc_table() has released
ctx_lock. If a signal interrupts __rproc_shutdown() inside rproc_del()
during TEE device removal, teardown proceeds without waiting for
rproc->lock:

CPU0 (cdev write)                 CPU1 (TEE remove)
rproc_boot()
  mutex_lock(&rproc->lock)
  rproc_tee_parse_fw()
    rproc_tee_get_loaded_rsc_table()
    memremap() -> NULL
                                  device_links_unbind_consumers()
                                    stm32_rproc_remove()
                                      rproc_del()
                                        __rproc_shutdown() -> -EINTR
                                  rproc_tee_remove()
                                    rproc_tee_ctx.dev =3D NULL
                                  optee_release_device()
                                    kfree(optee_device)
    dev_err(rproc_tee_ctx.dev, ...)  <-- use-after-free

Using dev_err(&rproc->dev, ...) instead, as in rproc_tee_release_fw(),
avoids reading rproc_tee_ctx.dev altogether.

> +	.find_loaded_rsc_table =3D rproc_tee_find_loaded_rsc_table,

[Severity: Medium]
Can rproc_tee_find_loaded_rsc_table() cause a NULL pointer dereference or
slab out-of-bounds read in rproc_start() during crash recovery?

Unlike rproc_elf_find_loaded_rsc_table(), rproc_tee_find_loaded_rsc_table()
unconditionally overwrites rproc->table_sz with the size returned by OP-TEE
without checking rproc->cached_table or its allocated size. During crash
recovery, rproc_boot_recovery() reloads firmware and calls rproc_start()
without re-running rproc_parse_fw(). If the replacement firmware has a
larger resource table (or adds one where rproc->cached_table was NULL),
rproc_start() executes memcpy(loaded_table, rproc->cached_table,
rproc->table_sz), dereferencing NULL or copying past the end of
cached_table into shared remoteproc RAM.

> +	.release_fw	=3D rproc_tee_release_fw,
> +};

[Severity: Medium]
Does crash recovery leak the firmware loaded in OP-TEE if
request_firmware() fails?

In rproc_boot_recovery(), rproc_stop() stops the remote processor and sets
rproc->state to RPROC_OFFLINE without calling rproc_release_fw(). If
request_firmware() then fails, rproc_boot_recovery() returns immediately
without calling rproc_release_fw(rproc), unlike its rproc_start() error
path:

drivers/remoteproc/remoteproc_core.c:rproc_boot_recovery() {
    ...
	ret =3D request_firmware(&firmware_p, rproc->firmware, dev);
	if (ret < 0) {
		dev_err(dev, "request_firmware failed: %d\n", ret);
		return ret;
	}
    ...
}

Because rproc->state is already RPROC_OFFLINE, later rproc_shutdown() or
rproc_del() calls return -EINVAL early and never invoke
rproc_tee_release_fw(), leaving the previous firmware loaded in the TA.

[ ... ]

> @@ -710,58 +736,59 @@ static int stm32_rproc_parse_dt(struct platform_dev=
ice *pdev,
>  		dev_info(dev, "wdg irq registered\n");
>  	}
> =20
> -	ddata->rst =3D devm_reset_control_get_optional(dev, "mcu_rst");
> -	if (!ddata->rst) {
> -		/* Try legacy fallback method: get the first reset */
> -		ddata->rst =3D devm_reset_control_get_exclusive(dev, NULL);
> -	}
> -	if (IS_ERR(ddata->rst))
> -		return dev_err_probe(dev, PTR_ERR(ddata->rst),
> -				     "failed to get mcu_reset\n");
> +	if (!ddata->tee_phandle.np) {

[ ... ]

> +		err =3D stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
> +		if (err)
> +			dev_info(dev, "failed to get pdds\n");
>  	}
> -
> -	err =3D stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
> -	if (err)
> -		dev_info(dev, "failed to get pdds\n");
> -
>  	*auto_boot =3D of_property_read_bool(np, "st,auto-boot");

[Severity: Medium]
Should st,syscfg-pdds still be parsed and updated when using OP-TEE?

Moving stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds) under
if (!ddata->tee_phandle.np) leaves ddata->pdds.map permanently NULL in TEE
mode, and st_rproc_tee_ops.start calls rproc_tee_start directly without
clearing PDDS. That makes the PDDS update factored into
stm32_rproc_release() by commit "remoteproc: stm32: Create sub-functions to
request shutdown and release" dead code in TEE mode, and contradicts
st,stm32-rproc.yaml, which still allows st,syscfg-pdds alongside
st,rproc-tee. As a result, PWR_MCUCR.PDDS is never cleared on start or set
on stop, breaking platform Standby entry after stopping the remoteproc.

[ ... ]

> @@ -826,11 +854,29 @@ static int stm32_rproc_probe(struct platform_device=
 *pdev)
>  	if (ret < 0 && ret !=3D -EINVAL)
>  		return ret;
> =20
> -	rproc =3D devm_rproc_alloc(dev, np->name, &st_rproc_ops, fw_name, sizeo=
f(*ddata));
> -	if (!rproc)
> +	if (of_property_present(np, "st,rproc-tee")) {
> +		ret =3D of_parse_phandle_with_fixed_args(np, "st,rproc-tee", 1, 0,
> +						       &tee_phandle);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "failed to parse st,rproc-tee\n");

[Severity: Low]
Can an unresolvable non-zero st,rproc-tee phandle silently fall back to
non-TEE mode?

When cells_name is NULL, of_phandle_iterator_next() does not fail if
of_find_node_by_phandle() returns NULL, so of_parse_phandle_with_fixed_args=
()
can return 0 with tee_phandle.np =3D=3D NULL. Because the rest of probe uses
tee_phandle.np to select TEE mode, a dangling phandle silently registers
st_rproc_ops (or fails later with a misleading mcu_reset error). Checking
!tee_phandle.np alongside ret avoids this.

[ ... ]

> @@ -863,7 +921,10 @@ static int stm32_rproc_probe(struct platform_device =
*pdev)
>  	if (ret)
>  		goto free_wkq;
> =20
> -	ret =3D rproc_add(rproc);
> +	if (ddata->tee_phandle.np)
> +		ret =3D rproc_tee_register(dev, rproc, &ddata->tee_phandle);
> +	else
> +		ret =3D rproc_add(rproc);

[Severity: Medium]
Can rproc_tee_register() race with TEE device unbinding and leave
stm32_rproc bound with a closed TEE session?

rproc_tee_register() calls device_link_add(dev, rproc_tee_ctx.dev,
DL_FLAG_AUTOREMOVE_CONSUMER) without checking whether the link was created
in DL_STATE_SUPPLIER_UNBIND:

CPU0 (TEE unbind)                 CPU1 (stm32_rproc_probe)
__device_release_driver()
  device_links_busy()
    links.status =3D DL_DEV_UNBINDING
                                  rproc_tee_register()
                                    mutex_lock(&ctx_lock)
                                    device_link_add(...)
                                      status =3D DL_STATE_SUPPLIER_UNBIND
                                    list_add(&trproc->node, ...)
                                    mutex_unlock(&ctx_lock)
  rproc_tee_remove()
    mutex_lock(&ctx_lock)
    tee_client_close_session(...)
    trproc->session_open =3D false
    rproc_tee_ctx.dev =3D NULL
    mutex_unlock(&ctx_lock)
  device_links_driver_cleanup()  <-- WARN_ON
                                    rproc_add(rproc) -> 0
                                  device_links_driver_bound()  <-- WARN_ON

This triggers driver-core WARN_ON splats and leaves trproc on
rproc_tee_ctx.rproc_list with session_open =3D=3D false. If the TEE client
device later re-probes, rproc_tee_load_fw(), rproc_tee_start(),
rproc_tee_stop(), rproc_tee_get_loaded_rsc_table(), and
rproc_tee_release_fw() do not check trproc->session_open and invoke
tee_client_invoke_func() with the stale closed session_id.

[Severity: Medium]
In the same supplier-unbind window, can rproc_tee_parse_fw() hit a data
race and use-after-free on rproc_tee_ctx.dev?

Because rproc_tee_register() still calls rproc_add(rproc) after
device_link_add() returns a DL_STATE_SUPPLIER_UNBIND link, boot_work or
sysfs can enter rproc_tee_parse_fw() before rproc_tee_remove() acquires
ctx_lock:

CPU0 (TEE remove)                 CPU1 (rproc_boot)
__device_release_driver()
  device_links_busy() -> false
  [CPU2 runs rproc_tee_register()
   and rproc_add(rproc)]
                                  rproc_tee_parse_fw()
                                    rproc_tee_get_loaded_rsc_table()
                                    memremap() -> NULL
  rproc_tee_remove()
    rproc_tee_ctx.dev =3D NULL
  device_links_purge()
  put_device(&tee_dev->dev)
    optee_release_device()
      kfree(optee_device)
                                    dev_err(rproc_tee_ctx.dev, ...)
                                      <-- use-after-free

rproc_tee_parse_fw() reads rproc_tee_ctx.dev without ctx_lock or a device
reference, so dev_err() can dereference the freed struct device. Passing
&rproc->dev to dev_err() instead avoids the unlocked global read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rproc_tee_=
v23-b4-v24-0-d447103b16aa@foss.st.com?part=3D6
