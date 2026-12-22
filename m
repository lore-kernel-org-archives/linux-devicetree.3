Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943327;
	b=lCewhgLeF22G1gViO1PZeuKDo5tHsDkMwAipsRYXysASdTlxVFFxUaUcEz0hUuHoAfP/
	 NyuWDqICcdn6/SFfC6Y4vbx5t+WIolmzOA8u1TqCmWcS0ieo9IgDKwXiK9jkR2psM4zRd
	 7SfYIciGctLbiHS31gIdF8IDUWtEmJAzJnpRF4b89uJlp2M+mCaZBVTaiLGwom1vdG6EN
	 7uvMVrxewVbf713dR08/2DaIXtqabpjxEfUS6PK06gdmMSnB0qbnTtlt+AOoUcfgafsuj
	 X97NlsvNLpcNBQnRd4XlFHr8b54TgMZBwj6zGB7JtIdR8xBl/HWQnswEPgRZRHW92cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jJW097BLSCEpLLy6F+J2VslWOOmeWWObyIPusBFghXo=;
	b=n65TTbUJ/8mz/O2l0v0JzJK1EN91aNUcYK7kEUBtsRhNwpD/s6XIg4ypWzRiblOQGarU
	 ReqVU9+BHx8XBWRh76V+mk0Ft0Wwea4VWi6WawskG4c7QtTNiYnN1oXrpqmsKM+vAJeRx
	 65Fwg1AWPdSEGoQp4nd7Y+L+C+EIsFauqdlLXM03ekSKpBZCTlQ3HNV/BG0HBsTwQhy8k
	 TJbBcW+KXTyo6ODMAAcqP/4sTh6sa2JnA+nL3zfdFR+Eb3BYbTTr1RYTx39MKj/4BVWZP
	 0KItNgRwYu9pTRw8WxCIquPtcjv4Ra2y0Hbh/UbSsYcXexL/JgpNxE/vWLmiBJTNnug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXFgsbWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C8E606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXFgsbWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42CDF1F000D9;
	Tue, 22 Dec 2026 12:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943327;
	bh=jJW097BLSCEpLLy6F+J2VslWOOmeWWObyIPusBFghXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AXFgsbWuzjRLjLIB49XAG995jbpctmLVYThCGg1eL1wp8eqAQhnPvXGRFSrkb08nT
	 bghic2uziWaG/OSTp9/pzu0E2eDVi21icg2F8oJsGmaXACSs1PSqIeHjp99OQFZsAw
	 I8kpBLjTYXPZ7e3Xm4wvlDzSFLK0QoNwqrnOOZ54GSHaeVnsvlfJQXyTMJs6Z++tFf
	 nEKX/9xYzqNxRNTqwuLW+NfFFLK8hf/RaeRdcHXFF7TU875uLrc+3HQ/jVtgISzyyb
	 /PfOdq/E3djspe01QMHXFeLHZk5WFDTjAXqgaJpQHjMIwQQmuwEinEEAVm/hozZNmy
	 vjCpauujUmpmA==
Message-ID: <sashiko-outbox-284283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/05] arm64: dts: rockchip: rk3568: Use the
 NPU-specific IOMMU compatible for the NPU MMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222123354.89289-6-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
 <20261222123354.89289-6-midgy971@gmail.com>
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
Date: Tue, 22 Dec 2026 12:42:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: rockchip: unmatched rk3568-npu-iommu breaks
  rknn_mmu_0 binding
--

commit 7958016e011798bfbd0909a7ebf4825280e6e724
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the=
 NPU MMU

This commit changes the compatible string of the RK3568 NPU IOMMU node
(rknn_mmu_0) from "rockchip,iommu" to "rockchip,rk3568-npu-iommu".

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-c=
hips.com/

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index 94ee0c6f757ad..a7c2fe560c39b 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -36,7 +36,7 @@ rknn_core_0: npu@fde40000 {
>  	};
> =20
>  	rknn_mmu_0: iommu@fde4b000 {
> -		compatible =3D "rockchip,iommu";
> +		compatible =3D "rockchip,rk3568-npu-iommu";

[Severity: High]
Does switching rknn_mmu_0 to a standalone "rockchip,rk3568-npu-iommu"
compatible prevent the Rockchip IOMMU driver from binding to it?

rk_iommu_dt_ids[] in drivers/iommu/rockchip-iommu.c only matches
"rockchip,iommu" (iommu_data_ops_v1) and "rockchip,rk3568-iommu"
(iommu_data_ops_v2), with no entry for "rockchip,rk3568-npu-iommu".

Without a driver match or a fallback compatible, rk_iommu_probe() never
runs for rknn_mmu_0.  On boards enabling the NPU such as
rk3568-rock-3b.dts, rknn_core_0 then defers in iommu_fwspec_init() until
deferred_probe_timeout expires and ends up without an IOMMU.

The commit message also says this maps rknn_mmu_0 to the 32-bit DMA mask
and GFP_DMA32 ops, whereas the removed "rockchip,iommu" already selected
iommu_data_ops_v1.  Listing "rockchip,iommu" as a fallback compatible in
both the binding and rk3568.dtsi would keep rknn_mmu_0 bound to v1 ops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123354.8928=
9-1-midgy971@gmail.com?part=3D5
