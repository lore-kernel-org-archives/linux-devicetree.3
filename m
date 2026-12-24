Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098364;
	b=Gis4vqslUou8xlYR0tf2xZKglf64Fykz5Jiaa7uPt2RnsKF5NoKa2ElUahDRaktkhSQT
	 bSM79cT3Eh2V8N2+HnaD5XU9K/0nmcUKskOSvLdHnFJtr3C+I8ldP7jHK92V5ZRjYQEBb
	 iLYxIYEOH3jDr2XqYkWyKsD496FqhSsVVE/RA5+Ga60fjwmu6IkONL+9Jud9d6Siwjakr
	 KZg6EkkzpMmlYoeIc2R9y+vm7/Ib7XxBJlpGXhvIBLhqSu324eahnZaKcuvklfpQyzNCq
	 so4LATBF1OKz12+bePfQ/7TGSTNYZfwKjnfgszlXkIGsXIVJlkHXpiJgUH4p/6WORrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bTCSOj8hgUx0CPARHUnbLV60HNXbSvRejkFnB8Qxf5g=;
	b=fix/+68cadugpyNLkb38aYhiKFlqVmDmB/0gJp4ZbtNZJle18mOZ4fNRLNmePLQ3O8YO
	 z/+XjV5BXtFNdfxU3h6DMYog4nfGbPa57NM7g8Mhiu5xv3Ae1qYpdktHYmqv0JnnWp6VC
	 RrMuG6LZtmlQe/saBSbsDqjr4oBWiAlT6unjfe2XJ8DpURCO8oW4i7SwK3TNAYElguYOu
	 EhMy46VdtCsDFBjEGC5OCkhYNlEK4xwaQ35jZlFsTkkg1goL3mjRH+zsv4pMk7cf+8P64
	 7BHpqzs6bU9PC/pV+/+L5PkDayqkYxwgBNu6zrov3HTFvKtJnjjjSHNd9elG++fQ5QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzcaLRr0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47508606A31A;
	Thu, 24 Dec 2026 07:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzcaLRr0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EFEB1F000D9;
	Thu, 24 Dec 2026 07:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098363;
	bh=bTCSOj8hgUx0CPARHUnbLV60HNXbSvRejkFnB8Qxf5g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DzcaLRr05mbZkmTyske+lXAWdf3P30oTx3ghmSYiC4x1MW8E4QgHY5ZQlbafuoY8N
	 +lin68UEsSwNZV3i+lyOnDmweBlh3RWxWhcZY/51PiUTHVf8RPkWiR8brkRGpoaF3/
	 cB5Gne9Kj41oyeFcFlMbTspU320AENJUGS9hgak7n+PFgdTFSH+9UkPwdmvov5/R0d
	 2/Mxb8Y3a3yvsMxAQ8YC9cgqgwuLg6Ry0UuCW/apvCBN+5lOO1NHHgY4eloFIBHx+t
	 moKIXaXaf0wgw7FWo+56jYe/UuThqA3zqjlVCDFyqWls25CU8KzL9sYS+kNSYr2isV
	 RDSpR/5Tk3bVw==
Message-ID: <sashiko-outbox-287022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 07:46:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip power and
  GPIO properties
--

commit acf87779987a27d45b155c99481de631f21211b4
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

dt-bindings: bluetooth: add qcom,qca6595-bt

This commit adds a Device Tree binding schema for the Qualcomm QCA6595
(Genoa) UART-based Bluetooth controller.

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595=
-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.=
yaml
> new file mode 100644
> index 0000000000000..ee06a53ea26ee
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml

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

[Severity: Medium]
Should this binding describe the QCA6595 chip's regulator supplies, clocks,
and enable GPIOs instead of assuming an M.2 Key-E connector?

Because unevaluatedProperties is false and only compatible is listed, any
board integrating QCA6595 directly outside an M.2 connector cannot specify
its supplies, clocks, or enable-gpios without failing dtbs_check.  Required
hardware properties also cannot be added later without breaking DT ABI.

In an M.2 Key-E topology, pwrseq-pcie-m2 creates the Bluetooth OF node
dynamically and qca_serdev_probe() skips per-chip resources, so other chips
in pwrseq_m2_pci_ids[] (qcom,qca2066-bt, qcom,wcn6855-bt, qcom,wcn7850-bt)
still document their full chip-level hardware properties.

In addition, commit "Bluetooth: qca: add QCA6595 support" relies on
enable-gpios and clocks in qca_serdev_probe() when probed without an M.2
pwrseq handle, both of which this schema currently rejects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-bt=
-support-v2-0-7c2117cba675@oss.qualcomm.com?part=3D1
