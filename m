Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229749;
	b=LMQrhUZa3pt5tzcbPLXu1jRghFi8WEGABVqKgVlgksRWve+Uub89djZ3MLUw6UA4Dgis
	 N8nW3HR2J1a35ASKiyVY/1hEM7VZdXsct8Wm3+ifCNhbczQmjUi9WPT0HKeFbcn20z5XK
	 jZ+p7YhqKyakfx8osrbkYEzFggvpV1osOSYGJgQabHB2gntUvF3IS1mYTuKFZLylcbzEZ
	 ACOAqa0jqD+1zfi6fxy1k0pkGX4ORjQpQHJMgtg+WEW2knxkpQcGf00GvwKXuCdtaOlqT
	 lgf2sCxRoLa8+wAKmFbXvOA0bQT9pqfWWfHKh9YFdvaVIuCohJAYuaOM0OQw6ive8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
	b=xQfQEkijDFziGRQ0mict8pjrDTqRUz4ZrH0hcZNvaEV08jjAOnE1MrzZdlw1YiQxRm2G
	 pa+7yzUnNgPBIGvdQf47NcA+8zrZjD0KnSJXDwYoHb3UguTLJOTFciFGWzfiodf5UNa+b
	 8mUuQb6qs5OEoaysWzNBZWSvLNyOds4taBZXA+rodzZPiE00hxc/dHKT2rucV5991p9GT
	 6mA7mxkMpIG2NT7w7zeboJ+3Fwtq3z7mElNhG5RE0FMR28nkrHrzkw9hZP8ZPS4nSVogO
	 v9q751lNrq1UmaJeEvdh8n1AKUlKGwK14uWqzZRM9EVpYZbpFaOLkHlOCsslEDLtGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6CN2pgp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+dEmx7l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58099606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58099606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6CN2pgp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+dEmx7l
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3evJj049760
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:29:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=; b=B6CN2pgpIgRE+Ceq
	TLTcSIDBHZbw81klIiJJRO11CFDL/0TLmGjNtm6ykuM1tneBhu2vXKG9wBnJxChE
	sXZJiETr3MRMOOfvzu7fpS0L6hcCDYcYmp1+7u168yD0Dy0wb8g4ewvEB1AMYws2
	7KWBLWc/gfsCHwRIYvRNcdB0o9qoalnmlF028aP4Mysrx8yGHgnZ+5CtuI1f3XeR
	OgeGQcVE6KyALq57b+yAAkB60tI55zyG6IwGyPa2SYAAYHx6kcqFer6K8fS0KhBk
	tM7XSVb4Ypyk0yptxLSY37YPzyQKpq3r3qZ9vYJqr4tSfzfaqIGjqg4BTrAtxNOh
	bMfGDg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj34n6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:29:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so45673665ad.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 22:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797229747; x=1797834547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
        b=T+dEmx7lUlubKrR3eKEWjSowBQRCGbZaXHYruPSsnKiwsAQC2jhMfrvA6WG0Kt5ht6
         /pHfLRnrZ+nAE6TUn/Ej1fxCRcl3Q6vAJT8PzaeQ532tUjUgrCWqPTTunmaeX5CVvVHz
         OpZtFqMJSL8HnXISV0GfqUle2ZB4ZA2hJ4R+jhUWokvaSVDUg7Gja3NXrNyyXCbeFsiC
         EXSJhWQPkLs2pybpmJ1vhcgcCTCDHmYsJN18yv+gWJ8RT3b2i51YcnzrTvNe8A536ShP
         CDAMiizNRMQ6OEjOVVdu8drvoOcvONcdjLZw4V5ZbfAS7GePrhcyPP80CaRToZWk8Ddl
         kn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229747; x=1797834547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
        b=durdtjI1jZaLw7MMdJwpBG/g711YyuIHqpJP23TYF78+VkJPLI9zTPDqf15yRnAgTd
         oK5FSc5ZqDPWsWl4wQmBNamBT/sHLeFe89CA4m9+Eo6LAw9JV13tIYrxJNeopkuuRcVN
         zUk4076bvt+IBClLegt+p6NLscb4fm4jsTw02cMAMCtnX/h0KLXWUobsW01w/QtOS2Ya
         BbtqddbiY6BbRBXe/aiFNWHfhqRJV1PJI1cYyHfgXqkSrUWobS25Nq3t2xZ9iDSWO9+0
         loT5TEWksKw7Q7yCIQKjlSZ3M5JQjIR9hDcbfXKFPh1i3wjggng8l6G8vHxOR/NXG1Lt
         AOAw==
X-Forwarded-Encrypted: i=1; AL+hErGgC8zt3x7yK148TAJuW/Fr8s8EsFb8SbDuTrbBuxLHXY/JELbJU5eoBYokfrYoi/Bwx9ADd21AA9Rq@vger.kernel.org
X-Gm-Message-State: AB4q+uGpdgmulT1g85HxSR/oGP8tv9Hb7eHPDnkgm/BYzGwXXxxJqa7v
	nhrovGmTbkV/UPXA//1XvsEezqLlv0BA7/GTzCDAy4EwRyfY01YrvKyMOThMUI++h0OVNAOGhV7
	ITCTw3GZS+y24P6nZyPOwP2uDl61ZTs5E+Hm1P/OY7T2DXtvNXAy34K7Tvzeq9FOh
X-Gm-Gg: AZFdTZecarPEteD8yrRl3+VRpaUkOQLvLQJdjilgf6WzMMsS9JEwBxyEJU4uTGLRKzI
	i1u6mTqn4y2dX9Y++blFOBeOgy5TFWISZnH7IsEZoKlM1kUPpEwrU/Ke5nc4fY40e1vbfLnd6rY
	Xz02lNK9h+K5fai5U+c1/O0bpDwnTfVn83UR3cePzudHiwr7y0tjsPe3+O+4HVcU0f14Ee5fRPE
	XuvD0HeBzGtPXzEyRVakzk4kSns9Fg2t6S+x4HL+2Cep5tY+idefwqgH24RAIELdHNEmlmeuejP
	VzaEbCUOxfVG29zHocG5gpxqHAWowUEdkrr2F8zN9wErJxv+XyxIIpiBqUCfsk0dge+s2+H5FKD
	MUptqHCsRKztVM9cOyj9qaZRMhN05bWL8WKhR2icWBJqpFAJ+SQuUcNbCiTX07voTmlO8HsdYR/
	GJXsCPAPveQK/TkA==
X-Received: by 2002:a17:903:2984:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f49f547231mr45048675ad.34.1797229746770;
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
X-Received: by 2002:a17:903:2984:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f49f547231mr45048465ad.34.1797229746342;
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
Received: from hu-smankad-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm32635435ad.16.2026.12.13.22.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:42 +0530
Subject: [PATCH v5 2/2] arm64: dts: qcom: shikra: Add CPU idle states
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-b4-shikra_lpm_addition-v5-2-6062abec3ce2@oss.qualcomm.com>
References: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
In-Reply-To: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
        Darren Hart <dvhart@infradead.org>,
        Davidlohr Bueso <dave@stgolabs.net>,
        =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sound@vger.kernel.org,
        Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797229724; l=5028;
 i=sneh.mankad@oss.qualcomm.com; s=20250818; h=from:subject:message-id;
 bh=6o0a44B4yDjTi7ut4q0aU+MmkZ6HsZipN39mgd4l1WE=;
 b=fWzR3EaagJcJj/dGutRlCUxQ81WpZycvrsIprg334qRrv42SrFkjoMcbDV9lDIlu9/VaAo95b
 inpJHQ4ehS3CgI16bkavb9p08jdJ9puwX7AO1NPpOCetFuukuaxCI9O
X-Developer-Key: i=sneh.mankad@oss.qualcomm.com; a=ed25519;
 pk=sv57EGwdcfnp6xJmoBCIT1JFSqWI+gawRHkJWj/T2B0=
X-Proofpoint-GUID: AHC-kHZnRyoH__ZwKOsmqWXQKMibO_GI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX1beFgxYr+WS2
 ttXgfY+xaD1tmxj8s3xc8vXGHFm7WxWdiSSXflmwHuF/9xE87x3JEmmgXcPEKiRquV0uZhEJxma
 YKoapifeBo8s9sodDZPzPG6nD2paPv0HSYme5h2Xm7YjXn38Xq4LtFewDPqG1Zkins6YfXDmCNg
 X5QeG4Gte17rnZ9t/tz3TOCZnP2evyDQOavbb41fGJpm95zvuqsxFBNnZnOBYN8GMRmVVnn0uow
 AlkRUQV7m7THEkqB/4jWGKw9yTJC/XRUMN8K8aOSKJrrlFFHooakHVumf0lmy13WioAN3YbKAf8
 EccOJKlLoGIYxaWnpV+oQwLtc1d1LUZW5wUYoiYrYK5/pVaPSR5tAmfGenFCsM5rl5+46MD+NkS
 sCD1mgE0BYm4qSs3NkQQs36crEH87wIQvSt7kLyr+0V79me0KVYaHGM+gQS9LvAF5ToYX3G71r8
 6fzD0S5Q0O8QpGzRQcQ==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1f8cb3 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=oZC7bev9MFt5y4JAElUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX4+MUJM9amcHc
 sCf4IvvBtmclnO3GqRQQPsVH2klqXxSVCvmexu1V9lDVHn2bh3uzfH3GjZx8DgGG3pRj83VfBUd
 7jWLSFi2WaENqicIQAigddzznCsH+4I=
X-Proofpoint-ORIG-GUID: AHC-kHZnRyoH__ZwKOsmqWXQKMibO_GI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140025

Add idle states for the CPUs as well as the whole cluster. This enables
deeper-than-WFI cpuidle.

Remove #power-domain-cells from MPM device so that the driver follows the
cpu_pm notifications path to handle RPM notification. This avoids other
probe dependencies that arise due to MPM being a power domain provider.

Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 93 +++++++++++++++++++++++++++++++++++-
 1 file changed, 92 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 4e5bc9e17c8ed8914733ac9fdc9b69128b40216e..74be82ae50d16c7dcc7bc7af4deb28794efd47e8 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -40,6 +40,8 @@ cpu0: cpu@0 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x0>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd0>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -50,6 +52,8 @@ cpu1: cpu@100 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x100>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd1>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -60,6 +64,8 @@ cpu2: cpu@200 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x200>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd2>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -70,6 +76,8 @@ cpu3: cpu@300 {
 			compatible = "arm,cortex-a78c";
 			reg = <0x0 0x300>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd3>;
+			power-domain-names = "psci";
 			next-level-cache = <&l2_3>;
 			capacity-dmips-mhz = <1946>;
 			dynamic-power-coefficient = <489>;
@@ -105,6 +113,61 @@ core0 {
 			};
 		};
 
+		idle-states {
+			entry-method = "psci";
+
+			little_cpu_sleep_0: cpu-sleep-0-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "little-power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <549>;
+				exit-latency-us = <901>;
+				min-residency-us = <1774>;
+				local-timer-stop;
+			};
+
+			little_cpu_sleep_1: cpu-sleep-0-1 {
+				compatible = "arm,idle-state";
+				idle-state-name = "little-pll-power-down";
+				arm,psci-suspend-param = <0x40000004>;
+				entry-latency-us = <702>;
+				exit-latency-us = <915>;
+				min-residency-us = <4001>;
+				local-timer-stop;
+			};
+
+			big_cpu_sleep_0: cpu-sleep-1-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "big-power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <523>;
+				exit-latency-us = <1244>;
+				min-residency-us = <2207>;
+				local-timer-stop;
+			};
+
+			big_cpu_sleep_1: cpu-sleep-1-1 {
+				compatible = "arm,idle-state";
+				idle-state-name = "big-pll-power-down";
+				arm,psci-suspend-param = <0x40000004>;
+				entry-latency-us = <526>;
+				exit-latency-us = <1854>;
+				min-residency-us = <5555>;
+				local-timer-stop;
+			};
+		};
+
+		domain_idle_states: domain-idle-states {
+			cluster_sleep_apss_off: cluster-sleep-0 {
+				compatible = "domain-idle-state";
+				idle-state-name = "cluster-power-down";
+				arm,psci-suspend-param = <0x41000044>;
+				entry-latency-us = <2752>;
+				exit-latency-us = <3038>;
+				min-residency-us = <6118>;
+			};
+		};
+
 		l3: l3-cache {
 			compatible = "cache";
 			cache-level = <3>;
@@ -144,6 +207,35 @@ pmu-a78c {
 	psci {
 		compatible = "arm,psci-1.0";
 		method = "smc";
+
+		cpu_pd0: power-domain-cpu0 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd1: power-domain-cpu1 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd2: power-domain-cpu2 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd3: power-domain-cpu3 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>, <&big_cpu_sleep_1>;
+		};
+
+		cluster_pd: power-domain-cluster {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_sleep_apss_off>;
+		};
 	};
 
 	rpm: remoteproc {
@@ -217,7 +309,6 @@ mpm: interrupt-controller {
 			mboxes = <&apcs_glb 1>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
-			#power-domain-cells = <0>;
 			interrupt-parent = <&intc>;
 			qcom,mpm-pin-count = <96>;
 			qcom,mpm-pin-map = <2 275>,  /* TSENS0 uplow */

-- 
2.34.1

