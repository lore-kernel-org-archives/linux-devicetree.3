Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310057;
	b=5nQKP4Hri8xmsnFVyxFbJX7dAeWaBey33/Cp0efrOpZYepyOyjxsDycc3Zwr/gQFI+Zd
	 Yj5LoU3JKucLqq/AYMFqHNtvq+yBG3LM26AJY2lYPQdmCQ1iuaxbUHhs/dF1K1C06i5hK
	 OUmlqu28sNnWY6m+tAau0ZaAUQf9oCu2xGAaSNqUngzikmGifCVlppLDjLr7hqSgZAmbx
	 sbXlrubF3y7cSgHaUU/rHhNallm7c30t9yzAZGB14tfa5M4nmO9ePAecJz0oiLzDF2CY5
	 T36OEDfGehG9Q20bnMtvvHSDO5AtBKftkjDFqUZ5kDEieTHXXDmXo87wKOkQspiLx1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8T7DIVQxGZHBlmhTZ6jdYdSDDi4yzCY2WRkESCr49zs=;
	b=j7IB+ekWgA1foSQmXQdXe1eZ//T7WnPkg2iEz9jsiKUs2kr8HXGQWgR1XhXWmHmjQkzZ
	 LnC0290JUaWllSHg5Q23IpskulqiMXMUvcB03sXD+6Zr0mTrh4NCU9THSH3KXt2ViLnuW
	 H+QnS8EFe/P7f5G6URwwrXblqcBydW/kzwbeh7D5lOYN/rse0JsZpg7gHKSbmNjSLUVxq
	 fn+W+/vYa87cbYDuq9MrVTwVDGDBcGLnhcY7n2+faflEhxa8Jv2owTuTHuBe7SeN+5bmI
	 OnaoIDoeK3rDAEqRv45dtsfrosnA6aGIYBnNwPhYBzGz5r4rg9bkdqsskIpRnnlBAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wsc+01cP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C43606A680
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wsc+01cP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F371F00893;
	Thu,  3 Dec 2026 15:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310057;
	bh=8T7DIVQxGZHBlmhTZ6jdYdSDDi4yzCY2WRkESCr49zs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wsc+01cP/Zwg7xVczDoyWKGgujjJbLFIZpvUkWlI8oJzJwrsT9tXVGbKdr2Uop9fd
	 GGQqN1642G1xPlEnBuzVIZOZPT/rLH2iNH42WjPfguWZloUehfDVjxsWApN3tU1fCp
	 uBULmBtyoxoOamXp07rS8t0pKIwLUKXKaEejbpfHUcmZyTsAyDGng3oNyHSM4UL/VC
	 PtouqummMvu+Fe1+T3YaJXDOmZnzbomP36WqnqV0GwnZQbkuoVVXQ/86Uv0Z7jiNQg
	 a5rFHeVDr8TmRfRB8inKXcq7CIhU/gNorp23Okx69X2uZE1dkoBu2mGpzPICCC/GCw
	 bfmLipwTi11Cw==
Message-ID: <sashiko-outbox-248047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/4] dt-bindings: arm: novatek: Document NT9856x
 platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Evan Zane" <evan.zean@fastmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <ade0bc6e6a5044c79871dfe9ba62ab402fa6b41f.1796308246.git.evan.zean@fastmail.com>
References: <cover.1796308246.git.evan.zean@fastmail.com>
 <ade0bc6e6a5044c79871dfe9ba62ab402fa6b41f.1796308246.git.evan.zean@fastmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:00:56 +0000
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
- [Medium] dt-bindings: arm: novatek: bare SoC compatibles without board
  compatibles
--

commit b7d48b07f62816395302d4c9dd89b2f9a359218b
Author: Evan Zane <evan.zean@fastmail.com>

dt-bindings: arm: novatek: Document NT9856x platforms

This commit adds the initial Devicetree platform binding for Novatek NT9856x
ARM SoCs and a corresponding MAINTAINERS entry.

> diff --git a/Documentation/devicetree/bindings/arm/novatek.yaml b/Documen=
tation/devicetree/bindings/arm/novatek.yaml
> new file mode 100644
> index 0000000000000..17c7bd69be907
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/arm/novatek.yaml
> @@ -0,0 +1,32 @@

[ ... ]

> +properties:
> +  $nodename:
> +    const: '/'
> +
> +  compatible:
> +    oneOf:
> +      - enum:
> +          - novatek,nt98560
> +          - novatek,nt98562
> +      - items:
> +          - const: novatek,nt98566-evb-2v3
> +          - const: novatek,nt98566

[Severity: Medium]
Should novatek,nt98560 and novatek,nt98562 be allowed as bare root-node
compatibles without a board compatible?

For a new ARM platform, the root node describes a board and should list a
board compatible followed by the SoC compatible.  Since dtschema expands a
bare enum to a single-element array, this accepts standalone SoC compatibles
and makes dtbs_check reject board-plus-SoC compatible lists for these SoCs.

Either pair novatek,nt98560 and novatek,nt98562 with concrete board
compatibles using items lists, or omit them from novatek.yaml until boards
using those SoCs are added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796308246.gi=
t.evan.zean@fastmail.com?part=3D1
