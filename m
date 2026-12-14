Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246216;
	b=z5vQ4NzwYT9Hcasf3Vfw26Ys9mh0DRSjrCi8AwyIDfqm9aMmBJyzyx1Ftpl2eFEsQbdR
	 D2GlF808AJfT3Ex7G1V+WHr01cCxhvEwWpANhbBErcsN/a2l5StXPuOZpByK4tNlzKg7Q
	 3htrGycqX1L0wklH6MYjGFNZ9Ap09JNPOnNN2TvRkVcLZF7gCMdG9leoIig0yg48bw8uI
	 BR6XxMWZh5Sr4rS3AaXjt9+/iFAPPC750QbCY0hgQiPbfh/fBk5i1W/XQ/9Td4oCqsiCn
	 Abw4tnvZRkL/t3DPk4xlZ+JM3J5FBhBt8B1JF18qK+sjOR/U9wCbw4S8YVj/xGsvusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mtSMbFJHnT6eUn6/j15Hxy5ZEzRmYrUwfmCnA2TS4L4=;
	b=pQbEtLxSLVTktiXMCyo1aineKvapIvtnR8if28NkcawwXtD56u9sV9vKc3Vekr1cgOD4
	 6qXy//7ruwwjKrpY1q9whaxbh/NeuVNwkOUtrpecveE1SgpFB12Vd12qB8JR1fjjEOIHe
	 DcNK9ESjQRGdc2QuVQV5IFbxovDyq8GwSxwiRx5eLrORS7eEm9UuyHgAUxgVNUwZ+3GYf
	 ljpvssiZZYZWBuPrBoNcEl6O+qmY3dOfipZtvRJTaFMegwyCxWNl0ovXu7UB0Zg5aSeK1
	 fE2a/1sO1RQ30ki0zlAD9J8NveDnNrsDRggLgDu3RAkIttkfEqqDyYe3POTTtxcYgCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrp4Od4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ADA606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrp4Od4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0C8A1F01563;
	Mon, 14 Dec 2026 11:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246216;
	bh=mtSMbFJHnT6eUn6/j15Hxy5ZEzRmYrUwfmCnA2TS4L4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mrp4Od4I3XMyzq4XCqv6yoLJpE9qoufvi9mjiMcJpCAfcWXzO1RJcUvQdigE9kE7N
	 cKdQ+/cWm9Z4Rs2mTQSfnGK2GQiaYXWKncRlijTjpsAqvT0mlNNFHeo8pSYZAjEeBh
	 +/WzHatGLrtUaVEvULsdIuI3jxtzTXpAipLQa+yahfkJig19kGCDuX/5w6EWfC0Luf
	 2VDvEUjSLUsfkBri4x1t9zFB5fioOJijgUN2PLkz2K1eLexT0tAIt+a3A/ZuejMfZY
	 Mf3YuKwaxaWwpooTIzXRt8Lj6X+8+miVlqMkVKBA64srtpUMn1GPH03Yj3z/XLM0iF
	 IbecJG1JAAMpQ==
Message-ID: <sashiko-outbox-268373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 2/8] coresight: tmc: add create/clean functions for
 etr_buf_list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-2-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
 <20261214-enable-byte-cntr-for-ctcu-v25-2-3b2a3b132149@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 11:03:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] coresight: tmc_create_etr_buf_list() allows unsupported
  ETR_MODE_CATU buffers
- [Low] coresight: unmarked data race on drvdata->etr_mode in
  tmc_create_etr_buf_list()
--

commit 9cc8bf89f346305ccc7c4b4a6aa55152697e24ac
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: tmc: add create/clean functions for etr_buf_list

This commit adds tmc_create_etr_buf_list() and tmc_clean_etr_buf_list() to
manage multiple ETR buffers for byte-cntr tracing, while blocking generic
sysfs reads and buffer replacement while the list is active.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index 361a433e6f0c5..03eead4176d25 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c

[ ... ]

> @@ -1918,6 +1920,196 @@ const struct coresight_ops tmc_etr_cs_ops =3D {

[ ... ]

> +static int tmc_etr_check_live_buf(struct tmc_drvdata *drvdata)
> +{
> +	/*
> +	 * The sysfs_buf is in use by a sysfs read session, or the list is owned
> +	 * by another session.
> +	 */
> +	if (drvdata->reading || !list_empty(&drvdata->etr_buf_list))
> +		return -EBUSY;
> +
> +	/*
> +	 * The sink enable path reuses or frees the sysfs_buf of a sink which
> +	 * isn't enabled, so only wrap it while the sink is enabled in sysfs mo=
de.
> +	 * The mode of the buffer may have been changed since the sink was enab=
led.
> +	 */
> +	if (coresight_get_mode(drvdata->csdev) !=3D CS_MODE_SYSFS ||
> +	    !drvdata->sysfs_buf || drvdata->sysfs_buf->mode =3D=3D ETR_MODE_RES=
RV)
> +		return -EINVAL;
> +
> +	return 0;
> +}

[Severity: Medium]
Should tmc_etr_check_live_buf() and the allocation loop in
tmc_create_etr_buf_list() also reject ETR_MODE_CATU buffers?

catu_alloc_etr_buf() assigns every ETR_MODE_CATU buffer the fixed
CATU_DEFAULT_INADDR and a distinct per-buffer translation table (sladdr),
while catu_enable_hw() programs CATU_MODE and CATU_SLADDR only once when
the helper is enabled.  As a result, CATU buffers cannot be switched
through etr_buf_list.

Under ETR_MODE_AUTO on a CATU-equipped ETR, tmc_alloc_etr_buf() can select
ETR_MODE_CATU for the live buffer or for newly allocated nodes.  Accepting
those buffers here prevents the byte-cntr open path from falling back to
generic sysfs read, wastes DMA allocations, and causes subsequent reads to
fail when buffer switching rejects ETR_MODE_CATU.

[ ... ]

> +int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes)
> +{
> +	struct etr_buf_node *nodes;
> +	struct etr_buf *sysfs_buf;
> +	LIST_HEAD(new_list);
> +	unsigned long flags;
> +	size_t size;
> +	int i, ret;
> +
> +	/* We don't need a list if there is only one node */
> +	if (num_nodes < 2)
> +		return -EINVAL;
> +
> +	/*
> +	 * All the etr_buf of the reserved mode are mapped to the same reserved
> +	 * region, so they can't be used as separate buffers of the list.
> +	 */
> +	if (drvdata->etr_mode =3D=3D ETR_MODE_RESRV)
> +		return -EINVAL;

[Severity: Low]
Is this unlocked read of drvdata->etr_mode an unmarked data race?

buf_mode_preferred_store() updates drvdata->etr_mode without holding a lock
(and buf_mode_set_resrv() writes it under drvdata->spinlock) without
WRITE_ONCE().  Reading drvdata->etr_mode here without READ_ONCE() can
trigger a KCSAN warning if buf_mode_preferred is written concurrently in
sysfs, even though each allocated buffer's mode is re-checked afterwards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-enable-byt=
e-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com?part=3D2
