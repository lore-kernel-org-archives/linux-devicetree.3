Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161118;
	b=Qme2vt0ooO2nPvtMOXx3oq+ju9MtujXpWYTFDjunN96SjGr0u3lJzEZqEFVN+kjAREVZ
	 +yia5QX/mDkAPP5dQ+tktXyCc3amjj805C7XkFc6ovJpuP6GFm0SEuI9LSaShSm/HZ8QO
	 8B7DiM+3ZZfUPAsC3U1SCA5iy/hv3N0z7KbIdZAEa9p0m5FjgX7UzUwio1Oqt42tB9UFN
	 9Zv/ZUyxOLNBC1WDgNyy6QuUU5cSFRMdog3CaxlcwGQLIk1dUE7U89ZKhSKZpSUg9R+cs
	 mzTIw7p0YrevkYmorz68S8jCtixIMoVO5e7Df1sTINdRtuDxTnYuSwoVyrNIn9Je1vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161118;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
	b=eoIkf84i63EBeNoLS00fT0iWXXGSVZ0EZmHY+yTypOAYj2JoJz0NdSs1N3jJVSI0aQpg
	 EHkv9gDgZyeKSD3Y2f4kgjySuQBvXEfYujYeD19fm5h0joGTfB8WgnsAVgI5CGYRikEDI
	 UFubFkfRovnGz+nRoHl11QU2TFgANF6VrW/t9MHqjpDf3qVvJ04SJz8GXQhv4OSP+1E22
	 ALnt/ARCXuvXEp2ezt9/58I0CGdxM7R6eOTfDRrKwO5CWGXQLjl5vcZHVwYzN6qJTzTfm
	 VFMCxVU3btI0eiH+AEwFPrDv+QtdY3NKJirAhnss0hQWbDPpkYLPELPoneQD50Vp7Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE58860A2619
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE58860A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1628883f8f.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161116; x=1797765916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
        b=a5YCeuGjoeiH20+zr8h4V8NQ4HFcA6ldM53dBP+WJd/CNzaaj2kkODJhxkC9lGRFdn
         O5a+JAiypKguw3lUEOlxOGpP6W3+6ZFULuLF+eedNY1A+7h7klmC2vVCFDFYpCP0oqqs
         1wTWNf+2TrDtws07zA3O5KQAmFsIEIx54ZOqKyNXJX+LIc46i21LMFrmUs808zi1KBKw
         N4vRgrg10uMAhRnqJADcVENerz6WQc+5rRu6pqkxPxADqxkWqSaOrBCY/2o4WVeBZyaP
         jGsVWFSxG2DAOO0HM98crqhYQSCF14uuKrkmvXryzbjvnqWZzpVVEmnBiK03cMW7maTD
         LzbQ==
X-Forwarded-Encrypted: i=1; AL+hErHblj2CvTdgG9YI3uIQ9DO5JFenpvCz/tMGC54/v8m1gO9cBN5d4HJBg6nf0lAKwFUubHfq/5Ml+Wzf@vger.kernel.org
X-Gm-Message-State: AB4q+uGTNSMWKPfx5XhNqTNTCSDiqH0XBw/d6ihNPAEHzOFwYS/RvdMv
	QwW8HPGJ3Id5XNJ+Dk4txPXH3Gbj2gK6wchzSMnKVFbvRsk8YJUtdxFR
X-Gm-Gg: AZFdTZcCB1rh49KVtlDDhOLwzksm0+vSYZYiyuMQTB30TPHRtNvZTffhirNwh33CQpN
	EF0n4BeiZyGi5ZoaW4hNycXZXOEml0N+KqiOQpqnGNSk6HtFQfLphWHyFNbYa9o0ThNtvkB+5Uq
	zZUZnlbeimcALnH5WDUYfEpAiLerIhM0OnU9qZoiZYuX3c5ExL1XIAeseQUQB7I5ED/Pv8y3uui
	/CztZrbk7GmlBs6Uz0IMT2zCesRDexq7T/Iu5XYnTNx0feFn4DJjN7XO0R1TspsV9UrB6H0P+Dd
	B0FPHH2Px3nURPDrKcxoXEscfh/srI2zyyhyxYd5EHzprmsrZ/KGi0LrnwWAm/dh1zq1A1tufOo
	d18UHnr6RrmkIS0SIAfwgmHt/YD4LDpFR0QtPhzt7x6FcW1In65+fd6pd8uDTfomHemtGZ2axvW
	+QwFpddabFlAr808Y0cwg0sc6NF/KrNkfvwkq4fTgykFXD+wc7d0k/JLxe2h75sCF54iuh2Unfi
	gvcGMrrJ9So6lFYd9lSA9JfC5aGUwNM+FjT8r+XTnz+vAIPIjz7+anyj/d4ZR1x25hmEOpOI73H
	Qj86nHgUdUQ4XXO2k4Et0ud43trIebwT/tNzAveR9QJxQvwRF/usePrZprAUr3TSTTzl7xDgVDw
	190xmDABx9vtGOb5qkgj2tj7f
X-Received: by 2002:a05:6000:290c:b0:4dc:c684:7e4c with SMTP id ffacd0b85a97d-4e4e81936femr6224660f8f.45.1797161116273;
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 06/10] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 13 Dec 2026 11:25:05 +0000
Message-ID: <20261213112510.961141-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

