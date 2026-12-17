Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524192;
	b=vc95NLsWEkp+W4ez8/Z18+pC7XexooZxLZ67ohbIVViVd+CzGGju4H7y2ippMyD53gjg
	 nCHB4Ih+ccNRzj/4J2gIr0QPLnGNgvi1tjCTnBoirbxkF3Bm33BF9V380UERYtfsHZO59
	 zsZOr5VkO1RiAdYZ3BA5/+p28lfnT/BheN/pMbO75NqVPBuG4hDPArr9+s7OOgGSBXLlF
	 VYOy81eUC2bfJBGPVbVWnXSzj5fz3BuKNBwVAtnRjwXxdfjc9Cf+hAhElnNWAeEm/dHzV
	 VQRct2znBpOV015wMQZ+I3VoaMBlQmcChRwatAXyD0Fhcoc+DJnlcfhcuXDP1ROS7/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bqnfHiKE0+ZIJ4YNdI2ye26oeXlcORwTrwzxnkt7rzw=;
	b=UtPPsoKwbtaRXJwfn1mvoXXmnL2mnTxFfzIWkk7EDZDo0TJeI2Iw9RBFOSJPsTZTi0Rm
	 IKUT77wYdDu0xsIhiQ5unKHZrNfcg9gkUy5aAroKsj4YaocNdHakMu0MnIpiLr23OXb9n
	 u8lo8pkVBMFodsrVh1rmGY7G/v20eaovk96DTeS17FTB3SN5ql4ESekhmWoVc3vh3C8cr
	 wQUAS2r1jAacl/CinlsaNpLsSBl7oJRt/T2i1lv49Mhne9O+evnhbrppez+nJECdqytc/
	 KwNFhF44UHVH5/YIqicu+iIu1GzPK089bNPx+9dTriwFU1++zD5t5w+Mz+nD4o10M3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CieCwGqV;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A946606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A946606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CieCwGqV
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ca0025c1so175528966b.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524190; x=1798128990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqnfHiKE0+ZIJ4YNdI2ye26oeXlcORwTrwzxnkt7rzw=;
        b=CieCwGqVt3XE2bAhI8exqIXVIX9zUvK4b+faVeLq0532YU1c/fFZ8stTpQRdJS11HA
         whTFgQ2j8Ac2+O3Q5Ww4rDKAIIAexCC6NkTG9dyp8GnMG+K6W6kQD5t+DPtX/BS0HKXf
         lcTTmnSUiEnFM9dTdTh00OhAewcfRc4T2H9vhVIxESqLN/MZRDlGLpV123FKvOT+tlIc
         zKvtxiNegA3yTgLWsSU2In01KASNNOAmYwJITdb/+AFDqiFMMhmAwSmDqcr1xIN+0ZrH
         EbAEmthbcu2YQbXFxDtUHyE5y273xtfunDprPTHldBRATi11VvQrS1AZNzO84KHHE6t/
         FGUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524190; x=1798128990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqnfHiKE0+ZIJ4YNdI2ye26oeXlcORwTrwzxnkt7rzw=;
        b=ppWOCCe0KrmH0wSINOtbYpVxTqnQIZcYD62MzJ1QO8zoco/ClG/6oZstzbsniZ2kkx
         Y6wKv7VZsVOGLWTiGpIlTej0zlaWgYJtWRxEJyWIAG7Mggl+xpvXjfE+s+SZydUXok5m
         7uFzvado0iVz+gsXse7zTicaN3k1OI277k49exswnRHOR3FWgp1LE7lgF5MQgqZwsXDY
         9vhEMRUfRUV9Zbi0BnOAzG8N4YYlKTY6tfo3e6O6IGuAdmiZRKSPQdWG7Oc+5/GVU00s
         fcaNUW9CYoQJujWObol1jsV3dUAQVsTGPvaM4LbhCoGwr6iOLHs6pcSMbOQStYwmj2HI
         wYxw==
X-Forwarded-Encrypted: i=1; AL+hErGpJxRUXuvM55C0S0HeQyYf0FMb4J315oOddJuX2NuAxlvnSdAnC0lrVTkf+yPZT1j5wTkOzdgGTOzZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEYodQmWJukbGkXxsGqfkTsDXFtjWHrWz4Fj/CpsFKCBE8B9SLh
	82K+97Hyui/1BRexFR/qVLMtMJ/UEE2KV0OcXPyrAD+dJ471wRmRGsI=
X-Gm-Gg: AZFdTZdPKl7NRzK07od2xSoXIrvcCxk6cJfI3YwtKF19WumBPwKt17b+HRTE5u6z0nS
	wseU2837p7WwTIQDoRNFjzngQeq/aIlLbGgTKLTcUJZSo8Yiyj2nrh2gufGKXN4dvLWPZwmar4U
	jcnngec/igYxoATGKldhZu5IOM6TkFAFTUa4ijGh0XsxGe8O1CEn8BFF34OHWspvQbBguwUnGoo
	afL8sFP8p44r2laIyLrEFO9PFq5ouI1yfDExOsrW0J09fbeC8FSHR9/BEkRSad8JojESoNRk9iy
	EQUs/B8FXr3ownq6sfUwaBED7oZeVqUbaZIZ0OCs3SuAWRpJAb+EUJ7J/mUNwqThEq2urGSnhgS
	T84aSEL/ZWf5mJwhSEZRJ+9e+K/uTya34ITBmq1CM29AyCe3T6UIqiS9Z/1Ja8C+BViHdWe9zlw
	E9cipMYsFdl0k7UcXOgnkt2Seh/vOfUpsHcTHG1FbXXI0Dx2GUqgJ1o70AHI1gh4rmmsSwJB/Cd
	l77WfRsbtBicbR+RDNneFy4gopm8M+0i5eBGdScodIPUbIhzjiOYTTRmhHVV2eFox2Ar8POIyAz
	+LaBLmY0OMmV4UWasqbVV0gzKXwcAWL61YImNtl7w3NUXHUdkvDFbQSmDwsoG8Fa2sIuh5G4Cf9
	2QGvNrt/AvDbqY1bhlDbd+mVZU85OY15T27nHMpZfJ5v0vRmEi+XPCFhx
X-Received: by 2002:a17:907:c20:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c56a36db38cmr187930966b.28.1797524189573;
        Thu, 17 Dec 2026 08:16:29 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefa4sm190003266b.53.2026.12.17.08.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:16:29 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sm6125: Add cluster idle states
Date: Thu, 17 Dec 2026 17:16:28 +0100
Message-ID: <20261217161628.18833-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Switch SM6125 CPUs to hierarchical PSCI power domains so the last active
CPU in each cluster can request L2 GDHS or L2 power collapse in OSI mode.

Downstream trinket-pm.dtsi specifies CPU mode 3, cluster mode 2 for L2
GDHS, and cluster mode 4 for L2 power collapse. With the cluster mode
shifted by four bits and affinity level 1, these give PSCI suspend
parameters 0x41000023 and 0x41000043 (matching agatti.dtsi for L2 power
collapse). Latency and min-residency values come from trinket-pm.dtsi
(matching sm6115.dtsi).

System power collapse (0x42000343) is left out for now, as it requires
RPM notification through MPM, which is not yet described for SM6125.

Tested on a Xiaomi Mi A3 (laurel-sprout) running a 7.3.3-based kernel:
PSCI initializes the CPU PM domains in OSI mode, and pm_genpd idle_states
confirms usage and residency counters incrementing for both states on
both clusters.

Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
---
Depends on: [PATCH v2 0/2] arm64: dts: qcom: sm6125: Add cpufreq-hw and
CPU idle states
  https://lore.kernel.org/r/20261125215550.1834075-1-majidhhdri@gmail.com/

Prepared and reviewed with AI assistance (Claude, Gemini, Codex) from
downstream trinket-pm.dtsi and upstream sm6115.dtsi / agatti.dtsi
references, and verified on hardware.

 arch/arm64/boot/dts/qcom/sm6125.dtsi | 122 +++++++++++++++++++++++++--
 1 file changed, 114 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm6125.dtsi b/arch/arm64/boot/dts/qcom/sm6125.dtsi
index f30f7b16db6a..4ba29fec58d8 100644
--- a/arch/arm64/boot/dts/qcom/sm6125.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6125.dtsi
@@ -44,10 +44,12 @@ cpu0: cpu@0 {
 			reg = <0x0 0x0>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd0>;
+			power-domain-names = "psci";
+
 			l2_0: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -61,10 +63,11 @@ cpu1: cpu@1 {
 			reg = <0x0 0x1>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd1>;
+			power-domain-names = "psci";
 		};
 
 		cpu2: cpu@2 {
@@ -73,10 +76,11 @@ cpu2: cpu@2 {
 			reg = <0x0 0x2>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd2>;
+			power-domain-names = "psci";
 		};
 
 		cpu3: cpu@3 {
@@ -85,10 +89,11 @@ cpu3: cpu@3 {
 			reg = <0x0 0x3>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd3>;
+			power-domain-names = "psci";
 		};
 
 		cpu4: cpu@100 {
@@ -97,10 +102,12 @@ cpu4: cpu@100 {
 			reg = <0x0 0x100>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd4>;
+			power-domain-names = "psci";
+
 			l2_1: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -114,10 +121,11 @@ cpu5: cpu@101 {
 			reg = <0x0 0x101>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd5>;
+			power-domain-names = "psci";
 		};
 
 		cpu6: cpu@102 {
@@ -126,10 +134,11 @@ cpu6: cpu@102 {
 			reg = <0x0 0x102>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd6>;
+			power-domain-names = "psci";
 		};
 
 		cpu7: cpu@103 {
@@ -138,10 +147,11 @@ cpu7: cpu@103 {
 			reg = <0x0 0x103>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd7>;
+			power-domain-names = "psci";
 		};
 
 		cpu-map {
@@ -182,6 +192,44 @@ core3 {
 			};
 		};
 
+		domain-idle-states {
+			cluster_0_sleep_0: cluster-sleep-0-0 {
+				/* GDHS */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000023>;
+				entry-latency-us = <360>;
+				exit-latency-us = <421>;
+				min-residency-us = <782>;
+			};
+
+			cluster_0_sleep_1: cluster-sleep-0-1 {
+				/* Power Collapse */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000043>;
+				entry-latency-us = <800>;
+				exit-latency-us = <2118>;
+				min-residency-us = <7376>;
+			};
+
+			cluster_1_sleep_0: cluster-sleep-1-0 {
+				/* GDHS */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000023>;
+				entry-latency-us = <314>;
+				exit-latency-us = <345>;
+				min-residency-us = <660>;
+			};
+
+			cluster_1_sleep_1: cluster-sleep-1-1 {
+				/* Power Collapse */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000043>;
+				entry-latency-us = <640>;
+				exit-latency-us = <1654>;
+				min-residency-us = <8094>;
+			};
+		};
+
 		idle-states {
 			entry-method = "psci";
 
@@ -228,6 +276,64 @@ pmu {
 	psci {
 		compatible = "arm,psci-1.0";
 		method = "smc";
+
+		cpu_pd0: power-domain-cpu0 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd1: power-domain-cpu1 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd2: power-domain-cpu2 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd3: power-domain-cpu3 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd4: power-domain-cpu4 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cpu_pd5: power-domain-cpu5 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cpu_pd6: power-domain-cpu6 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cpu_pd7: power-domain-cpu7 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cluster_0_pd: power-domain-cpu-cluster0 {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_0_sleep_0>, <&cluster_0_sleep_1>;
+		};
+
+		cluster_1_pd: power-domain-cpu-cluster1 {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_1_sleep_0>, <&cluster_1_sleep_1>;
+		};
 	};
 
 	rpm: remoteproc {

base-commit: 457855803966543b2fa0d6407e87df50820ec572
prerequisite-patch-id: 3fa224cf152930c63b3564eee347d30c16596a6b
prerequisite-patch-id: a740a349159822f05fcb435999df867154c352a0
-- 
2.56.1

