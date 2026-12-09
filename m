Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844370;
	b=f+rM1rAlejm3hpDH5Vm/E/1gytgdJT0pk47Y3ORWD4JcQ+XykYdEfSBs4OLAYsYLU5UV
	 moBTvi5KQm+930BTfTSLceQl9XeHmetsdAwrnisVvJE3/3HkT+/G9eCXrTvb5fyEV7POw
	 sOKyZUs4yQKtnLvQS5qdyVKZssajjyyQRQ82BfS1oLHKoR7Ka3Qk3JzvmZv7EOnkifi/4
	 613gF2LOejcmzFVjM4V806lRij30Tbc2RBQYlvO0YYf1xvJnbnwDwDFofsK4UF90O8FXV
	 MuXLW9dtJMw7PLPWFDp4iQwetaUV07E5Bfo/x9oDNjWV9ndRG1A5gBCbDV2r7UrjjPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844370;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
	b=wdLKygMjezBywqX1L7AAjqCyV0W2ETntTeHGnhjicgMyfObF0AdrbawcRBy2ZRFOV6om
	 nm6cutpwAl8Lwaci92/ijU2Xs/QIb3CFycmtc9+CpV8jJoN7VU5FmCVe1l3haB/NGaXaU
	 w1/zhZaeUuLnZ+NRqiVx5rHZoWs6CCqJn55xkiySWGhTJLIFdIOEsrpcwr4Epu3HK+WdO
	 DUuFCuarLhbmt+1UNnQqosvvljmJwAzywQathVJjgfUBUuG6oQSVuRFw9QutpzL0qbFku
	 mHkf7uVUPlFuM44MR1mXpF2HBAW/4IGPgCkktSftsP8UTt/+708LC1jBXlZ5l5VJS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JehGuPEc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=N8UyeXCj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB64606A32A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB64606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JehGuPEc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=N8UyeXCj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844369;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
	b=JehGuPEc1Jtsj9E28VJOBlS1SN9wm+Nb3W7vuF+3wMvsHc2Oo5z1mFvozT3yGrDTNmDVKj
	CPDzx8A4fw588e4o/tyL9+S7116cW/+ULontH5iikISRzgUaGTOIsgWaQq/TbkxijES+qM
	yAcPGbFxtNVLmJCwvIyZfaVlt8DZSZs=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-hii9Q3QvOMWWeVnx3SOzxQ-1; Wed, 9 Dec 2026 19:26:07 +0000
X-MC-Unique: hii9Q3QvOMWWeVnx3SOzxQ-1
X-Mimecast-MFC-AGG-ID: hii9Q3QvOMWWeVnx3SOzxQ_1796844367
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639e1so241279985a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796844367; x=1797449167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
        b=N8UyeXCjgCrJi1T3NCOFMGUZnXQPuZFhdMiMLfaAeg0C6UC6vpW20/HiL0g7p8Ce8H
         /fn66VTAij4z3ieGRkpJOwkBfm8g3Y8+CcE+AHLLqRqBGwnKvDLGSggvoAWa5k/jZKZ6
         nLp1nwSqQeGPTWb/zRuTU+Fzm1IVfo1Uu4o3xj8kfARScDW+/07BAjmbGfNvWoP38oMW
         QG5EvSumQ0BMoOzUmYC5L6PmJUCYOVzGTuwXYbk8Ag8KbSUJqjh7XdPhw2FTDQhQ5Ogu
         RTrp1fLQOZutnIAj5ger130BJS59DkAcvF4qcKKiKXPkMrTsFI0IbJuPXyfg+Ew6fSHh
         iLNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844367; x=1797449167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
        b=SaGfbTna12bzOr99c7JIermwcU6xQx/lggMy680EMKSWgXpvgifJoATwfKbJ4tz6d4
         D5xnL1hDAVj6u95Sjtk6Y4bWKPlLSCt0AaIwaDUUkb+bZYeV2oSuzM6UL3srPgw9iyNd
         d/0tQH/KoDR26LYAWDTmvM9jfeL2aqoXCL/PGa4bgzTVBia2gxW4l9bEbKG/sktECGLm
         DFDRp3OUT6Cbs3z6JJC33AdiWuDuVMno2OAriH3CWsoeUzygpNSESRd5DFHcjLnOoZs2
         zA/O9q9ur3qLWZhaMllZjr6FF3Sdzz5H7wdOp5PYZfptOkMqTAy5ykLCSg2E8OlDvpFF
         HRtA==
X-Gm-Message-State: APuU4Z/NEKW1bFeENy1WnihtyKAWC6Y+LzyZnEDyuKi+483opfDq4GZM
	9Eid9IgwcKxcgHCjws8QRG5rBmauLcMXvPkcrcf6mY2Cq3XrWIsouWkGDgAOR1++F0KgwNgTsF0
	dwl6Cj8zqZM9tk9LLhBFmwLG9MWST3xs3EHJs7Z/cj6NC6GoVhgfkaBj0t6y+Y2Y=
X-Gm-Gg: AZFdTZeRDIwYzHDKOmqc/Mk5mmfdGbcpJJpVfxa6gRStJ/N2H8Hc3jHOdmgUbZfmB5b
	MBCdLNFApvpS4gx7zxCNLF1gm4pQAzyQy1odqIRiLYOMxw1mCTS+xgvvbuyMW883jgOcH0bfx/M
	qWkd9RtDSbhD4zMC4Ja6rKuryInART5KozQItfWZb5bMDgBSFSW4Y5F/JxpRc0m3GqU83DaoRlG
	Z+WCxS6TQIR7SQoyLp0SmCPXgH1sdToUPjehcCPQ2BKsPUdKx83wNRGfY52rMY4WJBbyTB6GZ2e
	VCfKzpUD0ZVDRv8YwLXGrrREneuq5n8mKwvKR/qXFfTWA3Rf6Vfg0YMPweXkt0/x2J180G3vILe
	JSBfnRYEFWx0WDjZ4EUR01MQiX0WA7GdFAvPtUSbSdR5QsK9HY2OuOzhSoo6rGMg587+AnnOzf7
	egmaanSvXobRz9KyhY5A==
X-Received: by 2002:a05:620a:29d4:b0:949:6fd4:354f with SMTP id af79cd13be357-94ac2f2fd88mr709482485a.18.1796844366600;
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
X-Received: by 2002:a05:620a:29d4:b0:949:6fd4:354f with SMTP id af79cd13be357-94ac2f2fd88mr709475785a.18.1796844365949;
        Wed, 09 Dec 2026 11:26:05 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:05 -0800 (PST)
From: Jennifer Berringer <jberring@redhat.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jennifer Berringer <jberring@redhat.com>
Subject: [PATCH v2 1/2] riscv: dts: spacemit: k3-com260-ifx: Enable PCIe
Date: Wed,  9 Dec 2026 14:24:07 -0500
Message-ID: <20261209192408.2214327-2-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192408.2214327-1-jberring@redhat.com>
References: <20261209192408.2214327-1-jberring@redhat.com>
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

K3 CoM260 Dev Kit uses PCIe for three M.2 slots:

- M.2 M-key 2280: PCIe 3.0 x4 (pcie0_rc)
- M.2 M-key 2230: PCIe 3.0 x1+1 (pcie3_rc)
- M.2 E-key 2230: PCIe 3.0 x1 (pcie4_rc)

The M.2 M-key 2230 slot is connected to two PCIe lanes, with lane 0
on combo phy 4 and lane 1 on combo phy 3. The K3 combo phy cannot be
configured to use these as one PCIe 3.0 x2 device; treat this slot as x1
only instead.

Signed-off-by: Jennifer Berringer <jberring@redhat.com>
---
 .../riscv/boot/dts/spacemit/k3-com260-ifx.dts | 45 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi  | 33 ++++++++++++++
 2 files changed, 78 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
index c5c5e6d449186..4cb7dfdcf7acd 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
@@ -21,6 +21,14 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	reg_sys_3v3: regulator-sys-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "SYS_VDD3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
+
 	reg_hub_5v: regulator-usb3-hub-5v {
 		compatible = "regulator-fixed";
 		regulator-name = "USB30_HUB";
@@ -76,6 +84,43 @@ eeprom@50 {
 	};
 };
 
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_1_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie3_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie3_0_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 4 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie4_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie4_1_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 5 PHY_TYPE_PCIE>;
+	};
+};
+
 &usb2_host {
 	status = "okay";
 };
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33aff..5289b402487a5 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -788,4 +788,37 @@ mmc1-uhs-clk-pins {
 			power-source = <1800>;
 		};
 	};
+
+	pcie0_1_cfg: pcie0-1-cfg {
+		pcie0-0-pins {
+			pinmux = <K3_PADCONF(79, 5)>,   /* pcie0 perst */
+				 <K3_PADCONF(81, 5)>;	/* pcie0 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie3_0_cfg: pcie3-0-cfg {
+		pcie3-0-pins {
+			pinmux = <K3_PADCONF(3, 4)>,	/* pcie3 perst */
+				 <K3_PADCONF(5, 4)>;	/* pcie3 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie4_1_cfg: pcie4-1-cfg {
+		pcie4-0-pins {
+			pinmux = <K3_PADCONF(76, 5)>,	/* pcie4 perst */
+				 <K3_PADCONF(78, 5)>;	/* pcie4 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
 };
-- 
2.56.0

