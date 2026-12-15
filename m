Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332279;
	b=WXQ3B5xnmsmJQrNp9FCdkxlTiwr/Lk7JA/RKKZrMSaQTQO2f3Jpc6brhKhDU21kdUNOv
	 sdS5vnr1ZIQBO1ZqwUuC3qHMSNJfqh+s4sVDSTU19HyHmzymKC4ZiM3YvhrWPFe8nToeQ
	 DdXdEr9wN+H7R8yO9M/Iue0n7w4+dQDE2HYYUVb4v8bn9dXjH64YEjSyMjdgTi+oHy0yr
	 Tt+AHhsP/cBExXmykKlGClKHRSlG3OWhoE6dNthVatc1cBDxzeq0ItkiDBDezAKFG6vdj
	 PhRXq/9dWUkA1sRtQdsvpsTuNBBU4+V9RuIAmBleIr7tBX6ceDs3hsjPNipFwm3uGMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3cIvVUBrYZ4pV8tLk6M0nJHzVNEr5xCV7qGJZGgrv9M=;
	b=NPpWuBMSjhDpPVeM1OeQ1tIrpNAdElVzLV1LnjLFTqGcrQbzL2fvq1bw8joOwaHuXXF6
	 PkSqY4CDlF76XyBTXzTBPNOzaiKXa134gc6h5s/NTN4BQkEHhKP3RY5qRzNLaevTnVIgW
	 4uV0xyBpf95Ejk2zmYaH8kHwJztPJdi6oTd43hreFx7TgFWENUQDyYXtvLNXjz6L8IcYy
	 NYyrrEXfV4DvWHAlhFW6LqohrvUBDJejEjj/Nqa+hhqx0mopzsGmR02872ECTmE1uUITf
	 5iJSQMnRkB5lcXnznaKM8y6FHb3dKgi+GPKjR7PtmPnC1FaHEFAQpei9UTDCj+LFLJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Aow/cDfI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2513D606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aow/cDfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932041F00936;
	Tue, 15 Dec 2026 10:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332278;
	bh=3cIvVUBrYZ4pV8tLk6M0nJHzVNEr5xCV7qGJZGgrv9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aow/cDfIuoPFmzBltK6fJG54faRrDv/8WT2UiArx3G7j2197vW9XaoQuBI1s9MDYj
	 Z43CPwk8cPRyWciUHKDDG+KdgP328WTH7eelgATci/ch2KSAu8rXkZwdZGRSmiXzXk
	 RW7dudCTSy0mkNVuLZH2tP9ojdFKjSCChvrm6FbOgFKc9NHyluKVpuead5lXcG/h7B
	 KBQaFc1Ob++Yuwbr5XxXmADjwt4wfs7E1W5zWD/DpD03mi7vlfmfTre3RFDHo5/KRi
	 GD8TVeflAcjsMVBG0Tk9EuhHr+e0g01kJM2UBSfg7TvqsPikTazl3sQdDi9NFBWzJl
	 mCVoxPXHzLxmw==
Message-ID: <sashiko-outbox-270438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/15] arm64: dts: rockchip: rk356x: Add the NPU and
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-8-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-8-midgy971@gmail.com>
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
Date: Tue, 15 Dec 2026 10:57:58 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] accel/rocket: use-after-free of attached iommu_domain in
  rocket_job_run()
- [Medium] arm64: dts: rockchip: rk356x CLK_NPU assigned 600 MHz vs 200
  MHz SCMI/commit
- [Medium] arm64: dts: rockchip: pd_npu omits PCLK_NPU_PRE needed by
  rockchip_pd_power()
- [Low] arm64: dts: rockchip: rknn_core_0 adds unused rockchip,pmu
  syscon property
- [Low] arm64: dts: rockchip: pd_npu placed under VD_GPU comment and out
  of reg order
- [Low] arm64: dts: rockchip: malformed commit subject split across
  blank line
--

commit daa29c4ec74bc009b8189b8a1bf53cda6c17a286
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk356x: Add the NPU and

This commit adds the NPU, its IOMMU, and the NPU power domain to the
RK356x base devicetree.

> arm64: dts: rockchip: rk356x: Add the NPU and
>
>  its IOMMU

[Severity: Low]
This isn't a bug, but the blank line splits the commit subject
mid-sentence, leaving "its IOMMU" as an indented line in the commit body.

> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/b=
oot/dts/rockchip/rk356x-base.dtsi
> index 1a4562df20ee5..d10934c477c10 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -512,6 +512,13 @@ power-domain@RK3568_PD_GPU {
>  				#power-domain-cells =3D <0>;
>  			};
> =20
> +			pd_npu: power-domain@RK3568_PD_NPU {
> +				reg =3D <RK3568_PD_NPU>;

[Severity: Low]
Should pd_npu sit before power-domain@RK3568_PD_GPU under its own VD_NPU
comment?  RK3568_PD_NPU (6) belongs to VD_NPU rather than VD_GPU, so
placing it here puts it under the VD_GPU grouping comment and breaks the
ascending reg order of the power-controller child nodes.

> +				clocks =3D <&cru ACLK_NPU_PRE>,
> +					 <&cru HCLK_NPU_PRE>;
> +				#power-domain-cells =3D <0>;
> +			};

[Severity: Medium]
Does pd_npu also need <&cru PCLK_NPU_PRE> in its clocks list?  PD_NPU
includes an APB NIU (SRST_P_NPU_NIU), and PCLK_NPU_PRE is a gateable
non-critical clock.

rockchip_pd_power() only enables the clocks listed in pd_npu around
rockchip_pmu_set_idle_request().  Since rocket_device_runtime_suspend()
disables PCLK_NPU_PRE before genpd powers off the domain, omitting it can
cause PMU idle-request timeouts or APB bus aborts on runtime suspend/resume.

[ ... ]

> @@ -572,6 +579,37 @@ power-domain@RK3568_PD_RKVENC {
>  		};
>  	};
> =20
> +	rknn_core_0: npu@fde40000 {

[ ... ]

> +		assigned-clocks =3D <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
> +		assigned-clock-rates =3D <200000000>, <600000000>;

[Severity: Medium]
Should the CRU CLK_NPU rate here be 200000000 instead of 600000000?  The
commit message states CLK_NPU is assigned so the NPU AXI bus clock comes
up at 200 MHz, but ACLK_NPU_PRE and ACLK_NPU are pure gates fed directly
by clk_npu with no divider, so this clocks ACLK_NPU at 600 MHz instead.

platform_probe() runs of_clk_set_defaults() before dev_pm_domain_attach().
Since CLK_NPU has CLK_SET_RATE_PARENT, setting it to 600 MHz right after
SCMI_CLK_NPU reprograms CLK_NPU_SRC before PD_NPU or voltage scaling is up,
risking bus instability or clock conflicts with TF-A SCMI.

[ ... ]

> +		power-domains =3D <&power RK3568_PD_NPU>;
> +		rockchip,pmu =3D <&pmu>;

[Severity: Low]
Is rockchip,pmu needed on rknn_core_0?  drivers/accel/rocket/ never reads
it, as NPU power gating and NoC bus-idle are already handled by the
RK3568_PD_NPU power domain, so this adds an unused syscon phandle to the
devicetree ABI.

> +		iommus =3D <&rknn_mmu_0>;
> +		status =3D "disabled";
> +	};
> +
> +	rknn_mmu_0: iommu@fde4b000 {
> +		compatible =3D "rockchip,iommu";

[Severity: Critical]
Does enabling rknn_mmu_0 here expose a use-after-free of the attached
iommu_domain introduced by commit "accel: rocket: Keep the IOMMU domain
attached across jobs"?

In drivers/accel/rocket/rocket_job.c:rocket_job_run():

	if (core->attached_domain !=3D job->vm->domain) {
		if (core->attached_domain)
			iommu_detach_group(NULL, core->iommu_group);

		ret =3D iommu_attach_group(job->vm->domain, core->iommu_group);
		if (ret < 0)
			goto err_put_pm;

		core->attached_domain =3D job->vm->domain;
	}

rocket_job_run() caches job->vm->domain without taking a rocket_vm
reference, and jobs no longer detach on completion.  When a client closes
its fd, rocket_postclose() -> rocket_vm_destroy() frees vm->domain while
core->attached_domain and rk_iommu->domain still point to it.

On the next job from another client, iommu_detach_group() ->
rk_iommu_identity_attach() dereferences the freed rk_domain and performs
spin_lock_irqsave() and list_del_init() on freed slab memory.  Holding a
rocket_vm reference for the attached domain (or detaching before freeing)
avoids the use-after-free.

Also, if iommu_attach_group() fails after iommu_detach_group(), the
err_put_pm path leaves core->attached_domain pointing at the already
detached domain instead of clearing it to NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D7
