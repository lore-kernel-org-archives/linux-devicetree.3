Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535238;
	b=x/BIVXNiTT9+ZBKQzd/Ui9oQKKQDQWmUJ4C+UX+vZciqEA4bxs/If1KM/CAQPiTAHTE2
	 Cik/kKRvfd5Vgk+SSi9uFadkb3kXfJBsOXTDeFIs7XGrNkA96qvyJaBOqLOrw3j9svjpM
	 Zt8G8bpmqRY+nEBgGXFb9yAOJEEWwECZ1+qXAgwksJCVIitQ+VrS6r3N3K1hZ5fJZg+dN
	 GnYuSkSPWpqImHg9o+7n3SMbZYRP8VtxLFLovB5HqdbCHmg/I5u7MMSdDGfRQUqXUyXtV
	 BruiEACMch0m9nETWTFBf7hfR2x7od8z6Yh92gHHTlVpUip0PFBX6vbVlh6BWioZE/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4lxv4f8ALv1h6I6ZFTy+4nuUjVdVREG3F9gXE4n1qKU=;
	b=tWcwKdpn++WCjJXXruDh9xD8N56DRon2E3tQwFI9IygmODlOkaLr7yqXfVhzqvKPWKQC
	 Rf25xOkciXA2Dih+iGSiW+CDqISFYVjMrQkX6uewm9w2QJS7H3f3dVpl9ri910AV1Ztl6
	 IVgptQRQMNJTI9skVg5AR9diZudhOTo+xcamUe3AgqopZ9nqjLmZbn22Fxo1rlYjtX4NS
	 7n3ljcCSPOcvBmgdK7w8NORbRxGxzpPe9WdlnEWudj/GAWhWNlM1cNcsGZh7VftkpGCZ6
	 LAiNh7KtIbXHa0Cc0bJ+0XPS31orpwCcmeGFRlTQEQ/1yUH3fCm5n+G0kWSPQpMMoow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/uT0hgC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC8B606A33B
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/uT0hgC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DDE1F000D9;
	Thu, 17 Dec 2026 19:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535238;
	bh=4lxv4f8ALv1h6I6ZFTy+4nuUjVdVREG3F9gXE4n1qKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M/uT0hgCLVl7Jqg8q7BqCW2Q6qygy/5tEEp+EzzYPAaxdEwec35PPX2aip3BHiWHV
	 zqdzQ3vh3hxIYJq/HG0lBX78UJPhvBWtWmKBS7UIdLTIDFbq9vg7Drh4cp94BuSfUQ
	 32V1EnBw91Osm0RkruXurQMLaJ7dwed0EjsqZAPdMxYuUFNhqcBHKxNDSZwuCyzeGD
	 Ce0wvgiRRIz2H+x1+5cdyDO5uBk468ktfGmdVJveW9iUN09R4RDhiLTdXq+TdpFhQu
	 kJEV0L7eJAuFcoQHS+TMbxi7giHThvRQoAG/Ip/WhRHR/Zy1NelfBdKSs4h8fECBAp
	 ZjwqTf0Jl6Ieg==
Message-ID: <sashiko-outbox-276039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/36] media: qcom: av1e: Send the HFI system init
 packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-14-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-14-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:20:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: av1e: lockless core->state fast path race in
  av1e_core_init()
- [Low] media: av1e: missing barrier on qheader_tx_req in
  av1e_hfi_queue_try_write()
- [Low] media: av1e: missing READ_ONCE on write_idx in
  av1e_hfi_queue_try_write()
--

commit f1c83e08437d306e43571f62b8492e170883ffed
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Send the HFI system init packets

This commit adds the HFI packet builder and command queue write path, and
queues the system init commands right after VPU boot.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index 44c29ab439103..27173bc6d133d 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c

[ ... ]

> @@ -77,9 +78,24 @@ static void av1e_core_vpu_deinit(struct av1e_core *cor=
e)
>   */
>  static int av1e_core_hwl_start(struct av1e_core *core, const struct firm=
ware *fw)
>  {
> +	int ret;
> +
>  	av1e_hfi_queues_init(core);
> =20
> -	return av1e_core_vpu_init(core, fw);
> +	ret =3D av1e_core_vpu_init(core, fw);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D av1e_hfi_send_sys_init(core);
> +	if (ret)
> +		goto err_vpu_deinit;
> +
> +	return 0;
> +
> +err_vpu_deinit:
> +	av1e_core_vpu_deinit(core);
> +
> +	return ret;
>  }

[Severity: Medium]
Can a concurrent av1e_open() observe AV1E_CORE_INIT via the lockless fast p=
ath
in av1e_core_init() before the fields initialized here are visible?

In av1e_core_init(), core->state =3D AV1E_CORE_INIT is a plain store with no
release barrier, while the fast path checks READ_ONCE(core->state) =3D=3D
AV1E_CORE_INIT with no acquire barrier.  On arm64, another CPU opening the
device concurrently can return 0 and read stale core->hfi or core->intf_ver
state (and core->caps later in the series):

CPU0                              CPU1
av1e_open() -> av1e_core_init()
  mutex_lock(&core->lock)
  av1e_hfi_queues_allocate()
  av1e_core_hwl_start()
    av1e_hfi_send_sys_init()
  core->state =3D AV1E_CORE_INIT
                                  av1e_open() -> av1e_core_init()
                                    READ_ONCE(core->state) =3D=3D AV1E_CORE=
_INIT
                                    return 0  <-- stale hfi / intf_ver

Because v4l2_open() drops videodev_lock before calling av1e_open(), the same
fast path can also bypass core->removed and return 0 while av1e_core_deinit=
()
is tearing down the VPU and HFI queues before clearing core->state.

Later commits "media: qcom: av1e: Recover from firmware exceptions" and
"media: qcom: av1e: Add runtime PM and system sleep" convert the core->state
writes to WRITE_ONCE()/cmpxchg() before teardown and check
READ_ONCE(core->removed), but the fast path still lacks
smp_store_release()/smp_load_acquire() and core->removed =3D true remains a
plain store.  Using smp_store_release()/smp_load_acquire() on core->state (=
or
checking core->removed and core->state under core->lock) would close the
ordering and data races.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c b/drivers/=
media/platform/qcom/av1e/av1e_hfi_queue.c
> index dc2c8a4216c0c..f05813f73c680 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
> @@ -23,10 +23,66 @@
>   */
> =20
>  #include <linux/dma-mapping.h>
> +#include <linux/slab.h>
> =20
>  #include "av1e_core.h"
>  #include "av1e_hfi_queue.h"
> =20
> +static int av1e_hfi_queue_try_write(struct av1e_iface_q_info *q, const u=
8 *pkt)
> +{
> +	struct av1e_hfi_queue_header *qhdr =3D q->qhdr;
> +	u32 pkt_size, read_idx, write_idx, empty_space, new_write_idx;
> +	u32 q_size =3D q->q_size;
> +	u8 *qstart =3D q->kva;
> +
> +	pkt_size =3D *(const u32 *)pkt;
> +	if (!pkt_size)
> +		return -EINVAL;
> +
> +	read_idx =3D READ_ONCE(qhdr->qheader_read_idx);
> +	write_idx =3D qhdr->qheader_write_idx;
> +
> +	if (read_idx >=3D q_size || write_idx >=3D q_size)
> +		return -EINVAL;

[Severity: Low]
Should qhdr->qheader_write_idx be loaded with READ_ONCE() here?

Because the shared queue header is writable by the firmware, a plain load
allows the compiler to refetch qhdr->qheader_write_idx after the bounds che=
ck.
If misbehaving firmware mutates it in between, the later memcpy(qstart +
write_idx, ...) could write past the queue or underflow pkt_size -
new_write_idx on wraparound.  Loading it with READ_ONCE() (or tracking a
host-private write index in struct av1e_iface_q_info) prevents a double-fet=
ch.

> +
> +	empty_space =3D (write_idx >=3D read_idx) ?
> +		      (q_size - (write_idx - read_idx)) : (read_idx - write_idx);
> +	if (empty_space <=3D pkt_size) {
> +		/* No room: ask the FW for an interrupt once it reads from the queue */
> +		WRITE_ONCE(qhdr->qheader_tx_req, 1);
> +		return -ENOSPC;
> +	}

[Severity: Low]
Is a memory barrier and a re-check of qheader_read_idx needed after setting
qheader_tx_req to 1?

hfi->alloc_kva is mapped with DMA_ATTR_WRITE_COMBINE, and on the -ENOSPC pa=
th
callers return without calling av1e_vpu_host_int_req(), so qheader_tx_req =
=3D 1
can remain in the CPU write-combining buffer instead of becoming visible to
the VPU.  The firmware can also drain the queue before the store is visible
and skip raising the TX interrupt:

CPU0                              VPU
READ_ONCE(qhdr->qheader_read_idx)
                                  drains CmdQ, advances qheader_read_idx
                                  reads qheader_tx_req =3D=3D 0  <-- skips =
IRQ
WRITE_ONCE(qhdr->qheader_tx_req, 1)
return -ENOSPC

Issuing mb() after WRITE_ONCE(qhdr->qheader_tx_req, 1) and re-reading
READ_ONCE(qhdr->qheader_read_idx) flushes the write and closes the lost
interrupt window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D13
