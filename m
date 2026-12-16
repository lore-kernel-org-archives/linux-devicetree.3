Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436991;
	b=iRLBwVTfyjvoUxbsei5QE6g7wXYaPpQ72MK3LFY34x49MUe8wSyDQ8YY8p1TyR7JIvv4
	 FaXDfU+e1M+NP7xKmpNYrOzH2I9Js21ps4t2+hRnO4aP9a45EK0VSmLGhH2JxIj4Rh/jo
	 g1M6y2vES9a77TTpRa25mSsY9GjWiqCaepWLUirxT5/WrB4A6HvTX6eO4DAGfNL3HB3RP
	 YGAGBHCXWGnutOV0LQZ7Bof/RGZkJXl6CbS5sDYjwFHdjA1PrMYysnt71GecG1x9kkyMB
	 Gi8cDLy66dvp3l6wAzHCYrW+cAV2RQQaE5Kx4/1fYf5w8US7BkPtVycrPScALVHmetA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
	b=Dnjb5YkPKC8pvwjoi3CcvvJjwqNSgfIkl7PI4YwXP1aAkyUvooVZRoE85RvzGn+zgcir
	 PFa+ZnWg7xENqSwEQlk02r8lDdCzMnArwk64/FBsNGsDnSJbQl6xYq2t/FwvyvilToUSk
	 nnYRGpaei7GG05NypXNGjA8uWu8p04PiV+r1PURree7FECW4NteK7NIras9mbBZBDj3UE
	 16LHkQtbPCnHUWM1yJ/488RvGl1PSCQFVUCHVfFpR44FOXsWYIgau2KQ5/K4yWEgy3hcf
	 K9sg/uFukYzy6EXYr5EYmBrAREJqjbU4mhIWpiN1kGO2O6YYqsVRm8NKIDcHAgFTDXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2s9y8XU;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28080606A33C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28080606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2s9y8XU
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1903533e87.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436989; x=1798041789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :message-id:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
        b=a2s9y8XU6FxZSCJmRqoM2oGJmdBuV1Tu8BrR7b/zAJ7rFIarBVjdZH4U+sWgrq1BZW
         HSEqisMrZkYGtxuyp11S6okBSVJso6uKF0HffkbYhmnlQErthBFeLWQY0bzT8vVTMLvj
         /wBzX1DiI31VN+8RIo0btZhPDBWIS0ezENQdkziXG7c9uryAEGhonicSjI9zpwjxZmcH
         Fm/Ry4tRKiQzY8NRmdSdno2W4uA4LfptBnJyH7NKOf4gueAHnpiDtL6V9ZNTcoVF8OuW
         hl80BVqs6vGPsYzolJDDQL5YhMUMwMyRibfXlRsoWMW6g3MZFNngASTJT58EoUEqsjWJ
         Vnpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436989; x=1798041789;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :message-id:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
        b=rZO3OCnjnBVOsI4YYkoNmx06JKUo6G8RuJt1NtT0Vh+YNv4y1oX6wKDovBJP8I7Hew
         gPBOpDgX+H9zrS0LJr4YehmPUDv35pNvAdOU7XNg8eVr17i5LYO546RLJMjKNbT4friW
         SyY5CaKUexKuTGbnaSInDEtmMadLUfuU8r5xsu2cy+DWbPpPL+S5jSckfRuWOj/Cub+7
         MhCXgHShzjl+s9+8JYV8pC6d03kXfdnXMt/6MwsW/gbGM/BtZM/DNedoR7K3FPwdy2bh
         FoygKmvYFDOKaAUtYU3xWQu55dgDdGKqNn8RbwtcU1Z03fkHscsaQJHeIl/N4LVsEvtQ
         wNZg==
X-Forwarded-Encrypted: i=1; AL+hErHmRWk+av1lTVHDRlgYKJ5799GzALE6/rYzBonhHhuarGwLv+yhKxbWHuPV+tQXIIZSbk6rrzG9y3FF@vger.kernel.org
X-Gm-Message-State: AB4q+uHXb4GzkLxLROjLCG9lepAwhJj54HhIhnMP0G4xgesCMvlRlNNR
	CwhfCs/25SJi9hGl2kuaLNul0Vh629/o1Cuu1EgR87t9+j6ngjbbKSdX
X-Gm-Gg: AZFdTZclJ44P7g53r/RwBmXkPvWLbmHE/gQnxoYXfGtKwCUaYePhN/k4WAfgkHU1KYq
	V+VzRefWL1NMxBHr0wfDMh1m2NuTKeg+x+AWkHuml7ZpQtjo0QSdQ+NLhMORyA83lox9IXvmiN4
	v3NXeEwqIFGe+xhtnimFB3owj1FqBKT+3zSaDUt7EY2665gVpThtPlRrw1r254XfSWQFxMU0w/W
	Ctt5RD8FrPd+sNOcXSZPvQ/auIRF6DQLpIGolfhSJRaBKYVcxGmaSmHC2pB9DNkPcVfUwW/NAh8
	uQ3h+kFsyydbmI0F9+o2TDRqpnKnkoA7XPeAx7Y9QEMcZgYAQF0/FdDlvTHQXDRshu6mzi1vGh1
	UUQBn6HxBPtOh701JXPSCAqIDXX39Pml9NRfKzSpfFc48nWgNIFV4DUad4k3q6mrie4F7/g8anj
	peDXZeo9al/QPB0WHBOFzHHF/trUYxznwJr74bZwSGaNBGUcS3t353+ngbu/KUAhIIRa7fEUz4Q
	tJSrGXTLefB1r3tNFFpmJn/4M+IyJuabWfolDhNxnuRjQXHKCDMni9+V26hknrDhV9gHjcDM/Is
	YK9lOu1oy3x6w+HT8ZwAzQ3AAEJDMJsvVqIBoLQj4VU6BWEQquKbAigL5A==
X-Received: by 2002:a05:6512:6485:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c54bde0a34mr894694e87.14.1797436988893;
        Wed, 16 Dec 2026 08:03:08 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5404005b0sm1295932e87.35.2026.12.16.08.03.06
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:03:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:41:04 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <162956978.20261216234104@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
CC: Alexey Charkov <alchark@flipper.net>, Jonas Karlman <jonas@kwiboo.se>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3 Plus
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

The NanoPi NEO3 Plus routes the USB 2.0 data lines of its USB1
Type-A connector to the OTG port of the USB2 PHY used by DWC3.
R3922 pulls the ID pin low for host operation.

The USB_HOST_5V switch supplies VBUS on USB1, but the DTS assigns
it to the separate PHY port used by EHCI and OHCI. As a result,
VBUS depends on that unrelated port being powered up.

Describe the connector with usb-a-connector and use vbus-supply
to let the onboard USB device driver enable USB_HOST_5V. Set DWC3
to fixed host mode and drop the extcon reference.

Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board")
Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_2601_SCH.pdf#page=15
Suggested-by: Alexey Charkov <alchark@flipper.net>
Link: https://lore.kernel.org/r/CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com
Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
In v2, move VBUS control from phy-supply on usb2phy_otg to
vbus-supply on the Type-A connector, as suggested by Alexey.
DWC3 stays in host mode without extcon.

v1: https://lore.kernel.org/r/6b204aeb.f2bb4143.1bef7e.878e@mx.google.com

This patch is based on the Rockchip v7.5-armsoc/dts64 branch.
The onboard-usb-dev driver (CONFIG_USB_ONBOARD_DEV) controls VBUS.

I tested v2 on a NanoPi NEO3 Plus (RK3528A, PCB 2601) with Linux
v7.4-rc7, CONFIG_USB_ONBOARD_DEV=y and the stock USB2 PHY driver.
I kept the VO bus active with a separate workaround for an early
boot failure.

With the port empty, usb-a-connector-vbus was the only consumer of
usb_host_5v. A DN2101 enumerated at 480 Mbit/s and an RTL9201 at
5000 Mbit/s. I read 64 MiB from the SSD after hotplug and repeated
the read after both a warm reboot and a cold boot with the SSD
attached. I did not test the Type-C data path.

The DTB passed dt-validate with the Rockchip board binding from the
base commit. The existing W=1 warning about /soc in rk3528.dtsi
is unchanged.

I used OpenAI Codex to help check the schematic, prepare the DTS
change and commit message, build the test image and review UART logs.

 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
index 26f7aa4fe1ae..c12758832ede 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
@@ -43,6 +43,12 @@
 		regulator-max-microvolt = <5000000>;
 		vin-supply = <&vcc5v0_sys>;
 	};
+
+	usb-a-connector {
+		compatible = "usb-a-connector";
+		label = "USB 3.0 Type-A";
+		vbus-supply = <&usb_host_5v>;
+	};
 };
 
 &combphy {
@@ -78,7 +84,7 @@
 };
 
 &usb_host0_xhci {
-	extcon = <&usb2phy>;
+	dr_mode = "host";
 	status = "okay";
 };
 
@@ -87,7 +93,6 @@
 };
 
 &usb2phy_host {
-	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };
 

base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19

