Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441546;
	b=rLd4U3B0UVDn/DNrRFgWWX7LYRERR9MfYhq11B8CrnGyxeZBO5+BpECw1plxNWN5ESZL
	 6bUNTO69M40mJJTiD+1UYoVdAgn/Y8i5P6vV5hLw2l/g1bR+4X9RdY6faF2ZLifZYNJ0J
	 O1GRPftUvmDvlpzjn5rb0VNDhWglEZuubQq/nq9AMt1KO0t22n15197Vmd87nwH8HO6h7
	 xk0q1e+MS7LIvrzuCiOIgExXgF2+JvZQSX4fIl+uYmjNuvx9fZzPrc8L1H8/BSHuj9di6
	 OneQKSz1tixpcTiBflIgaIJdOsZboEmRIzPTKgnzPfxFCe9xNrH83kLJkTfozGywQ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Vyu4cAUGX1X3aoxyofHsQHr4eqpxhVlQGSwv0ZookeE=;
	b=Vihw6RipuPUOi4ZdXVQmlR6ddbYKZUmmWREWv5e4MjA6CCTQCoMGJzGoDZzegsu1oM4g
	 +S0pj+OisBqnxY4dSy9cQ2Tapz2FQTpRj3/FOoMkPQkmrM/VcZBIu6tJB287wWUf0IYHW
	 YmPVC4I3Kdels+6/AP4vY5F+45GSkKm5G0ktUZcIInDkxdr5SQ2u7yQ56veN1TNL9fW70
	 5suscmuHOXYZHHGKggRadNiKXTL3ea+sjaq/a9RQTkZ/mFZMlQUJJl2hfGn/uZOAyDYCa
	 KDj0Srr2mRvGQZT0gJk0TQUBQnXWcguKbD7KCuDWBjVAxc3XRe3csmsJypKcSSTrGfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DzcYtI/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B079E606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 03:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzcYtI/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D0E41F0092B;
	Sat,  5 Dec 2026 03:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441546;
	bh=Vyu4cAUGX1X3aoxyofHsQHr4eqpxhVlQGSwv0ZookeE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DzcYtI/vCCsU2SKdP2AbTSv3+z//zI3Z52nrZrQNvDzahffCUopKlI3EiWh1we3gv
	 mFig64zMsDEaJ3OzHXkXbBQIk2lOEPXYnf+QpfiS58jHgpnits0R5M84iVrCIUWUvW
	 DnF19tfIqwPGJPaV8o4GQXQD65f+QxzuV2inQS92q/fbGHVXhQRtgclREfBcRNI+bI
	 LhHe6NGLkZZ918kbM0J3YGtUgRGKtypMIFav+i6PbV7hmh2bNfF5CjMxhQd2JyjCdn
	 U+7K41bgq2rMppuzWbRVWUajqip2XgjHO7V9YwIL/UaCN0jsFM0odf7k120c0TbW9+
	 OSLicpXW+s30w==
Message-ID: <sashiko-outbox-250984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: display: panel: novatek,nt36672a:
 Add NT36525 CSOT panel
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWRpbCBIw7xzcmV2IFRlcGU=?= <tadilhusrev@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-nt36525-v5-1-8c3f07ee3311@gmail.com>
References: <20261205-nt36525-v5-0-8c3f07ee3311@gmail.com>
 <20261205-nt36525-v5-1-8c3f07ee3311@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:32:25 +0000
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
- [Low] dt-bindings: panel: inaccurate active-high reset polarity for
  Tianma panel
--

commit be90f8e4429d4afbd5be8d48dedae0be27654ffe
Author: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel

This commit extends the Novatek NT36672A panel DT binding to also cover
the NT36525-based CSOT panel used in the Samsung Galaxy XCover5, making
the port property required only for NT36672A.

> diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36=
672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672=
a.yaml
> index 5d16d85117254..b7e077e0f4835 100644
> --- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.ya=
ml
> +++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.ya=
ml

[ ... ]

> @@ -35,7 +39,8 @@ properties:
>    reset-gpios:
>      maxItems: 1
>      description: phandle of gpio for reset line - This should be 8mA, gp=
io
> -      can be configured using mux, pinctrl, pinctrl-names (active high)
> +      can be configured using mux, pinctrl, pinctrl-names. Active high f=
or the
> +      Tianma panel, active low for the Samsung Galaxy XCover5 panel.

[Severity: Low]
Is the reset-gpios polarity for the Tianma panel actually active high?

The only in-tree user of tianma,fhd-video
(sdm845-xiaomi-beryllium-common.dtsi) specifies GPIO_ACTIVE_LOW.  In
panel-novatek-nt36672a.c, nt36672a_panel_power_on() asserts reset with 1
and releases it with 0 before init, matching active-low reset semantics.

Following the documented active-high polarity would leave the Tianma
panel held in reset during initialization.  Since panel-common.yaml
already defines reset-gpios as active low, both panels share the same
polarity and this distinction can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-nt36525-v5=
-0-8c3f07ee3311@gmail.com?part=3D1
