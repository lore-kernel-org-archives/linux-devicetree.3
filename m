Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602477;
	b=BC+O+Le9Xcl0RPaRPDlGFfHOMumDm7+2OMqwWKvFuwhAvxZ40M3jjY277B1FCxM3Qt20
	 sXU7eVnXfslbvA4XmNvJ4ZoCDgQfa/zA4u+lqcB2LuNhHf2Iu8gAQozRFhugPGQ0AlCsL
	 8D55qSO7B9V/k6B1bkUpK3Xz3/1v/RZPMADm42JI3/0mL03LPmIX51ANpDZmJ0Mc0ylKN
	 W3QJtjaT96xBOpjB2X5xe765yxrTZaTjg68KtEcWArZNm6glCBOeEnVvPsbrxMXAOb9P0
	 rq9+801HjlduHg0PkWw7Yd34yC5QxCGQVRDzVbZNesJRAjKhSR59tJTcrMXs4gu+3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UPE7KbInjUo1cJauyFH9j44D9EVgrUBKZZnH3O5cS5g=;
	b=uwHzklDO8ODufTmeLP1N2SPpvlMcYum7XcbbIE/d9oxzSmBZpiA1zj0O1wES+dMZeW+f
	 vG9RZmMxGuQF3Ybox63vW5GlQcHtkcxHygkNp/rl1Lg4/rj7U2ynvrkD5XHTnJlGAEdOA
	 jRlfKqftvWenplVzpW/gQYrDG0V7hdDaE8+wT+qjtK4xosbL+kq1NRUhpmn9MvrvIZPxT
	 +iq2RPrVJcU0WdtRMbY90GOt6iD1eexN/fBZlNLyxYeTv8Bx6ARjqdC/tm1/dMn39NU6D
	 xlZWuX298M7GGdWfTCZgv6wwdbu6cJqTw7MAnDPhKettBgpLymEyyAguPgSninrmerQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xaMx5seQ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7925D606A337
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7925D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xaMx5seQ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so2674113eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602476; x=1798207276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPE7KbInjUo1cJauyFH9j44D9EVgrUBKZZnH3O5cS5g=;
        b=xaMx5seQzbwBTbL3e+rr+1uctH333JG1l+pjQWRqYy7A/T1AzKpf82+JgrD3ENJJdP
         9xuzpo4feSsEdT5T8JgHiq+bibXVqWjm+rZO3fjk5pNUShQcIgtjusCHZEtCMEWDVLOA
         fGu9xWNy3NS55hpbCwiFqxEPdtdRcwI/QXof9wxwm6Zq6VjDftczaZDPTDpaT/jOgXpy
         OS+CWwIyGEW0G0tcUWlj1p9HPB+3K/kb6SS7Rsrp0vPwMCvmjhJwEdKEcmzVyHB2Ca6G
         vytL6y2RmMfd746vGvkq+lBns3eh1dLdBxJRTuNhEWu5dRsfMwwa+FIFodZwhN7rg2R3
         p2sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602476; x=1798207276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPE7KbInjUo1cJauyFH9j44D9EVgrUBKZZnH3O5cS5g=;
        b=phMC6ZAf6yshcSNfHJRnX/9p/07BMemubCQhhMgbKadCvBRM41eOFC/MUoBfowcYSm
         2e5N04BDiNXqeym4KrLmXdBLUKFzZvtsQjPfGN5CU7AoGfLIqkbYjKCBFAKaBJ8Gk2n3
         Ok7YW+lnpmw+tKWj7k/pZHrXqcD6Q3JMJN9X3H7gJYJgITD44D41jds8T+M9BhV0el8K
         xcfUYNLCC1r+r+qwwILFaF3MjKsylL0cIJh4yLwms4eiEFqJIYJKxAEsGRJHJ3uuTt3U
         wHW6r9VZQ5t9lYtsA8Yi/axZEKdxABfuU/3pIQiN7A+4WxlZMEUEjA/rQIOLYayCffzt
         TZ8g==
X-Forwarded-Encrypted: i=1; AL+hErGgFo0+Agot4gD7MXAjjYapTMfAXJgJvL7jCOAswA9IkMwlqzrQGN4N129H7h+WPUKwR10OjhCx2rrY@vger.kernel.org
X-Gm-Message-State: AB4q+uEJXRX2ipvUXoJP0lncmOuM9uV68yR5LjiQfFx1AcY4y8CVY8xx
	asrKT+OmEI1GNxYiMw8yjJMhw0lGEMlg4V/ihFWzzU58oWQhmRLqUBqy
X-Gm-Gg: AZFdTZcQmS3Kqe/hczNxLh3fLO1gk3zkE3OSePiv3AGxFEHM/DUxRaAhT8hd8JopRE0
	8QFtu42hcmsJzwTs4G1Scf4SrOUZlKT0vRlu9l0soAI/wQ8QSuNZXXSFeJ8Z5+xxr0NipnNc23B
	bSR4UlNP5xsi0mcxEj4gQm+mhi8+NqHJZ37T97pt8cdYMiN10NixZrcASCWaWI9gFd1wu85St1p
	RmIjD1sL8H05jKF4E3qUNUIQdtGdDwRZ3l4kIbEOT/l4axulghvQiWJXse1dgrlOnGRaCwppBzh
	sbasKgJ6cY+WoNnqxEkNj1rhi7hPgflkM0BsRv1/NIhnaB6A5+1cNZL2VenD1DwNIpHUOljOqII
	8O0A86yz/PJg3eg3A0Tu7wE7Ex1oAv2iadzHW2rfQNLSSOWw7w0BcL9IkkOPBDZ/aAUdNsZt1oE
	YxXXjiKo3Mgh6Vo4DtDB5LKh0EPOAegdq/NPY+xCalRfnQurAtURWC/ZbVtfFcdlaJlxMBGPGgG
	5JFrU21WzvHhwncBC9QN/zUYQPEDms8DQxv7Zgk08kkmXzbm2ASJaGiUT7wqA9a4xQsv6fr5MUt
	GaJKtan5TAWS5XZz+zpVoNBc3bQMboQfIxxi6kvgVjkHX2BQ0VrEVOrctd8BDGIsCBte+LuUDld
	8mCz9HYKWI1p8OX+grJdx9B+QxvmIO4JnHLDN+lUncvOK
X-Received: by 2002:a05:7300:a2c5:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38a725f2b25mr6978600eec.19.1797602476373;
        Fri, 18 Dec 2026 06:01:16 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:15 -0800 (PST)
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
Subject: [PATCH 4/4] arm64: dts: imx8mp-tx8p: Target existing Moduline display endpoints
Date: Fri, 18 Dec 2026 11:00:54 -0300
Message-ID: <20261218140054.34765-4-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218140054.34765-1-festevam@gmail.com>
References: <20261218140054.34765-1-festevam@gmail.com>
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

Both Moduline display overlays repeat port@1 without its reg
property. DTC reports unit_address_vs_reg when compiling the
overlays with W=1:

Warning (unit_address_vs_reg): /fragment@4/overlay/ports/port@1: node
has a unit name, but no reg or ranges property

Target the existing LDB and DSI endpoints directly and set the
panel-specific endpoint properties there.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 ...-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso | 10 +++-------
 ...-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso | 12 ++++--------
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso
index 23e4bf64b28b..85d12f952b78 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso
@@ -84,14 +84,10 @@ &lvds_bridge {
 	/* IMX8MP_VIDEO_PLL1 = IMX8MP_CLK_MEDIA_DISP2_PIX * 2 * 7 */
 	assigned-clock-rates = <0>, <1054620000>;
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_lvds_in>;
-			};
-		};
-	};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_lvds_in>;
 };
 
 &usb_dwc3_1 {
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso
index 0b969c8c04db..ec3c2421c3ed 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso
@@ -144,13 +144,9 @@ &mipi_dsi {
 	samsung,burst-clock-frequency = <535000000>;
 	samsung,esc-clock-frequency = <12000000>;
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			mipi_dsi_out: endpoint {
-				data-lanes = <1 2 3 4>;
-				remote-endpoint = < &dsi_lvds_bridge_in>;
-			};
-		};
-	};
+&mipi_dsi_out {
+	data-lanes = <1 2 3 4>;
+	remote-endpoint = <&dsi_lvds_bridge_in>;
 };
-- 
2.43.0

