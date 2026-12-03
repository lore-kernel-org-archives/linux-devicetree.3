Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295881;
	b=p31Eb+TWNKccj5liQBOLyql9YGBSdxd5G3h+oU0fbOa2eSyK5e9sNsFNU0kLGHZ82VMK
	 f6t0p03k3iB+W/7EFHpqoxixJ3JAQ8ItlCyrFkwZYtLwap0fgNB7j/IPZr73cEbDU2wR3
	 dpVeNDJe/89jKGKnxg5AyhkG6TkjlZyp5E2sthz7OpRPJxu/I+jAsxSBDsHkJcnG7Vxe4
	 DCX69/R6cHHlkvEWxELx/Y5EGih6rrycuujn//lzg0xgyjUzfne5M69aOYol0Fy/QtvX6
	 HG1ysD06oUuqrEWjV2qdQe8gNbI+qxUtU12NweF+URV5tKJLRMcQM5coKfWmf9gTthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rA04OpjY7NmBu7QguuJsaf5H6xS3AMkrtfcBM2+SLbY=;
	b=O0sXdFoolfOazc/YnP/Z9AYstxYLPv/saBibJou40p99zIOda/DwPbHMhQf2ZVMCjtpu
	 SjTGAMAmcIEM7uuZP73jEBzNIog0f6OABI3ps66uqOfGJK+fifBVFIzdCJvdz5NrPYsos
	 ncvkH8OjBA5A1EStwhk9Qn89t+l8dLZbdN5O3LdiKDQAhX5hbn+CgQNEvdI5ZVRd/QeAy
	 BMcwJVr1NAmEZi/ck0+NbNwQaDaNmHssu2i4CshEGmjg4lRn1Yrqltb23spoHZJU71LD/
	 cARYm0WRsAgZP9ezbixpvAIInABYTU4LPolgVuQqgG981vF2ILR8zWW+DqNP//W7Qfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EINSsdXB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B208606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 11:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EINSsdXB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210D61F000C1;
	Thu,  3 Dec 2026 11:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295881;
	bh=rA04OpjY7NmBu7QguuJsaf5H6xS3AMkrtfcBM2+SLbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EINSsdXBNad0laMhW6mU1Zso/dQ1XY5rGbk/+jInf02g/zzthGRBtV4a9dnLoQJMa
	 BkwHyDyrfpGQc6HGNrfi3NGlHM04U31GVlZQAswQdgQrswcYoMsFPxmNJswNRuRUdF
	 RYTKG4bRxy048OoBntIf9/uLUWMbpTDb0cZR50+EBxfnN55kwTcq0OrNzcQsamNGlH
	 TIJ4lR1FAV0xFd9y7coRc6PCEvmZCoY+cgHQwRNb6pa8xRRfi68OtkO17K06h7UAf4
	 RArhJMk+D6GKat2TP/j6l6KVNDr6HmWdtiEWs2rhCWGgM/R3Cc1A0HqW5GcTszJ7iD
	 WrMiUt9BCbP9g==
Message-ID: <sashiko-outbox-247641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203104915.231202-2-gary.yang@cixtech.com>
References: <20261203104915.231202-1-gary.yang@cixtech.com>
 <20261203104915.231202-2-gary.yang@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 11:04:40 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: cix,sky1-usbdp-phy omits x4 PHY reference
  clock
--

commit 0e3779bcf0200a489641a559231045c35b6b9e3a
Author: Gary Yang <gary.yang@cixtech.com>

dt-bindings: phy: add CIX Sky1 USB/DP combo PHY

This commit adds the Devicetree binding schema for the CIX Sky1 USB/DP
combo PHY, describing its registers, clock, resets, Type-C switch
properties, S5 syscon reference, and OF graph ports.

> diff --git a/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yam=
l b/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
> new file mode 100644
> index 0000000000000..0dd518768f339
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
> @@ -0,0 +1,148 @@

[ ... ]

> +  clocks:
> +    maxItems: 1
> +    description: PHY APB clock.

[Severity: Medium]
Should clocks also describe the per-instance x4 PHY reference clock along
with clock-names?

include/dt-bindings/clock/cix,sky1.h defines four x4 reference clocks
(CLK_TREE_USB3C_DRD_PHY_x4_REF and CLK_TREE_USB3C_H0..H2_PHY_x4_REF)
matching the four USB/DP combo PHY instances alongside their
CLK_TREE_USB3C_*_PHY3_GATE APB clocks.

Because clocks is capped at maxItems: 1 with no clock-names property and
additionalProperties: false, DTS nodes cannot describe this reference
clock.  If a driver later needs to control or query the reference clock
rate, expanding an unnamed single-clock binding will complicate DT ABI.

If CLK_TREE_USB3C_*_PHY_x4_REF feeds this PHY block, listing both clocks
with clock-names now avoids that ABI break; otherwise it would help to
document why it is omitted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203104915.2312=
02-1-gary.yang@cixtech.com?part=3D1
