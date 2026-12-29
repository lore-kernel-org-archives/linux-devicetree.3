Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538436;
	b=azqTvTFlpACVolgMyJhSh2SlTSjH5XKH0HwRv/dUfVC3tpRN4bx2kThGB2yIxZZVEV88
	 awBsa+5WxGS8vBnDVyVaBagzeYFwi5tlfCwjBUujJD/Wg8UqtYfL2jmcvMMnuPTT14PML
	 a0vpfv5Xu9snBVCOutahwrVeQjES4n9BKw+hlE3CKT3MAcipFdXygtuCHWFztXPjgNy1N
	 mw3FC6qFFVFw+RsCoHFC7q5bvtFeNaMFnzj642DqPC5328Hz04PnW/+8Yf0RAe2uKTN77
	 wqpwFeAYV0Hm7+avsnesZvIl7u14HbpBv7fOM5qkRtKQwQqp1mYuDRy/TDx4B7no8LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e5vsnggDGtbW7V6eftdwZEOHOcaTUrCPOT2zOO0jAjc=;
	b=ZdEw4gCoyUkKNeHjuCEU0mhnTSzbpTb9YBC8zoidH+OZbA3ecQfVlof0gPjAjua6snIl
	 3X09OEta/sczkTKQXOoyWrBCCJ/LPpz92wKaxCViDWVeSdmzX4BcxZmWmDbe1epxpasF0
	 q3ZBMgMiM1geSYhw3oXx51RhDAtmVC0OCbCsBBruWnnPg4potr3iV7oI0uwssoaX5dDrz
	 8VTfsBeIcEMuZqRS53M5Bv94Hp15li+I5VKijjPq2FCfAYYCZ/bZLT0nC9Ycow/ZaCh38
	 nTU4VdLiDGldXvapD9RMgsF49EpenKhonDxacSG2JQ33+vB0BQynbIbKQAvx04/TnYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8bA6EgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30DA606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8bA6EgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6983F1F000DA;
	Tue, 29 Dec 2026 10:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798538436;
	bh=e5vsnggDGtbW7V6eftdwZEOHOcaTUrCPOT2zOO0jAjc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8bA6EgOwVEnEBVe1cM+a+4c2lgofPpMI148Q+7p9OLRfi4pqfpz3gj6QMmisgPam
	 IH+QA39igiXSCT8YMvX6WXnbDN4qe7x7vWZ2jDAVvXUtdLB9ZncB0yQJ4Vn+R9Jd+/
	 /gApdmDQOF2dqKFiqPRmfTLzqriwktu3Ds4BZHAbpGTunPWLzo7iqcQ/Yfpm3o5KW5
	 d+STRYl9j6pIT63RnB1d9/XcNxvtdYKuehwJwL7FURJ6YtY9pVX6oEnGY25aWccemy
	 rGyPmNt8UQ8xRsBhc3U3Nm+0mjJN3wfLsCvgVIrK4RlmuO94b+QDreId45iB3sK1AT
	 ak3nh6oQYMWzQ==
Message-ID: <sashiko-outbox-291336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: iio: chemical: Add Sensirion SGP41
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akshat Chandra" <notmissinge@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229094756.105166-2-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
 <20261229094756.105166-2-notmissinge@gmail.com>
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
Date: Tue, 29 Dec 2026 10:00:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: iio: sgp41: plain scalar description breaks YAML
  parsing
- [Low] dt-bindings: iio: sgp41: vdd-supply omitted from required
  properties
- [Low] dt-bindings: iio: sgp41: missing vddh-supply property for VDDH
  pin
--

commit 2ef7bbf9ccb5fc2ef55f67949ea2c0f32fb99af0
Author: Akshat Chandra <notmissinge@gmail.com>

dt-bindings: iio: chemical: Add Sensirion SGP41

This commit adds a Device Tree binding schema for the Sensirion SGP41 I2C
VOC and NOx gas sensor.

> diff --git a/Documentation/devicetree/bindings/iio/chemical/sensirion,sgp=
41.yaml b/Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.ya=
ml
> new file mode 100644
> index 0000000000000..ce1ee75ca5667
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml
> @@ -0,0 +1,48 @@
[ ... ]
> +description:
> +  Sensirion SGP41 indoor air quality sensor measuring raw VOC and NOx
> +  signals over I2C.
> +
> +  The VDD and VDDH pins must be connected to the same power supply.
> +
> +  Datasheet: https://sensirion.com/products/catalog/SGP41

[Severity: Medium]
Does omitting the literal block indicator (|) after description: break YAML
parsing?  Without it, the plain scalar cannot contain ": ", so the
"Datasheet: " line causes a YAML syntax error in dt_binding_check and
dtbs_check.

[ ... ]

> +  vdd-supply:
> +    description: Supply voltage for the sensor.

[Severity: Low]
Should this also define vddh-supply for the VDDH pin?  Even if boards
commonly tie VDD and VDDH to one rail, bindings should describe both
hardware supply pins; with additionalProperties: false, boards using
separate regulators for VDD and VDDH cannot pass dtbs_check.

> +
> +required:
> +  - compatible
> +  - reg

[Severity: Low]
Should vdd-supply be listed under required?  Since sensirion,sgp41 is a new
compatible and the sensor requires power on VDD, omitting it allows
incomplete DT nodes to pass dtbs_check and prevents making it required
later without breaking DT ABI compatibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229094756.1051=
66-1-notmissinge@gmail.com?part=3D1
