Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466662;
	b=jmnKqEgA0im9qk3g7TombrDFlKdBSxbnHJH+yRkMj6AYpstQq3JkJ1SpQlkwICkkpxFy
	 6qXVmU29nePBm+3xDUNUgp/kIB9FcvLlVzEBEyjaKtMLr96jz/g7h8zwqn6OGZ9I366Ds
	 3wzCeg0k0hg+YaRmwf/i5O2w3C99fvQk0N/fH6hFN9OAMmAKTc2RhlHMpbMKfheOfQYLE
	 kyhZgV8wtNwC1RtGQvt6xHumlhStCvkOUSTHw1bcs2GTNKW9OR01JR0qQWFYB5iOTKogJ
	 Rroy6SY2q7ORBicSp91cYe1OShkFLw4Rkd3e1y6e2CeXLQ9LUof7rogOxRJ8dTjB8kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=m+QV1pEiexaiCwT09bK6LlfBpuFYaOIGl0/FWIUrA9Qi7FSx6pX+cz4+7OaEX324xl2T
	 +eaxZq4lEn2GsKdPPSbZzQEQ60YkA13PU6leKwIzhsZ+tXhUdl8AH5sbnfM47sB36ZBSW
	 PQbU5rFy9CmPxlSVmok9njMZZLRWknKBd4c5XxZegg+x/X9t1XTdlueP04Mk+CGXtW/9d
	 hYH7FF5CQSnbQP6sOpbSp0aSpvhnVfYbSsSJVHTWs9HEMnhoL+8xsxI65e+oqCcbtIs11
	 AdfR6ZuG4ZhGeDe53UJE6VSA20r/TtHHrpSvlrAwv5gSTmo2uHG3ifYNs4H5PmYnAZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5fQXjma;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C091F606A688
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C091F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5fQXjma
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so66505f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466660; x=1798071460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=L5fQXjma6Yl8nbUa/BeGrAqi2YycE5Zw6Q2Fw/RTDdiWELzQwS/ssug5welLlwKhBl
         EKnrHaYO9o4FHrUZiwN3U7r+uFrCYy9SNWU/LJKbVAci5BQoCFVu+dxqsjGwwKBhb+nt
         CgfL+c1IOim1gv7nx9LJN00FYqLr7ITH2EtcwqADUQzlWFN6YOPN6KHPsj5JA36DXfvH
         IYcoraUyqTsdzgl7Un5kvEP5sDwG85jLSOFg6xt+5EUdYiulIaKBvV1rkaVjY4In/PGh
         v3i+9np57PG1Io2vT233tDE84HiBHqxR8gZUKpx2DPyglQ+CUyn5R1BbqvaPuPRIIeoU
         R2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466660; x=1798071460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=0/x/svHX/nZ0139Y8sjHGxoYOSfgysfg487xXMgXXEwwid3kPDjaxfkI7JHIhXPw8X
         q9CRAOK4LQZErtyTkGfj86FNwZNjghwToI3WTezuevHQW/a0o/a2XpUmbHt0C+BqmeOT
         Ic97J7qjNACYNLvtYrtlr5uom3rQhXzYgsNsYx/Wfb/MPBI4lpLAKRZmYyBb4fW3Rb/A
         +miUD6AB8hW1f2WjXUYwnQ9Bv0wPnxzRtJM8eAB59FtMaUecigbVY1k1xX2BagyDrhcU
         nbEhlH/cJ2bvpt8hZlHgtU8wO+z+fB9cdy7LkH2esdpbjPkZuQ+gF1sbs4yT8bwXY3E/
         ZhdQ==
X-Forwarded-Encrypted: i=1; AL+hErG4+riJVUFh+8VLQWuIW7q49QdslKt7LzsGbrKbrIf9IUAAU7U6HraL4mbtVknSaZ5yR2Z8TNAsjh4h@vger.kernel.org
X-Gm-Message-State: AB4q+uHlanGGfJM/dONws7AZQe0U0LO/W2hb3ArNAi1SlAm8Is699rDb
	rPl4BNw2m+uic2CjX56azikcdyoXyDZjnJapy4WNeq8WwQpTvg67BZSg
X-Gm-Gg: AZFdTZdenxX9ErCWAIlPMlhHlQjjV4V/Mwygx7XukK87JgfwGaDqd+iddZFq4HLIBjJ
	9mVKoe8/IMr6ocr0OCPkYiFaMHFebTWt6bAvS1FWvqAHpF7I6Hzfg8jNdTLqRiYskvQt46Z2C2f
	r9pKgDMnJnPSezp9tf8jiORx+sO81EW/o/w/2UMjxlAtIrl/G9HEp1lh/VbcReaw4WjWlYwXuRc
	SY/DO75bq6T6Xx0hfXmu3iNKHxsAn6Z56bOEQuawj1qn3bLMw0bx5Ex2On9i/8WdocUEneKw6cP
	YaTxN6NxB4GVLSB/LGuzmD0HOPZ29lyrWoAZhOkX6iZReFLQEpCwEhonpwVw902NpNdRp+Ls2k/
	1uaGtfD1bsWBkxldz0f7K8HmJr4apETLS5w8tglePxB14zvYSCGloasSUP4RJE9WIOq6pRGhHuo
	iV6hgUTbapHo9zI1FdKdcWzZoiM/FS1eVcgCnVyYAq6Ha1amC/9UwUemFJufFwulfGk2wCVIV41
	VfboNSmghuHHEG0cEd1t386km7Xz4tDSfmFON9Sp45ZvZ4ZIiVCDuzm8FR1V9XFy56wq8AJkOUb
	RxAKwYC/LzaDuxAUIFgBIziKOrW3OMM3M22MxGMjy4y/lkf7GQCJ6WwaSjcc5pXk+y90OkBD0tm
	S7ugWumEtVkjI1aSgdAjt/yT+
X-Received: by 2002:a05:6000:29cd:b0:4e8:ce77:9a6f with SMTP id ffacd0b85a97d-4ec1d891d4dmr149606f8f.14.1797466660282;
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:39 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Thu, 17 Dec 2026 01:17:25 +0100
Message-Id: <20261217001735.3242899-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

