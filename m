Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331425;
	b=1o59R7c8Idc8Dr8WUq7gEbr7eag+cGDDZODL64DqlTHy/v/JpasLAqj8swMnl0fJ93tO
	 3BThffxVDWVPFiHh40qeokvyouv8BycWf+aAj5bjBKCsyQHyLc3Ks77OBCSFdAWo66QOW
	 4/WPLCwq43OJ+dd4o8XN/wIBLcN/Jdb0GMYSwSuN4VVRIHIrw58EIb5+bCYPmlWBhouPA
	 1Szt8IC7ztUYzi+OCn/twDJGYZEtT/5QjMJAVdHBYr25aID5LdgiigevrqUzQko0H2f83
	 Fo03XsJHjVCTwY8M94mXqO/xrvGsG0LezG+2hGXbPH9qjZU31fdwQOG1Gm08mpoV5Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
	b=AdLXuEnZEGhOjG5qtUk8kjuM2x0MfjiNCfV+J8qOwb2QEKjEOqyA6KdfBKV8HWuKaAUx
	 fuG6f3wF07pShZvaZsoniILnJyFRHCJAuKtmEsiRvqMId+VEebZNKnArPbT+BKYcJELyo
	 P7Vl9uxL/v9zKjJB+/srhtA38JiM7JgFpeUUA9N4m3U1iuAypmi65VJ5tD3WY3w+xF3DE
	 dWRdPO2lHhdjwI+Rlz+R7PbycJriqez4FoVX2RFkMwpnGHHk7iEneJ6PjyK9yHj5gjF47
	 8OyJfe2tOdqyderUSVROk0KYQaJZiBWx98olaq50W8B99pTHs4GRTtsCMwNkMKdHX6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skADmZ1B;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB8660A2602
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB8660A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skADmZ1B
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e3b22e971so367932f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331420; x=1797936220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
        b=skADmZ1BJd10SjJtPU667VQ6L6y99hzM5JgCJZcjUg5wIryo69sPnWk5icTELuIX0A
         HHHCBTMjtiZm0sAbzHALPJQSrS3mdR2Sc8+3a/Jv6jIjWca/Z6Ih+ID1j0CBunoBDXH/
         jWsC8Ox01dnLPHf3pXRfGVDjVN2tDT7jX/F35BFCdFA8zz5hFcBSviM9YTAF/X7pdaeo
         TE6SPBIioLOQaMgwGzf389CKxHrBVubrvA3wz7agbo/W1Mx7zI0AveqbnvLCf7CMx/1O
         w4+yDH1/XbmNTSSFlc7dVi8J4UwmyG0XVRxC5UXKylRCbVnllViU8ZrWEu0GByP1QcCQ
         llYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331420; x=1797936220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
        b=g9V55U7YJ/YSkKTx5k18V2eRPSw87xCjvequC3VmI4ruMz75vawCDYcllIyLY8KKSi
         7kizte5OOmYsS75l4a03On/p7a85TDP6ahljNzE7Znez8+T+Bfs0ElpTRPSjiGcgYhI4
         //f2Zx8Mc9/Z3pGw/JZYdop6JucQsRfybRTDYpUNyj2TIwRlakbinxMgPEElslb/CKhZ
         AoJ2EzneRN31Ef6ZqPfGnSwlSImyYAyer6ZPPxUvC/SyjVGB9VoGmbtgGYxF6tUM9tIq
         eP+NYN5aZZP5HiUCDWPchMKF5FZcLV5oGpJRSa41THi5QPJ7KEqWySIgUOIuFnLLCIrf
         Kbgw==
X-Forwarded-Encrypted: i=1; AL+hErHJPByx4xEPhnRZzGO8Drk9K18Utl839sK51ul+s+bFHgma89qtxk/yqsUEACZKGGs4HODkxQA2N2cY@vger.kernel.org
X-Gm-Message-State: AB4q+uGPRN0lP7T+8NVqm+Z3XCoNeQbxHv2NdtHbvSCExG+09SvAj5LF
	brmVYeynbvyzCx9G97Jky7hDh5Ua3dLHC6Cve78b1tg8NDDEi3u+mlKy
X-Gm-Gg: AZFdTZex+agIvjPOMLfq1fNsnEY2TC/a88QYRuBiOpMF7KGNriLjYLdIHVJ+ei/DMwl
	K4YLqWKBIfhZ914/VQrsP/NDr2JWQES6cz79erqJkxk9FEk74mCUb1HKD6IMa/25Q/6NC13faWT
	s55/tip94tl7HVx+kCk5GXmO5duLftEx2yPQIKIZObw+qoHNmDOpwRXBwrKNXq8g5DcKw7cg4U5
	9AVYqfLYFRY9OnybLF0OzxFloxHsWuzTYNwTae45C3ryMqGUPrFY5CjoPbcNH0NtxcAZMSlNaHo
	8xtOUvpOAppEZCdCc4wXKQ0nY98p4bKQtP+DWjVDlYfUUWCNJXDA0ZGcgaJnKRw3l4V8wblteaS
	wcijP/yuLy2N/bA5z+Nn4HofV48tlUx7WJ4Z+EtIoiKT0aI0puxCITrcVwvGYs7Wm2C5vWDqExD
	ozX924in+7EHpK6wtkvSzfmmIopFFNYLrXJJLDMa3mEqY49sCvIe25NzbxXJkXHssIufvb8c/tn
	5XcKijN9Tm3JBcxWjg7gkZq4Km3F964o3v0pKBjlV3uRxkHl0+knSHuGEIFPuXn3KzPsAknSC6Q
	e/z/jwJbipNJhs8E9uUohlCD+wP2Yu26pmjVQhZBFTwzehVWx07HFvtdUeILoeMzRTC9sGK1/BA
	=
X-Received: by 2002:adf:e003:0:10b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e924d46cc8mr2167528f8f.13.1797331420024;
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/15] arm64: dts: rockchip: rk3568-rock-3b: Enable the
Date: Tue, 15 Dec 2026 11:43:25 +0100
Message-Id: <20261215104332.1959585-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

 NPU

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the driver.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fe5350f2f 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,8 +383,9 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
 
@@ -852,3 +853,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
 		remote-endpoint = <&hdmi_in_vp0>;
 	};
 };
+
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
-- 
2.39.5

