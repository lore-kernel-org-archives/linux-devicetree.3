Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855847;
	b=RGK9nmcvXDwbrk4DWJ9esMd70KfgCT5oHdlB+4L9KawfTLm8iSAmO1hMk/WW8x15bmyd
	 82GcwA1+pktU3IKDiXT0dzDhs8AhWu2EqimPjsmHPvjUaDSF42FV7tu+6jGQJtXT/p7Cw
	 9wWVgJkGK/WkhpKlORgINaZXpDKSaL6nGl8b93zJi7O4JTMqwP1m7Wm2pYkvhi4prLA6o
	 fNRIl0NMp8BE2m2f7TPiwBbKfPoGRYKhBcBZSZuosjlQVdw0iH9Sk4gnEO77RS8jesWC1
	 dEsCki+5IwN9ufNPYk55xqU2faMOMU5hZfB439E9Cv1xtU3AMgFCsU0N6xA2cjLH5tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=72Um9kaXMgNHKPZDlKi2lQ2fsb8DSwGrid0WO0mNOa4=;
	b=LnTH0tNfjeXXpDlG/JTy2dosdonJDgOz4hvws9Tir/3CKI2pHM/yFVlC2QM/9I703Fu5
	 bHOGWGpWNZVZgx63sE9WiqzJVhF/BcIpXAQW3W0nCXLZ97C1INRY3LWKvdzOhNAuxLUMP
	 E+ybaZpJkQtla9eeFquPcoqNBqIMCMcbKqjYMmw2FQ5Pc2ZqIepPqfiHM49wTlmWngBXg
	 SVE1wubTWqCTjbJDInggDeg7+Du1siZ66lNSAyyjtvRo/3XMt01gR+Wf+SnMxXa7tDGMj
	 6e+viap2vhI6psAb68wFEkIDtJhWHQPhU6YDP/f/PS8d1+4bBH06MlbKsFpnOk7sY3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6D5WBri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAB3606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6D5WBri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92BF31F000D9;
	Mon, 21 Dec 2026 12:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855846;
	bh=72Um9kaXMgNHKPZDlKi2lQ2fsb8DSwGrid0WO0mNOa4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W6D5WBriycj3Ggj5UPY2e4Blp55diOtHryAG+vk8cFOeOjyH54bZ/QUsrNNwhfsZX
	 Uk1YWGt+5QSHSAHrouIwNCkIuDdXf7vXPa+H6jZXMAEfCUnzkMgNnByJ9CSuflcrOH
	 27tgSfgRp37kOD7iLgCMLDW5whOhuC6iJ2g0jxHNESg4xb65iZ8uePppkbJbsgVAGk
	 d5wAXL48NkmVb+GqlblAmig2z4OV4P4NWTH671OSxrQbLHGO4HvMH4baIpxd1AuQl/
	 hczj3kBcB3rzns8ao/ivf/ALe8cJ7z47izH6jEerSq37xK2llky0khhfZYYVWgDwkH
	 ckAHsjkIxr8RQ==
Message-ID: <sashiko-outbox-281599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 04/05] dt-bindings: iommu: rockchip: Add the
 rockchip,rk3568-npu-iommu compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221115714.99826-5-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
 <20261221115714.99826-5-midgy971@gmail.com>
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
Date: Mon, 21 Dec 2026 12:24:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iommu: rockchip: YAML comment references
  nonexistent driver entry
--

commit 5cf8261e9f48518523af478019294e75f28affcd
Author: Midgy BALON <midgy971@gmail.com>

dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible

This commit adds the rockchip,rk3568-npu-iommu compatible string to the
Rockchip IOMMU devicetree binding for the earlier-revision NPU and ISP
MMUs whose page walkers use a 32-bit bus.

> diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml =
b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> index 6ce41d11ff5e5..2c275d59d99bc 100644
> --- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> +++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> @@ -23,6 +23,9 @@ properties:
>        - enum:
>            - rockchip,iommu
>            - rockchip,rk3568-iommu
> +          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
> +          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the dri=
ver)
> +          - rockchip,rk3568-npu-iommu

[Severity: Low]
Should this comment drop the reference to "rk3568-npu-iommu in the driver"?

Documentation/devicetree/bindings/writing-bindings.rst asks bindings not
to refer to device drivers, and rk_iommu_dt_ids in
drivers/iommu/rockchip-iommu.c has no rk3568-npu-iommu entry.  Describing
the hardware revision directly would keep the binding self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115714.9982=
6-1-midgy971@gmail.com?part=3D4
