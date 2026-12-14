Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254797;
	b=3n0z/kguHT6umrz9mkEr2+BzZK9GzVBgHUQPgsI/zQcqweyHHQTP1+fCLhnLJAaYN939
	 0Azq0I0crUtqzOkB4fdUTNTUSnOf6aqDzcmJFItPMQoHTAYADMZwDPVDLdLurSX1mcLl1
	 1yjbqAE2D5FsWRkuoL9r683dXDVLQA0ItvEupd4HVseo1qTTfxzHMG7Y+LU0kHHL96hlR
	 tFLDo6pH8/f5Ea8ySZYwrSRrYxPnnIpNESVE01liMCPCihgopcI3XOH73/oPfCO1MN2jV
	 0MJDbT/H0ur8PVgLU0MRuV67FQDB8Q+9aHWbiIwXjrsY8Pt/dZzh+J04mpJNkR+gxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jMf9IGDCwf6xctRBdc2neWXp39ztUjU0c1aj+1XkJo0=;
	b=0MJdY1LYGnP+gBmC/cXEJFCW1nxpuPMK91A2jcVQZ2hvT4SEVJuLgnIdoSUz7iP+TiuN
	 rQD2jD8NIDU3zFng8FPJdtcy5iSoOwTrjKLQ44n6uBwcYlLa2ID7TXd3Vz0P5zs/YIX0W
	 ZAbn14HdUCzbLrhB+AEo5okdl49U5EfVa6BtZphg6LKb0u0NqQKfiAT2Ag/10V4gZ2b2c
	 UPp8+pr3Dw8kwKaV7EzQYnVynpXQnZr/4w0c16PW1FIhfKxBg8nlCLuDYM2Y1DGu1jw57
	 bXojle0JPimTFrVWdWKs+bNOQSsnGA7Fxo49Be+bCFLai/j+Lz7ZmZX5zrc5t5TqCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpxS0OZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CDC606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpxS0OZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D44BF1F00936;
	Mon, 14 Dec 2026 13:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254797;
	bh=jMf9IGDCwf6xctRBdc2neWXp39ztUjU0c1aj+1XkJo0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZpxS0OZOD7TG8AQ6DVtVmptcQyi9FJ70cOOenyrWX4ZRwNGFZp94Lx2IxUo92lleL
	 Az9ZgBDpZQEKtZ9CHPkcMvt/bo+9x43LGIV3zE4yoHbIRvspNnKBjTdlp02Qt8AOuA
	 LC73gL5NZovtNN6VtQN0r+BdyT2Y/q/FfTXsSK+yrbLYGBteevKctZ8kbdDC/eirSS
	 FPlBQ/nYGsTnhA3Nl4DxGd5iJpAHGOOnwXXGQwBvyI5WneAKc7zMqPOYBGjEN6M+Rd
	 8ZJ7dtsE9kXGDOR1TDiydBKRjw9aBe3pHJTuDYwnKJWLiga8nNfTi+H+newL551K3+
	 3d/fgpS39pW/w==
Message-ID: <sashiko-outbox-268592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] remoteproc: qcom: pas: Support secondary images
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anvesh Jain P" <anvesh.p@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-oob-support-glymur-v5-2-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
 <20261214-oob-support-glymur-v5-2-7099b03ecc9b@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 13:26:36 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] remoteproc: qcom: pas: firmware leak on recovery failure
  after qcom_pas_load()
- [Medium] remoteproc: qcom: pas: missing decrypt_shutdown polling in
  qcom_pas_start()
- [Medium] remoteproc: qcom: pas: premature IOMMU unmap and shutdown
  order mismatch
- [Low] remoteproc: qcom: pas: undisclosed move of DTB load to
  qcom_pas_start()
- [Low] remoteproc: qcom: pas: four-way duplicated image paths omit
  error logging
--

commit fc45ef96c4b2bee16dd09b13306f643874d1fb78
Author: Anvesh Jain P <anvesh.p@oss.qualcomm.com>

remoteproc: qcom: pas: Support secondary images

This commit adds support for loading, authenticating, mapping, and shutting
down a secondary firmware image and its DTB in the Qualcomm PAS remoteproc
driver.

> Add generic PAS support for loading, authenticating, and mapping a
> secondary image and its DTB, then shutting down and releasing both while
> keeping the existing primary-image lifecycle unchanged.

[Severity: Low]
Does this patch actually keep the existing primary-image lifecycle
unchanged?

Primary DTB loading and release_firmware() move from qcom_pas_load() into
qcom_pas_start(), and primary start unwind now shuts down dtb_pas_id.
Should these changes to existing DTB-enabled platforms be documented in
the commit message or split into a preparatory patch?

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index b5c922416cd12..36ce0f052c69f 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
> @@ -56,8 +56,12 @@ struct qcom_pas_data {
>  	int crash_reason_smem;
>  	const char *firmware_name;
>  	const char *dtb_firmware_name;
> +	const char *secondary_firmware_name;
> +	const char *secondary_dtb_firmware_name;
>  	int pas_id;
>  	int dtb_pas_id;
> +	int secondary_pas_id;
> +	int secondary_dtb_pas_id;

[Severity: Low]
Could the per-image fields and lifecycle steps be grouped into a small
descriptor struct and shared helpers instead of duplicating them four
ways across struct qcom_pas_data, struct qcom_pas, and each callback?

The duplication has already caused drift: qcom_pas_alloc_memory_region()
and qcom_pas_start() omit dev_err() for secondary images, qcom_pas_load()
drops the request_firmware() error log, and DT indices 2 and 3 are
hardcoded assuming dtb_pas_id is always present.

[ ... ]

> @@ -269,20 +311,29 @@ static int qcom_pas_load(struct rproc *rproc, const=
 struct firmware *fw)
>  	if (pas->lite_dtb_pas_id)
>  		qcom_pas_shutdown(pas->lite_dtb_pas_id);
> =20
> -	if (pas->dtb_pas_id) {
> -		ret =3D request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name, p=
as->dev);
> +	if (pas->secondary_dtb_pas_id) {
> +		ret =3D request_firmware(&pas->secondary_dtb_firmware,
> +				       pas->secondary_dtb_firmware_name, pas->dev);
>  		if (ret) {
> -			dev_err(pas->dev, "request_firmware failed for %s: %d\n",
> -				pas->dtb_firmware_name, ret);
> +			qcom_pas_release_firmware(pas);
>  			return ret;
>  		}
> +	}
> =20
> -		ret =3D qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
> -					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
> -		release_firmware(pas->dtb_firmware);
> -		pas->dtb_firmware =3D NULL;
> +	if (pas->secondary_pas_id) {
> +		ret =3D request_firmware(&pas->secondary_firmware,
> +				       pas->secondary_firmware_name, pas->dev);
> +		if (ret) {
> +			qcom_pas_release_firmware(pas);
> +			return ret;
> +		}
> +	}
> +
> +	if (pas->dtb_pas_id) {
> +		ret =3D request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name,
> +				       pas->dev);
>  		if (ret) {
> -			qcom_pas_metadata_release(pas->dtb_pas_ctx);
> +			qcom_pas_release_firmware(pas);
>  			return ret;
>  		}
>  	}

[Severity: Medium]
Can this leak pas->secondary_dtb_firmware, pas->secondary_firmware, and
pas->dtb_firmware when crash recovery fails before qcom_pas_start()
reaches its unwind path?

If rproc_prepare_subdevices() fails in rproc_start(), or qcom_q6v5_prepare()
returns early in qcom_pas_start(), qcom_pas_release_firmware() is skipped.
During crash recovery, rproc_boot_recovery() has already set RPROC_OFFLINE
and does not call rproc_unprepare_device() when rproc_start() fails.

Because rproc->state is already RPROC_OFFLINE, later shutdown or driver
removal skips qcom_pas_unprepare(), leaking the firmware objects, and a
subsequent load overwrites the non-NULL pointers.  Error returns in
qcom_pas_load() and qcom_q6v5_prepare() also leave pas->firmware dangling.

[ ... ]

> @@ -391,12 +494,32 @@ static int qcom_pas_start(struct rproc *rproc)
>  release_pas_metadata:
>  	qcom_pas_metadata_release(pas->pas_ctx);
>  	if (pas->dtb_pas_id)
> -		qcom_pas_metadata_release(pas->dtb_pas_ctx);
> -
> +		qcom_pas_shutdown(pas->dtb_pas_id);
>  unmap_dtb_carveout:
>  	if (pas->dtb_pas_id)
> -		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
> -disable_px_supply:
> +		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys,
> +					pas->dtb_mem_size);
> +release_dtb_metadata:
> +	if (pas->dtb_pas_id)
> +		qcom_pas_metadata_release(pas->dtb_pas_ctx);
> +	if (pas->secondary_pas_id)
> +		qcom_pas_shutdown(pas->secondary_pas_id);

[Severity: Medium]
Should this unwind path poll with qcom_pas_shutdown_poll_decrypt() when
pas->decrypt_shutdown is set, as qcom_pas_stop() does?

On platforms with decrypt_shutdown enabled, the initial qcom_pas_shutdown()
only starts decryption and returns -EINVAL until shutdown finishes.
Skipping the poll leaves the secondary carveout locked in TrustZone while
carveouts are unmapped and power domains are disabled.

The same applies to qcom_pas_shutdown(pas->pas_id) on start timeout in
qcom_pas_start().

[ ... ]

> @@ -435,15 +559,40 @@ static int qcom_pas_stop(struct rproc *rproc)
>  	struct qcom_pas *pas =3D rproc->priv;
>  	int handover;
>  	int dtb_ret;
> +	int secondary_ret =3D 0;
> +	int secondary_dtb_ret =3D 0;
>  	int ret;
> =20
>  	ret =3D qcom_q6v5_request_stop(&pas->q6v5, pas->sysmon);
>  	if (ret =3D=3D -ETIMEDOUT)
>  		dev_err(pas->dev, "timed out on wait\n");
> =20
> +	if (pas->secondary_pas_id) {
> +		secondary_ret =3D qcom_pas_shutdown(pas->secondary_pas_id);
> +		if (secondary_ret && pas->decrypt_shutdown)
> +			secondary_ret =3D qcom_pas_shutdown_poll_decrypt(pas->secondary_pas_i=
d);
> +		if (secondary_ret)
> +			dev_err(pas->dev, "failed to shutdown secondary: %d\n",
> +				secondary_ret);
> +
> +		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
> +					pas->secondary_mem_size);
> +	}
> +
> +	if (pas->secondary_dtb_pas_id) {
> +		secondary_dtb_ret =3D qcom_pas_shutdown(pas->secondary_dtb_pas_id);
> +		if (secondary_dtb_ret)
> +			dev_err(pas->dev,
> +				"failed to shutdown secondary dtb: %d\n",
> +				secondary_dtb_ret);
> +
> +		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
> +					pas->secondary_dtb_mem_size);
> +	}
> +
>  	ret =3D qcom_pas_shutdown(pas->pas_id);

[Severity: Medium]
Can unmapping secondary_mem_phys and secondary_dtb_mem_phys here trigger
SMMU faults before qcom_pas_shutdown(pas->pas_id) resets the primary
processor?

When rproc->has_iommu is enabled and qcom_q6v5_request_stop() times out or
is skipped on crash, the primary processor can still access the shared
rproc->domain.  Unmapping the secondary carveouts should wait until after
qcom_pas_shutdown(pas->pas_id), as is done for the primary DTB below.

Also, qcom_pas_stop() shuts down secondary and secondary_dtb before
primary and dtb, whereas qcom_pas_start() timeout unwind shuts them down
in the opposite order from the same post-authentication state.  Should
both paths use a consistent shutdown order?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-oob-suppor=
t-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com?part=3D2
