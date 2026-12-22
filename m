Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907596;
	b=gWMT5FHgQc/n4q8acfb/li56/O5UrnhlzJD2XedBTDT2L4qWjPnKCz8P+W9nly78vz2X
	 HFzoziMQ12xXq3YlNUgsL8HVxuWbL+YfgKAdaEg5SzOZyq7l7dy7+zeROwe6sW6RPtBHc
	 R+SEtTW4K7LTtoPApPH4dXSdIUfrWGaXRybRuWJAuS09OKnPLvRTd1soKe+OjTESSk00B
	 NLihcFuGk/zUVHXRU+/f2B09FN8RfnsNxbyRwJ44aGmjZGSRkPpBV0kukrjYp/Jt6jX0P
	 IWOc8J3YqRGFeu43o7Ke0HGSKP25fV6VRJOHL45hQiLHu73VBCrXPbPCq91Rm35xCMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
	b=j8zrnGB4/WRZ48GAeP7qSkwUm39BIoaNIdly1FcUNmD532zkHDbVDTVWnCXIobqbZeY8
	 3Oe5ytlvtglDQ2VcJi3Gat0YF4sCPSX7wUEZjjFFIkIeud5JLbKI4LowtqPvLN9bGGSD7
	 KYmsxlcjr8BrEvOCi+cNWagbNUUyLvQXI0edIMWfj2kcLqiNjSaxaGbSxW8hlRxNuCpHT
	 0ctCfqrZM/g2lcBggacsM+QlmfOxG2HDAsKsCNOrBmy4WsL1eFM/4cILVwoWCX46uYFI5
	 aPujwxbhXjf8WBZ2Fk4iIAS5jYsCojrWnTw9LOBJIZpvj0rhBoi34gHmkbAUHbkgcQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="ri8t1Wb/";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF069606A339
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 02:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF069606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ri8t1Wb/
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso165039a12.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797907595; x=1798512395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
        b=ri8t1Wb/s4w76tS84HrqG+jnavI8SHCZNjrAqozE7TKiraR6u148fZFPMlfgXuSCT6
         fVZJ4a2bAiKIcMCzQmMy9Dz16LVvBomHkTc/aGT4U4ngjI/tb7/J+W7k8Zpd7zC8c2V+
         3b84lYigqy9YMb7l/WnMhJBkqNGCdUnzz7MR3HD/7h3MsX65nsvTUXAse9I+M7q4Y0Kg
         iCPqrSmmv8TzXj8/kRpAWvaKWsPr3yuXhyiYPVlHfz+0BQspRPVWkohN0LcCPZk7VP65
         8vfkumRWSxBEWsvYcBh1LXQCQuSdzY6Mb3Ryn79UxaDZM4udy4A7XmDmg4lWpn8lq25V
         LyKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907595; x=1798512395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
        b=B8a1SODHgYIEM2n07zj4zJWXgJgWlfT0M+VnSp069FYOR6MmS6jgmVUoXrv3Gc7Hui
         U42g8p3t2snvxi6vhVKVCpBJpmlE/oakx7IMOvvz5bFbyx2GvT0jmWHsDXi5rzlDQZSK
         wP+wueMGn6ITFNC3CVHZ4UZ0kTsn37bLzTC85dlYDlVMg/mEeChuhGzOK9c284V8qvtQ
         uQdfqdXRaQTjlmbwusG+k6FMbAb0G6PQ3Xw+q8/PRCQ7KRTzZdDAPWdXnuyyapWFypjw
         ++yB15AfWBMdnoiSbwFC17F+OVT86YrmENDkkInLj7Rg8Ad2xLg6UR4TEF721sFjI5lR
         S9jQ==
X-Forwarded-Encrypted: i=1; AL+hErFYZbUxrpk/GWywOs1oR+uaDcj8+w/CljQRHGVjKYro85vw2dW3b4OVBPiXB4RzBVnjf+IVvj3gYpdv@vger.kernel.org
X-Gm-Message-State: AB4q+uGGrb3Se0Z5LIs+2RXgprXWwearTV09a7uI1Xy1T4Yq9ULlmUEe
	d9KtSQ1Z3Bz2bGdJzOCMSV7jnzRFvx9GjoH0cWn6iFLAra0hphp5WEqNfs7eVLHge4kTI6odNPu
	i85S2rjQ=
X-Gm-Gg: AZFdTZc5kH3hAI/YH3CjPh/o/AgcZPWWDLuXkJtTIUeIqCbKXNVC2geCUPOSeJKkHfh
	3yqC/fvyWr0xrestFNVypFw4V6zbiE/ZfSJ9vDat3O+Q7RxJOho3fvraxvCLWqMiGkhBGtGBkFJ
	5nG4R/bVbwb6NtZBTYrl+0kmMWMk4ak19A7Jmnw+bxC7pJZ7julRxwexo+db/MtvPdcr3d+e/+6
	rCHyanhXKWO6anpuItTd34lnEYI2KWo3nsxdQqQ4bWLhTplAqUCAJRqnETFOk6ArTy0pMkL9mM/
	onbxfc4NTT1PKeyBrR41CCccbZ1NbU2XYYBaG4qYukH8RXAkVDIDLIltJK2Q3fPXUDUUAtd/GBt
	yZRs+WzdoI+Uaa4nvUzcuf2F9Tk1qLsYIfA8DFsx5/fIA4XDF3NrzKflX9dzl6oFD4ockmbbKJB
	IXsU8LBOpygwxjiaO6U4ybsx2ycB+k98foBRMpkAUUWa4ZuttwJNgDX8QbOylb6pu2XmjFleDse
	YObYNgjJ04qHrauOlAo0pA0a4LplpfugjHjrnzpUHdc5OQJfbeAEtcLWTqvvLHo6SdQx6S1mSzf
	E+mK1y/3UCidvVTNUCocT16AyxHJsoWkLHcS9QqExa8Wz6P+8018cXIdB3PcomkGxnpN5Mek80N
	7/21Y4zO0/jWWW+hG6q5LbnGiVXDnAJgVDMo=
X-Received: by 2002:a05:6372:4590:b0:41c:d3a2:4d9f with SMTP id adf61e73a8af0-430dd12c578mr702583637.32.1797907595263;
        Mon, 21 Dec 2026 18:46:35 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm7238965a12.23.2026.12.21.18.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:46:34 -0800 (PST)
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
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: nuvoton: npcm8xx: Add stmmaceth resets to GMAC nodes
Date: Tue, 22 Dec 2026 02:46:34 +0000
Message-ID: <20261222024634.2155203-1-william@wkennington.com>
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

Wire the IPSRST1/IPSRST2 GMAC reset controls into the NPCM8xx gmac1,
gmac2, and gmac3 nodes (IPSRST2 bit 25, IPSRST1 bit 6, and IPSRST1
bit 21) so the stmmac driver resets each MAC on probe instead of
relying on the bootloader to leave the controller initialized.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi b/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
index 4d1f8b9..da4796e 100644
--- a/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
@@ -65,6 +65,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x24 25>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg2_pins
 					&rg2mdio_pins>;
@@ -79,6 +81,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x20 6>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&r1_pins
 					&r1err_pins
@@ -94,6 +98,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x20 21>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&r2_pins
 					&r2err_pins
-- 
2.98.0.rc2.307.g244b56dba8-goog

