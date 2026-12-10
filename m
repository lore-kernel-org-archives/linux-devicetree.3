Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899077;
	b=22tIbwoGRG3y+N1bjdDfANSqwYnSXyrA7SEC27IpxyFUfBnX0BcbU8sScBMCL+MMFCV8
	 of38iQ3Vj/zlWhSuz3OsfYncRhARwTtvq4bZeQMP0PuCihUMyPIplOdiEZMOldQynSWdW
	 HCyT6p6rdvZIqHXAvCwX5hmayTpRdyrDqTLIEvKq3Vd5w/mLJ8NlBGCCvGo/vbd6DAP+m
	 M2fD+qQNuJt9NkSMtTDobrKDbE+DqDFO02zOaBB14xglx1U7omdCKAA+MZmkulK32hyw6
	 wwLwRCtwApzcATH4OwQ2C8f8Y68IaUJ+dW8pt+Y4YGdbjnlx/mZLW9m+399AdXg0ljA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jvJPKMoGy1LnvuKgbyRTXcty+8nYuSlfW/1seo2IdsY=;
	b=jlrGfJVEB+aQLvESDAlWx6bRmi+Xib+EJ3rP2iM5EMToX6gfxx/FjCBfvvA/fPnPiab9
	 lcqAUM/2L0Hlm4QDZU7/Wz8bMorMcOiy8kxn8b5SlCjMyjWPFFCEvxwOQnTWLnTSppgmK
	 kMJcbfTs9FvFkksonoVyFJIOXFBA8xn4wL0pdxQ/3dUUYeo1ZtrTfj9Ck5LtYOrpt1J+9
	 W+v7zcHppxcAozQX4SuZw20Zf3xy61QQLyKbWomnHvzQx2/CkMA8zXmfQjBN4L58Eo3/5
	 ClFE8FEFmoo9woF8+ZyRIEYlBp2BCFIBENK+CqqujPZRfDyNCcU/3QDc2yW+txeYC6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h97ZSBbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B58F606A6AD
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h97ZSBbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264751F00A10;
	Thu, 10 Dec 2026 10:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899077;
	bh=jvJPKMoGy1LnvuKgbyRTXcty+8nYuSlfW/1seo2IdsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h97ZSBbe2ZDtpfFemsrZOaEdH/9l614BMWe7VT63CfU956v5NvYMiG3T2Nh0yxHHE
	 oByeuIz5BZHs5+lQoSImrDQa5kapY/qIPXjBxZ3mf+WI7TZ7JJSNnx34og0gGr4ys/
	 Gj3QUhBN7rjoRRP4ZN+kmqolrayMcQUL5TnHAO2d52nCx0IAkn9OUS7w3CZc67eVQ0
	 zGk0dRdsnkvh5aJboAz8164BEweQ4fXzggb+jXUrDmqeUDaFCiwQejzTTnhN8xBt7d
	 Vl70LVndMjD4zwyXkIc/w0NiG9+SPTaYjyOcb6zixX0KcwmLIBAF7N/VkTaPnBPMlx
	 xIvIAKfPW92XA==
Message-ID: <sashiko-outbox-260821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT
 schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ankit Khushwaha" <ankitkhushwaha.linux@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210103020.539494-1-ankitkhushwaha.linux@gmail.com>
References: <20261210103020.539494-1-ankitkhushwaha.linux@gmail.com>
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
Date: Thu, 10 Dec 2026 10:37:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: i2c-cbus-gpio: drop Linux reference from
  description
- [Low] dt-bindings: i2c-cbus-gpio: use GPIO_ACTIVE_HIGH instead of raw
  0 in example
--

commit 63893d308408f788cf2af027b496d8355678289e
Author: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>

dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema

This commit converts the Nokia CBUS GPIO controller devicetree binding
from the legacy text file to a YAML DT schema.

> diff --git a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml b/D=
ocumentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
> new file mode 100644
> index 0000000000000..47fd2f872419a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml

[ ... ]

> +description:
> +  Nokia CBUS is a serial bus used in Nokia Internet Tablets to communica=
te
> +  with peripheral devices such as the Retu and Tahvo ASICs.
> +
> +  This binding describes the GPIO-based CBUS controller, which uses
> +  three GPIO lines for clock (CLK), data (DAT), and select (SEL) signals.
> +  The controller is exposed through the Linux I2C subsystem.

[Severity: Low]
Should this sentence referring to the Linux I2C subsystem be dropped?
Documentation/devicetree/bindings/writing-bindings.rst advises against
referring to Linux in bindings so they stay focused on the hardware.

[ ... ]

> +examples:
> +  - |
> +    i2c {
> +        compatible =3D "i2c-cbus-gpio";
> +        gpios =3D <&gpio 66 0>, /* clk */
> +                <&gpio 65 0>, /* dat */
> +                <&gpio 64 0>; /* sel */

[Severity: Low]
Should this example include dt-bindings/gpio/gpio.h and use
GPIO_ACTIVE_HIGH instead of raw 0 flags?
Documentation/devicetree/bindings/writing-schema.rst recommends using
standard defines for GPIO flags, matching the in-tree user in
arch/arm/boot/dts/ti/omap/omap2420-n8x0-common.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210103020.5394=
94-1-ankitkhushwaha.linux@gmail.com?part=3D1
