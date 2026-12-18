Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554693;
	b=ST1xgSHAbO0qThY1CIrJeeAK8GkspCXA0rWN9janCaM9tovToLMhA/gt0pwd8tB4h+zs
	 MR8KrS6LE+KXYsbmQh0SMBydo6SgonTR5+De43wIQd9kJFuu8ir5vzqjKYZ3E9lv4T2bB
	 6IxCi61yjqJWvXdoBAukLntd6DudD6lfHhEJcNSEgiE6y+HOdwYDY1GGbfDtU6ZzoH/pp
	 9z/T28RUV9ScGgWiHtwGWgqdSPHNJ7dhjbEh+1Q1+d7PzPR0ZUJetsbgxrsSdPE8hUOi7
	 9kV0KRDE/EOMmlhBT6CbuF8CkLF5QIZXgU6MLLyRn04WMR4D/Vi1u1p+ZouKvoltG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NFcW8yRtj2lWNa9Z/vrSM8KUuABgFXoBpf/8dQZz1Gg=;
	b=rH+1PdWyV+CQ7iPOhrrJ8/mKnaY1q/gFHZDg2EUSfyX6715HjCdYJqMLwJA6qv1urBfC
	 Zc2Wq2NgphwxvvlwhVOn7MzfNPWTELfi3LZbDQlh91fhbHwsJMe+IjWN3wCp0tj+aqfbp
	 6DGl3xXjMZLqOYomBKkJVTNmfN0zzCwnw1iY7lqvnJWesNzp3HgQ+IPfypjAHkAeZEBP7
	 3nlDPTupmHedB7uz9z8HHyVXIzzEzgTyAYLURTaK783QAG6KOxpvvPC4AdG0+176Ic8NL
	 KJaNzUzS7kTLDuGBMMRl4n4FM1HTRyNeRHIZ2dSLPDqpAkp5ibONon34OegFuDRZHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g++2EjiZ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10152606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10152606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g++2EjiZ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3484061eec.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554692; x=1798159492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NFcW8yRtj2lWNa9Z/vrSM8KUuABgFXoBpf/8dQZz1Gg=;
        b=g++2EjiZsNZoQPJ652TogSM2sV2yYT57mJfjpod+ZDiFITwVUw1CXrRpomf0sOMegG
         PvZmcDFzDwGnu6v3q9BYnwEC9kmqt62qQehNLrZzNl+Qc3Sa+klW9YWZRtxnSae3TW1B
         criJWZf9gdsyZzukvjAnmn8cV3vPdub6aRWe1wQO2q/kHA1iFiG4skNazwz9ghbLm/xU
         lgW0Qgo4mbUSO56EMFiW0rjtJt0XXyCEz/+9SXaUDzV0WlkzzlHBJ8m1HvjXyDiP2sMZ
         ndfphJ9nR7uSowk7VbnRpntBYbGiUkqcRs1E5xTfBfnt3WV1jX0Ube12CYIxoCSiJoqa
         i8Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554692; x=1798159492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NFcW8yRtj2lWNa9Z/vrSM8KUuABgFXoBpf/8dQZz1Gg=;
        b=Iu5S3PDaJ5uIsiXVAirVeq/l0zQf39CzUBZMKIYI2J2qQBRhSK/cWRgMJDVGCMuimk
         L/3N7Ytntl8e9wLJTNJybbpWJR+CZEiiFckzUMO57PdVePPBYcwsVIR0qseoaMHaPQMp
         84b+OoM9sJLFRLdr0iSm25NnXRpaz0fWinpAFAmZ++bYicMXI4gp6uGidsjUodJypf8+
         jJKnZlY7X6xB1GXU9s974bRjzIsBZlDJwAGmqyJyvMZEYiwFsEkgk2jTRiSQxaS8bvFD
         pand61R85hFxWsTkrlJBU09QwuyD/DHvIGQ+5OFppF1sf28bb9y2oAUGG2NEJR5kiuDQ
         tx8w==
X-Forwarded-Encrypted: i=1; AL+hErG9180OsUK/MXj7qS12aLgC2b6zHUalV5iHBmvApkFN8DfJ1KtzpUNNFCSgYks6EexlVeUFfCZQBoNn@vger.kernel.org
X-Gm-Message-State: AB4q+uHj8dvNMY69IEBgKEyaJ0vDyG7whdBYCsZK4bu2WPvvDulbz4uY
	jBYkUlbpVmpAvaKS1dIpI/jH++2GYg5DRsbXrZwmKxvLcCUsBXSZuQHZC2W8Gg==
X-Gm-Gg: AZFdTZd+GtjqN7UoxSHmyLCmSyTzogM/RplcBRxwo70M/Ae1FFp/yVOsQgLo14xPS35
	BvmwcLqdEd8TPkiEAQ9vaP+hl9QoaS+in0t+ZH0vnyW0RcjEcI9eFd8j5QVRFQLXF6XnreptRMH
	VZSD4chOsX64LeAM9j9J71+t3XwsP4DgcULZtMwxxyU88aBrX3HBSZNWNF8Xvo8mVBAT8loOy13
	FvuNyX3orXftfhCMJ617uyMOBaMuRTUPyKYqSBmRjAmtofAiFfwmTYpnVhTEShas5SQfVK7+gVf
	7YxxqFENAHBjiECG8uPmE4CuhveE3NUHEfpWbiEb/qcaDWLsLeypZFOh45d2qOLJXK3ZPBH/bQC
	8gDHvx1/c7LqAezSFH8nwocy933SjEV8kiM860IJxM7FB51TS+hCJexmYFwKeMgTrWsI6nG37LI
	nb8ivu0wi5tlUWEnEPn018Ii+oL4RkkGf9BdrupZ2fwivsbUupHjU7PBpog6J+dCIk+o9YOJh8D
	WrG2NZauv/CrrBdbkkbGr6SXxpjM5PQK1HoieBE0hskbGnbX5pNeBbFV8ide+rVcbHO7/BjlU3p
	VVxTDtMIpXdtX/z3WrHjhht/3hxMRP4Ooh0aYq0n5TL4ZjZOx1TspWJOsLOTRL6e9fRFmyCoFr4
	EJAvydYRhbPzAoVAyxrnGFmEw036nNhxvx/WGFx1vhOJ4
X-Received: by 2002:a05:7300:691c:b0:376:6530:248f with SMTP id 5a478bee46e88-38a7261a7admr4461772eec.24.1797554692148;
        Thu, 17 Dec 2026 16:44:52 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:2452:deb8:b338:9ba9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm10577700eec.25.2026.12.17.16.44.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:44:51 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] arm64: dts: imx95-19x19-evk-sof: Move the CM7 node under soc
Date: Thu, 17 Dec 2026 21:44:44 -0300
Message-ID: <20261218004444.222895-1-festevam@gmail.com>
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

The SOF CM7 node and system RAM use the same unit address at the root
of the tree, causing a unique_unit_address_if_enabled warning when
building the SOF DTB with W=1:

Warning (unique_unit_address_if_enabled): /memory@80000000: duplicate
unit-address (also used in node /cm7-cpu@80000000)

Move the CM7 node under the SoC bus. Its identity mapping preserves
the SRAM address used by the SOF driver.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../dts/freescale/imx95-19x19-evk-sof.dts     | 34 ++++++++++---------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts b/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
index 264703f6eef6..7058cab01af4 100644
--- a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
@@ -8,22 +8,6 @@
 #include "imx95-19x19-evk.dts"
 
 / {
-	sof_cpu: cm7-cpu@80000000 {
-		compatible = "fsl,imx95-cm7-sof";
-		reg = <0x0 0x80000000 0x0 0x6100000>;
-		reg-names = "sram";
-		memory-region = <&adma_res>;
-		memory-region-names = "dma";
-		mboxes = <&mu7 2 0>, <&mu7 2 1>, <&mu7 3 0>, <&mu7 3 1>;
-		mbox-names = "txdb0", "txdb1", "rxdb0", "rxdb1";
-
-		sai3_cpu: port {
-			sai3_cpu_ep: endpoint {
-				remote-endpoint = <&wm8962_ep>;
-			};
-		};
-	};
-
 	reserved-memory {
 		adma_res: memory@86100000 {
 			compatible = "shared-dma-pool";
@@ -32,6 +16,24 @@ adma_res: memory@86100000 {
 		};
 	};
 
+	soc {
+		sof_cpu: cm7-cpu@80000000 {
+			compatible = "fsl,imx95-cm7-sof";
+			reg = <0x0 0x80000000 0x0 0x6100000>;
+			reg-names = "sram";
+			memory-region = <&adma_res>;
+			memory-region-names = "dma";
+			mboxes = <&mu7 2 0>, <&mu7 2 1>, <&mu7 3 0>, <&mu7 3 1>;
+			mbox-names = "txdb0", "txdb1", "rxdb0", "rxdb1";
+
+			sai3_cpu: port {
+				sai3_cpu_ep: endpoint {
+					remote-endpoint = <&wm8962_ep>;
+				};
+			};
+		};
+	};
+
 	sof-sound {
 		compatible = "audio-graph-card2";
 		links = <&sai3_cpu>;
-- 
2.43.0

