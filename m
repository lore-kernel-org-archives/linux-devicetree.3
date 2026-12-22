Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947828;
	b=jEAOfy/ZbeAvgRpENDvzBzxzpwFD3D/iupJZBolLYkWqD3zsxnF9t2F/gIop1RSHrL6H
	 9xuPh6hSf5HQFjp4t8Sjrtem/t+VWV9b8D8BojC6PLt9wEVE6hfDRt79Dai2HinbOVCsH
	 Y9JVPZU9tx4QBkxZ15N7sj6LNpyNJNERAKU19yz9c0qu55qr1nfEbutmJHwjxdyrzPaz0
	 vedZJRJ/v0GV9uD0sx61r3KFGhfwvUngjIYZjxV8rM7T45v8uzs+4TCNDr2X9ZjzOkKmK
	 Rk/8fqyNZQVUsZxxXRxwe3xQClrU6ThRgeQoAjnzXUYB6FHoDo66TDTOWSgz6kOFLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uDIrzYtmTcFdw4JfPaZHGoafN7eWCqaOiK1vakL7NiA=;
	b=naYMeH2nGAyml1Q6Lw+xuRM/FyCJ+HPBXKEYpXr2ioqHmuDr4B/DFksLba/IEb3MqecV
	 SMaIpobhUc+rOy1rzy1KDlXkS64sGp4NDs/IGu18/hJ5A77/T8QI7gkBQHIq5Bk0wj0YN
	 U754BabSHWF2D/S7ckxruZVsShGftJDQDvowRK/vuTefmSYyBGQ7+Y5U3AtiTqSXffb1Z
	 hkTagkH9vHOEOHQvatMG4gvItGlAfGP4V+FJuIVm9snmWtqzV4t0s29x0IU+yJsSwzyEO
	 o7hj469OWrrXyX7M1SB3K8r8Ei0NvymHebIf2TRek1s8Vlq/pe+jGseW2bMuT4ohOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NevTJyop;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A10A606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NevTJyop
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D73B31F000DE;
	Tue, 22 Dec 2026 13:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947828;
	bh=uDIrzYtmTcFdw4JfPaZHGoafN7eWCqaOiK1vakL7NiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NevTJyop8A3MS4a85IaJB7wgnyW9etabfh0iiFahGvxQNfUWgN9J/vwt4BmIuJhOH
	 mi9n4xz7wIGYZOPx+T9x4CZgQWBiPSvV7umO3EVTyst8y/EEml6DatZkOxHka8Ry9I
	 IwkxyRZ0wshjCNLD4Z31rDWMWIEt0mDkj3ZRnRFti8YaDK5i+/313aDS5vflU29U1D
	 sKTuvv8u7uhj+tkZXJOL9X4086zNjCi5+TUFKA3snFhXtLueFiTZ5h/5QwGKrM02W7
	 mNSF7s4NGpsh8cFCPEpCsffLzzN2YKFDEQx7ENGtdAXyu0o7fId+hOl0uaq1SsEVEd
	 0XWt3XLn+kyMQ==
Message-ID: <sashiko-outbox-284430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 05/05] arm64: dts: rockchip: rk3568: Use the
 NPU-specific IOMMU compatible for the NPU MMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222134443.120120-6-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
 <20261222134443.120120-6-midgy971@gmail.com>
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
Date: Tue, 22 Dec 2026 13:57:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: rockchip: rk3568: rockchip,iommu fallback truncates
  >4 GiB PTEs
--

commit 5b4d455a7cee95b56e3b291457851d51c31c732f
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the=
 NPU MMU

This commit prepends "rockchip,rk3568-npu-iommu" to the compatible
property of the RK3568 NPU IOMMU node while keeping "rockchip,iommu" as a
fallback.

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-c=
hips.com/

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index 1855952505c79..26138f859efe8 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -43,7 +43,7 @@ rknn_core_0: npu@fde40000 {
>  	};
> =20
>  	rknn_mmu_0: iommu@fde4b000 {
> -		compatible =3D "rockchip,iommu";
> +		compatible =3D "rockchip,rk3568-npu-iommu", "rockchip,iommu";
>  		reg =3D <0x0 0xfde4b000 0x0 0x40>;
>  		interrupts =3D <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
>  		clock-names =3D "aclk", "iface";

[Severity: High]
Can keeping "rockchip,iommu" as a fallback on rknn_mmu_0 silently corrupt
lower-4 GiB memory on boards with more than 4 GiB of RAM?

When drivers/iommu/rockchip-iommu.c has no rockchip,rk3568-npu-iommu
entry, this fallback binds rknn_mmu_0 to iommu_data_ops_v1.  Under v1
ops, rk_mk_pte() masks physical addresses with RK_PTE_PAGE_ADDRESS_MASK
(0xfffff000) without any >32-bit check in rk_iommu_map_iova().

Once rocket binds to rknn_core_0 (with a 40-bit DMA mask and GFP_HIGHUSER
shmem pages in rocket_ioctl_create_bo()), an unprivileged user can map a
page above 4 GiB.  The dropped upper bits alias the read/write PTE onto
arbitrary lower-4 GiB RAM, breaking IOMMU isolation.

Dropping the "rockchip,iommu" fallback would let rknn_mmu_0 defer probe
until the driver provides safe rockchip,rk3568-npu-iommu support.

Also, the commit message says the new compatible is needed to keep page
tables below 4 GiB, but iommu_data_ops_v1 already uses GFP_DMA32 and
DMA_BIT_MASK(32) for "rockchip,iommu".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134443.1201=
20-1-midgy971@gmail.com?part=3D5
