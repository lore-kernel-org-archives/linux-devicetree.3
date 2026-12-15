Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375652;
	b=3ScszNi9JclWNgeQeopPSaFiyoGWzKxfsdDllTP+mWZVyd+uZVSuMvzQdgCt7wYVptKb
	 xcG8HEbLgndjMaidK1hnm72wxNPnejRBndi8NQpsKs2zsXq30gMnmQVGL7CV4+Hflp3CP
	 TycssJpnaw3M4OJjthk2/x8+nyHpFffQdLhuefE2il5RfVisMKC9x64I88/468rfiuKOb
	 PPnbaAIloCDLTZQj3tlrzLUlf2oFox7ARqnOJMUGwiWPXkUGdswPJhwzTAeRC91W4oOqG
	 T5Ck+8ntxBldFWA0gKrizqGhomDWe8Drc5HdiTNG+BAEszba0uHHR9LhZCM1hrBiqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375652;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=;
	b=u67W6i7ViH1uSQqZ93GmSfdA91z+Ms1mXlpHchRReq0FSduohimOSndPmENyQftmpIkr
	 MVm9zV2AtrP3p7k15vIaLY8FJHxfLswgLW7qwt9J/gCYCOfvkL2tFhZdEvywxeVUoeqjV
	 RKcHmplxCt43crVhdMOInr2JoDnWnC5km7i4Op08b0oTDBGBbykE7Xnn35QRVpv4KWkiK
	 aoMOnTm17NeU7FaBvRzFR1eOK0PzCGyc7ONSdVOZR50toBXxdJfVPydyqVAKpxoSOHETX
	 1SBSEWPocDIoNB8UJeIWodD6vyCmv3DZJ4Tkk8cVwVy5ND5/ppLzPgsIZZiEPJ7nM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B203E606A68B
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B203E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd84544573so9785265e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375650; x=1797980450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=;
        b=RHt/tia51W9nOb3OywBYCCrgnnIjIdc3KqWN2m8IPy5dZiWNu9yIMXHzjwdUs2RdUz
         YtOZmACZYRYpcH+ANqXIWTfYSinfHeKs3HbCOpG0ITpA0s0TQuYG6DBb7RKtsG0E3CrL
         V9B7c6yd7VYsMBm1jp4vWVGOjhGmHIQHa321Mqz1q/qz2wx3/QRFzvlZaiy3FnlFij4f
         +hht4GRUlM84cTSqKLrLPeT2Xf9Q/IeAehn0yfuIFEZ9Kn1Qr9HboYQbJ1rRUdYA3YBQ
         n3oMRRubRg3hxvtsf2S4IjFKJXUHmOA6ZK74RTb/jU/n+2XZ4JqipVrbP+XZbBoIxmnm
         EjOQ==
X-Forwarded-Encrypted: i=1; AL+hErFCLuCR+Av5GMSFBvXukD3MIakk8ZlSK2VRU9hfAqHX1f+Resnk+aOq840UvvE6ITb9NVMUeZSyE7ez@vger.kernel.org
X-Gm-Message-State: AB4q+uEYqznqBx2T5F0oPHuWGnfNAbc6fYBtwhsxp1ilvCEsTdd8ydAW
	hqwkLQ8Qb5WfregYHtYu4H8qtBxvgTZyHulomrojvCkIL21BEngBEFmO
X-Gm-Gg: AZFdTZffxSGg7G75+aHpst/r0tkTcz9FJg/jmRsC4yRMiOhpMJBXOL5rWckcvVDAtrj
	zDm5tBmSQl85DcAkwtlf237oi3QLf+omg9Zk1EUcEfAhfRnztjTay5rS3z6aP9JwD2xT+m3ZSo5
	8OBW9ut3WeXAh84Lnf+9LmrcPsEHiVHGnDXf9kpV7LACTASO9e+bWkQSVZ0wu4fw/N498GKgr74
	Et/DFORP6jmJGUDO9CuGfuF7L1zQ1qmZoGlxT9GtZNDT+PQDNi9kkNq1i+Ax/yactwJGueqyO7d
	zA/62pXorzwvZZ0y6ij6WWEpeypxvTaa5mvCDn3HJhDakfPg1lKhufYCzBNgu95m+o4Nf5xY7l1
	MrTo9OL3Mjdu9RcSCu3Uhco7V8LSAwGYawmPWg2IqjQYmdJh7WG8A5KNcLja9FzwuwOtw/ELU7J
	qO651p1v9yhpG7RfIOHAeRLJI8m92DK2HK/IFPQ0n0hiT5B3CHPDORuvJGduzmQVLctBHj8IjVA
	lP0MV4GQcq/433P3UeLCYQrnVPAGD4upoNSihNjHoSoIGYpcCn6G3G4If+gbzIyknQyPtUWRD35
	w4Tj6y1UU4dzDIbeY2PU9SYwENtPZaCN1IFtdYMR0t8p+78nhLjEpDYeUCWRk77Y8XOF2j2GBYF
	7t7YERKC/myHPBunZo6+xXJX3
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr12003985e9.19.1797375650037;
        Tue, 15 Dec 2026 15:00:50 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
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
Subject: [PATCH 7/7] arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot
Date: Tue, 15 Dec 2026 23:00:37 +0000
Message-ID: <20261215230037.460215-8-tanure@linux.com>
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

The M.2 M-key slot of the VIM4 is wired to PCIe A, with PERST# on
GPIOH_3. Enable it with a 64 MiB DMA pool below 4 GiB, the range that
the firmware call can open.

Tested with a Samsung SM951 NVMe SSD on the Khadas M2X board.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..99f442599737 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,13 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		pcie_dma_pool: pcie-dma-pool {
+			compatible = "restricted-dma-pool";
+			size = <0x0 0x4000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -354,6 +361,16 @@ map {
 	};
 };
 
+&pcie_a {
+	memory-region = <&pcie_dma_pool>;
+	reset-gpios = <&gpio GPIOH_3 GPIO_ACTIVE_LOW>;
+	status = "okay";
+};
+
+&pcie_a_phy {
+	status = "okay";
+};
+
 &pwm_ab {
 	status = "okay";
 	pinctrl-0 = <&pwm_a_pins>;
-- 
2.56.1

