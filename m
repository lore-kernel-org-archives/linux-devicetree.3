Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537028;
	b=ED+V3rTlv2N4xbYv34YyArl660vlCGmn1tfEgYNDuGE+c4P43icdkf220QyylERHzm+L
	 3qaqIvGO6HjMvcg4vATOWzQrr5ncmEwFeBzqei/E6DQd370FT/dJU3M13m1b3RuM8tVxf
	 ZGrqRx8UyQ29GKuYP4OwIcpjAaRuVnfle/QL8zojUaHpu0RbJ45z5aSomIeH0xMjw9Gc4
	 aMMSl8hZ1rT3n/ZOTx8bcwIGNt1jugCL8rscaAp+B60NKV+9wYeYeLTRR8XaTyT1VF8Wo
	 CPwEgXw4900TRE1oz1M+iL2qeVnXP7pC4f7EAqQ6bq7d7qn/fOEj4J96yxAc/LO7VAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dhQKSd8omTsWsATSQ3/tV+i4dqDs9DX+wZkBbGADNMs=;
	b=w3OJID3G6p1DzNkJnN0CsvHBT1XJ3khbbSOOgyaOPepOlTzhBUqbfgCRvNpkZ33QcLix
	 tL4pFso+VL4L3PkVdo67ePKu7h7G95TFETRptRvk1gZnjPR5ywxXOffbyxNIYaCEnVW7o
	 W8lz3m+b4PWPteIV6XTOcmtF74ouJ19ysmwAilBLoDvd/NagNMH5a7rR3yJMaq++26Q4+
	 CXOOlKYlNnvqrC5Ybk5rHuItxYcKXzew8lDHmOp114T3ghthd1n0ioHr9g+uXkFnlrgRA
	 T99FFS+P3Vs6cS7k/Cpg/V2xomNkr8yQ2lW0mEYd70mss6MwIOpjVnEC1Q0K3ardc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj9mjfL+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B31B606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj9mjfL+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800B91F000D9;
	Tue, 29 Dec 2026 09:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798537027;
	bh=dhQKSd8omTsWsATSQ3/tV+i4dqDs9DX+wZkBbGADNMs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hj9mjfL+WXTnWxtC6a/RUys6bEiBkrEImjtgcrqXLAfNfkRmG55o2+d28/ZorMTQp
	 Q6wdHSo+KxBbJVZtHcb+M2vxhPBgeTambddSF6vKXSBCaxSlMpp/wnpn56uWkaYN2H
	 93iiV6q7cI8MA91D2qzhguMOnrfbuO4iZMbOgf4FewY/EwrFBqRtKV0SEcQxgcTwgY
	 rTWQqEi7TmgIHkeC7jn1YLyxJOpwepuLui2okdBJ5sfRErKmp/AGboUc02fdSvgudw
	 oWM5662RDcpzXv4nhZ/g25LMjsA2km0M2QwDHAY0C6KyApoISpqhPPKl9P1Jg4PLw/
	 H0fSU1+hFEJcg==
Message-ID: <sashiko-outbox-291330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Congcong Yao" <congcong.yao@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-8189-smi-ostd-id-fix-v2-1-3ac95bd986af@mediatek.com>
References: <20261229-8189-smi-ostd-id-fix-v2-1-3ac95bd986af@mediatek.com>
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
Date: Tue, 29 Dec 2026 09:37:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: memory: mt8189: renaming SMI_L*_ID breaks DT
  source compatibility
- [Medium] memory: mtk-smi: unsized MT8189 ostd table causes OOB read
  for larbid 13..31
--

commit 34e8521851cf2fa0912e53dda8efda83ef673112
Author: Congcong Yao <congcong.yao@mediatek.com>

memory: mtk-smi: Use contiguous MT8189 IDs for OSTD

This commit prefixes the MT8189 SMI LARB ID macros in the memory port DT
binding header and reindexes mtk_smi_larb_mt8189_ostd to use those contiguo=
us
IDs instead of physical LARB numbers.

> diff --git a/drivers/memory/mtk-smi.c b/drivers/memory/mtk-smi.c
> index 5b3c6ecb27ae6..ab8e84aa3e098 100644
> --- a/drivers/memory/mtk-smi.c
> +++ b/drivers/memory/mtk-smi.c

[ ... ]

> @@ -423,27 +424,30 @@ static const u8 mtk_smi_larb_mt8188_ostd[][SMI_LARB=
_PORT_NR_MAX] =3D {
>  };
> =20
>  static const u8 mtk_smi_larb_mt8189_ostd[][SMI_LARB_PORT_NR_MAX] =3D {
> -	[0] =3D {0x8, 0x20, 0x20, 0x20, 0x20, 0x20, 0x10,},

[ ... ]

> -	[20] =3D {0x7, 0x7, 0x3, 0x3, 0x1, 0x1,},
> +	[MT8189_SMI_L0_ID] =3D {0x8, 0x20, 0x20, 0x20, 0x20, 0x20, 0x10,},

[ ... ]

> +	[MT8189_SMI_L20_ID] =3D {0x7, 0x7, 0x3, 0x3, 0x1, 0x1,},
>  };

[Severity: Medium]
Can shrinking mtk_smi_larb_mt8189_ostd[] cause an out-of-bounds read in
mtk_smi_larb_config_port_gen2_general()?

Reindexing to MT8189_SMI_L0_ID..MT8189_SMI_L20_ID (0..12) shrinks the unsiz=
ed
first dimension from 21 rows to 13, while mtk_smi_larb_probe() and the DT
binding allow mediatek,larb-id values up to MTK_LARB_NR_MAX - 1 (31).

mtk_smi_larb_config_port_gen2_general() indexes ostd[larb->larbid] without a
row-count check, so a DTB supplying a larb-id in 13..31 reads past
mtk_smi_larb_mt8189_ostd into adjacent .rodata and writes those bytes to
SMI_LARB_OSTDL_PORTx().  Sizing the table to [MTK_LARB_NR_MAX] (as done for
mtk_smi_larb_clamp_port_mt8188) or bounds-checking larb->larbid against the
table size would avoid this.

> diff --git a/include/dt-bindings/memory/mediatek,mt8189-memory-port.h b/i=
nclude/dt-bindings/memory/mediatek,mt8189-memory-port.h
> index 849fead3d0f72..b128a5148e149 100644
> --- a/include/dt-bindings/memory/mediatek,mt8189-memory-port.h
> +++ b/include/dt-bindings/memory/mediatek,mt8189-memory-port.h
> @@ -8,19 +8,19 @@
> =20
>  #include <dt-bindings/memory/mtk-memory-port.h>
> =20
> -#define SMI_L0_ID		(0)
> -#define SMI_L1_ID		(1)
> -#define SMI_L2_ID		(2)
> -#define SMI_L4_ID		(3)
> -#define SMI_L7_ID		(4)
> -#define SMI_L9_ID		(5)
> -#define SMI_L11_ID		(6)
> -#define SMI_L13_ID		(7)
> -#define SMI_L14_ID		(8)
> -#define SMI_L16_ID		(9)
> -#define SMI_L17_ID		(10)
> -#define SMI_L19_ID		(11)
> -#define SMI_L20_ID		(12)
> +#define MT8189_SMI_L0_ID		(0)
> +#define MT8189_SMI_L1_ID		(1)
> +#define MT8189_SMI_L2_ID		(2)
> +#define MT8189_SMI_L4_ID		(3)
> +#define MT8189_SMI_L7_ID		(4)
> +#define MT8189_SMI_L9_ID		(5)
> +#define MT8189_SMI_L11_ID		(6)
> +#define MT8189_SMI_L13_ID		(7)
> +#define MT8189_SMI_L14_ID		(8)
> +#define MT8189_SMI_L16_ID		(9)
> +#define MT8189_SMI_L17_ID		(10)
> +#define MT8189_SMI_L19_ID		(11)
> +#define MT8189_SMI_L20_ID		(12)

[Severity: Medium]
Does renaming SMI_L0_ID..SMI_L20_ID without compatibility aliases break DT
source compatibility?

Commit 812df545e3e4 ("dt-bindings: mediatek: mt8189: Add bindings for MM &
APU & INFRA IOMMU") published SMI_L0_ID..SMI_L20_ID, and MediaTek DTS files
consume those names directly (for example, mediatek,larb-id =3D <SMI_L4_ID>=
 in
mt8188.dtsi).  Removing the old names breaks compilation for any external or
pending MT8189 DTS referencing them.

This also bundles an include/dt-bindings/ change into a driver fix, and
prefixing SMI_L*_ID does not make the header safe to include alongside other
MediaTek memory port headers because IFR_IOMMU_PORT_PCIE_0 still collides
with mediatek,mt8188-memory-port.h.  Using driver-local indices or keeping
SMI_L*_ID aliases in a separate dt-bindings patch would avoid breaking
consumers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-8189-smi-o=
std-id-fix-v2-1-3ac95bd986af@mediatek.com?part=3D1
