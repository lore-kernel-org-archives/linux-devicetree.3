Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092379;
	b=FEJyVvUysfuulPpJB73dVKoGmvfHJ2YYoWvIIu+f4GRogA1kxyBJOjZtP+t3CuAZZ+rD
	 TP6jfTrhJX5860+W/3FkzBIztYX+F8cA0YN5jLr7AzZfLvVc7TMz2WkrEefWn1oA8KBcW
	 JXC8U3y/QLHIw2frxiGgzbFl2Fyx7KYE3QWxbc/I4h4JXTyMzew2YmM2ArmIDOmK8zUa/
	 iRsTebtKJKp2ru4Gr8eRb3/w8EX7Ooa8dJJbIA24TLpQGj+/tTsh9Ox9yc/9ox065jSot
	 hQVEDbtFVO9Vp0PVR/osVQSYJhWM30VzmX1LXkxghDkvhoAz5pL9A0D7tvPUwGtbbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3++D7V5UiyfsNLxYuA8l4HDB5MJJQMQKvMmQnItFyUo=;
	b=dAgI97vaCp1Lb/Mia2I5yxdbXDk6zOVX/UonUbX6+gjqoR4rfvPywa3tHWksTUrrg0DG
	 rdhWy8TpVScwRJT+QwVGX+6l8Q14IIiO23+HbiOUx4Oq740FD6z2MDEDyc5LPMJiIy7KU
	 B20MmG1HODjccSVn+DalcL8DpDBo7QLzBAl+XynA0AKLIpK7Z94heD3ebWk090tG085hN
	 NmevES1gtDTnq6E2HTD1Iz8Nsgqr4WOblSipQqPVXUIW1QkAQgbQrYuDH+kpn3cYUwlJZ
	 KUi23uzArHE/1+ZsybMDkKmLBoByEeILhpBtAL7FT5fHe+xuTfadxdYoUlobDnI4c9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqamQOq+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5C0606A31A;
	Thu, 24 Dec 2026 06:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqamQOq+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6211F000D9;
	Thu, 24 Dec 2026 06:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092379;
	bh=3++D7V5UiyfsNLxYuA8l4HDB5MJJQMQKvMmQnItFyUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OqamQOq+ZNIjH3YgvDOJ6xj8i8WxCPil6pP3VB60m97/D0Vubaj+rjj1i+Bx/p5h1
	 bjwXTpx38ZIib5/B+qaORRFK5XeWcUByBdk+QoIfNVA0raU9KoYOmeFd/yQFZGrmtr
	 qzGnIHRyxsmEtkRCpzw0gpkJZu7K5GaD9+MMvT4WDurxYpFGnKrLgbtRETa/oC9qq3
	 5+f0CabFKisDuIscKsMxoQ4VHJHxcIUYRUargDaJFOm1Vt58t8YrE1lu1oykePT94S
	 hyLh+KHv2e2EXsD02R8Qr24jiaOAI/TIXTSJlhDZbJ0B7ANSFvXMIiaN1ivhS4pc7Z
	 QtUFZou+l+KDg==
Message-ID: <sashiko-outbox-286910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-qca6595-bt-support-v1-1-a03ed9e00cf6@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v1-1-a03ed9e00cf6@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 06:06:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: bluetooth: wrong firmware-name order and qca/
  prefix in example
- [Low] dt-bindings: bluetooth: qca6595 binding description references
  Linux driver
--

commit 196cdea8ed4114d511c2265856b2042401380183
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

dt-bindings: bluetooth: add qcom,qca6595-bt

This commit adds a Device Tree binding schema for the Qualcomm QCA6595
UART-based Bluetooth controller in M.2 Key-E form factor.

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595=
-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.=
yaml
> new file mode 100644
> index 0000000000000..a2db04ca91eaf
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
> @@ -0,0 +1,44 @@

[ ... ]

> +description:
> +  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
> +  Key-E form factor. When the PCIe device (0x17CB:0x1102) is enumerated,
> +  the pwrseq-pcie-m2 driver automatically creates a serdev child node wi=
th
> +  compatible "qcom,qca6595-bt". Power sequencing is managed by the M.2
> +  connector; no regulator supplies or enable GPIOs are needed in the
> +  Device Tree.

[Severity: Low]
Should this description avoid referring to the Linux pwrseq-pcie-m2 driver
and serdev subsystem?

Documentation/devicetree/bindings/writing-bindings.rst states that bindings
must describe the hardware rather than Linux or device driver behavior.
Also, pwrseq_m2_pci_ids in drivers/power/sequencing/pwrseq-pcie-m2.c does
not map 0x17CB:0x1102 to qcom,qca6595-bt, so this claim is inaccurate.

[ ... ]

> +examples:
> +  - |
> +    serial {
> +        bluetooth {
> +            compatible =3D "qcom,qca6595-bt";
> +            max-speed =3D <3200000>;
> +            firmware-name =3D "qca/gnbtfw20.tlv", "qca/gnnv20.bin";
> +        };
> +    };

[Severity: Low]
Are the firmware-name entries reversed and carrying a redundant qca/ prefix?

The referenced qcom,bluetooth-common.yaml schema puts the NVM firmware first
and the rampatch second, matching qca_get_firmware_name() and
qca_get_rampatch_name() in hci_qca.c.  qca_uart_setup() in btqca.c also
unconditionally prepends "qca/" to both names.

A board DTS copying this example would request qca/qca/gnnv20.bin as the
rampatch and qca/qca/gnbtfw20.tlv as the NVM, causing firmware loading to
fail.  Should this be firmware-name =3D "gnnv20.bin", "gnbtfw20.tlv";?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-bt=
-support-v1-0-a03ed9e00cf6@oss.qualcomm.com?part=3D1
