Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153375;
	b=foLwYATceC33kaG8k49FeI4AeLouO6B0utpFUk0ZJfdehQaALvJtli2BYwwKcbKamvtJ
	 UYDubZHfmL7qcTHy1fNod9a7sFivtEUDkcuzIC12FZBO7bVlmWkGeqCbikstYzINNCQlW
	 GzirmjWIp453tbYFvib94QRGee7MP3pquyIk+7aLIixDw1SUtvCa5aRN6HQ1R0TnVKyFO
	 mX+icLNsqMwGgqFgU7dQtLFWIJbfnnB7v8MaEv6YyBlKDXSuXpkdYOwccB2ShsoV49aHn
	 LyPYOTMVQlFFyigFW1IiLsPs+dWzaSjbKyveqhcyNwo/MI2YfpebLOKUiI6RWaXdFVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6U87Z+auiMMZPhhHRca4rB98PpUBkYvpMzpgg2VhyE8=;
	b=TpnOuAX0+UDN5apimurtFWWCpnmvf9YM0MxmNh70IM0kc3PR0HSCenSxmNy99DQJFqfN
	 VB4ge9ExayGl/xTd5OpcH9TGHI98ncFN4N4o282Lm1jemqKvO0Qv8yhwsRsiJPBnldqtu
	 EesaQXv0pj1Nr8lDh+AK/mch+mvVIU67hZbQr64jmS/Ta9dIcc1iBiSFKPsqeUYfMmBfI
	 caHJDNif2OYAHXqjQM8nqUQkIljJKnIZw3PzgPjLFai7hRiZsGtQe8i2KtpKTaGZthhhO
	 bh9F3od/+OcAZFOxxXFJxHVEfAjGNMj6o1o8Y+l5trrsIZh8Nn17nvd38nmJ8EJksbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCt+PdAD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2D8606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCt+PdAD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E33E11F00936;
	Sun, 13 Dec 2026 09:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153375;
	bh=6U87Z+auiMMZPhhHRca4rB98PpUBkYvpMzpgg2VhyE8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eCt+PdADg7v2NNxtpU47ps4/LfgT/8agkibsUO85T4SPUNaLtsWFhVeoald9w+MRC
	 HuNwSpWzCv/Vsolv6L3JpOzORwQg1FswRa5QzJu+1lYag4QtNElCnVckcZ3th5st2U
	 WIxnGQDH2hUPmDwzkiYNyFxsxd2RZtR6m7JZuLX+RAPTo/zkl+G+LeG/olxqO/uYK1
	 nX2rC5VHVtNElCxaCaBPHRHILOxYwJ3YtifZVpprIRfKyA0DQ1EBHjVRhLeGcZd4Xn
	 Wi6q7BEFx0sfIHRNJ2ZTFP6PCN01HkVu1yiC+GEVBRznL4uK62n0XEwCdcPWAsZ712
	 0hGUMzBrjkcNA==
Message-ID: <sashiko-outbox-266523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] dt-bindings: soc: mediatek: Add the MT6983 MCUPM
 timesync
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-scp-v1-4-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-4-c971ecd4f07f@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:16:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: soc: mediatek: standalone node for 16-byte
  shared SRAM slice
- [Low] dt-bindings: soc: mediatek: mailbox wording contradicts shared
  SRAM
- [Low] dt-bindings: soc: mediatek: non-generic mcupm node name in
  example
--

commit 28125d932be8f3c672902c80658f27de96110ca7
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: soc: mediatek: Add the MT6983 MCUPM timesync

This commit adds a Devicetree binding schema for the MediaTek MT6983
MCUPM timesync shared SRAM region.

> diff --git a/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt69=
83-mcupm-timesync.yaml b/Documentation/devicetree/bindings/soc/mediatek/med=
iatek,mt6983-mcupm-timesync.yaml
> new file mode 100644
> index 0000000000000..ea89fba181b80
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-mcup=
m-timesync.yaml
> @@ -0,0 +1,36 @@

[ ... ]

> +title: MediaTek MT6983 CPU power management microcontroller timer mailbox
> +
> +maintainers:
> +  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> +
> +description:
> +  The MT6983 CPU power management microcontroller uses a dedicated mailb=
ox
> +  window to correlate the ARM architectural counter with the host kernel=
's
> +  timer reference. The firmware waits for the first reference during CPU=
 idle
> +  initialization.

[Severity: Low]
Should the title and description refer to a shared SRAM region rather
than a mailbox?  The commit message describes this as a shared SRAM area,
and the binding exposes no #mbox-cells, interrupts, or doorbell registers.

The description also refers to the host kernel's timer reference, whereas
Documentation/devicetree/bindings/writing-bindings.rst avoids OS-specific
terminology in hardware bindings.

> +
> +properties:
> +  compatible:
> +    const: mediatek,mt6983-mcupm-timesync
> +
> +  reg:
> +    maxItems: 1

[Severity: Medium]
Does modeling this 16-byte shared SRAM slice (0x0c0afdb0, size 0x10 in
the example) as a standalone top-level MMIO device create a future DT ABI
conflict?

Once an enclosing mmio-sram or MCUPM hardware block is added to MT6983
device trees, its reg range will overlap 0x0c0afdb0..0x0c0afdbf and
conflict on iomem_resource reservation (-EBUSY), as well as risk
page-granularity memory-attribute mismatches with write-combining SRAM.

Could this be described as a reserved child sub-node under an mmio-sram
parent (per Documentation/devicetree/bindings/sram/sram.yaml, with a
relative reg offset and registered child compatible) or as part of a
complete MCUPM/SRAM hardware block binding?

[ ... ]

> +examples:
> +  - |
> +    mcupm@c0afdb0 {
> +        compatible =3D "mediatek,mt6983-mcupm-timesync";
> +        reg =3D <0x0c0afdb0 0x10>;
> +    };

[Severity: Low]
Can the example use a generic device-class node name instead of
mcupm@c0afdb0?

Documentation/devicetree/bindings/writing-bindings.rst recommends generic
class names rather than vendor-specific block acronyms, and mcupm@c0afdb0
also claims the MCUPM block name for a 16-byte SRAM sub-region.

Depending on the hardware modeling, a standard name such as sram@... (or
a *-sram@... / *-sram-section@... child under mmio-sram per sram.yaml)
would fit better.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-scp-=
v1-0-c971ecd4f07f@yahoo.com?part=3D4
