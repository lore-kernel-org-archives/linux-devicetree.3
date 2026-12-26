Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274088;
	b=LgG7ajxZc32OmXmt5I8voPUrnbvyanXJyUPbMiWV4oWeNospWSmYe2/qFv4hhLqhgO/D
	 AixBskdLcA+QcZ6+R821bchZjO3eBKdDKKcbV15zGUirOrWcYSHLmTkx+Vk7CJ3azetjL
	 /GGvmncAkf1ok18PRPAoTiuupUlEScZJ6hTuHHOcEzH4LlwqWBCF25jONu9hPAffEG4TY
	 jMFiXSIEEcOOduEXv8ZheqO2M8UjIpwHW9cO4I0BaK5In2McKnNvBqjK1hgyqhoQZgy05
	 x4t3l0gJU4kA2OrwukOJJjUFEOI9tKMtXkrWa3SSY5x18IHaN1AR3QZIYXEwlf25nRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y9PLI9dsSnsvQZMCs4gjoP9g14fGXcdbuDtvnHdd4eg=;
	b=mbNrbHpSvVne5WOIE8t9I/TrtvXex/5g6GjkGQD5L8dtP5hpltKnjOruy/uhN1qJbCUE
	 vTuPDOlvDVYzgKYTFvu5FYF7fpquPeylcViaCgjBxdcRYoA7oYqOb4jNwNjDegggHEfCc
	 tLbkNtO+uD2eZMYkmPCrH1Nsu19vtUjVmtOm4p0fd5+Ru0vrEMU7S6RWk0Q1ypg7iJPOd
	 HyC8/dLm28T7TYtnfM/QXB1rK2PONl0LVGgIUPEfqf2I8yplhJz7q4fgHHhqjDsDY954C
	 G7qOiFxy7IyR9JMmBSD/ds5AWJsDTzOIxqAvMCXWrQjStuQjaIRG6dPDSLC0wWaM12g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOytkV92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82084606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOytkV92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEA0A1F000DA;
	Sat, 26 Dec 2026 08:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274087;
	bh=Y9PLI9dsSnsvQZMCs4gjoP9g14fGXcdbuDtvnHdd4eg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OOytkV92++e3D0QjKBzA1NNSofvG72Tc2bfcO1XQmyvrskjVB7nae1CQP/ycd4s1y
	 W/EPd3uQuGjLca8PaPHkBn1jIeHNKr1o6O289dHsdnSkAshFj0B72VZ9BWLCOiKx4Y
	 dsO1mfyaCuJTvoe3ZZQNQURnIp5ScHiIk9J4oWShLh7tjKQ7f1EMKfOjXGQT4qr7fk
	 2fafu0HgZF+RBD0/rPIuO3KpOTygL98D76xmpCjFpqHErWnE95RiRPwwqHzACBdwkc
	 NOTm8rjvOiWq6VQiG1GbPH1Hk1fmf0Klkd/HvH+zQSQYGw12/v7nxvbAuBDv33wrq9
	 +yPNz5Fs1yS/g==
Message-ID: <sashiko-outbox-288755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
 <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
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
Date: Sat, 26 Dec 2026 08:34:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: gs101-pmu references undocumented
  google,gs101-pd compatible
--

commit 056e933389a69d5bf452c1e8fde2d7578645eb93
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

dt-bindings: soc: google: gs101-pmu: allow power domains as children

This commit updates the Google GS101 PMU binding to allow power-domain@ chi=
ld
nodes along with conditionally required ranges, #address-cells, and
#size-cells properties, and adds power-domain child nodes to the example.

> diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pm=
u.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
> index 9974941af4391..ecc64b5932f6e 100644
> --- a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
> +++ b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml

[ ... ]

> @@ -45,11 +53,47 @@ properties:
>      description:
>        Phandle to PMU interrupt generation interface.
> =20
> +patternProperties:
> +  "^power-domain@[0-9a-f]+$":
> +    type: object
> +    description: Child node describing one power domain within the PMU
> +
> +    additionalProperties: true
> +
> +    properties:
> +      compatible:
> +        const: google,gs101-pd
> +
> +    required:
> +      - compatible

[ ... ]

> @@ -70,4 +117,20 @@ examples:
>          syscon-reboot {
>              compatible =3D "google,gs101-reboot";
>          };
> +
> +        pd_g3d: power-domain@1e00 {
> +            compatible =3D "google,gs101-pd";
> +            reg =3D <0x1e00 0x80>;
> +            #power-domain-cells =3D <0>;
> +            label =3D "g3d";
> +            samsung,dtzpc =3D <&dtzpc_g3d>;
> +        };
> +
> +        power-domain@2000 {
> +            compatible =3D "google,gs101-pd";
> +            reg =3D <0x2000 0x80>;
> +            #power-domain-cells =3D <0>;
> +            power-domains =3D <&pd_g3d>;
> +            label =3D "embedded_g3d";
> +        };
>      };

[Severity: Medium]
Does this break make dt_binding_check by referencing google,gs101-pd before
its binding schema exists?

No schema under Documentation/devicetree/bindings/ defines google,gs101-pd =
or
samsung,dtzpc at this commit.  A full make dt_binding_check runs
dt-validate -m on google,gs101-pmu.example.dtb and flags the power-domain@1=
e00
and power-domain@2000 nodes as matching no schema, breaking bisectability.

Without a companion google,gs101-pd schema, additionalProperties: true on t=
he
nested node also leaves all child properties beyond compatible unvalidated.
Ordering the commit that adds the google,gs101-pd binding before this one
would keep validation passing at each commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-b4-gs101-p=
mu-bindings-v9-0-838d7d490cd5@linaro.org?part=3D3
