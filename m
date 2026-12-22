Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954519;
	b=VTeo34lz0ecikojWeHfhnSO+Ow+s5LUfTtWC2ix76fkT84+DM4CfgBIKKbtKCVHUF21z
	 RK605fNoUzQy8428XZdy7Hp2L0Z2hKiw7sgtZvtXregq3JERRRGcoTA54+oJdtDtiQOSx
	 hD02pkSwVPiXBBp9BpYqlVZyu+CgwUerioAmQfYF8pkVlpW3dlHaIXvw3o8mwcmGqpxy9
	 cwJw2Ef9Oe/8AAJAjZKQwRJnn0aMguzfkwh3H9LUFMpg5xrEf3xKVPAQdoywWpIZ4TD47
	 wlrrBZrExj7huxFsN3DXqXmV56QsYOG8+NsAmdTg6dO69g9DiKfcSFeFFiZDe9fuGNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
	b=ZiKFNvd6JLnMObHAh8KNpRsdRc5Daq2jykSGFOw7iqkuy3ATvMYfTbxEV2p5oLTw4WQB
	 aN/rHirM1nZ0PTPtqGYTEJhZ+4b0vplxd509LqAun8sVh7VWYd4NLmMJMUezRI3kP56BE
	 MUHUqiXBEi/JDsoXRBydOqIV5ii0vGl5mbZdQg2gC/xDc99xhsXN6JCDsMTgA/5ZNslEa
	 LZy4ESHdt23hv2ITLGBdlWT+JCZU+n/kEG4nkTQjVTP5LBGUMXczcYqvY10lK9QirdBUQ
	 9c1Ps93dBuOD6mhcT70T9NsDEsPQyPd36awwhdOm1xFdpIrdoxQevMRXOktzNr701dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="E9/JFg5G";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USdGl8oX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4CB606A69E
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4CB606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E9/JFg5G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USdGl8oX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6eKD3584796
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=; b=E9/JFg5GKIda6MPS
	XsKrh1wBL0xIN7J18BFETi4T79uOTkXKJAWMQbjhMO6PDq6zGlHRN9Vi+TrLeI9y
	WMrUtYpSn+N6NYSeD1b57FKk6bCQdIAs9zJ6HPboMZv9VYCrcmnu7Td2LBKFub3m
	89m/QVNCiwQo/Rfsdl3H3CLEBhSMhmrnMUVOZEIGZ1rQ89eCuPF/tBK3rshm4iBA
	1cZd1Fkvw41b8hnuJegdqKvTj7RbjcImStC7fJf0likn6RKkxezwLjIuobEy5k30
	G8yD4sVyi+KNZNO+7sdXrfm1D5oEfopWKkM7P4Ltr3AZj62aS/7+lD1Hrm/TxlbI
	3MNryA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb055q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9538d0fc59aso182028485a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954517; x=1798559317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
        b=USdGl8oXrUGkoTWchWY3BB4aZ1tat4wP8EE0gBFnX+594yYMsO/yq3zutDttOOp7Mj
         taQSIcyv8CXCh/rV4ZWgjTD8geYUrUfkvpz8uaLPPJJUjWMhxdGLlQ2iJ17CFjrZD8IW
         EhC3ye3q0zeLojm/VxlQ/J9NGPMKgQKn66EUNYN0h1GW/4SAKV3f2/OSxex4p1FGtmrl
         pnmkurB4YhyWrnJW9aJXmhLiwe/MK/uIi2zzKfaVg0eW77Ocyiame3DsUTPXJs1wXmto
         wsg1pHi2AtmD/ElKSCHeMCHeJe+df/ajcT9XTu6DUNMTdnSZgS8BnMWyBKZRasNkFzZk
         MBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954517; x=1798559317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
        b=tCgVlHIHQf2wYFUEXuZaVkaOGyDtFKiCfZgpFMJZA8V1feIJXNB1JA9AOJJfQlex5i
         s8bmthqPnUPAcxvS/5+iXHM5ljfCJL8YQNrrInmDQ+YMQB8gGBWynkVX8xOpvL1+4y07
         hLulkw3FUFP6ApsxJt3vYSb6FW4tpI5sOoVsdjzRmmn8uuMstt8xDzJZeZOo/nQH2nTK
         J3x4k+JMzBoHL5S5QpdrGxlDbWDDZoH/DByzVWNJGtiCG+KY3DF/yZZWyt+bH95zgt7T
         MsIfbiQLktr72c/jUShr90/5zbQj6zT7lepwt9XSBVAPlJxgTSx6quhaaxyW2T9gd4J9
         oB4w==
X-Forwarded-Encrypted: i=1; AL+hErFRzC2Qsm3C80+xpnuPtjjW1Hzb7JFUx3r+t9Ww7zcL0Kqad9M/jimZnLHIyNqxSGP7ueGQdfoIDIvF@vger.kernel.org
X-Gm-Message-State: AB4q+uEqGCG4NW36yB0FS5iTLDx62oyC7SUT2ZG7zVj1uJuDzANpReD/
	aTSRAptJXuqOdlI1Eg8fmf2i1kOrKs0Q+YvBy6m8RWJJvgHFt7Dbrh616B3cipz3q8A6oFdDU2O
	o+dSEz8KGlPbRIsq/LwljK3q4sm8lTR5It84vHT/zxX/jWEkse5PgOHWnxJFlc5IZ
X-Gm-Gg: AZFdTZc98geDAG7V6JZOkGzleD2UvOt6p/iKIn4dj5P8D8/lX0keqrTDU/W5BcAVqmV
	ocsaCXKHytYoojQhRg75LDV/rxxh8q20rBThWuXUTimKYWu2cCrqOAcPjZbZGdtKluZBAV2RcCB
	3qajdba7khSxlLgM3PiYxEMu9pAtDXLszEcTSmATqM72qHxo/CjqoU4eCCnL2f+SW/y19SaQz4j
	XC1ur02gbgVU+qRGsSw2vYk0blv7VVEBDBYzC5uwFyLaiLURxn4GxdRsVo5RSYFMgIOVOetZaYo
	AVX19juOtMXnLGANXBaVFqJZ6iufx2pdX3mCMMQDg4vLK+/ak4blO6QXLyB0hDOL7KDbOai+S91
	Cg8RQ9ZwnfwJhQQXsKFTpOno7P2iRioh/tzr51yKedm1oddEIDfkfOvuMo2OQ554fS12Hk1Rbze
	MA4Gs1L2XZEKv53tBXdKNXF30aOhuCpBju63IeU1rIdEg9n1Xz9gI5tOmIHkZ6+l8lg0fUj19Sw
	Xe+CfMjiP4ztA==
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr391379785a.50.1797954516995;
        Tue, 22 Dec 2026 07:48:36 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr391375485a.50.1797954516514;
        Tue, 22 Dec 2026 07:48:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:27 +0100
Subject: [PATCH v15 7/8] arm64: dts: qcom: shikra: Add OPE node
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
Message-Id: <20261222-camss-isp-ope-v15-7-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: Cxhb1ZjmhUYvE7UchhYQXW4tFp9uM4OL
X-Proofpoint-ORIG-GUID: Cxhb1ZjmhUYvE7UchhYQXW4tFp9uM4OL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX/XJrumKoWLWu
 Jj/SmR94+LoXsS9BwfH7q/VcPgvxokY9NIrbt4NEfk8v4EumUpu7KMIKhzS/wEz0LfW71+tvL03
 sIccFRqHnSkxXqaSV2LFj5hqjrHgDAk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX1C6ftOq/hDx5
 1OSTTggyAAOTNZmY/B5rwBDgL/BeAgMhX+3IPy7xWf6jVR98nZKXngMglkimNpLc7aWhnAB0xz+
 L/oHuvug2M3szi222rv3aYSL9YDhfaonycIOACZ6I71uiKnK9rEZinQ5W2UKCvy+K+tFZx8FXkp
 4uWAs8kHhSrPZheWNafVr3XmSsvu7RpfuwRhd152zwa8Sgp0DIkfnjjs97wD5b1OtlEVqPua4cs
 lEtw7AKJRjSCLdkkELwniyIOTGvgtU16Fl34zCuwgCr6WocrGOFiDnIaKTMAcE/SyH1t11fFXh3
 cplBjh7TyzO2eCTFXbWpC6TvhW358U50q7Dj4SKLi1ki0kK6C84yeVbftyS8uA7QeQb2ASdOYGN
 YzNAl4oe9gtXs5Gbphk+8TiYLOmkd7gv1I3mVOdyXz/wE9gSJKYMOP8iF3PYyPe/0SPTX4JMqOc
 ysOWKM6PjU6O6STCsIg==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2a9bd6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=EzCDy3pf2FPqfMyO2-oA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Add the Offline Processing Engine (OPE) device tree node for Shikra.
The node describes the six register regions (cdm, top, qos, pipeline,
bus_read, bus_write), clocks, interrupt, interconnects, IOMMU mappings,
and OPP table.

OPE is a memory-to-memory block with no board-level dependencies, so
the node is left enabled for all Shikra boards.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> #Shikra CQM
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 76 ++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..9eea7c6e7157 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2322,6 +2322,82 @@ cci_i2c1: i2c-bus@1 {
 			};
 		};
 
+		isp_ope: isp@5c42000 {
+			compatible = "qcom,shikra-camss-ope", "qcom,qcm2290-camss-ope";
+
+			reg = <0x0 0x5c42000 0x0 0x400>,
+			      <0x0 0x5c42400 0x0 0x200>,
+			      <0x0 0x5c42600 0x0 0x200>,
+			      <0x0 0x5c42800 0x0 0x4400>,
+			      <0x0 0x5c46c00 0x0 0x190>,
+			      <0x0 0x5c46d90 0x0 0xa00>;
+			reg-names = "cdm",
+				    "top",
+				    "qos",
+				    "pipeline",
+				    "bus_read",
+				    "bus_write";
+
+			clocks = <&gcc GCC_CAMSS_AXI_CLK>,
+				 <&gcc GCC_CAMSS_OPE_CLK>,
+				 <&gcc GCC_CAMSS_OPE_AHB_CLK>,
+				 <&gcc GCC_CAMSS_NRT_AXI_CLK>,
+				 <&gcc GCC_CAMSS_TOP_AHB_CLK>;
+			clock-names = "axi",
+				      "core",
+				      "iface",
+				      "nrt",
+				      "top";
+
+			interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING 0>;
+
+			interconnects = <&mem_noc MASTER_AMPSS_M0 RPM_ACTIVE_TAG
+					 &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+					<&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+					 &mc_virt SLAVE_EBI_CH0 RPM_ALWAYS_TAG>;
+			interconnect-names = "config",
+					     "data";
+
+			iommus = <&apps_smmu 0x620 0x0>,
+				 <&apps_smmu 0x640 0x0>;
+
+			operating-points-v2 = <&ope_opp_table>;
+			power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+					<&rpmpd RPMPD_VDDCX>;
+			power-domain-names = "camss",
+					     "cx";
+
+			ope_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-19200000 {
+					opp-hz = /bits/ 64 <19200000>;
+					required-opps = <&rpmpd_opp_min_svs>;
+				};
+
+				opp-200000000 {
+					opp-hz = /bits/ 64 <200000000>;
+					required-opps = <&rpmpd_opp_svs>;
+				};
+
+				opp-266600000 {
+					opp-hz = /bits/ 64 <266600000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+				};
+
+				opp-465000000 {
+					opp-hz = /bits/ 64 <465000000>;
+					required-opps = <&rpmpd_opp_nom>;
+				};
+
+				opp-580000000 {
+					opp-hz = /bits/ 64 <580000000>;
+					required-opps = <&rpmpd_opp_turbo>;
+					turbo-mode;
+				};
+			};
+		};
+
 		remoteproc_mpss: remoteproc@6080000 {
 			compatible = "qcom,shikra-mpss-pas";
 			reg = <0x0 0x06080000 0x0 0x100>;

-- 
2.53.0

