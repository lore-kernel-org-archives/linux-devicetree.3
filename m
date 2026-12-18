Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583825;
	b=NeBSVDG4M9rjgEMth4Yo9xIsYafsfhS801fXu1y6+HBCCUQDopv45d3gce7ajAm0ABph
	 FDcHKuPY8u8GfPcjEecM5bEFUkn/SeZIAws0B81A20y9U1LlmroIZzF8JbAYhClsoXIDN
	 hizkdRnvYOyNHSmPxDnUHBe0JVD2X1pxqzuve/TEsK//dhIU9Zt1BwrNeARpAhHCgWgWY
	 Xrmsbfr6iBoFw+9fziVPwZtUuN3YcsxjV5h6ftE4Xt9pZ5VSSpmoXniyg3GOg5PebL/sQ
	 aFJ9AC09OK7uo+xUyXQxP+pmRwJ5c5jzGaMC/tbUX5VP1D3kT2yy7x0pCcCXrATJWYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OqvgL030MFz/6DDQeT/Eqv3A6+2vcpO8kM4X2lJa8JE=;
	b=N9wuifoCcVYkVxgsujiIRZRPgQXvKq8e15/mM/hWWMhVUhA3+bnH6ssV6M7cTnPWnAVL
	 fNdWqXpA+kYqtrx8TNxvGjX1/8zITNdtx6FUJNyZoTzbheR36pCBZ+MGcIK4ub0H8qI0F
	 jemIJAvANZImUdWletXzAjTRbQCmv73on83aov1FET01pnykq2uRphQcsKBv4is5DhefA
	 ObmImR3FnIgjqjCSDXn4wKyXYShVV5CmSE4WUQGSVz7xNsWWvpbAyeB/yvBe9r+ZzJZ+e
	 xFzRrxxZRL0zOiS6HwpqTS/Ph6MLum5aaa7fpFc7Spv5Zox5is0efQDxFYg8yk3XBYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TeCi/ZZm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C20606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeCi/ZZm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA82A1F000D9;
	Fri, 18 Dec 2026 08:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583825;
	bh=OqvgL030MFz/6DDQeT/Eqv3A6+2vcpO8kM4X2lJa8JE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TeCi/ZZmX7tLHnsrRH0TWlWMmKHiqqIMI5ctsmNc9FL6DDDYZD853JJVosnbASBHI
	 bnO/+2ywHRSouBkjgeTmRM5XlFQ4TR9rQJTC0C921BdVkgvD/+lofIfrekxoIkt+5z
	 dBuzLlHG5RvFa+M3IntvESmLfEKRTlKiChJvUvO6XsiUuJllSSFsH5Fl4PNziu4E2w
	 7fNKxYxKm8CDzid0buaz2MXYxvWpzJTzyfk67e3ZVkG8hkRZpTSDWvv75g7jTyoGe5
	 eFQP+B/xhDs/WoQMqN88jxEwLltqec8CQbFoeCS5AcCehA5vFopHj1uigIlx4pp9Dn
	 hnBjTgk3NenVg==
Message-ID: <sashiko-outbox-277039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v31 1/4] dt-bindings: net: Document Motorcomm
 YT8824 PHY package
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217084954.2475807-2-kyle.switch@motor-comm.com>
References: <20261217084954.2475807-1-kyle.switch@motor-comm.com>
 <20261217084954.2475807-2-kyle.switch@motor-comm.com>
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
Date: Fri, 18 Dec 2026 08:50:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MAINTAINERS: adding co-maintainer to MOTORCOMM PHY DRIVER
  without Acked-by
--

commit e07f2675813643537c29b8a45bf7d0c6e6a50eb9
Author: Kyle Switch <kyle.switch@motor-comm.com>

dt-bindings: net: Document Motorcomm YT8824 PHY package

This commit adds the DT binding for the Motorcomm YT8824 Ethernet PHY
package and updates the MOTORCOMM PHY DRIVER entry in MAINTAINERS to add
the new binding and a new maintainer.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index cdbc1350ce8ca..9e066c3f18131 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -18940,8 +18940,10 @@ F:	drivers/net/ethernet/stmicro/stmmac/dwmac-mot=
orcomm.c
>
>  MOTORCOMM PHY DRIVER
>  M:	Frank <Frank.Sae@motor-comm.com>
> +M:	Kyle Switch <kyle.switch@motor-comm.com>
>  L:	netdev@vger.kernel.org
>  S:	Maintained
> +F:	Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml
>  F:	Documentation/devicetree/bindings/net/motorcomm,yt8xxx.yaml
>  F:	drivers/net/phy/motorcomm.c

[Severity: Low]
Should adding Kyle Switch as a co-maintainer to the MOTORCOMM PHY DRIVER
entry have an Acked-by from Frank?

This entry covers existing files (drivers/net/phy/motorcomm.c and
motorcomm,yt8xxx.yaml) that Frank actively maintains, as in commit
38150a87d4fc ("net: phy: motorcomm: add YT8831 2.5G PHY basic support").
Per Documentation/process/maintainer-netdev.rst, being listed in
MAINTAINERS also grants netdev pw-bot patch-management permissions over
all files in the section.

Consider obtaining an explicit Acked-by from Frank for this change, or
splitting the M: addition into a separate patch acked by Frank.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217084954.2475=
807-1-kyle.switch@motor-comm.com?part=3D1
