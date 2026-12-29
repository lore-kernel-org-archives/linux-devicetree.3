Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798566408;
	b=mbEEbOlww0FbUIQjyA5N5tr5hJE1SmY6G/jEN2VqFkUxwKlgxk1t99Yizm5bD0Fmeqh7
	 /mvhmQDnioNM4kjfpW4ULGBMy1OF7yS2HMgoT3BiyeOSkAzAUXgC9i2IyUlRDwByuYxb5
	 2Sts8vgUqJwTnUUftn80udOfskrRvgSmESqaIe/kJ5C7dx4WJS16GX+OMaTpDyIs1j+tl
	 FemP2hVCd+Ji7ocOE+Yc1NHQzqTOOUfD6Mt4ILk8JKol8R+rua9alvBHnXS48AzgctYV9
	 bCZzQCCUpZ781eI//qywQB5K+xrMwS0pnZ3B4bqWcBSJNyGMBZ5bixO0hS4/KwA2RFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TglMg4Dwp24JwHTX7eiNZAxp3WaqUmKIQkCyg6F2Ds4=;
	b=MkN5DZN6BjmVDVkrppJjXM/V6ZuzgkyVPpkKyXhkQtDLBzpcyak++cof+5Xs3AQoXxKm
	 FOLW+7YQSjBFl17GBvnsvPD2JVw47lZwKrwmYcGlkFCc/wpjRAjUmTGdY2lNvgitHL9fS
	 akVT9yW77IQhI5d9TS59mCMWDxv9qV0UkZ7L5cSjxtzmWrLdHJh5xGYjA5yKFarI1H8Be
	 D3wREN8KljqNtz2shUAa3F1Xxyipr1Hmj20GzdNgbNcpe9pM8y9nTz6PYKk6DTaSClwTb
	 965qX/0eeLE4ivk7N/UPZgNmPf/p6jeMe4NZlqF9PiYpf9I/TrtUJfXw6APC6Ba6gaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGnFuOU+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D569B606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGnFuOU+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798566408;
	b=IrTGaDd0vms1LeYzo00QE/7Lg3pA5BRold770LRhEglfeVvaxw7LzNcDHxYzrAU9772b
	 Xcr52ODNme8TW1iDeb7hsP1YE4XcOpkPIh0M8LUyeIwhhmlSMBHMqY4LU98JNj1rEzMxK
	 LoxO0kM6dU5R8mUeQpz1n3Z9rqzyPIwxACmHJwpTtjq5sh7nYbpRCGUDf8L/WPweIF333
	 wwHMOFe0GbBWCMRh4xn6du7DosqZKbGA4DH4iLnK9tKcKmY7VlKvD2DPSPLwlk2cpcNhG
	 eC+2Nc1fkiZiUZ/hMJy2h5qPc+d+1O018GDx0TzTIgNz+EG0z46lPYe0vgVG4TXOdkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798566408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TglMg4Dwp24JwHTX7eiNZAxp3WaqUmKIQkCyg6F2Ds4=;
	b=mkRkB66tCqIcQeNPWGO6MVtf3gghJUVc104aQjGNNhFCIhYb+TUbK81K4U7ktDrazm41
	 29opPvSNGumBzE4Gy0kO4Q2g5ZI0MwkdER8q3o2Rp1sdb95ahzHFkIdJjOJ3BZgSddzU+
	 VFThoFxmnq+/71TlATJU43d3zksABuuyqRcUY9HdCVFsRnUaM/HDonx7qjAAZ18bksMOL
	 zRESAqYA3blCKpoqTFq+0MBiiU4hNdQzjWIetxtD8nNqSPd7MT9D5k3EucGsdUeWMnwNK
	 ke2+v3cRD0TlTNosCDVbPv4znuesKluKh7ai8pOQQOC1SEZfH4e42KiefQfJfbnEu5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22E491F000E7;
	Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566408;
	bh=TglMg4Dwp24JwHTX7eiNZAxp3WaqUmKIQkCyg6F2Ds4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZGnFuOU+4vMm6yh8VwChAbko9479f63H/zrQ7RrPpBshxT0Ytf+cTSI6gNti8Je/R
	 SfSmE2062OA1fSTN7QVZnELiakQsOq1qoj+uKQ5tOxxoej8lHnM5X0JiXArHIEA/qu
	 OurBCu77pmUojgawypDK/LhQCPKb3pccsq0sZqTX05K4tIw8N1zAz4hFgBepZHx9Ot
	 yvPGk+7PVixLWOpS2xwLGLv23X4y8/S2O08o8Hi298UBnLvZ2cBWUyobn9n00ERpLH
	 TION+NbuYYDK6cj/8/yLKHetsD63so8bVoAKwfshLI+2nE9NyUrEbawpPMnnaG3Cj8
	 ytSkWBQj2ppxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A598A58835;
	Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Tue, 29 Dec 2026 17:46:49 +0000
Subject: [PATCH v4 3/3] arm64: dts: rockchip: add NanoPi R3S-LTS board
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
Message-Id: <20261229-bradfitz-vop2-endpoint-interface-id-v4-3-6810e8ddb453@danga.com>
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
In-Reply-To: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798566406; l=2941;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=O34nBoiM8vRsVRP8UJEHDNEnX8L2hQumdSXV+Dtf4Ag=;
 b=LdA/rUTwXHhSjDIu1qKTHytJ2sSeiQKNTkuQk4Sk4S8kKwRS5YJpOKyCWsjHcrUppe1f6uisX
 ZkQKGDeksvRBWfRUUXo+/a9uQwmmmDbw7/G9E4F+v/BB+/FWu+e3QVP
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
Reply-To: brad@danga.com
Content-Transfer-Encoding: 7bit

From: Brad Fitzpatrick <brad@danga.com>

The original NanoPi R3S has no HDMI port; FriendlyELEC added one on the
LTS revision, which shares this SoC and most other hardware. Add a
board dts for the LTS carrying the HDMI output, its connector node, and
the i2s0_8ch DAI that the SoC dtsi wires to hdmi-sound. The shared
rk3566-nanopi-r3s dts stays untouched, safe for the original board.

Verified on hardware: 4K video and HDMI audio from this wiring.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 arch/arm64/boot/dts/rockchip/Makefile              |  1 +
 .../boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts    | 66 ++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index 442d322a20cf7..716a95592ed32 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -137,6 +137,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-soquartz-model-a.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-box-demo.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-lckfb-tspi.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-lubancat-1.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-nanopi-r3s-lts.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-nanopi-r3s.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-bigtreetech-cb2-manta.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-bigtreetech-pi2.dtb
diff --git a/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts b/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts
new file mode 100644
index 0000000000000..0942c2ef82604
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts
@@ -0,0 +1,66 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * FriendlyELEC NanoPi R3S-LTS
+ *
+ * The LTS revision carries an HDMI output that the original
+ * NanoPi R3S lacks, plus a speaker interface and a third
+ * button; only the HDMI is wired here, the rest waits on
+ * vendor confirmation of the exact pins.
+ *
+ * Copyright (c) 2026 Brad Fitzpatrick <brad@danga.com>
+ */
+
+/dts-v1/;
+#include "rk3566-nanopi-r3s.dts"
+
+/ {
+	model = "FriendlyELEC NanoPi R3S-LTS";
+	compatible = "friendlyarm,nanopi-r3s-lts", "rockchip,rk3566";
+
+	hdmi-con {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint = <&hdmi_out_con>;
+			};
+		};
+	};
+};
+
+&hdmi {
+	avdd-0v9-supply = <&vdda0v9_image>;
+	avdd-1v8-supply = <&vcca1v8_image>;
+	status = "okay";
+};
+
+&hdmi_in {
+	hdmi_in_vp0: endpoint {
+		remote-endpoint = <&vp0_out_hdmi>;
+	};
+};
+
+&hdmi_out {
+	hdmi_out_con: endpoint {
+		remote-endpoint = <&hdmi_con_in>;
+	};
+};
+
+
+&hdmi_sound {
+	status = "okay";
+};
+
+
+&i2s0_8ch {
+	status = "okay";
+};
+
+
+&vp0 {
+	vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
+		reg = <ROCKCHIP_VOP2_EP_HDMI0>;
+		remote-endpoint = <&hdmi_in_vp0>;
+	};
+};

-- 
2.43.0


