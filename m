Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278446;
	b=I7y/hgk6gIk1qA7CqDvf8bMui7ZDihR8F6fFUP6cuMXY1BJFjmY5CZYYDJE76wvrcPaF
	 qE658JEjD7zaSydpy+F7g0E2QlyMBcx24nl1vMm7Ahag32rlNU2KJwAT6EFRc2NVD+Byg
	 NFqrG7qIseDGUW6sWd21xmX3PE+SzGbHx3pnxNQWRQaLy5B8N65uOWGs3Ys88U4s4CbGs
	 E3Hb01EJtWOjdtZZNcVqHbbTZ5HemVxsJHlSdJia3uhMarbMTa3UKJT6+8/I00HnKh0mi
	 nDTK3CCw/5WroRZ1lnOSoUkA5NsJMF9hh51HRU1rDP5diXtUFhZLrxwXXcV5WiXCEoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:CC:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
	b=J5Tdg4wbLMRKtK0c0GjlDMqE+Z6Dp7OrBOU3H7UTSO5Jrh+aZg/8/BbDMtIXl8PA9q20
	 bWzATYpXbLv2mjLCtkSlOEnA12OZfVqbQWC/awLwPKmmogkgTPb/u1dJkG06vOMeOLEOV
	 wwJasOo04k4418/rDZbkYRCwxbevZNY9Jue8PpssVWBeLRJNAsx04ZMmJiNJWB7ac9CBA
	 5AKXPSrLkLUX3u0E/X8Y1SOuCYhyxAMwycekM0XO3jDpnwM+21BNWKes1w992jB/WFS4w
	 fxHNCa3WmqF6xNKOHcaxDLxcW+DGzQe8uVh+yBcxKrqwlvEP5KKQ7iEpcBAnvpdBtyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmKgo3AB;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD3B606A321
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD3B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmKgo3AB
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso2946612e87.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278444; x=1797883244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
        b=nmKgo3ABPqft04sVByWqUIR3E2g2GAjdPhkDTKx2BGchfXzxE1GFAvpaCUuEMNC8hk
         VVnjkcjCeiG7Mm3f6pCc9Z0GBRLIpy/bWu79EMbU9WU50Tf+gWbgFWGuj5rG60FYxa+b
         J7UOYoYaMw5MYD/fEqjfcdBxGiq1VMu8MFdGHZau+zMkX8gP9dzHXzqHOcGdaiecIbkC
         LcFkh0g6F/RS/5QeuD9KsuXX8qAyo1EdzzXn/Pqg74JzpzgNsAFSwQ3+ltOaIi7iBCjN
         IG+Y67pXSSK5QFAkluNR8tsavk6zoKiDGvczj01+2Vr0JBZBsQeyQR1Nc+3H8Q0qGe9o
         bIMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278444; x=1797883244;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
        b=m9fpAyPaHkmLAd2YIbtL78kVgAJVS0GQYp9OK68ou7FigvS5J/yh26izESqMtLylPs
         y8z4Rq7YeuRuHqUZj8TJuarDcZU5xg+NZNGbu6dcMS8CXu1t0LQFXXU/R2LdjnJyqPTK
         P8TlYY65X8dmgVfCttXJG6IHLmQStnXV2PbEh+Xl1A/CGXTF8Do4Knnmps5lNd1gA7c7
         AMo6Ra7VDovNVvdHg/5CS2vP5cK0tNXsXYz7XlxEt8hmy0/jWvc0oFgxCJOwZw/JCaJ0
         trmbF6tgS5KsYsWvIoo9zFo2niIM+bKQPeHewQZ5YelV8Kb1e6iESWrfLInUyZYyDjgf
         O+mg==
X-Forwarded-Encrypted: i=1; AL+hErGWak9ogI6pwEpO17upbOnw/+G0euwEo+UILU/cgNfkYlkUemltx+KbS2d8Zv5d+6iJ864Ljw9+b4YI@vger.kernel.org
X-Gm-Message-State: AB4q+uGhcFbP+P9gqdIjxjM8JulwfgD+5OfYvfjfDxkXIzxZcXTEPLb+
	XeP/Bkru4wvTdWJAlSK3rqEuKi/yMfHM3h6Mdqe2NcrROCrgW2qwgGaO
X-Gm-Gg: AZFdTZeijQb5HSIBDK7flp4GLKgqb5nvhN8pX9fcFBDUEgHtSf7bDVqsBPHzs0CZBOT
	4iXQihFighZmB6Ur4GcO9URFb+vMQQvyi7sDI9WRT/NpTdtE36KGeq3wkDFlD2PINN/hW8k80Sn
	Ms70PngfPOEsEm0UPO7c/tAetuuhPYfuoHNUDR4ZNcPnLRCTNmWudx0zHEu07D+xnmO9MHPuZXA
	CcBPzqwc5/PNNlkZuh6RAjRVZb5RU9+/Hz2P8GmS0aHq9YotO4zdviOZ7sbQTKyGNLDxzRQdAqh
	l98Xil2LUMVyD4Pjf0/mr3+9JQHkI43F4wGkOEj7fY983Dn8FrAWIdHO404Wp19lsz2JufX9w3g
	84nyrRIpAOfRYIzmgwcvevAKjzyOPT6DSojugZCe7tz6CNFV8uaFB8CymX1DLsnVaMoCQoavsms
	Y7ivH0uZFbMWRP04xQ1qlgrOwtVtr31oFULEOvugM9NAdEbzR2Xz82iR6W7WHpIUG3OruqA6aXm
	wFGRfKu7wLdJrVbxiw+T9T7EqALofsgHnp8d8aa4eFLZpFgF7+ozl9yXtDGicrNZ6GM/Ug2uNgL
	DMYRSb3i2zu+WOohJA8iR9de1HjmPMZvasFb
X-Received: by 2002:a05:6512:2214:b0:5bf:ce24:b1a with SMTP id 2adb3069b0e04-5c515f571fbmr2003255e87.12.1797278443622;
        Mon, 14 Dec 2026 12:00:43 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51aff244bsm1539643e87.78.2026.12.14.12.00.41
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:00:43 -0800 (PST)
Message-ID: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
From: Nikolay Vostrikov <anergo@gmail.com>
Date: Mon, 14 Dec 2026 23:59:54 +0800
Subject: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3
 Plus
To: Heiko Stuebner <heiko@sntech.de>
CC: Jonas Karlman <jonas@kwiboo.se>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

The USB1 Type-A connector on the NanoPi NEO3 Plus is wired to OTG0.
Its USB 2.0 data lines go to the OTG port of the USB2 PHY used by
DWC3. R3922 pulls the ID pin low for host operation.

The USB_HOST_5V switch supplies this connector, but its regulator
is assigned to the separate host port used by EHCI and OHCI.
This ties VBUS to the wrong PHY. Move phy-supply to usb2phy_otg
and configure DWC3 as a fixed host without the extcon reference.

Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board")
Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_2601_SCH.pdf#page=15
Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
Hi Heiko and Jonas,

I based this change on the Rockchip v7.5-armsoc/dts64 branch.
The schematic for PCB 2601 shows the SoC connections on page 7,
GPIO4_B5 on page 9 and the connector and power switch on page 15.

I tested the Type-A port on a NanoPi NEO3 Plus (RK3528A, PCB 2601)
with OpenWrt on Linux 6.18.67 and with Linux v7.4-rc7. Both kernels
used the standard USB2 PHY driver. A DN2101 enumerated at 480 Mbit/s
and an RTL9201 USB-to-SATA bridge at 5000 Mbit/s. I tested hotplug,
SSD reads and a reboot with the SSD attached. I did not test the
Type-C data path.

For these tests I kept the VO bus active to work around an early
boot failure. The separate RFC is titled "pmdomain: rockchip: Keep
the RK3528 VO bus active". This DTS change applies independently.

I built the DTB on the Rockchip branch and ran dt-validate on it.
The only W=1 dtc warning concerns /soc in rk3528.dtsi and is
present with and without this change.

I used OpenAI Codex to help compare the schematic with the DTS,
draft the change and commit message, and check the UART logs.

Thanks,
Nikolay

 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
index 26f7aa4fe1ae..24bd7ce98760 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
@@ -78,7 +78,7 @@
 };
 
 &usb_host0_xhci {
-	extcon = <&usb2phy>;
+	dr_mode = "host";
 	status = "okay";
 };
 
@@ -87,10 +87,10 @@
 };
 
 &usb2phy_host {
-	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };
 
 &usb2phy_otg {
+	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };

base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19

