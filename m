Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602475;
	b=DOQ1Fz0L1Rd+96TLxqiw3BMxmvCXCau7i9qLxBP+ywfYigJ2h4OCgBhMQqbQgsODt8dR
	 2zBWioawZ6+s3qhNuDBnXbDAbKPW3VUxdkVv0jSHZtRaeN54RbCXnfmzoyQpuAXBpvTLr
	 xNsWI0gC9D8Yox8shWCoaOSZBXmwhP7iA1bKQbeiqjMdtIjgh5qme/CL0kt5xoG993OK7
	 4otxlAJtr54FXf5KvTldARg2Am2voAaHeB1dfv/runlvzH/8wuOjhoT7K+CCUqy1G0Di6
	 5JO5ECYsaV4XWLJyL20/55zJvDLpXruokg58NIQ+/h2/JzRcV8CezatbGv+knbejQ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B+Y05hJwgHZ3OpC5vMxNPW0YwpA4I1RHa4+bbwVjA8Y=;
	b=NsXIskTPJFt9Rq7XZPoeL2HfwViqIXlb3JgVgHOybztqap/eOOkIdwULrtBTD4j3g9mM
	 Sspl4n6cl1vLOqQPx1NhkuynaNEvMUB1AHvZyYYMUhVUThimC9kwjrxbr2dllVpds/Qex
	 lXKYg7TlxeqleuMNm4dnLvRp7+2EMe3flQrmEYhFtrHvQ3fX1cwufGx/knWuf/dK4iggb
	 /VUYJVuHx3Bio7xWgyKoX7mZle50RH4jaJ1rSnpRMzCwm7QXd2AgDuDIvzwUuaJlJ99YD
	 ggl7JUTgmXk5ZJq+KoFDlxM49IXXv5SxQ8hRtnVTkW5eLtmS8WpEJgglutnTM3B2dGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUMQAVgd;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF15606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF15606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUMQAVgd
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2771426eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602473; x=1798207273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+Y05hJwgHZ3OpC5vMxNPW0YwpA4I1RHa4+bbwVjA8Y=;
        b=hUMQAVgdjx8TCnjf0hzkW+/oNZXFhN6JWzp9vb4ZvzfZDEcNGEUhrnHTIbUXXGX/h3
         ge0MiPGs3xEztUVUQINwoiekAPHhiyMiQ1KkwGK+tCLildNPHBjpcwDYDITHagbYJAMi
         RsRR32dCOSsYLh3ld8retM3eJm8/eIthZNlWBHgjfHvlwmpAtWSyPtq4RQ/WVMHZjUCO
         tAg6hXcseBSjOq/j5g8rSI+NFpqIGkgDkyQnXTKZ7j4vPptvh4/WkgnEAS0pL2K0dDjx
         BxsX5fLR7HAhY41vUQQHVVwWYvIZTXtvvtIWcwsLYdx0bAqm4EtOK4yZaRQiLDIIvAI0
         LI0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602473; x=1798207273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B+Y05hJwgHZ3OpC5vMxNPW0YwpA4I1RHa4+bbwVjA8Y=;
        b=NSiRFk2xuzdbqIg1y34Xd5n0fB0LsAIikSeupqs8lzgqf1qItQRVR4Rd3QqKrwyjAQ
         sBiBwrztU2qLjQa/YoHGYcc8hlHzoTXCjMoPR6va0BUHTXtVPAaM55NcMxentSlfMkGW
         FckAyWn1wtGHnxu5kg+EOXg8hzyWtawXEEGgXA3DNSyTohKFNAAvE3BcT0Bh1D336K+U
         4NzINC/oMDS3NN56IH2iz4AL68DSkMedYER6XZTRHFPFGTA3w/N8bTg3TFs+19pDrhNk
         ADgZJwQmeABSHxnNp0zHvrxoRe0JDfgNFXMdbyhkJj7YIna+KIUcvy7JjNe4alnus65H
         n1FQ==
X-Forwarded-Encrypted: i=1; AL+hErHKNtiad/LMx6QU65jRTaF2P9JdF3eAoaJwDkcTvlO5TbbelYetcZkPRF013wbeIw/HO1Ge+eHDvPpg@vger.kernel.org
X-Gm-Message-State: AB4q+uEniSoe2/N8spqke+knx8Leux+SJJ2mEJ6LtpF/xxVPBxYg8evL
	Qaa1/Jxbaa8bHytAkrBZaNifa/hlmechOCmENkNYto9lY9HQFJlXW9M9
X-Gm-Gg: AZFdTZf6yjMKahfaLHlytMCoh+n8IdkveMlSjfdBhqanXdp0bgxQwQ5BbNV0DZU0K6h
	CReTmT8cUgyRJsDuj5xSQ1gs52SKdT6CroxbqyRuP2xO9avcOjw7Z/vVSjCca7VKMfPzPs4zb2j
	6Sl46IHf0EGj/4A679VHNmEDVZ9Xmu5xy3grpQ1q2BRNQh4Z+RZgEstutXcyOFHBORvbw7J/y6K
	FLNRiOifxyJPQHpyZeJ1yHuJK5PwD7CF65pAd+rfMTvbROODzKCINJuZL3zJfrupgyjM6UgxEsh
	f8Osc2EUk0L7sHDuDgoHNpO61JHAAQWzvKxdWRmybKIFj0LLbldti5frTEz3VvnBMXpUsEr4lav
	ziVxRzdxaGY7zv3IqPrDbF8anYzimKGkoAMpOG8zIz1jnBhvgsSG21Vw0o26/qqrysAnWURmJsp
	ynOnIKbJzZ6GQd3YvhAvgezOw1Q4PwA8HtOLKSoBzpOgk4f6TKPOg05zUk5cSvb4hK7YPA/wSUV
	X7X65mN7DC4/XG4fPUHWr5c3b+/tsdxeRexY4Xzj1yvAvHfZHy2EHP9nwlQHXCG1J5wRVHZH2s3
	jgyLMYRHwrkAGGULbUVAnop6+islp4IeDOwiZbmTSczXB1ecvgdVCb22dK9YOZAvm8eEiFfGteJ
	3E0Vf/C0zDQ1WRLIhQKpTan/uuE8M1LQD1l3rLkTWd10gPE9bOqlFp2MmWs06QED3V/c=
X-Received: by 2002:a05:693c:2d97:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a7221518emr7104452eec.1.1797602473215;
        Fri, 18 Dec 2026 06:01:13 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:12 -0800 (PST)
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
Subject: [PATCH 3/4] arm64: dts: imx8q-mek: Complete CSI port definitions in OV5640 overlays
Date: Fri, 18 Dec 2026 11:00:53 -0300
Message-ID: <20261218140054.34765-3-festevam@gmail.com>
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

The OV5640 overlays extend CSI port@0 and rely on the base tree for
its reg property and the parent cell counts. DTC checks the overlays
before applying them and reports unit_address_vs_reg with W=1:

Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@0: node
has a unit name, but no reg or ranges property

Supply the same port number and cell counts in the overlays so DTC
can validate them independently.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso | 5 +++++
 arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso | 5 +++++
 arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso
index ceb63c28b21a..98df31d519d0 100644
--- a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso
@@ -52,7 +52,12 @@ &mipi_csi_0 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@0 {
+			reg = <0>;
+
 			mipi_csi0_in: endpoint {
 				data-lanes = <1 2>;
 				remote-endpoint = <&ov5640_mipi_0_ep>;
diff --git a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso
index 9e6d33c0315e..6daca30c5ac4 100644
--- a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso
@@ -52,7 +52,12 @@ &mipi_csi_1 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@0 {
+			reg = <0>;
+
 			mipi_csi1_in: endpoint {
 				data-lanes = <1 2>;
 				remote-endpoint = <&ov5640_mipi_1_ep>;
diff --git a/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso b/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso
index dd65ed8bb37c..f7ec65a32b66 100644
--- a/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso
@@ -51,7 +51,12 @@ &mipi_csi_0 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@0 {
+			reg = <0>;
+
 			mipi_csi0_in: endpoint {
 				data-lanes = <1 2>;
 				remote-endpoint = <&ov5640_mipi_ep>;
-- 
2.43.0

