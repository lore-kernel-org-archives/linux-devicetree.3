Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795924995;
	b=bJAKFjKFlue+u0IIPus6sHxHEQJ7LdRAKnmNoaaApHoeLkF9kYrZcamtf709SfnPw6J8
	 M7yGoDQXpRsGcFfQMXcnV/6Lds05N1gGBRuIKHTSvv9Ahe3bkmRhQT1MzaCoDrnSg9l9W
	 hrLS3xnlwMHLxfDs25mgveye2D8gT13xlR0/Fd0ME2RFZWcgr3CKXXUThndgkIIpW51K+
	 /B9yae/K5z5LJ1sSjXHK3VlTW1V5il1Q54aXGAQzyiTM4z5Ceexkvtjp/OgJ1BpG4/cM/
	 lW2baG/AqXKCnzhpkyk+c7Kpz2dJYKf7nfYpw2uqddkTPgUDDBuBdDkPWqPbepVY2jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
	b=ZZIsHbI6LfeKrRUMSuklbcRjEgKpQYjEJp1h09HCb43guv5l0TBv2OZXDP32AToyl5VF
	 gR4Er7fjAX5+8rye3oZEnrMt3LmNe+E6JLHcEwdFXBfk+GEtWMjjAh1ZS2zD6/wCX1ysl
	 qT/JDNB2I58qsYeYDv2wSDahqR1gckmQQx5nUOBhTGQeao9Fx3Mz+c2FrWOvG8GTwHw+g
	 79eKLKeLgiOc7PssKCc92Xv9e0h5ndAewWS6SFx58ukX1pcypzK53JNnuK7/imsST5+G4
	 5G+5OPNT8VA55l0wMtWNX2Y3PCuFOV5YTsYmuz8MKYe6tqz/UblosN5EV4WpsL8ZcqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIyjzb3R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9FD606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 04:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF9FD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIyjzb3R
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d543b6b6so53911047b3.3
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 20:03:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795924994; cv=none;
        d=google.com; s=arc-20260327;
        b=eXgF+PNk2imM4WBgQ4oEUGD7yb7a5953xPT594nODBOOaDIDyJwN/0tYfQNlQiriWO
         6drUmJ0tcexRjsKWIJgxK8ypXrZQlC1w4TktCkhjj1ea9a7ssiXxeCzeG03+DZp8zz1W
         qcNtrAanfvNHbeQPyCX4s6m7tfFRRYhez0YMUimy2JsSl5Hrfmw8EwJ+ARp9gBmyo1nl
         lAYl9vK/U3vra1zrCwX939WwQMXCmamf6w/Uu11bn7XSO2y8AMynD298Dpn+SaTvQec7
         iHRRxHSwTgeqbE9O/PjDZD4xiFvMqtMcS4e442SNNz5tCt0YeEK+7aBXOFnpHcLYopq3
         LCKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        fh=W+0iTj1hHNtpf/3pg6x37Ie1Ij3TftpwJ/usu0I4Ua4=;
        b=SbHbKlxbPfBcVN+cgOo+Wl2aQoY50n1LVJhmaO7SoX/dTWTve7Etm5nzGQ+uAZwNtp
         A9anwUgngLzFJk2cmtOCuHo3/9lmuv2oW8+SA35o5VikTzLAlXM3MfxR4Y+EcWf01Pyp
         3tBSlOqRixu2FMunJ395dm62ow10Ti8ZZ1IgOo6Rv+RcIucQtBjoi+OzsUQUAxC6s3hK
         LvhLXExM4wuT1nO2XeKoxarR59zMS8Y5nYSU52skrwmDZVq16OQ/2LdEIKpaJnz0jXaF
         U8WHgkvz0yiNFboneJeKuMPp3Km8XyhGTraIEPyfJVnhCPSIlwY3doFlXlvrvDqz4kjT
         dqPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924994; x=1796529794; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        b=GIyjzb3RF/UIqB4u94MLoT2/htwnCOOWh+ZI8BNrvQKnXlXyz16l/qHUa2nrZCxk9j
         RNYPFOSuMpBKxHsEhAPq5bKs9qIYHqVFST9i3wIiFEg8l5CLL6tpSuwycO2T0EFs9uQd
         C+/mIwndrpYRyL1LEUR7lC15TLLwuTVc/3qW4wY4I7YFE5b6pKuiIJ8P3V4KLSxKQkyu
         TSgsOuiMC8vs34YibG7pfuZ9niA2iDEw3y/xLSLd/K0AayAgqiJNVGsYAl2AzDD69CX4
         MjSYg4tMiBAMadsD/YB4eRgGTU9sslBIJQ1l8vmQWsAVDNXjjjCTL7eJpAD2poO0AiPz
         L4hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924994; x=1796529794;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        b=M54HedXxKpWfMe7uICGRlS2/nsandUjfowQzEQKl/8VsAqMkN9veAdPlNbXc1G+VX8
         ZSkwUWN7kFKOuQECLBVLrrDPvlB8BvjQDuNcmXB3jWtKzwVz81Qol83v7WHcM4h0kiOJ
         CUqKbt730CjSW+2vK+JOueUk2RT1s8PSg5ylc1TV2ttezF4ePgOu7tvx40bzgsklxby6
         m6Bz8Cg3Y0RwWt0iwoM4J9RtpZ3+/4Zb0lPQtz17jlFFZ/qCm6VJPa9gZ+P0IOG7QNzu
         KEFL7zrVlRayTVFCBF9kHVv4qXSM58LDo1hU+Wn2O87i6k/uIPQiTN8Bb3JCFD3xyI4c
         AeFg==
X-Forwarded-Encrypted: i=1; AL+hErHOSEdNazMtZrvQ/xi86wlIRNgm5hczL2UX8nFGEFhjrXF+UPjjKEUEOxwt9fYjbI51PCXRGW8Bcv6m@vger.kernel.org
X-Gm-Message-State: APuU4Z9AW02f3IRegRRAwdQWReLgYPa5fO2mfRoU2gj128fHcb2x8lgg
	mucXNpnD25ONPiggFaOJxzdm+9G6LS7O4hTnHfq5k248gYuQEytpuybjOQyG5VRpdu+/EKr0xX7
	JqWgagGIgAxqLx7+faAkMDOWFVephLQ==
X-Gm-Gg: AZFdTZfDnhLHzi/FVoK2UUL+0B79Sv7vrIZu0U1VOPsNIXLVRO7xbfbAlJXI7QxHvfo
	QzptewYiL4TWTsyTE01sFzxKu8qG8Aeep7KO/xRkF6fsNS8PGhfvxpyWe0839AHS5yCh7Du4TOO
	UIBfUKIIpZGelNnEK0yHxa4gocf97TBKrLbH1zgXndDpEOqr3CGsxcrzzt/Ay9doiY7uStOM+5a
	qzQpfOo3fPBGUbWd8y3qIVf5tdwSLttdqvOWbmThiziukZkMZlqi0I3STm8wJRW1LVHsmZq6vbD
	pqtT8YqD8ZZ0x4uXQKhKKDjUVO6Q7jk/KXxinVSwJPGBuw48G6rEEgbI1JRO55qU2rGs5QZQJPa
	wyf/UkBSUwQ8T08GDCG2sOBmyVbbszOF6OQ6vTEf1hnQhKEj581t0tqc1raVfJgdhApB661KhuH
	fFUqqLkPVStvP0GU8=
X-Received: by 2002:a05:690c:29a:b0:8b3:5b88:a20a with SMTP id
 00721157ae682-8b5204a9987mr108562607b3.61.1795924993762; Sat, 28 Nov 2026
 20:03:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-k5c-dt-v1-v1-0-d9681df67bc0@gmail.com>
 <20261120-k5c-dt-v1-v1-4-d9681df67bc0@gmail.com> <0750993c-1f37-46e1-884d-a4d2cffc76f7@arm.com>
In-Reply-To: <0750993c-1f37-46e1-884d-a4d2cffc76f7@arm.com>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sat, 28 Nov 2026 22:03:02 -0600
X-Gm-Features: Aa3M54pUVWp2uJSrFhJnDH-vFpv1JD6XEgQB4yfyaYTyJSla-XCJ4kgDGrXaJTo
Message-ID: <CANxy8yTMfgoJXdqK+FY4kyZzv4M4y-5Bi4G=iRj9XVfd-ZpGRw@mail.gmail.com>
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: Andre Przywara <andre.przywara@arm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Paul Kocialkowski <paulk@sys-base.io>
Content-Type: text/plain; charset="UTF-8"

Hi Andre,

On Thu, Nov 26, 2026 at 01:05:26AM +0000, Andre Przywara wrote:
>> Mainline has no binding for the AXP707. Its chip ID register reads 0x51,
>> which U-Boot's AXP803 code accepts, it works with the AXP803 driver, and
>> the vendor device tree also describes it as an AXP803, so the PMIC node
>> uses the AXP803 compatible.
>
> ... as on every other A133 board, so please drop the lengthy explanation.

Agreed, dropped in v2.

>> Not described yet:
>> - Ethernet: the board has a Maxio MAE0621A PHY, which needs a driver
>>   that is not in mainline yet
>
> Is that so? In the v1.3 schematic that I am looking at, it shows a
> Realtek RTL 8211F, and also the board pictures on the KickPi website
> clearly show a Realtek logo on the chip next to the magnetics and the
> Ethernet socket.
> So what is going on here?

My board's PHY at MDIO address 0 reads ID 0x7b744411;
a Maxio MAE0621A-Q2C. I even checked the V1.3 schematic
shows RTL8211F. I believe on my board the part was substituted;
other boards may have the Realtek.

> And besides, even if you have a Maxio PHY: how is this clocked? Does it
> have an external crystal oscillator? Or is it clocked via some PWM /
> clock fanout pin from the SoC? Only in the latter case you need the PHY
> driver, with a crystal it should work with the generic clause22
> compatible string. Once we get a driver, the code will auto-detect the
> PHY ID and use that driver, for a potentially improved feature set.

The schematic shows a 25 MHz crystal on the PHY's XTAL pins,
and the SoC doesn't clock the PHY (the EMAC-25M gate is off,
and PH13 is used for the RTC's I2C). With "ethernet-phy-ieee802.3-c22"
and the reset on the MDIO bus; auto-detection works.
With the generic PHY driver, the MAC failed to reset
("Failed to reset the dma") on 3 of 3 cold boots.
Debugging showed that after power-on, page 0xd92 register
2 reads 0x210a. Clearing bit 8 alone (0x200a, the value U-Boot's maxio.c
writes as "clock mode: crystal") fixes it, on 3 of 3 cold boots.
So even with a crystal, the generic driver is not enough on this -Q2C:
a driver has to clear this bit.

The updates are out with v2.

https://lore.kernel.org/all/20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com/

Thanks,
Rajan
