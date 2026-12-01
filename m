Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142919;
	b=hrDKQo86/xyEuX9JmacOKVNhYAU1eUGOR/QsB7dl5JL9nRDq3qeCATw3Gnn4HwCFZaE+
	 6kuTjOBqV3puBDZR9VlTPq6OZpEZLxYIrNo/HIPKxI1J6WVbSs3Ts0v8jdX8kUp4VxgtH
	 PpWscaI416vmPTYCCC/9FP0By5nHIE6DCnPfyJQq6fXpR4KjsEkYJ/6uZzClXZAnJvjAI
	 UXcYrC9FT/3oFgJJ8ck60SMT8sOAdOnt861pTcbVdhpenMV3ed13PwZIM9WyfGsGbyX4N
	 tG9fo83BOPr05H5tX9PdELKl2XgP86IOTsBgG/mTCNYAqmUeGzHuquEToy/FUbnolfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142919;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0f75XVXDjeS5Ft7QiJou71xnajVQrPog4Dl1qKeF7E0=;
	b=nsXMcbHdbX88DVnydT+21BU0Zu1Jc5Ci27+eSibX5iuErxuBXvmAsIsnuCsqigbzs4Zf
	 3R5fk1MaXBt/QSB82oM3ImaqMvjUdj2+ZUgRViLhPshFZhASuVpcBmsimbUio4tO/nrjx
	 psQscM9s2LJV3hqH2bfSM5oGFrcslQsogxMIFG8IpaGGZgSsF+dymipX0O95Frdvb27S8
	 jbK61oDxxDy94mthNZK66f6EVzPduu1/FUso+8Xytp+t1PvhqNBRt7dqxaPKTduVO4GtZ
	 0AvKDl81jpDeZBXoEzYg+O/CIpaFxMyIaTiP5D8Ikzw285or0IQIjRzWzeYY2iwLc7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiuzUY4A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB65606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiuzUY4A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142919;
	b=vtEQKIjHLAey9Jm0jFwdXZ0UqemBBwi55eHDM3gQwJVaWBuuEKi7974ps/DoYCBVlbwI
	 UXoJTu/Z3IMM1EWCaqq/DD4Dr6GZHjwG3zHLbdRla9Qd+hULaFP1lDvK53gFyGuW8sOii
	 vmoIaIj1tBUsaZOekuGsTVmI9cbUsL0RwhwWFc9VfJLWJEJP6zbTbfeVttWqHgsCbeSrx
	 9VINz/o+dfu5kyDPU4da2cS0jUq2qarxZ0yjvfRY0iOePRNcKuzYTr23jGivbBtwmhk4q
	 kTkFXHAtiqd8wvAl1wrDiLMDfLNywvkJTaOz1NiWCuDUSdrLFp38qGbCmsSJlR7aN0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142919;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0f75XVXDjeS5Ft7QiJou71xnajVQrPog4Dl1qKeF7E0=;
	b=vKvxwC/jUDGW7BDVyWv5ooofdBUd9k6KadS8dqvqTa3JysKnl6RvABiRXOWrGjR4OqHp
	 ffiJfjfwkrALg+kOR6KoaYSyHQ/+VXUFeW62SgHdmGXLAXzBAR0Wilsr4qZuoDFMR3+60
	 G2BhatGonoOJuP9Y93+IZMsXfTK4aUozeFQhcxjiX/CfRwO8XvMvO5If1ezGSCgIEfvbr
	 VERp02ibVViL7W6Vlcbkhsgocn444WDZgGK07H5IYnpnOkOoZEwWq+b5nwHP+QVoFVRcY
	 V9b3ZyYlFWLMH5RMKhWIZeMb3TSmQwlhH/dROV6MK6YqZcuosrD+SDjoSNwWpN/MYIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68BDB1F00899;
	Tue,  1 Dec 2026 16:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142919;
	bh=0f75XVXDjeS5Ft7QiJou71xnajVQrPog4Dl1qKeF7E0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DiuzUY4AVWfu05F+Tzycdhz/t7Kq0jsYvzEqV6wHv/ADQiDa8aSPyDqleSdc1uUBw
	 hI9HnNonaswfKJ4E/tlCMhiAbkLKsuY9Ek12/0sJkNE6x62wodj9dVf2IEu+VomFh3
	 CrrSuBUkH/bf+Tbiy0b6POjyFEoCOIMaSOk6jnb1Fx1hjaBvX5X8B9vdLCcIkPCpmc
	 ORQ0YRCDTNZQU6T/s2Wp72Ax/RQMPgYkWu3YiiySe5g3KDBo640meonSF3C2s/RcOD
	 MnxUpl7MZy0+HF4CXLcuDz3PamqyBMrnGRFnxVacIzg5WZ0CBBDgm6Y/SXaLtifcci
	 72HkmUcYDbjPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E39B14EEBF;
	Tue,  1 Dec 2026 16:35:05 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 17:34:43 +0100
Subject: [PATCH v2 3/4] arm64: dts: rockchip: use i2c-gpio for hdmi ddc on
 rk3588-h96-max-v58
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
Message-Id: <20261201-dw-hdmi-qp-bridge_attach-v2-3-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142904; l=2059;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=h2CeWYfcmCc7QRBoMSkTjlzbKfcr/fEc1bzrYkJQtPU=;
 b=gf6PHpB/sN8XvVJb11aa4CR2MYyC/hJH2q4G3CZz7y13+xm3bcGf5yjLXWnw26cqiVMcs//1v
 mX21/4JSfwDD7d696I6Jrr9E3iTmJOKat+cNeDPedg14jhR59qNo7yX
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com
Content-Transfer-Encoding: 7bit

From: Joachim Eastwood <joachim.eastwood@gmail.com>

On-chip DDC controller is unreliable on this board so override DDC on
the HDMI connector with i2c-gpio. The root cause of breakage is not
known but on-chip DDC controller refuses to read the EDID.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 .../arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index 3811f9a73bb6c..da6282c105255 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -37,6 +37,7 @@ chosen {
 
 	hdmi0-con {
 		compatible = "hdmi-connector";
+		ddc-i2c-bus = <&i2c_gpio_ddc>;
 		type = "a";
 
 		port {
@@ -46,6 +47,16 @@ hdmi0_con_in: endpoint {
 		};
 	};
 
+	/* on-chip DDC controller is unreliable on this board */
+	i2c_gpio_ddc: i2c-ddc {
+		compatible = "i2c-gpio";
+		pinctrl-names = "default";
+		pinctrl-0 = <&i2c_ddc_scl &i2c_ddc_sda>;
+		scl-gpios = <&gpio4 RK_PB7 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		sda-gpios = <&gpio4 RK_PC0 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		i2c-gpio,delay-us = <5>;
+	};
+
 	ir-receiver {
 		compatible = "gpio-ir-receiver";
 		gpios = <&gpio0 RK_PD4 GPIO_ACTIVE_LOW>;
@@ -211,8 +222,7 @@ &gpu {
 
 &hdmi0 {
 	frl-enable-gpios = <&gpio4 RK_PB1 GPIO_ACTIVE_LOW>;
-	pinctrl-0 = <&hdmim0_tx0_cec &hdmim0_tx0_hpd
-		     &hdmim0_tx0_scl &hdmim0_tx0_sda &hdmi0_tx_on_h>;
+	pinctrl-0 = <&hdmim0_tx0_cec &hdmim0_tx0_hpd &hdmi0_tx_on_h>;
 	pinctrl-names = "default";
 	status = "okay";
 };
@@ -347,6 +357,14 @@ hdmi {
 		hdmi0_tx_on_h: hdmi0-tx-on-h {
 			rockchip,pins = <4 RK_PB1 RK_FUNC_GPIO &pcfg_pull_none>;
 		};
+
+		i2c_ddc_scl: i2c-ddc-scl {
+			rockchip,pins = <4 RK_PB7 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		i2c_ddc_sda: i2c-ddc-sda {
+			rockchip,pins = <4 RK_PC0 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
 	};
 
 	hym8563 {

-- 
2.56.1


