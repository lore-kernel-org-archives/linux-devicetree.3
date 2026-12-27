Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798385392;
	b=JCWGJvkmCEr1fHw+2b2IY3KChxaP1SyXL/FccvsVTEBHv3d0brpCUx0mHhWxg5oIeRVd
	 B7dw+uETSEjIh7SV9TcBgzdWPnwHiD3rH4KCoA76VZWuxdHlnHrr63KizMatTs6FWIg4z
	 7fspx8y1VFro79230UI4VINCbgvI9sZHdVv8H2TSBEf33ws0Y05M45eT7J+sknZE4ayXJ
	 ytWn7MgxJ0MwxsvQt6bPKSzTNwU/TsNvyEbskmOhhU1DUnP1EQ3ld6bXmmCMTn1swUQd5
	 yFsEqImg1OZBj+PkVU9hyeHw5Guc86T4BVBBlRKcsqNaHXscgQNfoKeumNno55ZGHaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385392;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ga+SgRFBnQU0FN2RIoKPaC8hhzn8FW7JQaOeisjaGoU=;
	b=xKUQmkX/kLwmiUxpMrjPKWGtcJS5dZXzn4k+IESCL1yWIWBj5lLP42kDi+vQuHeVxSi5
	 0+q1RaghnoQQliblRlAIEq+nVk4SCJL5GXegPkqs1zwW8G/MnV9nIaQFj50zdWP0ekS5G
	 p0PVwe/3skYM+rSRKCmSd0kchrNfug8zqCNFx9Rv5mENAH+NKLmp1PD730loQBa+FzrDC
	 qrXbqYqNZBE8jPSAyv7yEQDlg4FeXYkcmkfjuIzQEpIeTaQd5t5GtwyZSgDWznsWzOWIL
	 UXfEKaEvErcroW4cag2Qr3wenoUQHdPoBXaQtZZJC+Jk4WlUzPLpTvOFXdQ4ahx7+XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F17WrP0t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99411606A324
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 15:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F17WrP0t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798385392;
	b=iDJ5k9o8oAH+krBHw19HjO2o3FrIlZOsZa+hakxIEptHRVA8t8X3HPIHj4YduP7vrRcC
	 GnPavgh+aiutGAIC3dTOzVDa7k5t2n1+hhcYvaiN+GuNiqCKpeqx/EG0V9oZYdOFVCJDR
	 7O6bWbWwHlQanoRX372YG4r7nUBEu0XvMJoft+4wqksWNWT8ItN9dKSZtUPewjPOF2VkD
	 f42iBKaINmeKFL4quWJ4zakLVi1/Isl0xgwQ23zJG8pZBL0PhiwygpqHVl6mmkS+sGZdz
	 heTHlvH/TFIcB7X67lEbanl65YmtVn7SICOay/p7uKcRVbQTo71/+IrXRXtUqVtLNUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798385392;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ga+SgRFBnQU0FN2RIoKPaC8hhzn8FW7JQaOeisjaGoU=;
	b=VfEwMqx1+0kqz4Q/SDREa3i14fLzaN5slJWfJPTld+VYkDKpjz/XNcMDSYKZu3Jg7zDx
	 yEJJCrD1JvwAfiUVFmouEkgBSJz1MQwZYE13FltmqxMgvTD1giNiACl6PuMgn6y5YcJ/b
	 TzOQvoZJJhOsmQK+erPgSVDA8Iq9oFKEOVb0kSOOhBVPOBha0v+t6EiSwYYrZQITXMbSN
	 fFqY7TYj5ZOd15pQeEn4q94rpMmdAJPlThh8/LxLK4GlyDydo5Jn5OIjcA6rZIekS1E2e
	 gMDUSDZKlepjPS5VJnGmXgrtNcJ1BRpjPxg+ZeH+rurDZwD8LpVSp4/5fonKZhrejjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F7971F000DB;
	Sun, 27 Dec 2026 15:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385392;
	bh=Ga+SgRFBnQU0FN2RIoKPaC8hhzn8FW7JQaOeisjaGoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F17WrP0tFyeTPkhHmn8PfjOTO6QDa7a5uEXAAnWLL0BMOn9jdUWSAW9bOvhCHjRTA
	 Cg6ZTxF5K3AVDHovxyt+ODExZACGlaPdLL3gvSahN4HXzaaWPyFZPbsGcjW+wIx5p7
	 qQ6RGBA4YjgvvPsIPYFFfejYVLrj0sA7RLmfmwNQQ2mBkE9U9YrGrwhnx3YfkYB64i
	 nHwH14o0BUWqU6/dNZR1FS5Mf8ri8P0PHEIR8t0eCQAI23Mrxolcsg3fg4EOLg8SPk
	 o+dVKJqmx5qm/Tr3A1jOXutVdkt7BvZQ///05qYoPtzAtg1XY/YbbDGom29A7G2EdF
	 muRanxyhXkI6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A06A58119;
	Sun, 27 Dec 2026 15:29:51 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Sun, 27 Dec 2026 15:29:52 +0000
Subject: [PATCH 2/2] arm64: dts: rockchip: enable HDMI on rk3566-nanopi-r3s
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
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v1-2-e8f250e11f17@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Shawn Lin <shawn.lin@rock-chips.com>, Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798385390; l=1883;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=43fKLQMn11jmT0i7SsHeaYlZEu6LnoqqkvAvDMD+oj4=;
 b=vkCdtnpZf0B0+48zeWixOJ2bSEb0nOQYeqbwUHyJSEEEgmv3oeAqCwM6ZRADo6KPePRrc1Zub
 vSUesCouaVHBDG5Z95Si1ln+TEi3JjjwugZBRMyzFqeQL1nmQsVDtU9
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
Reply-To: brad@danga.com
Content-Transfer-Encoding: 7bit

From: Brad Fitzpatrick <brad@danga.com>

The board carries an HDMI Type-A output on both the original and the
LTS revision that share this dts, fed by VP0 from the RK809 image LDOs.
Enable it the same way the other RK3566 boards do.

Verified on an R3S-LTS driving a 4K display.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts b/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts
index 840de1752202d..dc08ce0451ea3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts
@@ -68,6 +68,17 @@ wan_led: led-2 {
 		};
 	};
 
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
+
 	vcc3v3_sys: regulator-vcc3v3-sys {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc3v3_sys";
@@ -157,6 +168,28 @@ &gpu {
 	status = "okay";
 };
 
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
+&hdmi_sound {
+	status = "okay";
+};
+
 &i2c0 {
 	status = "okay";
 
@@ -402,6 +435,10 @@ hym8563: rtc@51 {
 	};
 };
 
+&i2s0_8ch {
+	status = "okay";
+};
+
 &mdio1 {
 	rgmii_phy1: ethernet-phy@1 {
 		compatible = "ethernet-phy-ieee802.3-c22";
@@ -551,3 +588,10 @@ &vop {
 &vop_mmu {
 	status = "okay";
 };
+
+&vp0 {
+	vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
+		reg = <ROCKCHIP_VOP2_EP_HDMI0>;
+		remote-endpoint = <&hdmi_in_vp0>;
+	};
+};

-- 
2.43.0


