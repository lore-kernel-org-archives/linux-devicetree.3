Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922519;
	b=zP5v8AdUYnGOSV+nkGrtcw0TCPQDHioUNwl8UJudKaskyfhZRk+kNQMHSB2JbXwBKWEH
	 BfZr6azR6D3J7dm2WafIsLotcu8b1G32BXxS55+LPIRwD9TaO6PJd+f685w9BbNEW434U
	 nMdKJr8+bgOVCX19tt+mHvgt83eJzcudPxgDbozGOa0daprx/evE/+LVGTtbtxav8fDso
	 y6EZ1dspivQ2XY/no4jeCBfrhFuU873lNH+Z9ZP6Y75t4NVvVMsbcyFu+vSrirrKiv0lC
	 5eIB0ccwWCzqsHfT6VmYzUws7dKbHbfINvV1g8uOSauMwOXAmXKgC0itHHyeNdUwG6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UEM2A3nhVOzHM2tyLR/51Ta9mvxNRvWNFGyNBM9lDSw=;
	b=0cmoo1v9r1f+E1/EwIA9GF2ku4yqV/HLldf4MhRUQEiedEjlCsTaNQcWe3cNE48Vn4nZ
	 FysOB7APpR0CrXpg+fV8tTb4zGKhOB+HKK+5ZfBUSEArwTEAqNwRDsCDBQ1fkETnk4QsS
	 BIz4CiJ4BL2vYXIoFlRapzWvaaE3kZMQxU5OL9bFb/YnZ2n7d3tSD8acp+jbkB6+koORh
	 yIr77DmlhH3iF6fUSB3J3jWs99Xq+Efv2O/rxxtfyoD5uqcT7FV5nfXA7W3/hs69f5GLo
	 HTO0tYPYXmDLx2855XYLKDb4KfGkBPQ18NFJTeR6nw6G9PpHZwlDMHjc667evCZprIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZj4m1ET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F7C606A333;
	Tue, 22 Dec 2026 06:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZj4m1ET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEEA81F000D9;
	Tue, 22 Dec 2026 06:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922519;
	bh=UEM2A3nhVOzHM2tyLR/51Ta9mvxNRvWNFGyNBM9lDSw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JZj4m1ETEPKK4ppujKQ9xkBrhS5OnE1Fr9YPpZ+Luns2WHcT6HjeJpL9DmK73OMqT
	 w6zNDHJlecYVJTi/eWXImJ8GZBLbF53sdceenhFJRfUC9fKkGvt3yB8ZEpE38docci
	 YhxH7MMRZqXwKDVv7IPnMFLXFPy2aUu0pGUCu7Kf+bWj1SMqHimuCZRjoaMvsHYBbR
	 egkl5cp5iisH9OswfUHoY7uToR2fk6VSXqTCKJX0Et5loYXQGIOoCoCqOLXVc7Pf5O
	 4g2VfMpbtbMfYPIJPZ+mkmAXQE84Da2xe/K7IqFvzFnvqFx2KtOMtcK7FPJFUaJGND
	 7+b+TRwl1b8oA==
Message-ID: <sashiko-outbox-283897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: media: qcom: Document MSM8937 Venus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-b4-msm8937-venus-v1-1-269c86b48b28@proton.me>
References: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
 <20261222-b4-msm8937-venus-v1-1-269c86b48b28@proton.me>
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
Date: Tue, 22 Dec 2026 06:55:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: media: qcom,msm8937-venus: missing cx rpmpd
  power domain for OPPs
- [Low] dt-bindings: media: qcom,msm8937-venus: non-canonical property
  ordering
--

commit 6f5d5b9fb05dfde52ef09de4860a26c81713a269
Author: Devon Openheim <devopenm@proton.me>

dt-bindings: media: qcom: Document MSM8937 Venus

This commit adds a Device Tree binding schema for the Venus video encode
and decode accelerator on Qualcomm MSM8937, specifying its clocks, power
domains, IOMMU, interconnects, and OPP table.

> diff --git a/Documentation/devicetree/bindings/media/qcom,msm8937-venus.y=
aml b/Documentation/devicetree/bindings/media/qcom,msm8937-venus.yaml
> new file mode 100644
> index 0000000000000..18fd77d86872a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/qcom,msm8937-venus.yaml
> @@ -0,0 +1,101 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: qcom,msm8937-venus
> +
> +  power-domains:
> +    maxItems: 2
> +
> +  power-domain-names:
> +    items:
> +      - const: venus
> +      - const: vcodec0
> +
> +  clocks:
> +    maxItems: 4
> +
> +  clock-names:
> +    items:
> +      - const: core
> +      - const: iface
> +      - const: bus
> +      - const: vcodec0_core

[ ... ]

> +required:
> +  - compatible
> +  - iommus
> +  - power-domain-names

[ ... ]

> +    video-codec@1d00000 {
> +        compatible =3D "qcom,msm8937-venus";
> +        reg =3D <0x01d00000 0xff000>;
> +        interrupts =3D <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&gcc GCC_VENUS0_VCODEC0_CLK>,
> +                 <&gcc GCC_VENUS0_AHB_CLK>,
> +                 <&gcc GCC_VENUS0_AXI_CLK>,
> +                 <&gcc GCC_VENUS0_CORE0_VCODEC0_CLK>;
> +        clock-names =3D "core",
> +                      "iface",
> +                      "bus",
> +                      "vcodec0_core";

[Severity: Low]
Can the properties be ordered in the canonical DT binding sequence
(compatible, reg, clocks, clock-names, interrupts, power-domains,
power-domain-names)?

In properties:, power-domains and power-domain-names precede clocks and
clock-names.  In required:, iommus precedes power-domain-names instead of
matching properties:.  In the example node, interrupts precedes clocks
instead of following clock-names.

> +        power-domains =3D <&gcc VENUS_GDSC>,
> +                        <&gcc VENUS_CORE0_GDSC>;
> +        power-domain-names =3D "venus", "vcodec0";
> +        iommus =3D <&apps_iommu 0x16>;
> +        memory-region =3D <&venus_mem>;
> +        operating-points-v2 =3D <&venus_opp_table>;
> +
> +        venus_opp_table: opp-table {
> +            compatible =3D "operating-points-v2";
> +
> +            opp-166150000 {
> +                opp-hz =3D /bits/ 64 <166150000>;
> +                required-opps =3D <&rpmpd_opp_min_svs>;
> +            };
> +
> +            opp-360000000 {
> +                opp-hz =3D /bits/ 64 <360000000>;
> +                required-opps =3D <&rpmpd_opp_turbo>;
> +            };
> +        };

[Severity: Medium]
Should power-domains and power-domain-names also include the rpmpd cx
domain for OPP voltage scaling?

The example opp-table references rpmpd_opp_min_svs and rpmpd_opp_turbo
from the MSM8937 rpmpd VDDCX domain, while power-domains is capped at
two GCC GDSCs (venus and vcodec0).  In drivers/clk/qcom/gcc-msm8917.c,
neither GDSC has a parent rpmpd genpd or performance state callback.

In drivers/media/platform/qcom/venus/pm_helpers.c,
vcodec_domains_get_v4() attaches a cx opp_pmdomain with
PD_FLAG_REQUIRED_OPP to vote on rpmpd.  Without allowing cx (as in
qcom,qcm2290-venus.yaml), the 360 MHz turbo OPP cannot scale VDDCX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-msm8937=
-venus-v1-0-269c86b48b28@proton.me?part=3D1
