Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083228;
	b=cN4ET1Tho7Rr7iwrQxhE9T+YGxNtKCoxuMSha+t9tNqVW5i7gKcoaVgUtqYAmI5wl67r
	 vKTQDNvFpNZLkL/t9dFtYd1QJ+Mn2pvHcdEul0uCzKVDcy9PwM5gYgIIEreuv0aI3jMiO
	 xLH/NHE7oU+eIi95Rzl3DktB8kLZkwTYhnL0j1Aj2LIQlIsVgsCnKelJ43EWwU7FH9us9
	 MPBMZyRPDuRaeciHb8BgmUtfR4sPWojsNAW55fEmmszPN9e6SD0F99CHcRTi/clrfLUiK
	 BnQ+91/pGnNw3XXiAvgLBYojxa6UhT9qHLOiJOalrXPuti2nzVfCnyQoMvaMaoAfzlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
	b=su2QQl63zkzjLjrAXXlUCu9n9HySFXwGKf9ToNWIoIOlFviQMQHZV3WouQ35G1OfVTuU
	 VKtihTmw8+gxbjWJes7humSM2DZ4HNgWBpW9YolCYa8XFH9qRX52p8/S5cNWE9ya8rb4A
	 8GqoFX9mOseOLskE0Ka8DwfOl5gEPJzPKTw020qMPIcWzaENItIUoz9PG52sL1S0Yc2no
	 p3P83DEAg46QU8ObfoWCzUE1Zj2r7qgreLZYeESjLzsxFrlPA6VJxtA0gojrv0Kxt+zcZ
	 NZKJnDt4OEQJ7HS6MXjpgj5JXJDsHI/x1NtSqRUgk1gjAuwHhVx0zjVRNbmfwM31EBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZZyTY4v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDA1Gvw4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E7C606A68F
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 00:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E7C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZZyTY4v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDA1Gvw4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQKRb3838645
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 00:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=; b=jZZyTY4v/CemZu+8
	dzsjhd1iIHTWVplAsHtiBhN8liFgjbk/ugDlaGZ+BzLfoUiPvl5ZBhZOslCzp21D
	TL+tjKAvCnw3pP3rnT8Mgf1RDP0T1hcX6hYBYEdLfIjZrSzKORMZwWx9PepGckLo
	QF07b7HvpVbmnDdwBzLwhj4gZL3Wk+oDyUtpFAqs5nYPRHvhQfSCLh6rh359k3Er
	ob6DtysyEGFgbEH9m0fnLdzFPINHMganmaGdOcEakGZvSbAFc9rJAcVj7GCdWP0i
	e7smpuJ5BGVPDkc9HgbElebHqRg/ujmlnzwnI5hHTXRMi5m7z4BcOYdQTOjKRfMD
	lT0ofQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ubjg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:00:27 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384b6a33735so1280397eec.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083226; x=1796688026; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=XDA1Gvw44u3hpTqa7+4mm6KZEDYhoo+RyPs3yt7u1L1g/UfEidGQvbYwn5WKsqV/XY
         XhaVuxVOEZn6i5xZAuaRcyufryitbuVwsC4rLmTlBRLyAuULs0mJcPNsNoDlLaSU5iJ4
         om7NfjKyy3dfG9w6x8Ta9CM1I/7kP4Glp738cS9GLdKFWnBNfH/Yl4ZflcCXqa/J/VkB
         CEB/jPqSmCzGm2NGsmo+PR22C3qPYXy4d1agy4TcM9Fg6RHCCFgR4p6YpAZGUKQrrA7q
         0TggzCyusN3N4cDr33tQTF2IB5lUOjdAQl5VOpH6CI/aphfLPVOv0VpFVLnBlfE2rLtW
         4LZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083226; x=1796688026;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=io/7m1DWu3tBDQ42RDIPmln75L+UF1gBNTLFog/q5p2PQEcM5ZtKirodHCnbHSRd/3
         jD5UP/1PW6koYmVpPqmSF4Q64GcB1HeDMtCQ8o0gr1X4d6y34Q/ukwzBmCzuwC0FoU4E
         528v8Hf3wTdS+1QAxgaIRxzEGvuBjJOB01xaCFdmeM8WktutrCCwV/qcFKxkRHzmkC+N
         x+/l/uqvFCEULzyEe44lJ7toL3cPOiv2POHatwSSt+/FnbOl2ykcB6MqXMoFPJcbSh4R
         g7abYxcFOJ6i2aERlEk8JVmtCCgqwxVlqEjTL9q9hzQ/0Aq9yuQTQ0FhmCQDtG483oAk
         OpHQ==
X-Forwarded-Encrypted: i=1; AL+hErGHuoPHhxCswYgxmZh9niYOBvh8F4+qsZ9aQqXguXHqnmKheYfwdETC4b0WjX+O0Yg/RSJJUZ7yj7sa@vger.kernel.org
X-Gm-Message-State: APuU4Z9oO5Lb3MKAW0JY5TIbLNZYJJxjaeGgun6E2ryZeo6O+QY7O/9c
	1ExC2iwrXlMPz4TxyS0x94N817g/KINYuYqF/gKUP3dP+xkeUTYCjjhHH3eCyy+UXG/B+Ovz8bX
	X3w3XzYoyVrr+bPzy3oLevPoCJBk5wIqJz4tMMDXCdscEhxdRZsRMiRHf3i/w6PKd
X-Gm-Gg: AZFdTZd5c5Fm4p6Ywj/RZBsI9LpiWm3aQPa1rn2HXvjkXQXnijnznqhmvPmi5uQoX3w
	0LFAe3zwT/2+k9ui7Jsef1dJ229vIjHVjSr+1hlhaAhNXtwatapjswQUnFI/Nr6xRTF2SYx5n7D
	LT7HyduvRPmKbTHOg96XmpTVcC7rI4p+Eo6aillpxXvTUICxtwoB4gQrgFQp4KR1VGUAk9Zs4IZ
	l7eOgCSTM0yvWCHCaNNbkhDY8ymuze454zaceFYUVuQOLDc2Np+/We1046iquwSECLJOj1qzuRk
	gIAlnoPGmnoghiBe056WNDN/x3j9fYaIecF8zhNILVBqOS39xNlT2BxV4LrL35hKXhMxLqQZuAq
	2moVr4grpLuGhzFGx7N7t+TaBHlTMrwnC16mgB3WZDr/BhDitf6koEsEDTeKC44bf0i8pzEUKLK
	r09xWWYTkR9/S8aWn+BiFn040Eux+kicVicA==
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-3856e74909fmr54507612eec.2.1796083224565;
        Mon, 30 Nov 2026 16:00:24 -0800 (PST)
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-3856e74909fmr54507544eec.2.1796083223785;
        Mon, 30 Nov 2026 16:00:23 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm94064373eec.20.2026.11.30.16.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:00:23 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:00:18 -0800
Subject: [PATCH v3 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
In-Reply-To: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796083218; l=2765;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=W+5RJI8DRq6JDaltS+rv3VzyXibPNg46h1TA5gJGFN4=;
 b=PXHr3luy6hphn3Aq8zVLl11u7seoBt5TmvEz18c2KKezuORFKTUcm3xqsgTgOVPO0+R5vsTs/
 x5I9ITush9xDzivC/0bHW3muACC57dCvDfuchAZoqGQwiO1BQ6s1f92
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-GUID: _IQA0ZxL-aXoLQ29amviYkKpT8GdGjj-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfXwQ6rXAEMo+pa
 XxW+SrbO2VjxDq6movVO7dly3NxPzvL4PrPLxaEO+nRlbqbLOHHJhHG/EmzqppY8anAklJuE6h6
 wAF+hrNYzk3w/swsIYgwAUuSgSedAJs=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0e0e1b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX5wkv8KeA8+SG
 vJ0W2haP0Q6lzkhiWwdAbZJtNFi/KFQJZ8ADfVgOCYqjHhuxE5MvQG4nfWkwwJSTWsmAT554tCO
 tICh3lXuEEh8V4/PWHe2YGXfrUG50k8QXUfTcayqU1V4dVMXY6wklBm4rpxz+tsJVyeMU66jM7P
 /jcYB4Eho9l0IQj91bwtCUjPhgPNEzFhjnxIBLcL/W4Hmb1pUkgIUzUSNqHXA6iYa8G8MjNSoqu
 XTcAvofamtQHrPo/DtSSrn/5Suo3K243C4CeWizHWarG4FUWIOIppgqR1iJ9hZmtqVTeSWsyi80
 ZEz2jxJp9s0HJTXVQiahxgbRyy9KT/rVOq2FmW8/NRPZayTWLcR/PdbPU20pwd/csEoJ492EwJE
 ixeKCy7Jhjysrp6SLREQiADEe8vWktblF2N9eD/iL0TYdo/NQ6hJf78WPZH+8K+z8sVLze7uia/
 rSw0C+Ghdv9lJqcgJDg==
X-Proofpoint-ORIG-GUID: _IQA0ZxL-aXoLQ29amviYkKpT8GdGjj-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300095

Add the iris video codec device node for the mahua SoC, overrriding the
fields clocks, power-domains, resets and opp-table reflecting single core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 77 +++++++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..f87f651d7bcc544a94c5c02e3c23be78dfb3d651 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -150,6 +150,83 @@ &hsc_noc {
 	compatible = "qcom,mahua-hscnoc";
 };
 
+&iris {
+	compatible = "qcom,mahua-iris";
+
+	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0_CLK>,
+		 <&gcc GCC_VIDEO_AXI0_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
+	clock-names = "core_iface",
+		      "core",
+		      "vcodec0_core",
+		      "vcodec0_iface",
+		      "core_freerun",
+		      "vcodec0_core_freerun";
+
+	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
+			<&videocc VIDEO_CC_MVS0_GDSC>,
+			<&rpmhpd RPMHPD_MXC>,
+			<&rpmhpd RPMHPD_MMCX>;
+	power-domain-names = "venus",
+			     "vcodec0",
+			     "mxc",
+			     "mmcx";
+
+	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
+		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
+	reset-names = "core_bus",
+		      "vcodec0_bus",
+		      "core",
+		      "vcodec0_core";
+
+	/delete-node/ opp-table;
+	iris_opp_table: opp-table {
+
+		compatible = "operating-points-v2";
+
+		opp-240000000 {
+			opp-hz = /bits/ 64 <240000000 360000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_low_svs>;
+		};
+
+		opp-338000000 {
+			opp-hz = /bits/ 64 <338000000 507000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_svs>;
+		};
+
+		opp-366000000 {
+			opp-hz = /bits/ 64 <366000000 549000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_svs_l1>;
+		};
+
+		opp-444000000 {
+			opp-hz = /bits/ 64 <444000000 666000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_nom>;
+		};
+
+		opp-533333334 {
+			opp-hz = /bits/ 64 <533333334 800000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_turbo>;
+		};
+
+		opp-655000000 {
+			opp-hz = /bits/ 64 <655000000 982000000>;
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_turbo_l1>;
+		};
+	};
+};
+
 &lpass_ag_noc {
 	compatible = "qcom,mahua-lpass-ag-noc", "qcom,glymur-lpass-ag-noc";
 };

-- 
2.34.1

