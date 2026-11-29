Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944498;
	b=iVBWoPlngtXdUCUEQoVzyxc3Dblearkc4I9vVnZXMObGAE9jMnVGoROwKdbbMHWC+sSh
	 tcs/jlLqI/XJsRniP48mcINGxlHFOFC855npd6f79PQ1WZ91bxz9t3N0vnKh/JVjd8ult
	 lbblu80nUts2k9CdC3qc4vAHGP/vcBdILTn0vRyDimnhoRSHzmPLYoRn9KrAOuk1ANM95
	 1SIgHUcYNd8lvkfaS4fSU0DL0Hhx3I8TZGeog0KIFGay7vzG4bNmmA3IjFYPqz+PAgt5A
	 6LcMLCaT9HGXSDxXeY8UVPrG27GLMrZgxShCHZXmZGOUJUhsa1mZZiIOh13tTemDuuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944498;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
	b=vlZWXskpKBbAXKfvuja4cqL1wwalCidMAnj0uG7U/Z14+O1XzAzCeknIdcSKFBfKZCHJ
	 gBMwB9Oe1sQT4S359d+oFa5RJgkOrzAXgnMSHWm+tcb6VI1BWGSv4OXjpIQyndA5p0bgg
	 ZIxOBG9s9XUrguBqfgxLeYjzB/t/2+QPcaDUTw+hRbOIaLSkl2sLsAOCH+uffMSqZrsMO
	 VlO5zZjHd83beDwR+iCDSp0jGRkOkn+Bj3X96RmBoVlSbxDYFXIwkLJJxia427xzeCWhO
	 ImeNUcL0x1ere07eFvjZwPIQ2QG3k9GfkTnin1LNPtWpx1Uf2m+qw/PuAmrojbYWYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB178606A6B6
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 09:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB178606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so55122535e9.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:28:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944496; x=1796549296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=Np7DZfAVH4IxoVE9WO/CrB2Kt78nqh+yeTqRDNe0jvv0g9/YR+QS3C11yHSbmpNUOl
         n7pdufXMDoOvUrilwFO4akbpZ9YlHx0Vvy4DXivg4p3spzYgdLEbXZHgeDZYh72UoyIM
         6bEZd2q5H9ocHE1jHkxjHhKDWBBxFy7b3kQLjCBnTuAK2Pyj9PuXXBQxTr78rk+CefMI
         gHMMcDGpbVAn7e86nB7n0up8fm2wGiA7PTsaypnoy3wx+MIWHiVGStKfiDrx0eAE3EOY
         8iLmPmKGHsyR3A+/s313yWfUEG/ioUBm4X4fopU9nlOttLYlzhh7e8bZBpE0KOeVFzhT
         sxpg==
X-Forwarded-Encrypted: i=1; AL+hErHYALM1dsOqkO6XUVG2Cyql+36ONr0GVFh2dYOklDGmGSgldLt/oLg3qoSW/h0GmXes4zrfPlZtdyqB@vger.kernel.org
X-Gm-Message-State: APuU4Z9C1yiKkseWlvyHoCCOJrBGHlLVFxilMF+ny6u008PnufjmUHEk
	MhWoM75WSxNdVqQMHgrP5wSMAFzm8Xi1fnPPORyR+0oQUtmG3jfweHc4
X-Gm-Gg: AZFdTZeZhmAtx6jFPtvdXdqObiT+1z7On6DyKbLPI6SHHTVJIw1383wk7KXWe9PIWFx
	QcTMXhWxFT0LkO/HHaocOY7cSBoOy9vs3M+SR8fIWv3pQf53cfOzMdGd6FzSHgAyPQopZqZSAei
	nNMM86W73Q91moYxEqriTNs+6xxhP+lQTPwWcEVrrXb75E/dGkpi+BGAVaQls7JvnROkpUGiAQ+
	SWw4e4GNyDXN1KmyFa2D5UapRHhEZFUxdLdg7Z8OVaNIyVVkP8oKx8i3TLSOITeTI/2RM/f9gaq
	yqw2/Fv3tA9vV18CW2XbMs+ZWWFWvmEIEMfI8DlNUAH3uTKI8rh/R6ogugjQc8AwX57Yl8PMBuu
	HKf02LSkZzXVHhC4dVB2POOcn4xYb6Ddy6mkf9QkvS9gWJb176/gswbpnS8lfgRvOZJA88glWBr
	P13Wzl6dg+dm2BCKZtkDiKvHwWpQaRjwuoXysrN7XxUMrSYghUTWwGGo6lGOd8O67jvwVLOmKCY
	3rsEemY2np6wyxoMtNnJ2V3ZBg3OGwPnOJ3RISTB4Kjrr1coKGBT74YTBjJ+HvPV04moIXfmaxW
	oI+4++e7rzBkEwr1i0g8geEn3dtD9awPlW08fyj00RX3cGN3LeLIagZj7M+vd/a1qDp+I59RXJb
	bUTYBDGAWGubYWggDBTIz9+tz
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bb8893a89bmr604758265e9.28.1795944496191;
        Sun, 29 Nov 2026 01:28:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 29 Nov 2026 09:28:07 +0000
Message-ID: <20261129092810.146043-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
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

