Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798496752;
	b=qq2abXPVLe0OqAC/R/JoNJtIxPle8OFl8O0l0sZGMsgqFaGmVgH4eoBz3QgLh0oDvuLX
	 pbgqlVVgOOeD0ku01Xb3x5Gm+DBISOrKd7IQeWcMXe/nY1cmy9rh2MXjH4MDSrQq9gnKf
	 kiqqS2biddlzsm5MhtVlf/BtDwiF1fbwMbTH5c6+clHl2WhBx/w98Z11lsO8DOss2P+Q9
	 o2vxaXf9ft2as42TWSQzMs45SMhBEJmwWyE63EK7443+LW732vpwUOOl2XAeU8n9VDSRo
	 oUJWSnalCYqO0nP6tJHoz9Pq1gzwUkqmCuzzDcM/DP9xE+GF0g0RbDl7gYufM3s4tsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TglMg4Dwp24JwHTX7eiNZAxp3WaqUmKIQkCyg6F2Ds4=;
	b=kMET91yr6u20XfFNSjx/jyhrFHIfBbD5y9Vo9n8tfIGv3zeCj3syyr9ghEaD7LkNLHTB
	 sPhBacW/8cmyW78su5SeUxSqsbd1vZDvk3I1IRQ2Z3KPFvjpcIk65jJ7+E5VPbEojvmGJ
	 UcUdC+NNNyenyUj2nZFC4k6Hp9DZD2a3CwPJWxyM8QvqHPz9YCtYqWfLVyCCeCfp0xYBs
	 Z0bDJmMqhsgXqAOIGTLXWqxJhLWAEJsIO6BotPNLaUCyS8slbBuSXOE/6QbDEgTh9n49c
	 XFe4I++fFIeRxbfx5lbT88b3zyZT4dUtYQ8dPvekqaKtTXtBcctkCMUx3C9D7ldelyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUWhHpm5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD96606A68B
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 22:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUWhHpm5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798496752;
	b=SBK0tlNtilSG3TenuPcOLQNzAHtd9ys4YK8pLJRZSDiRDS/tKlPpROpjaus6JGhPlF0r
	 ppGsnRaOTgpK0q53Tbeu6au3JrY9mQq0rQi697nn5D+qnDyyUZIZpn2ve9TSYeF70QJAf
	 s/P3TiQhI777IfFL4rzLrDIZkTZUFsUuaoAeMC7sZFlef2BKwwhq8+18+D9Ibb1yTRwE8
	 280dE3VyWlDIOs9v7eGxpmu0BS+v97uQPMf+Ry7K5xxEQFYKh+eYUHwN01ZfmKKz/dpbc
	 q3otRlckOPLq1/OGxfBgOonPvy/qE+KAcuNLHLIjqnbfeiETwS9ZV47vTIx0JiHUf9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798496752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TglMg4Dwp24JwHTX7eiNZAxp3WaqUmKIQkCyg6F2Ds4=;
	b=OjydhA0a0/PBNmifNXmKVGlj6ZoOUlSo8KC/fW74IwdgstmaeiIBuph4AaI08/mynMIm
	 1bwBsK7SMKCqBKiTI9EHuwXbA/Xxq119d6jCsWxXf75JbNSXAvZV9GWCPmXa7S+exVWdq
	 TuyqTtTZUZEIIwNhhbdH1c3WRHsf+gCqWqHn/HFrD0cAZFcAnRSs/zNHWDxq7v+zidMbn
	 XrY76wPhblwkrBKRCh57OUT38RRC6TFXyAv568e9D12kFIm9mWOA8wOATVHthWrFZ6g+2
	 iZsxbT/Uay+eSx7X88IbojPRNhe9ujn9xM/eyyCXqaFf2k70k5z6uZIrLFm/jNh/dvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 519361F000DC;
	Mon, 28 Dec 2026 22:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496751;
	bh=TglMg4Dwp24JwHTX7eiNZAxp3WaqUmKIQkCyg6F2Ds4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oUWhHpm59wqk/PgKrKhuQNgb+/NOnLic2pBgaFQmQFaLQJ/PaSRpXIsqojGDcUmIO
	 0o6Y4xTCFLO/rI9vFplcqRT4WofmCIjsjqoMD7noFW9H9Yel5S/b51thLkjsJ9b0lQ
	 jVXDHfzLxFTh4pbLZrfY1J13M5TmfXZeFbewaimGFC/hwsHCI/xCx+vfdiHSjsGw+p
	 ZENvd1Xs5nGyXCjfRTM9z3uHViLLrhWhYUzxnhxKA37LeG4i4mnX6FZdwHuDuxIeLW
	 tqFvJsw8fHZGrb4zq3T33TJLPoUXM6RbUWGtjoAx6JQL/nHRZQ62whu/CFclrsOQCK
	 qjPd0yDlNE0zA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDB8E584BB;
	Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Mon, 28 Dec 2026 22:25:50 +0000
Subject: [PATCH v3 3/3] arm64: dts: rockchip: add NanoPi R3S-LTS board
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
Message-Id: <20261228-bradfitz-vop2-endpoint-interface-id-v3-3-71187a4b0368@danga.com>
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
In-Reply-To: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798496748; l=2941;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=O34nBoiM8vRsVRP8UJEHDNEnX8L2hQumdSXV+Dtf4Ag=;
 b=qsnmWzh94K+Fl03gFTKJzHy15rgSkRuMewHPU+Gsj7Ah2pXaLksnn8xqmn6oX855ORZOSjv1J
 8qk4SyCwWS2Cwn29n3D/rEUy7bB9MuL3ZsK4s24cLxt03N2itI+Bl+G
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


