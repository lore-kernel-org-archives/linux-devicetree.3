Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197241;
	b=goazvcyVJwOqZn3T3ShQ0DoMwWyMofwskpjh7y7GWH6xCpbqCs2+SlhFCb1bO63hX2OJ
	 QYziI9xQyPYOzSAzvgSzm0lKCS8G0+gk6FiwlJLEygNAO+loDyYcyRHMUtncYUGvN6QiC
	 OEeDYqsncR9Hj2o4wtYpeMPpFIfD1YdoeftnJV7VDyWndgsaQXODPVuf4r6ju/Cw+fnoN
	 4VFP8gobEjxgMT0duapT11mhAL9qThePW/x+C7tYG8UPFVZac4FzGp5mmJUbg+pjxK91V
	 rLDjRs+UVICKP3qb22uPwr2as2KoYLegxSNFg2IRy98nRN4lXna7/9wTr7kFsuq91MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197241;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P0anwq1KBP13C1uYH15xhLWd2XtghUG9COkZMFtx63w=;
	b=4lZXYl2q3hIctipRn4Dqv6EclTzqtpeVmA1ddNE+hPEkK1LZynxvDRh5X8vS6jKPRQSj
	 m7RdH/T8z+15oBI+A7PyGPloZy8Ro0m7mzq5wKrCIgJRdcJqpLsnARDU3ZTpRYbFLnkjv
	 Zb958O+Rp604MRWrEPOs+b7N0VINuWnCoyyL+xABJN2Be5jpdueJugGBKonPohQjtbFEg
	 C+E/uQlF1e0WERzXXwX1fPu554SCT7ny0yPuC3R7xxDwIZne0a5w++hhkVUKT9QWpl8JI
	 9pX/w3nsM5plU3MHHitTidbxxocCsww8G/Wh1NKeK9anx0dtvLAASVFHmtXV76jpwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mx+P15bj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1228606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mx+P15bj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8EF1F00936;
	Sun, 13 Dec 2026 21:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197240;
	bh=P0anwq1KBP13C1uYH15xhLWd2XtghUG9COkZMFtx63w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mx+P15bjTWPL/iAnxn2tibUN+/TJ9k3+lx+XDN9tkMjz/XS5x0skFSCs5dNzx6B+k
	 ncfhHcOMXeQSCSvAks+jbf9ENPsPA7YHCTdBui1Oq/1E3aOu7a1R+BX5mLD9tgO9YX
	 RyVWNLRYjcvpMaBNgMzMtwB2qZxurC1w6KXZlJXTZGvwwt0m6B09sH8eMOiABm36hK
	 NLEubei+4TS5IZYCTy+ky6S/uQPr9xDDBU/+dAVXaSUmjab3NyK04tOFUbWdXsIG9+
	 lbSgOp54RJheGyHfVP0enE8zb+a7NfAckS1L6v/rVAXzSjQWScehdxy6uXHswCq3I6
	 YL1pfEcMx4Obw==
Message-ID: <sashiko-outbox-267285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a:
 Add NT36525 CSOT panel
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWRpbCBIw7xzcmV2IFRlcGU=?= <tadilhusrev@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
References: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
 <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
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
Date: Sun, 13 Dec 2026 21:27:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: panel: inaccurate active-high reset polarity for
  Tianma panel
--

commit cc12ae11d7d6b63d6a47a0ba4586d47f2c4328a5
Author: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel

This commit adds the Samsung Galaxy XCover5 CSOT NT36525 DSI panel to the
Novatek NT36672A binding and makes the port property required only for the
NT36672A panel.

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
Is the reset line actually active high for the Tianma panel?

The only in-tree user (sdm845-xiaomi-beryllium-common.dtsi, inherited by
sdm845-xiaomi-beryllium-tianma.dts) sets reset-gpios to GPIO_ACTIVE_LOW.
In panel-novatek-nt36672a.c, nt36672a_panel_power_on() asserts reset with
1 and releases it with 0, matching active-low semantics and panel-common.ya=
ml.

A board DTS following this description for the Tianma panel would configure
GPIO_ACTIVE_HIGH and hold reset asserted during init and normal operation.
Since both panels use an active-low reset, this description can drop the
per-panel polarity split (and the Tianma example still has GPIO_ACTIVE_HIGH=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nt36525-v6=
-0-3f77e955d590@gmail.com?part=3D1
