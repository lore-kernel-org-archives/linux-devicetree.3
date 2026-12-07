Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675715;
	b=Oek45Fluqy0dVicDBsY+I26oModopc/Wx2dPUewmFN0OFwqiVPptYxfA+SKV1TDQqeuN
	 DAf9fz5wlUoahfbHfNqa4ipOWKwmfPJnEqhJUC/3PRhPEHCLWI5FBk1MubYzHGLEoTVs/
	 p+ll49z/8XQ7A9q4Us8m3shOyP4/79L6g+4HnpeWtqCJDvHjditHPCQ/cNG1JJFmWyByp
	 AxnsU6SChKD8VO95hmJaZcvZF5+8tVXS11G2tAt4UCMuSPopquxpfBQPKQuo1GJOl2svn
	 Sf+Cbw/fErf2A52dgnNrp6YyTgtSJOdW/zuP0qHoJgtmbm//DNObv+C1aekC/tJ+47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=t5YMYmCMsT/neSNkTBpmSFmUM7VpyScGPXEBfc/P+nI=;
	b=zbnTKlyD+nu/Q9EYevjJOlFEXqSbKgp2EHGas5GoeCoSDSYO7u3EpGoY4HSk9MFB1qn5
	 rt1rPR9Drc5JY/8XQSN7YH5IC5f+f3oUvsTTkUnH0DD/93uCWF2iy1GH/GcHwo/0VzTQH
	 lgz9nLJRPMOV2Qxe5fo/fBnlCwtuN2477tt2p2CSccdwDefxzpzpGOYCfZWqZneYKMfEu
	 Aibais7AlPFQ1OWtmX79JeQHJ+kRE1slDzv+cbWaq+9xUAJEhB0r3F45xXirXlEPndxEy
	 nuQ23iFYA9M8rZtbW0KJo+KbYqcvn7v4585MWfH14Fv+yyZsd+EudwmnfDbYUFk8B0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0lVqF+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EE4606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0lVqF+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095B71F00A20;
	Mon,  7 Dec 2026 20:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675715;
	bh=t5YMYmCMsT/neSNkTBpmSFmUM7VpyScGPXEBfc/P+nI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N0lVqF+xrahssr4uGuWAQbmrk6kWi7OXMwVHI5Pu45QPuk5k+WzLy+fyfM9mNlVzQ
	 iP1MpwYMhSenbWaS3I2MgFdMAqdVP3vKPB3X/wGKR+Xu87jX1nJWDmmhrX8ZISIv28
	 UqN2e7X/hJ609s8tcO+AajV/njFe4DV0jjKRtPsOcFvUp32D12LPM2gwNS/r7SjPh/
	 1HOQZpVJSK4wPBAb7p90PK2eiHoK9U4DzumIc6+n1J+5UrfB/hdBGl4t0R7NOkHvH7
	 iXl0h/wQ8YrkkFveNOc62lz/gtCtx5GaJYZy5evO/votw6u1Sj8QbeqqU0bLT+Pl9T
	 514peHC+GYlKg==
Message-ID: <sashiko-outbox-255033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261207-b4-cs7542-nand-v11-2-758666f732ca@gmail.com>
References: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
 <20261207-b4-cs7542-nand-v11-2-758666f732ca@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:35:14 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mtd: Non-standard flash-controller nodename pattern
  constraint
--

commit 5e9cfb6dc051f51660fb3eb8e82f6349d5ef66c3
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: mtd: Describe the Cortina CS7542 flash controller

This commit adds a Devicetree binding schema for the Cortina Systems
CS7542 flash controller, covering its registers, banked data aperture,
clock, interrupt, reset, and NAND controller child node.

> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.y=
aml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> new file mode 100644
> index 0000000000000..6015b5a26b353
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> @@ -0,0 +1,114 @@

[ ... ]

> +properties:
> +  $nodename:
> +    pattern: "^flash-controller@[0-9a-f]+$"

[Severity: Low]
Should $nodename use the standard memory-controller generic node name
instead of flash-controller?

No other binding in the tree uses flash-controller.  Existing
multi-interface flash controllers such as fsl,ifc.yaml use
memory-controller@<addr> per the Devicetree Specification generic node
names.  Constraining $nodename to ^flash-controller@[0-9a-f]+$ rejects
DTS nodes using the standard name, and the example node would need to
match as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-cs7542-=
nand-v11-0-758666f732ca@gmail.com?part=3D2
