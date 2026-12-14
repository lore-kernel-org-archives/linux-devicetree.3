Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254245;
	b=a/yu1Wfv3oK6SyTQ4ngE3udtJZKIeziXPCLG3KhoK+jrOP1diwKjcPf4199wkyaVD5E/
	 pZTCC3u/ws5PtPCubIGSMBJchVtjxNS0DQ/+WtSFGBmIDHT0TNte40ieGcfd0IC7F4NIs
	 dsd4hSHDQvGutQUieRXxKSdEVLyjx/s7xvhE4xqjhYyx4tVLMzjUyNbV62KppMv/LZ5ca
	 w6DIZkCQlE+wjs7P3CxpbKgAoGI3KNsENNxlXvYBsdcuFzPTuDQGHCixs7lvjENi8dsox
	 aVcgPSLW48LUpvoBP8ji+pyeXDNGSDjMTyKbn/W2J246Npt/I4tQhYCcvWsrLmCY8JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254245;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Sm+4FE2T9i36XA3Xvk1ZXK16H1tQBeHt5+wD1L0VT0=;
	b=kZC5sMlr4Y400TpIB3jBdtZZtAWEhr3+mT9wDLp2yP4mENjchtfxFPxNjwTV4f206lIn
	 QIBEKf1ALSiXUm3INEvREmMdI47iKIl1/tq3oxpOiFS3gY/q5CMSZnw8jMc9ia9/Ccr+n
	 nwVM06/kaQ3yECPdAyliDsoqfL93gOoxCPaxSU8B4Mff+0N399hxoJmoycpCxOSbaRn6y
	 DofhzToZTlxd4zI81bb3w7PCtyW0XqIidbVW1ZgIXcFBjansq4i/LPkXMag90QbjC9rJp
	 zlDIvPeJD2w1QMmmYCraRANQiIAEI5giQtedtL8BlMHluHB8PVSphALkElbqBS2LPPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mWFi/hAy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687EC606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWFi/hAy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7E981F00936;
	Mon, 14 Dec 2026 13:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254245;
	bh=9Sm+4FE2T9i36XA3Xvk1ZXK16H1tQBeHt5+wD1L0VT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mWFi/hAyLH+uWuRnOG0KpuZ1zTCJaWStFpPY9Bi1s9zHJ8o2q6A7C5j9NKp7ON75E
	 Nm8ixbwzRXD5ZI//qvHIzezWmvpccr0Cxj9FNttA/VKtehtPrM8Umh/zyteRvgb6SF
	 AkjMhUaXGnd6YMsshXQ+VDjdmXMcFf2FBT8FyeMxwHohhGit/d0TGIVdHSyws76XJA
	 WjgcF42hg5GQ8Yxx1SfUdLH1TQlrWHkgdZLodM4IL45eU84HjI3xcTr1+g04yNYV/u
	 YnGhIB/xrwDS2tykJw3WObmB312OXwWEcIdPdJ7Uqv7Iypdyn8P1WIiosqSJPDjQLT
	 7KiuVNfvwrrBg==
Message-ID: <sashiko-outbox-268571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] dt-bindings: remoteproc: qcom: Add Glymur OOBMSS
 PAS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anvesh Jain P" <anvesh.p@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-oob-support-glymur-v5-1-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
 <20261214-oob-support-glymur-v5-1-7099b03ecc9b@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 13:17:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: remoteproc: interrupts listed before clocks in
  property order
--

commit cf78b951e1f6a0a5ff09a411b7d310ddcf1c0bac
Author: Anvesh Jain P <anvesh.p@oss.qualcomm.com>

dt-bindings: remoteproc: qcom: Add Glymur OOBMSS PAS

This commit adds the Device Tree binding schema for the Qualcomm Glymur
Out-of-Band Management Subsystem (OOBMSS) PAS remoteproc node.

> diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oob=
mss-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oob=
mss-pas.yaml
> new file mode 100644
> index 0000000000000..3aa96d2262f12
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas=
.yaml
> @@ -0,0 +1,154 @@

[ ... ]

> +  interrupts:
> +    items:
> +      - description: Watchdog interrupt
> +      - description: Fatal interrupt
> +      - description: Ready interrupt
> +      - description: Handover interrupt
> +      - description: Stop acknowledge interrupt
> +      - description: Pong interrupt
> +
> +  interrupt-names:
> +    items:
> +      - const: wdog
> +      - const: fatal
> +      - const: ready
> +      - const: handover
> +      - const: stop-ack
> +      - const: pong
> +
> +  clocks:
> +    items:
> +      - description: XO clock
> +
> +  clock-names:
> +    items:
> +      - const: xo

[ ... ]

> +        interrupts-extended =3D <&intc GIC_SPI 86 IRQ_TYPE_EDGE_RISING>,
> +                              <&smp2p_oobmss_in 0 IRQ_TYPE_EDGE_RISING>,
> +                              <&smp2p_oobmss_in 1 IRQ_TYPE_EDGE_RISING>,
> +                              <&smp2p_oobmss_in 2 IRQ_TYPE_EDGE_RISING>,
> +                              <&smp2p_oobmss_in 3 IRQ_TYPE_EDGE_RISING>,
> +                              <&smp2p_oobmss_in 9 IRQ_TYPE_EDGE_RISING>;
> +        interrupt-names =3D "wdog", "fatal", "ready", "handover", "stop-=
ack", "pong";
> +
> +        clocks =3D <&rpmhcc RPMH_CXO_CLK>;
> +        clock-names =3D "xo";

[Severity: Low]
Should clocks and clock-names be ordered before interrupts and
interrupt-names in both the properties block and the remoteproc@1f000000
example node?

The canonical DT binding property order places clocks and clock-names
ahead of interrupts (or interrupts-extended) and interrupt-names, before
power-domains and power-domain-names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-oob-suppor=
t-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com?part=3D1
