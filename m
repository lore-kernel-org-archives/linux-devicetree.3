Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.181.215.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558053;
	b=pdidJfwXNRAbIfLEF0go0LuS4XqFlLiHCg1VpJa4NJo9GpUL/dg8KTqlkHhrGxkITUic
	 lDM6L0Scu0pXtI3PeNuOlz24vELAfJecyovYjiK45+D9leCHNr+x86WZ4A71lp7N4CI7q
	 YPvakYzrLpSz4Kfgz2uldHsJLT1atJjxKINsfOESr6yqrT2+vHkG2D1S18St2sDElRqfG
	 IPpQLl5gEHyeVX+7f9RUPwufgaxrbVy77kF5sFLGvG3vZEG/vis4UP5/EFf7t8HrmDjde
	 GlJSF8i4NHf0Kttj2efAnPHRKFXasiDFhiTFwm2fw4ygzTZxsAvn0s9myR796NIa2jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558053;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:X-My-GPG-KeyId:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=wHtZvXlY9tVwHwNQ5tZKO7c+qsawh7CAe1JgtlISrDc=;
	b=kgOnRAuyAUKaMguiJ8yFIp2qV8zI8L1w2s2JG8j3dmFsO6sxphD+ac/ErXBTkBGFXQFy
	 DfgYZk4VhntN7zfYridK/pu3t/P80y/xZNLzGILH/5SvE/6usqX9gfTABnMDa6KwyFT6J
	 5xcpvKO4e9zKloFibKLMBZD+SH1qUKVtPZgoUNoGhaDyVJkDrsjyp4xmkOS6v34jdTrJ0
	 IpDF0rRVqtjkw6kvhe5T6AdK78WNtVr82zK0kMVMwozRTuohCwqrXkFH3uooFC0g6HcLg
	 DZPV8Jrqzp6U5mginwP3FZuruDaK1PvRRc92PsPxRRrmMO4g35iFPDzdAK2whZ1JP+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xff.cz;
	spf=pass smtp.mailfrom=xff.cz;
	dkim=pass header.d=xff.cz header.i=@xff.cz header.a=rsa-sha256 header.s=mail header.b=Z8dpwAMg;
	arc=none smtp.remote-ip=195.181.215.36
Received: from vps.xff.cz (vps.xff.cz [195.181.215.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0185E606A33F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 11:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0185E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xff.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xff.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xff.cz header.i=@xff.cz header.a=rsa-sha256 header.s=mail header.b=Z8dpwAMg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xff.cz; s=mail;
	t=1796558049; bh=+K8KmlhcrHpznT5/ANsdL14ksWq6mXhWe/Xj3YmliQ8=;
	h=Date:From:To:Cc:Subject:X-My-GPG-KeyId:References:From;
	b=Z8dpwAMgDYOg4g+kqu5bdyACy/64uX5aUdDZkdMt/jRKffin/w7OkiXXPKPldw4rV
	 hJZ5Pe3FLnOPQvxi8jgB928KhE05UKKiI1xYQqKbuv5GciaxYX90brTYVs+RNMPb5w
	 NT4IlrMupXK8vO9U4KQUcze6S0/tO1ubuSQEeTc8=
Date: Sun, 6 Dec 2026 12:54:08 +0100
From: =?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, =?utf-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, 
	Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 7/9] arm64: dts: allwinner: h6: orangepi: Drop unused
 usb0_id_det-gpios
Message-ID: <oe6wwqygjrlqojwtcgef7htbwcxh5omlqdq2ujxcvu62cmafoy@fltkjoyvvywp>
Mail-Followup-To: =?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>, 
	Chen-Yu Tsai <wens@kernel.org>, Andre Przywara <andre.przywara@arm.com>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, =?utf-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, 
	Jagan Teki <jagan@edgeble.ai>
X-My-GPG-KeyId: EBFBDDE11FB918D44D1F56C1F9F0A873BE9777ED
 <https://xff.cz/key.txt>
References: <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-8-wens@kernel.org>
 <20261205120946.6c6c953e@ryzen.lan>
 <dilqs5wma2ep6p6nplqupy7y67gkvw2m33dkjgwmdhlhhoaexk@j7qnzumexm3d>
 <CAGb2v65YcKheodEeAL_Hz3w9Tbu7WrLQWKP3gFdokY3dYgL=cA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGb2v65YcKheodEeAL_Hz3w9Tbu7WrLQWKP3gFdokY3dYgL=cA@mail.gmail.com>

On Sun, Dec 06, 2026 at 11:53:55AM +0900, Chen-Yu Tsai wrote:
> On Sat, Dec 5, 2026 at 8:55 PM Ondřej Jirman <megi@xff.cz> wrote:
> >
> > On Sat, Dec 05, 2026 at 12:09:46PM +0100, Andre Przywara wrote:
> > > On Sat,  5 Dec 2026 01:12:57 +0800
> > > Chen-Yu Tsai <wens@kernel.org> wrote:
> > >
> > > > All Orange Pi H6 boards force usb2otg to host-only mode because USB0
> > > > VBUS is hardwired to 5 V. In host mode, phy-sun4i-usb never reads
> > > > usb0_id_det-gpios, and because H6 Port C has no interrupt support,
> > > > specifying PC6 or PC15 only forces unnecessary periodic polling (in
> > > > addition to conflicting with eMMC on PC6 for boards with eMMC).
> > > >
> > > > Drop usb0_id_det-gpios from sun50i-h6-orangepi.dtsi and remove the
> > > > board-specific override and deletion from Orange Pi 3 and 3 LTS.
> > >
> > > Shame that the 5V supply line is hardwired to the micro-B(!) port,
> > > but that's from the era of micro-USB power supplies. And we indeed
> > > declare the port as host-only already, so ID-det GPIO is pointless.
> >
> > You can use/power Orange Pi 3 from microUSB port and use it in
> > otg/peripheral mode. ID-det is not pointless. It's how I do recovery without
> > network. ;)
> >
> > I have adbd running on the OTG USB port, and this would break it. I patch
> > dr_mode via fdtput during install. Having to patch usb0_id_det-gpios back in
> > would be way more annoying, since it's not just a string.
> >
> > Anyway, just saying that there's nothing inherently unsupported about
> > having otg enabled instead on orange pi 3. Just don't connect anything
> > else to the board.
> 
> OK. Let me rework the phy driver instead to not do needless polls.
> 
> > It'd make more sense to just enable dr_mode = "otg" instead. Maybe with
> > a comment. In any case, connecting power supply while having board powered
> > from microUSB is risky regardless of dr_mode value.
> 
> I'm curious how gadget mode works though, given there is no vbus detection
> to trigger the gadget to start.

It's a pretty typical USB device situation. USB host supplies power and mode
(peripheral) is determined by ID pin being high at boot.

Without connection there's no power, so plugin => powerup + boot. Disconnect
loses power for the whole board, so there's nothing for the drivers to handle.
Phy driver should be able to see on boot the ID pin status and decide peripheral
(high) or host (low) mode and leave it at that.

As far as self-powered situation + connecting to a PC. That's explicitely
forbidden by the spec, so we can perhaps ignore it.

So the only catch is self-powered + plugging in OTG adapter. I did not think it
through with the dr_mode = "otg" suggestion. The driver would see ID change from
high to low at runtime but no vbus change.

What I set dr_mode to is "peripheral" not "otg" so none of the above is really
a consideration in that situation and thinking more about removal of usb0_id_det-gpios
that I reacted to, I think it does not mater to me after all.

With dr_mode = "peripheral" that I use, the phy driver will force id status
anyway, so it should continue working for me even without usb0_id_det-gpios.

Regards,
	o.

> 
> ChenYu
> 
> > Thanks,
> >         o.
> >
> > > > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > > > 3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only drop
> > > > usb0_id_det-gpios from usb2phy.
> > > >
> > > > This patch and commit message were drafted by Antigravity (AI coding
> > > > assistant) based on the board schematics and user direction.
> > > >
> > > > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> > >
> > > Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> > >
> > > Thanks,
> > > Andre
> > >
> > > > ---
> > > >  .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 4 ----
> > > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 4 ----
> > > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 9 ++++++---
> > > >  3 files changed, 6 insertions(+), 11 deletions(-)
> > > >
> > > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > > index 0d1a899a7446..a571fb1adf89 100644
> > > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > > @@ -109,10 +109,6 @@ &mmc2 {
> > > >     status = "okay";
> > > >  };
> > > >
> > > > -&usb2phy {
> > > > -   /delete-property/ usb0_id_det-gpios;
> > > > -};
> > > > -
> > > >  &usb3phy {
> > > >     status = "okay";
> > > >  };
> > > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > > > index 1b2181ce603d..27bba0455093 100644
> > > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > > > @@ -106,10 +106,6 @@ bluetooth {
> > > >     };
> > > >  };
> > > >
> > > > -&usb2phy {
> > > > -   usb0_id_det-gpios = <&pio 2 15 GPIO_ACTIVE_HIGH>; /* PC15 */
> > > > -};
> > > > -
> > > >  &usb3phy {
> > > >     status = "okay";
> > > >  };
> > > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > > index f77a6c496a75..7e97d72a7bfa 100644
> > > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > > @@ -286,8 +286,7 @@ &uart0 {
> > > >
> > > >  &usb2otg {
> > > >     /*
> > > > -    * OrangePi Lite 2 and One Plus, where this DT is used, don't
> > > > -    * have a controllable VBUS even though they do have an ID pin.
> > > > +    * OrangePi H6 boards don't have a controllable VBUS on USB0.
> > > >      * Using it as anything but a USB host is unsafe.
> > > >      */
> > > >     dr_mode = "host";
> > > > @@ -295,7 +294,11 @@ &usb2otg {
> > > >  };
> > > >
> > > >  &usb2phy {
> > > > -   usb0_id_det-gpios = <&pio 2 6 GPIO_ACTIVE_HIGH>; /* PC6 */
> > > > +   /*
> > > > +    * USB0 ID detect (PC6 on One Plus and Lite 2, PC15 on Orange Pi 3;
> > > > +    * absent on 3 LTS) is not assigned because usb2otg is forced to
> > > > +    * host-only mode and Port C has no IRQ support (causing polling).
> > > > +    */
> > > >     usb0_vbus-supply = <&reg_vcc5v>;
> > > >     usb3_vbus-supply = <&reg_vcc5v>;
> > > >     status = "okay";
> > >
