Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831191;
	b=2hKxUjq0MFwqm5e7eoJU9HQE5OYK1lFORXI9ZTs4UAqOfAaYI9DLKHYpHXM4E3bqray6
	 gGS6KrVBRAWa8T3oj/uofkUNrXl2VY7t4pcY70w9fZpQXnhZtIzG2oN08MXjypDHhR6dv
	 lomU1rlpbIi14/z68feNdX2RV/kCoPJlfKTCAfSzbcs+hTZW/82T8EeUeScFEcuM3LGPY
	 9T2FBGO169wZgbjSRsPauXDUvJoRy8glNOgFw6Lt9lno4djCP4/xvtVz7W5UgQM12tlht
	 3SnnJ+9NV6AFvWo0X8lTNrIZfiQ7vW89O7eZd5i9L7PZIBNJv1mO+kxAf07J4yTsk2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yClzAt37ZXT6gSTsF1FUvtV8e+7oN/fr59/r6SDp4G0=;
	b=4gcm5+Zy9blCwQ2efmWFDfTxQ+6WWLziVWdoS+lHTrIXf8RPtPdaHMIgBSj8q/kBEUeS
	 ZCqNsNS9LvL+SXI+ZnLeQq6ozvdX5hLSxjW+aW3DH2BbIn4pUzZda6z+J1qve1IXzHAOK
	 9ZxnnS2aTYp7a/AjCnUShm3kLaoAB2JHGaK00dxOF+kWEdedzUGWntJ2k1lo+SlYwXSOp
	 VXsV2l4fEGyjzK/ryKkeD4378Oya79PRUIgzazLCau2bdSINX+F4dzDt3V645prGy/3VA
	 a/n+q17ySZBJ35fHY25V7F01QKmPXu0TULZsrTX3El10/mfqBQz9tlBvWUqdBHDuqQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yg5O87XR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5EB606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yg5O87XR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3041F00A11;
	Wed,  9 Dec 2026 15:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831191;
	bh=yClzAt37ZXT6gSTsF1FUvtV8e+7oN/fr59/r6SDp4G0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yg5O87XR9MMUbap17m+td0OV0TidOHYOsYQq4n/qtq0ZuXk0TkCJJztt3hKT1IsHD
	 eMuuSdR4W04uIGuHQ0unrbttrbjqWfsnk1ovoPX7EewxpDJ0kItXOmlg+veAvCnLs2
	 XTjkTWLQRtlfnnrHsTKabIddSGD6OamGZK/XHfTII/BJ213xsx4M60Ic/X6CplMnWI
	 VL73EJMoGTgET4IYzMGWp0/CmxR+y7LiZ6mnk/MGzy1FmpluoWGqCGfXo3/z4wQxYu
	 GH950mb2g1nq8V/8g2RZ1kExpYL6+mE+8o+zJR6Hhb9GuyfyAn+fytqOxf9NdlwFBs
	 UqO/t399tUccg==
Message-ID: <sashiko-outbox-259093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] arm64: dts: broadcom: Describe the D0 stepping by
 default
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Robinson" <pbrobinson@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209153639.727669-5-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
 <20261209153639.727669-5-pbrobinson@gmail.com>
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
Date: Wed, 09 Dec 2026 15:46:30 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] firmware: raspberrypi: missing bcm2712-d0 check in
  rpi_register_rtc_driver() [1]
--

commit 5cc206acb5bd73b7025de41ebafb8d24c8904315
Author: Peter Robinson <pbrobinson@gmail.com>

arm64: dts: broadcom: Describe the D0 stepping by default

This commit updates bcm2712.dtsi to describe the BCM2712 D0 stepping by
default and moves the C1 stepping overrides into bcm2712-rpi-5-b.dts.

> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi b/arch/arm64/boot/=
dts/broadcom/bcm2712.dtsi
> index edae2f3584a8d..29f68ed22d1fd 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
> @@ -2,8 +2,14 @@
>  #include <dt-bindings/interrupt-controller/arm-gic.h>
>  #include <dt-bindings/soc/bcm2835-pm.h>
> =20
> +/*
> + * This file describes the D0 stepping of the BCM2712, which is the one =
found
> + * on the vast majority of boards. Boards using the earlier C1 stepping =
have to
> + * override the few nodes that differ.
> + */
> +
>  / {
> -	compatible =3D "brcm,bcm2712";
> +	compatible =3D "brcm,bcm2712-d0";

[Severity: High]
This problem wasn't introduced by this patch, but does
rpi_register_rtc_driver() in drivers/firmware/raspberrypi.c miss the
"brcm,bcm2712-d0" compatible check [1]?

rpi_register_rtc_driver() returns early unless
of_machine_is_compatible("brcm,bcm2712") succeeds.  On D0-stepping boards
advertising "brcm,bcm2712-d0", the "raspberrypi-rtc" platform device is
never registered, leaving the onboard PMIC RTC unavailable.

[1] https://sashiko.dev/#/bug/linux-6047d574-dbe7-4722-8c25-bbc928517004

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209153639.7276=
69-1-pbrobinson@gmail.com?part=3D4
