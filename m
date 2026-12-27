Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798397583;
	b=ECy2VU4XieulElZCdWT4nbxk1oxdXvkQWfGitudxWAKt75SbU8l4Ip+cUXOylI3kN0LB
	 JEqEKLHxVFgE0Dv/bRZILFSkTKePhszIKFIcVqhYwB1qKPbieEGOLM1zcQ5k2H+lkcPIU
	 yDtgBXHWrbHQ5epeg2WcB/BkZ0dRBB2uYxBBri67S3/SN3YVXrEAiAvXCoONimuwz0s+l
	 WWu5SqeVpzLyiCWmGc8zUlUP+rLiPag4Arzv2cEpEt1cWm0WiouuH3PVSzTzLKeRO2rjg
	 HKGhlg4ieGYyuUjvnLhZ1+Qae+24gJz6FwGiXvqhHcVZH4+7xVeeErdru+haBHpcdQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LC2Qvb9jK2++JnzQPQ+0XTF4UiwXZbEYnt+k8z8TtTk=;
	b=MkPz9vWYedWkEugGKedMD7GkbkW263kyB9e5iI8EQQMhcDdvB/ykTlH8W4cxGYeWDB+G
	 KgpylkZHcs//veQ3nLkn2zJoVGe3lguaiQMeVyUxbqDZPwnktxT3atixX3fwQxrF9aeB+
	 a3z0sg4Jd2GfLcBspTS3/C853eE4Yklxfty0H0U/FbQEcI4NaA+4ZpZm9sstpOkl0kciF
	 9pZkNr+1M9TZTNsz7oVUBW7HH8oC/ebYvkwbJOEYKaRoPTgrSR1jSBfHVUFR/bBjcwme8
	 C7gtfmeezojdVtHWOZ9b5NYUre4fGFs3YO+svLIHzYRQEDSgURBbnjvYz2rR9NLlzrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P82P1l9T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F661606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P82P1l9T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798397582;
	b=ylCDi+UmmgrdYIQgL2aY6EuL/UYyHN/ThMCab/4OzsI41Cx1JxAIPw2i8DbL8DZ7KFjk
	 XHb4WzfKYEC40IhvvmXalOTImmnLNmEwltcH47YN5g1PPr4UxMWxTFJsJcQNj8/PrdV/l
	 pBB328eto/cymFdm/UoTOHSIehKVdLhCvwFYdoYHFNt2M94W3X8kFy73P/LE5FPYoiXtt
	 opsHSuDnZv/Mj4qgWQM7p5Qd4ksjyqQBCOVEVe4KZJU5BSSsBAfUwmxlu7G6iYrxCXVEw
	 xycOqwizIRKQEInNo+jNx8p83jHU+Vn+ntuyOvf5UtILMvWA8h6LowlrIMjhrj/xuxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798397582;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LC2Qvb9jK2++JnzQPQ+0XTF4UiwXZbEYnt+k8z8TtTk=;
	b=KdgfzyCJrwoD51K8ENK91GmX3JBn1vzCO2wnvByogRDItF37snOkez6Nz83W2IarKZS4
	 c919EmzFX/Mg3M9irSSJuIBNCa1brbfa9NAqKf65rea2PlBKNMXQYRAp2Wn40DYmpZV7o
	 wKxX63EsIiLvWfHGIBF+2h+spl9hsRyuLNP12sqKA4AXBtJYHwhYs+0uchlqDeCH5zzus
	 c8j/95YRoqaYVJy24El0ag7HAx/OQrpkS81uqhIbr8e6jBMNHAMaLUMRFyhWQlj9ate7n
	 38X0FEzSUJmPoG1Tvw2Vkz9mzBDpTXF64mjOJgNhs7WDHq+ibbRQ/4lVKpuAZDFsQ6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 201871F000D9;
	Sun, 27 Dec 2026 18:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798397582;
	bh=LC2Qvb9jK2++JnzQPQ+0XTF4UiwXZbEYnt+k8z8TtTk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=P82P1l9Tlf2hUjiw8H7NouwO4Wfc1mbi5u3+HnpgJaW6b9UKaZOu3//pHHgWVsFYx
	 IcaHEZpo4JUvkKDKOl1u2FGVcKOe7xH+EuWc0ISNCmQI2UaJ6V5cDLsZkmHMCZfwTa
	 YNVd8D2QV1AWFih3CpMwYObCmYiIWhXQTXNIzXx89hkXZ7pGEUmQAySPW0eQSkAj36
	 L+9K0E3+IojZ5PFtX9YiESwjEnnw7KG47rzovSaRc03a1iBURsw0xSqBbnsJEAKhQX
	 joZjhao7GMKoSeyYHJwIw6lJKNS6hyms7gMkwMyuwCVK0pajGQcwuRK0TIYEsasLn/
	 bsA28B28qZQWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D3C658193;
	Sun, 27 Dec 2026 18:53:01 +0000 (UTC)
From: YuChia-Kan via B4 Relay <devnull+raspberrykan.stu.hqu.edu.cn@kernel.org>
Date: Mon, 28 Dec 2026 02:52:57 +0800
Subject: [PATCH] arm64: dts: amlogic: disable eth_phy_mux on Xiaomi Mi Box
 4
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
Message-Id: <20261228-mibox4-disable-eth_phy_mux-v1-1-48e50cd9200a@stu.hqu.edu.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBAG0KuQWTuJFCXEqxhDOuXDjpGftGBqC
 He36vJt3kYRQRHpUmwU8NKo05hRHgpy3o53sHbZZI6mLo1peFCZ0ok7jVaeYCy+nf27HdbEsL2
 gqatKzo5yMAf0mn759fZ3XOUBt3xH2vcPBEnB0X4AAAA=
X-Change-ID: 20261228-mibox4-disable-eth_phy_mux-eafbe8633b5c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1279;
 i=raspberrykan@stu.hqu.edu.cn; h=from:subject:message-id;
 bh=2JtZfOcIsOJ8aWstvyqXCqx6NoslOH5MWJU9yLm+sxQ=;
 b=owEBbQKS/ZANAwAKAZoNcluxItUHAcsmYgBrMV6L/igtZ3dwZpCCD0wO4nbPdeSY2pHXW6sU5
 gzH7FwjdyGJAjMEAAEKAB0WIQTDd02egjFwFlgfDD2aDXJbsSLVBwUCazFeiwAKCRCaDXJbsSLV
 B6CBD/0RyXUW8/d52jC0JGawxhoZN02AUH1pHVRSWYAH4LaIiTIV3YGB08PYpIrddC+3d8yqA2V
 OdduG7pGWdKWFtezGpudcRLXd3J117fpQIQtgbxcVdem2SNV5ca90khpfg2N93Bla3/uw18GoDN
 DApNDdfIdqpzV5/YelVfoyamhLmm+kwMQdUx2xq0yDWXZSpVgldzOZ2UtxRJIuiE1e+BnWmC0NH
 kpNEbm/9abI4kX90w4IuYwCgEB4LR4BWwU3E/xrrf6bDs7kcqPfTrF/pcgcwP6LMMrdaQ6HSOcn
 /6NFZmOKN4apxVNtW63kPUs88ceKebrgBIU7K6LEGYAATFFz5bjaPw7NuskRGqru+BtUH06Fo1Q
 Y4uDqzL4/XmHO2pb7AbkqLzXR9lLOE3KI/MczEUDGqTpiU36qtp2wCoN+Tdn0nVMZD7PDWQzLYT
 XZDg697BSw+7FDr2xsmNqa79kuFeQF/DVPgUi5rFpTelDSEimX3+UBWIBY37HhT/A7d6VlM2wbp
 /W1q2xAtKzcKAJofWBTuOrX/K1WqBeeWP7PQvTaM06jeMXIu1VEC0oy7OTfrsJoSFgkKXGpaE6k
 Yrp+RBMeQDTSLV/U2WBYetI+NEzkUzm+uyEUQDLUQs0sQfcgomkl85pkj3TLYrGw1Jc0NWECROM
 PT/2aFmOAsDIYMg==
X-Developer-Key: i=raspberrykan@stu.hqu.edu.cn; a=openpgp;
 fpr=C3774D9E82317016581F0C3D9A0D725BB122D507
X-Endpoint-Received: by B4 Relay for raspberrykan@stu.hqu.edu.cn/default
 with auth_id=2020
X-Original-From: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
Reply-To: raspberrykan@stu.hqu.edu.cn
Content-Transfer-Encoding: 7bit

From: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>

The Xiaomi Mi Box 4 does not have an onboard Ethernet port, so
the board DTS disables the Ethernet MAC.

However, the eth_phy_mux node inherited from the SoC DTSI
remains enabled, even though its parent MDIO bus is unavailable.

Disable eth_phy_mux as well to avoid leaving an unusable
device enabled in the device tree.

Fixes: 36f28822232a ("arm64: dts: amlogic: add Xiaomi Mi Box 4 support")
Signed-off-by: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
---
 arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts b/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
index 3b293dc31..f9a971cdd 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
@@ -232,6 +232,10 @@ &ethmac {
 	status = "disabled";
 };
 
+&eth_phy_mux {
+	status = "disabled";
+};
+
 &hdmi_tx {
 	status = "okay";
 	pinctrl-0 = <&hdmi_hpd_pins>, <&hdmi_i2c_pins>;

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-mibox4-disable-eth_phy_mux-eafbe8633b5c

Best regards,
--  
YuChia-Kan <raspberrykan@stu.hqu.edu.cn>


