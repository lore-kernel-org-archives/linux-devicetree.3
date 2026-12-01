Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142919;
	b=xQO8MNECWNWH7s76J9byi5/ic/ZGjXvCfr3rvvKxR5s8X3LhteaoJLomWDUqcjnt3Ra/
	 GovRA46omyRk6ZvfbOYhhBDu+BWROB5KqWMvaBt+6W6I8mw3MOEwcI5nF6UMn4hZFpGJR
	 SdFHYoHe3dr0DTP/FHdrbk41rEluy8AFGEZCXfgs6HkL40KpZjkoH7/iyGjmHnzlvu4Br
	 mFeH16chMCGOU5TsVwQdj35fYt2ndnuFNAsBsIjQbRJO6WuM61LbMKD4E8Nx1+s4ASpld
	 VXjbtKP0yEfYP/Bgfzm1IhCa8Kvhax71MzMPkKv1ySHHgZ2rjt/GbVCLHP3aVgKcqkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142919;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nA+U05NdBea/ZqxHlRW/lhGE/nvkCsjaD/FSQHADuW0=;
	b=keof2woLMX/Y00B0I+6Cw0TqA3NEhgiqhy2XPrURrdYriCEs3tLL0ujGRhdAwfu2VYdg
	 Dg0a7KxHpt/+ZJrH8LRQSvYLEmUXx1r0lANDrq5hprSsVIsF5C6YW276gXr6qcp5RByd/
	 jAuH/a8KaJ2FHR6mmQXTZS8yrfCK93b5xgGTxpeQ9zDf0rx1Nwq35nd14elFFsXzYrF4Z
	 Zp6nWLbNKUk8Cwd3lwD7RJ7baFkOaa2iJwLEU9Hb2nmB9B8vbjet5ERCdtby0G9uoZOJh
	 aYY8SHVYB5tqQUJCho4DpQ9+B+1jefy+p73k//ks79lP7MrS+tKxIOzSZCYON9uAkQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejjZM1jS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB43606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejjZM1jS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142918;
	b=3MO8wMbPJ5xOzivf0wN8r1MLqqqKhzPIL5PMUIIx2H8e7DybwQoP8+EzHHrPOfOHDQG/
	 zQyCW6p0u7ZW+vBKqHHExb/6kdbzt+2SFmRbIh0wQ9BUG3kdxNUub77J/uNFAymfK9hFi
	 j8rME7DikHwwo0FCqcnuRO0Hf8H1nR5sOc0UTYAn6fkvjTO1qQ9GTf7uVfJ48LV01l8Ed
	 /BHgJwqszHiQ9HHFSgCmDlN4H7AI3p6iW9HXvB2+6KELnmOwH3GpuRVuHrUQBD6yU71Ed
	 2W6tJI3CDzX1ae8Uhp4TpM0CiL21UBCAH4YDoT+ky+6S9Jw8bcJVvo5x7l5AWeSgNPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142918;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nA+U05NdBea/ZqxHlRW/lhGE/nvkCsjaD/FSQHADuW0=;
	b=br8SFdXR/AeA1XLqF873JtDVpCUpwq34uL+EsD1enVCqBxU0J0WlKhrc544IGRSGR17t
	 NlK/bXCRvif9WObRGtYu6LatNKy/fZXGylByAjQqe/Yjqey2jYI+rw4CJMfEHlV5foHRD
	 iTG6YNe8+BNLYDIuRu44qmPmKU7nSYoK74pR9dqtg/luJ5n+CatkYmn5z+3P4DGXcvBq/
	 FGE3u4n/viOKSD1zU15I7duoiV4KxdRnHHnk61glB3ZD+Tj+Q+cdjCa3u+4pycuuTar4U
	 jimfGHDMZJHVeGlRJ0LEofRi8/OUTnOaDIGRXYlkC0Dgdi2KrCsXUOyixAdOZmhsEkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B8C01F00893;
	Tue,  1 Dec 2026 16:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142918;
	bh=nA+U05NdBea/ZqxHlRW/lhGE/nvkCsjaD/FSQHADuW0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ejjZM1jSERQmaxfD+MPLcUqgUkRnyKPc8sQeaBoTchuzqGyoLuLtjqmUwqpgc9eQ/
	 iqspGXSFIseq2HuxwvQ4WC0rft7skR4EEkjf4ZzFwjvnazuj+4m2YyzGcrnwWUm72l
	 BqTrtpolAqZNFGbA3xgKAIn2f8BLtxdf8Ab4aRRwypZfynGGEh4K1SPXO8tgC88RZX
	 K5Eep7vc5qRQl4A+VB0Xvu3bOrsdasw+feEwfsefTRyX5OS1G5r1LOcj1Tk2S5Vfz2
	 zlqMKzWvHYDVb+A8ZvhVjRRW+Wa5grzoq9H+lGe2A30B4Jisja6C25stfdEIjouCLV
	 2YIOGn4l/GZsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 122084EEC3;
	Tue,  1 Dec 2026 16:35:06 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 17:34:44 +0100
Subject: [PATCH v2 4/4] arm64: dts: rockchip: enable hdmi sound on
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
Message-Id: <20261201-dw-hdmi-qp-bridge_attach-v2-4-a00c3e230898@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142904; l=838;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=b7QyQgXly/hBCdB+vkjAB5TalYjtRfOimKLF95BAxgA=;
 b=VAWt1rEzjEb/dzRjhJUPh3nfpqAGusI5E/O5c/u2OfEhJAlgbmS/pOjy8Sa/dbNOVyJ3JgnSu
 AU7FkVItD42CPIVg6+i5eD4DUnIXUYVo1TAFe60onvdhWoBgBA24sg5
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com
Content-Transfer-Encoding: 7bit

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Enable hdmi0_sound and i2s5_8ch to get sound over HDMI.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index da6282c105255..5dd3f71932ec1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -239,6 +239,10 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+&hdmi0_sound {
+	status = "okay";
+};
+
 &hdptxphy0 {
 	status = "okay";
 };
@@ -299,6 +303,10 @@ hym8563: rtc@51 {
 	};
 };
 
+&i2s5_8ch {
+	status = "okay";
+};
+
 &gmac1 {
 	clock_in_out = "output";
 	phy-handle = <&rgmii_phy1>;

-- 
2.56.1


