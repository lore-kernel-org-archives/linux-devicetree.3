Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947551;
	b=1VRLisVzc7ufE4Yv6rYtXWMuunvUeqdU9d7FyPRYxFTfjrzDKv/7/GrP7QW9zkKHnl1I
	 bwcKQNDTTHpjtF+L4S9RR0m2oDhWFNX88m03KM2HMUcLJpIHyG0e047/7no9FUT15PAAc
	 ewBWzsvHjFekejHlBJ+8/WaKZ/15vFtMeJhm6AecVcW4FmMbm4y88aTnkdnltKRsKRjuJ
	 tYG3DTEdU4NFrXz56VlZpJq1sFcqdVMIyhBtLZ93NEr1SO74DuNvPZWCl9SYJUXNsiwez
	 DtsE3Vmmkliw39sJuIgrxSgQQbdlhb3QBVPZ+7ZZreEe554bBR2w9XFar1IaKWOf7ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=agvjmGgnM3gW462mC9XThPi9+Kzg1c8GrszzB7p6t1o=;
	b=ocCLVE1G4n6gbNnCSDMwLTFpfsr//cncixU5phmTT2NoOY/IfQK+Ua+vQa97W9Fp62oD
	 VIr1ixH7J4PDTaI0Ce63OctEgfsRVK82FQtFdKXww9zgO5zoYfnRLYJ+7M7BKYH8QHEZI
	 yU3I+84YLpo+d9AmW2n1Ms2zNU1ABJep8MsE3q/w1xz5DkTM45SNjScvYmrSq8A8aFU1L
	 2Bc6X183Yi1a2U9gCbBrNMV7B/HBRi+tSWYPAZyIVRV+oeiNgFY/dAXBh5nhjYLWBgXPZ
	 BWftemtjAfETpfQfLr1s3yspPiw+vseU0uFRiIrpct8LwNcqwrs48KxVFMPQ0TeH6Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WteL1I/N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AFD606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WteL1I/N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82F2E1F000DB;
	Tue, 22 Dec 2026 13:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947550;
	bh=agvjmGgnM3gW462mC9XThPi9+Kzg1c8GrszzB7p6t1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WteL1I/NH0RsXCvLzeC9XJFUohEYgj7au6WRPBorlwz6USjL4XRFC28E/Hamuh9dg
	 wbhM3YAMoz1nK/TOchevazXDTyGPCUxv7+sCFQXMnYpaRdNtshkImrVrfK2Unz3A9J
	 NktxM9mstLctNqsN0Naku3L9edz8F0rGtP1oM0yAGQKGkFzvCaNzzl1NeYkIdo89Ku
	 u2FSzbXTmC9u8wnxI/9MQNRNsr5J28ZCDLD/W2hHKl+JGhSAbEb6CtPK/lwHqDLGov
	 L0JrFljLtCDvCm9FqfqV8gPrySlE4i12BBX17va3IsYTSk+Y5QR634pQom5cV6k/8A
	 lbTPk44OGH2mw==
Message-ID: <sashiko-outbox-284424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 04/05] dt-bindings: iommu: rockchip: Add the
 rockchip,rk3568-npu-iommu compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222134443.120120-5-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
 <20261222134443.120120-5-midgy971@gmail.com>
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
Date: Tue, 22 Dec 2026 13:52:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: rockchip,iommu: contradictory standalone and
  fallback compatible
- [Low] dt-bindings: rockchip,iommu: YAML comment references driver
  binding behavior
--

commit 7c80e8ec6e4f3ad9bb470237a731476286c1a054
Author: Midgy BALON <midgy971@gmail.com>

dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible

This commit adds the rockchip,rk3568-npu-iommu compatible to the Rockchip
IOMMU DT binding schema, both as a standalone enum entry and paired with
rockchip,iommu as a fallback.

> diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml =
b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> index 6ce41d11ff5e5..9fd8189284673 100644
> --- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> +++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> @@ -23,11 +23,19 @@ properties:
>        - enum:
>            - rockchip,iommu
>            - rockchip,rk3568-iommu
> +          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
> +          # DTE/PT through a 32-bit bus
> +          - rockchip,rk3568-npu-iommu
>        - items:
>            - enum:
>                - rockchip,rk3576-iommu
>                - rockchip,rk3588-iommu
>            - const: rockchip,rk3568-iommu
> +      # NPU MMU with the generic v1 fallback so the node stays bound
> +      # even without the rockchip,rk3568-npu-iommu driver entry

[Severity: Low]
This comment justifies the fallback in terms of driver match entries and
device binding behavior.  The binding guidelines in
Documentation/devicetree/bindings/writing-bindings.rst ask that bindings
describe hardware compatibility rather than OS or device driver details.

> +      - items:
> +          - const: rockchip,rk3568-npu-iommu
> +          - const: rockchip,iommu

[Severity: Medium]
Should rockchip,rk3568-npu-iommu be allowed both standalone in enum and
paired with a rockchip,iommu fallback?

If the RK3568 NPU and ISP MMUs are compatible with generic v1
rockchip,iommu, only the two-entry items form should be allowed, matching
rockchip,rk3576-iommu and rockchip,rk3588-iommu.  Otherwise, a schema-valid
standalone node will not match rk_iommu_dt_ids and consumers defer forever.

Conversely, if the hardware differs from v1 in PTE encoding (for example,
requiring 40-bit data-page PTEs above 4 GiB), rockchip,iommu is not a valid
fallback because rk_mk_pte() truncates page addresses to 32 bits via
RK_PTE_PAGE_ADDRESS_MASK, so the fallback items block should be removed.

The commit message also does not mention adding the rockchip,iommu fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134443.1201=
20-1-midgy971@gmail.com?part=3D4
