Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947088;
	b=rLZSz/xQbOTxAkweC5jh0ncD2IzOJmqmmbWH0IBMfbdJULB1DxSH1OS6eT+mxXulIL3s
	 8bbAyaelvto+/c7zIdmC4AxflYlMMh4VpbkbJxo58x2yo+dIMgeWsk4Kk/+nZkOECH7kU
	 SxCdwb4CEeKWYuynfDPCESPpSkDpKmoEmcgu3Q6QsSXyk7LD5RQmgMsijJ5CSND9cBSBE
	 8s1V9XiRLlMbVxaksNiXgYhVHrd3DtwjUhpJlvjt21d+MUvjNKCJDup96hGZnl6Rg8bEC
	 7Gd914wKwO04T68W8gja7T7jrFBl1xkkBkVlZMtHbWLZJiX6/YLrPrPHgH9Ll2ITFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=BMqiMzCcqiY/6zljLRe7YQuzUpclCFO226IjVzBhj8amlUB1CL6Gr8RGryVCd9834RmI
	 a/4lF948AH5uytRkDVm5nEJCRo9tXc5t7AHRDN637q8D6hd+ec7kdEdfV9vgQ/z336VG7
	 SpmCf/AU4RmFa+csZIKvJ9H+BgnqmikX3pr2HCOrNdsEmOoUBkhQb93u62H51itS/Mhne
	 IjR2vaQx9WEWVJpe1Z8Gh3J7L3cKs+c9MklL34Xb4tFq/HC9aOCzPbApyZ36bDhbwYfXL
	 7GhKrL4vDoD4U2Ku3LsuU+Fl/NaBgdKyT99HYjywBDaD0KZQl9r7V7PtQBR7MioTKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbQAJUra;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A57960A2619
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A57960A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbQAJUra
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso476504f8f.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947086; x=1798551886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=bbQAJUraC5MYAcLyW45Rm4HbYbZycbiD165d/HhqUWMXToYooZ+y5b/XoDnr2LnC+5
         zSrOR4Uve4IW834Z64S2rfZS2zmlZEAOf3OnJRauA090AvxRd4l7cGMsLR8amYrHyXs9
         ajc+16cmFl6/8anT9NkGXSxU+kvAT/g1bkCzh4KEcsqmRHzsP8CsmbkGDH21+m+Dxfeu
         bJFDuyl68L5Ju1b3Jv9CGEOaafDawpE7agkn6+hrIwVCuX51FjGgcWOnhbphyVrxAx+W
         QCx9l5zYpTf+5wsOON8OIq/WMkxfzJ2yk611NSi0XpZ9abBRT/iqS5cR1Rh9eqwVKxiN
         6H7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947086; x=1798551886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=zVuY+BMgUDXT3/qDuppHWZRKyJ1xKn7DHJ3GV38kmxRYVz18NndHx7cKUMGtNQgRtl
         XM3mbD4dB/Qs21QECCNplpjSnXNH030SkyB6+yyV6l6ptohPMG8SbRxAQbwLIhiAGsIt
         3Uc7IWP5gD0+vlwMPYIkX4WXXQ7aHFMZgFW6ipRaK8DPE5woB3A5hc+TOb6vQedrxeYK
         qaL91HkAG7MOZLFNe6M5ukuWOP0IXNQaWFuRMn28exe8gkG6TmEhAaNiw0LFuWhxhVwP
         mKUqSuaJkzl36XCg4hiXSpXw+1vgXn3IX7EY5Ao7/nRxS29hHAXOekvbLmE7DLDXF1rj
         Vo3A==
X-Forwarded-Encrypted: i=1; AL+hErGh83X9UTr7JdFVYc21slNdwFeizl5EtuBtdZds4Ize9FvWLOgLMWm9NQozUPssnO29keAckDutYNEL@vger.kernel.org
X-Gm-Message-State: AB4q+uHqI4SX+Gxc5vPiM3yYTT7VKgh+e/1pCj8oqPDKoH1DlisCwtat
	gO+f/OBiu9ClICaePJXjcSmn+SfG/NihgqTp45MvnDbW9wdU1W27deqt
X-Gm-Gg: AZFdTZfM+sLO7lEBWtV7+XobTWSKxqEYDyYRoc9Qhb3Z4B30KiCx+apYKWui4TIYztx
	DiSonIbi1bHewCfbHLndnz47Y6Yo9E+E56TFm7KjHRtVhdyGO2X4gF0LPIBOfexdC4F/Q6MIcWG
	ksslbyMzR/+fBxMnn8z7n7KrAF9dxajNSxpvkoQ55r8Ln5cHmNCkSK4btc3Hg5FD36rHJR2TTOn
	G3wssiOo9OX8rVi3q7slUJdPJe4oo2fgY+RhvgPqpUmzrw4/UgYb+g+mDiIo/EJjtcKNBIijdF8
	VdAApX73sxQvBWUmHLzZNy9Bw6zpJ1PA/a+gVNzMKFleclCQMH46S6MeVik+jqc3aotOisKBBBb
	pODi26kyzhuTtuNiuW1IzLEf46U+ThiCEkERWXh168yrwdgeHa+3vquIZIvwwYxCmasH6TKaF6N
	cPC6L0tlwUxYKFGKGkMIWLE/5oLSB/a6i6qXdex2UsLDDkiYj3AcLQG81d3Qb6KKiXAgDmMXDAA
	2yuicu+hzSEHi0IhIqJSNMecWQbdy/e1MV9oHeOsftDnvRSkpfBIkSvfRrYDwP31PcH6jPLSuEk
	wNpZd5BZ3K33RB3A33fqwnWeUhnwKMnhW0feEjNUIVhvW0UpNMvT8Mc4MwCjxAEfzwtoDzTHyYi
	sHXE3vmNtJ2no4n9W7FafpMokxXW+b35HKNx4uJlQ+A==
X-Received: by 2002:a05:6000:29da:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4effbcc91b6mr3009608f8f.18.1797947086376;
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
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
Subject: [PATCH v13 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Tue, 22 Dec 2026 14:44:41 +0100
Message-Id: <20261222134443.120120-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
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

