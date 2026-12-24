Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135710;
	b=b7B41DyPrPhdG6eijKcmWf/qCF2AuSj9bUmXwtGV/zWbmfhPL9xiGkGlagLFIFD7iUOp
	 Lqjz9U2ig1SOuEEnTxdbQxuREoRuMARED5iMkrFQvx7SLl6eJFEWDl1FEiieArag93WNp
	 n4UYFOabSOANALk/8P0J/n4VE2hvi+Ji96iOitURmuNOSL4F2eQFYKzTmH+QvzXJkjE+F
	 FXxR8HWWiZZjOw9hYuMOaIbe1fKQ3828FtQ6TS5qeLciC0GngEZxjyS3+pMxsqoRO911F
	 GCwFDyWCzYE5pwmCLPrWzBqV9Y1Xp4x7XAc8UHNyFoa3BvL6BJ2DsoSSfvz24NASMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DU5pXMuZkkallhnT1HE3qxlTQczjdDwMAauB5k11O2k=;
	b=hAJmWdqSwzUSd8ov4b2W3XzycqT3L7DPETfice8jphCl9l4Cep2y+n6L0zPtrmNb1F6Y
	 SkimGS+HZIH8xqcMp+1f73gtR/4oZhNmjS9ZcQBGDfSitCOy7z8LOfTsBJhsadBcWWf7k
	 z4HipBvvILvj4i/UAcPMuLTKalHJghSW6gFFtS89H34RlQaLn22R3ZNTcsI7FVQvntETs
	 Fs34alx7J4Q5tZM7CLNY46crPXh8wZXyig+lE5wi//KgWws+aMhnMQGvqLKGY9uetfeUE
	 IPoP60rqFAuSYlcCR/a6LBvpsgL/LDpz+xzmsky81sgCp5p/k9AOxfzIz200lGIqxXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIaockxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF70606A32A;
	Thu, 24 Dec 2026 18:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIaockxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F1D1F000DA;
	Thu, 24 Dec 2026 18:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135710;
	bh=DU5pXMuZkkallhnT1HE3qxlTQczjdDwMAauB5k11O2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YIaockxrkxydgf2+rMlHL3MlJe5Mv4etXC5ncawoQLjoziwBSMDfy0oAXLdBzvc0X
	 XxF/R3ApKNs+tBrkdPpwk2sF8l8i6y+IDkWAcXn80hTOb9gFHwg5bnC7d2LMuYYkPi
	 eF6YcBfqdsCxqx07Q432TOGCeEYRyLe7nC9+pbPUKMv2I7iCVH3bxwAqF8pCaxQ9fK
	 KyndWKI6mPOmGY28Dnqwm6zhMlzj90FPSMK/fyX39alS86qFZwJGOnzZfHaQXxQlog
	 8CWiIB9z7ha4pSBuXZsjNbNkf661QJTEt1SjXX1Ypdycn04m+pzVGYJwun9OYR+aMN
	 K3ldGul43pyzg==
Message-ID: <sashiko-outbox-287584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] iommu/arm-smmu-qcom: Vote for the interconnect path
 of SMMU-v2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-3-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
 <20261224-sdm630-mmss-smmu-path-v1-3-59eb5f9fc6d7@gmail.com>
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
Date: Thu, 24 Dec 2026 18:08:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iommu/arm-smmu: probe enables clocks before
  impl->runtime_resume() icc vote
- [Medium] iommu/arm-smmu: suspend and shutdown drop icc vote before
  disabling clocks
--

commit eb7e79e1a4054ee007f80a5445ff4710ce628feb
Author: Fabricio Akio <fabricioakio@gmail.com>

iommu/arm-smmu-qcom: Vote for the interconnect path of SMMU-v2

This commit wires qcom_smmu_v2_impl to qcom_smmu_icc_runtime_resume() and
qcom_smmu_icc_runtime_suspend(), and sets qcom_smmu_icc_init() on
qcom_smmu_v2_data.

> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/a=
rm/arm-smmu/arm-smmu-qcom.c
> index 106dfd4032c8e..63bdaec4235a2 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> @@ -687,6 +687,8 @@ static const struct arm_smmu_impl qcom_smmu_v2_impl =
=3D {
>  	.def_domain_type =3D qcom_smmu_def_domain_type,
>  	.write_s2cr =3D qcom_smmu_write_s2cr,
>  	.tlb_sync =3D qcom_smmu_tlb_sync,
> +	.runtime_resume =3D qcom_smmu_icc_runtime_resume,

[Severity: High]
Can arm_smmu_device_probe() hang the SoC by enabling the SMMU clocks before
qcom_smmu_icc_runtime_resume() places the interconnect vote?

Unlike arm_smmu_runtime_resume(), arm_smmu_device_probe() enables clocks
first:

drivers/iommu/arm/arm-smmu/arm-smmu.c:arm_smmu_device_probe() {
	...
	err =3D clk_bulk_prepare_enable(smmu->num_clks, smmu->clks);
	if (err)
		return err;

	if (smmu->impl && smmu->impl->runtime_resume) {
		err =3D smmu->impl->runtime_resume(smmu);
	...
}

When probe runs after icc_sync_state() has dropped boot votes (such as
loading arm-smmu as a module or rebinding the device) and no other MNOC
client holds a vote, enabling the SDM630 MMSS SMMU clocks without an active
sdm660_mnoc vote can hang the system.

Calling smmu->impl->runtime_resume() before clk_bulk_prepare_enable() and
unwinding on clock enable failure would match arm_smmu_runtime_resume().

> +	.runtime_suspend =3D qcom_smmu_icc_runtime_suspend,

[Severity: Medium]
Does arm_smmu_runtime_suspend() drop the interconnect vote too early, before
disabling the SMMU clocks?

All three teardown paths in arm-smmu.c (arm_smmu_runtime_suspend(),
arm_smmu_device_shutdown() when runtime PM is disabled, and err_impl_suspend
in arm_smmu_device_probe()) call smmu->impl->runtime_suspend() first:

drivers/iommu/arm/arm-smmu/arm-smmu.c:arm_smmu_runtime_suspend() {
	...
	if (smmu->impl && smmu->impl->runtime_suspend) {
		ret =3D smmu->impl->runtime_suspend(smmu);
		if (ret)
			return ret;
	}

	clk_bulk_disable(smmu->num_clks, smmu->clks);
	...
}

On SDM630, both SMMU configuration and MMCC configuration sit behind
sdm660_mnoc, and mmcc holds no interconnect vote of its own.  On system
suspend, if the MMSS SMMU is the last active voter, dropping the vote before
clk_bulk_disable() lets RPM gate the bus clock during MMCC register writes.

Disabling the clocks before calling smmu->impl->runtime_suspend() in those
paths avoids an unclocked bus access or hang and mirrors resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-sdm630-mms=
s-smmu-path-v1-0-59eb5f9fc6d7@gmail.com?part=3D3
