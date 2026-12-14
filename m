Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254804;
	b=5Jmf1zPdea8aC+yJXvxTK6D5DFpPFaH828N+BUB716Vtq+i9IoeqrOKGhYKDgLpY59u+
	 Wx7C7aatuCmKwQOAoOUuerpgqYNFOi7o2zr0U+Plwq5ZR5dKhTlCLxiQQFP/YzQp7dvfM
	 JISH2Pd4bf5sODqsWMTBvlUTotoUKKRoBhKjmU8b3kcZgkrHjN2o7CbytcBPzwRfcxAeH
	 ahXa56SM7QFqCDKLiPSOMJYJA+0ZBgAulgcYLXqz59YUcC42QHUJvL3rvcimgsFLhaESR
	 k21xwqlIBuLOnwIPKw9ZfDxPQsMqvgq8GU/+QzXHxqMe+4sh/SqiT+c+6ENeH6rdolw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s4xid0GfYhlEn5RqX71N3Z3I0bLJAXSUqnKAvPXcO4Y=;
	b=mbD242VucY7EygjZ4DWIwvnb6Lz6JL6BLBfkGffDkiHc8eTMMWGLuywwIngRJQCuJgLj
	 3Vv8/NnF699ldxUUjMxmGPBWl88zklx4bvLSmH/kBNpMSgTbyFeUDCMYHjCkZd9gZ2v86
	 23Rmg2CbMB0AyDmCl2O16uVjdWwW58898oDnWMEvXfOooVbweIJ2cEyZUFe0aoO4YIzk8
	 sdvmNHfKoDWEW5oZO3/GGWpWlNHGi+Uxo7nBoI2IkbBtkMwD03pg449B7NX5G63oWeqpR
	 Aw2qMGXSBX1QIsK3FlTbGpu9Lcz3NdZQRZUuiTN6XmnXqO8rl+y7iWcgbjVlhwMdZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXDEPt9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D155606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXDEPt9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D3BA1F00936;
	Mon, 14 Dec 2026 13:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254804;
	bh=s4xid0GfYhlEn5RqX71N3Z3I0bLJAXSUqnKAvPXcO4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NXDEPt9grANQDuXKhK2HgvJFaG4bcCXHBRdKNW3kR/H9wHL2RPLOdIF79sMDWTxhX
	 yZmjaf+qNVoQ/KKKZ/afwV+aEPIEZHabDUYMNBCcYoOsoN02VgIJjFwvKnnaBKAzOb
	 defImG0ULwDOqeeWk2IR5MuLc+hpnCIKkRB4CsvQjV2iC1kSvCd80x7nV0wWhqKpX/
	 QgMeYDrHX60mqudVg/JVhG4tXKbPsoGDlgy+hGPnZ5n8pePjwNFYLa1iatFQqulxGT
	 Z3eK/Sgko2dIK7EnJ2NFV6Gt2ZZT4yhonUjzwiHGWNo/g2bopcr07kHN9n1bETy7rQ
	 4wrIOZjv0UY2w==
Message-ID: <sashiko-outbox-268593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] remoteproc: qcom: pas: Add Glymur OOBMSS PAS
 parameters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anvesh Jain P" <anvesh.p@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-oob-support-glymur-v5-4-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
 <20261214-oob-support-glymur-v5-4-7099b03ecc9b@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 13:26:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] remoteproc: qcom: pas: early_boot leaves Glymur OOBMSS
  dump_segments empty
- [Medium] remoteproc: qcom: pas: auxiliary firmware leak on recovery
  start failure
- [Medium] remoteproc: qcom: pas: missing decrypt shutdown poll on
  qcom_pas_start() unwind
- [Low] remoteproc: qcom: pas: overlapping relocatable ELF addresses
  misrouted in qcom_pas_da_to_va()
--

commit a004aef43f49131a1892e13a0de16270bbd1c914
Author: Anvesh Jain P <anvesh.p@oss.qualcomm.com>

remoteproc: qcom: pas: Add Glymur OOBMSS PAS parameters

This commit adds the qcom_pas_data descriptor and OF match entry for the
Glymur OOBMSS remoteproc, configuring its primary and secondary firmware,
DTB images, PAS IDs, and boot/shutdown flags.

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index 3600c33151bd4..2198965feb8c8 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
> @@ -2211,6 +2211,30 @@ static const struct qcom_pas_data kaanapali_soccp_=
resource =3D {
>  	.early_boot =3D true,
>  };
> =20
> +static const struct qcom_pas_data glymur_oobmss_resource =3D {
> +	.crash_reason_smem =3D 669,
> +	.firmware_name =3D "oobmss_tee.mbn",
> +	.dtb_firmware_name =3D "oobmss_qc_dtb.mbn",
> +	.secondary_firmware_name =3D "oobmss_ns.mbn",

[Severity: Low]
Can overlapping relocatable ELF addresses between oobmss_tee.mbn and
oobmss_ns.mbn corrupt the secondary coredump?

qcom_pas_parse_firmware() adds both images' segments to the single
rproc->dump_segments list with no carveout tag.  For relocatable ELFs,
qcom_mdt_load_no_init() sets mem_reloc and secondary_mem_reloc to each
image's lowest linked p_paddr.

Because qcom_pas_da_to_va() checks pas->mem_reloc and pas->mem_phys
first, any secondary segment whose p_paddr falls in the primary range is
read from pas->mem_region instead of pas->secondary_mem_region.

> +	.secondary_dtb_firmware_name =3D "oobmss_oem_dtb.mbn",
> +	.pas_id =3D 0x42,
> +	.dtb_pas_id =3D 0x43,
> +	.secondary_pas_id =3D 0x44,
> +	.secondary_dtb_pas_id =3D 0x45,

[Severity: Medium]
Does enabling dtb_pas_id, secondary_pas_id, and secondary_dtb_pas_id leak
those auxiliary firmware buffers on a crash-recovery start failure?

qcom_pas_load() retains pas->dtb_firmware, pas->secondary_firmware, and
pas->secondary_dtb_firmware until qcom_pas_start() or
qcom_pas_unprepare() releases them.

During rproc_boot_recovery(), if rproc_prepare_subdevices() fails or
qcom_q6v5_prepare() returns early in qcom_pas_start(),
qcom_pas_release_firmware() is never called.

Because rproc_boot_recovery() does not call rproc_unprepare_device() on
error, qcom_pas_unprepare() never runs either.  All three auxiliary
firmware buffers leak, and pas->firmware is left dangling after
release_firmware(firmware_p).

[ ... ]

> +	.auto_boot =3D true,
> +	.early_boot =3D true,

[Severity: Medium]
Will setting early_boot =3D true leave rproc->dump_segments permanently
empty and bypass coredumps on Glymur OOBMSS?

With early_boot =3D true and minidump_id =3D 0, qcom_pas_probe() marks the
rproc RPROC_DETACHED, so initial boot takes rproc_attach() instead of
rproc_fw_boot() and never calls qcom_pas_parse_firmware().

On crash, qcom_pas_coredump() returns early because dump_segments is
empty, and rproc_boot_recovery() calls rproc_start() without
rproc_parse_fw().  Primary and secondary coredumps are therefore skipped
on every crash unless userspace manually stops and restarts the rproc.

> +	.needs_tzmem =3D true,
> +	.decrypt_shutdown =3D true,
> +};

[Severity: Medium]
Should the qcom_pas_start() unwind path poll
qcom_pas_shutdown_poll_decrypt() now that decrypt_shutdown is enabled
alongside secondary_pas_id?

Unlike qcom_pas_stop(), the secondary rollback path in qcom_pas_start()
calls qcom_pas_shutdown(pas->secondary_pas_id) once without checking its
return value or calling qcom_pas_shutdown_poll_decrypt().  The -ETIMEDOUT
path in qcom_pas_start() has the same omission for pas->pas_id.

Unmapping the carveout and disabling clocks and proxy power domains while
TrustZone decryption is still in progress risks subsequent start failures
or access faults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-oob-suppor=
t-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com?part=3D4
