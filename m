Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875795;
	b=VHNOY25WLpK0js0p8nU3tw7v00FK0d81phztrLvpA/g7o6DAkE7+eyeTiFyxpf6ZaCyJ
	 2iVLyg1sWjdzUsdGgcat67lu9iJWIBjem2ehm3L3O3P4fENwMWFNIJ050yMFPj2o0Miqk
	 nyvDAU+cFTwOkYNqvVJa/b5Ktvy78KTn+Ey+lqFFM/MYmYLkHt5EUx8RviaoAYn87n2D3
	 lnJsqlcdRT1OzTqDga8jwYLV284mt8I7LG1/V5Gnc7It1K53o44n0rcReVmPUptUd00ct
	 Wo4DCBpRd+SSzRfBR7q2QveS+fniIj3E3jkHqOlwZMiffVamvkb/Aog29gLJWRX20hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ovssuvl+S78lIx7uTOWvpPHrrqUGuaeQBek9qlwKIOo=;
	b=QUHfLg4HMydyMDmTC3qkudvmRjCaxEFj1ScpyT2Y7mCw/vK08HDDsoEnJFGmlOEYhb4I
	 UIhgQzc2t0GpECigdLkohgO3sKaoi0a+7t5My/7h3M7gJ7ueuogjwppjFeT4hYrbFX+tL
	 0FupA3W5f4tOyBwFiBxwv8oEIwVOroTjSNvLX3XprKQCGQpALc27E8m6Z2MpwKv8aahin
	 yUm98MGARYAofOIVPMRa7SLvMv+14cOy517UEZKIOkqDg8/w3FGEedmWbNZttBKWirgwE
	 xrf0yzosFHyf10XZbSt4uqImurrJAkczwme5HBuWiVxs8asV2qFjrPS9oFAA+hF17Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAZZaDTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A865606A684
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAZZaDTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A1D1F0092B;
	Thu, 10 Dec 2026 04:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875795;
	bh=Ovssuvl+S78lIx7uTOWvpPHrrqUGuaeQBek9qlwKIOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UAZZaDTVfgs5xMBhC877bgOrXJ7rwB1Waf83jqeFF9gTKw/maXAxhzyyY6CT+dw32
	 dyaJtZNN/4sradfCHgH4x4K7379Y+f/P61IGYC41nLgOpqHC8he3X2ylrCaS5zGyoz
	 EEYjhYkMzQcGZpkU7bc7xGnWyMMqBhf4FmuhE9s+3vQwggolyEDnJQlgiWm0t0kv2K
	 Z5jmTq1mHZG3KX8aMcN1zee5kzzy5Ryye7WO4EWM5VVXpU150MOWPUc5pKmgVz4rzU
	 zMxVTBfRlXsXoXSp5vXV91znWGNj9fd1SQrXlyCYgg6txr8SrNMJaH/1epw3oDNjqs
	 mOaBOKjaGEp/A==
Message-ID: <sashiko-outbox-260153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 23/23] net: phy: as21xxx: Avoid firmware
 reset on phy_detach()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-as21xxx-gen2-v1-23-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-23-f38c790f65bb@collabora.com>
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
Date: Thu, 10 Dec 2026 04:09:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: phy: as21xxx firmware wiped on phy_attach_direct() error
  unwind
- [Medium] net: phy: UAF and NULL deref on phydev->drv after
  module_put()
--

commit 6f2aad765ac0aef67521504acda3db6385703509
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

net: phy: as21xxx: Avoid firmware reset on phy_detach()

This commit sets the PHY_DETACH_NO_HW_RESET flag on all Aeonsemi AS21xxx
and AS22xxx PHY driver entries so phy_detach() skips asserting the
hardware reset line.

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 97e6cc86ecb5d..770fbe1b47ef6 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c
> @@ -1810,6 +1810,7 @@ static const struct aeon_phy_data as22xxx_data =3D {
>  		.led_hw_control_set	=3D aeon_led_hw_control_set,	\
>  		.led_hw_control_get	=3D aeon_led_hw_control_get,	\
>  		.led_polarity_set	=3D aeon_led_polarity_set,	\
> +		.flags			=3D PHY_DETACH_NO_HW_RESET,	\
>  	}
> =20
>  static struct phy_driver aeon_drivers[] =3D {

[Severity: Medium]
Does setting PHY_DETACH_NO_HW_RESET still allow the loaded firmware to be
wiped when phy_attach_direct() fails?

In commit "net: phy: Add PHY_DETACH_NO_HW_RESET flag",
phy_detach_internal() gates skipping the reset on notify_bus:

drivers/net/phy/phy_device.c:phy_detach_internal() {
	...
	if (!notify_bus || !phydev->drv ||
	    !(phydev->drv->flags & PHY_DETACH_NO_HW_RESET))
		phy_device_reset(phydev, 1);
	...
}

If phy_attach_direct() fails in phy_init_hw(), its error path calls
phy_detach_internal(phydev, false), which asserts hardware reset and
wipes the firmware while phydev->drv remains bound to as21xxx.

Since as21xxx only loads firmware in aeon_match_phy_device() and has no
config_init(), later attach retries bring the PHY out of reset without
firmware and leave it non-functional until the driver is rebound.

Dropping the !notify_bus check in phy_detach_internal() would preserve
the firmware on attach errors too, since phy_probe() and phy_remove()
already assert reset on probe failure and driver removal.

[Severity: Medium]
Can phy_detach_internal() dereference phydev->drv after the as21xxx
module has been unloaded or unbound?

CONFIG_AS21XXX_PHY is tristate, so aeon_drivers[] lives in module memory.
phy_detach_internal() drops phydev->drv_owner without holding
device_lock() before checking phydev->drv->flags:

CPU0                              CPU1
phy_detach_internal()
  module_put(phydev->drv_owner)
                                  rmmod as21xxx
                                    phy_drivers_unregister()
                                      ...
                                      phy_remove()
                                        phydev->drv =3D NULL
                                    free_module()
  phydev->drv->flags  <-- use-after-free

If phydev->drv was cached in a register before free_module(), reading
phydev->drv->flags hits unmapped module memory.  If the compiler reloads
phydev->drv after phy_remove() clears it (during rmmod or sysfs unbind),
the same check causes a NULL pointer dereference.

Evaluating PHY_DETACH_NO_HW_RESET before module_put(phydev->drv_owner)
avoids dereferencing phydev->drv after the module reference is released.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-as21xxx-ge=
n2-v1-0-f38c790f65bb@collabora.com?part=3D23
