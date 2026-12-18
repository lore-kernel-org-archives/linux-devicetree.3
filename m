Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602467;
	b=dndr0cPDvZrZw4TEYifQyKNpn1MnmUIomfN5GJLAzZ5YWulxCZIBA6gtsb/sbW0J/OET
	 QCPmBJAlryCAadDiTV5QD2rbU/Zs2x1iZ7Lig7DfqF5MNBIR8GhzdFq3Xs+vdrFacB8Tt
	 AEzQoJa/eXbQDdKsKHrq1t+Rsjf/WlHHn2PjMapS+kGYP3mtgorsnR0mHxsQwY9pqRVpb
	 W9LmOZzQ7wPWN/FNwI0fbdYvEXyCfPP2oawKgAPwbGtcC4JS1Z1qdvxOQd1b4n8DPGRLp
	 x7W/1+t24NJ2qTQicAXMFr6Fa2TrZthC109afNGVnyHlwpRQ6Gqjx2+9RvTg630OzoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VNKlIEzumKJunJJ0reHHIVHg4xkQuG57MUi+hmb59bs=;
	b=QoLF/DaFR7k4Fw1HYmpezahGppj3GWzbo2Q/ppiW1k0ynZzrPGaU8n2QTpAP6zfgAoT6
	 bnJd+MY2VqugHBRN28/2ClRkq36nOatjFu/2WoutQBFepQ5D4S5b3UfnKuBzWwxfKYhKB
	 lm+mcTy/wcpgQQFxIxlgNjvfsFm8F7S+MmC5Faep3ms9hOg34MxDOS7rK8aMJIIxQx9QF
	 Bo6+XlA5SUH3xnwLGxRJL6D5US4paRfOBc1mstAWLC6pIcnD2tDP2glvGGSRyVjhwCI5n
	 P8avXkuxC3UTB6/whxwnNTWicz8KXK+JjNZxCDp9baUCX0iivUT8c61ZAiKcMsQJH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEpgGBdg;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CF9606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CF9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEpgGBdg
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a43c0b706so2970421eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602466; x=1798207266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNKlIEzumKJunJJ0reHHIVHg4xkQuG57MUi+hmb59bs=;
        b=FEpgGBdgNSrpj/heDvplMvuweiwihZvYGc4RAo9Eq00KPThdLx3cGj3rdRJSkIxh8Q
         2XzK7RjLLPmcQsn0t+PlBtl9gKoOOJ4i/GGTOOjH4qC+WBZK6nnMzx7hg7x8vvmwN2it
         9ncA7EJQFKse8fIZg5wLoEpnA+a1fO6lRauVQFbOkOYls92tPsqT/spQncSHkeBP+hXZ
         9dwKr5GdKyumDQFaLIn1YUDhJuBeFLdLLUnrVmkUnev2CN5wovdVMl7flrssOkqkcl3G
         6QHDcTbgT7QrbRGJdG/VQqQtyGUc1HzDzCTx9Rjd+1IG9SojQ6yaIywElAtmASA55pCk
         TWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602466; x=1798207266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNKlIEzumKJunJJ0reHHIVHg4xkQuG57MUi+hmb59bs=;
        b=XlRVRWcWSo6ey+jF1IndH67j0Y8kuYWRh2XJXiURGZxleAiIGxltFe32D7tMIKpuIo
         /E1uImP5UARwoy7coVBQuHg81silXbxKc3lFu9fK38RFm6sfYDVLwa5WJNioWbbnhMiI
         wZ1neOI31lEWmBSvv+CJ+zDkfqIS7+Ns0gCL9QTsG+Ji2hnr5VCHj9+DusxmqA7mQaQy
         Tu0bsCqRuCX73PSMcLwMNvAtl7fJYoR04moda/0OTY79IKWg6B22RFU7GwZKxCjXFShx
         +iOQ6eWLLCrR1/s7n6L17JNNCXNgqGxWv66uBJbw+cmA01i21oGHFtqQo51P8vbs96V8
         KXsw==
X-Forwarded-Encrypted: i=1; AL+hErE2aa2OFHf2BLxe0a1Q6FwK0BHw8aFpIuXI8jBS8I2leewGRpjH+gZqGoZp5swVda47EyYYMeTf4ZY8@vger.kernel.org
X-Gm-Message-State: AB4q+uENvzhTMKK6YEHAzJyJdX1NhyDI2U6lY+mmaEBixCzl+9w7+OeY
	jAsWXfs4YHje1qaCbp1kpjUDp/JIRx7kD0dlXRayycP7VDI2OqWIlSrn
X-Gm-Gg: AZFdTZfaOwl0yUWWKCFzB7ps3URJ1IVIVvPLmBQl57KNhUtOI27I7jXeLwqCoLIMqjj
	8+epWyPTHXOq5A6OjWl5IdL/aCzTUbLHCQB0XY9aQdvVNRGIsBBvqoP1X+7FGZWmp/yQN/ZRjDn
	RwRUTkzF9KMB20GnVEpYK96a1GCm00B36X9qF+5sbwRTfkoiqHOj8Kcbaief5DrDPE+LZTRf9Mk
	7rdPW/9uLaS3zg72pAAr19oa7nxeMYXUOnTykLfiGR45Ki1GGnhqKKwCkD5YfIcmi6LHHOUbroa
	PFt1pAaObnJzYrqw+XhaIGMrqCG3uK3OBVXHYxYLnZA43JWogXEkEZje6MeyGIDLqkrfusjDjag
	y8SzF0oCvzYQlwdcJodjlR/lRQW75y/9qjbYW3B/uLD2kt25Cwt6mxwAEVEbmPcAuDGuCTVozek
	AMbXD90RtE/s/7ZUhs2XTuOlwZw4bpreuFqAs+X4s50huRkRNGxoD1YGMcxi8u9I0KvGybOTYpK
	BcsGun8q97YLvxQeMPT8/w0EAq4p/V0HTjQ9AyVzrUGRbuyHn03U58giDwS+R0Fl20HCFi8opdO
	hVCyYTPB0uiFxwyeSClduBicSbRPgcWpPQWAxlLgB467MPf2TSHtFKOoJAyAdigo8Rxy4yJSm03
	1Vo4xA8Y9bS8QctdTPLwvNvl7gfl8Rw9UVJoKxrZA/eOS
X-Received: by 2002:a05:7301:3c0e:b0:387:428e:611e with SMTP id 5a478bee46e88-38a725fc313mr6355151eec.23.1797602466307;
        Fri, 18 Dec 2026 06:01:06 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:05 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	alexander.stein@ew.tq-group.com,
	maudspierings@gocontroll.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/4] arm64: dts: imx8mp: Reference existing LDB endpoints in overlays
Date: Fri, 18 Dec 2026 11:00:51 -0300
Message-ID: <20261218140054.34765-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The EVK and TQMa8MPxL LVDS overlays repeat numbered LDB port nodes
without reg properties. DTC checks overlays before applying them to
the base tree and reports unit_address_vs_reg with W=1:

Warning (unit_address_vs_reg): /fragment@4/overlay/ports/port@1: node
has a unit name, but no reg or ranges property
Warning (unit_address_vs_reg): /fragment@4/overlay/ports/port@2: node
has a unit name, but no reg or ranges property

Target the existing LDB endpoints directly and set their remote
endpoints. The base tree supplies the port numbering.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 ...x8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso | 18 +++++-------------
 .../imx8mp-evk-lvds0-imx-lvds-hdmi.dtso        | 10 ++--------
 ...x8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso | 18 +++++-------------
 .../imx8mp-evk-lvds1-imx-lvds-hdmi.dtso        | 10 ++--------
 .../freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso   | 18 ++++++------------
 ...x8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso | 18 ++++++------------
 ...mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso | 10 +++-------
 7 files changed, 29 insertions(+), 73 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso
index 4008d2fd36d6..aeed0b4fdafd 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso
@@ -27,18 +27,10 @@ it6263_lvds_link2: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&it6263_lvds_link1>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&it6263_lvds_link2>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&it6263_lvds_link2>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso
index 9e11f261ad13..58448837df6c 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso
@@ -17,12 +17,6 @@ it6263_lvds_link1: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
-	};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&it6263_lvds_link1>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso
index af2e73e36a1b..f9366721b084 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso
@@ -27,18 +27,10 @@ it6263_lvds_link2: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&it6263_lvds_link2>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&it6263_lvds_link2>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&it6263_lvds_link1>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso
index 527a893a71b2..a1a0feec7db0 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso
@@ -17,12 +17,6 @@ it6263_lvds_link1: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&it6263_lvds_link1>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso
index 1b71890d43d5..dc08bb286efe 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso
@@ -60,18 +60,12 @@ &lcdif2 {
 
 &lvds_bridge {
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_in_odd>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_in_odd>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&panel_in_even>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&panel_in_even>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso
index 129b02a69ccf..8d8998149c79 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso
@@ -52,20 +52,14 @@ &lvds_bridge {
 	assigned-clock-parents = <&clk IMX8MP_VIDEO_PLL1_OUT>;
 	assigned-clock-rates = <0>, <988400000>;
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_in_lvds0>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_in_lvds0>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&panel_in_lvds1>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&panel_in_lvds1>;
 };
 
 &pwm2 {
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso
index f6aaad91d7f8..5dfeacd5dae1 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso
@@ -42,14 +42,10 @@ &lcdif2 {
 
 &lvds_bridge {
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_in_lvds0>;
-			};
-		};
-	};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_in_lvds0>;
 };
 
 &pwm2 {
-- 
2.43.0

