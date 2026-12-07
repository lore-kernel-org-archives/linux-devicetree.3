Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629439;
	b=5BQ7AWXEB79narzmKSAxqskONOH09BQnik1+6WiVB59I0mYy25R1zaAsbi9ejQcoXbKc
	 p9CS9b2riESUDQRuu3tU3rMRcXdZHYoZskvBB8VjBlw/PPa8Y8hwU2F5uz7wNxSPgVrc4
	 Jl9QNP6ovVfOfvySr7BW8TUxMPEITrnc1XcUxsgkh1ZWXxXNHbdtrAwvUqEXClXDX9C/T
	 iHXT9VDxDRd9YmRKj+D1AH6iMacjsrkzO+YurmRVG+tzEHET4Kjyly05zkbN6aZZxlXqy
	 xvwDePKAGmy7pAVYXCMqOi5QgzfcF+5qFlXU6uqB/A0wwhaUubglnav4ZEZIhpyzIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FDHPkx9N/+B4UdEjcnrZfMs6l5De5f071Gjcudi0vmc=;
	b=n6MgmC3fec6SHjYGbi2u1S1hWGWff7HaDUO8IgxKmwB71l1jvhIpFqbxFfLcB7CPwHOr
	 10o2BeZEUSMdNSb8Ob9Hay1hXPIriEDr31bmiIPC5AmkOyi8eY8BCLs77MAmdk35G5UHa
	 Jha7ZsFrHp9rhg1LJ/3DUkUtl/B+IaET9dCciUX0PaoA6IjwIPIhSor3NvDPU7qtUFdM1
	 hGxI3ppV25js8/ybGAKeOHVPE0lrJGkfYdYIV2X5WOVin1rcikane72WTyRTuUNNttFs2
	 dGD9VZ0IcoJE0PVmhSs34IKSk/HmXEd2W7ChAn+TLLGQ5rfPlHizDWEH9qG/l+0hE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDKSFQuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B725606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 07:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDKSFQuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7F5D1F00936;
	Mon,  7 Dec 2026 07:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629439;
	bh=FDHPkx9N/+B4UdEjcnrZfMs6l5De5f071Gjcudi0vmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GDKSFQuNlcmAuN1AnRT+k40gNhNqzAQEY9FKsHCklX+JibC64VHzuTxDg2LvaKGDg
	 iL8Qp2XCi5tcDmaO6awHzq7BS102JbqRPDocpsAEe7EoM9iodeuSEnnM/zILrHkSXG
	 QsPbYYVWFWb+aAGPm8LpX8kTa2CXCP3pes0pBwsl/BzxJy7f7mP8TpRSdMUcRo20Ia
	 5LDftnTDM5g9ei/XagsKMpJPCskStX3J0XNH9o1xT/zu2Vh9ppezfeXw2mjYeIEe/b
	 NuUAGGQ+P+X41cPKeh5HGO3QAyWyl1H7rv3bhhKxdJ7xGKMtg3AnLE/LIXxqzt62WW
	 B/KRFMlqdpBjw==
Message-ID: <sashiko-outbox-253501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: display: panel: add optional
 wled-supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-wled-supply-series-v2-1-8bec8c11c578@oss.qualcomm.com>
References: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
 <20261207-wled-supply-series-v2-1-8bec8c11c578@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:43:58 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: display: panel: inverted wled-supply description
  and name
- [Medium] dt-bindings: ili7807s: wled-supply models WLED enable GPIO
  despite v1 NAK
- [Low] dt-bindings: display: panel: commit subject omits
  ilitek,ili7807s prefix
--

commit 1a6cb0bd21eff705691130b648b409f29cd4ddea
Author: Arpit Saini <arpit.saini@oss.qualcomm.com>

dt-bindings: display: panel: add optional wled-supply

This commit adds an optional wled-supply property to the Ilitek ILI7807S
panel devicetree binding and updates the binding example to reference it.

> dt-bindings: display: panel: add optional wled-supply

[Severity: Low]
This patch only modifies ilitek,ili7807s.yaml, so the subject should
include the ilitek,ili7807s prefix rather than reading like a common
panel binding change.

> diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili78=
07s.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.=
yaml
> index ba8c5bbf8ffc4..eeb15da4895d5 100644
> --- a/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
> @@ -34,6 +34,10 @@ properties:
>      description: Negative LCD bias supply (AVEE), typically -5.5V
>        (range -6.3V to -4.5V)
> =20
> +  wled-supply:
> +    description: Supply for the external WLED driver that powers the pan=
el
> +      backlight, in case brightness is managed over DCS
> +
>  required:
>    - compatible
>    - reg

[Severity: Medium]
As reported by Krzysztof Kozlowski on v1 [1], does wled-supply belong on
the ILI7807S panel binding when it represents the enable GPIO
(LCD_BKLT_EN) of a separate external WLED driver IC rather than a supply
pin on the panel controller?

Representing an external backlight driver's enable GPIO as a regulator
supply encodes a workaround into permanent DT ABI.  Instead, the external
WLED IC should be modeled as a gpio-backlight device referenced through
the standard backlight phandle inherited from panel-common.yaml.

While ili7807s_probe() currently skips creating the DCS backlight when
drm_panel_of_backlight() sets ctx->panel.backlight, combining an on/off
external backlight with DCS brightness needs driver or framework support
rather than a regulator workaround in the binding.

[Severity: Medium]
Even if a regulator supply property were kept on this binding, should the
name and description refer to the panel's backlight power rail instead of
the external WLED driver IC?

The description currently reads as a supply feeding the external WLED
driver rather than the backlight power rail entering the panel, inverting
the supply topology.  The name wled-supply also leaks a board-level
external component name into permanent DT ABI.

For the same pattern of an optional backlight rail with DCS brightness,
himax,hx83121a.yaml uses bl-supply, added in b817a59c2afc ("dt-bindings:
display: panel: himax,hx83121a: add optional bl supply"), describing the
power supply for the panel backlight.

[1] https://lore.kernel.org/r/20261001-private-wooden-chachalaca-51aa57@quo=
ll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-wled-suppl=
y-series-v2-0-8bec8c11c578@oss.qualcomm.com?part=3D1
