Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755336;
	b=5qQGR3xTgC+wfKPPC8rSuj3fwTLhzVKyG9Li6QoVbLrSOQ1JZc6IPQVNdPomZE/Cg0lZ
	 9HeWCQ6SAcTpqcPu+soIZqv0ZBMD+oD1i70J8gFwl27oC+58VX6AOMjWMu6ntnVzenoE/
	 52EwwYwuQ821u4EGp4SL/7i/CaR2QlYqKzewBO5XO0YDJDmxq/VHHRVhE+uUUknZzgXgR
	 NKVn0vFoqteS4SmfFvlfPZPh8WTU68r+ngd776Txh/z+ol5vKwzBiNJcVPF41KXE8DqjF
	 GXOyY1uexWfzSM3fUeD3w4oMRrirBtCNwHbQsoFXld4Agw0sJLCYBgQflzDuELkXLZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
	b=mKi4mzDQm5XA3xNzNBd6S+a5NTKtDdyu14+L2HiJHBponv8WagEJihzEEu3ROwZtMyvY
	 z4vqsYbYzaMBk/dN6q5VQHLBtR4d7ssIln0icURVZNT3OOdX5/reyVvbtZ3aitTzabZzj
	 RpffemLocQW1kQn52y009lZVgb6dGxv6K9fCNsnYtQTSX1dT6iE1xCqvwe+vNQbPhYyJs
	 t6SW9KX/GW2MNhh4oPdYjvh8bY8nFosJn1VQ66swyxF6ItWAdN4Ll6F5FVHLI5KeUNZAr
	 yDgwWSBlid790rBmW270Nvl38gWQzBqxqWgQZtsHRsHKSpahsuavvOw8TvmfItu2yMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qrH3zbIE;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE92606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 18:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE92606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qrH3zbIE
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so31655a12.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796755335; x=1797360135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
        b=qrH3zbIEqFhL7rjKth+RFMb4MuO41+aIZAwRt0byKPLWY00Jd0ndam/4cU59fSCpp/
         C1KFMNx0dSQDjiEQuvvMLW+AXvyUJZ1Tww6oqWb7PgyGfbicKjWAWdNXCb9VHDh7VMZk
         lSoXo0220+igyIs7ogOiZJG4q2jCqhrQ/Z/6NTFKvp+Yd12F0TPVPxmiTbcYWYuoJ3eQ
         XZy4kph9tmM7w/tHmpCAzX3w3U9h3zUR0aF8XtIL60ltbi/05E+aYsH86lnv+i6VeBuQ
         M9HLqQgr5uvD45g5xLLTxfWtbVok3OfQ5YfgchSFk7WBel9GWkppvkb64uJYSqk/MAi8
         CC9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755335; x=1797360135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
        b=geMbIoAffIcokOqmpKd23mkfFz6YEVpke5Fozw38KHh2w8YQo6QSyU0muCC3i9rTax
         yN/WRDc74lfV5HNLsMJZmNotfXHBuG92sRBNaUf4B1IY9d2VcrfA7+Gdzg7D7kljJemA
         ZTajTLwJz8e6UO11xSgufFWO8TykEiuvlWBc6VD249XWI28YFnYLXxYMZ09z/kCoH+oT
         G3At1M/dv7ROkLcPYIr5X12fLYEOe3HE4vqu5783TnloOBHsE0DuIanxIbGvsK1wIN3e
         eRtw+nhSg/yoOFSKmkwfWXL0ESaHSEjr1v1UMmPizAzyoBb6HXQ1qlOlHqGno6MxZRhl
         aAbA==
X-Forwarded-Encrypted: i=1; AL+hErH3OkuJ03ScDrHCYbdcLu1vQoA+c/3Y3kanL9OsYBNT57svxKY8xvp3atwTqTaVVOmRlEGUHBYJG49K@vger.kernel.org
X-Gm-Message-State: AB4q+uE0jimN981vKzOFfZ8ExrxDh5Bm3k9iRPR+6mkD6zqM306P5nWy
	OnMVUHazTA6PUHDHhYtFahF2k+PE7il2AKfDlP64KdGiRU2JzO+gFy1waarZaFKcVJU=
X-Gm-Gg: AZFdTZeVFgMv69t5OVT9yOIDTEsAFJ/N3ZxI6H6reNyTRgNYlb4iWXPfN0iMDf5exqA
	iLFhD4LDW9uKBX8431Cd56khqtBXYjoO3NuDbhAqoF1/GCW7AOqnJINrg4buMx8EYbXTHuZ1flw
	2WGaNa8riJw34CfhNZUZaSwVQ+zAeen6jEXu9NyPv0kcRoLm+8yQlsvpl3zodnT5VcTZPboJ01M
	ldWVeV9CKA2+i1oTK0EWlEUrqEZFbu7oW+wTtW0V9KpieKm1PWFYqTBxmAx6NJQT0cgLAywiXec
	Vd1dIki2ChL3AYpISkhIs2mfa3WbN2BuWhfRIu3g3aFxlkA0+5v00zMLObg+xKHYmnlVdLjeKfx
	1Toa1A5ST5pZOTI/5DS1AB2tuDTYTD4C4Rg2dZPSQDzvBQU4A95v6LO8lLT+mCOvVUufESeBvvF
	yi4D2vZ9/B2Dmxn4reG8xsWACVYFJe5Hyxvt9G2Mknqgj4z542fjr2EalzTt1reO63Z4cBSVmYv
	R6DPGn48ICtMPr9zN11nfaF/miephL4ydVR2jXqdjeGtMteenDKaTUqnDPatbC1lTLFaDIFSfNw
	Ry1j/UI41F9R2pmr/+x1had9ZMFvDaCNkxMrz6fSXhXAIhpN6uFIemNx7xImP5dWeuQ4n7V20HG
	I7hgBUmL3rD88fg==
X-Received: by 2002:a17:90b:2d06:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3b86f58159cmr430522a91.63.1796755335453;
        Tue, 08 Dec 2026 10:42:15 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm5534624a91.12.2026.12.08.10.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:42:15 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Corey Minyard <corey@minyard.net>,
	Joel Stanley <joel@jms.id.au>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Tue,  8 Dec 2026 18:42:13 +0000
Message-ID: <20261208184213.4102611-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

On NPCM7xx, the three KCS channels occupy even 8-bit register offsets
from 0x0c (KCS1ST) through 0x40 (KCS3IE), with each channel spanning
0x12 bytes (0x0c..0x1d, 0x1e..0x2f, 0x30..0x41) right before the BIOS
POST code registers starting at 0x42.

Because lpc_kcs@7000 sets reg-io-width = <1> with a 0x40-byte reg
region, of_syscon_register() computes max_register = 0x3f. Every
regmap access to KCS3IE (0x40) in kcs_bmc_npcm7xx then fails with
-EIO, breaking channel 3 enable and quiesce.

Extend the lpc_kcs reg, ranges, and child kcs1..kcs3 reg sizes from
0x40 to 0x42 so KCS3IE falls within the syscon regmap range without
overlapping the BIOS POST code registers at 0x42.

Fixes: 77c72b33f0b3 ("ARM: dts: nuvoton: Add new device nodes")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
index 83cd10b47..edd212272 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
@@ -293,16 +293,16 @@ apb {
 
 			lpc_kcs: lpc_kcs@7000 {
 				compatible = "nuvoton,npcm750-lpc-kcs", "simple-mfd", "syscon";
-				reg = <0x7000 0x40>;
+				reg = <0x7000 0x42>;
 				reg-io-width = <1>;
 
 				#address-cells = <1>;
 				#size-cells = <1>;
-				ranges = <0x0 0x7000 0x40>;
+				ranges = <0x0 0x7000 0x42>;
 
 				kcs1: kcs1@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <1>;
 					status = "disabled";
@@ -310,7 +310,7 @@ kcs1: kcs1@0 {
 
 				kcs2: kcs2@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <2>;
 					status = "disabled";
@@ -318,7 +318,7 @@ kcs2: kcs2@0 {
 
 				kcs3: kcs3@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <3>;
 					status = "disabled";

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

