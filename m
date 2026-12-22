Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927838;
	b=sjlH2tHPLxrxh4JI6KA22Q/ZAvIWlU7+nT2MrRitCT/TkNkJJS3OlkXmYfAXXu2RctCo
	 Dy0jEEPZpox8KEFGOxvjCBksQUhwrPp0arlESk4UBXdKo6/GYs4W2KCbb9U3MBQXWf3yn
	 XzvDLfkePgVEWIFwjBkbBt76CyugGh9o+MKbtWnbTY9oDSE8o/uw5MAE2grRDB4phokEI
	 5fK39oFZcibyWxuGCl1k8rL/lw6a7ekGVg2r2egin6Kxobbr8i+aA9H5+jESv/KYPwaW/
	 5CRZgjHMc90oj59/+jEWxcFWiaTjK9T4+ocQLhjz2JsyNbPn8QzIot6l75WU0xXIDWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zCCcdHrc58gJ6L21mlY8ayi19Y68Z1+0rfKTMzHsdnY=;
	b=18iX294fSKozE+4N8qowa8qm8cjvGqRAjgIXozwJ/4oAkJiSVvaHOxEJc0/Np3NUG91G
	 HwkYG6Oo8zBjtJoO+ykt0rB0ECRs67OQ3cfgbVFziuU3ClX8ITsHnOhLCwcGqSxzJlCRg
	 rve1sS2YNfJkhBz2UjBY3e6U2IFAko3QsGi19A3Q18co2paQnsF9jsGlbIiESbAEFAGWP
	 8To7wYmFywF6on6W0FT3aRy3rfguz2SCM3djMnkQcL0FNmgaX9Xk+9zSZshlHzS/XSTGw
	 C8zAQ6cmbC9/fXc4Wysn25PeKN0JPiQWZKuCjVvRDTFdv/2tUIkva3mwjjT8qIRvpWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+WgJkvn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C714606A333;
	Tue, 22 Dec 2026 08:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+WgJkvn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ECC31F000D9;
	Tue, 22 Dec 2026 08:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927837;
	bh=zCCcdHrc58gJ6L21mlY8ayi19Y68Z1+0rfKTMzHsdnY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h+WgJkvnaA4CIGfX4RG4781pMdt6rAlgH8JAeMq2Ipk0/q/UQyFfWoC8oy7hJBhpe
	 9QrAjb/h2G0Tx5vwuLjwBFyHzR+Ru2loqWMjHqD9Ur2syyrAuaxbNH5nsbjxleZYej
	 NWQTOUMKgszsJjU67G/Lg/cMuksfYKw6oc/yknZGS3nMcwwYxOKRYny6fkjARXK4Bg
	 IwRtftzmF43VQQqhw69vJ50S2WBJ2B0YkalFB7W37Nnvfn3RON2l0bckmd8CUx8FHR
	 mP+jSxuSEpH275hs1EIAQWKYwHV2wFaZr5xqBiO7Lsdy3VaW9IE8A2oaVxWk52Ns74
	 kigvx3ZJOHxbQ==
Message-ID: <sashiko-outbox-283976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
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
Date: Tue, 22 Dec 2026 08:23:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: i2c: inline opp-table child triggers dev_err() in
  cci_probe()
--

commit e7fcc6edf48a55c5fde07daf72b56cb20f295721
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

dt-bindings: i2c: qcom-cci: Document opp table properties

This commit adds the operating-points-v2 and opp-table properties to the
Qualcomm CCI I2C controller Device Tree binding schema.

> diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Do=
cumentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> index 6cab4c81339f5..fb076c82d93df 100644
> --- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> +++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> @@ -71,6 +71,10 @@ properties:
>    power-domains:
>      maxItems: 1
> =20
> +  operating-points-v2: true
> +  opp-table:
> +    type: object
> +
>    reg:
>      maxItems: 1

[Severity: Low]
Does allowing an inline opp-table child node here cause cci_probe() to
log a spurious error?

cci_probe() iterates over every available child node without filtering
for i2c-bus subnodes:

drivers/i2c/busses/i2c-qcom-cci.c:cci_probe() {
    ...
	for_each_available_child_of_node_scoped(dev->of_node, child) {
		struct cci_master *master;
		u32 idx;

		ret =3D of_property_read_u32(child, "reg", &idx);
		if (ret) {
			dev_err(dev, "%pOF invalid 'reg' property", child);
			continue;
		}
    ...
}

Since an inline opp-table child node has no reg property, every probe of
a platform using one logs an "invalid 'reg' property" error.  Either
cci_probe() should filter for i2c-bus child nodes, or the binding should
only allow external OPP tables via operating-points-v2 until the driver
handles non-bus children cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-msm8952-ca=
mss-support-v1-0-a709c141d393@mainlining.org?part=3D1
