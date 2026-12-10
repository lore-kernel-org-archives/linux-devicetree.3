Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875794;
	b=cLSJrPmHktRlJP9fxa/X2CAPUwYD182seqyAf8otnL/zk1miiI+1WPZd+BncwfTyPJql
	 4ODWGDhaIRhwgstkgahEt1PkkY/37lyan7UTV2m1gGGWSF+qFvwLaSvjHhHQ9hzXBmS2+
	 aage3xUXs/ohAXhEWvbDBT2l16YEiBKnrUCTsnyvVMYiUGv8/BPKK1w1myii2QD/Kp6ro
	 43N4I+o0CRCosb4+Bvp3mfPGC2R3DNaC3pCO1MBiIVhwjAid4TA6IabLywqLWnoo5Hl6J
	 fcrUpZS6z8gOVi3ORezdgMh46o0Z/LsyJPkeOyAzJFnIWzPwYi0ybC0s82Kq9JNQx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g6Ji0NL1c+KNjTWm50nV7Z8GKFJJ6Q/B9gq9abKj5aw=;
	b=Z0415CoeQlbEVryuxfgbElaIGVEBc9105jozRlGUlfdDwsFwoElxZvCjVdokSrMJ145j
	 okW6EUZ1zkcKRDIo+UYo6AKsFv/rZQ7hASZOGEpi+KIkWR3pd3118WeIrsyEdgqEw0Gxl
	 LdN9DfMV2ZbNmf/PBqcEjTFeEnVfcpTYAJCqHG+YgHdiHbwkpxV0fsVywOKzmxShnSLqO
	 Azkx4jYErWNtjOxbYVjrHLGXL1L+cKIUjj06NJqMKYM17IUpLeTtqxQDhgOY6YopyzZ1L
	 T8p0+g+CQkyGaTkJxhFnDSdFM4RuE5Hnz+2rnzXtgc1MK1dGwqwX1VNuD8XdMViQRyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ai+WXQ+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AF8606A681
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ai+WXQ+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AB4F1F00A2C;
	Thu, 10 Dec 2026 04:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875794;
	bh=g6Ji0NL1c+KNjTWm50nV7Z8GKFJJ6Q/B9gq9abKj5aw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ai+WXQ+NOktdXU4x54z19MJV7hsgf4LsQK0gvmKQvl4mMcaYabnbuKqEqnrVGTxJM
	 yMocAaFWZbV4BzKqcFTJU66E5kGyrrqKVfEGK1XqvFlN6sG8HInktkl4teEmpDVYFm
	 Oh478c93u+ZNM8P9leS60iJ/PJhS8PQDRZiAUDiEJMZV/XTEJ119/hYS7ItFLykGno
	 Nk/a05eXCmopLtpJd+NZ3vijQ+o6hhYxnIdSATOiG1kMZDjZvfSfumjBsru6CJhTi4
	 se9x7GaGW8SC6RImvxggA0xBVKgJr89SuCaQ5uhJHLujCWuznDI+S8jL73ss0fOpdJ
	 TycYOldyOEHWw==
Message-ID: <sashiko-outbox-260152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 22/23] net: phy: Add PHY_DETACH_NO_HW_RESET
 flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-as21xxx-gen2-v1-22-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-22-f38c790f65bb@collabora.com>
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
Date: Thu, 10 Dec 2026 04:09:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: phy: phydev->drv deref after module_put() in
  phy_detach_internal()
- [Medium] net: phy: !notify_bus check resets bound PHY on
  phy_attach_direct() error
--

commit 8f113b67d600bda69ff83bc1e17cc3b3b94bc509
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

net: phy: Add PHY_DETACH_NO_HW_RESET flag

This commit introduces the PHY_DETACH_NO_HW_RESET driver flag so PHY
drivers can skip asserting the GPIO reset line during normal detach in
phy_detach_internal().

> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index 60440b62e6c79..dbbb64dbbedf1 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c
> @@ -1885,8 +1885,12 @@ static void phy_detach_internal(struct phy_device =
*phydev, bool notify_bus)
>  		phydev->is_genphy_driven =3D 0;
>  	}
> =20
> -	/* Assert the reset signal */
> -	phy_device_reset(phydev, 1);
> +	/* Assert the reset signal, unless PHY_DETACH_NO_HW_RESET is active in
> +	 * the normal (non-error) detach path, i.e. where notify_bus is enabled.
> +	 */
> +	if (!notify_bus || !phydev->drv ||
> +	    !(phydev->drv->flags & PHY_DETACH_NO_HW_RESET))
> +		phy_device_reset(phydev, 1);

[Severity: Medium]
Can dereferencing phydev->drv->flags here trigger a use-after-free on
unloaded module memory?

Earlier in phy_detach_internal(), module_put(phydev->drv_owner) releases
the only reference pinning the PHY driver module, and device_lock() is
not held.  A concurrent module unload can then run phy_remove() and free
the struct phy_driver backing phydev->drv:

CPU0                              CPU1
phy_detach_internal()
  module_put(phydev->drv_owner)
  if (... || !phydev->drv ||
                                  rmmod -> driver_unregister()
                                    phy_remove()
                                      phydev->drv =3D NULL
                                    free_module()
      !(phydev->drv->flags & ...))  <-- use-after-free

Even without module unload, a concurrent sysfs unbind can clear
phydev->drv between the NULL check and a compiler reload of phydev->drv,
causing a NULL pointer dereference.  Reading the flag while
phydev->drv_owner is still held (before module_put()) avoids both races.

[Severity: Medium]
Should the !notify_bus check force a hardware reset on a still-bound PHY?

The only caller passing notify_bus =3D false is the error path in
phy_attach_direct() (e.g. when notify_phy_attach() fails).  For a PHY
with a dedicated driver setting PHY_DETACH_NO_HW_RESET,
phy_detach_internal() leaves the driver bound while wiping its firmware.

On a later attach retry, phy_init_hw() deasserts reset without re-running
match_phy_device() or phy_probe(), leaving the PHY without firmware until
the driver is manually rebound.  Since phy_probe() and phy_remove() already
assert reset on probe failure and removal, dropping !notify_bus avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-as21xxx-ge=
n2-v1-0-f38c790f65bb@collabora.com?part=3D22
