Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728355;
	b=RkjqMCAT0/Ftn0ZTZQbXpDrez5hJK/+m/gnQXyaVMRuDc8pWfTG48rJcEN44m/eBYHFZ
	 qul0yGjyQDmCzjz8afvGcs2b3bDEBp80RuKCjPxqSD2eTmm5hjSaRd6M6xBClb05I6xYB
	 EHODdx2XvUAKrl6BG3Gt2rrifTkVdUyUdIEFS6KFV3OBX1tzbLO+OyxjldQ8EJi9xm1OT
	 zmEgcsvWmC/oQ3Ey4tUdArP/4O11yT7cglo1CKtq0zqsqGv8302qSnhaNxQJUQURqBka/
	 UyjFMwyx8kzryCUM5xF2nk+oYqLnuJjOLwIHghXTkAHmFxNNoDhpGF/A+5wzIvBe6ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CkjZPWw+mlvJ5WT58bR2x4qJjNMUv5iOdpEPvHHjDIM=;
	b=uYfk2MicYjRzzphhbD5PO3l1dQr9lKa4hWfysnQpz7QP/gsgMx57p6TVRIkyNnM78ixq
	 9kv1CNsfKABxrbJL39cm7ZGvF6aLVQhb2th0XX1FHgMo//1BJZtHS1CFB+vFewXsCzU3L
	 IHQzeL3h6tLySikIqPvI+f3xzX+9JSS3dX318GmmDfUpyZtkmB70fOvJ/K9/e53yDze35
	 T69gy6j4Wq+5gyo2VOmA+0afahq328u4TjaWLE+VJUTUDUIZ6nho4ZcFWhwzhYZ6wWhgF
	 B9bcGEg2A689K7xCEl2zWgaHrTZcZErCd84lQulOcyrmLNY5wHlqK8ADJpRkDN3Eh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vT1KY3UJ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BA4606A338
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BA4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vT1KY3UJ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso1078414eec.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728354; x=1797333154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkjZPWw+mlvJ5WT58bR2x4qJjNMUv5iOdpEPvHHjDIM=;
        b=vT1KY3UJmpEDiMg7oWxk7ghsqTcN1YTW9oDjWZE1+6QZF/Y1TadTTSmTGGrpAS4aCm
         obanA5+WD5gGKf/UGh4QE3ACiOUdUqTTuOAl3l66PHUaBzj1gHkriW0zHD4mYZHhi5qX
         eyl76XX6gNZ1QnCJGAyn6W5qrr0WOumXLRyVf0iOTkJHytdV/w8IpPh735OeTuTUHWZs
         oKkdN8DldWPK05mbe6quTrHpT+QA1MdVHXN9cYnB2w8+J31X9W8yBIY7BQJA49kTC3cS
         FglR5chJDBFcPlnPpU+Z6SHdOasx1Bupp6RSSYB4b0+ARNYBjS8GW7zEqRzurSUgflFe
         U0lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728354; x=1797333154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkjZPWw+mlvJ5WT58bR2x4qJjNMUv5iOdpEPvHHjDIM=;
        b=ybFL53/ZYnEBKGthJhlnVk1CTDXVAj+L+UXLH3WxVjKtKGTl/DQgNvb+4VtNJNBUTs
         pWyZ9mbUeBIP629urPoWLwxaKR8mfHBDWqwyDhCLX0nvZUMhwvV12TUEG2Rd9ZK+/TuH
         sglfHEExXIJ+D6FEl3Ev0l1tgDsLea20mU4wZB9cz3x/LSqH/U9fy0dDCNrV8QpctU/l
         lLufRUZxWCm3g6jK0UtQypICiwldglcGssRg3ThKjii+GSct3PAZ3oQy4bAvs5j08mW2
         Mfxcy1j9adArXxhunaFGSadseeLLgpH8b3YpIFgz+fZvdJ+2+UWBxqmtOac2D4F49JC7
         PjjA==
X-Forwarded-Encrypted: i=1; AL+hErEZnAxXCRz+/7UEMAGNt8YvWfTUc9vO/C0G9ojR3c9bcvpoA38ruPA/pF24sS5fmb4sPwUY3sOebPKo@vger.kernel.org
X-Gm-Message-State: AB4q+uFHWnygW18KGywGb1usy3uLA9b9XZcrKTRHSzBD8N36nFrkT6rb
	LLHvlPyt7/CjiyMfior5Dncy5y+8VJngLiIJxd/+MVQDq9hDG1qSFhgc
X-Gm-Gg: AZFdTZfbrEuRSI+LWPADTz8PyfVVeyqZwpnXMZEiRu06pOI/OlJ3SQxuzUY8UK7ZZ9u
	s7PcvNKrz/dMfuIHibtDf2uWtsbHfbpOQtsuGFGq7c46n6+QYayPQGZPUEIO8W3pTcE0hMeegMg
	o3J59MgEmY8mUdDLZjD/ltK/m3PRRCeVHzUcNmS+0/SWocnnI/atYf1lPfBcNn2FfxMRl9m1adi
	YbhU8wZfrUTsktEv6zbR6ub50k663DfsrmongAUviD1HEO+/5XiCsLaMjA9P583prbYV8oJdGnT
	vW/A1AqNgBO8wUudOpU7/z1081q1iWaYDsUVwTInWhqjRTPK68bbH77dordzTnc3E83kejdOPuq
	SiUHvcd+yl0PFP21BFdRoS3E8T93K18iMLwW49BHWQzD0taZ0irr2SnB38j7ewjpRmI8pIuF2ca
	E68otPadT3DA3FMNT8wodfJdSiWlOKv65K1+ao4jVO02icYTrgbZeXHVoHtv1OLjN3q2niFC/50
	JmqEl4Eh3SfabUGsjHa3cDGUmi+go2JuMrTqCVcdvpS2E33HEOGp1Vf6n5gDHzSFtCvqTGgm0bs
	Q6IfVZh1jtPN/3YvnNGOZAynURW2iljTiSmZhyupGcHOV1fAHn63C1ZF3lImllNaRORHWRq2Jsv
	a+2gPxve//07LJPCy5amKWtEdpnI+/HPrjhCrhwZuHowJ
X-Received: by 2002:a05:7301:7509:b0:386:ebd4:c0e4 with SMTP id 5a478bee46e88-389abfe45cemr2409826eec.16.1796728353579;
        Tue, 08 Dec 2026 03:12:33 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:6177:222d:bdaf:9fa3:36fe])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm59450984eec.0.2026.12.08.03.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:33 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bisson.gary@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH v2] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
Date: Tue,  8 Dec 2026 08:12:24 -0300
Message-ID: <20261208111224.7630-1-festevam@gmail.com>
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

The 'gp-gpios' property is not document in ovti,ov5642.yaml.

As clarified by Gary Bisson, GPIO1_IO16 is connected via pin 33 of
the J5 connector to pin 1 of the KLT JAL-OV5642 V2.0 camera module,
which is the strobe signal.

Neither the driver nor the firmware supports the strobe signal.

Remove it to avoid the following dt-schema warning:

'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'

Signed-off-by: Fabio Estevam <festevam@gmail.com>
Acked-by: Gary Bisson <bisson.gary@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
index 308db8af7371..a94428e3c25f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
@@ -366,7 +366,6 @@ ov5642: camera@42 {
 		reg = <0x42>;
 		reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
 		powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
-		gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;
 		status = "disabled";
 
 		port {
-- 
2.43.0

