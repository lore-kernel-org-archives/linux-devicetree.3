Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673595;
	b=aVWs1UP7EZAbPKZvsA8JCGtlTGguj9BXlg7yydCeKOU4XwSYNhmMeH88CX9FLATektY0
	 /wIQ12bshgiiQEKjwDQaE5sg7NzZwY2DLW9/qGHX5MtQNyiFP/6JHAX6f0rxeBSPdJez1
	 s6vhcD0r4qkTVzf9qfSyTta3I60vzUzr++mOKjroTN/cwsFlO/z7tM0iZ/I9lcDYKGOl1
	 8kz6fa4QMs1hZevUOupAKiu5FLtaxxOLNlRBbUdoA6QoT7/vtZIXdyDQ+LTaHel1Ept9q
	 zeAkulhWkADloU/mIqDKYCkURXCMeYJxJ93IBi4lLVgiPwimo95eOQwxyr/uF8OZKEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673595;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nfT9udSJTn0m0JESQAT2AGd+WLYHc9XjgpKXbFWp4Iw=;
	b=rsnrYIM2I2plj2ZBRI6eJoOIFbWCIsFLqUXb7DREzLqL0gWARwiVTDKlDaTDqbBKzvz6
	 pOpm80/e4Q5XDxkDUb4ZtRbAxhHYMUyUVAaAKkvm5ymMN9DxjmynAoCQ58r/nuSSdHA8e
	 pS2jJDw2A+VBw42tPW5AcxRluZKAbteYCNsEu3onIE0kqEzmFRLOKLQn0s1uNtuwv78G0
	 rvaCZHbquWA5JgMryDj/zB7f78fUnUYGK5kO1STEJgq/wS4XmdIdIq1uw8I+4YRVrh6bW
	 WocerVgnk1Ve0udooYmy40l1LjJUllh7yLgDtfgrX+2G+MgocmibxPQdUsRVjK0qjZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1wwXShO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E18F606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1wwXShO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648961F000D9;
	Sat, 19 Dec 2026 09:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673594;
	bh=nfT9udSJTn0m0JESQAT2AGd+WLYHc9XjgpKXbFWp4Iw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W1wwXShOnc4/0PiQMb4kbewY3ngurgZSJwEQJ/8ynwRj93SeMhciLhrHDzD+aU3XB
	 W7ggFxNvAx0VLGBjf0uCnsNl7uWPwqEO8iUq5zxBwWF/Q08UzpXfDPq1+MR0dD7kL+
	 DJ9/Eu019kn9+436mVx49480opM+dI3ihxoWuPJCQYGwlB8kgyN9d4IDXSgnYj7cxC
	 FT4ZvpyzIEA0KfbL+Uzg0vZU/O4vYsINwP0SRyqpUyCRfRvY5PT/gO/nd+v5+PWnuo
	 /TLA6RlVB6uVWeS2I+jEM2DQANuVvq+/f3pcU6qdWnLgkCUv16hFCvWb1VJ8gr+y1D
	 3HpsBiMsauAKg==
Message-ID: <sashiko-outbox-279289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: soc: amlogic: clk-measure: add the
 bus clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219093827.1038690-2-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
 <20261219093827.1038690-2-tanure@linux.com>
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
Date: Sat, 19 Dec 2026 09:46:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: amlogic: requiring clocks on T7 breaks DT ABI
  and consistency
--

commit 2abab4d451aecb0b01f1139e0c832acc93eadb70
Author: Lucas Tanure <tanure@linux.com>

dt-bindings: soc: amlogic: clk-measure: add the bus clock

This commit adds a clocks property for the clock measurer bus clock and
makes it required for amlogic,t7-clk-measure.

> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-clk-measure.yaml
> index 16893f4275328..fc5dc5314e650 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-=
measure.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-=
measure.yaml
> @@ -36,10 +36,24 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  clocks:
> +    items:
> +      - description: bus clock of the measurer registers
> +
>  required:
>    - compatible
>    - reg
> =20
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: amlogic,t7-clk-measure
> +    then:
> +      required:
> +        - clocks

[Severity: Medium]
Does making clocks required for amlogic,t7-clk-measure break DT ABI
backwards compatibility?

amlogic,t7-clk-measure was added in 457462828d08 ("dt-bindings: soc:
amlogic: clk-measure: Add A1 and T7 compatible") and used without clocks
in amlogic-t7.dtsi by d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk
measure support").

Requiring clocks retroactively invalidates existing T7 DTBs and makes
dtbs_check fail before the follow-up DTS update.

Singling out T7 is also inconsistent with C3 (c3_sys_msr_clk), S7
(s7_sys_msr), and A9 (a9_sys_msr), which define the same bus clock gate
without CLK_IGNORE_UNUSED and omit clocks in their dtsi nodes.

Dropping the allOf block and keeping clocks optional preserves DT ABI
compatibility and matches the other SoCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093827.1038=
690-1-tanure@linux.com?part=3D1
