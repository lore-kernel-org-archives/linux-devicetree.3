Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450813;
	b=iX7M9x+5lsrGjNGD6Z87ZWxDtGkAK/KdA4SopZClg7Q7Bm73QWGHwsiVRqKny2BeRFHN
	 v3EnuGKkFU+mzSiJ0JlUGJUytMp/9Io5fa33RJ0TDuxdbivYhicm81TlHde3BP4Kl0AkX
	 yPoZPMW3/NMwBsbwBpta+XrEu9AHNnt8wwVTG1e0IGnCo/k65yS2JDyQlSpQ2rLfojjFJ
	 bd9AuvGvVEt2GN2qGka6nDaOLPowkgTJtaBigOAK2QZjqNZwN2r3R/zugjHyHa1IPTyPQ
	 yE+YN9bXExlfK/7mG8uSSC5+WdaicnbhPkmU2ujnLC4uM1WitXhv7xNr9syoc27I++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6d5kXxDHKBlyom8Pg++TgOy/dU1hL11/zUU+2QYEAQI=;
	b=UKV6URrSgM0X0WmEr4bBv3GVtBfVZjH6nY2GOuOMOU+Rr7lV2BcDJ9beubUYnELF9nKL
	 mSKt9+wkmXNyAIxQ2Rp04iOenfgDAQMK0dtAeM3Yrs2q1mnF4WKv02LFEXC0gJn70oj/m
	 HhN0cm1c6gih60O3eqQT1Oho9iTebbrM2R61Ot9I6DpkdabixpedRB9jzSA0rQ6jSbwmA
	 dc2z73YQXdP8a5Ydmn+bUEBfi1dtrnn7mUpJxsBwIQ1Tz0oYrhGblgKMJ3JJp4uMxQkJx
	 xzxfSHd/1laTu1CSO7IPfTHR9jgHbWhbTdflPqOaY1TO37+BZtOuGCKZq6oD1031EdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyWmSQFR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA75606A31F;
	Mon, 28 Dec 2026 09:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyWmSQFR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F7BF1F000D9;
	Mon, 28 Dec 2026 09:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798450813;
	bh=6d5kXxDHKBlyom8Pg++TgOy/dU1hL11/zUU+2QYEAQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MyWmSQFRo9BuiuvmbaqMV4RyB7fOOzlYtDii6DtlKT0l7SisK3fjyZ8XynS4tid0P
	 Vd2oW9AQUNiieH3T2hf/pnTscNYULDeF948xVIzIH8/O35QehBWo8gipASpHDyrsCN
	 3e627TRCw+c6nzwe8B8XeKZk0rVMxRZWSD098Xn8oyGN4IppZzrC8r2otxi1/mIoTy
	 SwpG/MZrfONAXBgfcB+QYCUpe1hz6gE8x49uG1r6Kp9wJ8Fd/Z9Ib+cNRSAxMED4z+
	 Q27NGeD/V//WKTxtIXLGuQxX4aQOke3MkE9GhDhBSRZehs0qWI7MAFIyLQXTaYkenp
	 y2W/L0UZNFJoA==
Message-ID: <sashiko-outbox-290188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: i2c: Add Qualcomm I2C target
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viken Dadhaniya" <viken.dadhaniya@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-i2c-qcom-slave-v7-1-3a8e5b5a06f7@oss.qualcomm.com>
References: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
 <20261228-i2c-qcom-slave-v7-1-3a8e5b5a06f7@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 09:40:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: i2c: missing i2c-controller.yaml ref in
  qcom,qdu1000-i2c-target
--

commit f6a4013846ac0245ce118c90f9ee8e4a8f19e7b3
Author: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

dt-bindings: i2c: Add Qualcomm I2C target controller

This commit adds the Device Tree binding schema for the Qualcomm I2C
target controller found on QDU1000 and related SoCs.

> diff --git a/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-targe=
t.yaml b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
> new file mode 100644
> index 0000000000000..42a360d90543e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
> @@ -0,0 +1,75 @@

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - interconnects
> +
> +additionalProperties: false

[Severity: Low]
Should this binding reference /schemas/i2c/i2c-controller.yaml# via allOf
and use unevaluatedProperties: false instead of additionalProperties: false?

Without i2c-controller.yaml, dtbs_check will reject #address-cells,
#size-cells, standard I2C controller properties like mctp-controller, and
any static I2C target backend child nodes (such as ipmb-dev or
mctp-i2c-controller) declared under this controller node.

I2C adapters registered with i2c_add_adapter() instantiate static target
backends from child DT nodes via of_i2c_register_devices() when reg sets
I2C_OWN_SLAVE_ADDRESS.  Referencing /schemas/i2c/i2c-controller.yaml# with
unevaluatedProperties: false matches the other I2C controller bindings
(such as qcom,sa8255p-geni-i2c.yaml) while still allowing childless
controller nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-i2c-qcom-s=
lave-v7-0-3a8e5b5a06f7@oss.qualcomm.com?part=3D1
