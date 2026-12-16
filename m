Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428465;
	b=l9Pg3m2NA9fId1ZAQ4KyoPV9X3BM6RhkBG8jivOEQ9Xv0OIlDs7pp3YuQyPEldIPImIe
	 cd0KEB33p2DKeLFX1W+4/wi58SfCkguWFVrcVZP5dIQusODO3pGHBbcwc0FCo9A68Po/H
	 XuS+srD7Em1zdXYGM0Vn86twZM7kZNp2FWPBROxHjo0/v+CHKLVHs600nGOGSg261R272
	 fK6wpRsWH7dZq+TvFsP5yZTVYI6ejt7/6YUZWh/OHbnlS9IoKxaHd4fY/CGDGWdOrIxKS
	 jCX834//cOBlEgQXN7+ctXuGoqYZvwsUcZKp9KA/L/fqTd6ZSWH6LJia0xzErE5hbig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YBPIsL4SPctPpj8OzpzyWC6y8lkVQf4cUKx8h8saQo8=;
	b=hJ3MhVR/vypsUqICL3g0OZYPlLCHKLTY2rO9xxqI7GF68LwemDxCOJU23nSwk7tKetjZ
	 sqQJqJ+i7GnQDeMyILaVAVn8D6lGVBBtTMsyHygJPoa9Ino+9rqde4A5mUeIDBQc8OJfj
	 yC7x69gE05DgC/PL+fPZUd+N4RWw0PQilV6L5Xlc26upIMjCal8TSjyZZGUuMi4CR/3S4
	 w/ah05IK175ImQwc8MPwz8Dx9xktGr9TossPJXVNjj0vW77hD1hkjhXAabzRQCVO2iGpL
	 LCsdMe+idEB3pz+fUHYTjABFjUgByg/eC+EoafeUPO32w0eiEcGLrd3/UoqQ9uneFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYtXOpXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074B8606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYtXOpXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719F21F00936;
	Wed, 16 Dec 2026 13:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428464;
	bh=YBPIsL4SPctPpj8OzpzyWC6y8lkVQf4cUKx8h8saQo8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BYtXOpXML9HEEvV1XOTvseoVKR0hwTi+UKJk4qv5diNvjegUrxuDDccTgIdxlseWc
	 6d5Ssa6IxtOm9MO/yvJhwTaAyWoy/81dsrLN6tNBqFPjJSdyjszXUcVLCmCVKE7i2j
	 +Nd3Tekn3eTNrgwCxdOz0udVf1PBuwmwl2L28zkRP3KgljH7GNBYiL7vi7zKQZwRLL
	 xkgXjB0KzhkZJlzQA/vRZx7XLXdwWO/l8QKexhkgHph0+M/z2DV8zLRxbtz+p2MaQl
	 r7qVLvPFxY+IOyIFSfyvcAjzHE5ad/S5foUvcTHhoFM3JS9SRmLsUhJ3yIzdJAQoW8
	 kIyuu0hCL5R+Q==
Message-ID: <sashiko-outbox-273083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: msm8937: add usb-role-switch
 to usb
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-b4-montana-dts-v4-2-b2dfef9bcbf0@proton.me>
References: <20261216-b4-montana-dts-v4-0-b2dfef9bcbf0@proton.me>
 <20261216-b4-montana-dts-v4-2-b2dfef9bcbf0@proton.me>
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
Date: Wed, 16 Dec 2026 13:41:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: SoC usb-role-switch breaks ChipIdea OTGSC
  VBUS/ID detection
--

commit 6e24f6d3b4dbaa22b617bcf93a81eb9ec52aac69
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: msm8937: add usb-role-switch to usb

This commit adds the usb-role-switch property to the USB controller node
in msm8937.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/=
qcom/msm8937.dtsi
> index 7de6447de48fe..eb73e3c67c88c 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
> @@ -1684,6 +1684,7 @@ usb: usb@78db000 {
>  			ahb-burst-config =3D <0>;
>  			phy-names =3D "usb-phy";
>  			phys =3D <&usb_hs_phy>;
> +			usb-role-switch;
>  			status =3D "disabled";
>  			#reset-cells =3D <1>;
>  		};

[Severity: Medium]
Can setting usb-role-switch in msm8937.dtsi break USB VBUS and ID
detection on boards that do not wire up a role-switch provider?

Unlike dwc3, ci_hdrc_probe() registers ci->role_switch unconditionally
whenever usb-role-switch is present, regardless of dr_mode or whether a
connector port exists.  When ci->role_switch is set, hw_read_otgsc() and
hw_write_otgsc() override hardware OTGSC VBUS/ID status and interrupts:

drivers/usb/chipidea/otg.c:hw_read_otgsc() {
	...
	cable =3D &ci->platdata->vbus_extcon;
	if (!IS_ERR(cable->edev) || ci->role_switch) {
		if (cable->changed)
			val |=3D OTGSC_BSVIS;
		else
			val &=3D ~OTGSC_BSVIS;

		if (cable->connected)
			val |=3D OTGSC_BSV;
		else
			val &=3D ~OTGSC_BSV;
	...
}

hw_write_otgsc() similarly masks out OTGSC_BSVIE and OTGSC_IDIE, and
ci_hdrc_msm_notify_event() forces HS-PHY software session-valid
overrides on controller reset.

On any board enabling &usb with hardware VBUS or ID sensing, gadget
enumeration and ID detection break unless the board deletes
usb-role-switch, because cable->connected stays false and VBUS/ID
interrupts are never enabled.

Fixed-role boards also end up exposing a userspace-writable role switch.

Should usb-role-switch live in the board devicetrees alongside their
connector port node instead, matching the other qcom,ci-hdrc SoC dtsi
files?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-montana=
-dts-v4-0-b2dfef9bcbf0@proton.me?part=3D2
