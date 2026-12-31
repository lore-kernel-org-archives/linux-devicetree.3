Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693691;
	b=1bmBo1CGqgLCxksvcFSJUwpmgofmd9GTBRM+QKZJmWhEaDHrpXNJK3Idr2lseYWr+J4l
	 OY0V+DpR/1K3n3xRlfXvAqQN6oUyU0NgwRhMcDmHW7GIoxRCZd2gi2MvXutdUI+CpgYmc
	 9r52P54JbMTulnUJelQwsAwixTJZhtVQvtIDKToiTp4zbMmTIYB/UEw2yDq5fjvciDf/u
	 zvDbivwLDt1Nf+RRioE/ZdyB5pLaf7NTER0FhOZKWJ/+xsVC5qa2R7mrou1lB1Em/sdFd
	 Bp5lsMbF6tbHjaD3Ovech+MTw+i/M0y8nrSUCkIIJwBObDqX1/ezEIcgcf4K+W39fYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/a6FD+becsnW67VUEo5x5B1k7YNd7KJI1YBxugyTJGg=;
	b=LqPDEpJ7GF9OHL3u4QqdYfD/eeM/cfICO0r3awuqi+cDRRRjdENKSOi9yDv+aGUfM2zP
	 NeJvsJ65Q7IAJ6/gMjtlKqdshS9RQs4XCRNPt7Fohxyh3s0TMQPGaG4hdMiy5ghRX5h0z
	 kj13AaMIzwBHIp0c5I0dpoYnVEmg/BgZ0N/2ASCH71bw2cw2uDAzZqNydwWgGzeVt4TL+
	 A7UVbxtUt5xHDzUN5+tfHZ3xrZ9LrMIxMVcMVbd37A9I4SzsM61BzdCQ3YuTcQ0aVRboh
	 FoO2fLWSt2pRUZTVPlkdL2Fw4SzRupuHBWMlZpks//aUmBWZ4So1tDprA4wg0mneESQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NO3AX1Dy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E035B606A684;
	Thu, 31 Dec 2026 05:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NO3AX1Dy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4771D1F000DA;
	Thu, 31 Dec 2026 05:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693690;
	bh=/a6FD+becsnW67VUEo5x5B1k7YNd7KJI1YBxugyTJGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NO3AX1DyFu3HjuRoWrGFLYhRC4r7E9ke4+uXNR4rreOxvQq4fw1lhIXQIPQSXBR8S
	 N0Nw7o29NkiAaQxCFq4o0qaHrquSRcLnT1wAYQViR7pYbAwhZrPSGMdz4QENcDN9Nt
	 RPIK8a5boDAcb+WXgdn5Nhf59oqnquCw2y5La7/k62wAf3Vkb8pN25dCJxRdtBkz8R
	 U0LALTEAO7wkFRCInai96S3tIlZb8+2Ofs3mGfDEAE/14ZEhm01wjwteaisH5bZ7Tp
	 s4OvhEZ5deQ0bbvtOXnx+rN3raIDzKZa6zDonxzTpKGHq5nZfoZw33PSkDivguCtNN
	 2F67+MDebnW9g==
Message-ID: <sashiko-outbox-293603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/10] drm/msm/adreno: Add support for Adreno a735 GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-nord-gpu-2-v1-5-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
 <20261231-nord-gpu-2-v1-5-e21650131973@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 05:08:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/adreno: a735 uses primary LLCC slices instead of
  little GPU slices
- [Medium] drm/msm: shared static msm_devfreq_profile mutated across
  multiple GPUs
--

commit df38b13ff63d923dc3b860041e0d5df9138075f1
Author: Shivam Rawat <shivrawa@qti.qualcomm.com>

drm/msm/adreno: Add support for Adreno a735 GPU

This commit adds the catalog entry, HWCG register list, GBIF CX setup,
and adreno_is_a735() helper for the secondary Adreno a735 GPU on Qualcomm
Nord.

> diff --git a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c b/drivers/gpu/drm/=
msm/adreno/a7xx_catalog.c
> index 9465ffa3dd12e..87cf60c40f527 100644
> --- a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c

[ ... ]

> @@ -486,6 +544,43 @@ static const struct adreno_info a7xx_gpus[] =3D {
>  			},
>  		},
>  		.preempt_record_size =3D 3572 * SZ_1K,
> +	}, {
> +		.chip_ids =3D ADRENO_CHIP_IDS(0x43030e01), /* "C314v1" */
> +		.family =3D ADRENO_7XX_GEN2,

[Severity: Medium]
Can the shared static msm_devfreq_profile in msm_gpu_devfreq.c cause the
two Nord GPUs to interfere with each other's devfreq state?

msm_devfreq_init() passes &msm_devfreq_profile to devm_devfreq_add_device(),
which stores the pointer directly in devfreq->profile.  With a753 and a735
both active, writing 0 to polling_interval via sysfs on one GPU zeroes the
shared polling_ms and cancels only that GPU's delayed work:

CPU0 (GPU0 sysfs)                  CPU1 (GPU1 devfreq_wq)
devfreq_update_interval(..., 0)
  profile->polling_ms =3D 0
  cancel_delayed_work(&gpu0->work)
                                   devfreq_monitor()
                                     queue_delayed_work(...,
                                       msecs_to_jiffies(0))  <-- spins

GPU1's monitor stays scheduled and re-queues itself with a 0-jiffy delay on
devfreq_wq.  Updating polling_interval or timer on one GPU also races with
the sibling without holding its devfreq->lock and can desynchronize
df->profile->timer from the sibling's work type.

Embedding a struct devfreq_dev_profile in struct msm_gpu_devfreq would give
each GPU its own copy.

[ ... ]

> +		.quirks =3D ADRENO_QUIRK_HAS_CACHED_COHERENT |
> +			  ADRENO_QUIRK_HAS_HW_APRIV |
> +			  ADRENO_QUIRK_PREEMPTION |
> +			  ADRENO_QUIRK_IFPC |
> +			  ADRENO_QUIRK_SECONDARY_GPU,

[Severity: Medium]
Does a735 end up activating the primary GPU's LLCC slices instead of the
Nord little GPU slices?

In drivers/soc/qcom/llcc-qcom.c, nord_data defines dedicated
LLCC_GPU_LITTLE (SCID 9) and LLCC_GPUHTW_LITTLE (SCID 14) slices without
activate_on_init, while a6xx_llc_slices_init() unconditionally requests
LLCC_GPU and LLCC_GPUHTW.

On resume, a7xx_llc_activate() then programs the primary SCID 12 into
REG_A6XX_GBIF_SCACHE_CNTL0/1, causing cache contention with a753 while
leaving SCID 9 unused, and leaves the secondary SMMU's hardware table walk
slice unactivated.

Because a6xx_gpu_init() calls a6xx_llc_slices_init() before
adreno_gpu_init() populates adreno_gpu->info, passing config->info into
a6xx_llc_slices_init() would let it select the little slices when
ADRENO_QUIRK_SECONDARY_GPU is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-nord-gpu-2=
-v1-0-e21650131973@oss.qualcomm.com?part=3D5
