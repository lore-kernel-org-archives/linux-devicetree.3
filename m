Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816816;
	b=mDnSpE9XQa7UKUV5Q8pF812ajw/6oyhuaWYc7nkTrrQi3ElDCVLm67dq3r2jDHH5bF56
	 2hRrb8WE5XQUaeRfUmXEDherWVE7LNb+ovliYSD0qwPn31GYXGM01iK33r/95nIgWgrUO
	 rDVjLNnmEquB2NbqDD5yybOhgI3VDx5t40WTV10N5GGdyWTzXJUveghy1i7OSCYwWCNHG
	 K/dXPVm55VtmPexgcY0y693ey1kDxfTsI4drhKuRk/9tRPJkzJznIAi4hz5gzvfAv3+7l
	 nh7APMDB8E1yZUCIFwDkBfb8undaKhtG/5p5a0HPkOPoZtk5pjfrxvTEtkmeRSiszoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VTOUpYtGbEylX/HmBb7HsyAL5svRNjd88q+xyz98vwI=;
	b=ezLPI0a7besQ47pUMle/+lbl6b33y5AKw3IpoCe1O2RFe2Ahm592rQPAdQLAy9ntEFbP
	 KcPnWHNSl8vWwp0CgB6ceBirc9jawqCHszlKKE8eoPzV8o/APJbuAR+Z+LKeNtIUbt4ci
	 4j+LG17l2os8TrVXMBHnp7TPPjB1ODdkwAoVCnmGre2Q2YAlT9pBCrqra8+laDp78D8zl
	 PFA/i5nMlfNPecAyHQSrtGikUtqm9BgjC7qA/IgQjVbypQUXIbVAQQ9g4msKEfhpcGhBp
	 ALqIWoRRoz4m0fhZ7X6ml2mHynd9bfjUeEePlQm+PoKaIDpouEB07Ytor4E3SZQ6pzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKpS77JV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025D0606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKpS77JV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE221F0092B;
	Wed,  9 Dec 2026 11:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816815;
	bh=VTOUpYtGbEylX/HmBb7HsyAL5svRNjd88q+xyz98vwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dKpS77JVc/qr5NFUtmR1zXalR29vDoKRETPbQN3UG8qabRu4Pc07p4MIzizy0Hlw9
	 ezUVvf9ZNM4lhR51P9eHc8+2Im6UtXOkdpcZd4A7mte10YPRduhRWA1HU8zaILufl7
	 LJMhSiT5JA++t64FLurkN1JI8+Sbc0KIxi9HsEjnkQ1ML0Hql2EctIaFZeQtNpyM1M
	 GlouCO54qNSJLTmxhsq+AWYPmJzze49QRuuMi6LCfUbDjpfMgHFbvGH36ZiAk2/Xeq
	 DfwY0rzf/cp+80iU6P8i7kTqCT2MMp0TttUoJ1HGv4xqYGspSipJxJv0254DJoGtwO
	 +7tUB8c+Rrb3w==
Message-ID: <sashiko-outbox-258627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] riscv: dts: spacemit: sort K1/K3 pinctrl configs
 alphabetically
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chunyan Zhang" <chunyan.zhang@linux.spacemit.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209113116.1460442-1-chunyan.zhang@linux.spacemit.com>
References: <20261209113116.1460442-1-chunyan.zhang@linux.spacemit.com>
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
Date: Wed, 09 Dec 2026 11:46:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] riscv: dts: spacemit: k3-pinctrl.dtsi gmac nodes remain unsorted
--

commit d607a13b4e131a3071d64310d5476366d23b92a4
Author: Chunyan Zhang <chunyan.zhang@linux.spacemit.com>

riscv: dts: spacemit: sort K1/K3 pinctrl configs alphabetically

This commit reorders pin configuration nodes in the SpacemiT K1 and K3
pinctrl dtsi files into alphabetical order.

> diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/bo=
ot/dts/spacemit/k3-pinctrl.dtsi
> index cb4f4f4e33aff..daa7cedeb5c30 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> @@ -123,6 +123,50 @@ i2c8-pins {
>  		};
>  	};
>
> +	mmc1_cfg: mmc1-cfg {

[Severity: Low]
Should the gmac0 and gmac1 pin configuration nodes in k3-pinctrl.dtsi also
be sorted here?

In k3-pinctrl.dtsi, gmac0-rgmii-0-cfg still precedes gmac0-phy-0-cfg, and
gmac1-rgmii-0-cfg still precedes gmac1-phy-0-cfg, leaving the file only
partially sorted alphabetically.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209113116.1460=
442-1-chunyan.zhang@linux.spacemit.com?part=3D1
