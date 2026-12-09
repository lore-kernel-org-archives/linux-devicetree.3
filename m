Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808985;
	b=P5ZxQKMApz+NDccjHaGtwHGfGoAOlKhf5jlGcP+pGnFyQzab9Fh2A2z/RbPpBi2s9lBN
	 5PdfvpvWZjzuxc7f7ihZdP8oxsgRmlbejXeclx0uNnorOZer32ZuJI+0aw/uKgPGOqRl8
	 FwDWFs8N4Ih6Wh8hBbMp+zTqz4nWw2U1rZmLL3dQtLlRvY1lg46xpsdvjLJIBUU+1Rk4n
	 ewqGPlF51NlOP9Cjri1COFlfrwEHb/z4makGJaOzzgIO/svFhRFcp1SHj2Et81cVq36q8
	 zvBClxrROYpo+zsXxaWZsVEs+LNvWKbCEyJkTMdDY+Z5XMPwUt2HYJ45t+r6oS/6c8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808985;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0XrEClz1uv3L0Oc6jrc8IT1yTQ82b1Zj/1vPvYoT3bY=;
	b=lTO9wL2g56XNn4WP/KuHymdNythluJy/TtpMob7rGOm0+FraIquyeAAOMWBPqauJq2Oj
	 QRF9DQdyZjUbOuEEFZ7WIdRcAB6q92Z8VEJfKxI4WssZvbWK9PnLTk3ymQiAejk2R3YJD
	 6sxseFnNVSdrCrRGagnRPt2gF1ThCUKgZ847lYxe3T8g8tU2VCnZlM/7OoUO1KmTabR7Z
	 j5eGgoz7n8I7nvUxIeunP8ButsD962GOp0SwqgriSLSikXTTNkys6gQtSVB9yrE2fombN
	 zx7FjUoF1vjGyaa3c23sZ+NBy9rrvxVmxs/1ixyN8mQHe1gDLQ1arZqS1giOG9O7j6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hDmj8/Qy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C33606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDmj8/Qy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06DB71F0092B;
	Wed,  9 Dec 2026 09:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808984;
	bh=0XrEClz1uv3L0Oc6jrc8IT1yTQ82b1Zj/1vPvYoT3bY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hDmj8/QyLhGH9Q7wJfotkeUHUz2xFLHL7YemXfxVieJrDyR88Td6p/YkWXgdc4Oa1
	 tyZSmISSiFBUnH0kXdKpYfde8zOAuvLs/OYLEB54nVA4aRGk1Qg1jtkG8/YSko3WpR
	 CNZTRiUeyaSxUGnegKpBGwVYi3v2m47bB1iFwfVMv+ary/293UZ73oT7JUp2+a7TqH
	 LidJfZQ/FUPIRMVjMsQXVc1zZQkXcAcvhNBmVCiAAAZhfhVIxMWqZjwaajHCyvmtSI
	 13+STXAjqFnfDZruiRavkvrQ6Wt/LkXKfI9A7Oi1IWu/TbI7cFZJcWmRyufwoDqanz
	 HDO1gQ8sddd7Q==
Date: Wed, 9 Dec 2026 10:36:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>
Cc: Iago Toral <itoral@igalia.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Melissa Wen <mwen@igalia.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Nicolas Saenz Julienne <nsaenz@kernel.org>, kernel-dev@igalia.com, dri-devel@lists.freedesktop.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278
Message-ID: <20261209-sensible-dexterous-turaco-afbed1@quoll>
References: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
 <20261205-v3d-remove-33-41-v2-2-b87873c45c88@igalia.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261205-v3d-remove-33-41-v2-2-b87873c45c88@igalia.com>

On Sat, Dec 05, 2026 at 12:21:44PM -0300, Ma=C3=ADra Canal wrote:
> V3D 3.3 (BCM7268) and V3D 4.1 (BCM7278) have no in-tree or out-of-tree
> device tree users and are no longer supported by the V3D driver. Remove
> their compatibles.
>=20
> The remaining SoCs, BCM2711 and BCM2712, reset V3D through the reset
> controller, as they don't have bridge registers, so make "resets" require=
d.
> As their register lists only differ by the SMS region, describe them once
> and constrain the number of entries per compatible.
>=20
> Signed-off-by: Ma=C3=ADra Canal <mcanal@igalia.com>
> ---
>  .../devicetree/bindings/gpu/brcm,bcm-v3d.yaml      | 87 ++++++----------=
------
>  1 file changed, 24 insertions(+), 63 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

