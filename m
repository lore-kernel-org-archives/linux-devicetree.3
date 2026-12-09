Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816387;
	b=dQFGOWB59yX3X5AjzrGq12udu3Wgx27QsAz/RL88/t0yQ9qjgDvApRz1BxpP0TPXuOP5
	 tieGc2FHctiW1DvGTLACaE31TOKZPG30hIIaA5m7krjjZzUwxbp/ZrlM+Hs5ucQXRRVFs
	 P+fp8/0XDwRX7pmfa7q0xPS4xK2dAs9U4EKSY+4F0Zfxh+TR9GYcmqe2Rejoc4QZiwwzv
	 njb08pmbWl6DwjceAY4NRZ5lXaYJf0pn3HSZvEnVEqOUBzxUPKWyr2kxKa/S2pLF6iZPY
	 oD7azxRMOFZaUP2cVnDI/21UIYc15mr8Zd8lorw5zQp335As1tFjc67z9Q+/L64/YCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GAWo1cHB2///hZyzb4sAOjdw+Q8BGSxC+f4Gjgqv/EU=;
	b=RscZwpE0GOtLfn1VYmCewVdInRXuz0OwUKtNrrgjf4PZeCGct0OvJqkuJXEN0DGR0oJe
	 0HNnI+1738T/mJMl6W3Htko5NWqSbpiNZRVdiiUpHuwOz+8S4t6EVWlQjTx8vgfGVwtP2
	 QiqHNTBm5I6P26CqFO7T2hiN1mihe2VQHdTAFzjSE8LYDeFJAn2ZHd591Ej8rky9k+jm5
	 CfjPy9x9yktv2h26z1d7u5suY7oWVuJ0QhiKqzIIazuLcETKJ3PEeM03maIV362eABnlx
	 cMIxoiTDMH617tIPXRNsltO6BM7Fay3JChZdwBEBTcWZBK8SDOJl1cPvsmDiAeSJXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5T1so6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5FC606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5T1so6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC8A01F0092B;
	Wed,  9 Dec 2026 11:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816387;
	bh=GAWo1cHB2///hZyzb4sAOjdw+Q8BGSxC+f4Gjgqv/EU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W5T1so6K32dB956YgsXJQ3qHDXmAFVD20hdj1UXy4H/miuU/lZxBXqiEsRCZsD3xk
	 bPf3eKE2qVlk/YteQZ+fV4Z5MCaa4hq3JQT74jMI3RqYGp3WThvVUh5V7OnmXhUmwg
	 p5utOK0GCQxXz6rmKGim1QDu/aczwq370mVMhT9M+bqdVada3rZAuNCML4YwZ+dKq8
	 hgmFnANs+W7P+mZDwlvUbNdcpptz/j0NMY7j7SiWUj/PFlbEqK4OcMJin6LsjKkSuK
	 0kHoOh2Za7V35sgpFCdnrkhHMAODOGlpRtDNiBQZpkC/ES65KdNWolp3Z8AvhhZ/Rt
	 iCfrPas89ErPA==
Message-ID: <sashiko-outbox-258605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] arm64: dts: qcom: monaco: Add refgen supply for
 PCIe PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiang Yu" <qiang.yu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-3-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-3-5ec36ece6dc6@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 11:39:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: monaco: pcie1_phy mismatches refgen-supply
  schema rule
--

commit 4d3637eca6fec9a6f1ca4903ff7a92dfecc89b64
Author: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

arm64: dts: qcom: monaco: Add refgen supply for PCIe PHYs

This commit adds the refgen-supply property to both PCIe PHY nodes in
monaco.dtsi so the PHY driver can explicitly vote for the refgen regulator.

> diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/q=
com/monaco.dtsi
> index a4943cbcc96c7..d09ca1c3caa59 100644
> --- a/arch/arm64/boot/dts/qcom/monaco.dtsi
> +++ b/arch/arm64/boot/dts/qcom/monaco.dtsi

[ ... ]

> @@ -2681,6 +2683,8 @@ pcie1_phy: phy@1c14000 {
> =20
>  			#phy-cells =3D <0>;
> =20
> +			refgen-supply =3D <&refgen>;
> +
>  			status =3D "disabled";
>  		};

[Severity: Low]
Does pcie1_phy match the refgen-supply schema requirement added earlier in
this series?

pcie1_phy only declares "qcom,sa8775p-qmp-gen4x4-pcie-phy", whereas commit
"dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add vdda-refgen and refgen
supply properties" requires refgen-supply for
"qcom,qcs8300-qmp-gen4x4-pcie-phy" (also missing from its compatible enum).

As a result, dtbs_check never enforces refgen-supply on pcie1_phy and that
binding rule is dead schema.  Adding "qcom,qcs8300-qmp-gen4x4-pcie-phy"
(with "qcom,sa8775p-qmp-gen4x4-pcie-phy" as fallback) to the binding and
using it on pcie1_phy would align them without affecting SA8775p.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-8300_8775_=
refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com?part=3D3
