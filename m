Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165115;
	b=HoTKI4A+PP1mdNGMaBimNHdB3yfM0YvvMyUdPgFmNwpMPy7D/Kpf3P3Vantc9/LTv0EO
	 McfzMZKLB1q1OM6WqnEfPYWpmjMEBJ78lULv8h0SO+zkMgp9m8EcNF4SliQXOHadBOOit
	 1g4RoLpqga69kL3xZi4NbgR6t1WtUhAFhxiCY/GU2gzVpnOQ2Ba1wKjnq2QRZhALS1Wrf
	 k3h1bm41JRNXKb2F7++bGC++mX6KKDuP8xTlWG7mAF4zxqsT3kT7GgsNhFUd1x0sxkYSm
	 UzwD5D8YIUGAdaVcWP7lkCoeWTV5bTLjsy4jPCSvPabv4nl024afHHjc+T6OIKNmYKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jqnkTg1jEQ4sWZ08WCDmlatd50ScofqC3K+TN3chHJ8=;
	b=WBE7Kkm7mX55u6pWSY/7k95wGO5spIJDfDg0f/y5rd84MpJJgF4aVsSn+odPSwMzfej6
	 dR+EB2JirWqSOotdwcftXSRcpNMJ2cNsC3dve42gpRzN+SoP/Lh9w+Vfd7hSvrKQmFn3f
	 v4v2fZnf0ki1wsMHQDUqPSWnFw/14Z9J7LfrADJQGmVFP/LRPDYduFsNshJ2rvvzKIkq5
	 i27GUbyez9FnyCHnF8WpjCs1PgTLarFJ4kn0Xju3ZJdOAUT4ftBfc85VDMvN9czSLHeH5
	 11iewFfr9oJ1HPf26oo2TxqkSirYtblOIi9d9ggq354aE2cVBeytZCC8KTHcRyP4dow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVpcS4Ng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4F4606A31F;
	Fri, 25 Dec 2026 02:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVpcS4Ng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DCC1F000D9;
	Fri, 25 Dec 2026 02:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798165115;
	bh=jqnkTg1jEQ4sWZ08WCDmlatd50ScofqC3K+TN3chHJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kVpcS4NgbuPxXq3kuG2vPGWRzkzV7Vvtl6ACwfpe5I3EHZSnQ+1MVe+sh7r7wkcQi
	 xBiWCDFdvy1ljdUN7S6XejmBabfgIqGX/rAWOoiDMvlnyfR/eT8lUxTZQnBMJ/3RFs
	 fyfbRuo13kAvppNFXx5TtRl83wu4Q3AXahCPfPuJwm4rzjVJpZw6vveb9C1X8Z0+79
	 tjWM8y9Ak3ZZhhMsey0ibfUud3Dx+bOZEIRpoU2CWIY++LJPvnDL+KUl51ypDm1BA3
	 V096UZ0IjwiggJPfHrIwSqAG0kbPlSydv0dTtXUrzdw4xZ6LysXvaxioQWf6yU/L/w
	 lUKm78/2SS8Rg==
Message-ID: <sashiko-outbox-287852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 02:18:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip power,
  clocks, and GPIOs
--

commit 36984d2b52f5b4b0764144041c81995624a79311
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

Bluetooth: dt-bindings: add qcom,qca6595-bt

This commit adds the Device Tree binding schema for the Qualcomm QCA6595
Bluetooth controller, defining only the qcom,qca6595-bt compatible string
with no power, clock, or GPIO properties.

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595=
-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.=
yaml
> new file mode 100644
> index 0000000000000..67b0f247a7ab8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
> @@ -0,0 +1,40 @@

[ ... ]

> +description:
> +  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
> +  Key-E form factor. Power sequencing is managed by the M.2 connector;
> +  no regulator supplies or enable GPIOs are needed in the Device Tree.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - qcom,qca6595-bt
> +
> +required:
> +  - compatible
> +
> +allOf:
> +  - $ref: bluetooth-controller.yaml#
> +  - $ref: qcom,bluetooth-common.yaml
> +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    serial {
> +        bluetooth {
> +            compatible =3D "qcom,qca6595-bt";
> +            max-speed =3D <3000000>;
> +        };
> +    };

[Severity: Medium]
Should this binding describe the QCA6595 chip's own regulator supplies,
clocks, and enable GPIOs instead of assuming an M.2 Key-E connector?

Because these properties are omitted with unevaluatedProperties: false, any
board wiring QCA6595 directly cannot describe its supplies, sleep clock, or
enable GPIO without failing dtbs_check, and requiring them later would break
DT ABI compatibility.

Sibling bindings handled by pwrseq-pcie-m2 (such as qcom,qca2066-bt) still
document their chip-level hardware resources.

The example also shows a static bluetooth child node under serial, which
causes pwrseq_pcie_m2_create_serdev_one() to skip dynamic serdev creation on
an M.2-connected UART because serdev_ctrl->serdev is already attached.

In addition, commit "Bluetooth: qca: add QCA6595 support" falls into the
default branch of qca_serdev_probe() for a static node without M.2 pwrseq
and requests enable-gpios and clocks, both of which this schema rejects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-qca6595-bt=
-support-v5-0-e46f548b0d61@oss.qualcomm.com?part=3D1
