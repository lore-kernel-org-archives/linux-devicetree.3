Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375652;
	b=wkRBLL/DxIQasE1ILi9B10tS77dbmiEPDhxUP4XT4OWq9zj7rzdbHjQI8/i2Ag1SoPBm
	 JGWFi6R6RapASVaNwIeaTyRi6AS6q8JVXKYvUCg+iRF0JVdF9FYbBeNY9QUA/oEkTZ1r/
	 ZfxlH+YVtHOdMoJ7HSTW4EznsVOmOUWD+TB3sfhHK7e7bol/M4lpK4aDQIfFr9Wcc9vDs
	 8MrDgoDYJ+Z5/0zRf4CTrUVLnvzBWN4H3bIi7THruUoZKUhC6V7IVYm0x2NxIgPoUHeIn
	 LekvuCasIcSBicfNgzraO5dFBRiwfakBhrLdy/hop++ra9Pwcy0PvpuGZgTKSb5kH5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375652;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7CaMIe1+32O9X27r3lfjHcAbHiKSVCfzCa7mHfQvd2U=;
	b=V472yEeW7L/POqLFOXTr0nqDJ+O9RwQgVEKaCOZZiW9BmlTLM9JYvwiskQ2ixerFTQBe
	 YOdDyD5/+yoter8oZjM9gZ7GCA6Ct/MavurZ+YxK2WeNWfX8LEemkHroRXHaJXqq9m1Xw
	 EADwzTAaWA4XSMok/GLrurBVOwtSuouPdbBfXn1qsvTtoy4Fo5svgMPNMS/eEvDOfi7xO
	 Dw+szCIlFlkcvYf102CsLnK8+0Sy4hQUaXuAmxQZ3ErN/lO7fUusGnYww36IADR4jQKCY
	 nkUkVICfHt5P1c9jI0hanyvuE8tcS2q9rjXLF8hkWmyoT9x7eqK2Cb+G50YFGh9ptkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7735606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7735606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so10666835e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375649; x=1797980449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7CaMIe1+32O9X27r3lfjHcAbHiKSVCfzCa7mHfQvd2U=;
        b=Yf2RKsSHSYU5We7gca+6vn7wOsf/Z/HFJF9NEj8XUwKlwKz4o5wioZWd5fpWSQzBvE
         YS8zsMsxoqohfVNzw8n+jBPJDVGa6vJG6KNduhMZae2c/DFvlzpU7NjjwRlEQdxobBE6
         lSkUuovlqA+o3WGXPeZBQ3bz5uU2TAiKAXZGxRWhAjYFqS5llYgbL8xleEpwP095xovS
         AHlIHVGXyC/Y/MJr8g15l0p7LbWfRX0bXQS8WvnhewN8G9baikSDImKcHZB8cDdu+1nc
         f4TexAKmFqCkkoBpvTRftgw++M64ZdjlSJqeKWb6aqwIhiZuyPWvoN5cv/V7AzgWR4nd
         0Y8w==
X-Forwarded-Encrypted: i=1; AL+hErFavRV+bxjaRRyAZ0JGKXW/dd9FlQEtKPOqbnrbsZDglSo3B3wl7ziPKJnreItaeKnlM5HwMOEznGmS@vger.kernel.org
X-Gm-Message-State: AB4q+uHnVgrg1gCE8bIVo0dB34+FIMQWCwvudYbFCPMfHz+tJx3eAb29
	TYxw1WSPglavw1gAIvkPcgQfS8pbZsSm98YW/7xOkKf/ye9k4bqTRtIs
X-Gm-Gg: AZFdTZde3M0e1MtyOwALmmDphVR1jt1rlzWqpUeZr9vw2j/SJzJaCsGqJWk/0iSPsFe
	bs65sduM656i/IjSs8XzB9vUoqv8o+9HrHSckBkcdzqvXSMBg/617/pHDtR+YKw1h1QYibr9nhj
	EqG4KbMs4QMDjN9LXnoOTyd2kQFgDODHbvfe64pB8fxxMbxmDY2uB7THnVLocjSPPuL8+5cSe/l
	b3mrL26XMiWQgz2S7uPHL37oveqVJUfLxSHn5NGNzKi2+MrenCU98aBxrNj69mytl2xlvvgckUT
	8PHyyhLqd0JtWzmbp5Lvov9yKylnFrUS02VpQVgesWZ1RgCgg92ErHWkJMAlU9nbKAysqfIh8PU
	Ri7/loNPovpnScdBTtnrol1HxiPn+qOakJ+x3b1I44vZUA9Fzw+gF0gcS9u4L50yCMW4sMFEV/S
	Qk9z4BpVbRc7RWBvBeegoeOqTWl7ocoe9qCHlR5FsdhDNBi0aJEhuvv5xwsIanaGwETg0YO2uW3
	GlzYb2qXrVG5TSAnmdyfzxxVPyc8XvSJlRxtcU8blnwDr62i8znqxwtIBeAIDM8xBPMmQR2uW2M
	s9uJU0MPbNfmdtuUbkOO+R5FyuPcWIbvkbHfbhJCjh9tMyOPAyBRtgtXhufmiZn5ummGvRZwLHB
	hUmoFg023Kq0f1GVUMAHMsQM0
X-Received: by 2002:a05:600c:698d:b0:4bc:9068:fc57 with SMTP id 5b1f17b1804b1-4bd92d1f41amr11884855e9.14.1797375649005;
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 6/7] arm64: dts: amlogic: t7: add the PCIe A controller
Date: Tue, 15 Dec 2026 23:00:36 +0000
Message-ID: <20261215230037.460215-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

Describe the PCIe 2.0 x1 controller of T7 and its PHY. Both stay
disabled; a board that enables them must also give a DMA pool.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bfae79fd4bf7 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,37 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		pcie_a: pcie@f5000000 {
+			compatible = "amlogic,t7-pcie", "snps,dw-pcie";
+			reg = <0x0 0xf5000000 0x0 0x400000>,
+			      <0x0 0xfe02c000 0x0 0x2000>,
+			      <0x0 0xf5400000 0x0 0x200000>;
+			reg-names = "dbi", "cfg", "config";
+			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>;
+			#interrupt-cells = <1>;
+			interrupt-map-mask = <0 0 0 0>;
+			interrupt-map = <0 0 0 0 &gic GIC_SPI 143 IRQ_TYPE_EDGE_RISING>;
+			bus-range = <0x0 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			ranges = <0x81000000 0x0 0x0 0x0 0xf5600000 0x0 0x100000>,
+				 <0x82000000 0x0 0xf5700000 0x0 0xf5700000 0x0 0x1900000>;
+			clocks = <&clkc_periphs CLKID_SYS_PCIE_PHY>,
+				 <&clkc_periphs CLKID_SYS_PCIE>,
+				 <&pcie CLKID_PCIE_PLL>;
+			clock-names = "general", "pclk", "port";
+			resets = <&reset RESET_PCIE_A>,
+				 <&reset RESET_PCIE_APB>;
+			reset-names = "port", "apb";
+			power-domains = <&pwrc PWRC_T7_PCIE_ID>;
+			num-lanes = <1>;
+			max-link-speed = <2>;
+			phys = <&pcie_a_phy>;
+			phy-names = "pcie";
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +655,14 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			pcie_a_phy: phy@2a000 {
+				compatible = "amlogic,t7-pcie-phy";
+				reg = <0x0 0x2a000 0x0 0x2000>;
+				resets = <&reset RESET_PCIE_PHY>;
+				#phy-cells = <0>;
+				status = "disabled";
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

