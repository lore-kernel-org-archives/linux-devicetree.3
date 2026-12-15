Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310101;
	b=wpz++h7XpZabRgTRyjzdbhkUT4njJKHTmS+WaUq0BiSZulx/0SMdm8ibc/uPm5HfDpTU
	 zXNAtv73OHCgHaHCinjHFOSonYbTTGRJOUlVctAyi5/MNTOTDfg9S6t442DEdouXIx7nd
	 6hc6M40WoTIF711TCEID4aygpp/t99wIceSbPfab4mikRuYtR4qt8tI8S5I6aITrdnciN
	 DQzPrw8SA30ngcsV/lMfconIaiVnyIHYTFxPI36haplYUkBMOyS/CjZv3l9UprPoWqt88
	 16vjnIXtuQjE5YtkewatoBozDIDHMw6IfwwI2JoPi9g9hBqedtl3SE/B+fdd2hPrSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310101;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=4+PRmpn9FGPPxKp7yrU69LP2iLqapNeLXJmA1uNyrEQ=;
	b=q9osuUY9IRw1qMqDdUuQdRfiXK4st4T5LFUmaJQxOT6Utbyl697z1iPHrajTTNp30de1
	 p/Rh6WitZus56T1MDoU+k5zGX+7hWSC2kBHaWtqbb6e16Ayg0PnLtNgnJWeSjHnYIzO8a
	 Bx7ZacE5cOm7hULBLidklHi169CKl5lLb8r4yp2DzeE9qGJUF7oggwE3O0PdxOdUcoSEO
	 rzA7dav0w5ptj9qwZn/ksZn5UiYBPi7o8PVotr9ItWQawUqpNLTiU0l5t95Q6R7+goEoi
	 QehhCkmEiEs9JGNE3h+Fbx+Jqs2D2KBUVgphuGHBL+Cgrx9LFSM/yMz+K5SGflIIUKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJhSlAfI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C296D606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJhSlAfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E241F01564;
	Tue, 15 Dec 2026 04:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310101;
	bh=4+PRmpn9FGPPxKp7yrU69LP2iLqapNeLXJmA1uNyrEQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IJhSlAfIP28OOjiCJ+7UWDf6Hx4Vpf5NW3LHxnJmwj4fD+ewSamF0c8A4+9DbcsOl
	 75fwtdinv2wczlx1zjELiyHqBhz0fwsjG4dYugwwVWbHvNWVgF1RPWr8CMOYUaDQqs
	 XBRoViwd4ouVEMYTGhbLZaArEg8PmRcl17UXTyt2WCVUOQHOF+TuQCyIxpVPfMDX2N
	 P7hZRTs6YExq511y+v/mkseSC0ImY6t8rcWxwFfI/HBPo34YMefA+iXS2McjosjfR1
	 musfv3/rD5tbfajSTCYDLNAWJCyBloy2a8bdftWXM/OgFBU1PifnjyRp9TEUwQQOIv
	 Jchw/7hxWsSKQ==
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: display: simple: Add EDT
 ETML1010G0DKA panel
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fabio Estevam <festevam@gmail.com>
Cc: neil.armstrong@linaro.org, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, LW@karo-electronics.de, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261211232833.1103571-1-festevam@gmail.com>
References: <20261211232833.1103571-1-festevam@gmail.com>
Date: Tue, 15 Dec 2026 05:48:17 +0100
Message-Id: <179731009766.23258.3133550561083871566.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-11 20:28 -0300, Fabio Estevam wrote:
> Document the EDT ETML1010G0DKA 10.1-inch 1280x800 LVDS panel.
> 
> Signed-off-by: Fabio Estevam <festevam@gmail.com>
> ---
>  .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
