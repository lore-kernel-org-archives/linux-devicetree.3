Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510755;
	b=kZCQpeBBW9Zhc0M6SJIR8FWZL2f5+xi6xkzDROX+FMJAYJXok+Xo3Bc8mwCN7BZeNUj7
	 y6jZ2MHC9AEw0SkMhgjt2QHQvbkUtN4SFzcOt+guM/wjCm5p1q+u57H7EogFkMxU9zTVM
	 OOwWe1DobFDoye8qJkH33TwSGCM1AsiOa18UzLegYJBEassv0BI9LLLWBF4zpqIxLIkHo
	 wkfzteeGf3I212QVE7OvuJLSq5KSeACGBqENHBTr95Bh4HqQ0b+vi99Y41OpOd3Zmau79
	 acG/RfVdvNDz6zwB2YCVVKCclRiz/Ob80p7QS9go+OqsEAxLpe+yd1oZIPnuT4qDnxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PjvCkfzIyIZpbgKyjUDkjuxBdTgOhgjv4XvMluSQyLs=;
	b=l2goV0Gh76DrGmDx9cYR2sptDQ7Dr0NUNUzjrJsPyZO4UuaMa8twV2bO3jrXJ6UEi7AS
	 M0wUi2ac+pTpUO0eG+V2sAqQGu4An0gz/dpdDOEk46utVbO6C/XgIkpPBHZ6FUklRPYTr
	 qAn4fyTTdOT7h6j8emHRKGnlmxvee3ENymQE4G05vbNwzmt+CFWhA0pkYOEAUy2SDuIJW
	 MoMfkbNDfYRr9vyfYCvycd54a5GMkudLBwwoA8d10dvljMgNMEiKR1JI1GX9efwm1dXDb
	 rN5Wojj9J7zFvHCzIvrsg/KO2ilrcGjYp82eT++WDiuICLldaCUzP5GHbgQtS37m/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVUgWE5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129A2606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVUgWE5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EFBC1F00936;
	Thu, 17 Dec 2026 12:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510754;
	bh=PjvCkfzIyIZpbgKyjUDkjuxBdTgOhgjv4XvMluSQyLs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CVUgWE5O19XvorZln49xyz4C1r+is0j18QvRiV/tS0T95l0H7Y3BfF15DV2XlAZUk
	 BaVm1OiSOB1Haej1WcHwAVDf0y88szkGlcvx16BbwNPpUXzBg/Zl/gLeGoR3UlFXNj
	 7a0esK/tUiD1QOx31ugMym32r9mJJbho/ac3yAnMNsSF/LvXk+LWBr5H7FEUJO8Xig
	 23+UTpU8OmsDQXjlF+emYopvuA/D4T3hGcQUm8wd/6eyYJr38VeIiZzZmHT/m8rw36
	 +F58QsKB6iN0VDh2MRi0maM5zFA+27GhHvMtHOaNQ/tYQfLe5m7L04xvKIX96basPj
	 p3uYSdgh7UlCw==
Message-ID: <sashiko-outbox-275228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] dt-bindings: media: i2c: Add
 vision-components,mipi-module-controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Leitner" <richard.leitner@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217-vc-mipi-ctrl-v3-2-f3ae3b8cf5ff@linux.dev>
References: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
 <20261217-vc-mipi-ctrl-v3-2-f3ae3b8cf5ff@linux.dev>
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
Date: Thu, 17 Dec 2026 12:32:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: media: i2c: generic-only compatible omits
  specific module IDs
--

commit 687e65355f991741b8d1860a45f0ee2632ab2f83
Author: Richard Leitner <richard.leitner@linux.dev>

dt-bindings: media: i2c: Add vision-components,mipi-module-controller

This commit adds the Devicetree binding schema and MAINTAINERS entry for
the Vision Components MIPI camera module controller.

> diff --git a/Documentation/devicetree/bindings/media/i2c/vision-component=
s,mipi-module-controller.yaml b/Documentation/devicetree/bindings/media/i2c=
/vision-components,mipi-module-controller.yaml
> new file mode 100644
> index 0000000000000..80c5cf346f450
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-=
module-controller.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: vision-components,mipi-module-controller

[Severity: Medium]
As reported by Krzysztof Kozlowski on v1 [1], should compatible include
module- or sensor-specific strings rather than only the generic
vision-components,mipi-module-controller?

Documentation/devicetree/bindings/writing-bindings.rst requires specific
compatibles, with a generic fallback when devices share a programming
interface.  A generic-only compatible leaves deployed DTBs unable to
distinguish module variants if hardware or FPGA differences arise later.

[1] https://lore.kernel.org/r/20260916-daft-relaxed-mouse-9bfaf4@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-vc-mipi-ct=
rl-v3-0-f3ae3b8cf5ff@linux.dev?part=3D2
