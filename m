Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875792;
	b=pfR3EzaOzOkhzjHxZSOzWHFJR5UalnD8R+76orrajSeVDtlUt71gcR5RLnEzRfhVCbxg
	 S4zJ4eJeXxttuJUatY2pCfO1Y4iB0N/m5/+8jwotkeQ+oqSjmPy7XgokCQGDTAoPTFezh
	 M3CuGeVeYu07yVw+EiBQEPQaIj9jOJs2RpbseHDEHK8uTqLFVZ1YIG9jgO0uSKb2WUjUQ
	 Cr78gL7Ul8Cr4NlGsR9IN1Ym97nvR2hMRScJa7LygxnhO2z1BYLhpg7qT9U1/8cGVdn6F
	 yADHiJz3HWR7XL5JttcmI947ARVsOcNeuj91s8AXjInA6ak+QC5d6yCU71mzkzUJKVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yAfjivX+QuC+4BzQZp7ee0h7CKz//yV9ODvu1U450K8=;
	b=eF2kENj+jlPrLOLBcNKnxqfrCIZByboVEmEdh6GdYt0fyAN9TpS043vSZmKtF4VpIRJ7
	 Bo+cQ0vVw2dFBwCgKeQBsTPo5iP3Drc3eDdRxfrRP7aKsC/jJiOGP20dnIp3wVUCR/gcu
	 FUFihvWXIkbbMsGxAnXexCmaN2+ResAXkv7kwyO0yl6jzmdMoLbY1PNViqoOKo+UT0oD5
	 Wtz826Juj51HELbD6bmeBx4ZNCCFLPNDdMtxQ/dOIf2TyPxcbGmYRe0c+QGGaim+Y+Dyv
	 5JzPbFXkgyi4FppWSSLIE/MWS/4N0qNjeZ1FNAyv8lj3wRci07jhU2/eaZW6OY6n7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kksYMiHI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCCF606A699
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kksYMiHI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203101F00A1A;
	Thu, 10 Dec 2026 04:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875792;
	bh=yAfjivX+QuC+4BzQZp7ee0h7CKz//yV9ODvu1U450K8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kksYMiHIB2P+RXRN8exHGkz+dm8j0UrLYMGtWBbuq1JWNsoJfruRr6JAL9K6YeoG0
	 99DJ0DiXVHtsoROjOUvZqbP8A20G9BWrMn8JfZb1Si921PV5hPIOjh+HUqqHxv9lZf
	 TC7pX8p5+fE6HBOiLk3wz4NNgw4e3hmfJ6mWCROPCyyiCkpLM5GfgYuxp3W37PHQVv
	 xK9JSPXNysjZxKNNwDRK9kHv5oBaxlitIzNuOhM/juJHs94yJXQAKvn2r/pudHaJOo
	 9E3JEs1QjkDo24kCesJzU2ZX6K/X1kN1vhRJNLo35QXv+nsMsTxKi33xlcqPRyjPHT
	 kQlROoTJMy3fg==
Message-ID: <sashiko-outbox-260148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 18/23] net: phy: as21xxx: Add Aeonsemi AS22xxx
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-as21xxx-gen2-v1-18-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-18-f38c790f65bb@collabora.com>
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
Date: Thu, 10 Dec 2026 04:09:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: phy: as21xxx: aeon_match_phy_device() reloads firmware on
  bound AS22xxx
- [Medium] net: phy: as21xxx: aeon_match_phy_device() accesses PHY held
  in hw reset
--

commit 585649b56d4d6dd791415c0cc5922227a033a312
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

net: phy: as21xxx: Add Aeonsemi AS22xxx support

This commit adds support for the Aeonsemi AS22xxx 10G PHY family by
introducing a keeps_generic_phy_id flag so the generic entry both loads
the firmware and binds to the PHY, along with an AS22xxx post-firmware
setup callback to cycle the DPC FSM.

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index ca91db4925cee..35b9a39c236f1 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c

[ ... ]

> @@ -1305,7 +1319,13 @@ static int aeon_match_phy_device(struct phy_device=
 *phydev,
>  	if (!data->is_generic_phy_id)
>  		return 1;
> =20
> -	/* Allocate temp priv and load the firmware */
> +	/* Allocate temp priv and load the firmware.
> +	 *
> +	 * A generation keeping the generic PHY ID gives no indication of
> +	 * whether the firmware is already running, so it is loaded again
> +	 * every time the PHY is matched, e.g. on bus scan, module reload or
> +	 * driver rebind. Reloading a running firmware is harmless.
> +	 */
>  	priv =3D kzalloc_obj(*priv);
>  	if (!priv)
>  		return -ENOMEM;

[Severity: Medium]
Can aeon_match_phy_device() match or reload firmware on module reload or
driver rebind when the PHY has a reset GPIO or reset controller?

phy_remove() asserts hardware reset via phy_device_reset(phydev, 1) on
unbind or module unload (and phy_probe() does the same on error paths),
while phy_probe() only deasserts reset after match_phy_device() succeeds.
While reset is asserted, the live MII_PHYSID1/MII_PHYSID2 MDIO reads in
aeon_match_phy_device() cannot read 0x750094a1, so matching returns 0 and
phy_probe() is never entered to take the PHY out of reset.

Matching AS22xxx via the cached phydev->c45_ids and loading its firmware
in aeon_probe() would run after phy_probe() deasserts reset.

> @@ -1328,16 +1348,19 @@ static int aeon_match_phy_device(struct phy_devic=
e *phydev,
>  	mutex_destroy(&priv->ipc_lock);
>  	kfree(priv);
> =20
> -	/* Return can either be 0 or a negative error code.
> -	 * Returning 0 here means THIS is NOT a suitable PHY.
> +	if (ret)
> +		return ret;
> +
> +	/* A generation that keeps exposing the generic PHY ID once the
> +	 * firmware is running has no model specific entry to hand over to,
> +	 * so claim the PHY with the entry that just loaded the firmware.
>  	 *
> -	 * For the specific case of the generic Aeonsemi PHY ID that
> -	 * needs the firmware the be loaded first to have a correct PHY ID,
> -	 * this is OK as a matching PHY ID will be found right after.
> -	 * This relies on the driver probe order where the first PHY driver
> -	 * probed is the generic one.
> +	 * Otherwise report that THIS is NOT a suitable PHY. This is OK as the
> +	 * PHY now exposes its model specific PHY ID, so a matching PHY ID will
> +	 * be found right after. This relies on the driver probe order where
> +	 * the first PHY driver probed is the generic one.
>  	 */
> -	return ret;
> +	return data->keeps_generic_phy_id;
>  }

[Severity: High]
Can aeon_match_phy_device() corrupt a live, already-bound AS22xxx PHY by
reloading its firmware without holding device_lock() or priv->ipc_lock?

Because as22xxx_data sets both is_generic_phy_id and keeps_generic_phy_id,
the bound AS22xxx entry keeps entering the firmware-loading path on every
match.  Both __driver_attach() (for example on modprobe as21xxx while the
PHY is already bound to genphy_c45_driver) and sysfs bind_store() invoke
driver_match_device() before taking device_lock() and before
__driver_probe_device() checks dev->driver and returns -EBUSY:

CPU0                            CPU1
bind_store()
  driver_match_device()
    aeon_match_phy_device()
      aeon_firmware_load()
      aeon_ipc_sync_parity()    phy_state_machine()
        (temp priv->ipc_lock)     aeon_read_status()
                                    aeon_ipc_send_msg()  <-- MDIO/IPC race
  device_driver_attach()
    __driver_probe_device()
      if (dev->driver)
        return -EBUSY;          <-- aeon_probe() skipped

The match path halts the PHY CPU and streams firmware over indirect MDIO
while racing with active driver IPC traffic, then __driver_probe_device()
bails out with -EBUSY.  Because aeon_probe() never re-runs,
as22xxx_post_fw_setup() is wiped and the live phydev->priv->parity_status
is left out of sync, causing subsequent IPC commands to time out.

Separately, bind_store() checks if (dev && driver_match_device(drv, dev)),
so a negative errno returned here when aeon_firmware_load() fails is
treated as a match and proceeds into aeon_probe() without loaded firmware.

Moving AS22xxx firmware loading into aeon_probe() and matching via cached
phydev->c45_ids would serialize against device_lock() and only run on
unbound devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-as21xxx-ge=
n2-v1-0-f38c790f65bb@collabora.com?part=3D18
