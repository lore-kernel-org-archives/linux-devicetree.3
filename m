Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577819;
	b=fnjV883GvE8vwB/0lJ2ltbFCtnpz6aTWzU0D65+9smNMb0MNhe6YJATH4hHdAP+xiLv6
	 LHrrGjAMDKN6iB9NBZqQJ6OB+oRDaP9TMS4xY60Vzjp/yuWkMNG0HjHsaKKWtJI/yEtNx
	 M0YoTh5TKTU/kWO4YbLtZrD85GtbVaeZ29/V+57MgpFcoxCcplMioLi5IffsCGaGIFriO
	 MMUq5WlnWWB6gdXXbWLMq/Da6VTB29GWWlBX74QnzhfWe0Z3ku31Qnriv1I8vTlB3PXyG
	 6QcF13ogA4yehDRVxbZk+xiw1aRERbTw4nwvYQ3zFXR+MWhUEIYNbfoCAwf0HhvpT/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LregdppFrnk0vfXBhSSmVgztWYmrxKfJN6SJC/F/UhQ=;
	b=FCtlEyeNe+FM8iLomgptHDv9lAchWOwoJXQnG2YtsRmOXRBIuOL+NreKfIdqAwUyuLUJ
	 nQy05dGdowgkFq6mnhe82++Xx/uy5zxe5VwdHMFj+vLHoGQcM++9OcO4oYUXxXMT+fuST
	 RI++edbzBl9bHTp8EXNB4XlxcINh/llAWvXL8GV4aWlwh8Y4zrMNTCfRTcdbvV2gkVfA+
	 /OvdBtbPvo779PHjb6ujx7EDCiRIiBJhfBAXkZ1IIbZtGSSmw7fBmDj50/fuL4OMalRbO
	 MZE+D4lawk816+Txznf9/9X/WUNRiJN0XBizExwkVRbCuGjbEKAJc3WCLQpXMBhlt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hk/NMxPy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57B4606A32F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hk/NMxPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6628B1F00A10;
	Sun,  6 Dec 2026 17:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577819;
	bh=LregdppFrnk0vfXBhSSmVgztWYmrxKfJN6SJC/F/UhQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hk/NMxPyfW8gitZXOJPGAqMCsgD6q1onZ/6yXfTuJMH5KU/OFaj00xP6Cip8zNVSg
	 8VvSD2NAa+vGTdc2BTwCXLmLepBiT3ho/nzlkJkoR/ss14gHx9Ihoz7ip0k58qWP9o
	 U9C1BFQkBHcqnpcfG1NN9/Pn9idZ9S1Fbg+cM6z2uMdS3Ab+1Pbir2zbangsiCpMuh
	 hal4RXnousDL7pQGGGjJ/ffgE1uuaeyfIX3CUv0ouU4k8clJSixkKTyXIBA95lgUNF
	 W/F9ldX6M7sIieDGfuoVWeaUtnu5zM4sudyedLUtfbzat+3LXYSq8oEtIu8G7CzGy9
	 bJ5cy3nDDARdQ==
Message-ID: <sashiko-outbox-252643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 12/13] dt-bindings: net: mediatek,net: add
 ralink,rt3050-eth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205172152.3142989-13-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
 <20261205172152.3142989-13-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:23:39 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: mediatek,net: missing SoC-specific compatibles for
  RT305x/RT3352
- [Low] dt-bindings: net: mediatek,net: ralink block allows sram,
  infracfg, wed-pcie
--

commit 8c2e9507b5dfe390d0cd20cf498fe42db717e45b
Author: Ho Jie Feng <hjf3108@gmail.com>

dt-bindings: net: mediatek,net: add ralink,rt3050-eth

This commit adds the ralink,rt3050-eth compatible string to the MediaTek
Ethernet DT binding and includes it in the Ralink allOf constraint blocks.

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Do=
cumentation/devicetree/bindings/net/mediatek,net.yaml
> index 97eb4229dec8a..ff228da5584d1 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -26,6 +26,7 @@ properties:
>        - mediatek,mt7986-eth
>        - mediatek,mt7988-eth
>        - ralink,rt2880-eth
> +      - ralink,rt3050-eth
>        - ralink,rt3883-eth
>        - ralink,rt5350-eth

[Severity: Low]
Should RT3052, RT3350, and RT3352 also have SoC-specific compatibles with
ralink,rt3050-eth as a fallback?

Adding ralink,rt3050-eth to a plain single-string enum prevents DTS files
for those SoCs from declaring a SoC-specific compatible (as recommended in
Documentation/devicetree/bindings/writing-bindings.rst), which makes it
impossible to handle SoC-specific quirks later without breaking DT ABI.

Other Ralink bindings such as mediatek,mtmips-sysc.yaml already distinguish
RT3050, RT3052, and RT3352, and the allOf rules here already use contains:,
so allowing a fallback list via oneOf/items would fit cleanly.

[ ... ]

> @@ -479,6 +481,7 @@ allOf:
>            contains:
>              enum:
>                - ralink,rt2880-eth
> +              - ralink,rt3050-eth
>                - ralink,rt3883-eth
>                - ralink,rt5350-eth
>      then:

[Severity: Low]
Should this Ralink allOf block also disallow sram, mediatek,infracfg, and
mediatek,wed-pcie?

The other SoC blocks in mediatek,net.yaml (such as mediatek,mt7621-eth)
explicitly set those properties to false when unsupported, whereas omitting
them here lets dtbs_check silently accept them on ralink,rt3050-eth nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205172152.3142=
989-1-hjf3108@gmail.com?part=3D12
