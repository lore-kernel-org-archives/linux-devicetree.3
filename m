Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156286;
	b=jY3aQk+mAUMWrXWU/HoY7b9i92HJrB0nlnvm6/QNbZHjo004/vTObXEgz8n3heEVHx0Z
	 QicRJ7VgcGrr4R201jBeCKjrxE5HQ9RVhLaotctCAqCT8p8n2ljg91W0cryUvLHVJWm+C
	 UnR4zQjaoHGMWDUSQwCdmpz/tQ++cEIaR5TkYNP58nUToj9nAiabuz7rlqI2oDQSi/PDV
	 lHT+NuuPdS0FriQT0huL4krDTxtm/fann3CD1maT3m+53ZQPKhis1CrE3jEoMznTujngJ
	 QKVNzJOf1ecDSD7pYbS4TdpCO2k22dYsFvZ8aqaaHSSpww1lbUbcFqd5HJfgKS/2oJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
	b=Ol4DSVGCNHEE9R8vGxjb1wuP7PbTMe7RzoABhklZXmiwP0nfq9wiKf0oVQZWjDd8ncuh
	 mZqfWTbMqcdCz0xbhfadA3CDxl3oqReUU5PMtNS/g4aoxhiLL6UbKi1R6SQ0sDlv8zTzM
	 /1x0fv/XRTLeCc8cCJSF3EvW/iZG6xOo6qTSKzyFQb5bCl56JNkEnPq//YnkV/5eMT184
	 jxO6sqiGZwcpVgwPGHLO1ZvUWj6ZSyIFzvCI3+CJqah2vZx9ajjUwXCFoDLTtKybwYVRz
	 cigMphUB5NWE/0BDkCVoy5qyDUX+Fb65Eg06E+4+e3USCLvnKJD1NpoBfgMpC7MjIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D38F6086928
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D38F6086928
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd813865a0so783305e9.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156285; x=1797761085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
        b=g3xr9+QmUFH5JlJNTXowpCC5Pmfv1kIP/O+LWVd117/XH4stmiwIsI8qFasoWu/Tfd
         FsYrSmJlnD7IVA//ft7E9A4GKroZaITSLpkwc9OM54xlGdSdvDidSms6LEHjdxitep9S
         44Q62WOcbPtPXtHOAnFB0MQ1qobhxZWMzAIt+cx+wUEk61BycurP43veKcSzBkhcju4G
         OgvFPV4U1KGf7PnzBHHOueZborutDqazWrg+RL5Uba29dZ5xIsK0+tDmPkFLR0iVShnc
         Pu0m9GcGU+jz/HzFg/IW62rNwHl+H9Cnk4uik3ETZ0ZNv296Q4ygDkWcsz0zGIXutvvh
         /P/g==
X-Forwarded-Encrypted: i=1; AL+hErHRSI871P4AfB6p1fBKbVLtZ6kbFYqkBu51DrbF9JZpoa9RsUhvJ+fBXcJjHp6aFzJ2TbajcOrKoYmk@vger.kernel.org
X-Gm-Message-State: APuU4Z/fRHABc7O3L23aqoR7EeWdHMPnpKUJqROS0w4m8doukjJAvuVp
	vr3ZAiZVDP/wwRE1FhV7VRRb0b/ar5kJeNQ8bnjKLG3iZG/SWx4XzY/a
X-Gm-Gg: AZFdTZcmHIcMcAsiwy10ubSb+vHYodgXdsiHRw8aXXoOrfoG4IrbE4TDEZZXsTWYXMX
	eGxC3DuZJbgKMzUTkC1oS5b6SidWy89fZ3hLzvkER4uPqxEtbe7FCpudRkqD2tHZEcmKbgK9RyC
	mTW3Qfd9vV9Fddtbhgizm77HQtlbhHQYrhYPkHGeAkKpzcFsZbpFD2iKkWYCA+wjwkN+mu88Ot9
	IQqjq01ivOnTPy75dAdDMUN+EHnfY9yusX0FmQj5a8u5XS0N1nCg12hXISGV//L7MzIFevdI7o3
	BUgz5BowI8G2BFko38gt8MbeqT7idwSZcYwaimQUZD1rKBdY4pTwtxk76xY64ekG+CLfZf1MexI
	WRscKdQhNsa/wxMMqrRPOecqKcm/24qGxKwEXl0ZwbM3f9g0xfzhA7ULFzXHoeMnftV1EWjGcV8
	FYynrtjHIaHP5DYH6bGH4Qff1ZcuEaQIC4xW0BNsE6DtDRN0WdaCAJu5HE9BlUeLdpHvbzRkdUq
	vhVduSQr+6UOKIrT3VRpPzCIeL2gLmh8jM3DAq249cRf2u5FO0AHfjgJeJiWsfA4lx71AHcdoeT
	jJ7+sjJLeByySfSqzqshYy6BA3/Lm88JjkDFcrKdNQXyp4asAm7kqYSxxTiUihZBydSSd3ZrEMx
	Kq4L4WcP94aZN4zYCoM7BLKX0
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc368d1299mr57301385e9.32.1797156284932;
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
Date: Sun, 13 Dec 2026 10:04:17 +0000
Message-ID: <20261213100421.907799-19-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Enable the HDMI output. The display allocates its buffers from CMA,
and the default 32 MB is not enough for a desktop, so reserve 256 MB.
Keep the pool below 4 GB, where the default CMA area also is, so that
devices with 32-bit DMA masks can still use it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7409f3b51d89 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			size = <0x0 0x10000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+			linux,cma-default;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -475,6 +484,10 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&vpu_hdmi {
+	status = "okay";
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

