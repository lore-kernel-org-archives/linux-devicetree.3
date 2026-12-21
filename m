Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854240;
	b=3W2wVkM2h1i34oOaGg5HwPTwC5TsZ93OThP+Zmv6I0AsLvb0FL8T8wbjBUBWglgih7uS
	 +A8/c724vi9dJu3LZFNqJi08CorE1oILf2IfRNdWwp4RARYipZyYADGgWsvkBHHYqkqkC
	 tt+veqgzyVfmp7XqUDp3CkfRS64SCOUcIGYGosxeg11ahzuAk5mXG6bXaTWcT561J4Gb8
	 ZlYSoB4TD9oXnWVSImFlGag+coZd1TUhIwi12yECyDC4a2/z7MSUMDIkY1x4lnWztnL84
	 KsHkobw3GPZYV9Vuoao2Y4YNEWWlOX3C+uo1J5j9P4q2fPOptCmgrhBZN9AKFjh07fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=mXv8KF/gZuundJm1RSefabTwv704GnZE3mfAM1/Kr5GCCg7JtTKqTKxlrRNNQv0vFXmm
	 76TPyWL9S6tkFZf0pZZOcW7siOPXU6CbwjWvMrpRAqQ4OGM6nT99V0LhSl7+IwyK83WFc
	 /D+6Z5PClYakd92AmX63+ROCy+dsC1uXE7trrwhFh1SpX6iy3wsN8HKOL6BMhOv76iyk7
	 XwLrsJmf0CRcHJA8NzKaxURcqs5KooH3kijg0fK7t+r/hQ4x1lJEOjVigRWQKd4AyRtcW
	 idUK6lNYDZSRtRZFKIPD/rlsx/M8wBCLp4KhNG/j6Sao2coPbg1X84ZQWNIh/odb4eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1EKlZOc;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19772606A6A3
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19772606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1EKlZOc
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so29198245e9.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854238; x=1798459038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=s1EKlZOc4uTwYBXXYQV29iR+kJ4eEiu/Q2UTMWLilC+oH7XSzFjVujuvAgJDUFkz9d
         D7naLqpiFNNQxQdiZgDeZeaaXTjW3Ewqy2/Hbf1i1TkGaH1Dg86ETqPvUlpVQkOeNSh0
         S7mzTW4gBwSZrWC7u0IzEb/3vfraWapgl5N/nEX4QRxxEUp/dllirwSzKdJIsufBCNEX
         LYaWvCqslA2dULDTfAbBTS5u+yEcDJDyA3M0ILrtvok/tzLUa4Vn+qVLEnOkGKPixjUP
         JJpj0j8o1lNAc15QDtFkrmRKlh+Ux14Dv/gDcNCoZe+7mhwfQGjq2u+/PpZNEa8hGA+b
         Mlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854238; x=1798459038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=hqJVQPrGrnuPc8fjoGvk6QJqCH4aJhPt25cziCyj9KnurCC+j+6iF7x1iCt/4S5JU/
         1c80P81u9rQA7wUEmllhoSIWHp9mIkG8G8dLicka8uMB5EwbiZIobgy8ER3VE5eFbJ8/
         OQbnB6VjC3kKpkpTtkiCRyWX3c8n2XeJwRfoy1iy2yQNu4fL6Jafym3AdCj0NYNNe0bR
         aJjG/uL6gGeip5DMxyAWoZVT+6XquSYpZW7gpAuq/x9t5MAq0uh7cHAS9MRhr5zVlgUC
         18/BYvqshlv1wamkBh671HKuWBj0HSONdTmXSOXTQKHwm1tWrrZkasjTioUjhnTNoAot
         SNcg==
X-Forwarded-Encrypted: i=1; AL+hErFPTc+F+BwT+j+8vV3kcGzNw4Ks/h17cQy1MQNyZG2g1JgOJR9TaFjej2oFFKk23AgHHdzYmQSWI9bo@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ybQfRzTWZr9Bv2VylEtx67swAjNDIo8Xl2vjuiBolcHJd0be
	09EvzeJDyGIzvqfO/pFSDuJnKcKW6zhmnfCdfGmFrbf4ofKHOfVJFpW5
X-Gm-Gg: AZFdTZdbfPVh/FXMGTDqn3DLvsryuKyntINDUArf/hks9UGW/pvANnaQFZbz4TIcf/Y
	AGmOB3EEoZTUkB2FqbUdqOEVtnqfd2qtirgXR/smhuNlIH2psBl/S70FS80ebraFM19lAJg3PqD
	gLEu0QRUjYxMdwuqXywFKFk2F1nKYmKIE9ZnU1xaFAS9pDizs5+QUTEX4j96ZiYVzbIBHEKBHqd
	KiRWSXTXI9Ra8pviLtPFvFS0dbg9zt2lhQHiTpThHpNFs0ALmJbjXHaXq3eWHNCVcXgEbTHqzMy
	P7G15HJCyW/YdIkmdGN5tSATxnn5Shv3SgEtjxJW0yokcfoTcUUg8eATc5SQ4d4mqf43Jps2dhH
	S+QrADZVm405PwnR5FqwxlyTF62yJOod4hQBKTr6t9KtjJJnfYcosioBI8PCravjDRXWlTtQOge
	YE10cP/WpLyTJJY1bKODf9CcoiXN1Ey5ANXzNV/nEKcTrzRxH4SfaAqjzIzLcnzlupr7RwIFLbf
	FrzzGVX1XaL/1cmagkCytQCwXEjNIK/GkcaqMl/QTguevPmvMA9FTCwkGYFblGWw/vBLbRCfbg8
	1QT0l2vGkUa7uBbxD3Ix60foY3C8Fk3LU+2ErzB2mzkCkh6FHaTuHJsZ20VI7ScO4xCJKLPBF5d
	8OPa3S9O4xzEkpMT7kfg+gnYYBlkC9+6xvzTaPrWLzg==
X-Received: by 2002:a05:600c:8b66:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdb2533710mr111113035e9.7.1797854238419;
        Mon, 21 Dec 2026 03:57:18 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:18 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 12:57:12 +0100
Message-Id: <20261221115714.99826-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu's minimum is raised from 500 mV to 825 mV, the NPU's operating
floor: the bootloader can leave the rail at the 500 mV default, and
PD_NPU must be able to power the domain up from that state.  No
regulator-boot-on is needed: the RK809 supports state readback, and the
domain powers the rail via domain-supply when it powers up.
regulator-enable-ramp-delay is an enable time in microseconds, unlike
regulator-ramp-delay which is a slew rate in uV/us, so set it to 500 us
(the RK809 enable ramp time) instead of copying the 6001 uV/us slew
rate, which would add ~6 ms of synchronous latency on every PD_NPU
power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..bb3ca4cb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -384,9 +384,10 @@ regulator-state-mem {
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +621,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +726,15 @@ &pwm8 {
 	status = "okay";
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcca_1v8>;
 	status = "okay";
-- 
2.39.5

