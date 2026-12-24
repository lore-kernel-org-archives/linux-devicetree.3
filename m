Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102536;
	b=MzRTc/mqlAGacDZhx15PNbygA0T1MSKeU06ywhA+eLTKWgIdfLzhPTkBrio/M//Tehfv
	 eJm42gAXH/vCVKOcyUxxG+CPbAcyKx9FDX4rHnRNT/LD8Uf7Vy/wLMNzGbDttY04Jz72x
	 JBco+bvO7rAH/6vv8+XjaI42VkjZWGW71gfrSGkybeFeZYjfMr5uy0EIYYfupfhzvuEEJ
	 Oc4Zh37KK0bOCh9aF1NjNnfZZyGG4ziK5GYabouU3Q3MIA90mF4zAcd+hA8+ITavJNd6z
	 NjjJCk1DsWa7ikV2U0trXUeHi4DQvDljNK+HITQa7NgB3Ofj/eijXu5N6uWO65cqyUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CrgZPjWN0fkSBohnnGMlDXU6BlZNHZrdAVucWNuRQJ4=;
	b=KBwW//Ny9FAmKLM3u8ggoEmtwnhRkMgKS4T9yyc+rTBJ/TTL0GyrTGEGy8wfpbL3h77z
	 I/wUBHBe/M6E10yZSpJxk/vg54uYH6U38RBcYUVlonLrmfFOihG4QRwumIOBJPpgsbTdb
	 b/nTjS6rNXvGpDrfjGvkk3EhlXkKDPMgqZoCq/hyFvWCN89/+IbH/w7PKAVKfyKxmoQb+
	 IjkXivZcx/dO5QWdsX1QLm5/cGxLZIsyhQG44KGFn0wUT4oAkfIA7M/tgr81sE55NAHpa
	 T82y0Ei6vTcdgilGyU09T0S8Wz9CWzQXBMMf5TCFB18Aku4I2B0Taq8dayLxaWytagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lT5TzWHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B7E606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lT5TzWHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4D91F000D9;
	Thu, 24 Dec 2026 08:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102535;
	bh=CrgZPjWN0fkSBohnnGMlDXU6BlZNHZrdAVucWNuRQJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lT5TzWHj+VDwCbQNKwSeP4YKyWVZm7G1GlLkkGyApLTVl4sWvTyAnjzzrjDfMrIE6
	 RBWEkmBzCbn40AXo0j+8GxlxRwnbYfjGdAiP9r+M6NxlMYopqOVGorV9YFp17fROEZ
	 GpVZg9inAnVy02mXYZGpSHgNsrfrX0rtIxsZklObe4kJk+516YK5Xg3xj7EV3Mvp7v
	 tCI7usfBmemq2SJiqQdLc2g1bpMz//PwIUZ+KyMv0AmiqmivXky4JBae6GGindFJbw
	 kJ1LuFd9nVZBBaAVjdGFmm7rgfopwA6Mk7419UOm56IadYTKXDh0zhuxnV3v2Y66l7
	 NqnY0plauyZlg==
Message-ID: <sashiko-outbox-287089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: display: himax,hx83112a: Add Retroid
 Pocket Duo Lite top panel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-duolite-top-panel-v1-1-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
 <20261224-duolite-top-panel-v1-1-a06d7cbf8022@gmail.com>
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
Date: Thu, 24 Dec 2026 08:55:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: himax,hx83112a: commit message falsely claims
  rotation added
- [Low] dt-bindings: himax,hx83112a: new supplies lack per-panel rules
  and docs
--

commit 8041172172d5a06e647901f000736d7f707df3c3
Author: Aaron Kling <webgeek1234@gmail.com>

dt-bindings: display: himax,hx83112a: Add Retroid Pocket Duo Lite top panel

This commit adds the retroidpocket,duolite-panel-top compatible string and
three additional supply properties (vci-supply, vdd-supply, and vddio-suppl=
y)
to the Himax HX83112A panel binding.

> The panel is rotation 270 degrees to
> natural, so also add rotation as an allowed property.

[Severity: Low]
Does this sentence match the diff?  The patch does not touch rotation,
and panel-common.yaml already permits it via allOf and
unevaluatedProperties: false, so this sentence can be dropped.

> diff --git a/Documentation/devicetree/bindings/display/panel/himax,hx8311=
2a.yaml b/Documentation/devicetree/bindings/display/panel/himax,hx83112a.ya=
ml
> index 008a94608c424..9036dadd7f64f 100644
> --- a/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml

[ ... ]

> @@ -33,6 +36,10 @@ properties:
>    vsp-supply:
>      description: Negative source voltage rail
> =20
> +  vci-supply: true
> +  vdd-supply: true
> +  vddio-supply: true
> +
>  required:
>    - compatible
>    - reg

[Severity: Low]
Should vci-supply, vdd-supply, and vddio-supply be constrained per
compatible with if/then rules instead of being globally optional?

Commit "drm/panel: himax-hx83112a: Add Retroid Pocket Duo Lite Top Panel"
unconditionally requests all six supplies for retroidpocket,duolite-panel-t=
op,
whereas djn,9a-3r063-1102b only has the original three rails.  Leaving them
globally optional weakens dtbs_check for both panels.

These three properties also lack descriptions explaining which physical
rails they represent and how vdd-supply and vddio-supply differ from
vdd1-supply.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-duolite-to=
p-panel-v1-0-a06d7cbf8022@gmail.com?part=3D1
