Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408090;
	b=wpLEzDcZ90QN1llHsnsaVaKS0Lgm+KVjlmqM7OU8CIoyQn37kVC1KXQ1WmTREaoiKFUW
	 GpclZfvixLrK1Ajqh/qBmSF5V55Vn0T/MD92d+ZynT90kRNDD375ht5FIJoAATYHOO5Ry
	 vdwV9CnHLxUydvEvnjl9hIBV3JJ/V+tqlN3xwd+t4ZUnX9qH0T0Y7QQ24KS/avAzRg/F8
	 YnRSc42NBwzt9wF5vrevXe5IY08WnJKEA4IaFlgIq2XRYmcRl4C99CWZ1J2gQW/FPeosY
	 cyF0/Vxf9Zt2v6udndAoeYTbYacMPNfzXEJ+z6SZTqtX8wg+34+9nblooR0SL1dcV1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1T1jEld6TqBQ1REnTXZxFy3Fu+vQpcYjfqCNzGZ7kWw=;
	b=ujTkCoDPc8Rp5eg2hJEdOiagCrNm+DLrWzfh5C07GhBloo21OBKirgvYnAnVApP4PJbr
	 thnAQyzJ6m/Q4or55sXIch5XRfLpjxUePzEwAcsa0q13am9DTBfPF4cYyI/me3+2kPBbJ
	 Ui9FNCI5I7XeTcNdVD3mL0J4KIG5vmsN6sXZFPhW4qMTSLp1+woMbxYei8cd6p1JJmitl
	 GBAFnJE5WdAKGK2+NIPrMH2vdnrI2fciv2/6ehFhfygpywF/B4MoD2HsYqyl/PGSUknvL
	 gMNOLUMzavp+OlV/RoDYchAvfGbM8KH5fyDBSZqsrCw2cH21Ok3U7S+5ZiPi0N7Tekg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiZfwNSc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F153606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiZfwNSc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F5B51F00936;
	Wed, 16 Dec 2026 08:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408090;
	bh=1T1jEld6TqBQ1REnTXZxFy3Fu+vQpcYjfqCNzGZ7kWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AiZfwNScFWXRHDrUW/+uhSsmLUamrcXhf7Nj9pPkJ/WTE1tOY8Q4IUem9YZmUcOT7
	 UYWiU3eiUSLpXdbngt+zQkl/ueMOupSWpUSr7jPYFCWwqFk5af8glQD8re88SI3Fxp
	 HxwyewN8cyWkkTL6Wn6BasdFklx8bfMLenHnVddrbR65Pt09mvH9x/rAw9ouVgnzL5
	 3p1zLGeTFyNSOw3DzBm7Fx0/Y38PwFGUpkg+tA0UPqWFQrySpnitiJInRBNsi5vDTS
	 8DfasB+EkZ5q9kZSDyKco1zom3r1Qf7IXzMwPosK34rNUHW9C6UNYTAxlMxXki6d7s
	 610+fVL1n4ogA==
Message-ID: <sashiko-outbox-272430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] dt-bindings: qcom: geni-se-qup: Add compatible for
 SA7255P SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ninad Naik" <ninad.naik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <8af454a5e2d7743d51159b5162dab09b21bbb7d9.1797397676.git.ninad.naik@oss.qualcomm.com>
References: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
 <8af454a5e2d7743d51159b5162dab09b21bbb7d9.1797397676.git.ninad.naik@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:01:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: qcom: geni-se-qup: inline child compatibles diverge
--

commit 54c968d0ce2ec84de808a516408545dd59b40541
Author: Yadu M G <yadu.mg@oss.qualcomm.com>

dt-bindings: qcom: geni-se-qup: Add compatible for SA7255P SoC

This commit adds SA7255P compatible strings for the GENI QUP wrapper and
its SPI, I2C, and UART child nodes to the SA8255P QUP binding schema.

> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni=
-se-qup.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni=
-se-qup.yaml
> index 9c38ba59662b7..4ce36780c183e 100644
> --- a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup=
.yaml
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup=
.yaml

[ ... ]

> @@ -56,7 +58,9 @@ patternProperties:
>          oneOf:
>            - const: qcom,sa8255p-geni-spi
>            - items:
> -              - const: qcom,sa8797p-geni-spi
> +              - enum:
> +                  - qcom,sa7255p-geni-spi
> +                  - qcom,sa8797p-geni-spi
>                - const: qcom,sa8255p-geni-spi
> =20
>    "i2c@[0-9a-f]+$":
> @@ -69,7 +73,9 @@ patternProperties:
>          oneOf:
>            - const: qcom,sa8255p-geni-i2c
>            - items:
> -              - const: qcom,sa8797p-geni-i2c
> +              - enum:
> +                  - qcom,sa7255p-geni-i2c
> +                  - qcom,sa8797p-geni-i2c
>                - const: qcom,sa8255p-geni-i2c
> =20
>    "serial@[0-9a-f]+$":
> @@ -84,10 +90,14 @@ patternProperties:
>                - qcom,sa8255p-geni-uart
>                - qcom,sa8255p-geni-debug-uart
>            - items:
> -              - const: qcom,sa8797p-geni-uart
> +              - enum:
> +                  - qcom,sa7255p-geni-uart
> +                  - qcom,sa8797p-geni-uart
>                - const: qcom,sa8255p-geni-uart
>            - items:
> -              - const: qcom,sa8797p-geni-debug-uart
> +              - enum:
> +                  - qcom,sa7255p-geni-debug-uart
> +                  - qcom,sa8797p-geni-debug-uart
>                - const: qcom,sa8255p-geni-debug-uart

[Severity: Low]
Should these child nodes reference the dedicated SPI, I2C, and UART
binding schemas via $ref instead of duplicating their compatible lists
inline?

The dedicated schemas (spi/qcom,sa8255p-geni-spi.yaml,
i2c/qcom,sa8255p-geni-i2c.yaml, and serial/qcom,sa8255p-geni-uart.yaml)
select on the qcom,sa8255p-geni-* fallbacks and do not list
qcom,sa7255p-geni-*, so SA7255P child nodes will fail dtbs_check.

Duplicating the lists here has already caused drift in the other
direction as well: those three child schemas accept qcom,sa8787p-geni-*
compatibles that this wrapper schema rejects.

Following Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
by using $ref for the spi, i2c, and serial child nodes, and adding the
SA7255P child compatibles in those dedicated schemas, would keep each
child binding as the single source of truth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797397676.gi=
t.ninad.naik@oss.qualcomm.com?part=3D2
