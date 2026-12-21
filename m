Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872269;
	b=FqyrQs2yCl+Ra2wFSfNRAx1VpgYWYEV+IYsXNu0Uv3rf6GKpaxHl6REJ+1b/o/yRwIp2
	 0mittAGnga1HiLgNTmSOs+tqrVnCfLOpWDSyGFes/HcrfAhga8rEErYnhjuhp2Rc3zZVI
	 0GWMfjVigjnmDufmg0ekyjGC4aWMvKXB5s0mNQ0xInLuHc1hK9ce6+kUUveY+p3Me07ix
	 sKm/NNTP14js8UYT6HA+8/kqH8rOkCxjCxD1eKObbrQcMJ5+OaHBt01cEyw/3qiWNbzaG
	 rPLQ4ZdWFyy0hRfb6/s0Yz2PtD4J0djFT7yIuJK7w7e0lWLUX4kH5+IhH5wbnsQ35FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
	b=hAiieiDiFKP/8/p7F/oy9/iTS4vRQZXH/utxMktMiNpxzE49m3DXxWROyRY74B143fW9
	 XRALbWUErNclE4NW9cBdjJfRreKvWsHI3wUjuPq6fKFllN2djqzMbJIgkwO+vfpKdm7JK
	 YV/5Rj/P8PBMScB146YzDcm2QJdRDue1htNUTMRSdpOj16Pqr/vplzsbE8vKrcY0rAufP
	 6Ecd0J9+KZqpyN9PmuxCIiHj3eGJhPCcNz6gioOJ8fN4NaRi8kmHRktJ6W5YutoQyRxus
	 N1QT5PDxMmRlT9TbI4TTOThmH5hcyGG1vmVv6SDbYc/O+tI+9IiiN7PuUKuHa4YBB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VnLV/18v";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD992606A6B4
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD992606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnLV/18v
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71dfc4c7511so256408eaf.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872268; x=1798477068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=VnLV/18v+5DsnATpTsdRjHHCGUnIcv3GedjvxC/VBehI5Dv5R662AU0AvsQ3BTaX8z
         c8Qa6FI9MF9S23aEEASHMYpY4Gxm4liXthxGHaGCjgyBA92pKop3PDgTSN+PHbMl+Bfz
         Cu8aCNNcH308xsXVw3uEQ6UVcUy5BF3uo3z84E8B10pFs1K9j3seoOoWFAm04VPDwefw
         mEpmLdfVejgAhjyNa1D5zOiTbNCdJCwFcm9QudkY4IjdEBLVU8mKZ+WL/1p31QNwDaPM
         cKlm8cN+vkXv1bOU0uCR4/1RLr5RkBP8EEw4eFvko3vCJw7glqXzZCc65k61NgspTHWm
         OyQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872268; x=1798477068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=F+wUxNWw0VzCTBQaBI/t0m6Z0kvuH/9+6PcFjBpPuMwZ7yU5R1agKjF3W/ZBuavsam
         Vl9HrKcyc/PdnXw7bWKT6rSmeqtU8aaEyIzy+x2gYObI7WSpFqFEZqesDg1QbnA52Xdd
         NVNwCbZ6TdYj6H3amVRvpLpazHs8V9qo0ByHKWuH81v8hH/uJcyFuIwIChvt3FHYM4aA
         Tib/TqVv3POVYI3e6vLUBfHDVxWlVGqklTeFpMHvn1qfiPAX6qdXYnrp/CWSafMATHPe
         cbVmS/Vbo8qP4zLNNjGVu4gbS2rxJzJyRwJI/9R6q+cOjD3bM8KqE8MYkNPZpiV6NJ1L
         1bQw==
X-Forwarded-Encrypted: i=1; AL+hErFkJDqzsL3SunM6O2GXiId26MAQqVleaX5DoCrYY46VRk8jClwNN6pbBQ6aWXy7pSEkJYiIjlR2ZPgA@vger.kernel.org
X-Gm-Message-State: AB4q+uFI5YH2Cvp+Sacjx6HbXswqMAfcWH5e/DNagOTVv4JfbwJJOvEV
	Hr7BNuSbzD/gnSBgrPFjNl9z4QXyS16h3NTFzxZ3Kq07Cdw3jfN/ubfF
X-Gm-Gg: AZFdTZeBYa6t1YbkyBWTG43CBYF9nXLmZDQRZ0mfl33PeyblsFPdZNOriYxNRb2oZFi
	3otf4t7Ka9rZPAQMMZywdNyFwSsmuCpeI18IDvyAOHZyCgmyNaEt8hmXHlKKGmwBmCQ2+I4GLWv
	bqHKKLax3JdZVybYyVYpseY5yBs3K3iVDTUTRwA2OhVUJ4aM317GYD1j7Dt4ot1nUGaA8m3G4UR
	oFLxpDxllsltU0OzdhPtkfEkOMRz+dWiX6nTqhXS7gfRzfcmceI5CHow4v5waxjrit4H83EHX5t
	T4ySUW5GX44HErt2eSAZlhtipIw+8Nsm0BIg3IAaTfxV5CV3PaxmCzdDE3oMMDB9qxl/UQYQCws
	ya4Gr/yxI4Erly7QQj20zgTpOUEFupjGv8qjHxtVV2B1pnPvkVjuGcJ/3x6qWRvW2yZ9OPzZue1
	D2op4exJ+7qPT01g5JWnsga0CB8/oV9mVEBJcCXjGwv2LbTxNfUIxPdMkhxL+f4uyNdXY16hUw7
	51a97fNGrwhPiiERzQWbSjq6T5oyeyI0F4GtkbYc7wQjPvAplM0CB7qZkyy+WcD6uZNBRkMxYXF
	iDdso/Fm1a+3uvlRZdJa7o9anetJ+uPVRZuWPXmjUEC4K03c75nRDcuE1csknXv1eIA6c6AwIHf
	m1eatdU+o5MXGv2nUOXk9LYZK3Dl396rkCg==
X-Received: by 2002:a05:6820:3094:b0:71a:d047:6555 with SMTP id 006d021491bc7-73966109952mr370977eaf.23.1797872267804;
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 5/7] arm64: dts: allwinner: a523: Add message box and remoteproc nodes
Date: Mon, 21 Dec 2026 10:56:59 -0600
Message-ID: <20261221165702.2096171-6-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221165702.2096171-1-tcmichals@gmail.com>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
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

Add the message box node, with its four register banks, bank clocks
and resets, bank interrupts, and the XuanTie E906 remoteproc node,
with the MCU CCU clocks and resets, the RISC-V and SRAM power domains
and message box channel 9.

The remoteproc node is disabled; a board enables it together with its
firmware name and reserved memory regions.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- None

Changes in v3:
- Message box: all four banks with their clocks and resets; the DSP and
  CPUS bank addresses were swapped in v2; remote bank interrupts
  corrected to SPI 181/174/205
- Message box: interrupt-names
- Remoteproc: debug reset, RISC-V and SRAM power domains, one message
  box channel; the message box clock and reset moved to the message box
  node; reg-names sram-a3-0 and sram-a3-1
---
 .../arm64/boot/dts/allwinner/sun55i-a523.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 78e16af38dff..d15349d739b9 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -603,6 +603,31 @@ dma: dma-controller@3002000 {
 			#dma-cells = <1>;
 		};
 
+		msgbox: mailbox@3003000 {
+			compatible = "allwinner,sun55i-a523-msgbox";
+			reg = <0x03003000 0x1000>,
+			      <0x07120000 0x1000>,
+			      <0x07094000 0x1000>,
+			      <0x07136000 0x1000>;
+			reg-names = "arm", "dsp", "cpus", "rv";
+			clocks = <&ccu CLK_BUS_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu CLK_BUS_R_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+			clock-names = "arm", "dsp", "cpus", "rv";
+			resets = <&ccu RST_BUS_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu RST_BUS_R_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+			reset-names = "arm", "dsp", "cpus", "rv";
+			interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "arm", "dsp", "cpus", "rv";
+			#mbox-cells = <1>;
+		};
+
 		sid: efuse@3006000 {
 			compatible = "allwinner,sun55i-a523-sid",
 				     "allwinner,sun50i-a64-sid";
@@ -1142,5 +1167,27 @@ npu: npu@7122000 {
 			resets = <&mcu_ccu RST_BUS_MCU_NPU>;
 			power-domains = <&ppu PD_NPU>;
 		};
+
+		rproc: remoteproc@7130000 {
+			compatible = "allwinner,sun55i-a523-rproc";
+			reg = <0x07130000 0x1000>,
+			      <0x07280000 0x40000>,
+			      <0x072c0000 0x40000>,
+			      <0x07010364 0x4>;
+			reg-names = "cfg", "sram-a3-0", "sram-a3-1", "remap";
+			clocks = <&mcu_ccu CLK_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu CLK_MCU_RISCV>,
+				 <&mcu_ccu CLK_BUS_MCU_PUBSRAM>;
+			clock-names = "bus", "core", "sram";
+			resets = <&mcu_ccu RST_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_CORE>,
+				 <&mcu_ccu RST_BUS_MCU_PUBSRAM>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_DEBUG>;
+			reset-names = "cfg", "core", "sram", "debug";
+			power-domains = <&ppu PD_RISCV>, <&ppu PD_SRAM>;
+			power-domain-names = "riscv", "sram";
+			mboxes = <&msgbox 9>;
+			status = "disabled";
+		};
 	};
 };
-- 
2.53.0

