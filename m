Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252218;
	b=0Tz/4kNzkYGLA53/lN5fj9Ixygm+hWwlUt4brBEcL8E7+GSMojjNd2ePAxsjSPNMEnp8
	 YyaoPrW097Z0//Fz5eAbpuWCQuCW7qOnqfT6TctcU2cHotlB7MoF/hqg0CHEzr0H2WoIk
	 uFaiUgY0KewdmcHHocx6owZ2SUt/ImbRiTpK9mjE8x48I5/6kn4k7WiVxZkKh5IkD9laE
	 ghr91KyDvRJvF2u+hrxf4kCa+jmceqgf1zFVWsZpnvpMyKqara1yCep7PSoyaP68suorH
	 9kiOA4UjUQs2pcQwYrjEIKzIOb6RAEK3Bq8BVPqtXnUiHu8r/AZaOJRghVNcgyUb05Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
	b=fGNSTxLPOtGKK+67PqwSD0VGR2k1Oj0Xg+6wwAP/ezI8jMWwmiob1NXosuYehxGws8/X
	 f/It2oPNGcDc0jNSYtsIut39y3IwAi+Jz0jdh2zGEPIYd2WScEyP+6lyVM7gY3nOz1Pxp
	 mYR0djID7HZ+r2IXVn41kjW11cwYZ93O7tSqOpsPg6nyuSl6XC36PT5S71Xd0Epw5i52l
	 +NLpnlU5HHVAM4b/C36SqVJuhDNohRju+9o+3FyN8pVK5tpo78cezkth+ig+xkO+eyF2B
	 cecOG0Lhi8GIzVBF2e7N8aagmxVV4fryh75fD7qkjcL/EyW3vYfPe6mM0zLY6J8WOpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rf//mNkY";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BB0606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21BB0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf//mNkY
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5364042eecfso44401651cf.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252217; x=1797857017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
        b=rf//mNkYuPH+TuiTdHYP5KP0aC8M5t0lZqiYNuezZbX/n2HdTFyWC4SBuqjB1EgZfA
         wAzUe7hPOCeHrtwjGUbpbJxRtJG0LWRtsRRWULmYfxdG2mP2F4KUjB7WwJ+mmBJgXmib
         Bq7BXPJyA3jeAxV0n8k95mGLfhUlmp/l6YdzrWue4ScdB/5eDp3O9/Qn4kFIjnvENGUV
         GN+AMhbt06Ig5paQRgvnbFeDuM/d1b3xJRhOOD+jzTZAcTnrXQl8WtwBT6BcQe5knNQ9
         SgP4d50eOhDYNQzsM+CoRCclwJvpZPrLxnjB0dF4rkVA/xLd3HjDIglnrLPRvtHcCBea
         /Kvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252217; x=1797857017;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
        b=c8RxF/wVWlJnqydKQKDevn+LEoxMXxzh9oR0hLKPgjrTquD9rnBf5dWao0ScuCqnjw
         r5kFEPQ+79e6PSiRcJSOblw7v216cI+3nNdHeTFI0OtRmsbuWG59649AeTwENdGEvbss
         A8FQx6aVlnV49KOjHi4knRFLXaRReneHHIHQFSjK69OLhBqaios0+xcz13YSV6sZmMRs
         6NkKwHFd8c+qPsAcbQ0PY262ufsCqMYbg8z8gRKtIaK/tpRbm2UFHmW5omWqFzjNHYTg
         aoSeRkuFgqNlZbSTCO8e9Ph7y+zjBI/GGXpWcLg4RywOyW4lXLHis7PFuj+4CxdDYp4E
         dQTQ==
X-Forwarded-Encrypted: i=1; AL+hErEseuanozrWd57N6Za95pbTishCH9rq7k1kCe9JtvM+kIw8nbfSrDOgsV4SfXiEMs7As2lqAeBOPX4i@vger.kernel.org
X-Gm-Message-State: APuU4Z/FQpgGR+kiDNPoSBetzp1JCbn6Nu8vJCpC2cwvSCwgSE2Tocl7
	ZcJD7FjJKPoZsXdrTccP5B/ZP2vnz5vyykWNOgPGg94jbNEOcnxJEJZ0nV+D4WA4
X-Gm-Gg: AZFdTZfEDJSWd7VYrEOi0Mfd4KnCuVqnh4CWmfVbVc7ka4ej8+sl0hhmmGBjXfgwymj
	x+5Lp8KGmdveXk9Hs4UxNDMUN9LFWXBXvP4iuTe51k7pM3Z360tKzHrUhJZAbBz308Y/1obz6QB
	GXXRkYj9GIrk5OKbN2SmNcof0ktuqZwxgdZ3G2jzvAKGiJfBuAAHH6sm2h10W0Blv8SFu/MToFO
	ZQrChWMKrE4zGwyUQDpcvby5rBCbhRLKYdPEjfQfRkoMlkuw5TEIdfuFYPzZApI5tAalKZWSAfg
	G2ipsG0SoMk8Cq1z8mKOnxYDwnfDoDE6MMqxuIbDaHXdcG37pX6PkMAJx0S73W0PvhAclXIiu44
	PJGF02ei/MYXH1i3HSADY7VVAzBWpA3qS302bi75kp7E81tCnlG6XSwfe7K+lrBj/XEAwv4pBD/
	uUD9BypLLbxx6EgUWlBgCvQgKGr9rGni/EFkNPWWS6Ufc0YcGX1FOoHWA91zsgrgo6PxXEj/4xT
	0hm60XW4oL42KKHnqK4ZB9FjqCmc+pLQMcrB+Pg9AnYMOLWZ2QX2nASyvXRBdjAwAXHvI7LMQXP
	GIV08d8vS/S440PQEZKTqt7sFdmZkm2aSRxBMAhn5Gh9FK3iiwa5heX8oS5P3t2k3u8+h2ZVvTm
	/+sBFew==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr37350981cf.74.1797252216867;
        Mon, 14 Dec 2026 04:43:36 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e1857sm41579151cf.1.2026.12.14.04.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:43:36 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: alastair@d-silva.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/8] arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
Date: Mon, 14 Dec 2026 07:43:34 -0500
Message-ID: <20261214-0315Z-a733-usb-v3-7-review@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-8-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org> <20261213013127.3204917-8-alastair@d-silva.org>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 12:31:26 +1100, Alastair D'Silva wrote:
> Add the USB1 VBUS regulator (PM5) and enable usbphy, ehci1, and ohci1 on
> the Radxa Cubie A7S.

On the Cubie A7S v1.10 schematic, U10 (SGM2576YN5G/TR, sheet 13)
switches VCC5V0_SYS to VCC5V0_USB20 for the J8 USB socket. Its
active-high EN has a 100 kOhm pull-down at R65.

USB_HOST_EN comes from PM5 (U1B ball N36, sheet 7), which matches
<&r_pio 1 5>. The existing vcc-pm-supply = <&reg_aldo1> matches RA13
tying ball 1P22 to the 3.3 V VCC-PL rail.

I built arm64 defconfig Image and DTBs with your posted v3 and its
prerequisites on next-20261209
(15908e5a31434d8e401f705a065ad534c8a6b22a). dt_binding_check passed
for both host schemas and the updated sun50i-a64 USB PHY schema.

I also ran W=2 CHECK_DTBS=y on Cubie A7A, A7S, A7Z and OrangePi 4
Pro. The pinctrl interrupt-count and UART compatible schema diagnostics
were present before USB v3. Patch 7/8 adds this DTC warning on A7S:

  Warning (property_name_chars_strict): /soc@0/phy@4100400:usb1_vbus-supply:
  Character '_' not recommended in property name

Patches 6/8 and 5/8 add the same warning on A7A and OrangePi 4 Pro.
The PHY binding and driver already use this spelling. A separate
schema-only run with IRQ-bank v5 2/3 [1] and UART binding v3 [2]
cleared the baseline schema diagnostics and left the three DTC warnings.

I did not boot or hardware-test this on Cubie A7S.
Nothing to change in 7/8 from the A7S side.

[1] https://lore.kernel.org/r/20261210152926.355111-3-pmazzini@gmail.com
[2] https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com

Enzo
