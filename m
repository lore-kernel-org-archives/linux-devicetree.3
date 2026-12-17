Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537524;
	b=XToGC1hcKuS/6MKhBBeZqkT1CX9uYoqsYyEerhWbQ4RTwC9nxglgIdGh+Y0SBZ5dQOXM
	 15gUiDfNi4+4voimJEzHPHPGiQwdY/NAIQDrAmp81YbTVuh+CYdLqMjWcmf/bNiYzwXSc
	 hQEJhIp1z/PG/hR1Uoxyk19wPyA4cVRPjUrZ5DeFLG4f/muhstHrDj8QXj5pv0HM+XJ24
	 bJqxiEK0EHiM1gqR9buI4kOFLspNGY+DIXkE7bF6oMot3OFx8z9ibYkLGIIULEbw2a2W/
	 oQHabRAv1PcNQbfdktguiH9ZfS/zBcsAacbuY7Pv3IW2fnEZhV8iLb5/v6Tl4exdG6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eLTqfg9N09jvTWLFtmF97cL1Vn6bnS86AIprlLm9SzA=;
	b=M7seWWxlQNFXT1Cw0q+vH3SQSKZ838H6c8Anv5ZfqEYjqESEONKVOAl5GzHe/Ii6Tt/K
	 NOU2ERY8xOswJuAjA1i0KI1QB0E/4YYDYMvIM3Mhw3taa2bAoxHM6m6fC6WVSWw2Hkghe
	 Fx7yQvUIRBMSwo7SOGPR4vtKRUWwIQWqPT+tHoeARU9NxnXlRHOj6R0g1Nr7sd8pXVDVV
	 v3IgGaaeMOXf4EBDLw7z1Wcg97fhpVsovjKHIezfikA5S37+P0UlA5gJuqe6xXYGtKP2/
	 TKkt372tQOrawNeCIZz6ckIZ/ICs88F83Xa3SgK+GcW6pFtb004CEYqpLKvwjokruuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmCPkUgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDDF606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmCPkUgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29441F000DA;
	Thu, 17 Dec 2026 19:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537524;
	bh=eLTqfg9N09jvTWLFtmF97cL1Vn6bnS86AIprlLm9SzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UmCPkUgZ3H9m4OYSNSaCEjlpz/z7/ouawKoKs0eAxQEjaT0EAY3/L9aKHm1cEBlpX
	 asqnRc8kxHnIeIBAKTuGJBpbQ2HoShVVObZV6dmjF+JjfuoBncMStcR5QDHuqBwg9B
	 k1UBX4H/06ETpq0ECyOTIhW9LGtAVNIfgIVNmG027GNY3yiBZigLJ0+wuYjjfisry0
	 t+YV8ACV+spxCXXqrPuoTsuwIHyPtAsBL54/Mj/VMz57aqTwPbRlEhZ9RldTGqLr4R
	 8A5OW/jFaVP+SFvS9ypkr5iTUK51RChTvsDt+dDDZbCMChF31dPUa4nugm0XcWlxJn
	 mpyD5fl9iXM1A==
Message-ID: <sashiko-outbox-276101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:58:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/arm-smmu: missing iova_offset check in
  arm_smmu_attach_dev()
- [Low] iommu/arm-smmu: stale iova_offset on
  arm_smmu_init_domain_context() error
--

commit b55899ee773e6c6aef4f700375848e88dc829ca2
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/arm-smmu-qcom: Offset the SLPI IOVAs on SDM845 and SM8150

This commit adds a per-domain iova_offset to arm_smmu_domain for SDM845
and SM8150 SLPI streams and applies it when computing aperture_end,
mapping/unmapping pages, and translating IOVAs.

> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/a=
rm/arm-smmu/arm-smmu-qcom.c
> index 583bd58fc7b5c..9b279ed7d3815 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c

[ ... ]

> @@ -463,6 +478,7 @@ static int qcom_smmu_init_context(struct arm_smmu_dom=
ain *smmu_domain,
>  	int cbndx =3D smmu_domain->cfg.cbndx;
> =20
>  	smmu_domain->cfg.flush_walk_prefer_tlbiasid =3D true;
> +	smmu_domain->iova_offset =3D qcom_smmu_iova_offset(qsmmu, dev);

[Severity: Medium]
Can a second device with a different required iova_offset attach to an
already-initialized domain?

Once smmu_domain->smmu is set, arm_smmu_init_domain_context() returns
early without calling init_context(), and arm_smmu_attach_dev() only
checks smmu_domain->smmu !=3D smmu before installing S2CRs.

Callers such as vfio_iommu_type1_attach_group() merge groups on the same
SMMU into a shared domain whenever attach succeeds.  The second device
then uses page tables shifted by the first device's offset, causing DMA
faults or misdirected DMA accesses.

[ ... ]

> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/ar=
m-smmu/arm-smmu.c
> index d233781dfa227..0a6f03ad45ad2 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
> @@ -835,7 +835,8 @@ static int arm_smmu_init_domain_context(struct arm_sm=
mu_domain *smmu_domain,
>  		domain->geometry.aperture_start =3D ~0UL << ias;
>  		domain->geometry.aperture_end =3D ~0UL;
>  	} else {
> -		domain->geometry.aperture_end =3D (1UL << ias) - 1;
> +		domain->geometry.aperture_end =3D (1UL << ias) - 1 -
> +						smmu_domain->iova_offset;
>  	}

[Severity: Low]
Should out_clear_smmu in arm_smmu_init_domain_context() also reset
smmu_domain->iova_offset to 0?

If alloc_io_pgtable_ops() fails after qcom_smmu_init_context() sets a
non-zero iova_offset, out_clear_smmu clears smmu_domain->smmu so the
domain can be reused, but leaves the stale offset behind.

If an unattached domain from iommufd_hwpt_alloc() is then attached to a
device using qcom_adreno_smmu_init_context(), which never writes
iova_offset, the stale value shrinks aperture_end and shifts all
mappings and iova_to_phys() lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sdm845-slp=
i-v2-0-f1c3ef227739@oss.qualcomm.com?part=3D1
