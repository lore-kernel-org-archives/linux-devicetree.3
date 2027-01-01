Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798846031;
	b=CpDNxoIwBbLICzmwf1cNAu9WLi1+wmbYCFhAst1TiDoZ4vfJGZJvJL281f38bO77qj0s
	 Sohxv9zCZXPq1ztI8cyEwBYl9R5fSv1EnVuDN3J9YWsGb0mhuuMb9tIsVbHWBtFH/QmiD
	 BQRDwZjA6kQPNoImnDXEyjAvpS776Ca/f8wk2RfifZzqg1rxmh5MbHx8YkrWyBz6v5Hiz
	 rzoPmQnU7AFoq/zqLvleWZPNISNaL1Y9k7in42V7NoGECsERoAHexmlrm3X9GJnCM5vaV
	 ppoHHWuPMycfP2yzIO3TYMcTfd9GSvi1VQXFgtfpd7Jvp3iuXg23BSlKQS5HDkx1DQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846031;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tDMooBX7CGkS5ME+cVEbJ5cY3PDCxrnSltwz2zKCK3I=;
	b=5KqEyeF84D3RuYXjzl6ek6ZlnWs72LiDlmCfYgAI3xOsZ/hzN5nwCOAffFGZd7/PwjtD
	 Yd/yaF+h7XxSFqBq3byCJVPcAzt8LDEoz/ozE0XSP9Joq1kTz/9G63Wt99kuFzgf1Qb6p
	 BU6fq5tEQcTus3XhJRuO4CkodwnYRoAHnueemZCX12yGP7yvzZV5O5rSDCYzW/TY+/7My
	 xdUNIpKGhWFdQZJASZQbEYu8hLfOcZ5tkqzF531FWcIwt+TsMCEJDkQPLT8VwTdDp1hRD
	 q/KErpWfaiI1k6fwOta721Am/KYxP8xBvlx04++CF8ymFbSRjv4TeTth/SHFeAqEB3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCxCRnyF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CDE606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 23:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCxCRnyF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8591F000C4;
	Fri,  1 Jan 2027 23:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798846031;
	bh=tDMooBX7CGkS5ME+cVEbJ5cY3PDCxrnSltwz2zKCK3I=;
	h=From:Date:Subject:To:Cc;
	b=eCxCRnyFeNJn6gLkPzYDP4Cp8n3NKyRZ/yUr8hp3azdXxkmrVLNWfZFpyw870U0Qe
	 27m7W/YVS0jz1AILy4oggZipvx4O6xVW68iSMUX6CMf92/9y58UL3WMWEES3fu7kNT
	 hlMDmt1IKVs4nmc9HeGhbyjXZmhuUKHSmDLI8uJHAn3w+36ko662kNcV+l31A1TqNL
	 T5sn3SsL6lFCUFCSvML47qKDo4BE0iUqtJ1K/KtKJ56TjcdhmsTjxdePJM5XiyGGLi
	 YFoJM8zIwVz3BU7y8akq50CkAx42o7E4gzh5wgWDIeRnXkyofzFdnYgrvH6ceXU6Cq
	 ltgGg2O5kJaNw==
From: Mark Brown <broonie@kernel.org>
Date: Fri, 01 Jan 2027 23:11:30 +0000
Subject: [PATCH] arm64: dts: rockchip: Describe the USB-C power input on
 rk3399-roc-pc
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-renegade-elite-usb-c-v1-1-686b5b408bfd@kernel.org>
X-B4-Tracking: v=1; b=H4sIAKQyOGsC/yXMQQqDMBBG4avIrDuQqGD1KtKFib86RVLJaCmId
 zfV5bd4bydFFCg12U4RX1H5hAT7yMhPXRjB0idTbvLKWGM5ImDsejBmWcGbOvbsalcNgHkWdUk
 pXSIG+V3b9nVbN/eGX/8vOo4TKXacf3gAAAA=
X-Change-ID: 20270101-renegade-elite-usb-c-b9b7fee08394
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Da Xue <da@libre.computer>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2760; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Sx521wXMVwXmN0ur3pxS6veBq2wSBVPk0JplqspUkq8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLItzDwZN+z96bUkzbB4xiyPewem7A6yF/qUwX70T2qNx
 cr52Us3dZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiJbMZGW5fuKO3r69o+/xS
 k9KMkmVKyf9sPMx+SD7r+DxzVznLkcUMfyVv5zdd3ft/2uYbwX8E+14eYNztffflmvUvnryakT5
 x8k8+AA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

The board is powered through the USB-C port that fusb0 looks after, but
the connector node required by the binding is missing so the OS does not
know this.  The driver falls back to a dual role port that sinks no more
than 400mA at 5V.

Describe the connector as a sink that wants 15W. Revision V1.2A has
capacitors rated for 10V on VBUS, so don't ask for more than 9V. The
values are those in the vendor's device tree, where firmware rather than
the kernel manages the port:

 https://github.com/libre-computer-project/libretech-linux

rk3399-roc-pc-plus has its power from elsewhere, so leave it as it was.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
There is also a driver change needed to avoid a reset of the controller,
I'll send that separately.
---
 arch/arm64/boot/dts/rockchip/rk3399-roc-pc-plus.dts |  3 +++
 arch/arm64/boot/dts/rockchip/rk3399-roc-pc.dtsi     | 17 +++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-roc-pc-plus.dts b/arch/arm64/boot/dts/rockchip/rk3399-roc-pc-plus.dts
index 960faef1bb29..667441325f41 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-roc-pc-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-roc-pc-plus.dts
@@ -95,6 +95,9 @@ leds {
 
 &fusb0 {
 	vbus-supply = <&vcc_vbus_typec1>;
+
+	/* This board isn't powered through the port */
+	/delete-node/ connector;
 };
 
 &i2c0 {
diff --git a/arch/arm64/boot/dts/rockchip/rk3399-roc-pc.dtsi b/arch/arm64/boot/dts/rockchip/rk3399-roc-pc.dtsi
index ac62e8f5d9f5..ff4d39380d04 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-roc-pc.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3399-roc-pc.dtsi
@@ -6,6 +6,7 @@
 /dts-v1/;
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/pwm/pwm.h>
+#include <dt-bindings/usb/pd.h>
 #include "rk3399.dtsi"
 
 / {
@@ -553,6 +554,22 @@ fusb0: usb-typec@22 {
 		pinctrl-0 = <&fusb0_int>;
 		vbus-supply = <&vcc_vbus_typec0>;
 		status = "okay";
+
+		/*
+		 * This port is the board's power input and can't supply power.
+		 * Don't ask for more than 9V, as some revisions of the board
+		 * have capacitors rated for 10V on VBUS.
+		 */
+		connector {
+			compatible = "usb-c-connector";
+			label = "USB-C0";
+			data-role = "dual";
+			power-role = "sink";
+			op-sink-microwatt = <15000000>;
+			sink-pdos =
+				<PDO_FIXED(5000, 3000, PDO_FIXED_USB_COMM)>,
+				<PDO_FIXED(9000, 3000, 0)>;
+		};
 	};
 
 	mp8859: regulator@66 {

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20270101-renegade-elite-usb-c-b9b7fee08394

Best regards,
--  
Mark Brown <broonie@kernel.org>

