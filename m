Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135736;
	b=VJi7vthRh590UKcirqgwVkQJxDs0JAKEpR9+yb0dHol63831qVt33WEYqZAYDvMoTCDp
	 bJVNVyihidP/Zt4SevLlzBMBQCt2ed47qI0RYYYKLcTXG8LNkUXQbFNzR5ee/t4NbyArS
	 nfyzbEjFqpkQpMs831kglYNasMWzG8lIxL4r2mzZRQUCQIQzhksmbhb1enioPOtlLBSlo
	 y0x/Nx/u6/L8eez1gv2aSqy43HE6h2AlN9exqNOi+IXXhc8vsQGENuOEFNCm8Y79i3KDM
	 LzWLZ4qHp4Z30HbYMVjiqJ6J9qO/7RfIq14WbQ2Uztr1J4WKoe1toms8QhFTk1KN/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4XKRsELpZgMNM4eo8HOOyWizoEfyZzpVoYEeJLA4IZI=;
	b=Asjx/y1q/fz8MGgvvsjF9CEVzptvF9GkmRl4q+IC3Q7TT908t9uylPxGQFh6W9PFFeEh
	 5+KbpINzY7bH9+NPkNZM3cH9dhl6JEJhWH6Qv+2abKxlUpT9JkR4KqjCM4kMKglI8cBD5
	 DSElt0OXJGt9v4f377QY37z/msxD4wyCdqeNvwwOg90dUUnsxk5IzLI4Df12kI4ezqHIW
	 qQUmb73Wc2JBeA5U9QHogQq0cieYw/ONlZK0N1+OuSD2Xoa/YKaoybRGnS2ijKGzPteVR
	 0KNqz2CmbM1b87Z8qFoREscivpKddCLz6vgG4iLQkQOI3fi0VPdvs1jNdGI+lO29fiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R134+p6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FD5606A322;
	Thu, 24 Dec 2026 18:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R134+p6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31FB1F000DA;
	Thu, 24 Dec 2026 18:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135735;
	bh=4XKRsELpZgMNM4eo8HOOyWizoEfyZzpVoYEeJLA4IZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R134+p6P8P8v1DeLZ+zdy2M8SbtHmupDpZ5TVTkDBMAKfq90qGKl40sc8v47sHqVP
	 cWjhJFuo75fRaFOnzet1AOBbtNBisc0qAcrLy5HjljyrGKyWRE6vkNcEbfoudauF1b
	 kNbIPOEDRFluxIxyQP3oEo27lxNxxLfWHmIqXLe9c6uINl/Wdr78MaBbWdNh+TQrOP
	 tu4w6WsAzPeC20mfwvg3eE/N+bN/sT6h9fC39KxPn6oFgAlnGbefAeH/lf7lhkpKV7
	 WRlxrrR6NUB/ooM0tcQy+/ZQyyioEIc1zyEZTqmFrmGC2jMl02iODskQYDX6tcl0j6
	 7/Tjl82y35+Qg==
Message-ID: <sashiko-outbox-287585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: sdm630: Add the MMSS SMMU's
 interconnect path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-4-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
 <20261224-sdm630-mmss-smmu-path-v1-4-59eb5f9fc6d7@gmail.com>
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
Date: Thu, 24 Dec 2026 18:08:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/arm-smmu: inverted clock vs interconnect order in
  probe/suspend/shutdown
- [Low] arm64: dts: qcom: sdm630: missing Fixes trailer for mmss_smmu
  regression
--

commit eb72c0aa03c1145f49b61a3f3a68366fd379b3c0
Author: Fabricio Akio <fabricioakio@gmail.com>

> arm64: dts: qcom: sdm630: Add the MMSS SMMU's interconnect path
>
> The MMSS SMMU sits behind the multimedia NoC and needs its bus clock:
> the vendor kernel lists MMSSNOC_AXI_CLK among that SMMU's clocks. With
> no vote on that NoC a Motorola Moto X4 hangs in system resume when the
> SMMU's clocks are enabled again.
>
> Add the path from the CPU to the SMMU's registers.
>
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>

[Severity: Low]
This fixes the regression from commit 283730be6bbb ("arm64: dts: qcom:
sdm630: Drop RPM bus clocks"), which removed RPM_SMD_MMSSNOC_AXI_CLK
from mmss_smmu without adding a replacement interconnect path.  Should
this include:

  Fixes: 283730be6bbb ("arm64: dts: qcom: sdm630: Drop RPM bus clocks")

> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/q=
com/sdm630.dtsi
> index 327a8049f7072..1f628bf5151be 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> @@ -2289,6 +2289,10 @@ mmss_smmu: iommu@cd00000 {
>  				 <&mmcc BIMC_SMMU_AXI_CLK>;
>  			clock-names =3D "iface-mm", "iface-smmu",
>  				      "bus-smmu";
> +
> +			interconnects =3D <&gnoc MASTER_APSS_PROC
> +					 &mnoc SLAVE_SMMU_CFG>;
> +
>  			#global-interrupts =3D <2>;
>  			#iommu-cells =3D <1>;

[Severity: Medium]
Can activating the interconnect callbacks here expose an inverted clock
versus interconnect order in drivers/iommu/arm/arm-smmu/arm-smmu.c?

While arm_smmu_runtime_resume() votes on MNOC before enabling smmu->clks,
arm_smmu_device_probe() enables the clocks before voting, and
arm_smmu_runtime_suspend() drops the vote before disabling the clocks:

drivers/iommu/arm/arm-smmu/arm-smmu.c:arm_smmu_device_probe() {
	...
	err =3D clk_bulk_prepare_enable(smmu->num_clks, smmu->clks);
	if (err)
		return err;

	if (smmu->impl && smmu->impl->runtime_resume) {
		err =3D smmu->impl->runtime_resume(smmu);
	...
}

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

arm_smmu_device_shutdown() (in the !pm_runtime_enabled() branch) and the
err_impl_suspend unwind in arm_smmu_device_probe() have the same inverted
suspend order.

If mmss_smmu is the last active MNOC voter during suspend or shutdown, or
probes without an active MNOC vote such as on module reload, enabling or
disabling the SMMU clocks through MMCC without the MNOC vote can hang the
SoC.

arm_smmu_device_probe() should call smmu->impl->runtime_resume() before
clk_bulk_prepare_enable(), and the suspend, shutdown, and probe-error
paths should disable clocks before calling smmu->impl->runtime_suspend().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-sdm630-mms=
s-smmu-path-v1-0-59eb5f9fc6d7@gmail.com?part=3D4
