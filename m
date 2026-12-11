Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998610;
	b=kbccG7D/M91rBC78PkXcqtrb9Jn1IYhJVSak1TPQflNzmpJ4qrIXZpyY/KOlyAShsy0X
	 ylbdyK8muaFoMWgR9AXAarjYiapUQ99uW/77+ahAOdqkpSYwX8szjJy2uZjD6k/I/cdkm
	 KcWqvKYYaN+Sa85pf+NjYu5U9GdSf6+A3wVSqSXeCjfikAGTsNj7E/lUbpxNkh/cEhxOE
	 BRVcxi0le9DXdRUcWmNGmniAylK5MXrfF4W60JxKtC491IkM9Z8QVMfdA3gtmaARmM/Ie
	 tGFPi59ihwjEdMnluiTDV4/pMr2bVWMKXBcTLPWa3DEaYzi2+fEXlxkcic8nauwCk0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HSSAn4JBJWh3oYcr9wyg6VZTes3/QsWuTpMT1JI0j0I=;
	b=RlH7LFPGZLc396ys/DbaoVsvhOOwDJ+e82S4Pcb2CWIS59sCOEj3ly+RC973wPUcBsw2
	 Pk/BCdOSmZz2rFR0eTNLxQWGXVRKYZRieiXkEF4bTk3GLmTIpA/L+bmbED8t48M/b/CJb
	 zZ0bVAaQRZ1E4iqlnnudbiMIBdVF4zRHXQtbejycSKnNizWmQgcUOITt6wQWYtet0GkJ2
	 3bpG7QHQhkP4zS9X1pHnGQK9x9+y8gvV+579kSR6NiRqkRMW/oh57e5P/nJlH80ZwJGz8
	 iqc/EwbGbuEs/3BTUDN4xixkyPxDJOrzwi/osUdOjMk+HwQ77ybsgKCoFn2SaeJ+JIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ylq+uIAp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131BA606A684
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ylq+uIAp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB95A1F00A10;
	Fri, 11 Dec 2026 14:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998609;
	bh=HSSAn4JBJWh3oYcr9wyg6VZTes3/QsWuTpMT1JI0j0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ylq+uIApjsse6rlNwXtZKQQF1ekIICcbzQA4FzXCGgou/0tDJi8uCCKXR8UWovQg7
	 uabQSNCDg2nT13Ojkp/5+PJ5sfxuIvNz4hYwWyJhZuNfb1FIr+OXN4dFLQvlS7WYup
	 gNIF2VCyYl9jDdNPEn7llm7dxMfH5GG+25sl5SzgiYm+DRlMOFbwTyJhUD6d2a6I/J
	 jZHbVzcArziyZuCzdJjZZTDNkoSTqD2PlbYUtaW5vgCN1JTdwv4ya48o1p/MmoArZ3
	 ZfbHwlg6rGIe03FZsu6Xojc4rGBSCI4n/8NFMYdGiWeIYP832VZYMtRBKvSEcfpsWH
	 F3zVphG+Tr5xQ==
Message-ID: <sashiko-outbox-263642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 4/6] remoteproc: Add TEE support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaud Pouliquen" <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-4-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-4-d447103b16aa@foss.st.com>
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
Date: Fri, 11 Dec 2026 14:16:49 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] remoteproc: tee: race with supplier unbind in
  rproc_tee_register()
- [Medium] remoteproc: tee: missing session_open checks in TEE ops and
  register
- [Medium] remoteproc: tee: unsafe table_sz update in
  rproc_tee_find_loaded_rsc_table()
- [Medium] remoteproc: tee: missing resource table bounds check in
  rproc_tee_parse_fw()
- [Medium] remoteproc: tee: unlocked rproc_tee_ctx.dev access in
  rproc_tee_parse_fw()
- [Medium] remoteproc: tee: interruptible ctx_lock in rproc_tee_stop()
  teardown path
- [Medium] remoteproc: tee: interruptible lock in
  rproc_tee_find_loaded_rsc_table()
- [Low] remoteproc: tee: duplicate TA_RPROC_CMD_RELEASE_FW on parse_fw()
  failure
- [Low] remoteproc: tee: missing linux/export.h include for
  EXPORT_SYMBOL_GPL()
--

commit 851ff88290903893d8fdbee3a3c393060b0c7cb3
Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

remoteproc: Add TEE support

This commit adds a remoteproc TEE client driver that communicates with an
OP-TEE trusted application to load, authenticate, start, stop, and release
remote processor firmware.

> diff --git a/drivers/remoteproc/remoteproc_tee.c b/drivers/remoteproc/rem=
oteproc_tee.c
> new file mode 100644
> index 0000000000000..a9e9cdb7f6579
> --- /dev/null
> +++ b/drivers/remoteproc/remoteproc_tee.c
> @@ -0,0 +1,773 @@

[ ... ]

> +#include <linux/firmware.h>
> +#include <linux/io.h>
> +#include <linux/module.h>

[Severity: Low]
This file uses EXPORT_SYMBOL_GPL() eight times without directly including
<linux/export.h>, which triggers a W=3D2 build warning from scripts/misc-ch=
eck.

[ ... ]

> +static int rproc_tee_get_loaded_rsc_table(struct rproc *rproc, phys_addr=
_t *rsc_pa,
> +					  size_t *table_sz)
> +{
> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
> +	struct rproc_tee *trproc;
> +	struct tee_ioctl_invoke_arg arg;
> +	u64 pa, size;
> +	int ret;
> +
> +	ret =3D mutex_lock_interruptible(&ctx_lock);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can a pending signal here cause rproc_start() to boot the remote processor
without copying the resource table?

rproc_tee_find_loaded_rsc_table() turns any error from
rproc_tee_get_loaded_rsc_table() into a NULL return.  If a signal interrupts
mutex_lock_interruptible() under ctx_lock contention, rproc_start() treats
NULL as an absent resource table, skips copying rproc->cached_table into
device memory, and proceeds to rproc_tee_start(), which can succeed via the
uncontended mutex fastpath.  Using mutex_lock(&ctx_lock) here would avoid
swallowing -EINTR.

[ ... ]

> +	rsc_va =3D memremap(rsc_table, table_sz, MEMREMAP_WC);
> +	if (!rsc_va) {
> +		dev_err(rproc_tee_ctx.dev, "Unable to map memory region: %pa+%zx\n",
> +			&rsc_table, table_sz);
> +		ret =3D -ENOMEM;
> +		goto release_fw;
> +	}

[Severity: Medium]
Is rproc_tee_ctx.dev safe to dereference here without ctx_lock?

ctx_lock is not held across memremap(), so rproc_tee_remove() can
concurrently clear rproc_tee_ctx.dev and let the tee_client_device be freed,
causing a data race or use-after-free in dev_err().  Logging with &rproc->d=
ev
instead avoids touching rproc_tee_ctx.dev outside ctx_lock.

[ ... ]

> +	rproc->cached_table =3D kmemdup(rsc_va, table_sz, GFP_KERNEL);
> +	memunmap(rsc_va);
> +
> +	if (!rproc->cached_table) {
> +		ret =3D -ENOMEM;
> +		goto release_fw;
> +	}
> +
> +	rproc->table_ptr =3D rproc->cached_table;
> +	rproc->table_sz =3D table_sz;

[Severity: Medium]
Does rproc_tee_parse_fw() need to validate the resource table header and
offset array before publishing rproc->cached_table?

Unlike find_table() in remoteproc_elf_loader.c, this does not check that
table_sz covers sizeof(struct resource_table) and struct_size(table, offset,
table->num), nor check table->ver and table->reserved.  If the TA reports a
truncated or malformed table, rsc_table_for_each_entry() in
rproc_handle_resources() will read past the end of rproc->cached_table.

Also, rproc_tee_get_loaded_rsc_table() checks pa > PHYS_ADDR_MAX and
rproc_u64_fit_in_size_t(size) separately without rejecting pa + size
wraparound past PHYS_ADDR_MAX before passing the range to memremap().

[ ... ]

> +release_fw:
> +	rproc_tee_release_fw(rproc);
> +	return ret;
> +}

[Severity: Low]
Will this invoke TA_RPROC_CMD_RELEASE_FW twice when rproc_tee_parse_fw()
fails after rproc_tee_load_fw() succeeds?

rproc_fw_boot() propagates the parse_fw error to rproc_boot(), which already
calls rproc_release_fw(rproc) on any rproc_fw_boot() failure.  Dropping the
release_fw path here (or tracking whether firmware is loaded) would avoid
sending a redundant release command to the TA.

[ ... ]

> +struct resource_table *rproc_tee_find_loaded_rsc_table(struct rproc *rpr=
oc,
> +						       const struct firmware *fw)
> +{
> +	phys_addr_t rsc_table;
> +	size_t table_sz;
> +	int ret;
> +
> +	ret =3D rproc_tee_get_loaded_rsc_table(rproc, &rsc_table, &table_sz);
> +	if (ret)
> +		return NULL;
> +
> +	rproc->table_sz =3D table_sz;
> +	if (!table_sz)
> +		return NULL;
> +
> +	/*
> +	 * At this step the memory area that contains the resource table should
> +	 * have been registered by the remote proc platform driver and allocated
> +	 * by rproc_alloc_registered_carveouts().
> +	 */
> +	return rproc_pa_to_va(rproc, rsc_table, table_sz, NULL);
> +}

[Severity: Medium]
Can overwriting rproc->table_sz here cause a NULL pointer dereference or
out-of-bounds read in rproc_start()?

During crash recovery, rproc_boot_recovery() reloads firmware from storage
and calls rproc_start() without re-running rproc_parse_fw() to reallocate
rproc->cached_table.  If the reloaded firmware has a larger resource table,
or adds one when the original firmware had none (rproc->cached_table is
NULL), rproc_start() copies rproc->table_sz bytes from rproc->cached_table
into the returned table:

drivers/remoteproc/remoteproc_core.c:rproc_start() {
	...
	loaded_table =3D rproc_find_loaded_rsc_table(rproc, fw);
	if (loaded_table) {
		memcpy(loaded_table, rproc->cached_table, rproc->table_sz);
		rproc->table_ptr =3D loaded_table;
	}
	...
}

rproc->table_sz is also overwritten before rproc_pa_to_va() is checked.

[ ... ]

> +int rproc_tee_stop(struct rproc *rproc)
> +{
> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
> +	struct rproc_tee *trproc;
> +	struct tee_ioctl_invoke_arg arg;
> +	int ret;
> +
> +	ret =3D mutex_lock_interruptible(&ctx_lock);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should rproc_tee_stop() use uninterruptible mutex_lock(&ctx_lock) like the
other teardown paths?

If a signal is pending while ctx_lock is contended during rproc_del() or
rproc_start() rollback, rproc_tee_stop() returns -EINTR without sending
TA_RPROC_CMD_STOP.  rproc_start() ignores the stop failure and frees
carveouts and disables the IOMMU while the remote processor is still runnin=
g,
and __rproc_shutdown() skips resource cleanup before rproc_del() deletes the
device and rproc_tee_unregister() closes the TEE session.

[ ... ]

> +	/* Create device link between the rproc device and the TEE device */
> +	link =3D device_link_add(dev, rproc_tee_ctx.dev,
> +			       DL_FLAG_AUTOREMOVE_CONSUMER);
> +	if (!link) {
> +		ret =3D -ENOMEM;
> +		goto close_tee;
> +	}

[Severity: Medium]
What happens if the TEE supplier starts unbinding before rproc_tee_remove()
acquires ctx_lock?

When no consumers are linked yet, device_links_busy() marks the supplier
DL_DEV_UNBINDING and proceeds to rproc_tee_remove().  In that window,
device_link_add() still returns a non-NULL link in DL_STATE_SUPPLIER_UNBIND:

CPU0 (supplier unbind)            CPU1 (consumer probe)
__device_release_driver()
  device_links_busy()
    status =3D DL_DEV_UNBINDING
                                  rproc_tee_register()
                                    mutex_lock(&ctx_lock)
                                    device_link_add(...)
                                      status =3D DL_STATE_SUPPLIER_UNBIND
                                    list_add(&trproc->node, ...)
                                    mutex_unlock(&ctx_lock)
  rproc_tee_remove()
    mutex_lock(&ctx_lock)
    tee_client_close_session(...)
    rproc_tee_ctx.dev =3D NULL
    mutex_unlock(&ctx_lock)
  device_links_driver_cleanup()
    WARN_ON(AUTOREMOVE_CONSUMER)  <-- splat
                                  device_links_driver_bound()
                                    WARN_ON(...)  <-- splat

This triggers two driver-core WARN_ON() splats and leaves the consumer bound
to an unbound supplier with a closed TEE session.  Checking
READ_ONCE(link->status) =3D=3D DL_STATE_SUPPLIER_UNBIND and rejecting the l=
ink
with -EPROBE_DEFER avoids this race.

[ ... ]

> +static void rproc_tee_remove(struct tee_client_device *tee_dev)
> +{
> +	struct rproc_tee *trproc;
> +
> +	mutex_lock(&ctx_lock);
> +	/*
> +	 * Remote processors still registered keep their entry, freed by
> +	 * rproc_tee_unregister(), but their session must be closed before
> +	 * the TEE context.
> +	 */
> +	list_for_each_entry(trproc, &rproc_tee_ctx.rproc_list, node) {
> +		if (!trproc->session_open)
> +			continue;
> +		tee_client_close_session(rproc_tee_ctx.tee_ctx, trproc->session_id);
> +		trproc->session_open =3D false;
> +	}
> +	rproc_tee_ctx.dev =3D NULL;
> +	tee_client_close_context(rproc_tee_ctx.tee_ctx);
> +	rproc_tee_ctx.tee_ctx =3D NULL;
> +	mutex_unlock(&ctx_lock);
> +}

[Severity: Medium]
Can a surviving rproc_tee entry invoke TEE commands on a closed or reused
session ID if the TEE backend is later re-probed?

rproc_tee_remove() closes open sessions and clears trproc->session_open
while leaving registered entries on rproc_tee_ctx.rproc_list.  However,
neither rproc_to_trproc() nor the five TEE ops (rproc_tee_release_fw(),
rproc_tee_load_fw(), rproc_tee_get_loaded_rsc_table(), rproc_tee_start(),
and rproc_tee_stop()) check trproc->session_open.  Once rproc_tee_probe()
opens a new tee_ctx, calls on a surviving remoteproc pass the stale
session_id to tee_client_invoke_func(), which either fails or collides with
another remoteproc's newly allocated session ID in optee_invoke_func().

In addition, rproc_tee_register() drops ctx_lock across rproc_add() and
returns 0 without re-checking trproc->session_open if the backend was
removed in the meantime, and rproc_tee_probe() overwrites rproc_tee_ctx.dev
and rproc_tee_ctx.tee_ctx without checking whether a backend is already
registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rproc_tee_=
v23-b4-v24-0-d447103b16aa@foss.st.com?part=3D4
