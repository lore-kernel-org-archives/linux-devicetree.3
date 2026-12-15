Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332434;
	b=gHLmejv92jw2zVoeoOEy0Qb7EDLSY8Fb4C+DeAFFkkhtqq2UWX28G3rM9kZteOjTQFwG
	 sb3o8hrDxQpSOJ3dozY5xDpBb4Ujuy4VpRp35UdN91I54dlfYq6nlSrPvKgiM88itzeh2
	 Ijrc2LjY1YYGDghGclaw+rEKFSY36ZJi65CgO3mb6yYPgcwD+aUMTbbGu+cC6ZKcxKVYq
	 Ds+w4LalOHykiODKP5JZXI5j+U2WqXaIfgRqvnJxa8Tazhth4XVF4yxKOmEHWtWJpsa/c
	 XidTWNRUBbLf/yb/NdBAyMiF0yZwvnGxr9V1l3kagGViFVYH4vEZMWFIas/11bxdxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GISD+ofBGHGUmQXijaTsH6WBdFqtAvWNWY9bTKh0R7w=;
	b=w8LV0dPyJlmavy7Svck2omgtw+1XkBX5LhE78yKc4lTF0R1k5w/BvkpaX/1QaWu8Tjyw
	 ZFSEh1puStXECvoMHS4z4HHURvxznckMOEpuIO+xYMFau89DVAY2T3Q220dDC4DPVGQCD
	 KLv1RO0yGMgvUf9YiF4QNnSBZ3e6uQULvkhl9acMF25Fx57Qchoa34dijPpybjCqN1coN
	 054QIzh8c3LhJXKJb5+AGGKsqM/anUZYH9HkKVbIj0bCuDzjIU8hsD0+fFf3QKvZ+t3iP
	 rSx9IHTJzUbwYSMzpWMiKKYbIDqf4mrDF42uEFp65V5LjW0YZ9SrxnzaeFxBJ576hXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B9Hmv7H/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72464606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9Hmv7H/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CB21F00936;
	Tue, 15 Dec 2026 11:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332434;
	bh=GISD+ofBGHGUmQXijaTsH6WBdFqtAvWNWY9bTKh0R7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B9Hmv7H/lgTzggTlOBW/fAMgZPs2GJcr0ZRazzk4WaoL1FjFuyVQi5syOtW00NvaC
	 B8OoF0XaPyGWFtWN8mtPHwSLnKd6/Ehbl4nlHVCJt8Ym5etUx1NZPGeflkf5nFH14N
	 Mm1uL3jDlOTHgqKxw89jiu1/4iu0M9zSCkWR+v3oMSTgoeOypy4I+G865dp3DBJrZo
	 r7YX6/9z6f3ge1PVKmiGG8rMvpTpzO3zufzpXty/vrcKDCOhuiK8ihrSBj5pEAXBRY
	 tTRdIjGW6sHAOLGznJwQrIm0Wzj/4f2qzYYyHa9f2byO5shUb1cWTGaR0rRYdqntM/
	 JljsWVkfPKBdg==
Message-ID: <sashiko-outbox-270443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/15] arm64: dts: rockchip: rk356x: Use the RK3568
 IOMMU compatible for the NPU MMU
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-12-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-12-midgy971@gmail.com>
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
Date: Tue, 15 Dec 2026 11:00:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] accel/rocket: use-after-free of unreferenced
  core->attached_domain
- [High] arm64: dts: rockchip: missing Signed-off-by after
  Co-developed-by
--

commit 18932e9ac7203a4bdfbf5548fbd3f2725b6ca2bf
Author: Midgy BALON <midgy971@gmail.com>

> arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU=
 MMU
>
> The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
> use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
> the v1 ops and their 32-bit DMA mask, so on a board with more than
> 4 GiB a page above 4 GiB is mapped at the wrong address.
>
> Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
> Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: High]
Co-developed-by: denotes authorship and must be immediately followed by a
matching Signed-off-by: from the co-author, per
Documentation/process/submitting-patches.rst.  Here Jiaxing Hu's
Co-developed-by: is followed by Midgy BALON's Signed-off-by:.

Either add Jiaxing Hu's Signed-off-by: immediately after Co-developed-by:,
or drop Co-developed-by: if Jiaxing Hu did not provide signed-off code.

> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/b=
oot/dts/rockchip/rk356x-base.dtsi
> index d10934c477c10..31e020ecfdc3a 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -600,7 +600,7 @@ rknn_core_0: npu@fde40000 {
>  	};
> =20
>  	rknn_mmu_0: iommu@fde4b000 {
> -		compatible =3D "rockchip,iommu";
> +		compatible =3D "rockchip,rk3568-iommu";
>  		reg =3D <0x0 0xfde4b000 0x0 0x40>;
>  		interrupts =3D <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
>  		clock-names =3D "aclk", "iface";

[Severity: Critical]
With rknn_mmu_0 wired to the rockchip-iommu driver, can
core->attached_domain cause a use-after-free of the IOMMU domain once a
DRM file descriptor is closed?

Earlier in this series, commit "accel: rocket: Keep the IOMMU domain
attached across jobs" changed rocket_job_run() to cache job->vm->domain
without taking a reference on job->vm:

drivers/accel/rocket/rocket_job.c:rocket_job_run() {
	...
	if (core->attached_domain !=3D job->vm->domain) {
		if (core->attached_domain)
			iommu_detach_group(NULL, core->iommu_group);

		ret =3D iommu_attach_group(job->vm->domain, core->iommu_group);
		if (ret < 0)
			goto err_put_pm;

		core->attached_domain =3D job->vm->domain;
	}
	...
}

Job completion and rocket_job_close() do not detach core->iommu_group, so
closing the DRM fd frees vm->domain in rocket_postclose() ->
rocket_vm_destroy() -> iommu_domain_free() while core->attached_domain
and the rockchip IOMMU still point to it.

An unprivileged local user with access to /dev/accel/accel0 can submit a
job, close the fd, and submit another job so iommu_detach_group() ->
rk_iommu_identity_attach() locks rk_domain->iommus_lock and runs
list_del_init(&iommu->node) on the freed rk_iommu_domain.

Separately, if iommu_attach_group() fails after iommu_detach_group()
already ran, core->attached_domain is left pointing to the detached
domain instead of being cleared to NULL.

Holding a reference on job->vm while it is attached (or detaching before
rocket_vm_destroy() frees vm->domain) and clearing core->attached_domain
right after iommu_detach_group() would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D11
