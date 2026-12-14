Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254936;
	b=uLOZAIfpwrVOYDKPVCk/QKMjZyjer1gmq5pMdwSwsK1zmNQ39UE5O67No1SlaNVYifqG
	 T5FxAfqzDYyC1MG/2gTRvlythFOAS9OOGVUJX5hgtzc3hCBUNTkgjgR3sF/I5+RaGvET5
	 hZAOQ7kiF3etPt/ukIwSKsBvre+n7q/hXPNGgKxDKVtpTWPwUDT8L3URpNUCjUa1NqL3L
	 KelBMQaDxbcK59JUBtaDWtocRvcJsL6lbvHlqYfv7miGIJy+fq153sERBB5lBkvQtRkhL
	 k+fh+g8pz1OkDYrI/2FNzRwjgk91oNRDf3ZqZN/BIPuQI4UI14izUPCoxNOhqQNyt5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FYpg7WFkIzU4ga92F0LKZ9EFRpyJ73VcqvQIDByCvqY=;
	b=Mj0DDNctOcWXgU0SytiTobe1s0sbdnIOEnfTAbrCEs/Hl73Kw5uvDeixks5doqa9kPQf
	 fQdX7npjL+B7c+gUF1FKMUBj8VBK8+WQpK6KPp1wS8bt3ELmMCoW97orYQQCadoHh3oi6
	 s1QNBRZEtfmrNBVFO3DGfcMzyHvqkc1X6XOvvvt6PgwJnIdGNnMYPJHzLQZC4YXDXsPkZ
	 EbLEg+PRUeBya6JULwuFi1MGnmG8mgkDUbySeYuXX1Um8iROKTLK09HlAI2eJzkBq7a3T
	 yu6rRIOmdCoVLprC9b4Om3ACu/xz1H1HNNGKKhQ1rfvRJSY6W+6jd6M4au8CEAbzw2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiC9g1t0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA63E606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiC9g1t0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E66A1F00936;
	Mon, 14 Dec 2026 13:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254936;
	bh=FYpg7WFkIzU4ga92F0LKZ9EFRpyJ73VcqvQIDByCvqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TiC9g1t0VOtNnd+5PslU0DRYnmJZX1CikcGdduKvtUFygIQj89JZGsU3/wZNaN8qs
	 BaEIEI2AxT9gdRtL3lUYJSUKippH+Kuanmk+Z/WALCoersSHnCtgel1b1ZseEhc1da
	 vp6CzwmM89MZbFJ8Ea3stpNw3oQiDy6vSsnoaqwQuTm53ssYj0L0+60qjmHor1VO3u
	 BpN2dammQ/LzQx7z0ZUW/w8sAdZSqn0bUIXIZHEdusVgrGvBG6gtmNUi5D/pSQyvq5
	 YOlFiD/9SH2nR/52TnSlJ5C2oZCsToAo11T2JehnKp3sQDYKdS6AytlrcxPZUv6aQn
	 E2HMWUgvXb0eg==
Message-ID: <sashiko-outbox-268595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] remoteproc: qcom: pas: Add coredump support for
 secondary processors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anvesh Jain P" <anvesh.p@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-oob-support-glymur-v5-3-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
 <20261214-oob-support-glymur-v5-3-7099b03ecc9b@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 13:28:55 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] remoteproc: qcom: pas: qcom_pas_da_to_va() misroutes
  secondary dump segments
- [Medium] remoteproc: qcom: pas: failed recovery leaks firmware from
  qcom_pas_load()
- [Medium] remoteproc: qcom: pas: use-after-unmap race in
  qcom_pas_da_to_va()
- [Medium] remoteproc: qcom: pas: OOB read parsing unvalidated secondary
  firmware
- [Medium] remoteproc: qcom: unlocked rproc_coredump_cleanup() in
  qcom_pas_remove()
- [Low] remoteproc: qcom: pas: qcom_pas_has_secondary() requires
  secondary_dtb_pas_id
- [Low] remoteproc: qcom: pas: qcom_pas_coredump() maps carveouts when
  dump disabled
- [Low] remoteproc: qcom: pas: qcom_pas_minidump() omits
  secondary_mem_region mapping
--

commit c283b36237d99be535d97529174a5c7b9b8f520c
Author: Anvesh Jain P <anvesh.p@oss.qualcomm.com>

remoteproc: qcom: pas: Add coredump support for secondary processors

This commit adds coredump support for PAS remoteproc instances that have a
secondary processor by registering dump segments for the secondary firmware,
extending qcom_pas_da_to_va() to translate secondary addresses, and mapping
the secondary carveout during coredump collection.

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index 36ce0f052c69f..3600c33151bd4 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c

[ ... ]

> @@ -185,6 +186,11 @@ static void qcom_pas_segment_dump(struct rproc *rpro=
c,
>  	memcpy_fromio(dest, pas->mem_region + total_offset, size);
>  }
> =20
> +static bool qcom_pas_has_secondary(const struct qcom_pas *pas)
> +{
> +	return pas->secondary_pas_id && pas->secondary_dtb_pas_id;
> +}

[Severity: Low]
Why does qcom_pas_has_secondary() require pas->secondary_dtb_pas_id?

qcom_pas_parse_firmware() and qcom_pas_da_to_va() gate secondary firmware
and dump segments on pas->secondary_pas_id alone, and qcom_pas_coredump()
never uses pas->secondary_dtb_pas_ctx.  On a PAS instance with
secondary_pas_id set and secondary_dtb_pas_id unset, qcom_pas_coredump()
skips mapping pas->secondary_pas_ctx, leaving pas->secondary_mem_region
NULL so every secondary segment dump fails and fills with 0xff.

>  static void qcom_pas_minidump(struct rproc *rproc)
>  {
>  	struct qcom_pas *pas =3D rproc->priv;

[Severity: Low]
Should qcom_pas_minidump() and qcom_pas_segment_dump() also handle
pas->secondary_mem_region?

qcom_pas_minidump_ops shares qcom_pas_parse_firmware(), which registers
secondary dump segments whenever pas->secondary_pas_id is set.  If
qcom_minidump() falls back to rproc_coredump() when SMEM minidump is
disabled or uninitialized, pas->secondary_mem_region is NULL and every
secondary segment fails and fills with 0xff; when minidump is active,
qcom_pas_segment_dump() only bounds-checks and reads pas->mem_region.

[ ... ]

> @@ -321,11 +327,13 @@ static int qcom_pas_load(struct rproc *rproc, const=
 struct firmware *fw)
>  	}
> =20
>  	if (pas->secondary_pas_id) {
> -		ret =3D request_firmware(&pas->secondary_firmware,
> -				       pas->secondary_firmware_name, pas->dev);
> -		if (ret) {
> -			qcom_pas_release_firmware(pas);
> -			return ret;
> +		if (!pas->secondary_firmware) {
> +			ret =3D request_firmware(&pas->secondary_firmware,
> +					       pas->secondary_firmware_name, pas->dev);
> +			if (ret) {
> +				qcom_pas_release_firmware(pas);
> +				return ret;
> +			}
>  		}
>  	}

[Severity: Medium]
Can a failed crash recovery leak pas->secondary_firmware,
pas->dtb_firmware, and pas->secondary_dtb_firmware, and leave
pas->firmware dangling?

During rproc_boot_recovery(), rproc_stop() sets rproc->state to
RPROC_OFFLINE, then rproc_start() calls qcom_pas_load(), which stores
pas->firmware and requests the auxiliary firmware images.  If
rproc_prepare_subdevices() fails (for example in pdm_notify_prepare()) or
qcom_pas_start() returns early on qcom_q6v5_prepare() failure,
rproc_boot_recovery() calls release_firmware() on the primary firmware
without calling rproc_unprepare_device().

Because rproc->state is already RPROC_OFFLINE, later shutdowns including
rproc_del() in qcom_pas_remove() skip qcom_pas_unprepare(), and
qcom_pas_remove() does not call qcom_pas_release_firmware().  Releasing
auxiliary firmware and clearing pas->firmware on qcom_pas_start() error
paths and in qcom_pas_remove() would close the leak.

[ ... ]

> @@ -629,16 +637,40 @@ static int qcom_pas_stop(struct rproc *rproc)
>  static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, =
bool *is_iomem)
>  {
>  	struct qcom_pas *pas =3D rproc->priv;
> -	int offset;
> +	void __iomem *region =3D pas->mem_region;
> +	u64 offset;
> =20
>  	offset =3D da - pas->mem_reloc;
> -	if (offset < 0 || offset + len > pas->mem_size)
> +	if (da < pas->mem_reloc || offset > pas->mem_size ||
> +	    len > pas->mem_size - offset) {
> +		offset =3D da - pas->mem_phys;
> +		if (da < pas->mem_phys || offset > pas->mem_size ||
> +		    len > pas->mem_size - offset) {
> +			if (!pas->secondary_pas_id)
> +				return NULL;
> +
> +			offset =3D da - pas->secondary_mem_reloc;
> +			if (da < pas->secondary_mem_reloc ||
> +			    offset > pas->secondary_mem_size ||
> +			    len > pas->secondary_mem_size - offset) {
> +				offset =3D da - pas->secondary_mem_phys;
> +				if (da < pas->secondary_mem_phys ||
> +				    offset > pas->secondary_mem_size ||
> +				    len > pas->secondary_mem_size - offset)
> +					return NULL;
> +			}
> +
> +			region =3D pas->secondary_mem_region;
> +		}
> +	}
> +
> +	if (!region)
>  		return NULL;
> =20
>  	if (is_iomem)
>  		*is_iomem =3D true;
> =20
> -	return (__force void *)pas->mem_region + offset;
> +	return (__force void *)region + offset;
>  }

[Severity: Medium]
Can qcom_pas_da_to_va() silently dump primary carveout memory instead of
secondary carveout memory when segment addresses overlap?

qcom_pas_parse_firmware() registers both primary and secondary PT_LOAD
segments into rproc->dump_segments using raw phdr->p_paddr without
per-segment carveout attribution.  For relocatable firmware images,
qcom_mdt_load_no_init() sets mem_reloc to the lowest ELF p_paddr, so
independent primary and secondary images can have overlapping p_paddr
ranges.  Because qcom_pas_da_to_va() always checks pas->mem_reloc and
pas->mem_phys first, secondary segments in an overlapping range match
pas->mem_region and silently corrupt the coredump.

Checking pas->mem_phys also adds a second primary window that can shadow
secondary addresses on relocatable images while being redundant for
non-relocatable images where mem_reloc equals mem_phys.  Putting raw
p_paddr values from two relocatable ELF images into one core file also
yields overlapping PT_LOAD headers.  Registering segments with
rproc_coredump_add_custom_segment() and explicit carveout attribution
would avoid ambiguous da_to_va matching.

[ ... ]

> @@ -653,7 +685,24 @@ static int qcom_pas_parse_firmware(struct rproc *rpr=
oc, const struct firmware *f
>  	ret =3D qcom_register_dump_segments(rproc, fw);
>  	if (ret) {
>  		dev_err(pas->dev, "Error in registering dump segments\n");
> -		return ret;
> +		goto cleanup_dump_segments;
> +	}
> +
> +	if (pas->secondary_pas_id) {
> +		ret =3D request_firmware(&pas->secondary_firmware,
> +				       pas->secondary_firmware_name, pas->dev);
> +		if (ret) {
> +			dev_err(pas->dev, "failed to request secondary firmware: %d\n",
> +				ret);
> +			goto cleanup_dump_segments;
> +		}
> +
> +		ret =3D qcom_register_dump_segments(rproc, pas->secondary_firmware);
> +		if (ret) {
> +			dev_err(pas->dev,
> +				"failed to register secondary dump segments: %d\n", ret);
> +			goto cleanup_dump_segments;
> +		}
>  	}

[Severity: Medium]
Can qcom_register_dump_segments() read out of bounds on a truncated or
corrupted pas->secondary_firmware image?

qcom_pas_parse_firmware() passes pas->secondary_firmware straight to
qcom_register_dump_segments() before mdt_header_valid() or TrustZone
authentication runs in qcom_pas_start(), and qcom_pas_ops leaves
.sanity_check unset.  qcom_register_dump_segments() casts fw->data to
struct elf32_hdr * and iterates ehdr->e_phnum entries at (ehdr + 1)
without checking fw->size, ELF magic/class, or program header bounds, so
a malformed secondary firmware image can read up to ~2 MiB past fw->data
and cause a kernel oops or register garbage dump segments.

[ ... ]

> @@ -766,11 +821,23 @@ static void qcom_pas_coredump(struct rproc *rproc)
>  {
>  	struct qcom_pas *pas =3D rproc->priv;
> =20
> +	if (list_empty(&rproc->dump_segments))
> +		return;

[Severity: Low]
Should this early return also check rproc->dump_conf =3D=3D
RPROC_COREDUMP_DISABLED, like qcom_pas_minidump() does?

Under the default RPROC_COREDUMP_DISABLED setting, rproc->dump_segments
is still populated, so qcom_pas_coredump() maps both primary and
secondary carveouts with ioremap_wc(), calls rproc_coredump() which
returns immediately without reading them, and then unmaps both.

>  	pas->mem_region =3D qcom_pas_ctx_map(pas->pas_ctx);
>  	if (!pas->mem_region)
>  		return;
> =20
> +	if (qcom_pas_has_secondary(pas) && !pas->secondary_mem_region)
> +		pas->secondary_mem_region =3D qcom_pas_ctx_map(pas->secondary_pas_ctx);
> +
>  	rproc_coredump(rproc);
> +
> +	if (pas->secondary_mem_region) {
> +		iounmap(pas->secondary_mem_region);
> +		pas->secondary_mem_region =3D NULL;
> +	}
> +
>  	iounmap(pas->mem_region);
>  	pas->mem_region =3D NULL;
>  }

[Severity: Medium]
Can unmapping pas->secondary_mem_region and pas->mem_region here race
with rproc_trace_read() calling qcom_pas_da_to_va()?

When rproc->has_iommu is set and the resource table contains an RSC_TRACE
entry, debugfs trace files remain active across crash recovery.
rproc_trace_read() calls rproc_da_to_va() without rproc->lock and
dereferences the returned virtual address in strnlen() and
simple_read_from_buffer():

CPU0 (recovery)                   CPU1 (debugfs)
qcom_pas_coredump()
  pas->secondary_mem_region =3D
    qcom_pas_ctx_map(...)
  rproc_coredump()
                                  rproc_trace_read()
                                    va =3D rproc_da_to_va(...)
                                      -> qcom_pas_da_to_va()
  iounmap(pas->secondary_mem_region)
  pas->secondary_mem_region =3D NULL
                                    strnlen(va, trace->len)
                                      <-- use-after-unmap

Because neither mapping is synchronized with rproc_da_to_va() readers,
CPU1 can fault on the unmapped ioremap_wc address.  The window is widest
in RPROC_COREDUMP_INLINE mode while rproc_coredump() waits for userspace.

[ ... ]

> @@ -1294,6 +1361,7 @@ static void qcom_pas_remove(struct platform_device =
*pdev)
>  		of_platform_device_destroy(&pas->bam_dmux->dev, NULL);
> =20
>  	rproc_del(pas->rproc);
> +	rproc_coredump_cleanup(pas->rproc);
> =20
>  	if (pas->tmd_inst)
>  		qmi_tmd_exit(pas->tmd_inst);

[Severity: Medium]
Can this unlocked rproc_coredump_cleanup() race with an open
/dev/remoteprocX descriptor mutating rproc->dump_segments?

rproc_del() ignores errors from __rproc_shutdown(rproc, true), and
rproc_char_device_remove() -> cdev_del() does not wait for already-open
cdev file descriptors.  If qcom_pas_stop() fails during rproc_del()
(leaving rproc->state running and rproc->dump_segments populated), or if
a signal interrupts mutex_lock_interruptible(&rproc->lock) in
__rproc_shutdown(), an already-open descriptor can still run
rproc_shutdown() -> rproc_resource_cleanup() -> rproc_coredump_cleanup()
under rproc->lock:

CPU0 (unbind/remove)              CPU1 (open cdev fd)
qcom_pas_remove()
  rproc_del()
    __rproc_shutdown()
      rproc_stop() fails
    cdev_del()
                                  rproc_cdev_write("stop")
                                    rproc_shutdown()
                                      mutex_lock(&rproc->lock)
                                      rproc_coredump_cleanup()
  rproc_coredump_cleanup()          <-- concurrent list_del/kfree

Concurrent unlocked traversal, list_del(), and kfree() on
rproc->dump_segments can corrupt the list or cause a use-after-free or
double free.  Holding pas->rproc->lock around rproc_coredump_cleanup()
would serialize it with the other rproc->dump_segments users.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-oob-suppor=
t-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com?part=3D3
