Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927859;
	b=LV2D1NF+eZrgdBWvTx1zQE22n4S84CjenuTJ3fe3CzOWHXuz2RZEkj6ALTNT/8n/3EsI
	 l31E4S/yVwUuvDsv4iCiSQS3yxPGBQz4mj4VCwfaQ/k/SD47MB9ROdkV2V9pjlQlGcEav
	 RIfkPQ+8EPSXs4K1qOVUH1WCc08EmoRDp06D6hztZhRHQjFtI6HmRRN0RiUzvdKSGDQa0
	 U2y1XsLUFdS3Af398OUmtMV2TTkxs3UnlysWfWBBdDW3fcYYf+g5Gro4d4A8r20LTtFW1
	 0LqfeSVB7aEPWuaPGWUWyjD0D71iomY4AiThxrZOojrWPEfZH9oBmHskh3Lk3mR2rFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927859;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PTWics6T0P6blyYcZbmX/RaqIMxZdjM5aBHEptAxN90=;
	b=D1lINf9DqPEdfnujYS/D0xwRXsTsGQZfgK4MNmBSeDuNrpTpCKNKjL0tmditlPfjEvU3
	 kh/PJC+++b3wvCw7kdgs/CRynBv4D1gRdzwMBtGJlULo0IlNZrqDAjHvhCvB1b6dUsDiG
	 HkM5QmxCDG6Okm36HnBmjPp2XFviXtGHOAY3nLIIDDiDZ06GPK7IKrOY36y8AKCS6reZ6
	 ViPchdy0lAm84QcuXs02NO3D40ybd+Pp2KRmthhORyw6l5wu2nQX1jdAztf+HczJMdqaa
	 OXDO56/lgU6sQ5Bcu7zSADkPEiQ6VOqO8KQC5UaUXUuJVL85IUhZ72erMsu/dEQMiqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYurjDvq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9ABF606A333;
	Tue, 22 Dec 2026 08:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYurjDvq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CFF31F000D9;
	Tue, 22 Dec 2026 08:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927858;
	bh=PTWics6T0P6blyYcZbmX/RaqIMxZdjM5aBHEptAxN90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IYurjDvqkzVer5hF23uV/IwxWRv3nstOds/tM8XkZohuAVh/E4ccMFH8EzmI58cNF
	 uQLz4ZmIbBNyz8t2VXBf1pOtoE6UXPbIV+Cy3zlOAGdwG8fuQHDUOCWsYkfOGUD6Tl
	 8/6DUKADH3Vk+rvnzDnZogMjqyGGvPd+947oSHT6zqAHDhSSfelRw3By4EVqqsCop0
	 rCv4QQ5BLFi1qvgMYcT7lk/yU4TXbyM0MrwZpXDqV9gNkvDv7f6vGnMbSaYQlfhNxb
	 vNAgmOBqCloXG7D/uQWPIDzMTVoIjv/+tU1KMHvcNo1EJPqQsIXztZvVlHz5wZea5x
	 n3wjsKUw8UYtQ==
Message-ID: <sashiko-outbox-283977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] dt-bindings: media: camss: Add MSM8952 Camss
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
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
Date: Tue, 22 Dec 2026 08:24:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: media: non-canonical property ordering in
  msm8952-camss schema
- [Low] dt-bindings: media: non-generic node name and unused label in
  camss example
--

commit ed86b97ef80b5a47e01b8d7ab2bc512737ad5ef6
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

dt-bindings: media: camss: Add MSM8952 Camss

This commit adds the Device Tree binding schema for the Qualcomm MSM8952
Camera Subsystem (CAMSS).

> diff --git a/Documentation/devicetree/bindings/media/qcom,msm8952-camss.y=
aml b/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml
> new file mode 100644
> index 0000000000000..7298f5ba5ea6f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/qcom,msm8952-camss.yaml
> @@ -0,0 +1,270 @@
[ ... ]
> +properties:
> +  compatible:
> +    const: qcom,msm8952-camss
> +
> +  clocks:
[ ... ]
> +  reg:
> +    minItems: 13
> +    maxItems: 13
> +
> +  reg-names:

[Severity: Low]
Should reg and reg-names be placed immediately after compatible in
properties, following the canonical DT binding order (compatible, reg,
clocks, interrupts, power-domains)?

In the example node below, interrupts and power-domains are also listed
before clocks and clock-names instead of after them.

[ ... ]

> +examples:
[ ... ]
> +    camss: camss@1b0ac00 {

[Severity: Low]
Should this example node use the generic name isp@1b0ac00 and drop the
unused camss label?

Documentation/devicetree/bindings/writing-bindings.rst recommends generic
device class node names (as used by recent Qualcomm CAMSS bindings such as
qcom,msm8939-camss.yaml), and writing-schema.rst asks to omit node labels
that are not referenced in the example.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-msm8952-ca=
mss-support-v1-0-a709c141d393@mainlining.org?part=3D2
